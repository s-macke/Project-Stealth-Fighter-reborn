#!/usr/bin/env python3
"""Theater world tilemap, placement table & math lookup-table extractor for C64 Project: Stealth Fighter.

Reads directly from `data/extract/` (read-only) and decodes:
  1. All 5 theaters (`w0`-`w4`, `j0`-`j4`, `f0`-`f4`):
       - 32x32 world tilemap ($1600-$19FF) & per-cell alive/destruction bitmask ($1200-$15FF)
       - 36 tile types (0..35) with Pass 1 ($1A49/$1A6D/$1AB5) & Pass 2 ($1A01/$1A25/$1A91)
         4-byte 3D placement records, plus water/crash flag ($84DF)
       - 15 target-type names ($83FE, ptrs $84C1/$84D0) & destroyed-model pointers ($1AD9/$1AE8)
       - 40 destructible target sites ($815A..$838C) & 8 hitbox size classes ($838D/$8395)
       - 12 runways / carrier decks ($83A1..$83E4)
       - Authentic 512x512 North-up tactical map PNGs rendered from each theater's `f0`-`f4`
         2x2 multicolor tile bank ($5B80-$5FFF), plus annotated target/runway overlays
  2. Math & constant lookup tables (`lt`, `mt`, `ld`):
       - `lt` (loaded at $4000, copied by SIM_INIT to $0900-$0BFF): LOG2_TABLE[256] & EXP2_TABLE[256]
       - `mt` ($7608-$77F7): ATAN_TABLE[128], ABS_SIN_TABLE[256], TAN_TABLE[64],
         throttle sprite Y table & LOD distance thresholds
       - `ld` (loaded at $6000, copied by SIM_INIT to $0200-$07FF): multicolor/hi-res pixel masks,
         cockpit lamp metadata & render-pass bitmasks

Usage:
  python3 tools/extract_world.py --list
  python3 tools/extract_world.py --all --out build/world --render build/images/maps
"""

from __future__ import annotations

import argparse
import json
import math
import struct
import sys
from pathlib import Path
from typing import Any

# Allow running as `python3 tools/extract_world.py` from repo root
sys.path.insert(0, str(Path(__file__).resolve().parent))
import extract_3d  # noqa: E402
import render_vic  # noqa: E402
import rle  # noqa: E402

THEATERS: tuple[tuple[int, str, str, tuple[int, int, int, int]], ...] = (
    # (region_idx, slug, display_name, (bg0, mc01_water, mc10_land, mc11_feature) C64 palette indices)
    (0, "libya_training", "Libya (Training)", (0, 6, 8, 9)),
    (1, "libya",          "Libya",            (0, 6, 8, 9)),
    (2, "persian_gulf",   "Persian Gulf",     (0, 6, 8, 9)),
    (3, "north_cape",     "North Cape",       (0, 6, 15, 9)),
    (4, "central_europe", "Central Europe",   (0, 6, 5, 9)),
)

W_BASE = 0x1200
J_BASE = 0x8131
TILE_COUNT = 36
MAP_DIM = 32
TARGET_SLOTS = 40
RUNWAY_SLOTS = 12


def _unpack_rle(path: Path) -> bytes:
    chunks = rle.decompress_prg(path.read_bytes())
    return chunks[0].data


def _read_j_target_names(j: bytes) -> list[str]:
    names: list[str] = []
    for k in range(15):
        lo = j[0x390 + k]
        hi = j[0x39F + k]
        addr = lo | (hi << 8)
        # Verified j0-j4 ($84C1/$84D0): pointers are pre-increment (point 1 byte before the ASCII string)
        off = addr - J_BASE + 1
        if 0 <= off < len(j):
            end = off
            # Entry 14's 13-byte text is immediately followed by $FD (ptrs[0] lo byte at $84C1)
            while end < len(j) and end - off < 14 and 0x20 <= j[end] < 0x7F:
                end += 1
            names.append(j[off:end].decode("ascii", errors="replace").strip())
        else:
            names.append("")
    return names


def decode_theater(extract_dir: Path, region_idx: int) -> dict[str, Any]:
    _, slug, name, _ = THEATERS[region_idx]
    w = _unpack_rle(extract_dir / f"w{region_idx}")
    j = _unpack_rle(extract_dir / f"j{region_idx}")

    # 32x32 grids ($1200-$15FF alive/destruction mask, $1600-$19FF tile IDs)
    alive_mask_flat = list(w[0x000:0x400])
    tilemap_flat = list(w[0x400:0x800])
    alive_mask = [alive_mask_flat[r * MAP_DIM : (r + 1) * MAP_DIM] for r in range(MAP_DIM)]
    tilemap = [tilemap_flat[r * MAP_DIM : (r + 1) * MAP_DIM] for r in range(MAP_DIM)]

    water_or_crash = list(j[0x3AE:0x3D2])  # $84DF (36 bytes)

    # 36 tile definitions: Pass 1 ($1A49/$1A6D/$1AB5) & Pass 2 ($1A01/$1A25/$1A91)
    shared_v = extract_3d.decode_world_shared_vertices(w, extract_dir=extract_dir, theater_idx=region_idx)
    tiles: list[dict[str, Any]] = []
    for tid in range(TILE_COUNT):
        p2_addr = w[0x801 + tid] | (w[0x825 + tid] << 8)
        p1_addr = w[0x849 + tid] | (w[0x86D + tid] << 8)
        c2 = w[0x891 + tid]
        c1 = w[0x8B5 + tid]

        def _decode_placements(base_addr: int, count: int) -> list[dict[str, Any]]:
            recs = []
            off0 = base_addr - W_BASE
            for k in range(count):
                o = off0 + k * 4
                b0, b1, mlo, mhi = w[o : o + 4]
                recs.append({
                    "pass_mask": b0,
                    "subtile_index": b1,
                    "offset_xyz": shared_v[b1] if b1 < len(shared_v) else [0, 0, 0],
                    "model_addr": f"${(mlo | (mhi << 8)):04X}",
                })
            return recs

        tiles.append({
            "tile_id": tid,
            "is_water_or_crash": bool(water_or_crash[tid]),
            "pass1_ptr": f"${p1_addr:04X}",
            "pass1_objects": _decode_placements(p1_addr, c1),
            "pass2_ptr": f"${p2_addr:04X}",
            "pass2_objects": _decode_placements(p2_addr, c2),
        })

    # 15 target types & destroyed-model pointers ($1AD9/$1AE8)
    target_names = _read_j_target_names(j)
    target_types = []
    for k in range(15):
        d_addr = w[0x8D9 + k] | (w[0x8E8 + k] << 8)
        target_types.append({
            "type_id": k,
            "name": target_names[k],
            "destroyed_model_addr": f"${d_addr:04X}",
        })

    # 8 target hitbox classes ($838D half-X, $8395 half-Y)
    hitbox_classes = [
        {"class_id": k, "half_x": j[0x25C + k], "half_y": j[0x264 + k]}
        for k in range(8)
    ]

    # 40 static target sites ($815A..$838C)
    num_targets = j[0x1E3] + 1  # $8314 = count - 1
    targets: list[dict[str, Any]] = []
    for s in range(TARGET_SLOTS):
        x = j[0x29 + s] | (j[0x55 + s] << 8)
        y = j[0x81 + s] | (j[0xAD + s] << 8)
        status = j[0x141 + s]       # $8272,X
        type_flags = j[0x18F + s]   # $82C0,X
        score_link = j[0x1B7 + s]   # $82E8,X
        tile_ptr = j[0x1E4 + s] | (j[0x20C + s] << 8)  # $8315/$833D
        bit_idx = j[0x234 + s]      # $8365,X
        if not any([x, y, status, type_flags]):
            continue
        tile_off = tile_ptr - 0x1600
        if 0 <= tile_off < 1024:
            t_row, t_col = divmod(tile_off, MAP_DIM)
            tid = tilemap_flat[tile_off]
        else:
            t_row, t_col, tid = -1, -1, -1
        hb_cls = (type_flags >> 3) & 0x07
        targets.append({
            "slot": s,
            "x": x,
            "y": y,
            "world_col": ((x + 0x400) >> 11) & 31,
            "world_row": ((y + 0x400) >> 11) & 31,
            "tile_ptr": f"${tile_ptr:04X}",
            "tile_col": t_col,
            "tile_row": t_row,
            "tile_id": tid,
            "mask_bit_index": bit_idx,
            "status_byte": status,
            "alive_initially": bool(status & 0x80),
            "is_hostile_flag": bool(status & 0x40),
            "type_flags": type_flags,
            "hitbox_class": hb_cls,
            "hitbox_half_x": j[0x25C + hb_cls],
            "hitbox_half_y": j[0x264 + hb_cls],
            "armor_class": type_flags & 0x07,
            "score_or_link": score_link,
        })

    # 12 runways / carrier decks ($83A1 flags, $83AD/$83C5 coords, $83DD half-sizes)
    runway_half_x = list(j[0x2AC:0x2B0])
    runway_half_y = list(j[0x2B0:0x2B4])
    runways: list[dict[str, Any]] = []
    for k in range(RUNWAY_SLOTS):
        flags = j[0x270 + k]
        x = j[0x27C + k] | (j[0x294 + k] << 8)
        y = j[0x27C + 12 + k] | (j[0x294 + 12 + k] << 8)
        if not any([flags, x, y]):
            continue
        sz_cls = flags & 0x03
        runways.append({
            "index": k,
            "flags": flags,
            "is_carrier": bool(flags & 0x80),
            "size_class": sz_cls,
            "x": x,
            "y": y,
            "half_x": runway_half_x[sz_cls],
            "half_y": runway_half_y[sz_cls],
            "world_col": ((x + 0x400) >> 11) & 31,
            "world_row": ((y + 0x400) >> 11) & 31,
        })

    player_spawn = {
        "x": j[0x28] | (j[0x54] << 8),
        "y": j[0x80] | (j[0xAC] << 8),
        "z": j[0xD8] | (j[0x104] << 8),
    }

    return {
        "region_id": region_idx,
        "slug": slug,
        "name": name,
        "w_unpacked_bytes": len(w),
        "j_unpacked_bytes": len(j),
        "map_width": MAP_DIM,
        "map_height": MAP_DIM,
        "coordinate_system": {
            "x": "0..65535 West-to-East; tile col = ((x + 0x0400) >> 11) & 31",
            "y": "0..65535 South-to-North; tile row = ((y + 0x0400) >> 11) & 31 (row 0 = South, row 31 = North)",
            "tile_size_world_units": 2048,
        },
        "player_spawn": player_spawn,
        "num_targets_header": num_targets,
        "tilemap": tilemap,
        "alive_mask": alive_mask,
        "tiles": tiles,
        "target_types": target_types,
        "hitbox_classes": hitbox_classes,
        "targets": targets,
        "runway_size_classes": [
            {"class_id": k, "half_x": runway_half_x[k], "half_y": runway_half_y[k]}
            for k in range(4)
        ],
        "runways": runways,
    }


def decode_math_tables(extract_dir: Path) -> dict[str, Any]:
    # 1. lt (768 bytes: loaded at $4000, copied by SIM_INIT $4B58 to $0900-$0BFF)
    lt = (extract_dir / "lt").read_bytes()[2:]
    log2_tbl = list(lt[0:256])
    exp2_lo = list(lt[256:512])
    exp2_hi = list(lt[512:768])
    exp2_u16 = [exp2_lo[i] | (exp2_hi[i] << 8) for i in range(256)]

    log2_max_err = max(abs(log2_tbl[x] - min(255, round(32.0 * math.log2(x)))) for x in range(1, 256))
    exp2_max_err = max(abs(exp2_u16[x] - round(256.0 * (2.0 ** (x / 32.0)))) for x in range(256))

    # 2. mt (496 bytes: loaded at $7608-$77F7)
    mt = (extract_dir / "mt").read_bytes()[2:]
    atan_tbl = list(mt[0x00:0x80])        # $7608-$7687 (128 bytes)
    abs_sin_tbl = list(mt[0x80:0x180])    # $7688-$7787 (256 bytes)
    tan_tbl = list(mt[0x180:0x1C0])       # $7788-$77C7 (64 bytes)
    throttle_spr_y = list(mt[0x1C0:0x1DE])  # $77C8-$77E5 (30 bytes: $ED..$D0)
    lod_thresholds = {
        "band_a": list(mt[0x1DE:0x1E3]),  # $77E6-$77EA: 12, 24, 48, 96, 192
        "band_b": list(mt[0x1E3:0x1E8]),  # $77EB-$77EF: 8, 16, 32, 64, 128
        "band_c": list(mt[0x1E8:0x1ED]),  # $77F0-$77F4: 4, 8, 16, 32, 64
        "extra":  list(mt[0x1ED:0x1F0]),  # $77F5-$77F7: $40, $00, $00
    }

    sin_max_err = max(abs(abs_sin_tbl[i] - round(255.0 * abs(math.sin(i * 2.0 * math.pi / 256.0)))) for i in range(256))
    tan_lo_err = max(abs(tan_tbl[i] - round(256.0 * math.tan(i * 2.0 * math.pi / 256.0))) for i in range(32))
    tan_hi_err = max(abs(tan_tbl[i] - round(math.tan(i * 2.0 * math.pi / 256.0))) for i in range(32, 64))

    # sb $A1AA/$A1B3/$A1BC compare against these columns in the resident cd image.
    cd = (extract_dir / "cd").read_bytes()[2:]
    world_lod_thresholds = [
        list(cd[addr - 0xE8CC : addr - 0xE8CC + 16]) for addr in (0xEBD0, 0xEBE0, 0xEBF0)
    ]

    # 3. ld (1536 bytes: loaded at $6000, copied by SIM_INIT $4B72 to $0200-$07FF)
    ld = (extract_dir / "ld").read_bytes()[2:]
    ld_constants = {
        "cockpit_lamp_cell_counts_02CF": list(ld[0x0CF:0x0F0]),
        "multicolor_pixel_masks_02F0":   list(ld[0x0F0:0x100]),
        "cockpit_lamp_lit_colors_03CF":  list(ld[0x1CF:0x1F0]),
        "multicolor_clear_masks_03F4":   list(ld[0x1F4:0x1FC]),
        "hires_clear_masks_04F7":        list(ld[0x2F7:0x2FF]),
        "render_pass_masks_06EF":        list(ld[0x4EF:0x4F2]),
        "render_pass_tile_starts_06F2":  list(ld[0x4F2:0x4F5]),
        "render_pass_tile_counts_06F5":  list(ld[0x4F5:0x4F8]),
    }

    # 4. Cockpit warning lamps ($C525/$C546 in sb + $02CF/$03CF in ld: all 33 lamps 0..32)
    sb = (extract_dir / "sb").read_bytes()[2:]
    cockpit_lamps = []
    for x in range(33):
        cnt = ld[0x0CF + x]
        col = ld[0x1CF + x]
        off = sb[0xC525 - 0x8503 + x]
        cells = []
        for k in range(cnt + 1):
            a = 0xC546 - 0x8503 + off + k * 2
            if a + 1 < len(sb):
                addr = sb[a] | (sb[a + 1] << 8)
                if 0xD800 <= addr < 0xDBE8:
                    r, c = divmod(addr - 0xD800, 40)
                    cells.append([r, c])
        cockpit_lamps.append({"lamp_id": x, "lit_c64_color": col, "cells_row_col": cells})

    return {
        "lt": {
            "load_addr": "$4000",
            "runtime_addr": "$0900",
            "size_bytes": len(lt),
            "log2_table": {
                "addr": "$0900",
                "formula": "min(255, round(32 * log2(x))) for x=1..255; log2[0]=0",
                "verified_max_error": log2_max_err,
                "values": log2_tbl,
            },
            "exp2_table": {
                "addr_lo": "$0A00",
                "addr_hi": "$0B00",
                "formula": "round(256 * 2^(x / 32)) for x=0..255",
                "verified_max_error": exp2_max_err,
                "values_u16": exp2_u16,
            },
        },
        "mt": {
            "runtime_addr": "$7608",
            "size_bytes": len(mt),
            "atan_table": {
                "addr": "$7608",
                "formula": "octant atan((1 + m/16) * 2^e) in 0..512 circle units (64=45deg, 128=90deg), Y=(e<<4)|m",
                "values": atan_tbl,
            },
            "abs_sin_table": {
                "addr": "$7688",
                "formula": "round(255 * |sin(i * 2*pi / 256)|) for i=0..255",
                "verified_max_error": sin_max_err,
                "values": abs_sin_tbl,
            },
            "tan_table": {
                "addr": "$7788",
                "formula": "i=0..31: round(256*tan(i*2*pi/256)); i=32..63: round(tan(i*2*pi/256))",
                "verified_max_error_lo": tan_lo_err,
                "verified_max_error_hi": tan_hi_err,
                "values": tan_tbl,
            },
            "throttle_sprite_y_77C8": throttle_spr_y,
            "lod_thresholds_77E6": lod_thresholds,
        },
        "ld": {
            "load_addr": "$6000",
            "runtime_addr": "$0200",
            "size_bytes": len(ld),
            "note": "Pages $0200-$07CF are runtime 3D tile-grid scratch arrays (X/Y/Z lo/hi); tails hold constant tables.",
            "constant_tables": ld_constants,
        },
        "world_lod_thresholds": world_lod_thresholds,
        "cockpit_lamps": cockpit_lamps,
    }


def render_theater_map(
    extract_dir: Path,
    theater: dict[str, Any],
    out_png: Path,
    annotate: bool = False,
) -> None:
    """Render 512x512 North-up tactical map from w0-w4 tilemap + f0-f4 2x2 multicolor tiles ($5B80-$5FFF)."""
    r = theater["region_id"]
    palette_idx = THEATERS[r][3]
    f_bin = _unpack_rle(extract_dir / f"f{r}")
    tilemap = theater["tilemap"]

    # Each tile = 2x2 C64 multicolor characters:
    # 1 multicolor char = 4 fat pixels (each 2px wide) x 8 rows = 8x8 square pixels
    # So 2x2 chars = 16x16 pixels per tile -> 32x32 tiles = 512x512 pixels!
    W = MAP_DIM * 16
    H = MAP_DIM * 16
    buf = bytearray(W * H * 3)

    for row in range(MAP_DIM):
        # North-up: row 31 is North (top), row 0 is South (bottom)
        py_tile = (MAP_DIM - 1 - row) * 16
        for col in range(MAP_DIM):
            px_tile = col * 16
            tid = tilemap[row][col]
            if tid >= TILE_COUNT:
                tid = 0
            # mr.asm $FEF1-$FF12: base = $5B80 (f_bin offset $380) + (tid*4 + sub_col + sub_row*2)*8
            base = 0x380 + tid * 32
            for sub_r in range(2):
                for sub_c in range(2):
                    ch_off = base + (sub_r * 2 + sub_c) * 8
                    for cy in range(8):
                        b = f_bin[ch_off + cy]
                        y = py_tile + sub_r * 8 + cy
                        for cx in range(4):
                            code = (b >> (6 - cx * 2)) & 0x03
                            c_idx = palette_idx[code]
                            x = px_tile + sub_c * 8 + cx * 2
                            render_vic._set_px(buf, W, x, y, c_idx)
                            render_vic._set_px(buf, W, x + 1, y, c_idx)

    if annotate:
        def _plot_rgb(x: int, y: int, rgb: tuple[int, int, int]) -> None:
            if 0 <= x < W and 0 <= y < H:
                o = (y * W + x) * 3
                buf[o], buf[o + 1], buf[o + 2] = rgb

        def _world_to_px(wx: int, wy: int) -> tuple[int, int]:
            # Tile (col, row) is centered at (col*2048, row*2048) -> pixel center (col*16+8, (31-row)*16+8)
            fx = ((wx + 0x400) & 0xFFFF) * W / 65536.0
            fy = H - 1 - (((wy + 0x400) & 0xFFFF) * H / 65536.0)
            return int(fx), int(fy)

        # Draw runways / carriers as cyan/white boxes
        for rw in theater["runways"]:
            cx, cy = _world_to_px(rw["x"], rw["y"])
            col_rgb = (0, 255, 255) if rw["is_carrier"] else (255, 255, 255)
            for dx in range(-4, 5):
                _plot_rgb(cx + dx, cy - 4, col_rgb)
                _plot_rgb(cx + dx, cy + 4, col_rgb)
            for dy in range(-4, 5):
                _plot_rgb(cx - 4, cy + dy, col_rgb)
                _plot_rgb(cx + 4, cy + dy, col_rgb)

        # Draw 40 target sites as red (hostile) or yellow (friendly/neutral) crosshairs
        for t in theater["targets"]:
            cx, cy = _world_to_px(t["x"], t["y"])
            col_rgb = (255, 48, 48) if t["is_hostile_flag"] else (255, 235, 64)
            for d in range(-3, 4):
                _plot_rgb(cx + d, cy, col_rgb)
                _plot_rgb(cx, cy + d, col_rgb)
            _plot_rgb(cx, cy, (255, 255, 255))

    render_vic.write_png(out_png, W, H, bytes(buf))


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        description="Extract theater tilemaps, placement tables, and math lookup tables for C64 Project: Stealth Fighter."
    )
    parser.add_argument("--extract-dir", default="data/extract", help="Path to data/extract/ (read-only)")
    parser.add_argument("--list", action="store_true", help="Print decoded theater & math table summary")
    parser.add_argument("--all", action="store_true", help="Export theaters.json, math_tables.json, and optional PNGs")
    parser.add_argument("--out", default="build/world", help="Output directory for JSON exports")
    parser.add_argument("--render", help="Output directory for 512x512 tactical map PNGs (clean + annotated)")
    args = parser.parse_args(argv)

    extract_dir = Path(args.extract_dir)
    theaters = [decode_theater(extract_dir, r) for r in range(len(THEATERS))]
    math_tables = decode_math_tables(extract_dir)

    if args.list or not (args.all or args.render):
        print("Theaters (w0-w4 + j0-j4 + f0-f4):")
        for th in theaters:
            n_p1 = sum(len(t["pass1_objects"]) for t in th["tiles"])
            n_p2 = sum(len(t["pass2_objects"]) for t in th["tiles"])
            n_water = sum(1 for row in th["tilemap"] for tid in row if tid < TILE_COUNT and th["tiles"][tid]["is_water_or_crash"])
            print(
                f"  [{th['region_id']}] {th['name']:<17s}  32x32 tiles (water/crash={n_water:3d})  "
                f"tile-objs: P1={n_p1:2d} P2={n_p2:2d}  sites={len(th['targets']):2d}  runways={len(th['runways']):2d}"
            )
        print("\nMath & Constant Lookup Tables (lt, mt, ld):")
        print(
            f"  lt ($4000->$0900): LOG2[256] (err={math_tables['lt']['log2_table']['verified_max_error']}), "
            f"EXP2_U16[256] (err={math_tables['lt']['exp2_table']['verified_max_error']})"
        )
        print(
            f"  mt ($7608):        ATAN[128], ABS_SIN[256] (err={math_tables['mt']['abs_sin_table']['verified_max_error']}), "
            f"TAN[64] (err_lo={math_tables['mt']['tan_table']['verified_max_error_lo']}, "
            f"err_hi={math_tables['mt']['tan_table']['verified_max_error_hi']}), throttle_Y[30], LOD[3x5]"
        )
        print(
            f"  ld ($6000->$0200): 6x256B scratch+constants (multicolor/hires masks, lamp tables, render-pass masks)"
        )
        if not (args.all or args.render):
            return 0

    if args.all:
        out_dir = Path(args.out)
        out_dir.mkdir(parents=True, exist_ok=True)
        (out_dir / "theaters.json").write_text(json.dumps(theaters, indent=2) + "\n", encoding="utf-8")
        (out_dir / "math_tables.json").write_text(json.dumps(math_tables, indent=2) + "\n", encoding="utf-8")
        print(f"Wrote {out_dir / 'theaters.json'} and {out_dir / 'math_tables.json'}")

    if args.render:
        render_dir = Path(args.render)
        render_dir.mkdir(parents=True, exist_ok=True)
        for th in theaters:
            p_clean = render_dir / f"theater_{th['region_id']}_{th['slug']}.png"
            p_annot = render_dir / f"theater_{th['region_id']}_{th['slug']}_annotated.png"
            render_theater_map(extract_dir, th, p_clean, annotate=False)
            render_theater_map(extract_dir, th, p_annot, annotate=True)
            print(f"Rendered {p_clean} & {p_annot}")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
