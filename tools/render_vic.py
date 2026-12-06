#!/usr/bin/env python3
"""VIC-II graphics decoder and PNG exporter for C64 Project: Stealth Fighter.

Pure-Python (zero external dependencies) renderer using the Pepto/Colodore C64 16-color palette.
Reads directly from `data/extract/` (using `tools/rle.py` for RLE-packed assets) and exports PNGs:
  - 9 character-mode UI/debriefing screens: am, cb, cl, nb, gd, bd, gr, dh, ts
  - 17 multicolor full-screen bitmaps: rc, r0-r6, l0-l4, bq (3 chunks), wd, cp, mm
  - 2 hi-res bitmaps: cr, lg
  - 6 character/tile sets: tn, f0-f4
  - 1 hardware sprite bank: is (8 x 24x21 sprites)
  - 5 theater mini-maps: m0-m4 (560 B = 10x7 multicolor bitmap cells)

Usage:
  python3 tools/render_vic.py --all --out build/images
  python3 tools/render_vic.py --file am --out am.png
  python3 tools/render_vic.py --composite r6 l4 --out promo.png
"""

from __future__ import annotations

import argparse
import struct
import sys
import zlib
from pathlib import Path

# Allow running both as `python3 tools/render_vic.py` and `import tools.render_vic`
sys.path.insert(0, str(Path(__file__).resolve().parent))
import rle  # noqa: E402

# Colodore C64 16-color palette (RGB tuples)
C64_PALETTE: list[tuple[int, int, int]] = [
    (0x00, 0x00, 0x00),  # 0  Black
    (0xFF, 0xFF, 0xFF),  # 1  White
    (0x81, 0x33, 0x38),  # 2  Red
    (0x75, 0xCE, 0xC8),  # 3  Cyan
    (0x8E, 0x3C, 0x97),  # 4  Purple
    (0x56, 0xAC, 0x4D),  # 5  Green
    (0x2E, 0x2C, 0x9B),  # 6  Blue
    (0xED, 0xF1, 0x71),  # 7  Yellow
    (0x8E, 0x50, 0x29),  # 8  Orange
    (0x55, 0x38, 0x00),  # 9  Brown
    (0xC4, 0x6C, 0x71),  # 10 Light Red
    (0x4A, 0x4A, 0x4A),  # 11 Dark Grey
    (0x7B, 0x7B, 0x7B),  # 12 Medium Grey
    (0xA9, 0xFF, 0x9F),  # 13 Light Green
    (0x70, 0x6D, 0xEB),  # 14 Light Blue
    (0xB2, 0xB2, 0xB2),  # 15 Light Grey
]

CHARSET_SCREENS = ("am", "cb", "cl", "nb", "gd", "bd", "gr", "dh", "ts")
MULTICOLOR_BITMAPS = (
    "rc",
    "r0", "r1", "r2", "r3", "r4", "r5", "r6",
    "l0", "l1", "l2", "l3", "l4",
    "cp",
)
HIRES_BITMAPS = ("cr", "lg")
SPECIAL_SCREENS = ("wd", "mm")
CHARSETS = ("tn", "f0", "f1", "f2", "f3", "f4")
MINIMAPS = ("m0", "m1", "m2", "m3", "m4")


def write_png(path: Path, width: int, height: int, rgb: bytes) -> None:
    """Write an 8-bit RGB PNG file using only Python stdlib (`zlib` + `struct`)."""
    if len(rgb) != width * height * 3:
        raise ValueError(f"Expected {width * height * 3} RGB bytes, got {len(rgb)}")

    def chunk(tag: bytes, data: bytes) -> bytes:
        crc = zlib.crc32(tag + data) & 0xFFFFFFFF
        return struct.pack(">I", len(data)) + tag + data + struct.pack(">I", crc)

    stride = width * 3
    raw_rows = b"".join(b"\x00" + rgb[y * stride : (y + 1) * stride] for y in range(height))
    ihdr = struct.pack(">IIBBBBB", width, height, 8, 2, 0, 0, 0)
    png = (
        b"\x89PNG\r\n\x1a\n"
        + chunk(b"IHDR", ihdr)
        + chunk(b"IDAT", zlib.compress(raw_rows, level=6))
        + chunk(b"IEND", b"")
    )
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(png)


def _set_px(buf: bytearray, width: int, x: int, y: int, color_idx: int) -> None:
    r, g, b = C64_PALETTE[color_idx & 0x0F]
    off = (y * width + x) * 3
    buf[off] = r
    buf[off + 1] = g
    buf[off + 2] = b


def render_charset_screen(data: bytes) -> tuple[int, int, bytes]:
    """Render a 4,096-byte MicroProse VIC-II multicolor character screen (320x200).

    Layout:
      $0000-$07FF: 256 x 8-byte custom character set
      $0800-$0BE7: 40x25 Screen RAM
      $0BE8-$0BEB: VIC-II color registers ($D020 border, $D021 bg, $D022 mc1, $D023 mc2)
      $0C00-$0FE7: 40x25 Color RAM (bit 3 enables multicolor mode per cell)
    """
    if len(data) < 0x0FE8:
        raise ValueError(f"Expected 4096-byte charset screen, got {len(data)}")

    charset = data[0x0000:0x0800]
    screen = data[0x0800:0x0BE8]
    bg = data[0x0BE9] & 0x0F
    mc1 = data[0x0BEA] & 0x0F
    mc2 = data[0x0BEB] & 0x0F
    color = data[0x0C00:0x0FE8]

    w, h = 320, 200
    rgb = bytearray(w * h * 3)

    for cy in range(25):
        for cx in range(40):
            idx = cy * 40 + cx
            ch = screen[idx]
            col_byte = color[idx]
            is_mc = bool(col_byte & 0x08)
            fg = col_byte & 0x07
            glyph = charset[ch * 8 : ch * 8 + 8]

            for row in range(8):
                bits = glyph[row]
                py = cy * 8 + row
                if is_mc:
                    for p in range(4):
                        pair = (bits >> (6 - p * 2)) & 0x03
                        c = (bg, mc1, mc2, fg)[pair]
                        px = cx * 8 + p * 2
                        _set_px(rgb, w, px, py, c)
                        _set_px(rgb, w, px + 1, py, c)
                else:
                    for bit in range(8):
                        c = fg if (bits & (0x80 >> bit)) else bg
                        _set_px(rgb, w, cx * 8 + bit, py, c)
    return w, h, bytes(rgb)


def render_multicolor_bitmap(
    data: bytes, bg: int = 0, hires_split_row: int | None = None
) -> tuple[int, int, bytes]:
    """Render a 10 KB VIC-II multicolor bitmap (320x200).

    Layout:
      $0000-$1F3F: 8,000-byte bitmap (40x25 cells x 8 rows)
      $2000-$23E7: 1,000-byte Screen RAM (hi nibble = %01, lo nibble = %10)
      $2400-$27E7: 1,000-byte Color RAM (lo nibble = %11)
    Optional `hires_split_row` emulates a raster-split IRQ switching to hi-res monochrome
    bitmap mode (`$C8`) at `cy >= hires_split_row` (e.g., `rc` rescue screen at row 20).
    """
    if len(data) < 0x27E8:
        raise ValueError(f"Expected >= 10216 bytes for multicolor bitmap, got {len(data)}")

    bitmap = data[0x0000:0x1F40]
    screen = data[0x2000:0x23E8]
    color = data[0x2400:0x27E8]

    w, h = 320, 200
    rgb = bytearray(w * h * 3)

    for cy in range(25):
        use_hires = hires_split_row is not None and cy >= hires_split_row
        for cx in range(40):
            cell = cy * 40 + cx
            sc = screen[cell]
            base = cell * 8
            if use_hires:
                fg_c = (sc >> 4) & 0x0F
                bg_c = sc & 0x0F
                for row in range(8):
                    bits = bitmap[base + row]
                    py = cy * 8 + row
                    for bit in range(8):
                        c = fg_c if (bits & (0x80 >> bit)) else bg_c
                        _set_px(rgb, w, cx * 8 + bit, py, c)
            else:
                c01 = (sc >> 4) & 0x0F
                c10 = sc & 0x0F
                c11 = color[cell] & 0x0F
                palette4 = (bg & 0x0F, c01, c10, c11)
                for row in range(8):
                    bits = bitmap[base + row]
                    py = cy * 8 + row
                    for p in range(4):
                        pair = (bits >> (6 - p * 2)) & 0x03
                        c = palette4[pair]
                        px = cx * 8 + p * 2
                        _set_px(rgb, w, px, py, c)
                        _set_px(rgb, w, px + 1, py, c)
    return w, h, bytes(rgb)


def render_hires_bitmap(
    data: bytes,
    fg: int = 1,
    bg: int = 0,
    screen_ram: bytes | None = None,
) -> tuple[int, int, bytes]:
    """Render an 8,000-byte (or 8,192-byte) VIC-II hi-res 1-bit bitmap (320x200).

    If `screen_ram` (1,000 bytes) is provided, each 8x8 cell uses hi-nibble as fg and lo-nibble as bg.
    """
    if len(data) < 8000:
        raise ValueError(f"Expected >= 8000 bytes for hi-res bitmap, got {len(data)}")

    w, h = 320, 200
    rgb = bytearray(w * h * 3)
    for cy in range(25):
        for cx in range(40):
            cell = cy * 40 + cx
            if screen_ram is not None:
                sc = screen_ram[cell]
                cell_fg = (sc >> 4) & 0x0F
                cell_bg = sc & 0x0F
            else:
                cell_fg, cell_bg = fg, bg
            base = cell * 8
            for row in range(8):
                bits = data[base + row]
                py = cy * 8 + row
                for bit in range(8):
                    c = cell_fg if (bits & (0x80 >> bit)) else cell_bg
                    _set_px(rgb, w, cx * 8 + bit, py, c)
    return w, h, bytes(rgb)


def render_wd(data: bytes) -> tuple[int, int, bytes]:
    """Render `wd` (loaded to $9800): $0000-$03E7 Screen RAM + $0800-$273F Hi-res bitmap."""
    if len(data) < 0x2740:
        data = data + bytes(0x2740 - len(data))
    return render_hires_bitmap(data[0x0800:0x2740], screen_ram=data[0x0000:0x03E8])


def _blit_sprite(
    rgb: bytearray,
    width: int,
    height: int,
    sdata: bytes,
    ox: int,
    oy: int,
    color_idx: int,
    expand_x: bool = False,
    expand_y: bool = False,
) -> None:
    sx = 2 if expand_x else 1
    sy = 2 if expand_y else 1
    for y in range(21):
        row_bytes = sdata[y * 3 : y * 3 + 3]
        for bx in range(3):
            bits = row_bytes[bx]
            for bit in range(8):
                if bits & (0x80 >> bit):
                    px0 = ox + (bx * 8 + bit) * sx
                    py0 = oy + y * sy
                    for dy in range(sy):
                        for dx in range(sx):
                            px, py = px0 + dx, py0 + dy
                            if 0 <= px < width and 0 <= py < height:
                                _set_px(rgb, width, px, py, color_idx)


def render_mm(
    mm_data: bytes,
    tn_data: bytes | None = None,
    include_sprites: bool = True,
) -> tuple[int, int, bytes]:
    """Render the composite 320x200 *Project: Stealth Fighter* animated title screen from `mm` + `tn`.

    Per `tt` ($2000-$3039) raster splits in VIC Bank 1 ($4000-$7FFF):
      - Rows 0-5   ($7000 screen, $6800 charset): "PROJECT" sky banner (bg=6, mc1=11, mc2=14, fg=0)
      - Rows 6-14  ($6000 31x9 column map, $4000-$5800 4 shimmer charsets): F-19 Stealth Fighter (bg=6, mc1=11, mc2=12, fg=0)
      - Rows 15-24 ($6400 80x10 column map, $7800 `tn` charset): scrolling mountains (bg=6, mc1=11, mc2=9, fg=0)
      - Sprites embedded in `mm`: crescent moon ($3B, light grey), "STEALTH" ($3C-$3F,$58,$59 at Y=$AE, red 2x),
        and "FIGHTER(TM)" ($5A-$5F at Y=$D8, red 2x).
    """
    if len(mm_data) < 0x3100:
        raise ValueError(f"Expected 12544 bytes for mm, got {len(mm_data)}")

    mem = bytearray(65536)
    mem[0x4000 : 0x4000 + len(mm_data)] = mm_data
    if tn_data is not None:
        mem[0x7800 : 0x7800 + len(tn_data)] = tn_data

    w, h = 320, 200
    rgb = bytearray(w * h * 3)

    def draw_cell(cx: int, cy: int, charset_base: int, ch: int, pal4: tuple[int, int, int, int]) -> None:
        glyph = mem[charset_base + ch * 8 : charset_base + ch * 8 + 8]
        for row in range(8):
            bits = glyph[row]
            py = cy * 8 + row
            for p in range(4):
                pair = (bits >> (6 - p * 2)) & 0x03
                c = pal4[pair]
                _set_px(rgb, w, cx * 8 + p * 2, py, c)
                _set_px(rgb, w, cx * 8 + p * 2 + 1, py, c)

    # Rows 0-5: "PROJECT" sky header (tt.asm $2D86/$2D9F sets VIC_BG2 = 7 Yellow when revealed)
    for cy in range(6):
        for cx in range(40):
            draw_cell(cx, cy, 0x6800, mem[0x7000 + cy * 40 + cx], (6, 11, 7, 0))

    # Rows 6-14: F-19 Stealth Fighter (30 visible cols from 31x9 column-major map at $6000)
    for cy in range(9):
        for cx in range(40):
            ch = mem[0x6000 + (cx - 5) * 9 + cy] if 5 <= cx < 35 else 0xB7
            draw_cell(cx, 6 + cy, 0x4000, ch, (6, 11, 12, 0))

    # Rows 15-24: Scrolling terrain mountains (first 40 of 80x10 column-major map at $6400, charset `tn` at $7800)
    for cy in range(10):
        for cx in range(40):
            ch = mem[0x6400 + cx * 10 + cy] if tn_data is not None else 0xB7
            draw_cell(cx, 15 + cy, 0x7800 if tn_data is not None else 0x4000, ch, (6, 11, 9, 0))

    if include_sprites:
        # Crescent moon sprite ($3B) in upper right sky (light grey, 1x)
        _blit_sprite(rgb, w, h, bytes(mem[0x4000 + 0x3B * 64 : 0x4000 + 0x3C * 64]), 276, 36, 15)
        # "STEALTH" 6x 2x-expanded red sprites at Y=$AE -> screen Y=124 (centered: x=16 + i*48)
        for idx, ptr in enumerate((0x3C, 0x3D, 0x3E, 0x3F, 0x58, 0x59)):
            sdata = bytes(mem[0x4000 + ptr * 64 : 0x4000 + (ptr + 1) * 64])
            _blit_sprite(rgb, w, h, sdata, 16 + idx * 48, 124, 2, expand_x=True, expand_y=True)
        # "FIGHTER(TM)" 6x 2x-expanded red sprites at Y=$D8 -> screen Y=166, X=$33 -> 27 (tt.asm $2979)
        for idx, ptr in enumerate((0x5A, 0x5B, 0x5C, 0x5D, 0x5E, 0x5F)):
            sdata = bytes(mem[0x4000 + ptr * 64 : 0x4000 + (ptr + 1) * 64])
            _blit_sprite(rgb, w, h, sdata, 27 + idx * 48, 166, 2, expand_x=True, expand_y=True)

    return w, h, bytes(rgb)


def render_lh_sprites(lh_data: bytes) -> tuple[int, int, bytes]:
    """Unpack and render all compressed 24x21 HUD/cockpit hardware sprites from `lh` ($E000)."""
    ptrs: list[int] = []
    first_tgt = 0xFFFF
    for i in range(0, min(128, len(lh_data) - 1), 2):
        addr = lh_data[i] | (lh_data[i + 1] << 8)
        if 0xE000 + i >= first_tgt:
            break
        if 0xE000 <= addr < 0xE000 + len(lh_data):
            ptrs.append(addr)
            if addr < first_tgt:
                first_tgt = addr
        else:
            break
    unpacked = bytearray()
    for p in ptrs:
        o = p - 0xE000
        lead_z, n_copy, tail_z = lh_data[o], lh_data[o + 1], lh_data[o + 2]
        spr = bytes(lead_z) + lh_data[o + 3 : o + 3 + n_copy] + bytes(tail_z)
        spr = (spr + bytes(64))[:64]
        unpacked.extend(spr)
    return render_sprites(bytes(unpacked), fg=1, bg=0, border=11)


def render_mm_sprites(mm_data: bytes) -> tuple[int, int, bytes]:
    """Extract and render the 18 hardware sprites embedded inside `mm` (clouds, moon, STEALTH FIGHTER)."""
    ptrs = (0x1E, 0x1F, *range(0x38, 0x40), *range(0x58, 0x60))
    spr_bytes = b"".join(mm_data[p * 64 : (p + 1) * 64] for p in ptrs)
    return render_sprites(spr_bytes)


def render_charset_sheet(data: bytes, fg: int = 1, bg: int = 0) -> tuple[int, int, bytes]:
    """Render a 2,048-byte C64 character set (256 glyphs) as a 16x16 grid (128x128)."""
    n_chars = min(256, len(data) // 8)
    w, h = 128, 128
    rgb = bytearray(w * h * 3)
    for idx in range(n_chars):
        gx = (idx % 16) * 8
        gy = (idx // 16) * 8
        for row in range(8):
            bits = data[idx * 8 + row]
            for bit in range(8):
                c = fg if (bits & (0x80 >> bit)) else bg
                _set_px(rgb, w, gx + bit, gy + row, c)
    return w, h, bytes(rgb)


def render_sprites(data: bytes, fg: int = 1, bg: int = 0, border: int = 11) -> tuple[int, int, bytes]:
    """Render C64 64-byte hardware sprites (24x21 each) as a 4x2 grid sprite sheet."""
    n_sprites = len(data) // 64
    cols = min(4, max(1, n_sprites))
    rows = (n_sprites + cols - 1) // cols
    cell_w, cell_h = 26, 23
    w, h = cols * cell_w, rows * cell_h
    rgb = bytearray(w * h * 3)

    # Fill background with subtle cell separator color
    for y in range(h):
        for x in range(w):
            _set_px(rgb, w, x, y, border)

    for s in range(n_sprites):
        ox = (s % cols) * cell_w + 1
        oy = (s // cols) * cell_h + 1
        sdata = data[s * 64 : s * 64 + 63]
        for y in range(21):
            row_bytes = sdata[y * 3 : y * 3 + 3]
            for bx in range(3):
                bits = row_bytes[bx]
                for bit in range(8):
                    c = fg if (bits & (0x80 >> bit)) else bg
                    _set_px(rgb, w, ox + bx * 8 + bit, oy + y, c)
    return w, h, bytes(rgb)


def render_minimap(data: bytes, cols: int = 10, rows: int = 7) -> tuple[int, int, bytes]:
    """Render a 560-byte theater mini-map (`m0`-`m4`, 70 x 8-byte multicolor cells -> 80x56)."""
    palette4 = (0, 6, 5, 15)  # Black, Blue (water), Green (land), Light Grey (features)
    w, h = cols * 8, rows * 8
    rgb = bytearray(w * h * 3)
    for cy in range(rows):
        for cx in range(cols):
            base = (cy * cols + cx) * 8
            if base + 8 > len(data):
                break
            for row in range(8):
                bits = data[base + row]
                py = cy * 8 + row
                for p in range(4):
                    pair = (bits >> (6 - p * 2)) & 0x03
                    c = palette4[pair]
                    px = cx * 8 + p * 2
                    _set_px(rgb, w, px, py, c)
                    _set_px(rgb, w, px + 1, py, c)
    return w, h, bytes(rgb)


def load_asset_bytes(extract_dir: Path, name: str) -> list[bytes]:
    """Load and (if RLE-compressed) unpack a file from `data/extract/`."""
    raw = (extract_dir / name).read_bytes()
    if rle.is_standard_rle(raw):
        return [ch.data for ch in rle.decompress_prg(raw)]
    return [raw[2:]]


def composite_rank_medal(rank_data: bytes, medal_data: bytes) -> bytes:
    """Composite a medal overlay (`l0`-`l4`) onto the left pane of a rank screen (`r0`-`r6`)."""
    out = bytearray(rank_data)
    for cy in range(16):
        for cx in range(20):
            cell = cy * 40 + cx
            out[cell * 8 : cell * 8 + 8] = medal_data[cell * 8 : cell * 8 + 8]
            out[0x2000 + cell] = medal_data[0x2000 + cell]
            out[0x2400 + cell] = medal_data[0x2400 + cell]
    return bytes(out)


def render_single(extract_dir: Path, name: str, out_path: Path, bg: int = 0) -> list[Path]:
    """Render one named asset from `data/extract/` to PNG file(s)."""
    written: list[Path] = []
    if name == "mm_sprites":
        mm_data = load_asset_bytes(extract_dir, "mm")[0]
        w, h, rgb = render_mm_sprites(mm_data)
        write_png(out_path, w, h, rgb)
        written.append(out_path)
        return written

    streams = load_asset_bytes(extract_dir, name)

    if name == "bq":
        base_frame = streams[0]
        for idx, data in enumerate(streams):
            # Per `ng` ($A726/$A75D/$A7CE), chunks 1 and 2 are XOR deltas against chunk 0
            if idx > 0:
                data = bytes(a ^ b for a, b in zip(base_frame, data))
            w, h, rgb = render_multicolor_bitmap(data, bg=bg)
            p = out_path.with_name(f"{out_path.stem}_{idx}.png")
            write_png(p, w, h, rgb)
            written.append(p)
        return written

    data = streams[0]
    if name in CHARSET_SCREENS:
        w, h, rgb = render_charset_screen(data)
    elif name == "wd":
        w, h, rgb = render_wd(data)
    elif name == "mm":
        tn_path = extract_dir / "tn"
        tn_data = load_asset_bytes(extract_dir, "tn")[0] if tn_path.exists() else None
        w, h, rgb = render_mm(data, tn_data=tn_data)
    elif name in MULTICOLOR_BITMAPS:
        if len(data) < 0x2800:
            data = data + bytes(0x2800 - len(data))
        # Per ng.asm:$C519-$C537, `rc` switches from multicolor ($D8) to hi-res ($C8) at row 20
        w, h, rgb = render_multicolor_bitmap(data, bg=bg, hires_split_row=20 if name == "rc" else None)
    elif name in HIRES_BITMAPS:
        # Per tt.asm $201C, `lg` splash uses Red (2) on Black (0); `cr` uses White (1) on Black (0)
        fg_col = 2 if name == "lg" else 1
        w, h, rgb = render_hires_bitmap(data, fg=fg_col, bg=bg)
    elif name in CHARSETS:
        w, h, rgb = render_charset_sheet(data, fg=1, bg=bg)
    elif name == "is":
        w, h, rgb = render_sprites(data)
    elif name == "lh":
        w, h, rgb = render_lh_sprites(data)
    elif name in MINIMAPS:
        w, h, rgb = render_minimap(data)
    else:
        raise ValueError(f"Unknown visual asset '{name}'")

    write_png(out_path, w, h, rgb)
    written.append(out_path)
    return written


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description="Render C64 Project: Stealth Fighter VIC-II assets to PNG.")
    parser.add_argument("--extract-dir", default="data/extract", help="Path to data/extract/")
    parser.add_argument("--all", action="store_true", help="Render all visual assets into --out directory")
    parser.add_argument("--file", help="Render a single named asset (e.g., am, cp, ts, r0, bq, is, f0)")
    parser.add_argument(
        "--composite",
        nargs=2,
        metavar=("RANK", "MEDAL"),
        help="Composite a medal overlay (l0-l4) onto a rank screen (r0-r6)",
    )
    parser.add_argument("--bg", type=int, default=0, help="Background color index 0-15 for bitmaps (default: 0)")
    parser.add_argument("--out", default="build/images", help="Output file (single) or directory (--all)")
    args = parser.parse_args(argv)

    extract_dir = Path(args.extract_dir)

    if args.composite:
        r_name, m_name = args.composite
        r_data = load_asset_bytes(extract_dir, r_name)[0]
        m_data = load_asset_bytes(extract_dir, m_name)[0]
        merged = composite_rank_medal(r_data, m_data)
        w, h, rgb = render_multicolor_bitmap(merged, bg=args.bg)
        out_p = Path(args.out)
        if out_p.suffix.lower() != ".png":
            out_p = out_p / f"{r_name}_{m_name}.png"
        write_png(out_p, w, h, rgb)
        print(f"Wrote {out_p} ({w}x{h})")
        return 0

    if args.file:
        out_p = Path(args.out)
        if out_p.suffix.lower() != ".png":
            out_p = out_p / f"{args.file}.png"
        written = render_single(extract_dir, args.file, out_p, bg=args.bg)
        for p in written:
            print(f"Wrote {p}")
        return 0

    if args.all:
        out_dir = Path(args.out)
        groups = [
            ("screens", CHARSET_SCREENS),
            ("bitmaps", (*MULTICOLOR_BITMAPS, "bq", *HIRES_BITMAPS, *SPECIAL_SCREENS)),
            ("charsets", CHARSETS),
            ("sprites", ("is", "lh", "mm_sprites")),
            ("minimaps", MINIMAPS),
        ]
        total = 0
        for sub, names in groups:
            for name in names:
                written = render_single(extract_dir, name, out_dir / sub / f"{name}.png", bg=args.bg)
                total += len(written)
        print(f"Rendered {total} PNG images into {out_dir}")
        return 0

    parser.print_help()
    return 1


if __name__ == "__main__":
    raise SystemExit(main())
