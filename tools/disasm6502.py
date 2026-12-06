#!/usr/bin/env python3
"""C64-aware MOS 6502 flow-based (recursive-descent) disassembler for Project: Stealth Fighter.

Features:
  - Flow-based recursive-descent disassembly (default) with cross-module group tracing
    (Side 1: st+in+br; Side 2: s+m+i+n+sb+mr; Title: ms+d3+tt) + optional `--linear` mode
  - Automatic separation of reachable code vs. embedded data/string tables (`.byte` / `.text`)
  - Automatic IRQ/NMI vector & self-modifying target discovery during control-flow tracing
  - Clean handling of C64 `BIT`-skip (`$2C`/`$24`) overlapping instructions
  - Automatic `L_xxxx:` code labels and `D_xxxx:` data-reference labels
  - Built-in verified runtime base addresses & entry points for all 19 code modules (`--module`)
  - Built-in C64 hardware (VIC-II, SID, CIA1/2, CPU port), KERNAL, and game-resident symbol table
  - Automatic decoding of MicroProse inline-argument loader calls (`JSR $17FF`, `JSR $C7AE`)

Usage:
  python3 tools/disasm6502.py --list-modules
  python3 tools/disasm6502.py --module s
  python3 tools/disasm6502.py --module sb -o disasm/sb.asm
  python3 tools/disasm6502.py --module st --start 0x0900 --end 0x09A0
  python3 tools/disasm6502.py --module end --linear
  python3 tools/disasm6502.py path/to/file.prg --base 0x0900 --entry 0x0900
"""

from __future__ import annotations

import argparse
import json
import re
import struct
import sys
from collections import deque
from dataclasses import dataclass, field
from pathlib import Path

# Official MOS 6502 opcode table: opcode -> (mnemonic, addressing_mode)
OPCODES: dict[int, tuple[str, str]] = {
    # ADC
    0x69: ("ADC", "imm"), 0x65: ("ADC", "zp"),  0x75: ("ADC", "zpx"), 0x6D: ("ADC", "abs"),
    0x7D: ("ADC", "abx"), 0x79: ("ADC", "aby"), 0x61: ("ADC", "izx"), 0x71: ("ADC", "izy"),
    # AND
    0x29: ("AND", "imm"), 0x25: ("AND", "zp"),  0x35: ("AND", "zpx"), 0x2D: ("AND", "abs"),
    0x3D: ("AND", "abx"), 0x39: ("AND", "aby"), 0x21: ("AND", "izx"), 0x31: ("AND", "izy"),
    # ASL
    0x0A: ("ASL", "acc"), 0x06: ("ASL", "zp"),  0x16: ("ASL", "zpx"), 0x0E: ("ASL", "abs"),
    0x1E: ("ASL", "abx"),
    # Branches
    0x90: ("BCC", "rel"), 0xB0: ("BCS", "rel"), 0xF0: ("BEQ", "rel"), 0x30: ("BMI", "rel"),
    0xD0: ("BNE", "rel"), 0x10: ("BPL", "rel"), 0x50: ("BVC", "rel"), 0x70: ("BVS", "rel"),
    # BIT
    0x24: ("BIT", "zp"),  0x2C: ("BIT", "abs"),
    # BRK
    0x00: ("BRK", "imp"),
    # Flag clear/set
    0x18: ("CLC", "imp"), 0xD8: ("CLD", "imp"), 0x58: ("CLI", "imp"), 0xB8: ("CLV", "imp"),
    0x38: ("SEC", "imp"), 0xF8: ("SED", "imp"), 0x78: ("SEI", "imp"),
    # CMP / CPX / CPY
    0xC9: ("CMP", "imm"), 0xC5: ("CMP", "zp"),  0xD5: ("CMP", "zpx"), 0xCD: ("CMP", "abs"),
    0xDD: ("CMP", "abx"), 0xD9: ("CMP", "aby"), 0xC1: ("CMP", "izx"), 0xD1: ("CMP", "izy"),
    0xE0: ("CPX", "imm"), 0xE4: ("CPX", "zp"),  0xEC: ("CPX", "abs"),
    0xC0: ("CPY", "imm"), 0xC4: ("CPY", "zp"),  0xCC: ("CPY", "abs"),
    # DEC / DEX / DEY
    0xC6: ("DEC", "zp"),  0xD6: ("DEC", "zpx"), 0xCE: ("DEC", "abs"), 0xDE: ("DEC", "abx"),
    0xCA: ("DEX", "imp"), 0x88: ("DEY", "imp"),
    # EOR
    0x49: ("EOR", "imm"), 0x45: ("EOR", "zp"),  0x55: ("EOR", "zpx"), 0x4D: ("EOR", "abs"),
    0x5D: ("EOR", "abx"), 0x59: ("EOR", "aby"), 0x41: ("EOR", "izx"), 0x51: ("EOR", "izy"),
    # INC / INX / INY
    0xE6: ("INC", "zp"),  0xF6: ("INC", "zpx"), 0xEE: ("INC", "abs"), 0xFE: ("INC", "abx"),
    0xE8: ("INX", "imp"), 0xC8: ("INY", "imp"),
    # JMP / JSR
    0x4C: ("JMP", "abs"), 0x6C: ("JMP", "ind"), 0x20: ("JSR", "abs"),
    # LDA / LDX / LDY
    0xA9: ("LDA", "imm"), 0xA5: ("LDA", "zp"),  0xB5: ("LDA", "zpx"), 0xAD: ("LDA", "abs"),
    0xBD: ("LDA", "abx"), 0xB9: ("LDA", "aby"), 0xA1: ("LDA", "izx"), 0xB1: ("LDA", "izy"),
    0xA2: ("LDX", "imm"), 0xA6: ("LDX", "zp"),  0xB6: ("LDX", "zpy"), 0xAE: ("LDX", "abs"),
    0xBE: ("LDX", "aby"),
    0xA0: ("LDY", "imm"), 0xA4: ("LDY", "zp"),  0xB4: ("LDY", "zpx"), 0xAC: ("LDY", "abs"),
    0xBC: ("LDY", "abx"),
    # LSR
    0x4A: ("LSR", "acc"), 0x46: ("LSR", "zp"),  0x56: ("LSR", "zpx"), 0x4E: ("LSR", "abs"),
    0x5E: ("LSR", "abx"),
    # NOP
    0xEA: ("NOP", "imp"),
    # ORA
    0x09: ("ORA", "imm"), 0x05: ("ORA", "zp"),  0x15: ("ORA", "zpx"), 0x0D: ("ORA", "abs"),
    0x1D: ("ORA", "abx"), 0x19: ("ORA", "aby"), 0x01: ("ORA", "izx"), 0x11: ("ORA", "izy"),
    # Stack
    0x48: ("PHA", "imp"), 0x08: ("PHP", "imp"), 0x68: ("PLA", "imp"), 0x28: ("PLP", "imp"),
    # ROL / ROR
    0x2A: ("ROL", "acc"), 0x26: ("ROL", "zp"),  0x36: ("ROL", "zpx"), 0x2E: ("ROL", "abs"),
    0x3E: ("ROL", "abx"),
    0x6A: ("ROR", "acc"), 0x66: ("ROR", "zp"),  0x76: ("ROR", "zpx"), 0x6E: ("ROR", "abs"),
    0x7E: ("ROR", "abx"),
    # RTI / RTS
    0x40: ("RTI", "imp"), 0x60: ("RTS", "imp"),
    # SBC
    0xE9: ("SBC", "imm"), 0xE5: ("SBC", "zp"),  0xF5: ("SBC", "zpx"), 0xED: ("SBC", "abs"),
    0xFD: ("SBC", "abx"), 0xF9: ("SBC", "aby"), 0xE1: ("SBC", "izx"), 0xF1: ("SBC", "izy"),
    # STA / STX / STY
    0x85: ("STA", "zp"),  0x95: ("STA", "zpx"), 0x8D: ("STA", "abs"), 0x9D: ("STA", "abx"),
    0x99: ("STA", "aby"), 0x81: ("STA", "izx"), 0x91: ("STA", "izy"),
    0x86: ("STX", "zp"),  0x96: ("STX", "zpy"), 0x8E: ("STX", "abs"),
    0x84: ("STY", "zp"),  0x94: ("STY", "zpx"), 0x8C: ("STY", "abs"),
    # Transfers
    0xAA: ("TAX", "imp"), 0xA8: ("TAY", "imp"), 0xBA: ("TSX", "imp"), 0x8A: ("TXA", "imp"),
    0x9A: ("TXS", "imp"), 0x98: ("TYA", "imp"),
}

MODE_SIZE: dict[str, int] = {
    "imp": 1, "acc": 1,
    "imm": 2, "zp": 2, "zpx": 2, "zpy": 2, "izx": 2, "izy": 2, "rel": 2,
    "abs": 3, "abx": 3, "aby": 3, "ind": 3,
}

BRANCH_MNEMONICS = {"BCC", "BCS", "BEQ", "BMI", "BNE", "BPL", "BVC", "BVS"}
TERMINATOR_MNEMONICS = {"RTS", "RTI", "BRK"}


@dataclass(frozen=True)
class ModulePreset:
    base: int
    description: str
    group: str
    entries: tuple[int, ...] = ()


# Verified runtime load addresses & entry points (override dummy PRG headers in data/extract/)
MODULE_PRESETS: dict[str, ModulePreset] = {
    # Side 1 (Pre-flight menus, loadout & briefing: $0900-$9ED3 contiguous!)
    "st":  ModulePreset(0x0900, "Side 1 main menu, pilot logbook & mission orchestrator", "side1", (0x0900, 0x363B, 0x369A)),
    "in":  ModulePreset(0x3900, "Weapons bay loadout ('Inventory') & Side 2 launch", "side1", (0x3900,)),
    "br":  ModulePreset(0x5C00, "Mission briefing engine & text database", "side1", (0x5C00,)),
    # Post-mission debriefing
    "ng":  ModulePreset(0xA000, "Post-mission debriefing, awards & rank promotions", "debrief", (0xA000,)),
    # Title sequence & intro
    "ms":  ModulePreset(0x0800, "SID music player & soundtrack", "title", (0x0800, 0x0803, 0x0806, 0x0809, 0x080C, 0x0890, 0x08A3)),
    "tt":  ModulePreset(0x2000, "Title sequence controller", "title", (0x2000,)),
    "d3":  ModulePreset(0x8100, "F-19 vector blueprint intro drawer", "title", (0x8100,)),
    # Side 2 (Flight simulator: $0900-$FFF8)
    "s":   ModulePreset(0x0900, "Side 2 flight simulator loader", "side2", (0x0900,)),
    "m":   ModulePreset(
        0x2583,
        "Flight simulator main loop & 3D core (entry $26B7 + 32-key dispatch $26BE/$26DE)",
        "side2",
        (
            0x26B7, 0x2A7D,
            0x2825, 0x282A, 0x2868, 0x2878, 0x2897, 0x28A5, 0x28AE, 0x28B5,
            0x28D7, 0x28F3, 0x28F9, 0x28FF, 0x290E, 0x2914, 0x291A, 0x2920,
            0x297E, 0x2983, 0x29AF, 0x29B9, 0x29BC, 0x29C6, 0x2A0A, 0x2A15,
            0x2A26, 0x2A32, 0x2A38, 0x2A54, 0x2A70, 0xFD3A,
        ),
    ),
    "i":   ModulePreset(0x4800, "Flight simulator initializer", "side2", (0x4800,)),
    "n":   ModulePreset(0x7A30, "Navigation, sound & IRQ support routines", "side2", ()),
    "sb":  ModulePreset(0x8503, "Main Simulation Body (physics, AI, radar, weapons, 3D)", "side2", ()),
    "mr":  ModulePreset(0xF1C8, "Mission results, weapon hits & ejection handler", "side2", ()),
    "end": ModulePreset(0x7000, "Post-flight transition loader -> ng", "standalone", (0x7000,)),
    # Fastloader stubs & legacy 1541 drive binaries
    "f":   ModulePreset(0x0400, "DSD-patched fastloader stub (Side 1)", "standalone", (0x0400, 0x0403)),
    "f6":  ModulePreset(0x6800, "DSD-patched fastloader stub ($6800)", "standalone", (0x6800, 0x6803)),
    "f9":  ModulePreset(0x0400, "DSD-patched fastloader stub (Side 2)", "standalone", (0x0400, 0x0403)),
    "o":   ModulePreset(0x0300, "Legacy 1541 drive-side fastloader binary", "drive", (0x0300,)),
    "p":   ModulePreset(0x0300, "Legacy 1541 drive-side sector reader binary", "drive", (0x0300,)),
}

# Standard C64 hardware and KERNAL symbols
C64_SYMBOLS: dict[int, str] = {
    0x0000: "CPU_DDR",
    0x0001: "CPU_PORT",
    0x0314: "IRQ_VEC_LO", 0x0315: "IRQ_VEC_HI",
    0x0318: "NMI_VEC_LO", 0x0319: "NMI_VEC_HI",
    0x0330: "LOAD_VEC_LO", 0x0331: "LOAD_VEC_HI",
    # VIC-II ($D000-$D02E)
    0xD000: "VIC_SP0X", 0xD001: "VIC_SP0Y", 0xD002: "VIC_SP1X", 0xD003: "VIC_SP1Y",
    0xD004: "VIC_SP2X", 0xD005: "VIC_SP2Y", 0xD006: "VIC_SP3X", 0xD007: "VIC_SP3Y",
    0xD008: "VIC_SP4X", 0xD009: "VIC_SP4Y", 0xD00A: "VIC_SP5X", 0xD00B: "VIC_SP5Y",
    0xD00C: "VIC_SP6X", 0xD00D: "VIC_SP6Y", 0xD00E: "VIC_SP7X", 0xD00F: "VIC_SP7Y",
    0xD010: "VIC_MSIGX", 0xD011: "VIC_CTRL1", 0xD012: "VIC_RASTER", 0xD015: "VIC_SPENA",
    0xD016: "VIC_CTRL2", 0xD017: "VIC_YXPAND", 0xD018: "VIC_MEMPTR", 0xD019: "VIC_IRR",
    0xD01A: "VIC_IMR",   0xD01B: "VIC_SPBGPR", 0xD01C: "VIC_SPMC",   0xD01D: "VIC_XXPAND",
    0xD01E: "VIC_SPSPCL", 0xD01F: "VIC_SPBGCL", 0xD020: "VIC_BORDER", 0xD021: "VIC_BG0",
    0xD022: "VIC_BG1",   0xD023: "VIC_BG2",   0xD024: "VIC_BG3",   0xD025: "VIC_SPMC0",
    0xD026: "VIC_SPMC1", 0xD027: "VIC_SP0COL", 0xD028: "VIC_SP1COL", 0xD029: "VIC_SP2COL",
    0xD02A: "VIC_SP3COL", 0xD02B: "VIC_SP4COL", 0xD02C: "VIC_SP5COL", 0xD02D: "VIC_SP6COL",
    0xD02E: "VIC_SP7COL",
    # SID ($D400-$D41C)
    0xD400: "SID_V1_FREQLO", 0xD401: "SID_V1_FREQHI", 0xD402: "SID_V1_PWLO", 0xD403: "SID_V1_PWHI",
    0xD404: "SID_V1_CTRL",   0xD405: "SID_V1_AD",     0xD406: "SID_V1_SR",
    0xD407: "SID_V2_FREQLO", 0xD408: "SID_V2_FREQHI", 0xD409: "SID_V2_PWLO", 0xD40A: "SID_V2_PWHI",
    0xD40B: "SID_V2_CTRL",   0xD40C: "SID_V2_AD",     0xD40D: "SID_V2_SR",
    0xD40E: "SID_V3_FREQLO", 0xD40F: "SID_V3_FREQHI", 0xD410: "SID_V3_PWLO", 0xD411: "SID_V3_PWHI",
    0xD412: "SID_V3_CTRL",   0xD413: "SID_V3_AD",     0xD414: "SID_V3_SR",
    0xD415: "SID_FC_LO",     0xD416: "SID_FC_HI",     0xD417: "SID_RESFILT", 0xD418: "SID_MODVOL",
    0xD41B: "SID_OSC3",      0xD41C: "SID_ENV3",
    # CIA 1 ($DC00-$DC0F)
    0xDC00: "CIA1_PRA",  0xDC01: "CIA1_PRB",  0xDC02: "CIA1_DDRA", 0xDC03: "CIA1_DDRB",
    0xDC04: "CIA1_TALO", 0xDC05: "CIA1_TAHI", 0xDC06: "CIA1_TBLO", 0xDC07: "CIA1_TBHI",
    0xDC08: "CIA1_TOD10", 0xDC09: "CIA1_TODSEC", 0xDC0A: "CIA1_TODMIN", 0xDC0B: "CIA1_TODHR",
    0xDC0C: "CIA1_SDR",  0xDC0D: "CIA1_ICR",  0xDC0E: "CIA1_CRA",  0xDC0F: "CIA1_CRB",
    # CIA 2 ($DD00-$DD0F)
    0xDD00: "CIA2_PRA",  0xDD01: "CIA2_PRB",  0xDD02: "CIA2_DDRA", 0xDD03: "CIA2_DDRB",
    0xDD04: "CIA2_TALO", 0xDD05: "CIA2_TAHI", 0xDD06: "CIA2_TBLO", 0xDD07: "CIA2_TBHI",
    0xDD0C: "CIA2_SDR",  0xDD0D: "CIA2_ICR",  0xDD0E: "CIA2_CRA",  0xDD0F: "CIA2_CRB",
    # KERNAL jump table
    0xFF81: "KERNAL_SCINIT", 0xFF84: "KERNAL_IOINIT", 0xFF87: "KERNAL_RAMTAS", 0xFF8A: "KERNAL_RESTOR",
    0xFF8D: "KERNAL_VECTOR", 0xFF90: "KERNAL_SETMSG", 0xFF93: "KERNAL_SECOND", 0xFF96: "KERNAL_TKSA",
    0xFF99: "KERNAL_MEMTOP", 0xFF9C: "KERNAL_MEMBOT", 0xFF9F: "KERNAL_SCNKEY", 0xFFA2: "KERNAL_SETTMO",
    0xFFA5: "KERNAL_ACPTR",  0xFFA8: "KERNAL_CIOUT",  0xFFAB: "KERNAL_UNTLK",  0xFFAE: "KERNAL_UNLSN",
    0xFFB1: "KERNAL_LISTEN", 0xFFB4: "KERNAL_TALK",   0xFFB7: "KERNAL_READST", 0xFFBA: "KERNAL_SETLFS",
    0xFFBD: "KERNAL_SETNAM", 0xFFC0: "KERNAL_OPEN",   0xFFC3: "KERNAL_CLOSE",  0xFFC6: "KERNAL_CHKIN",
    0xFFC9: "KERNAL_CHKOUT", 0xFFCC: "KERNAL_CLRCHN", 0xFFCF: "KERNAL_CHRIN",  0xFFD2: "KERNAL_CHROUT",
    0xFFD5: "KERNAL_LOAD",   0xFFD8: "KERNAL_SAVE",   0xFFDB: "KERNAL_SETTIM", 0xFFDE: "KERNAL_RDTIM",
    0xFFE1: "KERNAL_STOP",   0xFFE4: "KERNAL_GETIN",  0xFFE7: "KERNAL_CLALL",  0xFFEA: "KERNAL_UDTIM",
    0xFFED: "KERNAL_SCREEN", 0xFFF0: "KERNAL_PLOT",   0xFFF3: "KERNAL_IOBASE",
    0xFFFA: "HW_NMI_LO",     0xFFFB: "HW_NMI_HI",     0xFFFC: "HW_RST_LO",     0xFFFD: "HW_RST_HI",
    0xFFFE: "HW_IRQ_LO",     0xFFFF: "HW_IRQ_HI",
}

INLINE_LOADER_TARGETS = {0x17FF, 0xC7AE}
GROUP_INLINE_LOADERS: dict[str, set[int]] = {
    "side1": {0x17FF},
    "title": {0xC7AE},
}
MODULE_SYMBOL_FILE_OVERRIDE: dict[str, str] = {
    "end": "side2",
}

# Vector pairs that hold 16-bit code pointers (lo_addr, hi_addr)
VECTOR_PAIRS = (
    (0x0314, 0x0315),  # KERNAL IRQ
    (0x0318, 0x0319),  # KERNAL NMI
    (0xFFFA, 0xFFFB),  # Hardware NMI
    (0xFFFE, 0xFFFF),  # Hardware IRQ
)


@dataclass
class FlowResult:
    insn_sizes: dict[int, int] = field(default_factory=dict)
    inline_args: dict[int, int] = field(default_factory=dict)
    code_targets: set[int] = field(default_factory=set)
    data_refs: set[int] = field(default_factory=set)
    indirect_jumps: list[int] = field(default_factory=list)
    discovered_vectors: dict[int, list[int]] = field(default_factory=dict)
    seeds_used: list[int] = field(default_factory=list)


def basic_sys_entry(body: bytes, base: int) -> int | None:
    """Recognize a one-line BASIC SYS stub pointing into the same program."""
    if base != 0x0801 or len(body) < 8:
        return None
    next_line = int.from_bytes(body[:2], "little") - base
    if next_line < 6 or body[next_line - 1:next_line + 2] != b"\0\0\0":
        return None
    statement = body[4:next_line - 1].strip(b" ")
    match = re.fullmatch(rb"\x9e *(?:([0-9]{1,5})|\( *([0-9]{1,5}) *\))", statement)
    if not match:
        return None
    entry = int(match.group(1) or match.group(2))
    return entry if base + next_line + 2 <= entry < base + len(body) else None


def parse_hex(s: str) -> int:
    s = s.strip()
    if s.startswith("$"):
        return int(s[1:], 16)
    if s.lower().startswith("0x"):
        return int(s, 16)
    return int(s, 16)


def parse_ranges(spec: str | None) -> list[tuple[int, int]]:
    if not spec:
        return []
    ranges: list[tuple[int, int]] = []
    for part in spec.split(","):
        part = part.strip()
        if not part:
            continue
        if "-" in part:
            lo_s, hi_s = part.split("-", 1)
            ranges.append((parse_hex(lo_s), parse_hex(hi_s)))
        else:
            v = parse_hex(part)
            ranges.append((v, v))
    return ranges


def load_symbols_file(path: Path) -> dict[int, str]:
    syms: dict[int, str] = {}
    text = path.read_text(encoding="utf-8")
    if path.suffix.lower() == ".json":
        obj = json.loads(text)
        for k, v in obj.items():
            syms[parse_hex(str(k))] = str(v)
    else:
        for line in text.splitlines():
            line = line.split(";", 1)[0].split("#", 1)[0].strip()
            if not line:
                continue
            if "=" in line:
                name, addr_s = [x.strip() for x in line.split("=", 1)]
                syms[parse_hex(addr_s)] = name
            else:
                parts = line.split()
                if len(parts) >= 2:
                    syms[parse_hex(parts[0])] = parts[1]
    return syms


def load_symbols(paths: Path | list[Path] | None, include_c64: bool = True) -> dict[int, str]:
    syms = dict(C64_SYMBOLS) if include_c64 else {}
    if paths is None:
        return syms
    path_list = [paths] if isinstance(paths, Path) else list(paths)
    for p in path_list:
        syms.update(load_symbols_file(p))
    return syms


def _in_ranges(addr: int, ranges: list[tuple[int, int]]) -> bool:
    return any(lo <= addr <= hi for lo, hi in ranges)


def trace_flow(
    segments: list[tuple[int, bytes]],
    seeds: list[int],
    data_ranges: list[tuple[int, int]] | None = None,
    decode_inline_loaders: bool = True,
    inline_loader_targets: set[int] | None = None,
) -> FlowResult:
    """Recursive-descent 6502 control-flow analysis across one or more loaded memory segments."""
    dranges = data_ranges or []
    loader_targets = INLINE_LOADER_TARGETS if inline_loader_targets is None else inline_loader_targets
    mem = bytearray(65536)
    mapped = bytearray(65536)
    for seg_base, seg_data in segments:
        end = min(65536, seg_base + len(seg_data))
        mem[seg_base:end] = seg_data[: end - seg_base]
        for a in range(seg_base, end):
            mapped[a] = 1

    res = FlowResult()
    visited: set[int] = set()
    queue: deque[int] = deque()

    def is_mapped_code(addr: int) -> bool:
        return 0 <= addr < 65536 and bool(mapped[addr]) and not _in_ranges(addr, dranges)

    def enqueue(addr: int, is_target: bool = True) -> None:
        if is_mapped_code(addr):
            if is_target:
                res.code_targets.add(addr)
            if addr not in visited:
                queue.append(addr)

    for s in seeds:
        if is_mapped_code(s):
            res.seeds_used.append(s)
            enqueue(s, is_target=True)

    # Track vector writes, self-modifying JMP/JSR operand writes, and constant 16-bit pointer pairs
    # written to any RAM address (e.g. `sb` writing handlers into $951E/$951F for `JMP ($951E)`)
    ptr_pair_targets: dict[int, set[int]] = {}   # lo_addr -> set of resolved 16-bit targets
    pending_ind_jmps: set[int] = set()           # indirect jump pointer addresses seen so far
    smc_jmp_targets: dict[int, int] = {}

    while queue:
        pc = queue.popleft()
        if pc in visited or not is_mapped_code(pc):
            continue

        reg_a: int | None = None
        reg_x: int | None = None
        reg_y: int | None = None
        block_writes: dict[int, int] = {}

        while is_mapped_code(pc) and pc not in visited:
            op = mem[pc]
            if op not in OPCODES:
                break
            mn, mode = OPCODES[op]
            sz = MODE_SIZE[mode]
            if not all(is_mapped_code(pc + k) for k in range(sz)):
                break

            visited.add(pc)
            res.insn_sizes[pc] = sz

            # Tiny constant propagator for A/X/Y within the basic block
            if mn == "LDA" and mode == "imm":
                reg_a = mem[pc + 1]
            elif mn == "LDX" and mode == "imm":
                reg_x = mem[pc + 1]
            elif mn == "LDY" and mode == "imm":
                reg_y = mem[pc + 1]
            elif mn == "TAX":
                reg_x = reg_a
            elif mn == "TAY":
                reg_y = reg_a
            elif mn == "TXA":
                reg_a = reg_x
            elif mn == "TYA":
                reg_a = reg_y
            elif mn in ("LDA", "ADC", "SBC", "AND", "ORA", "EOR", "PLA") or (mn in ("ASL", "LSR", "ROL", "ROR") and mode == "acc"):
                reg_a = None
            elif mn in ("LDX", "INX", "DEX", "TSX"):
                reg_x = None
            elif mn in ("LDY", "INY", "DEY"):
                reg_y = None

            # Record stores of known constants (for IRQ/NMI vectors, indirect JMP pointers, and SMC)
            if mode == "abs" and mn in ("STA", "STX", "STY"):
                dst = mem[pc + 1] | (mem[pc + 2] << 8)
                val = {"STA": reg_a, "STX": reg_x, "STY": reg_y}[mn]
                if val is not None:
                    block_writes[dst] = val
                    # Pair (dst-1, dst) or (dst, dst+1) written in same basic block -> 16-bit pointer candidate
                    for lo_a in (dst - 1, dst):
                        hi_a = lo_a + 1
                        if lo_a in block_writes and hi_a in block_writes:
                            tgt = block_writes[lo_a] | (block_writes[hi_a] << 8)
                            if is_mapped_code(tgt):
                                ptr_pair_targets.setdefault(lo_a, set()).add(tgt)
                                # If an indirect JMP ($lo_a) was already seen, seed immediately!
                                if lo_a in pending_ind_jmps:
                                    enqueue(tgt, is_target=True)
                                # Check IRQ/NMI vector pairs
                                if (lo_a, hi_a) in VECTOR_PAIRS:
                                    res.discovered_vectors.setdefault(lo_a, [])
                                    if tgt not in res.discovered_vectors[lo_a]:
                                        res.discovered_vectors[lo_a].append(tgt)
                                    enqueue(tgt, is_target=True)
                                # Check self-modifying writes to a JMP/JSR operand (opcode at lo_a - 1)
                                base_op_addr = lo_a - 1
                                if is_mapped_code(base_op_addr) and mem[base_op_addr] in (0x4C, 0x20):
                                    smc_jmp_targets[base_op_addr] = tgt
                                    enqueue(tgt, is_target=True)

            # Record data references for absolute / indexed memory instructions (not JMP/JSR)
            if mode in ("abs", "abx", "aby") and mn not in ("JMP", "JSR"):
                ref = mem[pc + 1] | (mem[pc + 2] << 8)
                res.data_refs.add(ref)

            # Control flow transitions
            if mode == "rel" and mn in BRANCH_MNEMONICS:
                rel = mem[pc + 1]
                tgt = (pc + 2 + (rel - 256 if rel >= 128 else rel)) & 0xFFFF
                enqueue(tgt, is_target=True)
                pc = (pc + 2) & 0xFFFF
                continue

            if mn == "JSR" and mode == "abs":
                tgt = mem[pc + 1] | (mem[pc + 2] << 8)
                enqueue(tgt, is_target=True)
                if decode_inline_loaders and tgt in loader_targets and all(is_mapped_code(pc + 3 + k) for k in range(4)):
                    res.inline_args[pc + 3] = 4
                    pc = (pc + 7) & 0xFFFF
                else:
                    pc = (pc + 3) & 0xFFFF
                reg_a = reg_x = reg_y = None
                block_writes.clear()
                continue

            if mn == "JMP" and mode == "abs":
                tgt = mem[pc + 1] | (mem[pc + 2] << 8)
                enqueue(tgt, is_target=True)
                break

            if mn == "JMP" and mode == "ind":
                res.indirect_jumps.append(pc)
                ptr = mem[pc + 1] | (mem[pc + 2] << 8)
                res.data_refs.add(ptr)
                pending_ind_jmps.add(ptr)
                # Enqueue any constant targets written to (ptr, ptr+1)
                for tgt in ptr_pair_targets.get(ptr, ()):
                    enqueue(tgt, is_target=True)
                # Also check static initial pointer value if mapped
                if is_mapped_code(ptr) and is_mapped_code(ptr + 1):
                    tgt = mem[ptr] | (mem[ptr + 1] << 8)
                    if is_mapped_code(tgt):
                        enqueue(tgt, is_target=True)
                break

            if mn in TERMINATOR_MNEMONICS:
                break

            pc = (pc + sz) & 0xFFFF

    return res


def _is_printable_text_run(chunk: bytes) -> bool:
    if len(chunk) < 4:
        return False
    printable = sum(1 for b in chunk if 32 <= b < 127)
    alpha = sum(1 for b in chunk if (65 <= b <= 90) or (97 <= b <= 122))
    return printable == len(chunk) and alpha >= 2


def emit_listing(
    data: bytes,
    base: int,
    flow: FlowResult | None,
    start_addr: int | None = None,
    end_addr: int | None = None,
    symbols: dict[int, str] | None = None,
    data_ranges: list[tuple[int, int]] | None = None,
    decode_inline_loaders: bool = True,
    inline_loader_targets: set[int] | None = None,
) -> str:
    """Emit formatted 6502 assembly listing from either a FlowResult or linear sweep (`flow=None`)."""
    syms = dict(symbols) if symbols else {}
    dranges = data_ranges or []
    loader_targets = INLINE_LOADER_TARGETS if inline_loader_targets is None else inline_loader_targets
    lo_addr = max(base, start_addr) if start_addr is not None else base
    hi_addr = min(base + len(data), end_addr) if end_addr is not None else base + len(data)

    if flow is None:
        # Linear sweep compatibility pass
        insn_sizes: dict[int, int] = {}
        inline_args: dict[int, int] = {}
        code_targets: set[int] = set()
        data_refs: set[int] = set()
        i = lo_addr - base
        end_off = hi_addr - base
        while i < end_off:
            addr = base + i
            if _in_ranges(addr, dranges):
                i += 1
                continue
            op = data[i]
            if op not in OPCODES:
                i += 1
                continue
            mn, mode = OPCODES[op]
            sz = MODE_SIZE[mode]
            if i + sz > end_off:
                break
            insn_sizes[addr] = sz
            if mode == "rel":
                rel = data[i + 1]
                tgt = (addr + 2 + (rel - 256 if rel >= 128 else rel)) & 0xFFFF
                if lo_addr <= tgt < hi_addr:
                    code_targets.add(tgt)
            elif mode == "abs" and mn in ("JMP", "JSR"):
                tgt = data[i + 1] | (data[i + 2] << 8)
                if lo_addr <= tgt < hi_addr:
                    code_targets.add(tgt)
                if decode_inline_loaders and mn == "JSR" and tgt in loader_targets and i + 7 <= end_off:
                    inline_args[addr + 3] = 4
                    i += 7
                    continue
            i += sz
    else:
        insn_sizes = flow.insn_sizes
        inline_args = flow.inline_args
        code_targets = {a for a in flow.code_targets if lo_addr <= a < hi_addr}
        data_refs = {
            a for a in flow.data_refs
            if lo_addr <= a < hi_addr and a not in insn_sizes and a not in inline_args
        }

    # Build quick set of addresses that are inside an instruction (for BIT-skip detection)
    def fmt_code_sym(addr: int) -> str:
        if addr in syms:
            return syms[addr]
        if addr in code_targets:
            return f"L_{addr:04X}"
        return f"${addr:04X}"

    def fmt_data_sym(addr: int, zp: bool = False) -> str:
        if addr in syms:
            return syms[addr]
        if addr in code_targets:
            return f"L_{addr:04X}"
        if addr in data_refs:
            return f"D_{addr:04X}"
        return f"${addr:02X}" if zp else f"${addr:04X}"

    lines: list[str] = []
    addr = lo_addr
    while addr < hi_addr:
        off = addr - base

        # Inline loader 4-byte argument block
        if addr in inline_args and off + 4 <= len(data):
            fn_bytes = data[off : off + 2]
            dst = data[off + 2] | (data[off + 3] << 8)
            fn_str = "".join(chr(b) if 32 <= b < 127 else "?" for b in fn_bytes)
            arg_hex = " ".join(f"{b:02X}" for b in data[off : off + 4])
            lines.append(f"  ${addr:04X}: {arg_hex}  .inline \"{fn_str}\", ${dst:04X}")
            addr += 4
            continue

        # Reachable code instruction
        if addr in insn_sizes:
            if addr in syms:
                lines.append(f"{syms[addr]}:")
            elif addr in code_targets:
                lines.append(f"L_{addr:04X}:")

            op = data[off]
            mn, mode = OPCODES[op]
            sz = insn_sizes[addr]

            # Handle classic 6502 `BIT $xxxx` ($2C) / `BIT $xx` ($24) skip-trick overlap:
            # if another reachable instruction starts at addr+1, emit this byte as a BIT-skip prefix!
            if op in (0x2C, 0x24) and (addr + 1) in insn_sizes:
                lines.append(f"  ${addr:04X}: {op:02X}        .byte ${op:02X}              ; BIT-skip next instruction")
                addr += 1
                continue
            if sz >= 3 and (addr + 2) in insn_sizes:
                raw_bs = " ".join(f"{b:02X}" for b in data[off : off + 2])
                lines.append(f"  ${addr:04X}: {raw_bs:<9s} .byte ${data[off]:02X}, ${data[off+1]:02X}      ; overlapping instruction")
                addr += 2
                continue

            raw_bs = " ".join(f"{b:02X}" for b in data[off : off + sz])
            comment = ""
            if sz == 1:
                arg = "A" if mode == "acc" else ""
            elif sz == 2:
                v = data[off + 1]
                if mode == "imm":
                    arg = f"#${v:02X}"
                    if 32 <= v < 127:
                        comment = f" ; '{chr(v)}'"
                elif mode == "zp":
                    arg = fmt_data_sym(v, zp=True)
                elif mode == "zpx":
                    arg = f"{fmt_data_sym(v, zp=True)},X"
                elif mode == "zpy":
                    arg = f"{fmt_data_sym(v, zp=True)},Y"
                elif mode == "izx":
                    arg = f"({fmt_data_sym(v, zp=True)},X)"
                elif mode == "izy":
                    arg = f"({fmt_data_sym(v, zp=True)}),Y"
                elif mode == "rel":
                    tgt = (addr + 2 + (v - 256 if v >= 128 else v)) & 0xFFFF
                    arg = fmt_code_sym(tgt)
                else:
                    arg = ""
            else:
                v = data[off + 1] | (data[off + 2] << 8)
                sym = fmt_code_sym(v) if mn in ("JMP", "JSR") else fmt_data_sym(v)
                if mode == "abs":
                    arg = sym
                elif mode == "abx":
                    arg = f"{sym},X"
                elif mode == "aby":
                    arg = f"{sym},Y"
                elif mode == "ind":
                    arg = f"({fmt_data_sym(v)})"
                    comment = " ; indirect jump"
                else:
                    arg = sym

            instr = f"{mn} {arg}".rstrip()
            lines.append(f"  ${addr:04X}: {raw_bs:<9s} {instr:<22s}{comment}")
            addr += sz
            continue

        # Unreached data region: emit labeled `.text` (for clean ASCII runs) or `.byte` chunks
        if addr in syms:
            lines.append(f"{syms[addr]}:")
        elif addr in data_refs:
            lines.append(f"D_{addr:04X}:")

        start_a = addr
        # Check if we are at the start of a clean printable ASCII string (>= 6 chars)
        text_end = addr
        while (
            text_end < hi_addr
            and text_end - addr < 40
            and text_end not in insn_sizes
            and text_end not in inline_args
            and (text_end == addr or (text_end not in syms and text_end not in data_refs))
            and 32 <= data[text_end - base] < 127
        ):
            text_end += 1

        run = data[addr - base : text_end - base]
        if len(run) >= 6 and _is_printable_text_run(run):
            escaped = run.decode("ascii").replace("\\", "\\\\").replace('"', '\\"')
            lines.append(f'  ${start_a:04X}:  .text "{escaped}"')
            addr = text_end
            continue

        # Otherwise emit up to 8 data bytes per line (stopping before any label/code/text run)
        chunk = bytearray()
        while addr < hi_addr and len(chunk) < 8:
            if addr in insn_sizes or addr in inline_args:
                break
            if chunk and (addr in syms or addr in data_refs):
                break
            # Stop before a clean >= 6-char ASCII run so it starts on its own `.text` line
            if chunk and 32 <= data[addr - base] < 127:
                look = addr
                while (
                    look < hi_addr
                    and look - addr < 6
                    and look not in insn_sizes
                    and look not in inline_args
                    and 32 <= data[look - base] < 127
                ):
                    look += 1
                if look - addr >= 6 and _is_printable_text_run(data[addr - base : look - base]):
                    break
            chunk.append(data[addr - base])
            addr += 1

        hex_bytes = ", ".join(f"${b:02X}" for b in chunk)
        asc = "".join(chr(b) if 32 <= b < 127 else "." for b in chunk)
        lines.append(f"  ${start_a:04X}:  .byte {hex_bytes:<38s} ; |{asc}|")

    return "\n".join(lines) + "\n"


def disassemble(
    data: bytes,
    base: int,
    start_addr: int | None = None,
    end_addr: int | None = None,
    symbols: dict[int, str] | None = None,
    data_ranges: list[tuple[int, int]] | None = None,
    decode_inline_loaders: bool = True,
    flow_entries: list[int] | None = None,
    peer_segments: list[tuple[int, bytes]] | None = None,
    inline_loader_targets: set[int] | None = None,
) -> str:
    """Disassemble a binary buffer (flow-based if `flow_entries` is given, else linear sweep)."""
    flow = None
    if flow_entries is not None:
        segs = list(peer_segments) if peer_segments else []
        segs.append((base, data))
        flow = trace_flow(
            segs,
            seeds=flow_entries,
            data_ranges=data_ranges,
            decode_inline_loaders=decode_inline_loaders,
            inline_loader_targets=inline_loader_targets,
        )
    return emit_listing(
        data,
        base=base,
        flow=flow,
        start_addr=start_addr,
        end_addr=end_addr,
        symbols=symbols,
        data_ranges=data_ranges,
        decode_inline_loaders=decode_inline_loaders,
        inline_loader_targets=inline_loader_targets,
    )


def _format_flow_header(
    flow: FlowResult, base: int, length: int, group_members: list[str]
) -> str:
    end = base + length
    code_bytes = sum(sz for a, sz in flow.insn_sizes.items() if base <= a < end)
    inline_bytes = sum(sz for a, sz in flow.inline_args.items() if base <= a < end)
    data_bytes = max(0, length - code_bytes - inline_bytes)
    pct = (100.0 * (code_bytes + inline_bytes) / length) if length else 0.0
    n_insns = sum(1 for a in flow.insn_sizes if base <= a < end)
    ind_in_mod = [a for a in flow.indirect_jumps if base <= a < end]
    lines = [
        f"; Mode:   flow-based recursive descent (group: {', '.join(group_members)})",
        f"; Stats:  {n_insns} instructions, {code_bytes + inline_bytes} B code ({pct:.1f}%), {data_bytes} B data/unreached",
    ]
    if ind_in_mod:
        lines.append("; Notice: indirect JMP(s) at " + ", ".join(f"${a:04X}" for a in sorted(ind_in_mod)))
    return "\n".join(lines) + "\n\n"


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description="Flow-based MOS 6502 disassembler for C64 Project: Stealth Fighter.")
    parser.add_argument("input", nargs="?", help="Path to C64 PRG (or raw binary with --raw)")
    parser.add_argument("--module", help="Named module from data/extract/ with preset runtime address")
    parser.add_argument("--all-modules", action="store_true", help="Regenerate all 19 built-in modules into --out-dir")
    parser.add_argument("--out-dir", default="disasm", help="Output directory for --all-modules (default: disasm)")
    parser.add_argument("--extract-dir", default="data/extract", help="Path to data/extract/")
    parser.add_argument("--list-modules", action="store_true", help="List built-in module presets")
    parser.add_argument("--base", help="Override runtime base address in hex (e.g. 0x0900 or $0900)")
    parser.add_argument("--raw", action="store_true", help="Input has no 2-byte PRG load header")
    parser.add_argument("--start", help="Start address in hex")
    parser.add_argument("--end", help="End address (exclusive) in hex")
    parser.add_argument("--entry", help="Comma-separated extra flow entry addresses in hex (e.g. 0x0900,0x1722)")
    parser.add_argument("--linear", action="store_true", help="Use linear sweep instead of flow-based recursive descent")
    parser.add_argument("--no-group", action="store_true", help="Do not load peer modules for cross-module flow discovery")
    parser.add_argument("--data-ranges", help="Comma-separated hex ranges to force as .byte data")
    parser.add_argument("--symbols", help="Path to custom symbol table (.json or text) layered on top")
    parser.add_argument("--symbols-dir", default="disasm/symbols", help="Directory for auto-loaded group symbol maps")
    parser.add_argument("--no-project-symbols", action="store_true", help="Disable auto-loading disasm/symbols/<group>.json")
    parser.add_argument("--no-c64-symbols", action="store_true", help="Disable built-in C64/KERNAL symbols")
    parser.add_argument("--no-inline-loaders", action="store_true", help="Do not decode JSR $17FF/$C7AE inline args")
    parser.add_argument("-o", "--output", help="Write disassembly to file instead of stdout")
    args = parser.parse_args(argv)

    if args.list_modules:
        print("Built-in module presets (verified runtime load addresses & flow groups):")
        for name, p in MODULE_PRESETS.items():
            ents = ", ".join(f"${e:04X}" for e in p.entries) or "(via group)"
            print(f"  {name:<5s} ${p.base:04X}  [{p.group:<10s}]  entries={ents:<24s}  {p.description}")
        return 0

    if args.all_modules:
        out_dir = Path(args.out_dir)
        out_dir.mkdir(parents=True, exist_ok=True)
        for name in MODULE_PRESETS:
            sub_argv = ["--module", name, "--extract-dir", args.extract_dir, "--symbols-dir", args.symbols_dir, "-o", str(out_dir / f"{name}.asm")]
            if args.symbols:
                sub_argv.extend(["--symbols", args.symbols])
            if args.no_project_symbols:
                sub_argv.append("--no-project-symbols")
            if args.no_c64_symbols:
                sub_argv.append("--no-c64-symbols")
            if args.no_inline_loaders:
                sub_argv.append("--no-inline-loaders")
            if args.linear:
                sub_argv.append("--linear")
            if args.no_group:
                sub_argv.append("--no-group")
            rc = main(sub_argv)
            if rc != 0:
                return rc
        return 0

    extra_entries = [parse_hex(x) for x in args.entry.split(",") if x.strip()] if args.entry else []
    extract_dir = Path(args.extract_dir)
    symbols_dir = Path(args.symbols_dir)
    peer_segments: list[tuple[int, bytes]] = []
    group_members: list[str] = []
    seeds: list[int] = []
    dranges = parse_ranges(args.data_ranges)
    symbol_paths: list[Path] = []
    inline_loader_targets: set[int] = set(INLINE_LOADER_TARGETS)

    if args.module:
        mod = args.module.lower()
        if mod not in MODULE_PRESETS:
            print(f"Unknown module '{args.module}'. Use --list-modules.", file=sys.stderr)
            return 1
        preset = MODULE_PRESETS[mod]
        in_path = extract_dir / mod
        raw = in_path.read_bytes()
        prg_hdr = struct.unpack_from("<H", raw, 0)[0]
        body = raw[2:]
        base = parse_hex(args.base) if args.base else preset.base
        header = (
            f"; Module: {mod} ({preset.description})\n"
            f"; File:   {in_path} ({len(raw)} bytes, PRG header=${prg_hdr:04X})\n"
            f"; Base:   ${base:04X}-${base + len(body):04X} ({len(body)} bytes)\n"
        )
        seeds.extend(preset.entries if not args.base else (base,))
        group_members.append(mod)
        inline_loader_targets = set(GROUP_INLINE_LOADERS.get(preset.group, set()))

        if not args.no_project_symbols:
            sym_group = MODULE_SYMBOL_FILE_OVERRIDE.get(mod, preset.group)
            cand = symbols_dir / f"{sym_group}.json"
            if cand.exists():
                symbol_paths.append(cand)

        # Load peer modules in the same runtime memory group so cross-module calls seed all entries!
        if not args.linear and not args.no_group and preset.group not in ("standalone", "drive"):
            for peer_name, peer in MODULE_PRESETS.items():
                if peer_name == mod or peer.group != preset.group:
                    continue
                peer_path = extract_dir / peer_name
                if peer_path.exists():
                    peer_segments.append((peer.base, peer_path.read_bytes()[2:]))
                    seeds.extend(peer.entries)
                    group_members.append(peer_name)
    elif args.input:
        in_path = Path(args.input)
        raw = in_path.read_bytes()
        if args.raw:
            body = raw
            base = parse_hex(args.base) if args.base else 0x0000
            header = f"; File:   {in_path} (raw, ${base:04X}-${base + len(body):04X})\n"
        else:
            prg_hdr = struct.unpack_from("<H", raw, 0)[0]
            body = raw[2:]
            base = parse_hex(args.base) if args.base else prg_hdr
            header = (
                f"; File:   {in_path} (PRG header=${prg_hdr:04X}, "
                f"base=${base:04X}-${base + len(body):04X})\n"
            )
        entry = None if args.raw else basic_sys_entry(body, base)
        seeds.append(entry if entry is not None else base)
        if entry is not None:
            header += f"; BASIC:  line {int.from_bytes(body[2:4], 'little')} calls SYS {entry} (${entry:04X})\n"
            dranges.append((base, int.from_bytes(body[:2], "little") + 1))
        group_members.append(in_path.name)
    else:
        parser.print_help()
        return 1

    seeds.extend(extra_entries)
    if args.symbols:
        symbol_paths.append(Path(args.symbols))
    syms = load_symbols(symbol_paths, include_c64=not args.no_c64_symbols)
    if symbol_paths:
        sym_desc = ", ".join(str(p) for p in symbol_paths)
        header += f"; Symbols: {sym_desc}\n"
    start_addr = parse_hex(args.start) if args.start else None
    end_addr = parse_hex(args.end) if args.end else None

    if args.linear:
        listing = header + "; Mode:   linear sweep\n\n" + emit_listing(
            body,
            base=base,
            flow=None,
            start_addr=start_addr,
            end_addr=end_addr,
            symbols=syms,
            data_ranges=dranges,
            decode_inline_loaders=not args.no_inline_loaders,
            inline_loader_targets=inline_loader_targets,
        )
    else:
        segs = list(peer_segments) + [(base, body)]
        flow = trace_flow(
            segs,
            seeds=seeds,
            data_ranges=dranges,
            decode_inline_loaders=not args.no_inline_loaders,
            inline_loader_targets=inline_loader_targets,
        )
        listing = header + _format_flow_header(flow, base, len(body), group_members) + emit_listing(
            body,
            base=base,
            flow=flow,
            start_addr=start_addr,
            end_addr=end_addr,
            symbols=syms,
            data_ranges=dranges,
            decode_inline_loaders=not args.no_inline_loaders,
            inline_loader_targets=inline_loader_targets,
        )

    if args.output:
        out_p = Path(args.output)
        out_p.parent.mkdir(parents=True, exist_ok=True)
        out_p.write_text(listing, encoding="utf-8")
        first_stats = next((l for l in listing.splitlines() if l.startswith("; Stats:")), "")
        print(f"Wrote {out_p} ({len(listing.splitlines())} lines) {first_stats}")
    else:
        sys.stdout.write(listing)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
