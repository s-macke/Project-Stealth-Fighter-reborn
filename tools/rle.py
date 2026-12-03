#!/usr/bin/env python3
"""MicroProse RLE decompressor and `stealth fighter` boot unpacker for C64 Project: Stealth Fighter.

Supports:
  - Standard MicroProse relative-header RLE (46 files in data/extract/)
  - Concatenated multi-stream RLE (`bq`, 3 x 10,240-byte multicolor bitmaps)
  - Absolute-address header RLE (`wd`, $97FB -> $9800)
  - 3-stage crunched boot PRG unpacking (`stealth fighter`)

Usage:
  python3 tools/rle.py --list
  python3 tools/rle.py --all --out build/unpacked
  python3 tools/rle.py data/extract/am -o am.bin
  python3 tools/rle.py --unpack-boot --out build/unpacked
"""

from __future__ import annotations

import argparse
import os
import struct
import sys
from pathlib import Path
from typing import NamedTuple


class RLEChunk(NamedTuple):
    offset: int
    escape: int
    unpacked_len: int
    packed_len: int
    bytes_consumed: int
    data: bytes
    absolute_header: bool = False


def decompress_stream(
    buf: bytes,
    offset: int = 0,
    prg_load_addr: int | None = None,
) -> RLEChunk:
    """Decompress a single MicroProse RLE stream starting at `offset` in `buf` (PRG payload, header stripped)."""
    if offset + 5 > len(buf):
        raise ValueError(f"Buffer too short for 5-byte RLE header at offset {offset}")

    esc = buf[offset]
    w1, w2 = struct.unpack_from("<HH", buf, offset + 1)

    # Detect absolute-address header variant (used by `wd`: load=$97FB, w1=$9800, w2=$9B42)
    remaining = len(buf) - offset
    abs_mode = False
    if prg_load_addr is not None and w2 == prg_load_addr + remaining and w2 != remaining:
        abs_mode = True
        packed_len = remaining
        # `wd` unpacks until end of packed stream (10,239 bytes at $9800)
        unpacked_limit = 0x10000
    else:
        unpacked_limit = w1
        packed_len = w2

    out = bytearray()
    i = offset + 5
    end_limit = min(len(buf), offset + packed_len) if abs_mode else len(buf)

    while len(out) < unpacked_limit and i < end_limit:
        b = buf[i]
        i += 1
        if b != esc:
            out.append(b)
        else:
            if i + 2 > end_limit:
                raise ValueError(f"Truncated RLE escape sequence at offset {i - 1}")
            val = buf[i]
            cnt = buf[i + 1]
            i += 2
            out.extend([val] * (4 + cnt))
            while cnt == 0xFF and len(out) < unpacked_limit and i < end_limit:
                cnt = buf[i]
                i += 1
                out.extend([val] * cnt)

    if not abs_mode and len(out) < unpacked_limit:
        raise ValueError(
            f"RLE stream ended early: got {len(out)} bytes, expected {unpacked_limit}"
        )

    result = bytes(out if abs_mode else out[:unpacked_limit])
    return RLEChunk(
        offset=offset,
        escape=esc,
        unpacked_len=len(result),
        packed_len=packed_len,
        bytes_consumed=i - offset,
        data=result,
        absolute_header=abs_mode,
    )


def is_standard_rle(raw: bytes) -> bool:
    """Return True if a C64 PRG file matches MicroProse RLE (standard, multi-stream `bq`, or `wd`)."""
    if len(raw) < 7:
        return False
    load = struct.unpack_from("<H", raw, 0)[0]
    body = raw[2:]
    _, w2 = struct.unpack_from("<HH", body, 1)
    if w2 == len(body) or w2 == load + len(body):
        return True
    # Check multi-stream RLE (e.g. `bq`: consecutive valid RLE chunks filling body)
    if 5 < w2 < len(body):
        pos = 0
        chunks = 0
        while pos + 5 <= len(body):
            _, plen = struct.unpack_from("<HH", body, pos + 1)
            if plen < 5 or pos + plen > len(body):
                return False
            pos += plen
            chunks += 1
        return chunks >= 2 and pos == len(body)
    return False


def decompress_prg(raw: bytes) -> list[RLEChunk]:
    """Decompress all RLE streams contained in a raw C64 PRG file (including 2-byte load header)."""
    if len(raw) < 7:
        raise ValueError("PRG file too short to be RLE-compressed")
    load = struct.unpack_from("<H", raw, 0)[0]
    body = raw[2:]

    chunks: list[RLEChunk] = []
    pos = 0
    while pos < len(body):
        chunk = decompress_stream(body, pos, prg_load_addr=load if pos == 0 else None)
        chunks.append(chunk)
        pos += chunk.bytes_consumed
        if chunk.absolute_header:
            break
    return chunks


def _run_6502_unpacker(mem: bytearray, pc: int, max_steps: int = 600_000) -> int:
    """Minimal 6502 CPU subset sufficient to execute the 3 cruncher stubs in `stealth fighter`."""
    A = X = Y = 0
    SP = 0xFF
    C = Z = N = 0

    def set_nz(v: int) -> int:
        nonlocal Z, N
        v &= 0xFF
        Z = 1 if v == 0 else 0
        N = 1 if (v & 0x80) else 0
        return v

    def push(v: int) -> None:
        nonlocal SP
        mem[0x100 + SP] = v & 0xFF
        SP = (SP - 1) & 0xFF

    def pop() -> int:
        nonlocal SP
        SP = (SP + 1) & 0xFF
        return mem[0x100 + SP]

    def rd16(a: int) -> int:
        return mem[a] | (mem[(a + 1) & 0xFFFF] << 8)

    for _ in range(max_steps):
        if pc >= 0xA000 or pc == 0:
            return pc
        op = mem[pc]
        pc = (pc + 1) & 0xFFFF
        if op in (0x78, 0x58, 0xD8, 0xEA):  # SEI, CLI, CLD, NOP
            pass
        elif op == 0x18:
            C = 0
        elif op == 0x38:
            C = 1
        elif op == 0xA9:
            A = set_nz(mem[pc]); pc += 1
        elif op == 0xA2:
            X = set_nz(mem[pc]); pc += 1
        elif op == 0xA0:
            Y = set_nz(mem[pc]); pc += 1
        elif op == 0x9A:
            SP = X
        elif op == 0xAA:
            X = set_nz(A)
        elif op == 0x8A:
            A = set_nz(X)
        elif op == 0xA8:
            Y = set_nz(A)
        elif op == 0x98:
            A = set_nz(Y)
        elif op == 0x48:
            push(A)
        elif op == 0x68:
            A = set_nz(pop())
        elif op == 0x85:
            mem[mem[pc]] = A; pc += 1
        elif op == 0x86:
            mem[mem[pc]] = X; pc += 1
        elif op == 0x84:
            mem[mem[pc]] = Y; pc += 1
        elif op == 0xA5:
            A = set_nz(mem[mem[pc]]); pc += 1
        elif op == 0xA6:
            X = set_nz(mem[mem[pc]]); pc += 1
        elif op == 0xA4:
            Y = set_nz(mem[mem[pc]]); pc += 1
        elif op == 0x8D:
            a = rd16(pc); pc += 2; mem[a] = A
        elif op == 0x8E:
            a = rd16(pc); pc += 2; mem[a] = X
        elif op == 0x8C:
            a = rd16(pc); pc += 2; mem[a] = Y
        elif op == 0xAD:
            a = rd16(pc); pc += 2; A = set_nz(mem[a])
        elif op == 0xAE:
            a = rd16(pc); pc += 2; X = set_nz(mem[a])
        elif op == 0xAC:
            a = rd16(pc); pc += 2; Y = set_nz(mem[a])
        elif op == 0xB9:
            a = (rd16(pc) + Y) & 0xFFFF; pc += 2; A = set_nz(mem[a])
        elif op == 0x99:
            a = (rd16(pc) + Y) & 0xFFFF; pc += 2; mem[a] = A
        elif op == 0xBD:
            a = (rd16(pc) + X) & 0xFFFF; pc += 2; A = set_nz(mem[a])
        elif op == 0x9D:
            a = (rd16(pc) + X) & 0xFFFF; pc += 2; mem[a] = A
        elif op == 0xB1:
            z = mem[pc]; pc += 1
            a = (mem[z] | (mem[(z + 1) & 0xFF] << 8)) + Y
            A = set_nz(mem[a & 0xFFFF])
        elif op == 0x91:
            z = mem[pc]; pc += 1
            a = (mem[z] | (mem[(z + 1) & 0xFF] << 8)) + Y
            mem[a & 0xFFFF] = A
        elif op == 0x88:
            Y = set_nz(Y - 1)
        elif op == 0xC8:
            Y = set_nz(Y + 1)
        elif op == 0xCA:
            X = set_nz(X - 1)
        elif op == 0xE8:
            X = set_nz(X + 1)
        elif op == 0xC6:
            z = mem[pc]; pc += 1; mem[z] = set_nz(mem[z] - 1)
        elif op == 0xE6:
            z = mem[pc]; pc += 1; mem[z] = set_nz(mem[z] + 1)
        elif op == 0xCE:
            a = rd16(pc); pc += 2; mem[a] = set_nz(mem[a] - 1)
        elif op == 0xEE:
            a = rd16(pc); pc += 2; mem[a] = set_nz(mem[a] + 1)
        elif op == 0x06:
            z = mem[pc]; pc += 1; C = (mem[z] >> 7) & 1; mem[z] = set_nz(mem[z] << 1)
        elif op == 0x0A:
            C = (A >> 7) & 1; A = set_nz(A << 1)
        elif op == 0x4A:
            C = A & 1; A = set_nz(A >> 1)
        elif op == 0x26:
            z = mem[pc]; pc += 1; oc = C; C = (mem[z] >> 7) & 1; mem[z] = set_nz((mem[z] << 1) | oc)
        elif op == 0x2A:
            oc = C; C = (A >> 7) & 1; A = set_nz((A << 1) | oc)
        elif op == 0x29:
            A = set_nz(A & mem[pc]); pc += 1
        elif op == 0x09:
            A = set_nz(A | mem[pc]); pc += 1
        elif op == 0x49:
            A = set_nz(A ^ mem[pc]); pc += 1
        elif op == 0x05:
            A = set_nz(A | mem[mem[pc]]); pc += 1
        elif op == 0x25:
            A = set_nz(A & mem[mem[pc]]); pc += 1
        elif op == 0x45:
            A = set_nz(A ^ mem[mem[pc]]); pc += 1
        elif op == 0x65:
            v = mem[mem[pc]]; pc += 1; r = A + v + C; C = int(r > 0xFF); A = set_nz(r)
        elif op == 0xE5:
            v = mem[mem[pc]]; pc += 1; r = A - v - (1 - C); C = int(r >= 0); A = set_nz(r)
        elif op == 0x69:
            v = mem[pc]; pc += 1; r = A + v + C; C = int(r > 0xFF); A = set_nz(r)
        elif op == 0xE9:
            v = mem[pc]; pc += 1; r = A - v - (1 - C); C = int(r >= 0); A = set_nz(r)
        elif op == 0xC9:
            v = mem[pc]; pc += 1; r = A - v; C = int(r >= 0); set_nz(r)
        elif op == 0xE0:
            v = mem[pc]; pc += 1; r = X - v; C = int(r >= 0); set_nz(r)
        elif op == 0xC0:
            v = mem[pc]; pc += 1; r = Y - v; C = int(r >= 0); set_nz(r)
        elif op == 0xC5:
            v = mem[mem[pc]]; pc += 1; r = A - v; C = int(r >= 0); set_nz(r)
        elif op == 0xD0:
            o = mem[pc]; pc += 1
            if not Z: pc = (pc + (o - 256 if o >= 128 else o)) & 0xFFFF
        elif op == 0xF0:
            o = mem[pc]; pc += 1
            if Z: pc = (pc + (o - 256 if o >= 128 else o)) & 0xFFFF
        elif op == 0x30:
            o = mem[pc]; pc += 1
            if N: pc = (pc + (o - 256 if o >= 128 else o)) & 0xFFFF
        elif op == 0x10:
            o = mem[pc]; pc += 1
            if not N: pc = (pc + (o - 256 if o >= 128 else o)) & 0xFFFF
        elif op == 0xB0:
            o = mem[pc]; pc += 1
            if C: pc = (pc + (o - 256 if o >= 128 else o)) & 0xFFFF
        elif op == 0x90:
            o = mem[pc]; pc += 1
            if not C: pc = (pc + (o - 256 if o >= 128 else o)) & 0xFFFF
        elif op == 0x4C:
            pc = rd16(pc)
        elif op == 0x20:
            a = rd16(pc); pc += 2
            if a < 0xFF00:
                push((pc - 1) >> 8); push((pc - 1) & 0xFF); pc = a
        elif op == 0x60:
            lo = pop(); hi = pop(); pc = ((hi << 8) | lo) + 1
        else:
            raise RuntimeError(f"Unhandled 6502 opcode ${op:02X} at ${pc - 1:04X}")
    raise RuntimeError("6502 unpacker exceeded step limit")


def unpack_stealth_fighter(raw: bytes) -> dict[str, tuple[int, bytes]]:
    """Unpack all 3 stages of `data/extract/stealth fighter`.

    Returns dict of `{name: (base_addr, payload_bytes)}`:
      - `cracktro_c000`: DSD 1581 cracktro ($C000-$CFFF)
      - `boot_loader_0801`: Original MicroProse boot loader ($0801-$1A5B)
    """
    mem = bytearray(65536)
    load = struct.unpack_from("<H", raw, 0)[0]
    mem[load : load + len(raw) - 2] = raw[2:]

    _run_6502_unpacker(mem, 0x0810)  # Stage 1 -> BASIC stub + stage 2
    _run_6502_unpacker(mem, 0x0810)  # Stage 2 -> DSD cracktro at $C000 + stage 3 at $0810
    cracktro = bytes(mem[0xC000:0xD000])

    _run_6502_unpacker(mem, 0x0810)  # Stage 3 -> Original MicroProse boot loader at $0801
    # Trim trailing zeros past $1A5B
    end = 0x2000
    while end > 0x0801 and mem[end - 1] == 0:
        end -= 1
    boot_loader = bytes(mem[0x0801:end])

    return {
        "cracktro_c000": (0xC000, cracktro),
        "boot_loader_0801": (0x0801, boot_loader),
        "boot_loader_c000": (0xC000, boot_loader[0x4D:]),
    }


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        description="Decompress MicroProse RLE files and unpack `stealth fighter`."
    )
    parser.add_argument("input", nargs="?", help="Single PRG file to decompress")
    parser.add_argument("-o", "--output", help="Output path (for single-file mode)")
    parser.add_argument("--extract-dir", default="data/extract", help="Path to data/extract/")
    parser.add_argument("--list", action="store_true", help="List all detected RLE files and sizes")
    parser.add_argument("--all", action="store_true", help="Unpack all RLE files into --out")
    parser.add_argument(
        "--unpack-boot",
        action="store_true",
        help="Also unpack 3-stage `stealth fighter` boot loader & DSD cracktro",
    )
    parser.add_argument("--out", default="build/unpacked", help="Output directory for --all/--unpack-boot")
    args = parser.parse_args(argv)

    if args.list:
        extract_dir = Path(args.extract_dir)
        count = 0
        for p in sorted(extract_dir.iterdir()):
            if not p.is_file():
                continue
            raw = p.read_bytes()
            if is_standard_rle(raw):
                chunks = decompress_prg(raw)
                count += 1
                desc = ", ".join(
                    f"esc=${c.escape:02X} {c.bytes_consumed}B->{c.unpacked_len}B"
                    + (" [abs]" if c.absolute_header else "")
                    for c in chunks
                )
                print(f"{p.name:<6s} ({len(raw):5d} B PRG) -> {len(chunks)} chunk(s): {desc}")
        print(f"Total RLE files: {count}")
        return 0

    if args.all or args.unpack_boot:
        out_dir = Path(args.out)
        out_dir.mkdir(parents=True, exist_ok=True)
        extract_dir = Path(args.extract_dir)

        if args.all:
            n_files = 0
            n_chunks = 0
            for p in sorted(extract_dir.iterdir()):
                if not p.is_file():
                    continue
                raw = p.read_bytes()
                if not is_standard_rle(raw):
                    continue
                chunks = decompress_prg(raw)
                n_files += 1
                if len(chunks) == 1:
                    (out_dir / f"{p.name}.bin").write_bytes(chunks[0].data)
                    n_chunks += 1
                else:
                    for idx, ch in enumerate(chunks):
                        (out_dir / f"{p.name}_{idx}.bin").write_bytes(ch.data)
                        n_chunks += 1
            print(f"Unpacked {n_files} RLE files ({n_chunks} binary streams) to {out_dir}")

        if args.unpack_boot:
            sf_path = extract_dir / "stealth fighter"
            parts = unpack_stealth_fighter(sf_path.read_bytes())
            for name, (base, payload) in parts.items():
                prg = struct.pack("<H", base) + payload
                (out_dir / f"{name}.prg").write_bytes(prg)
                print(f"Unpacked {name}.prg (${base:04X}-${base + len(payload):04X}, {len(payload)} B)")
        return 0

    if args.input:
        in_path = Path(args.input)
        chunks = decompress_prg(in_path.read_bytes())
        if len(chunks) == 1:
            out_path = Path(args.output) if args.output else Path(f"{in_path.name}.bin")
            out_path.write_bytes(chunks[0].data)
            print(
                f"{in_path} -> {out_path} ({chunks[0].bytes_consumed} B -> {chunks[0].unpacked_len} B, "
                f"esc=${chunks[0].escape:02X})"
            )
        else:
            base_out = Path(args.output) if args.output else Path(in_path.name)
            for idx, ch in enumerate(chunks):
                p = base_out.with_name(f"{base_out.stem}_{idx}{base_out.suffix or '.bin'}")
                p.write_bytes(ch.data)
                print(f"{in_path} [chunk {idx}] -> {p} ({ch.bytes_consumed} B -> {ch.unpacked_len} B)")
        return 0

    parser.print_help()
    return 1


if __name__ == "__main__":
    raise SystemExit(main())
