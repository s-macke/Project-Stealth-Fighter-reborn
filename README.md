# F-19 Stealth Fighter (C64) — Reverse Engineering & Web Port

Reverse-engineering project and Web port of MicroProse's 1987 Commodore 64 stealth combat flight simulator ***Project: Stealth Fighter*** (packaged here as `F-19_Stealth_Fighter_1987_Microprose.d81`, featuring the F-19 Stealth Fighter and serving as the direct C64 predecessor to *F-19 Stealth Fighter*).

## Project Goals

1. **Identify & Document All Original Assets and Code** — Catalog every file from the `.d81` disk image, verify runtime memory layouts, and document binary formats (RLE graphics, theater maps, 3D wireframe/polygon models, lookup tables, SID music, and 6502 code modules).
2. **Reverse Engineer the Simulation & UI** — Disassemble and analyze the C64 6502 modules covering the title sequence, pre-flight menus, mission briefing, weapons loadout, 3D flight simulation engine (`m`, `sb`, `i`, `n`, `mr`), stealth/radar/SAM models, and post-mission debriefing (`ng`).
3. **Port to the Web** — Build an authentic, playable browser implementation using decoded original assets (bitmaps, character sets, theater maps, 3D models, audio) and faithful simulation logic.

## Repository Structure

```text
.
├── AGENTS.md                 # Guidelines & technical context for AI coding agents
├── README.md                 # Project overview and quick start
├── data/
│   ├── disk/
│   │   └── F-19_Stealth_Fighter_1987_Microprose.d81   # Source 800 KB 1581 disk image
│   └── extract/              # 100 extracted C64 PRG files (read-only originals)
├── disasm/
│   ├── *.asm                 # Flow-based annotated 6502 disassemblies for all code modules
│   └── symbols/              # Verified per-group symbol maps (side2, side1, debrief, title)
├── docs/
│   ├── ROADMAP.md            # Port status, component map and review findings
│   ├── FILE_INVENTORY.md     # Complete catalog of all 100 files, RLE format & memory map
│   ├── GAME_FLOW.md          # Complete boot-to-debriefing state machine, menus & career paths
│   ├── GAMEPLAY_FORMULAS.md  # Exact physics, landing, stealth/RCS, weapons, scoring & SID specs
│   ├── 3D_MODELS.md          # Binary specification for za-zm aircraft & w0-w4 world 3D models
│   ├── THEATER_FORMAT.md     # Binary specification for world tilemaps, placements & math tables
│   ├── MEMORY_MAP.md         # Verified runtime zero-page, RAM state & subroutine reference
│   └── SIM_ARCHITECTURE.md   # Flight simulator loop, 3D pipeline, physics, stealth & audio specs
├── web/                      # TypeScript browser port (Canvas and Web Audio)
└── tools/
    ├── rle.py                # MicroProse RLE decompressor & stealth fighter boot unpacker
    ├── render_vic.py         # Pure-Python VIC-II graphics renderer (PNG exporter, incl. lh)
    ├── disasm6502.py         # C64-aware flow-based (recursive-descent) MOS 6502 disassembler
    ├── extract_3d.py         # 3D enemy aircraft (za-zm) & world objects (w0-w4) extractor
    ├── extract_world.py      # Theater tilemaps, 3D placements, lamps, tactical PNGs & math tables
    ├── export_web_assets.py  # Generate browser-ready assets from original files
    └── extract_missions.py   # 18 weapons, enemy/SAM stats, difficulty & airspace config extractor
```

## Run the Web Port

Run these commands from the repository root with Node.js, npm, and Python 3 installed.

```bash
cd web
npm ci
npm run dev
```

Open the local URL printed by Vite. Both `npm run dev` and `npm run build` generate the required assets from `data/extract/`. To serve the production build locally, run `npm run build` followed by `npm run preview`.

Run `npm test` from `web/` for the gameplay regressions. The command regenerates the C64 assets and runs the Vitest suite.

## Quick Start (Reverse-Engineering Tools)

All scripts in `tools/` require only Python 3 (standard library only):

```bash
# Unpack all 48 RLE files (50 streams) + 3-stage `stealth fighter` boot loader
python3 tools/rle.py --all --unpack-boot --out build/unpacked

# Render all 43 VIC-II screens, bitmaps, charsets, sprites & mini-maps to PNG
python3 tools/render_vic.py --all --out build/images

# Extract all 13 3D enemy aircraft models & 122 theater ground objects to JSON, OBJ & wireframe PNGs
python3 tools/extract_3d.py --all --out build/models --render build/images/models

# Extract all 5 theater tilemaps, target/runway placements, math tables & 512x512 tactical map PNGs
python3 tools/extract_world.py --all --out build/world --render build/images/maps

# Disassemble a game module (auto-loads disasm/symbols/<group>.json) or regenerate all 19 modules
python3 tools/disasm6502.py --list-modules
python3 tools/disasm6502.py --module s
python3 tools/disasm6502.py --all-modules --out-dir disasm

# Regenerate the boot stub listing after unpacking the boot PRG
python3 tools/disasm6502.py build/unpacked/boot_loader_0801.prg --end 0x084E -o disasm/boot_loader_0801.asm
```

## Original Game Architecture (Summary)

The source `.d81` image is a 1990 1581 conversion by **DSD** merging both sides of the original 2-sided 1541 release into 103 directory entries (100 unique files after deduplicating `O`, `P`, and `SF`):

- **Boot & Title Sequence:** `stealth fighter` (multi-stage crunched PRG containing DSD's 1581 cracktro + MicroProse boot loader), `ms` (SID music), `d3`/`wd` (3D rotating F-19 intro), `tt`/`lg`/`mm`/`tn`/`cr` (title & credits screens).
- **Pre-Flight & Debriefing (Side 1):** `st` (main menu, pilot logbook, aircraft ID quiz, mission generator), `br` (mission briefing), `in` (weapons bay loadout), `ng` (debriefing, ratings, promotions, medals), plus 9 character-mode UI screens (`am`, `cb`, `cl`, `nb`, `gd`, `bd`, `gr`, `dh`, `ts`) and 15 multicolor bitmap/overlay files (`rc`, `r0`–`r6`, `l0`–`l4`, `bq`).
- **World Theaters & 3D Aircraft:** 5 regions (`0` Libya Training, `1` Libya, `2` Persian Gulf, `3` North Cape, `4` Central Europe), each defined by 4 RLE-compressed files (`w0`–`w4`, `m0`–`m4`, `j0`–`j4`, `f0`–`f4`), plus 13 pre-relocated 3D enemy aircraft models (`za`–`zm`).
- **Flight Simulator (Side 2):** Loaded by `s` (`$0900`) into a tightly packed 64 KB memory map: `m` (`$2583`), `lt` (`$4000`), `i` (`$4800`), `h3`/`h2`/`hd`/`ld`, `mt`, `n`, `ai0`–`ai3`, `sb` (`$8503–$CF7D`, 19 KB simulation core), `cp` (cockpit VIC-II graphics), `lh` (compressed HUD/cockpit sprite shapes), `cd`, `is` (hardware sprites), `mr` (`$F1C8`, combat/ejection results), and `end` (return-to-debriefing loader).

See [docs/FILE_INVENTORY.md](docs/FILE_INVENTORY.md) for the complete file-by-file breakdown and [docs/MEMORY_MAP.md](docs/MEMORY_MAP.md) for the verified runtime symbol and memory reference.

## Roadmap

- [x] Inspect `.d81` disk image and identify all 100 files in `data/extract/`
- [x] Reverse-engineer MicroProse RLE compression and Side 1 / Side 2 load tables
- [x] Build reusable tooling (`tools/`) for RLE unpacking, VIC-II bitmap/charset/sprite rendering, and C64-aware MOS 6502 disassembly
- [x] Decode theater map formats (`w0`–`w4`, `m0`–`m4`, `j0`–`j4`, `f0`–`f4`), 3D geometry (`za`–`zm`, `w0`–`w4`), and math lookup tables (`lt`, `mt`, `ld`)
- [x] Disassemble and document flight physics, 3D renderer, stealth/radar model, and weapons/AI (`m`, `sb`, `i`, `n`, `mr`)
- [x] Build the browser port with pre-flight, flight simulation, and debriefing. See the [port roadmap](docs/ROADMAP.md) for the nine implemented steps, C64 comparisons and verification details.
