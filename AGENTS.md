# AGENTS.md

Guidelines and essential technical context for AI agents working on reversing and porting C64 *Project: Stealth Fighter* (F-19 Stealth Fighter, 1987, MicroProse) to the Web.

## 1. Repository Rules & Conventions

- **Treat `data/` as strictly read-only.** Never modify, overwrite, or delete files in `data/disk/` or `data/extract/`. All unpacked binaries, decoded images, JSON exports, disassemblies, and build artifacts belong outside `data/` (e.g., `tools/`, `disasm/`, `assets/`, `web/`).
- **Document verified facts only.** Whenever identifying memory addresses, file roles, data structures, or 6502 routines, verify them against the actual binaries in `data/extract/` rather than relying on assumptions from the later PC *F-19 Stealth Fighter* (which shares concepts and theaters but has a different codebase and asset format).
- **Keep `docs/` up to date.** As new binary formats, memory variables, or subsystems are decoded, update `docs/FILE_INVENTORY.md` or add focused specs under `docs/` (e.g., `docs/RLE_FORMAT.md`, `docs/MEMORY_MAP.md`, `docs/THEATER_FORMAT.md`, `docs/3D_MODELS.md`).

## 2. Key Technical Facts About the C64 Binaries

Consult [`docs/FILE_INVENTORY.md`](docs/FILE_INVENTORY.md) before analyzing any file. Keep these C64-specific gotchas in mind:

1. **PRG load headers are usually dummy values.** Every file in `data/extract/` has a 2-byte little-endian C64 PRG header, frequently `$2000` or `$8000`. The game's loaders (`s`, `end`, `in`, `ng`, `st`'s `$17FF`, `tt`'s `$C7AE`) load with KERNAL secondary address `0` and supply the **real runtime base address** explicitly. Always disassemble code using its **runtime address**, not its PRG header address!
   - Examples: `st` runs at `$0900` (PRG `$8000`), `s` runs at `$0900` (PRG `$8000`), `d3` runs at `$8100` (PRG `$2000`), `end` runs at `$7000` (PRG `$8000`), `in` runs at `$3900` (PRG `$2000`), `br` runs at `$5C00` (PRG `$2000`), `ng` runs at `$A000` (PRG `$2000`), `m` runs at `$2583` (PRG `$2000`), `sb` runs at `$8503` (PRG `$8000`), `mr` runs at `$F1C8` (PRG `$2000`).
2. **Memory banking (`$01` CPU port).** The flight simulator uses nearly the entire 64 KB RAM map, banking out BASIC (`$A000–$BFFF`), I/O (`$D000–$DFFF`), and KERNAL (`$E000–$FFFF`) via `$01` (`$30`, `$34`, `$35`, `$36`). Modules like `lh` (`$E000`), `cd` (`$E8CC`), `is` (`$EC00`), `cp` chunks (`$D040`, `$EE08`), and `mr` (`$F1C8`) reside in RAM underneath I/O and KERNAL ROM.
3. **DSD 1581 crack artifacts.** This disk image is a 1990 1581 conversion by DSD:
   - `stealth fighter` is multi-stage crunched (Stages 1–2 unpack DSD's cracktro at `$C000`; Stage 3 unpacks the original MicroProse boot loader).
   - `f`, `f6`, `f9` are MicroProse's 1541 fastloader uploaders with their entry points patched to `RTS` (`$60 $60 $60`).
   - `o` and `p` are legacy 1541 drive-side binaries (unused under DSD's patch) and can be ignored for the Web port.
   - `pa` is a DSD-replaced dummy file (`"OGRE AND CRAZY CAJE RULEDSD1990"`).
   - `q0` and `sf` are 4-byte disk-side verification markers.
   - `change drive #` is a standalone 1541/1581 device-number utility and is not part of the game.
   - `stealth pilot` is a sample 38-byte pilot save record (`$CF3A`, `"OGRE of DSD"`).
4. **MicroProse RLE format.** 46 standalone files plus `bq` (3 concatenated streams) and `wd` (absolute-address header) use the in-place RLE algorithm implemented in `st` (relocated to `$1722`). See `docs/FILE_INVENTORY.md` Section 2 for the exact header and decoding rules.
5. **Pre-relocated 3D models (`za`–`zm`).** The 13 aircraft models embed absolute 16-bit pointers for their target load slots: `za`–`ze` target `$7240`, and `zf`–`zm` target `$7040`.

## 3. Available Reverse-Engineering Tools (`tools/`)

All tools in `tools/` use only the Python 3 standard library (zero external dependencies) and read directly from `data/extract/` without modifying it. Prefer using and extending these tools over writing throwaway inline scripts.

- **[`tools/rle.py`](tools/rle.py)** — MicroProse RLE decompressor & 3-stage `stealth fighter` boot PRG unpacker.
  - Handles all 46 standard RLE files, concatenated multi-stream `bq` (3 chunks), and absolute-header `wd`.
  - Examples:
    - `python3 tools/rle.py --list` — list all 48 detected RLE files and unpacked sizes
    - `python3 tools/rle.py --all --unpack-boot --out build/unpacked` — unpack every RLE stream plus `cracktro_c000.prg` and `boot_loader_0801.prg`
    - `python3 tools/rle.py data/extract/am -o build/am.bin` — decompress a single file
- **[`tools/render_vic.py`](tools/render_vic.py)** — Pure-Python VIC-II graphics renderer & PNG exporter (Colodore C64 palette).
  - Exports all 9 character-mode screens (`am`, `cb`, `cl`, `nb`, `gd`, `bd`, `gr`, `dh`, `ts`) using their embedded `$0BE8–$0BEB` VIC-II color registers, multicolor bitmaps (`rc`, `r0`–`r6`, `l0`–`l4`, `bq[0..2]`, `cp`), hi-res bitmaps (`cr`, `lg`, `wd`), parallax tile banks (`mm`), charsets (`tn`, `f0`–`f4`), hardware sprites (`is`, `lh`, `mm_sprites`), and theater mini-maps (`m0`–`m4`).
  - Examples:
    - `python3 tools/render_vic.py --all --out build/images` — batch-render all visual assets (incl. `lh` 62 HUD sprites) to PNG
    - `python3 tools/render_vic.py --file cp --out build/cp.png` — render one named asset
    - `python3 tools/render_vic.py --composite r6 l4 --out build/r6_l4.png` — composite a medal overlay (`l0`–`l4`) onto a rank screen (`r0`–`r6`)
- **[`tools/disasm6502.py`](tools/disasm6502.py)** — Flow-based (recursive-descent) C64-aware MOS 6502 disassembler.
  - Traces control flow across cross-module memory groups (`side1`: `st`+`in`+`br`, `side2`: `s`+`m`+`i`+`n`+`sb`+`mr`, `title`: `ms`+`d3`+`tt`), automatically separating reachable code from `.byte`/`.text` data tables, discovering IRQ/NMI vectors and constant indirect-jump targets, handling `BIT`-skip (`$2C`/`$24`) overlaps, labeling code (`L_xxxx:`) and data references (`D_xxxx:`), auto-loading group symbol maps from `disasm/symbols/<group>.json`, and decoding group-scoped inline loader args (`JSR $17FF` in `side1`, `JSR $C7AE` in `title`). Also supports `--all-modules`, `--linear`, `--entry`, `--symbols`, `--no-project-symbols`, and `--data-ranges`.
  - Examples:
    - `python3 tools/disasm6502.py --list-modules` — show all 19 preset modules, runtime load addresses, groups, and entry seeds
    - `python3 tools/disasm6502.py --module st --start 0x0900 --end 0x09A0` — inspect a code range
    - `python3 tools/disasm6502.py --all-modules --out-dir disasm` — regenerate all 19 annotated listings using `disasm/symbols/*.json`
- **[`tools/extract_3d.py`](tools/extract_3d.py)** — 3D enemy aircraft (`za`–`zm`) & theater ground/airport/ship/landscape (`w0`–`w4`) decoder, JSON/OBJ exporter, and wireframe preview renderer.
  - Decodes all 13 aircraft models (LOD 0 & LOD 1) plus all 122 theater ground/airport/ship/landscape 3D objects across `w0`–`w4` (labeled from `j0`–`j4`) per [`docs/3D_MODELS.md`](docs/3D_MODELS.md).
  - Examples:
    - `python3 tools/extract_3d.py --list` — list all 13 aircraft and all 5 theaters' 3D ground object summaries
    - `python3 tools/extract_3d.py --all --out build/models --render build/images/models` — export `aircraft.json`, `world_objects.json`, 148 Wavefront `.obj` files, and 19 wireframe preview PNGs
- **[`tools/extract_world.py`](tools/extract_world.py)** — Theater world tilemap (`w0`–`w4`, `j0`–`j4`, `f0`–`f4`), target/runway placement table & math lookup-table (`lt`, `mt`, `ld`, 33 cockpit lamps) extractor and tactical map PNG renderer.
  - Decodes all 5 theaters' 32×32 tilemaps, per-cell destruction bitmasks, 36 tile definitions (Pass 1 & Pass 2 4-byte 3D placement records with exact 1:1 `offset_xyz` world coordinates + water/crash flags), 40 target sites, 12 runways/carriers, plus `lt` (`LOG2`/`EXP2` relocated to `$0900`), `mt` (`ATAN`/`ABS_SIN`/`TAN`/throttle/LOD), `ld` (`$0200–$07FF` constant tails), and 33 cockpit warning lamp coordinates per [`docs/THEATER_FORMAT.md`](docs/THEATER_FORMAT.md).
  - Examples:
    - `python3 tools/extract_world.py --list` — print summary of all 5 theaters and math tables
    - `python3 tools/extract_world.py --all --out build/world --render build/images/maps` — export `theaters.json`, `math_tables.json`, and 10 clean/annotated 512×512 tactical map PNGs
- **[`tools/extract_missions.py`](tools/extract_missions.py)** — Weapons, enemy aircraft/SAM stats, difficulty & theater airspace config extractor (`in`, `ai0`–`ai3`).
  - Decodes all 18 internal-bay weapons (`$4048`), 15 enemy aircraft profiles (`$4392`), 9 enemy AAM profiles (`$43FA`), 17 ground SAM/radar systems (`$4436`), 5×27 ground site role bytes (`$42B5`), 3 landing modes (`$3D79`), 9 tension×quality matrices (`$3D95`), friendly airspace boxes (`$3DE2`), and `ai0`–`ai3` per [`docs/GAMEPLAY_FORMULAS.md`](docs/GAMEPLAY_FORMULAS.md).
  - Examples:
    - `python3 tools/extract_missions.py --list` — print summary of all 18 weapons and friendly airspace boxes
    - `python3 tools/extract_missions.py --all --out build/world` — export `weapons.json`, `enemies.json`, and `mission_configs.json`
- **[`tools/sid_frames.py`](tools/sid_frames.py)** — 6502 instruction-level stepper for `data/extract/ms` + `data/extract/tt` capturing all 11,760 PAL SID register frames into `ms_sid_frames.json`.

## 4. Recommended Directory Layout for Future Work

As the project grows, keep reverse-engineering artifacts cleanly separated from the web application:

- `docs/` — Architecture notes, file inventories, decoded binary format specs, runtime memory & symbol map ([`docs/MEMORY_MAP.md`](docs/MEMORY_MAP.md)), gameplay & math documentation.
- `tools/` — Deterministic Python scripts for unpacking RLE assets, rendering VIC-II graphics, decoding theater maps & 3D geometry, and producing annotated 6502 disassemblies.
- `disasm/` — Annotated 6502 disassembly listings and group symbol maps under `disasm/symbols/` (`side2.json`, `side1.json`, `debrief.json`, `title.json`).
- `build/` — Generated unpacked binaries and rendered PNGs (ephemeral / reproducible from `data/extract/`).
- `web/` — The Web port (TypeScript/HTML5 Canvas or WebGL + Web Audio), loading clean converted assets or reading `data/extract/` via build-time extraction scripts.

## 5. Workflow Guidance

- **Asset pipeline first:** Extend `tools/` with deterministic extractors (e.g., theater maps `w0`–`w4`, 3D models `za`–`zm`, HUD sprites `lh`, lookup tables `lt`/`mt`) reading directly from `data/extract/` so every asset used in the Web port is reproducibly derived from the original C64 files.
- **Disassembly & symbol hygiene:** Use `tools/disasm6502.py --module <name>` rather than disassembling against raw PRG headers. Whenever new verified variables or subroutines are identified, add them to `disasm/symbols/<group>.json`, document them in `docs/MEMORY_MAP.md`, and run `python3 tools/disasm6502.py --all-modules --out-dir disasm`.
- **Incremental verification:** Verify each decoded format visually or programmatically (e.g., inspect PNGs from `tools/render_vic.py`, plot `za`–`zm` and `w0`–`w4` 3D wireframes, cross-check `lt`/`mt` lookup tables) before porting the consuming game logic.
