#!/usr/bin/env python3
"""3D enemy aircraft model extractor (`za`-`zm`) and wireframe renderer for C64 Project: Stealth Fighter.

Decodes all 13 pre-relocated 3D aircraft models from `data/extract/za`..`zm`:
  - Slot 1 ($7240): za (Tu-95D/H Bear), zb (Il-76 Mainstay), zc (An-72 Coaler),
                    zd (P-3 Orion), ze (C-130 Hercules)
  - Slot 2 ($7040): zf (MiG-23 Flogger), zg (MiG-25 Foxbat), zh (MiG-29 Fulcrum),
                    zi (MiG-31 Foxhound), zj (Su-27 Flanker), zk (Yak-38 Forger),
                    zl (F-4E Phantom II), zm (F-5E Tiger II)

Each file contains two wireframe Levels of Detail (LOD 0 = far, LOD 1 = close) with signed 16-bit
(X, Y, Z) vertices stored as Structure-of-Arrays (X_lo, X_hi, Y_lo, Y_hi, Z_lo, Z_hi) in the page
above the slot base ($7300 for slot 1, $7100 for slot 2), plus line-segment index pairs.

Usage:
  python3 tools/extract_3d.py --all --out build/models --render build/images/models
  python3 tools/extract_3d.py --list
"""

from __future__ import annotations

import argparse
import json
import math
import sys
from pathlib import Path
from typing import Any

sys.path.insert(0, str(Path(__file__).resolve().parent))
import render_vic  # noqa: E402
import rle  # noqa: E402

THEATER_NAMES: list[tuple[int, str, str]] = [
    (0, "w0", "Libya Training"),
    (1, "w1", "Libya"),
    (2, "w2", "Persian Gulf"),
    (3, "w3", "North Cape"),
    (4, "w4", "Central Europe"),
]

# Verified aircraft mapping from `st` ($8964/$896C: id + $3F -> 'A'..'M') and `br` ($8935 table)
AIRCRAFT_CATALOG: list[tuple[str, int, int, str, str]] = [
    ("za", 0x7240, 2,  "tu95",  "Tu-95D/H Bear"),
    ("zb", 0x7240, 3,  "il76",  "Il-76 Mainstay"),
    ("zc", 0x7240, 4,  "an72",  "An-72 Coaler"),
    ("zd", 0x7240, 5,  "p3",    "P-3 Orion"),
    ("ze", 0x7240, 6,  "c130",  "C-130 Hercules"),
    ("zf", 0x7040, 7,  "mig23", "MiG-23 Flogger"),
    ("zg", 0x7040, 8,  "mig25", "MiG-25 Foxbat"),
    ("zh", 0x7040, 9,  "mig29", "MiG-29 Fulcrum"),
    ("zi", 0x7040, 10, "mig31", "MiG-31 Foxhound"),
    ("zj", 0x7040, 11, "su27",  "Su-27 Flanker"),
    ("zk", 0x7040, 12, "yak38", "Yak-38 Forger"),
    ("zl", 0x7040, 13, "f4e",   "F-4E Phantom II"),
    ("zm", 0x7040, 14, "f5e",   "F-5E Tiger II"),
]


def _s16(lo: int, hi: int) -> int:
    v = lo | (hi << 8)
    return v - 0x10000 if v >= 0x8000 else v


def parse_z_model(
    raw: bytes,
    file_name: str,
    base_addr: int,
    aircraft_id: int,
    slug: str,
    display_name: str,
) -> dict[str, Any]:
    """Parse a C64 `za`-`zm` 3D aircraft PRG file into structured LOD 0 / LOD 1 geometry."""
    body = raw[2:]
    coord_page = (base_addr & 0xFF00) + 0x0100  # $7300 for $7240, $7100 for $7040

    lods: list[dict[str, Any]] = []
    for lod_idx, slot_idx in ((0, 2), (1, 3)):
        edge_ptr = body[slot_idx] | (body[slot_idx + 4] << 8)
        edge_len = body[slot_idx + 8]
        coord_ptr = body[slot_idx + 12] | (body[slot_idx + 16] << 8)

        c_off = coord_ptr - base_addr
        num_verts = body[c_off] + 1
        xlo_off, xhi_off, ylo_off, yhi_off, zlo_off, zhi_off = body[c_off + 1 : c_off + 7]

        def read_axis(lo_b: int, hi_b: int) -> list[int]:
            lo_idx = (coord_page + lo_b) - base_addr
            hi_idx = (coord_page + hi_b) - base_addr
            return [_s16(body[lo_idx + k], body[hi_idx + k]) for k in range(num_verts)]

        xs = read_axis(xlo_off, xhi_off)
        ys = read_axis(ylo_off, yhi_off)
        zs = read_axis(zlo_off, zhi_off)
        vertices = [[xs[k], ys[k], zs[k]] for k in range(num_verts)]

        e_off = edge_ptr - base_addr
        e_nv = body[e_off] + 1
        if e_nv != num_verts:
            raise ValueError(f"{file_name} LOD {lod_idx}: vertex count mismatch ({e_nv} vs {num_verts})")

        prim_start = e_off + 1 + num_verts
        prim_end = e_off + edge_len
        prim = body[prim_start:prim_end]
        prim_type = prim[0]
        num_edges = prim[1] + 1
        if prim_type != 0x02 or len(prim) != 2 + 2 * num_edges:
            raise ValueError(
                f"{file_name} LOD {lod_idx}: unexpected primitive block "
                f"(type=${prim_type:02X}, count={num_edges}, bytes={len(prim)})"
            )

        edges = [[prim[2 + 2 * k], prim[2 + 2 * k + 1]] for k in range(num_edges)]
        for a, b in edges:
            if not (0 <= a < num_verts and 0 <= b < num_verts):
                raise ValueError(f"{file_name} LOD {lod_idx}: out-of-range edge ({a}, {b}) for nv={num_verts}")

        lods.append(
            {
                "lod": lod_idx,
                "name": "far" if lod_idx == 0 else "close",
                "edge_block_addr": f"${edge_ptr:04X}",
                "coord_desc_addr": f"${coord_ptr:04X}",
                "vertex_count": num_verts,
                "edge_count": num_edges,
                "bounds": {
                    "min": [min(xs), min(ys), min(zs)],
                    "max": [max(xs), max(ys), max(zs)],
                },
                "vertices": vertices,
                "edges": edges,
            }
        )

    return {
        "file": file_name,
        "slug": slug,
        "name": display_name,
        "aircraft_id": aircraft_id,
        "runtime_base": f"${base_addr:04X}",
        "coord_page": f"${coord_page:04X}",
        "lods": lods,
    }


def export_obj(model: dict[str, Any], lod: dict[str, Any]) -> str:
    """Export one LOD of a 3D aircraft model to Wavefront OBJ wireframe format."""
    lod_name = lod.get("name", f"lod{lod['lod']}")
    lines = [
        f"# Project: Stealth Fighter (C64, 1987) — {model['name']} ({model['file']}, LOD {lod['lod']} {lod_name})",
        f"# Vertices: {lod['vertex_count']}, Edges: {lod['edge_count']}",
        f"# Coordinate system: X = starboard (+right), Y = forward (+nose), Z = up (+dorsal)",
        f"o {model['slug']}_lod{lod['lod']}",
    ]
    for x, y, z in lod["vertices"]:
        lines.append(f"v {x} {y} {z}")
    for a, b in lod["edges"]:
        lines.append(f"l {a + 1} {b + 1}")
    for pt in lod.get("points", []):
        lines.append(f"p {pt + 1}")
    return "\n".join(lines) + "\n"


def parse_j_target_names(raw_j: bytes) -> list[str]:
    """Extract the 14-byte fixed-width target name table from a theater `j0`-`j4` file."""
    data = rle.decompress_prg(raw_j)[0].data
    start = data.find(b"NONE ACQUIRED")
    if start < 0:
        return []
    names: list[str] = []
    # Entry 0 is "NONE ACQUIRED"; entries 1..13 correspond to (obj_hdr >> 3) - 1 == 1..13
    for idx in range(14):
        chunk = data[start + idx * 14 : start + (idx + 1) * 14]
        if len(chunk) < 14:
            break
        # Strip trailing $0D / $FD terminator and whitespace
        s = "".join(chr(b) for b in chunk[:13] if 32 <= b < 127).strip()
        names.append(s)
    return names


def read_theater_vertex_counts(extract_dir: Path | None, theater_idx: int | None) -> tuple[int, int, int] | None:
    """Read exact C64 per-theater shared vertex counts `(nv_base, n_neg, n_shift)` from `in` ($4013, 5x8 B).

    Verified against `disasm/i.asm:$4A97-$4B3A` (`$F1C2 = nv_base-1`, `$F1C3 = n_neg-1`, `$F1C4 = n_shift-1`).
    """
    if extract_dir is None or theater_idx is None or not (0 <= theater_idx < 5):
        return None
    in_path = extract_dir / "in"
    if not in_path.exists():
        return None
    in_body = in_path.read_bytes()[2:]
    off = 0x4013 - 0x3900 + theater_idx * 8
    if off + 7 > len(in_body):
        return None
    return (in_body[off + 4] + 1, in_body[off + 5] + 1, in_body[off + 6] + 1)


def decode_world_shared_vertices(
    w: bytes, extract_dir: Path | None = None, theater_idx: int | None = None
) -> list[list[int]]:
    """Decode the shared 3D vertex pool (indices 0..N-1) from unpacked w0-w4 bytes ($1200 base).

    Each entry is `[x, y, z]` in exact 16-bit world units (tile = 2048x2048, centered at 0).
    Indices are used both by 3D world object vertex lists and by 4-byte tile placement `subtile_index`.
    """
    base = 0x1200

    def rd(addr: int) -> int:
        return w[addr - base]

    def s16(lo: int, hi: int) -> int:
        v = lo | (hi << 8)
        return v - 0x10000 if v >= 0x8000 else v

    exact = read_theater_vertex_counts(extract_dir, theater_idx)
    if exact is not None:
        nv_base, n_neg, n_shift = exact
    else:
        nv_base = rd(0x1E18) + 1
        n_neg = 8
        pos = len(w)
        obj_ptrs: set[int] = set()
        while pos >= 4 and 0x1D <= w[pos - 1] <= 0x25 and w[pos - 4] in (0, 2, 4, 6, 8, 10, 12, 14):
            obj_ptrs.add(w[pos - 2] | (w[pos - 1] << 8))
            pos -= 4
        # Fallback: find the largest valid shift count whose shift amounts are all in 1..6
        max_n = (min(obj_ptrs) - 0x1E20) // 2
        n_shift = max_n
        for cand in range(1, max_n + 1):
            if all(1 <= rd(0x1E20 + cand + k) <= 6 for k in range(cand)):
                n_shift = cand
                break
    shift_amt_addr = 0x1E20 + n_shift

    x_idxs = [rd(0x1CEF + i) for i in range(nv_base)]
    y_idxs = [rd(0x1D52 + i) for i in range(nv_base)]
    z_idxs = [rd(0x1DB5 + i) for i in range(nv_base)]
    x_basis = [s16(rd(0x1AF7 + i), rd(0x1B50 + i)) for i in range(max(x_idxs) + 1)]
    y_basis = [s16(rd(0x1BA9 + i), rd(0x1C05 + i)) for i in range(max(y_idxs) + 1)]
    z_basis = [s16(rd(0x1C61 + i), rd(0x1CA8 + i)) for i in range(max(z_idxs) + 1)]

    shared_v: list[list[int]] = [
        [x_basis[x_idxs[i]], y_basis[y_idxs[i]], z_basis[z_idxs[i]]] for i in range(nv_base)
    ]
    for x in range(n_neg):
        vx, vy, vz = shared_v[rd(0x1E18 + x)]
        shared_v.append([-vx, -vy, -vz])
    for x in range(n_shift):
        vx, vy, vz = shared_v[rd(0x1E20 + x)]
        sh = rd(shift_amt_addr + x)
        shared_v.append([vx >> sh, vy >> sh, vz >> sh])
    return shared_v


# LOD 0 wireframes with elevated mountain crests in the five original theaters.
MOUNTAIN_MODELS = (
    {0x2359, 0x23BD}, {0x2359, 0x23BD}, {0x22A7, 0x230E}, {0x2371}, {0x21EF, 0x2232},
)


def mountain_faces(mesh: dict[str, Any]) -> list[list[int]]:
    """Construct Web collision slopes between adjacent wire spokes around each crest."""
    vertices = mesh["vertices"]
    rims: dict[int, list[int]] = {}
    for peak, (x, y, z) in enumerate(vertices):
        if z <= 0:
            continue
        rim = [b if a == peak else a for a, b in mesh["edges"] if peak in (a, b)]
        rim.sort(key=lambda i: math.atan2(vertices[i][1] - y, vertices[i][0] - x))
        rims[peak] = rim

    faces = []
    seen: set[tuple[int, int, int]] = set()

    def add_face(p: int, a: int, b: int) -> None:
        key = tuple(sorted((p, a, b)))
        if key in seen or len({p, a, b}) < 3:
            return
        px, py, _ = vertices[p]
        ax, ay, _ = vertices[a]
        bx, by, _ = vertices[b]
        if (ax - px) * (by - py) > (ay - py) * (bx - px):
            seen.add(key)
            faces.append([p, a, b])

    # Track ridge edges between two crests so each side of a ridge quad is triangulated once (no crossing faces).
    ridge_pairs: set[tuple[int, int]] = set()
    for peak, rim in rims.items():
        for nb in rim:
            if nb in rims and peak < nb:
                ridge_pairs.add((peak, nb))

    def is_ccw(p: int, a: int, b: int) -> bool:
        px, py, _ = vertices[p]
        ax, ay, _ = vertices[a]
        bx, by, _ = vertices[b]
        return (ax - px) * (by - py) > (ay - py) * (bx - px)

    handled_ridge_sides: set[tuple[int, int, int]] = set()
    for p1, p2 in sorted(ridge_pairs):
        r1, r2 = rims[p1], rims[p2]
        i1 = r1.index(p2)
        i2 = r2.index(p1)
        # Side A: p1's next CCW spoke after p2 (a) and p2's prev CW spoke before p1 (b)
        a_ccw = r1[(i1 + 1) % len(r1)]
        b_cw = r2[(i2 - 1) % len(r2)]
        # Side B: p1's prev CW spoke before p2 (a) and p2's next CCW spoke after p1 (b)
        a_cw = r1[(i1 - 1) % len(r1)]
        b_ccw = r2[(i2 + 1) % len(r2)]
        # Only replace when both peaks would otherwise emit crossing triangles on the same side of the ridge.
        if a_ccw != b_cw and is_ccw(p1, p2, a_ccw) and is_ccw(p2, b_cw, p1):
            if is_ccw(p2, b_cw, a_ccw):
                add_face(p1, p2, a_ccw)
                add_face(p2, b_cw, a_ccw)
                handled_ridge_sides.add((p1, p2, a_ccw))
                handled_ridge_sides.add((p2, b_cw, p1))
            elif is_ccw(p1, b_cw, a_ccw):
                add_face(p2, b_cw, p1)
                add_face(p1, b_cw, a_ccw)
                handled_ridge_sides.add((p1, p2, a_ccw))
                handled_ridge_sides.add((p2, b_cw, p1))
        if a_cw != b_ccw and is_ccw(p1, a_cw, p2) and is_ccw(p2, p1, b_ccw):
            if is_ccw(p2, a_cw, b_ccw):
                add_face(p1, a_cw, p2)
                add_face(p2, a_cw, b_ccw)
                handled_ridge_sides.add((p1, a_cw, p2))
                handled_ridge_sides.add((p2, p1, b_ccw))
            elif is_ccw(p1, a_cw, b_ccw):
                add_face(p2, p1, b_ccw)
                add_face(p1, a_cw, b_ccw)
                handled_ridge_sides.add((p1, a_cw, p2))
                handled_ridge_sides.add((p2, p1, b_ccw))

    for peak, rim in rims.items():
        x, y, _ = vertices[peak]
        for a, b in zip(rim, rim[1:] + rim[:1]):
            if (peak, a, b) in handled_ridge_sides:
                continue
            ax, ay, _ = vertices[a]
            bx, by, _ = vertices[b]
            if (ax - x) * (by - y) > (ay - y) * (bx - x):
                add_face(peak, a, b)
            elif b in rims:
                # Collinear ridge seam (e.g. Persian Gulf $22A7): bridge across to neighbor crest's next CCW spoke.
                nrim = rims[b]
                c = nrim[(nrim.index(peak) + 1) % len(nrim)]
                add_face(peak, a, c)
            elif a in rims:
                nrim = rims[a]
                c = nrim[(nrim.index(peak) - 1) % len(nrim)]
                add_face(peak, c, b)
    return faces


def obstacle_roofs(mesh: dict[str, Any]) -> list[list[int]]:
    """Approximate each raised wireframe component with its own solid footprint."""
    vertices = mesh["vertices"]
    neighbors = [set() for _ in vertices]
    for a, b in mesh["edges"]:
        if max(vertices[a][2], vertices[b][2]) > 0:
            neighbors[a].add(b)
            neighbors[b].add(a)
    roofs = []
    visited = set()
    for start in range(len(vertices)):
        if start in visited or not neighbors[start]:
            continue
        pending = [start]
        component = []
        while pending:
            i = pending.pop()
            if i in visited:
                continue
            visited.add(i)
            component.append(vertices[i])
            pending.extend(neighbors[i] - visited)
        xs, ys, zs = zip(*component)
        left, right, bottom, top = min(xs), max(xs), min(ys), max(ys)
        # One-unit half-width keeps vertical aerials and masts collidable.
        if left == right:
            left, right = left - 1, right + 1
        if bottom == top:
            bottom, top = bottom - 1, top + 1
        roofs.append([left, bottom, right, top, max(zs)])
    return roofs


def parse_world_models(
    extract_dir: Path,
    theater_idx: int,
    file_name: str,
    theater_name: str,
) -> dict[str, Any]:
    """Decode all 3D ground, airport, target, ship, and landscape objects from `w0`-`w4` + `j0`-`j4`.

    Verified against `sb` ($AE64-$B1DE, $A34E-$A39D) and `i` ($4800-$4B3D):
      - Theater file unpacks to $1200.
      - Basis coordinate arrays: X at $1AF7/$1B50, Y at $1BA9/$1C05, Z at $1C61/$1CA8.
      - Base vertices ($00..nv_base-1): indices at $1CEF (X), $1D52 (Y), $1DB5 (Z).
      - 8 negated vertices at $1E18..$1E1F (`nv_base = mem[$1E18] + 1`).
      - N_shift scaled vertices: sources at $1E20.., right-shift counts at $1E20 + N_shift..
      - Object records: [hdr] [4 x 16-bit LE LOD mesh pointers]
        where `hdr >> 3` indexes into `j0`-`j4`'s target name table (`0` = scenery/landscape).
      - Primitive stream per LOD: [color] [count-1] followed by `count` primitives:
        bit 7 set -> 1-byte point (`b & $7F`); bit 7 clear -> 2-byte edge `(v0, v1)`.
    """
    w = rle.decompress_prg((extract_dir / file_name).read_bytes())[0].data
    j_names = parse_j_target_names((extract_dir / f"j{theater_idx}").read_bytes())

    base = 0x1200

    def rd(addr: int) -> int:
        return w[addr - base]

    def s16(lo: int, hi: int) -> int:
        v = lo | (hi << 8)
        return v - 0x10000 if v >= 0x8000 else v

    nv_base = rd(0x1E18) + 1
    n_neg = 8

    # Walk backward through 4-byte world placement records at tail to find all object pointers
    pos = len(w)
    placements: list[dict[str, Any]] = []
    obj_ptrs: set[int] = set()
    while pos >= 4 and 0x1D <= w[pos - 1] <= 0x25 and w[pos - 4] in (0, 2, 4, 6, 8, 10, 12, 14):
        flags = w[pos - 4]
        param = w[pos - 3]
        ptr = w[pos - 2] | (w[pos - 1] << 8)
        obj_ptrs.add(ptr)
        placements.append({"flags": flags, "param": param, "object_addr": f"${ptr:04X}"})
        pos -= 4
    placements.reverse()

    first_obj = min(obj_ptrs)
    # Also harvest crater/rubble models from DESTROYED_MODEL_LO/HI ($1AD9/$1AE8, 15 entries)
    for k in range(15):
        dptr = rd(0x1AD9 + k) | (rd(0x1AE8 + k) << 8)
        if first_obj <= dptr < base + len(w) - 9:
            obj_ptrs.add(dptr)

    shared_v = decode_world_shared_vertices(w, extract_dir=extract_dir, theater_idx=theater_idx)
    exact_counts = read_theater_vertex_counts(extract_dir, theater_idx)
    if exact_counts is not None:
        nv_base, n_neg, n_shift = exact_counts
    else:
        n_shift = len(shared_v) - nv_base - n_neg

    objects: list[dict[str, Any]] = []
    for obj_i, p in enumerate(sorted(obj_ptrs)):
        hdr = rd(p)
        target_idx = hdr >> 3
        name_idx = target_idx - 1
        raw_name = j_names[name_idx] if 1 <= name_idx < len(j_names) else ""
        if target_idx == 0:
            label = "Landscape / Scenery"
        elif target_idx == 1:
            label = "Friendly Carrier / Base"
        elif raw_name:
            label = raw_name
        else:
            label = f"Site #{target_idx}"

        lod_ptrs = [rd(p + 1 + 2 * k) | (rd(p + 2 + 2 * k) << 8) for k in range(4)]
        mesh_indices: dict[int, int] = {}
        lod_slots: list[dict[str, Any]] = []
        lods: list[dict[str, Any]] = []
        for lod_idx, lp in enumerate(lod_ptrs):
            if lp < 0x100:
                lod_slots.append({"kind": "hidden"})
                continue
            if lp < 0x200:
                lod_slots.append({"kind": "point", "color": lp & 0xFF})
                continue
            if not first_obj <= lp < base + pos:
                raise ValueError(f"{file_name} ${p:04X} LOD {lod_idx}: invalid mesh pointer ${lp:04X}")
            mesh_index = mesh_indices.setdefault(lp, len(lods))
            lod_slots.append({"kind": "mesh", "mesh_index": mesh_index})
            if mesh_index < len(lods):
                continue
            nv = rd(lp) + 1
            vids = [rd(lp + 1 + k) for k in range(nv)]
            verts = [shared_v[vid] for vid in vids]
            color = rd(lp + 1 + nv)
            n_prims = rd(lp + 2 + nv) + 1

            edges: list[list[int]] = []
            points: list[int] = []
            cur = lp + 3 + nv
            for _ in range(n_prims):
                b0 = rd(cur)
                if b0 & 0x80:
                    v0 = b0 & 0x7F
                    if v0 >= nv:
                        raise ValueError(f"{file_name} ${p:04X} LOD {lod_idx}: point v0={v0} >= nv={nv}")
                    points.append(v0)
                    cur += 1
                else:
                    v1 = rd(cur + 1)
                    if b0 >= nv or v1 >= nv:
                        raise ValueError(f"{file_name} ${p:04X} LOD {lod_idx}: edge ({b0},{v1}) >= nv={nv}")
                    edges.append([b0, v1])
                    cur += 2

            xs = [v[0] for v in verts]
            ys = [v[1] for v in verts]
            zs = [v[2] for v in verts]
            lods.append(
                {
                    "lod": lod_idx,
                    "mesh_addr": f"${lp:04X}",
                    "draw_color": color,
                    "vertex_count": nv,
                    "edge_count": len(edges),
                    "point_count": len(points),
                    "bounds": {"min": [min(xs), min(ys), min(zs)], "max": [max(xs), max(ys), max(zs)]},
                    "vertices": verts,
                    "edges": edges,
                    "points": points,
                }
            )

        slug = f"{file_name}_{obj_i:02d}_{p:04x}"
        objects.append(
            {
                "index": obj_i,
                "addr": f"${p:04X}",
                "slug": slug,
                "header_byte": f"${hdr:02X}",
                "target_index": target_idx,
                "name": label,
                "lod_slots": lod_slots,
                **({"mountain_faces": mountain_faces(lods[0])} if p in MOUNTAIN_MODELS[theater_idx]
                   else {"obstacle_roofs": obstacle_roofs(lods[0])} if lods else {}),
                "lods": lods,
            }
        )

    return {
        "file": file_name,
        "theater_index": theater_idx,
        "theater": theater_name,
        "runtime_base": "$1200",
        "shared_vertex_count": len(shared_v),
        "placement_count": len(placements),
        "object_count": len(objects),
        "objects": objects,
    }


def _draw_line(
    rgb: bytearray,
    width: int,
    height: int,
    x0: int,
    y0: int,
    x1: int,
    y1: int,
    color: tuple[int, int, int],
) -> None:
    """Bresenham 2D line rasterizer clipped to image bounds."""
    dx = abs(x1 - x0)
    dy = -abs(y1 - y0)
    sx = 1 if x0 < x1 else -1
    sy = 1 if y0 < y1 else -1
    err = dx + dy
    r, g, b = color
    while True:
        if 0 <= x0 < width and 0 <= y0 < height:
            off = (y0 * width + x0) * 3
            rgb[off] = r
            rgb[off + 1] = g
            rgb[off + 2] = b
        if x0 == x1 and y0 == y1:
            break
        e2 = 2 * err
        if e2 >= dy:
            err += dy
            x0 += sx
        if e2 <= dx:
            err += dx
            y0 += sy


# Tiny 5x7 bitmap font for labels on preview PNGs
_FONT_3X5: dict[str, tuple[str, ...]] = {
    "A": ("010", "101", "111", "101", "101"), "B": ("110", "101", "110", "101", "110"),
    "C": ("011", "100", "100", "100", "011"), "D": ("110", "101", "101", "101", "110"),
    "E": ("111", "100", "110", "100", "111"), "F": ("111", "100", "110", "100", "100"),
    "G": ("011", "100", "101", "101", "011"), "H": ("101", "101", "111", "101", "101"),
    "I": ("111", "010", "010", "010", "111"), "J": ("001", "001", "001", "101", "010"),
    "K": ("101", "101", "110", "101", "101"), "L": ("100", "100", "100", "100", "111"),
    "M": ("101", "111", "111", "101", "101"), "N": ("111", "101", "101", "101", "101"),
    "O": ("010", "101", "101", "101", "010"), "P": ("110", "101", "110", "100", "100"),
    "Q": ("010", "101", "101", "111", "011"), "R": ("110", "101", "110", "101", "101"),
    "S": ("011", "100", "010", "001", "110"), "T": ("111", "010", "010", "010", "010"),
    "U": ("101", "101", "101", "101", "111"), "V": ("101", "101", "101", "101", "010"),
    "W": ("101", "101", "111", "111", "101"), "X": ("101", "101", "010", "101", "101"),
    "Y": ("101", "101", "010", "010", "010"), "Z": ("111", "001", "010", "100", "111"),
    "0": ("111", "101", "101", "101", "111"), "1": ("010", "110", "010", "010", "111"),
    "2": ("111", "001", "111", "100", "111"), "3": ("111", "001", "111", "001", "111"),
    "4": ("101", "101", "111", "001", "001"), "5": ("111", "100", "111", "001", "111"),
    "6": ("111", "100", "111", "101", "111"), "7": ("111", "001", "001", "010", "010"),
    "8": ("111", "101", "111", "101", "111"), "9": ("111", "101", "111", "001", "111"),
    "-": ("000", "000", "111", "000", "000"), "/": ("001", "001", "010", "100", "100"),
    " ": ("000", "000", "000", "000", "000"), "(": ("010", "100", "100", "100", "010"),
    ")": ("010", "001", "001", "001", "010"), ":": ("000", "010", "000", "010", "000"),
}


def _draw_text(
    rgb: bytearray, width: int, height: int, x: int, y: int, text: str, color: tuple[int, int, int]
) -> None:
    r, g, b = color
    cx = x
    for ch in text.upper():
        glyph = _FONT_3X5.get(ch, _FONT_3X5[" "])
        for row_i, row_s in enumerate(glyph):
            for col_i, bit in enumerate(row_s):
                if bit == "1":
                    px, py = cx + col_i, y + row_i
                    if 0 <= px < width and 0 <= py < height:
                        off = (py * width + px) * 3
                        rgb[off], rgb[off + 1], rgb[off + 2] = r, g, b
        cx += 4


def _render_view_into(
    rgb: bytearray,
    width: int,
    height: int,
    ox: int,
    oy: int,
    vw: int,
    vh: int,
    lod: dict[str, Any],
    yaw_deg: float,
    pitch_deg: float,
    line_color: tuple[int, int, int],
    label: str = "",
) -> None:
    verts = lod["vertices"]
    edges = lod["edges"]
    # Center around bounding-box midpoint
    bmin = lod["bounds"]["min"]
    bmax = lod["bounds"]["max"]
    cx = (bmin[0] + bmax[0]) * 0.5
    cy = (bmin[1] + bmax[1]) * 0.5
    cz = (bmin[2] + bmax[2]) * 0.5

    yaw = math.radians(yaw_deg)
    pitch = math.radians(pitch_deg)
    cyaw, syaw = math.cos(yaw), math.sin(yaw)
    cpit, spit = math.cos(pitch), math.sin(pitch)

    proj: list[tuple[float, float]] = []
    for x, y, z in verts:
        dx, dy, dz = x - cx, y - cy, z - cz
        # Rotate around Z (yaw), then around X (pitch)
        rx = dx * cyaw - dy * syaw
        ry = dx * syaw + dy * cyaw
        rz = dz
        py = ry * cpit - rz * spit
        pz = ry * spit + rz * cpit
        proj.append((rx, -pz))

    max_ext = max(
        max((abs(px) for px, _ in proj), default=1.0),
        max((abs(py) for _, py in proj), default=1.0),
        1.0,
    )
    scale = min(vw, vh) * 0.40 / max_ext
    mx = ox + vw * 0.5
    my = oy + vh * 0.52

    pts = [(int(round(mx + px * scale)), int(round(my + py * scale))) for px, py in proj]
    for a, b in edges:
        x0, y0 = pts[a]
        x1, y1 = pts[b]
        _draw_line(rgb, width, height, x0, y0, x1, y1, line_color)

    # Render explicit 3D dot primitives (runway lights, radar/point markers) as bright 2x2 dots
    for p_idx in lod.get("points", []):
        px, py = pts[p_idx]
        for dy in (0, 1):
            for dx in (0, 1):
                if 0 <= px + dx < width and 0 <= py + dy < height:
                    off = ((py + dy) * width + (px + dx)) * 3
                    rgb[off], rgb[off + 1], rgb[off + 2] = 255, 241, 113

    if label:
        _draw_text(rgb, width, height, ox + 5, oy + 5, label, (180, 210, 255))


def render_model_sheet(model: dict[str, Any]) -> tuple[int, int, bytes]:
    """Render a 2x2 multi-view wireframe sheet (3/4 iso, top, side, front/LOD0) for one aircraft."""
    w, h = 320, 220
    rgb = bytearray(w * h * 3)
    # Subtle dark cockpit-radar blue-black background
    for i in range(0, len(rgb), 3):
        rgb[i], rgb[i + 1], rgb[i + 2] = 8, 12, 20

    # Grid borders
    grid_col = (36, 52, 76)
    _draw_line(rgb, w, h, 0, 14, w - 1, 14, grid_col)
    _draw_line(rgb, w, h, 160, 14, 160, h - 1, grid_col)
    _draw_line(rgb, w, h, 0, 117, w - 1, 117, grid_col)

    lod0 = model["lods"][0]
    lod1 = model["lods"][1]
    title = f"{model['file'].upper()}  {model['name']}  (LOD1 {lod1['vertex_count']}V/{lod1['edge_count']}E)"
    _draw_text(rgb, w, h, 6, 5, title, (169, 255, 159))

    _render_view_into(rgb, w, h, 0, 15, 160, 102, lod1, yaw_deg=35, pitch_deg=28, line_color=(117, 206, 200), label="ISO 3/4")
    _render_view_into(rgb, w, h, 160, 15, 160, 102, lod1, yaw_deg=0, pitch_deg=90, line_color=(169, 255, 159), label="TOP")
    _render_view_into(rgb, w, h, 0, 118, 160, 102, lod1, yaw_deg=90, pitch_deg=0, line_color=(237, 241, 113), label="SIDE")
    _render_view_into(rgb, w, h, 160, 118, 160, 102, lod0, yaw_deg=35, pitch_deg=28, line_color=(178, 178, 178), label=f"LOD0 {lod0['vertex_count']}V/{lod0['edge_count']}E")

    return w, h, bytes(rgb)


def render_contact_sheet(models: list[dict[str, Any]]) -> tuple[int, int, bytes]:
    """Render a 4x4 contact sheet showing all 13 enemy aircraft models in 3/4 isometric view."""
    cols, rows = 4, 4
    cw, ch = 140, 100
    w, h = cols * cw, rows * ch
    rgb = bytearray(w * h * 3)
    for i in range(0, len(rgb), 3):
        rgb[i], rgb[i + 1], rgb[i + 2] = 8, 12, 20

    grid_col = (36, 52, 76)
    for c in range(1, cols):
        _draw_line(rgb, w, h, c * cw, 0, c * cw, h - 1, grid_col)
    for r in range(1, rows):
        _draw_line(rgb, w, h, 0, r * ch, w - 1, r * ch, grid_col)

    for idx, m in enumerate(models):
        ox = (idx % cols) * cw
        oy = (idx // cols) * ch
        lod1 = m["lods"][1]
        col = (117, 206, 200) if m["runtime_base"] == "$7240" else (169, 255, 159)
        _render_view_into(
            rgb, w, h, ox, oy, cw, ch, lod1,
            yaw_deg=35, pitch_deg=28, line_color=col,
            label=f"{m['file'].upper()} {m['name'][:12]}",
        )
    return w, h, bytes(rgb)


def render_world_contact_sheet(theater: dict[str, Any]) -> tuple[int, int, bytes]:
    """Render a contact sheet of all 3D ground, airport, ship, and landscape objects in a theater."""
    objs = theater["objects"]
    cols = 6
    rows = (len(objs) + cols - 1) // cols
    cw, ch = 136, 102
    w, h = cols * cw, rows * ch + 16
    rgb = bytearray(w * h * 3)
    for i in range(0, len(rgb), 3):
        rgb[i], rgb[i + 1], rgb[i + 2] = 8, 12, 20

    grid_col = (36, 52, 76)
    _draw_line(rgb, w, h, 0, 15, w - 1, 15, grid_col)
    for c in range(1, cols):
        _draw_line(rgb, w, h, c * cw, 16, c * cw, h - 1, grid_col)
    for r in range(1, rows):
        _draw_line(rgb, w, h, 0, 16 + r * ch, w - 1, 16 + r * ch, grid_col)

    _draw_text(
        rgb, w, h, 6, 5,
        f"{theater['file'].upper()}  {theater['theater']}  ({len(objs)} 3D GROUND/LANDSCAPE OBJECTS)",
        (169, 255, 159),
    )

    for idx, obj in enumerate(objs):
        ox = (idx % cols) * cw
        oy = 16 + (idx // cols) * ch
        lod0 = obj["lods"][0]
        is_target = obj["target_index"] > 0
        # Highlight targets in cyan/green, landscape/scenery in warm grey-yellow
        col = (117, 206, 200) if is_target else (169, 255, 159)
        if obj["target_index"] == 0 and lod0["bounds"]["max"][2] >= 64:
            col = (237, 241, 113)  # Mountains
        short_name = obj["name"][:14] if is_target else ("MOUNTAIN" if lod0["bounds"]["max"][2] >= 64 else "SCENERY")
        _render_view_into(
            rgb, w, h, ox, oy, cw, ch, lod0,
            yaw_deg=35, pitch_deg=30, line_color=col,
            label=f"{obj['addr'][1:]} {short_name}",
        )
    return w, h, bytes(rgb)


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description="Extract and preview 3D aircraft (za-zm) & theater (w0-w4) models.")
    parser.add_argument("--extract-dir", default="data/extract", help="Path to data/extract/")
    parser.add_argument("--list", action="store_true", help="List parsed 3D aircraft & theater models")
    parser.add_argument("--all", action="store_true", help="Export JSON + OBJ for all aircraft & theater models")
    parser.add_argument("--out", default="build/models", help="Output directory for JSON and OBJ files")
    parser.add_argument("--render", help="Optional output directory for wireframe preview PNGs")
    args = parser.parse_args(argv)

    extract_dir = Path(args.extract_dir)
    models = [
        parse_z_model((extract_dir / fn).read_bytes(), fn, base, aid, slug, name)
        for fn, base, aid, slug, name in AIRCRAFT_CATALOG
    ]
    theaters = [
        parse_world_models(extract_dir, tidx, fn, tname)
        for tidx, fn, tname in THEATER_NAMES
    ]

    if args.list:
        print("=== Enemy Aircraft (za-zm) ===")
        for m in models:
            l0, l1 = m["lods"]
            print(
                f"  {m['file']} (id={m['aircraft_id']:2d}, {m['runtime_base']}) "
                f"{m['name']:<18s} LOD0={l0['vertex_count']:2d}v/{l0['edge_count']:2d}e  "
                f"LOD1={l1['vertex_count']:2d}v/{l1['edge_count']:2d}e"
            )
        print("\n=== Theater Ground, Airport, Ship & Landscape Models (w0-w4) ===")
        for t in theaters:
            targets = sorted({o["name"] for o in t["objects"] if o["target_index"] > 0})
            print(
                f"  {t['file']} ({t['theater']:<14s}): {t['object_count']:2d} 3D objects "
                f"({t['placement_count']} placements, {t['shared_vertex_count']} shared verts) "
                f"targets={targets}"
            )
        return 0

    if args.all:
        out_dir = Path(args.out)
        obj_dir = out_dir / "obj"
        obj_dir.mkdir(parents=True, exist_ok=True)

        (out_dir / "aircraft.json").write_text(
            json.dumps(
                {
                    "coordinate_system": "X=+right(starboard), Y=+forward(nose), Z=+up(dorsal), signed 16-bit",
                    "models": models,
                },
                indent=2,
            )
            + "\n",
            encoding="utf-8",
        )
        for m in models:
            for lod in m["lods"]:
                obj_path = obj_dir / f"{m['file']}_{m['slug']}_lod{lod['lod']}.obj"
                obj_path.write_text(export_obj(m, lod), encoding="utf-8")

        (out_dir / "world_objects.json").write_text(
            json.dumps(
                {
                    "coordinate_system": "X=+east, Y=+north, Z=+up(elevation), signed 16-bit world units",
                    "theaters": theaters,
                },
                indent=2,
            )
            + "\n",
            encoding="utf-8",
        )
        world_obj_count = 0
        for t in theaters:
            t_dir = out_dir / "world_obj" / t["file"]
            t_dir.mkdir(parents=True, exist_ok=True)
            for obj in t["objects"]:
                lod0 = obj["lods"][0]
                safe_name = "".join(c.lower() if c.isalnum() else "_" for c in obj["name"]).strip("_")
                obj_p = t_dir / f"{obj['slug']}_{safe_name}.obj"
                fake_model = {"name": f"{t['theater']} - {obj['name']}", "file": t["file"], "slug": obj["slug"]}
                obj_p.write_text(export_obj(fake_model, lod0), encoding="utf-8")
                world_obj_count += 1

        print(
            f"Exported {len(models)} aircraft ({len(models) * 2} OBJs) and "
            f"{world_obj_count} theater 3D objects across {len(theaters)} theaters to {out_dir}"
        )

    if args.render:
        img_dir = Path(args.render)
        img_dir.mkdir(parents=True, exist_ok=True)
        for m in models:
            w, h, rgb = render_model_sheet(m)
            render_vic.write_png(img_dir / f"{m['file']}_{m['slug']}.png", w, h, rgb)
        cw, ch, crgb = render_contact_sheet(models)
        render_vic.write_png(img_dir / "all_aircraft.png", cw, ch, crgb)
        for t in theaters:
            tw, th, trgb = render_world_contact_sheet(t)
            render_vic.write_png(img_dir / f"world_{t['file']}.png", tw, th, trgb)
        print(f"Rendered {len(models) + 1 + len(theaters)} wireframe preview PNGs to {img_dir}")

    if not (args.list or args.all or args.render):
        parser.print_help()
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
