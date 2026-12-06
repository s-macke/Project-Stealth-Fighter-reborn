#!/usr/bin/env python3
"""Deterministic Web Asset Exporter for C64 Project: Stealth Fighter.

Reads strictly read-only from `data/extract/` using the existing reverse-engineering
modules (`rle`, `render_vic`, `extract_3d`, `extract_world`, `extract_missions`)
and writes all JSON data, PNG screens, RGBA cockpit overlay, tactical maps,
parallax title layers, C64 theater palettes (`in.asm` $3FB4-$4004), and `lh` HUD/effect
sprite masks into `web/public/assets/`.

Usage:
  python3 tools/export_web_assets.py
  python3 tools/export_web_assets.py --out web/public/assets
"""

from __future__ import annotations

import argparse
import json
import shutil
import struct
import sys
import zlib
from pathlib import Path

TOOLS_DIR = Path(__file__).resolve().parent
sys.path.insert(0, str(TOOLS_DIR))

import extract_3d  # noqa: E402
import extract_missions  # noqa: E402
import extract_world  # noqa: E402
import sid_frames  # noqa: E402
import render_vic  # noqa: E402


def write_rgba_png(path: Path, width: int, height: int, rgba: bytes) -> None:
    """Write an 8-bit RGBA PNG file using only Python stdlib."""
    if len(rgba) != width * height * 4:
        raise ValueError(f"Expected {width * height * 4} RGBA bytes, got {len(rgba)}")

    def chunk(tag: bytes, data: bytes) -> bytes:
        crc = zlib.crc32(tag + data) & 0xFFFFFFFF
        return struct.pack(">I", len(data)) + tag + data + struct.pack(">I", crc)

    stride = width * 4
    raw_rows = b"".join(b"\x00" + rgba[y * stride : (y + 1) * stride] for y in range(height))
    ihdr = struct.pack(">IIBBBBB", width, height, 8, 6, 0, 0, 0)
    png = (
        b"\x89PNG\r\n\x1a\n"
        + chunk(b"IHDR", ihdr)
        + chunk(b"IDAT", zlib.compress(raw_rows, level=6))
        + chunk(b"IEND", b"")
    )
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(png)


def export_cockpit_rgba(extract_dir: Path, out_path: Path) -> None:
    """Export `cp` cockpit as 320x200 RGBA PNG with rows 0..103 transparent for the 3D viewport."""
    cp_data = render_vic.load_asset_bytes(extract_dir, "cp")[0]
    if len(cp_data) < 0x2800:
        cp_data = cp_data + bytes(0x2800 - len(cp_data))
    w, h, rgb = render_vic.render_multicolor_bitmap(cp_data, bg=0)
    rgba = bytearray(w * h * 4)
    for y in range(h):
        alpha = 0 if y < 104 else 255
        for x in range(w):
            si = (y * w + x) * 3
            di = (y * w + x) * 4
            rgba[di] = rgb[si]
            rgba[di + 1] = rgb[si + 1]
            rgba[di + 2] = rgb[si + 2]
            rgba[di + 3] = alpha
    write_rgba_png(out_path, w, h, bytes(rgba))


def export_title_parallax_layers(extract_dir: Path, out_dir: Path) -> None:
    """Export scrolling mountain strip (640x80), sky/jet shimmer frames, and sky/logo sprites from `mm` + `tn`.

    Verified against `disasm/tt.asm`:
      - Sky header "PROJECT" uses VIC_BG2 = 7 (Yellow) when revealed ($2D86/$2D9F)
      - Terrain column 76 redirects to $669E per TITLE_TERRAIN_COL_PTR ($267F/$26CF)
      - "STEALTH" rests at X = 16 ($28 - 24), Y = 124; "FIGHTER(TM)" rests at X = 27 ($33 - 24), Y = 166
      - Crescent moon ($3B, light grey) and 5 X-expanded black cloud sprites ($39,$3A,$1E,$1F,$38)
        are exported as separate RGBA layers for smooth 60 FPS parallax scrolling.
    """
    mm_data = render_vic.load_asset_bytes(extract_dir, "mm")[0]
    tn_data = render_vic.load_asset_bytes(extract_dir, "tn")[0]

    mem = bytearray(65536)
    mem[0x4000 : 0x4000 + len(mm_data)] = mm_data
    mem[0x7800 : 0x7800 + len(tn_data)] = tn_data

    def draw_cell_rgb(
        buf: bytearray, w: int, cx: int, cy: int, charset_base: int, ch: int, pal4: tuple[int, int, int, int]
    ) -> None:
        glyph = mem[charset_base + ch * 8 : charset_base + ch * 8 + 8]
        for row in range(8):
            bits = glyph[row]
            py = cy * 8 + row
            for p in range(4):
                pair = (bits >> (6 - p * 2)) & 0x03
                r, g, b = render_vic.C64_PALETTE[pal4[pair]]
                for dx in (0, 1):
                    off = (py * w + cx * 8 + p * 2 + dx) * 3
                    buf[off] = r
                    buf[off + 1] = g
                    buf[off + 2] = b

    # 1. Sky + F-19 jet top 15 rows (320x120) + separate animated layers for tt.asm choreography!
    for frame in range(4):
        w, h = 320, 120
        rgb = bytearray(w * h * 3)
        for cy in range(6):
            for cx in range(40):
                draw_cell_rgb(rgb, w, cx, cy, 0x6800, mem[0x7000 + cy * 40 + cx], (6, 11, 7, 0))
        jet_charset = 0x4000 + frame * 0x0800
        for cy in range(9):
            for cx in range(40):
                ch = mem[0x6000 + (cx - 5) * 9 + cy] if 5 <= cx < 35 else 0xB7
                draw_cell_rgb(rgb, w, cx, 6 + cy, jet_charset, ch, (6, 11, 12, 0))
        render_vic.write_png(out_dir / f"title_top_{frame}.png", w, h, bytes(rgb))

        # Separate 240x72 transparent F-19 jet band for tt.asm fly-in / fly-out choreography
        jw, jh = 240, 72
        jrgba = bytearray(jw * jh * 4)
        for cy in range(9):
            for cx in range(30):
                ch = mem[0x6000 + cx * 9 + cy]
                base = jet_charset + ch * 8
                for row in range(8):
                    bits = mem[base + row]
                    py = cy * 8 + row
                    for p in range(4):
                        pair = (bits >> (6 - p * 2)) & 3
                        if pair == 0:
                            continue  # blue sky background -> transparent
                        r, g, b = render_vic.C64_PALETTE[(6, 11, 12, 0)[pair]]
                        px = cx * 8 + p * 2
                        for dx in (0, 1):
                            off = (py * jw + px + dx) * 4
                            jrgba[off], jrgba[off + 1], jrgba[off + 2], jrgba[off + 3] = r, g, b, 255
        write_rgba_png(out_dir / f"title_jet_{frame}.png", jw, jh, bytes(jrgba))

    # Separate 320x48 sky banner: hidden "PROJECT" (VIC_BG2=6) vs revealed yellow "PROJECT" (VIC_BG2=7)
    for fname, bg2 in (("title_sky_hidden.png", 6), ("title_sky_project.png", 7)):
        sw0, sh0 = 320, 48
        srgb0 = bytearray(sw0 * sh0 * 3)
        for cy in range(6):
            for cx in range(40):
                draw_cell_rgb(srgb0, sw0, cx, cy, 0x6800, mem[0x7000 + cy * 40 + cx], (6, 11, bg2, 0))
        render_vic.write_png(out_dir / fname, sw0, sh0, bytes(srgb0))

    # 2. Full 80-column scrolling mountains strip (640x80), honoring tt.asm col 76 -> $669E redirect
    mw, mh = 640, 80
    mrgb = bytearray(mw * mh * 3)
    for cy in range(10):
        for cx in range(80):
            col_addr = 0x669E if cx == 76 else (0x6400 + cx * 10)
            ch = mem[col_addr + cy]
            draw_cell_rgb(mrgb, mw, cx, cy, 0x7800, ch, (6, 11, 9, 0))
    render_vic.write_png(out_dir / "title_terrain.png", mw, mh, bytes(mrgb))

    def render_sprite_rgba(
        sdata: bytes, color_idx: int, expand_x: bool = False, expand_y: bool = False
    ) -> tuple[int, int, bytes]:
        sx = 2 if expand_x else 1
        sy = 2 if expand_y else 1
        sw, sh = 24 * sx, 21 * sy
        rgba = bytearray(sw * sh * 4)
        r, g, b = render_vic.C64_PALETTE[color_idx]
        for y in range(21):
            row_bytes = sdata[y * 3 : y * 3 + 3]
            for bx in range(3):
                bits = row_bytes[bx]
                for bit in range(8):
                    if bits & (0x80 >> bit):
                        px0 = (bx * 8 + bit) * sx
                        py0 = y * sy
                        for dy in range(sy):
                            for dx in range(sx):
                                off = ((py0 + dy) * sw + (px0 + dx)) * 4
                                rgba[off] = r
                                rgba[off + 1] = g
                                rgba[off + 2] = b
                                rgba[off + 3] = 255
        return sw, sh, bytes(rgba)

    # 3. Crescent moon sprite ($3B, light grey 15) & 5 cloud sprites ($39,$3A,$1E,$1F,$38, black 0, 2x wide)
    mw2, mh2, mrgba = render_sprite_rgba(bytes(mem[0x4000 + 0x3B * 64 : 0x4000 + 0x3C * 64]), 15)
    write_rgba_png(out_dir / "title_moon.png", mw2, mh2, mrgba)
    for idx, ptr in enumerate((0x39, 0x3A, 0x1E, 0x1F, 0x38)):
        cw, ch, crgba = render_sprite_rgba(
            bytes(mem[0x4000 + ptr * 64 : 0x4000 + (ptr + 1) * 64]), 0, expand_x=True, expand_y=False
        )
        write_rgba_png(out_dir / f"title_cloud_{idx}.png", cw, ch, crgba)

    # 4. Transparent RGBA overlay for "STEALTH" (X=16) / "FIGHTER(TM)" (X=27) red 2x sprites (320x80 for rows 15..24)
    sw, sh = 320, 80
    srgba = bytearray(sw * sh * 4)

    def blit_sprite_rgba(sdata: bytes, ox: int, oy: int, color_idx: int) -> None:
        r, g, b = render_vic.C64_PALETTE[color_idx]
        for y in range(21):
            row_bytes = sdata[y * 3 : y * 3 + 3]
            for bx in range(3):
                bits = row_bytes[bx]
                for bit in range(8):
                    if bits & (0x80 >> bit):
                        px0 = ox + (bx * 8 + bit) * 2
                        py0 = oy + y * 2
                        for dy in (0, 1):
                            for dx in (0, 1):
                                px, py = px0 + dx, py0 + dy
                                if 0 <= px < sw and 0 <= py < sh:
                                    off = (py * sw + px) * 4
                                    srgba[off] = r
                                    srgba[off + 1] = g
                                    srgba[off + 2] = b
                                    srgba[off + 3] = 255

    for idx, ptr in enumerate((0x3C, 0x3D, 0x3E, 0x3F, 0x58, 0x59)):
        sdata = bytes(mem[0x4000 + ptr * 64 : 0x4000 + (ptr + 1) * 64])
        blit_sprite_rgba(sdata, 16 + idx * 48, 124 - 120, 2)
    for idx, ptr in enumerate((0x5A, 0x5B, 0x5C, 0x5D, 0x5E, 0x5F)):
        sdata = bytes(mem[0x4000 + ptr * 64 : 0x4000 + (ptr + 1) * 64])
        blit_sprite_rgba(sdata, 27 + idx * 48, 166 - 120, 2)
    write_rgba_png(out_dir / "title_logo_overlay.png", sw, sh, bytes(srgba))

    # Separate "STEALTH" (288x42) & "FIGHTER(TM)" (288x42) RGBA banners for tt.asm fly-in choreography
    for fname, ptrs in (
        ("title_logo_stealth.png", (0x3C, 0x3D, 0x3E, 0x3F, 0x58, 0x59)),
        ("title_logo_fighter.png", (0x5A, 0x5B, 0x5C, 0x5D, 0x5E, 0x5F)),
    ):
        lw, lh = 288, 42
        lrgba = bytearray(lw * lh * 4)
        r, g, b = render_vic.C64_PALETTE[2]
        for idx, ptr in enumerate(ptrs):
            sdata = bytes(mem[0x4000 + ptr * 64 : 0x4000 + (ptr + 1) * 64])
            for y in range(21):
                row_bytes = sdata[y * 3 : y * 3 + 3]
                for bx in range(3):
                    bits = row_bytes[bx]
                    for bit in range(8):
                        if bits & (0x80 >> bit):
                            px0 = idx * 48 + (bx * 8 + bit) * 2
                            py0 = y * 2
                            for dy in (0, 1):
                                for dx in (0, 1):
                                    off = ((py0 + dy) * lw + (px0 + dx)) * 4
                                    lrgba[off], lrgba[off + 1], lrgba[off + 2], lrgba[off + 3] = r, g, b, 255
        write_rgba_png(out_dir / fname, lw, lh, bytes(lrgba))


def export_theater_palettes_json(extract_dir: Path, out_path: Path) -> None:
    """Extract verified C64 Day/Night 3D palettes from `in` ($3FB4-$4004, 5 theaters x 2 x 8 B)."""
    in_bin = (extract_dir / "in").read_bytes()[2:]
    in_base = 0x3900
    tbl_start = 0x3FB5  # 1-byte stride header at $3FB4; entries start at $3FB5
    theaters = []
    for region in range(5):
        modes = {}
        for mode_idx, mode_name in ((0, "day"), (1, "night")):
            off = (tbl_start - in_base) + (region * 2 + mode_idx) * 8
            b = list(in_bin[off : off + 8])
            # b[0]=$F12C (VIC_BG0 = draw_color 0), b[1]=$F12D (ground ScreenRAM hi=mc01, lo=mc10=draw_color 2),
            # b[2]=$F12E (water ScreenRAM hi=mc01, lo=mc10), b[3]=$F12F (sky ScreenRAM hi=mc01, lo=mc10),
            # b[4]=$F130 (ColorRAM = draw_color 3), b[5]=$F131 (HUD sprite color), b[6]=$F1BA, b[7]=$F0D4 (Left MFD)
            modes[mode_name] = {
                "raw_8bytes": b,
                "sky": (b[3] >> 4) & 0x0F,
                "ground": (b[1] >> 4) & 0x0F,
                "water": (b[2] >> 4) & 0x0F,
                "draw_colors": [
                    b[0] & 0x0F,          # draw_color 0 (VIC_BG0)
                    (b[1] >> 4) & 0x0F,   # draw_color 1 (background terrain)
                    b[1] & 0x0F,          # draw_color 2 (screen RAM low nibble)
                    b[4] & 0x0F,          # draw_color 3 (Color RAM)
                ],
                "hud_color": b[5] & 0x0F,
                "mfd_screen_ram": b[7],
            }
        theaters.append({"region_id": region, **modes})
    out_path.parent.mkdir(parents=True, exist_ok=True)
    out_path.write_text(json.dumps({"theaters": theaters}, indent=2), encoding="utf-8")


def export_d3_blueprint_json(extract_dir: Path, out_path: Path) -> None:
    """Decode `d3` ($8100-$892A) 2D pen-plotter VM commands for the animated F-19 blueprint over `wd`.

    Verified against `disasm/d3.asm`:
      - Border/divider streams `$8548` & `$859D` drawn immediately (before display enable)
      - 16 symmetric F-19 strokes from pointer table `$81BF` (each executed mirror=0 then mirror=1)
      - Final asymmetric F-19 side-elevation stream `$876E` (mirror=0)
      - Screen RAM color across all 40x25 cells of `wd` is C64 Light Blue (14, #706DEB) on Black (0).
    """
    d3 = (extract_dir / "d3").read_bytes()[2:]
    d3_base = 0x8100
    state = {
        "x_base": 0,
        "x_fine": 0,
        "y_off": 0,
        "color": 1,
        "mirror_x": 0,
        "mirror_odd": 0,
        "cur_x": 0,
        "cur_y": 0,
    }
    border_cmds: list[list[int | str]] = []
    anim_cmds: list[list[int | str]] = []

    def exec_stream(addr: int, mirror: int, out: list[list[int | str]]) -> None:
        pc = addr - d3_base
        mode: str | None = None
        while pc < len(d3):
            b = d3[pc]
            pc += 1
            if b >= 0xC8:
                if b == 0xFF:
                    mode = "move"
                elif b == 0xFE:
                    mode = "line"
                elif b == 0xFC:
                    state["color"] = d3[pc]
                    pc += 1
                    mode = "color"
                elif b == 0xFB:
                    rx = d3[pc]
                    ry = d3[pc + 1]
                    pc += 2
                    state["x_base"] = rx & 0xF8
                    state["x_fine"] = rx & 0x07
                    state["y_off"] = ry
                    mode = "color"
                elif b == 0xFA:
                    state["mirror_x"] = d3[pc]
                    state["mirror_odd"] = d3[pc + 1]
                    pc += 2
                    mode = "color"
                elif b == 0xFD:
                    mode = "color"
                else:
                    return
                continue
            if mode == "color":
                state["color"] = b
            elif mode in ("move", "line"):
                lx = (b + state["x_fine"]) & 0xFF
                ly = (d3[pc] + state["y_off"]) & 0xFF
                pc += 1

                def to_screen(x: int) -> int:
                    mx = (
                        ((2 * state["mirror_x"] - x + (1 if state["mirror_odd"] else 0)) & 0xFF)
                        if mirror
                        else x
                    )
                    return state["x_base"] + mx

                sx1, sy1 = to_screen(lx), ly
                if mode == "move":
                    out.append(["P", sx1, sy1, state["color"]])
                else:
                    sx0, sy0 = to_screen(state["cur_x"]), state["cur_y"]
                    out.append(["L", sx0, sy0, sx1, sy1, state["color"]])
                state["cur_x"], state["cur_y"] = lx, ly

    exec_stream(0x8548, 0, border_cmds)
    exec_stream(0x859D, 0, border_cmds)

    p = 0x81BF - d3_base
    while p + 1 < len(d3):
        lo, hi = d3[p], d3[p + 1]
        p += 2
        if hi == 0:
            break
        saddr = lo | (hi << 8)
        exec_stream(saddr, 0, anim_cmds)
        exec_stream(saddr, 1, anim_cmds)

    exec_stream(0x876E, 0, anim_cmds)
    out_path.parent.mkdir(parents=True, exist_ok=True)
    out_path.write_text(
        json.dumps({"width": 320, "height": 200, "fg_c64_color": 14, "border": border_cmds, "strokes": anim_cmds}),
        encoding="utf-8",
    )


def export_c64_charset_json(extract_dir: Path, out_path: Path) -> None:
    """Export authentic 1987 MicroProse C64 8x8 bitmap fonts directly from `data/extract/f0` & `am`.

    - `cockpit` (advance 6 px, height 8 px): condensed C64 HUD/MFD font from `f0` ($00-$2A, $31-$3F),
      copied by `s` from $C000 -> $5800 for in-flight displays.
    - `ui` (advance 8 px, height 8 px): full upper+lowercase C64 font from `am` ($01-$4E) + `f0` symbols.
    """
    f0 = render_vic.load_asset_bytes(extract_dir, "f0")[0]
    am = render_vic.load_asset_bytes(extract_dir, "am")[0]

    def g(buf: bytes, idx: int) -> list[int]:
        return list(buf[idx * 8 : idx * 8 + 8])

    # Supplemental crisp C64-style glyphs for ASCII punctuation not present in f0/am
    extra_6: dict[str, list[int]] = {
        " ": [0, 0, 0, 0, 0, 0, 0, 0],
        "/": [0x00, 0x0C, 0x0C, 0x18, 0x30, 0x30, 0x60, 0x00],
        "(": [0x00, 0x18, 0x30, 0x30, 0x30, 0x30, 0x18, 0x00],
        ")": [0x00, 0x30, 0x18, 0x18, 0x18, 0x18, 0x30, 0x00],
        "+": [0x00, 0x00, 0x30, 0x30, 0xFC, 0x30, 0x30, 0x00],
        "%": [0x00, 0xCC, 0xCC, 0x18, 0x30, 0xCC, 0xCC, 0x00],
        "#": [0x00, 0x48, 0xFC, 0x48, 0x48, 0xFC, 0x48, 0x00],
        "[": [0x00, 0x78, 0x60, 0x60, 0x60, 0x60, 0x78, 0x00],
        "]": [0x00, 0x78, 0x18, 0x18, 0x18, 0x18, 0x78, 0x00],
        "|": [0x00, 0x30, 0x30, 0x30, 0x30, 0x30, 0x30, 0x00],
        "_": [0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xFC, 0x00],
        "*": [0x00, 0x00, 0xCC, 0x78, 0xFC, 0x78, 0xCC, 0x00],
        "&": [0x00, 0x78, 0xCC, 0x70, 0xDC, 0xCC, 0x76, 0x00],
    }
    extra_8: dict[str, list[int]] = {
        " ": [0, 0, 0, 0, 0, 0, 0, 0],
        "+": [0x00, 0x18, 0x18, 0x7E, 0x18, 0x18, 0x00, 0x00],
        "%": [0x00, 0x62, 0x64, 0x08, 0x10, 0x26, 0x46, 0x00],
        "#": [0x00, 0x36, 0x7F, 0x36, 0x36, 0x7F, 0x36, 0x00],
        "[": [0x00, 0x3C, 0x30, 0x30, 0x30, 0x30, 0x3C, 0x00],
        "]": [0x00, 0x3C, 0x0C, 0x0C, 0x0C, 0x0C, 0x3C, 0x00],
        "|": [0x00, 0x18, 0x18, 0x18, 0x18, 0x18, 0x18, 0x00],
        "_": [0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x7E, 0x00],
        "*": [0x00, 0x00, 0x66, 0x3C, 0xFF, 0x3C, 0x66, 0x00],
    }

    cockpit: dict[str, list[int]] = dict(extra_6)
    for d in range(10):
        cockpit[chr(ord("0") + d)] = g(f0, d)
    for i in range(26):
        cockpit[chr(ord("A") + i)] = g(f0, 0x11 + i)
    cockpit[":"] = g(f0, 0x0A)
    cockpit["."] = g(f0, 0x0B)
    cockpit[","] = g(f0, 0x0C)
    cockpit["-"] = g(f0, 0x0D)
    cockpit["'"] = g(f0, 0x0E)
    cockpit["?"] = g(f0, 0x0F)
    cockpit["!"] = g(f0, 0x10)
    cockpit['"'] = g(f0, 0x31)
    cockpit["°"] = g(f0, 0x34)
    cockpit[";"] = g(f0, 0x3B)
    cockpit["<"] = g(f0, 0x3C)
    cockpit["="] = g(f0, 0x3D)
    cockpit[">"] = g(f0, 0x3E)

    ui: dict[str, list[int]] = dict(extra_8)
    for i in range(26):
        ui[chr(ord("A") + i)] = g(am, 0x01 + i)
        ui[chr(ord("a") + i)] = g(am, 0x2C + i)
    for d in range(10):
        ui[chr(ord("0") + d)] = g(am, 0x1B + d)
    ui["."] = g(am, 0x25)
    ui[","] = g(am, 0x26)
    ui["-"] = g(am, 0x27)
    ui[":"] = g(am, 0x2A)
    ui["'"] = g(am, 0x2B)
    ui[";"] = g(am, 0x46)
    ui["&"] = g(am, 0x4B)
    ui["("] = g(am, 0x4C)
    ui[")"] = g(am, 0x4D)
    ui["/"] = g(am, 0x4E)
    ui["!"] = g(f0, 0x30)
    ui['"'] = g(f0, 0x31)
    ui["°"] = g(f0, 0x34)
    ui["<"] = g(f0, 0x3C)
    ui["="] = g(f0, 0x3D)
    ui[">"] = g(f0, 0x3E)
    ui["?"] = g(f0, 0x3F)

    out_path.parent.mkdir(parents=True, exist_ok=True)
    out_path.write_text(
        json.dumps(
            {
                "cockpit_advance": 7,
                "ui_advance": 8,
                "height": 8,
                "cockpit": cockpit,
                "ui": ui,
            }
        ),
        encoding="utf-8",
    )


def export_lh_sprites_json(extract_dir: Path, out_path: Path) -> None:
    """Decode all 62 compressed 24x21 HUD/effect sprites from `lh` ($E000) into JSON bitmasks."""
    data = render_vic.load_asset_bytes(extract_dir, "lh")[0]
    sprites: list[list[int]] = []
    for i in range(62):
        ptr = data[i * 2] | (data[i * 2 + 1] << 8)
        off = ptr - 0xE000
        lead = data[off]
        copy_n = data[off + 1]
        raw = bytearray(63)
        if lead + copy_n <= 63:
            raw[lead : lead + copy_n] = data[off + 3 : off + 3 + copy_n]
        rows: list[int] = []
        for y in range(21):
            b0, b1, b2 = raw[y * 3], raw[y * 3 + 1], raw[y * 3 + 2]
            rows.append((b0 << 16) | (b1 << 8) | b2)
        sprites.append(rows)
    out_path.parent.mkdir(parents=True, exist_ok=True)
    out_path.write_text(json.dumps({"width": 24, "height": 21, "sprites": sprites}), encoding="utf-8")


def export_cockpit_sprites_json(extract_dir: Path, out_path: Path) -> None:
    """Export authentic C64 cockpit hardware sprite bitmasks (`is[7]` throttle knob,
    `mr:$FFA0` 8-dir F-19 map icons, `ld:$06F8/$07EF/$07F7` 8-dir radar scope icons)."""
    is_data = render_vic.load_asset_bytes(extract_dir, "is")[0]
    mr_data = render_vic.load_asset_bytes(extract_dir, "mr")[0]
    ld_data = render_vic.load_asset_bytes(extract_dir, "ld")[0]

    # is[7] ($EDC0): 24x21 throttle handle knob
    raw7 = is_data[7 * 64 : 7 * 64 + 63]
    throttle_knob: list[int] = []
    for y in range(21):
        throttle_knob.append((raw7[y * 3] << 16) | (raw7[y * 3 + 1] << 8) | raw7[y * 3 + 2])

    # mr:$FFA0 (offset $0DD8 from $F1C8): 8 directions x 8 bytes F-19 tactical map silhouettes
    mr_off = 0xFFA0 - 0xF1C8
    f19_map_icons = [list(mr_data[mr_off + d * 8 : mr_off + (d + 1) * 8]) for d in range(8)]

    # ld:$06F8 / $07EF / $07F7 (base $0200): 8 directions x 3 rows enemy radar vector chevrons
    o0 = 0x06F8 - 0x0200
    o1 = 0x07EF - 0x0200
    o2 = 0x07F7 - 0x0200
    radar_dir_icons = [[ld_data[o0 + d], ld_data[o1 + d], ld_data[o2 + d]] for d in range(8)]

    out_path.parent.mkdir(parents=True, exist_ok=True)
    out_path.write_text(
        json.dumps(
            {
                "throttle_knob": throttle_knob,
                "f19_map_icons": f19_map_icons,
                "radar_dir_icons": radar_dir_icons,
            }
        ),
        encoding="utf-8",
    )


def export_c64_texts_json(extract_dir: Path, out_path: Path) -> None:
    """Extract authentic C64 boot intro pages, `cr` credits (`stealth fighter` Stage 3),
    and all 18 Armory weapon + 20 Mission Setup descriptions & Risk table from `st`."""
    import rle

    parts = rle.unpack_stealth_fighter((extract_dir / "stealth fighter").read_bytes())
    boot_addr, boot_body = parts["boot_loader_c000"]

    def read_boot_lines(a0: int, a1: int) -> list[str]:
        raw = boot_body[a0 - boot_addr : a1 - boot_addr]
        out = []
        for b in raw:
            if b == 0:
                break
            if b == 0x0D:
                out.append("\n")
            elif 32 <= b <= 126:
                out.append(chr(b))
        return "".join(out).split("\n")

    boot_page1 = read_boot_lines(0xC3F7, 0xC492)
    boot_page2 = read_boot_lines(0xC493, 0xC693)
    cr_credits = read_boot_lines(0xC694, 0xC7AE)

    st = render_vic.load_asset_bytes(extract_dir, "st")[0]

    def read_st_ptr(idx: int) -> str:
        o = 0x197D - 0x0900 + idx * 2
        ptr = st[o] | (st[o + 1] << 8)
        p = ptr - 0x0900
        # Pointer entries for setup descriptions point 1 byte before text (`JSR $93C0` pre-increments)
        if st[p] == 0 or st[p] < 0x20:
            p += 1
        out = []
        while p < len(st) and st[p] != 0:
            b = st[p]
            if b == 0x0D:
                out.append("\n")
            elif b >= 0x20:
                c = b & 0x7F
                if c == ord("@"):
                    out.append("°")
                elif 32 <= c <= 126:
                    out.append(chr(c))
            p += 1
        return "".join(out).strip()

    def read_st_addr(addr: int) -> str:
        p = addr - 0x0900
        out = []
        while p < len(st) and st[p] != 0:
            b = st[p]
            if 32 <= (b & 0x7F) <= 126:
                out.append(chr(b & 0x7F))
            p += 1
        return "".join(out).strip()

    # Exact `D_197D` pointer mapping verified against `st.asm`
    weapon_indices = list(range(36, 45)) + list(range(46, 55))
    weapon_descriptions = [read_st_ptr(i) for i in weapon_indices]

    w_off = 0x157F - 0x0900
    risk_weights = {
        "regions": list(st[w_off : w_off + 5]),
        "tensions": list(st[w_off + 5 : w_off + 8]),
        "categories": list(st[w_off + 8 : w_off + 10]),
        "qualities": list(st[w_off + 10 : w_off + 13]),
        "landings": list(st[w_off + 13 : w_off + 16]),
    }
    risk_labels = [read_st_addr(a) for a in (0x3269, 0x3278, 0x3287, 0x3296, 0x32A5)]

    out_path.parent.mkdir(parents=True, exist_ok=True)
    out_path.write_text(
        json.dumps(
            {
                "boot_page1": boot_page1,
                "boot_page2": boot_page2,
                "cr_credits": cr_credits,
                "setup_descriptions": {
                    "regions": [read_st_ptr(i) for i in range(18, 23)],
                    "tensions": [read_st_ptr(i) for i in range(23, 26)],
                    "categories_cold_war": [read_st_ptr(26), read_st_ptr(27)],
                    "categories_war": [read_st_ptr(34), read_st_ptr(35)],
                    "categories_training": [read_st_ptr(56), read_st_ptr(57), read_st_ptr(58)],
                    "qualities": [read_st_ptr(i) for i in range(28, 31)],
                    "landings": [read_st_ptr(i) for i in range(31, 34)],
                },
                "weapon_descriptions": weapon_descriptions,
                "risk_labels": risk_labels,
                "risk_weights": risk_weights,
            },
            indent=2,
        ),
        encoding="utf-8",
    )


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description="Export all C64 assets for the Web port.")
    parser.add_argument("--extract-dir", default="data/extract", help="Path to read-only data/extract/")
    parser.add_argument("--out", default="web/public/assets", help="Output assets directory")
    args = parser.parse_args(argv)

    extract_dir = Path(args.extract_dir)
    out_dir = Path(args.out)
    data_dir = out_dir / "data"
    img_dir = out_dir / "images"
    data_dir.mkdir(parents=True, exist_ok=True)
    img_dir.mkdir(parents=True, exist_ok=True)

    print("[1/5] Exporting 3D aircraft & theater models (incl. destroyed craters)...")
    extract_3d.main(["--extract-dir", str(extract_dir), "--all", "--out", str(data_dir)])
    for obj_sub in ("obj", "world_obj"):
        p = data_dir / obj_sub
        if p.exists():
            shutil.rmtree(p)

    print("[2/5] Exporting theater tilemaps, targets, runways, 33 lamps, math tables & tactical maps...")
    maps_dir = img_dir / "maps"
    extract_world.main([
        "--extract-dir", str(extract_dir),
        "--all",
        "--out", str(data_dir),
        "--render", str(maps_dir),
    ])
    for ann in maps_dir.glob("*_annotated.png"):
        ann.unlink()

    print("[3/5] Exporting weapons, enemies, mission configs & C64 theater palettes...")
    extract_missions.main(["--extract-dir", str(extract_dir), "--all", "--out", str(data_dir)])
    export_theater_palettes_json(extract_dir, data_dir / "palettes.json")

    print("[4/5] Exporting VIC-II screens, bitmaps, minimaps & RGBA cockpit...")
    bitmaps_no_cp = tuple(b for b in render_vic.MULTICOLOR_BITMAPS if b != "cp")
    groups = [
        ("screens", render_vic.CHARSET_SCREENS),
        ("bitmaps", (*bitmaps_no_cp, "bq", *render_vic.HIRES_BITMAPS, *render_vic.SPECIAL_SCREENS)),
        ("minimaps", render_vic.MINIMAPS),
    ]
    for sub, names in groups:
        for name in names:
            render_vic.render_single(extract_dir, name, img_dir / sub / f"{name}.png", bg=0)
    export_cockpit_rgba(extract_dir, img_dir / "bitmaps" / "cp_panel.png")
    old_cp = img_dir / "bitmaps" / "cp.png"
    if old_cp.exists():
        old_cp.unlink()

    print("[5/5] Exporting title parallax layers, d3 F-19 blueprint, C64 charsets & 62 lh HUD/effect sprites...")
    sid_frames.export_music(extract_dir, data_dir / "ms_sid_frames.json")
    export_title_parallax_layers(extract_dir, img_dir / "title")
    export_d3_blueprint_json(extract_dir, data_dir / "d3_blueprint.json")
    export_c64_charset_json(extract_dir, data_dir / "c64_charset.json")
    export_lh_sprites_json(extract_dir, data_dir / "lh_sprites.json")
    export_cockpit_sprites_json(extract_dir, data_dir / "cockpit_sprites.json")
    export_c64_texts_json(extract_dir, data_dir / "c64_texts.json")

    print(f"Done! Web assets written to {out_dir}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
