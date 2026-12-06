# File Inventory — `data/extract/`

Complete reverse-engineered catalog of all **100 files** extracted from [`F-19_Stealth_Fighter_1987_Microprose.d81`](../data/disk/F-19_Stealth_Fighter_1987_Microprose.d81).

> **Historical Note:** Although the disk image is named `F-19_Stealth_Fighter_1987_Microprose.d81`, the C64 game on disk is MicroProse's ***Project: Stealth Fighter*** (1987, designed by Jim Synoski & Arnold Hendrick), which features the F-19 Stealth Fighter and was the C64 predecessor to the 1988 PC release *F-19 Stealth Fighter*. This specific `.d81` image is a 1990 1581 conversion by **OGRE / Crazy Caje of DSD**, combining both sides of the original 2-sided 1541 release onto a single 800 KB disk and patching the 1541 fastloader to use standard KERNAL I/O.

---

## 1. D81 Disk Layout & Duplicate Entries

The `.d81` directory contains **103 PRG entries**, whereas `data/extract/` contains **100 files**. This is because the original game shipped on two 1541 disk sides that were merged sequentially into the D81 directory:

- **Entries 0–75 (Side 1):** Boot, utilities, title sequence, pre-flight menus, mission briefing, loadout, debriefing, theater data, and 3D aircraft models (`STEALTH FIGHTER` through `ZM`).
- **Entries 76–102 (Side 2):** Flight simulator engine, cockpit, HUD, AI tables, and end-of-flight transition (`AI0` through `SF`).

Three files appear on both sides in the D81 directory and are **byte-for-byte identical** across both copies, resulting in 100 unique files in `data/extract/`:

| D81 Name | Side 1 Sector | Side 2 Sector | Size | SHA-256 (prefix) | Identical? |
| :--- | :---: | :---: | :---: | :---: | :---: |
| `O` | T45/S06 | T51/S09 | 754 B | `e1a1d87d7295` | Yes |
| `P` | T45/S09 | T51/S12 | 704 B | `ccd29af89a34` | Yes |
| `SF` | T46/S18 | T28/S02 | 4 B | `99af6dc64735` | Yes |

---

## 2. Important Binary Conventions

### C64 PRG Load Headers Are Often Overridden
Every extracted file begins with a 2-byte little-endian C64 PRG load address. However, most game modules are loaded via KERNAL `SETLFS` with secondary address `0` (or the game's inline loader `JSR $17FF` / `JSR $C7AE`), which **ignores** the PRG header address (commonly dummy `$2000` or `$8000`) and loads the payload directly to a caller-specified target RAM address. Both the PRG header address and the actual runtime load address are documented below.

### MicroProse RLE Compression Format
**46 standalone files** plus **`bq`** (3 concatenated streams) and **`wd`** (absolute-address header variant) use MicroProse's in-place RLE compression, decompressed by the resident routine at `$1722` (relocated from `st+$0E22`) and equivalent routines in `tt` / `ng`:

- **5-byte header** (after the 2-byte PRG load address):
  - `byte 0`: `escape` byte
  - `bytes 1..2`: `unpacked_len` (16-bit LE; for `wd`, destination base `$9800`)
  - `bytes 3..4`: `packed_len` (16-bit LE, equals total payload length including the 5-byte header; for `wd`, end address `$9B42`)
- **Stream decoding** (starting at payload byte `5` until `unpacked_len` bytes are emitted):
  - Read `b`. If `b != escape`, emit `b`.
  - If `b == escape`, read `val` and `cnt`, then emit `val` **`4 + cnt`** times.
  - While `cnt == 0xFF` and output is not complete, read the next `cnt` byte and emit `val` an additional `cnt` times.

---

## 3. Execution & Module Loading Flow

```mermaid
flowchart TD
    BOOT["stealth fighter\n(DSD 1581 cracktro -> Boot Loader)"]
    BOOT -->|"loads"| F["f ($0400, DSD RTS stub)"]
    BOOT -->|"loads"| MS["ms (SID music)"]
    BOOT -->|"loads"| CR["cr (credits bitmap)"]
    BOOT -->|"loads"| D3["d3 + wd (3D F-19 demo)"]
    BOOT -->|"loads"| TT["tt (Title controller)\nloads lg, mm, tn"]
    BOOT -->|"launches"| ST["st ($8000, Main Menu & Briefing Orchestrator)"]

    ST -->|"loads UI screens"| UI["am, cl, nb, cb (4 KB charset screens)"]
    ST -->|"loads modules"| BR["br ($5C00, Briefing)"]
    ST -->|"loads modules"| IN["in ($3900, Weapons Loadout)"]
    ST -->|"loads region 0..4"| REG["w0-w4, m0-m4, j0-j4, f0-f4"]
    ST -->|"loads aircraft models"| Z["za-ze ($7240) + zf-zm ($7040)"]
    ST -->|"pilot save/load"| SP["stealth pilot ($CF3A)"]

    IN -->|"loads"| AI["ai0-ai3 ($8010) + f6, f9"]
    IN -->|"launches Side 2"| S["s ($0900, Flight Sim Loader)"]

    S -->|"loads"| SIM["cp, sb, m, mr, i, n, lh, ld,\ncd, lt, mt, hd, h2, h3, is"]
    SIM -->|"mission end"| END["end ($7000, Post-Flight Loader)\npre-loads bq ($0C00)"]
    END -->|"launches"| NG["ng ($A000, Debriefing & Awards)"]

    NG -->|"unpacks $0C00"| BQ["bq (3 outcome bitmaps)"]
    NG -->|"loads screens"| DEB["gd, bd, gr, dh, ts, rc\nr0-r6 (ranks), l0-l4 (medals)"]
    NG -->|"next mission"| ST
```

---

## 4. Complete File Catalog (All 100 Files)

### 4.1 Boot, Utilities, Save Data & Disk Markers (6 files)

| File | Size | PRG Addr | Runtime Addr | Format | Role & Notes |
| :--- | ---: | :---: | :---: | :--- | :--- |
| `stealth fighter` | 6,404 B | `$0801` | `$0801` / `$C000` | Multi-stage crunched PRG | Main executable (`1990 SYS (2064)`). Stage 1–2 unpacks DSD's 1581 cracktro at `$C000–$CFFF`; pressing a key unpacks Stage 3 — the original MicroProse boot loader (`PROJECT: STEALTH FIGHTER (TM)` technical order & credits) which loads `f`, `ms`, `cr`, `d3`, `wd`, `tt`, then `st`. |
| `change drive #` | 494 B | `$0801` | `$0801` | BASIC v2 PRG | Standalone utility (`CHANGE UNIT REWRITTEN BY OGRE OF DSD`) to change a Commodore disk drive device number (8–30). |
| `stealth pilot` | 38 B | `$CF3A` | `$CF3A` | Binary record | Saved pilot roster/logbook entry (contains `"OGRE of DSD"`, rank byte at `$CF4B`, score/medals/status). Read/written by `st` and `ng`. |
| `pa` | 1,033 B | `$0400` | `$C000` | Cracked dummy PRG | Loaded by `st` at `$80CE` before `JSR $0400`. Replaced by DSD with spaces and `"DSD ... OGRE AND CRAZY CAJE RULEDSD1990"` (originally MicroProse copy-protection / patch overlay). |
| `q0` | 4 B | `$0801` | `$C000` | Empty marker PRG | 2-byte zero payload (`00 00`). Loaded by `st` and `end` solely to verify that Side 1 / Regional Scenarios Disk 0 is inserted. |
| `sf` | 4 B | `$0801` | `$C000` | Empty marker PRG | 2-byte zero payload (`00 00`). Loaded by `st` to verify that Side 2 (Flight Simulator) is inserted. Present on both sides of the D81. |

### 4.2 Fastloader & Legacy 1541 Drive Code (5 files)

| File | Size | PRG Addr | Runtime Addr | Format | Role & Notes |
| :--- | ---: | :---: | :---: | :--- | :--- |
| `f` | 1,018 B | `$2400` | `$0400` | 6502 code (patched) | MicroProse 1541 fastloader uploader (`M-W` drive RAM upload). First 3 bytes patched to `RTS; RTS; RTS` (`60 60 60`) by DSD (`"dsd rules the commodore"`) so standard KERNAL I/O works on a 1581. Loaded by `stealth fighter`. |
| `f6` | 1,018 B | `$6800` | `$6800` | 6502 code (patched) | Same DSD-patched fastloader relocated for `$6800`. Loaded by `in` and called by `s` (`JSR $6803` / `JSR $6800`). |
| `f9` | 1,018 B | `$2400` | `$0400` | 6502 code (patched) | Byte-identical Side 2 copy of `f`, loaded to `$0400` by `in` and `end`. |
| `o` | 754 B | `$79F0` | 1541 RAM | 6502 drive code | Legacy 1541 drive-side fastloader binary (directly accesses 1541 VIA port `$1800`). Duplicated on both sides in D81; unused under DSD's KERNAL patch. |
| `p` | 704 B | `$2078` | 1541 RAM | 6502 drive code | Legacy 1541 drive-side sector reader / copy-protection code. Duplicated on both sides in D81; unused under DSD's KERNAL patch. |

### 4.3 Title Sequence, 3D Intro Demo & Music (8 files)

| File | Size | PRG Addr | Runtime Addr | Format | Role & Notes |
| :--- | ---: | :---: | :---: | :--- | :--- |
| `ms` | 1,629 B | `$0800` | `$0800` | 6502 SID driver + data | Title & menu SID music player and compositions (by Ken Lagace). Entry jump table at `$0800`. The Web exporter runs init (`$0800`), selects A (`$0806`), ticks `$0803`, and switches to B (`$0809`) on the same driver state as directed by `tt`. |
| `tt` | 4,155 B | `$2000` | `$2000` | 6502 code | Title sequence controller; loads `lg`, `mm`, and `tn` via inline loader `JSR $C7AE`. |
| `d3` | 2,092 B | `$2000` | `$8100` | 6502 code + vectors | F-19 Stealth Fighter 2D vector blueprint intro drawer (`$8100–$882A`, loaded by boot), drawing onto the `wd` `"PROJECT: STEALTH FIGHTER / CLASSIFIED"` frame. |
| `cr` | 729 B | `$8000` | — | RLE → 8,000 B (`$1F40`) | Full-screen hi-res bitmap (`320×200`) showing the top-down silhouette of the F-19 Stealth Fighter. Loaded by boot. |
| `lg` | 1,747 B | `$8000` | `$A000` | RLE → 8,192 B (`$2000`) | Full-screen hi-res bitmap: `"MICRO PROSE SIMULATION • SOFTWARE / PROUDLY PRESENTS"`. Loaded by `tt`. |
| `mm` | 6,181 B | `$8000` | `$4000` | RLE → 12,544 B (`$3100`) | Animated *Project: Stealth Fighter* title scene pack in VIC bank 1 (`$4000–$70FF`): 4 shimmer-animation charsets for the F-19 jet (`$4000–$5FFF`), 18 embedded hardware sprites (clouds `$1E–$1F`/`$38–$3A`, crescent moon `$3B`, 2× red `"STEALTH"` `$3C–$3F,$58–$59` & `"FIGHTER™"` `$5A–$5F`), column-major tile maps (`$6000` 31×9 F-19 jet, `$6400` 80×10 scrolling mountains), `"PROJECT"` sky charset (`$6800`) & sky screen rows (`$7000`). Loaded by `tt`. |
| `tn` | 1,600 B | `$8000` | `$7800` | RLE → 2,048 B (`$0800`) | Multicolor terrain/mountain character set for the bottom scrolling band (rows 15–24, `$6400` 80×10 map) of the `tt` title animation. Loaded by `tt`. |
| `wd` | 841 B | `$97FB` | `$9800` | RLE (abs hdr) → 10,239 B | Hi-res bitmap frame for the `d3` 3D F-19 intro (`$9800–$9BE7` Screen RAM + `$A000–$BF3F` hi-res bitmap): `"PROJECT: STEALTH FIGHTER"` top banner & `"CLASSIFIED"` bottom banner. Loaded by boot. |

### 4.4 Pre-Flight Menus, Briefing, Loadout & Debriefing Code (4 files)

| File | Size | PRG Addr | Runtime Addr | Format | Role & Notes |
| :--- | ---: | :---: | :---: | :--- | :--- |
| `st` | 12,174 B | `$8000` | `$0900` | 6502 code + text | Main Side 1 orchestrator (`$0900–$388C`, contiguous before `in` at `$3900` and `br` at `$5C00`): pilot logbook & disk formatting, aircraft ID copy-protection quiz (20 names), region/tension/mission/difficulty menus, resident RLE decompressor (`$1722`) and inline loader (`$17FF`), and loader for `in`, `br`, UI screens, theater data, and 3D aircraft models. |
| `br` | 17,109 B | `$2000` | `$5C00` | 6502 code + text | Mission briefing engine & briefing text database (e.g., Benghazi/Benina, Persian Gulf, North Cape, Central Europe target descriptions and ONC chart coordinates). Loaded by `st`. |
| `in` | 8,659 B | `$2000` | `$3900` | 6502 code + data | Weapons bay arming / loadout ("Inventory") module (18 ordnance/equipment types: Sidewinder, AMRAAM, HARM, Penguin, Harpoon, Maverick, Paveway, Rockeye, Durandal, Slick, Snakeye, Rockeye II, Fireye, FAE, In Cluster, Minelets, 135mm Cams, Extra Fuel). Loads `f9`, `f6`, `ai0`–`ai3`, then launches `s`. |
| `ng` | 9,948 B | `$2000` | `$A000` | 6502 code + text | Post-mission debriefing ("Next Game"): unpacks end-of-flight bitmap from `bq` at `$0C00`, computes mission/stealth ratings, prints narrative evaluation, handles KIA/MIA/TASS/ejection outcomes, awards medals (`l0`–`l4`) and rank promotions (`r0`–`r6`), saves pilot, and reloads `st`. |

### 4.5 Pre-Flight & Debriefing Graphics Screens (24 files)

#### Pre-Flight Character-Mode Screens (4 files — RLE → 4,096 B each: 2 KB charset + 1 KB screen + 1 KB color)

| File | Size | PRG Addr | Runtime Addr | Caller | Role & Notes |
| :--- | ---: | :---: | :---: | :---: | :--- |
| `am` | 2,066 B | `$8000` | `$A000` → `$D000` | `st` | **Arming Menu** screen (weapons bay layout & ordnance selection background). |
| `cb` | 1,877 B | `$8000` | `$A000` | `st` | **Command Briefing** / tactical briefing board background screen. |
| `cl` | 2,638 B | `$8000` | `$A000` → `$E000` | `st` | **Clipboard** / mission parameters selection screen. |
| `nb` | 3,284 B | `$8000` | `$B000` | `st` | **Notebook** / pilot roster & logbook screen. |

#### Post-Mission Debriefing Character-Mode Screens (5 files — RLE → 4,096 B each, loaded at `$5800`)

| File | Size | PRG Addr | Runtime Addr | Caller | Role & Notes |
| :--- | ---: | :---: | :---: | :---: | :--- |
| `gd` | 2,867 B | `$8000` | `$5800` | `ng` | **Good Debriefing** screen (pilot alive, mission accomplished). |
| `bd` | 2,530 B | `$8000` | `$5800` | `ng` | **Bad Debriefing** screen (pilot alive, mission failed). |
| `gr` | 2,942 B | `$8000` | `$5800` | `ng` | **Grave / Grounded** debriefing screen (training / KIA death branch). |
| `dh` | 2,462 B | `$8000` | `$5800` | `ng` | **Debriefing / Hospital / Death** outcome screen (non-zero pilot status at `$CF3A`). |
| `ts` | 3,405 B | `$8000` | `$5800` | `ng` | **TASS Newspaper** (`"TASS INFORMS"`) screen (international incident / captured pilot, `$CF8C == 3`). |

#### Post-Mission Full-Screen Multicolor Bitmaps & Overlays (15 files — RLE → 10,240 B / `$2800` each)

| File | Size | PRG Addr | Runtime Addr | Caller | Role & Notes |
| :--- | ---: | :---: | :---: | :---: | :--- |
| `rc` | 4,280 B | `$8000` | `$4000` | `ng` | **Recovery / Rescue** debriefing multicolor bitmap (`$CF8C != 0, 3`). |
| `r0`–`r6` | 1,045–1,703 B | `$8000` | `$4000` | `ng` | **7 Pilot Rank Insignia Screens** (`r0`–`r6`), indexed by pilot rank byte `$CF4B` (2nd Lt, 1st Lt, Capt, Maj, Lt Col, Col, Brig Gen). |
| `l0`–`l4` | 877–1,611 B | `$8000` | `$7000` → `$4000` | `ng` | **5 Medal / Decoration Overlays** (`l0`–`l4`), indexed by awarded medal `$FF` and composited over the rank screen at `$4000` (`l4` = Congressional Medal of Honor). |
| `bq` | 13,162 B | `$4000` | `$0C00` → `$4000` | `end` / `ng` | **3 Concatenated RLE Multicolor Bitmaps** (chunk 0: 4,506 B, chunk 1: 4,767 B, chunk 2: 3,887 B; each unpacks to 10,240 B). Pre-loaded from Side 2 by `end` into `$0C00`. Chunk 0 is the base Officers' Club bar scene; chunks 1 and 2 are **XOR deltas against chunk 0** (`ng` at `$A726`, `$A75D`, `$A7CE`) depicting varying crowd/celebration levels depending on mission performance. |

### 4.6 Theater / World Region Data — 5 Regions × 4 Files (20 files)

Indexed by region digit `0`–`4`:
- **`0`** = Libya Training
- **`1`** = Libya
- **`2`** = Persian Gulf
- **`3`** = North Cape
- **`4`** = Central Europe

| File Group | Files | Packed Sizes | Unpacked Size | Runtime Addr | Caller | Role & Notes |
| :--- | :--- | :---: | :---: | :---: | :---: | :--- |
| World Maps | `w0`–`w4` | 3,058–3,425 B | 4,655–4,995 B | `$A000` | `st` | Terrain elevation/grid, coastlines, bases, SAM/radar sites, and theater world map data. |
| Mini-Maps | `m0`–`m4` | 177–432 B | 560 B (`$0230`) | `$7800` | `st` | Tactical/briefing overview map graphic data (`m0` and `m1` are identical since both use the Libya theater). |
| Target Tables | `j0`–`j4` | 667–766 B | 978 B (`$03D2`) | `$8131` | `st` | Theater ground-target definitions and ASCII target names (e.g. `RUNWAY`, `SAM RADAR`, `OIL TERMINAL`, `IRAQI LINES`, `VSTOL CARRIER`, `SUB PENS`, `OTH RADAR`). Sits immediately before `sb` (`$8503`). |
| Map Tilesets | `f0`–`f4` | 1,259–1,392 B | 2,048 B (`$0800`) | `$C000` | `st` | 256-character custom 8×8 tile/font set for rendering each theater's briefing and tactical maps. |

### 4.7 3D Aircraft Wireframe/Polygon Models (13 files)

Loaded in pairs by `st` (`$897B` and `$8982`) for the mission's active enemy aircraft types (all have dummy PRG load address `$2000`):

| File Group | Files | Sizes | Runtime Addr | Notes |
| :--- | :--- | :---: | :---: | :--- |
| Slot 1 Models | `za`, `zb`, `zc`, `zd`, `ze` | 419–446 B | `$7240` | 5 pre-relocated 3D aircraft models (page `$7300` vertices): **Tu-95D/H Bear** (`za`), **Il-76 Mainstay** (`zb`), **An-72 Coaler** (`zc`), **P-3 Orion** (`zd`), **C-130 Hercules** (`ze`). See [`docs/3D_MODELS.md`](3D_MODELS.md). |
| Slot 2 Models | `zf`, `zg`, `zh`, `zi`, `zj`, `zk`, `zl`, `zm` | 404–446 B | `$7040` | 8 pre-relocated 3D fighter models (page `$7100` vertices): **MiG-23** (`zf`), **MiG-25** (`zg`), **MiG-29** (`zh`), **MiG-31** (`zi`=`zg`), **Su-27** (`zj`=`zh`), **Yak-38** (`zk`), **F-4E** (`zl`), **F-5E** (`zm`). See [`docs/3D_MODELS.md`](3D_MODELS.md). |

### 4.8 Side 2 — Flight Simulator Engine, AI, Cockpit & HUD (20 files)

All Side 2 modules (except `s`, `end`, and `ai0`–`ai3`) are loaded by `s` via its 16-entry load table at `$0C08`. Note that entry `[1]` (`FONT0` → `$5800`) is intentionally skipped by `s` (which copies `$C000` → `$5800` instead).

| File | Size | PRG Addr | Runtime Addr | Format | Role & Notes |
| :--- | ---: | :---: | :---: | :--- | :--- |
| `s` | 1,124 B | `$8000` | `$0900` | 6502 loader | Side 2 flight simulator loader (launched by `in`). Displays `"OUR AIRCRAFT IS BEING FUELED AND ARMED"`, loads `cp` and copies it into VIC-II memory, loads all Side 2 modules, runs `JSR $4800` (`i`), calls `JSR $6800` (`f6`), and enters main loop at `JMP $26B7` (`m`). |
| `end` | 610 B | `$8000` | `$7000` | 6502 loader | Post-flight transition loader. Loads `f9` (`$0400`) and `bq` (`$0C00`), prompts to insert Side 1 / Regional Scenarios disk, verifies via `q0`, then loads and jumps to `ng` (`$A000`). |
| `ai0`–`ai3` | 291 B each | `$2000` | `$8010–$8130` | Binary table | 4 Enemy AI / threat / flight parameter tables (289 B payload), selected by `in` (`$390F`) from enemy quality & mission parameters (`ai0` and `ai1` are identical). Sits directly before `j0`–`j4` (`$8131`). |
| `cp` | 10,241 B | `$5600` | `$4000` → split | Raw VIC-II graphics | Uncompressed cockpit bitmap, screen RAM, color RAM, and panel graphics. Loaded first by `s` to `$4000`, then copied in chunks (`$5040→$D040`, `$6208→$EE08`, `$6400→$D800`) before `$4000–$6600` is reused by `lt`, `i`, and `ld`. |
| `m` | 6,710 B | `$2000` | `$2583–$3FB7` | 6502 code + tables | Core flight simulator main loop & 3D rendering routines (`s` enters via `JMP $26B7`). |
| `lt` | 770 B | `$2000` | `$4000–$4300` | Lookup tables | 3 × 256-byte math lookup tables (`32 * log2(x)` logarithm/trig tables for fast 6502 multiply/divide/3D projection). |
| `i` | 1,992 B | `$2000` | `$4800–$4FC6` | 6502 code | Flight simulator initialization routine (`JSR $4800` from `s`). Sets up VIC-II splits, flight state, and displays `"SQUAWK 0810 / READY TO START ENGINES"`. |
| `h3` | 450 B | `$2000` | `$5240–$5400` | Data table | HUD / cockpit instrument graphics & coordinate lookup table 3 (448 B). |
| `h2` | 498 B | `$2000` | `$5608–$57F8` | Data table | HUD / cockpit instrument graphics & coordinate lookup table 2 (496 B). |
| `hd` | 545 B | `$2000` | `$5960–$5B7F` | String table | Length-prefixed HUD & MFD status messages (`PITCH:`, `ROLL:`, `FLGT CNTL`, `DECOYS`, `JAMMERS`, `BAY DOORS`, `WEAPON RELEASED`, `CLEARED FOR TAKEOFF`, `PRIME TARGET DESTROYED`, `PHOTO AREA`, etc.). |
| `ld` | 1,538 B | `$2000` | `$6000–$6600` | Data / buffers | Landscape / 3D draw display data & buffers (1,536 B). |
| `mt` | 498 B | `$2000` | `$7608–$77F8` | Lookup tables | Math tables (sine/cosine/atan/scaling lookup tables, 496 B). |
| `n` | 1,488 B | `$2000` | `$7A30–$7FFE` | 6502 code | Navigation, audio/SID effects, and interrupt/simulation support routines. |
| `sb` | 19,068 B | `$8000` | `$8503–$CF7D` | 6502 code + data | **Simulation Body** — largest code module on the disk (19,066 B). Flight physics, stealth/RCS model, radar/SAM/enemy AI, weapons guidance, cockpit instruments, and 3D world logic. |
| `lh` | 2,251 B | `$8100` | `$E000–$E8C9` | 2D bitmap/icon table | 16-bit pointer table (`$E000–$E07F`) to 2D monochrome reticle, box, and HUD/instrument bitmap graphics (`$E080+`). |
| `cd` | 822 B | `$2000` | `$E8CC–$EC00` | Data table | Cockpit / combat display & instrumentation data (820 B, sits directly between `lh` and `is`). |
| `is` | 515 B | `$4000` | `$EC00–$EE01` | VIC-II sprites | 8 hardware sprites (8 × 64 B = 512 B + 1 B) for HUD reticles, indicators, and cockpit overlays. |
| `mr` | 3,634 B | `$2000` | `$F1C8–$FFF8` | 6502 code + text | Mission Results & combat event handler (`TARGET MISSED`, `INEFFECTIVE`, `HIT ON TARGET`, `CANOPY BLOWN / HOLD ON!`), sitting under the KERNAL ROM in RAM up to `$FFF8`. |

---

## 5. Flight Simulator Runtime Memory Map (Side 2)

```text
$0000-$08FF  Zero page, stack, screen/system vars
$0900-$0D62  s        (Side 2 loader — reclaimed after init)
$2583-$3FB7  m        (Main flight sim loop & 3D core; entry $26B7)
$4000-$4300  lt       (Log/trig lookup tables; loaded after cp copy)
$4800-$4FC6  i        (Flight sim initializer; called once via JSR $4800)
$5240-$5400  h3       (HUD/instrument table 3)
$5608-$57F8  h2       (HUD/instrument table 2)
$5800-$5FFF  [font]   (Cockpit/HUD charset copied from $C000)
$5960-$5B7F  hd       (HUD & MFD text strings)
$6000-$6600  ld       (Landscape / 3D draw data)
$6800-$6BF8  f6       (DSD-patched fastloader stub)
$7040-$723F  zf-zm    (Enemy aircraft 3D model — Slot 2)
$7240-$743F  za-ze    (Enemy aircraft 3D model — Slot 1)
$7608-$77F8  mt       (Math lookup tables)
$7800-$7A2F  m0-m4    (Theater mini-map graphic)
$7A30-$7FFE  n        (Navigation / sound / IRQ routines)
$8010-$8130  ai0-ai3  (Enemy AI / threat parameter table)
$8131-$8502  j0-j4    (Theater ground-target definitions & names)
$8503-$CF7D  sb       (Main Simulation Body — physics, AI, radar, weapons, 3D)
$CF3A-$CF5E  pilot    (Active pilot record loaded from stealth pilot)
$D040-$DF3F  cp       (Cockpit bitmap/data copied under I/O & Color RAM $D800-$DBE7)
$E000-$E8C9  lh       (3D ground-object & landscape geometry)
$E8CC-$EC00  cd       (Cockpit / combat display data)
$EC00-$EE01  is       (8 HUD/instrument VIC-II hardware sprites)
$EE08-$EFE7  cp       (Cockpit screen RAM chunk copied from $6208)
$F1C8-$FFF8  mr       (Mission results, weapon hits & ejection code)
```
