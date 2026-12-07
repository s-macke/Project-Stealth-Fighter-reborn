# F-19 Stealth Fighter (C64) — Reverse Engineering & Web Port

> ### ▶ [Play Project: Stealth Fighter in Your Browser](https://s-macke.github.io/Project-Stealth-Fighter-reborn/)
> **Live 60 FPS Web Port:** https://s-macke.github.io/Project-Stealth-Fighter-reborn/

Reverse-engineering project and 60 FPS Web port of MicroProse's 1987 Commodore 64 stealth combat flight simulator ***Project: Stealth Fighter*** (packaged here as `F-19_Stealth_Fighter_1987_Microprose.d81`, featuring the F-19 Stealth Fighter and serving as the direct C64 predecessor to *F-19 Stealth Fighter*).

## Web Port Highlights

- **100% Original C64 Assets** — Every screen, bitmap, charset, HUD/cockpit sprite (`lh`, `is`, `cp`), 5 theater maps (`w0`–`w4`, `m0`–`m4`, `j0`–`j4`, `f0`–`f4`), 13 enemy 3D aircraft (`za`–`zm`), 122 ground/ship/crater 3D objects, 138 handcrafted missions (`br`), 18 weapons (`in`), and PAL SID title score (`ms`) is deterministically extracted at build time from the read-only binaries in `data/extract/`.
- **Full Career Loop** — Multi-stage boot/title sequence (`d3` animated blueprint, `cr` credits, `lg` splash, `mm`/`tn` parallax scroll) → Pilot Clipboard & Multi-Pilot Hall of Fame Roster (with JSON import/export & retro 3D Aircraft ID Quiz) → Mission Setup, Notebook Hub, Interactive Route Planner & Weapons Bay Arming → 60 FPS Flight Simulator → Press Debriefing, Rank Promotions (`r0`–`r6`), Medals (`l0`–`l4`), and Officers' Club (`bq`).
- **Dual 3D Renderers & Draw Distances** — Switch live between authentic C64 **Wireframe** and **WebGL Solid-Shaded 3D** (`3D: WIRE / SOLID`), native `320×200` vs smooth `640×400`, and `FULL` (32×32 horizon), `5×5`, or authentic `C64 3×3` draw distance.
- **Faithful Flight, Stealth & Combat** — C64 drag/stall/afterburner physics, carrier catapult launch & arresting-wire/bolter deck ops, mountain & structure collision, RCS visibility meter, terrain masking, linked SAM radars/launchers, `ai0`–`ai3` dogfight AI, CCIP bombing pipper, Recon camera, ILS/OLS approach HUD, and 3-voice Web Audio SID synth.
- **Keyboard, Gamepad / Flight Stick & Touch** — Supports full keyboard, standard gamepads and analog flight sticks (Web Gamepad API), and an optional on-screen touch overlay.

## Run, Build & Test

Requires **Node.js**, **npm**, and **Python 3** (standard library only — zero external Python dependencies).

```bash
cd web
npm ci
npm run dev      # Extract assets from data/extract/ and start Vite dev server
```

Other scripts (from `web/`):

```bash
npm run extract-assets  # Regenerate web/public/assets/ directly from data/extract/
npm test                # Regenerate assets and run the 51 Vitest regression tests
npm run build           # Type-check & build production bundle into web/dist/
npm run preview         # Serve web/dist/ locally
```

## Flight Controls

### Keyboard

| Category | Keys | Action |
| --- | --- | --- |
| **Flight** | `↑`/`↓` or `W`/`S` | Pitch down / up |
| | `←`/`→` or `A`/`D` | Roll left / right (nosewheel steer on ground) |
| | `+`/`-` or `Q`/`Z` | Throttle up / down (`33`–`35` = Afterburner) |
| | `1`–`0` | Quick throttle `10%`–`100%` |
| | `Backspace` | Engine ignition / cutoff (cold start or shutdown) |
| | `G` / `F` / `B` | Landing gear / Flaps / Speed brake & wheel brakes |
| | `U` | Autopilot (steer to active INS waypoint & level) |
| **Weapons & ECM** | `Space` / `Enter` | Release selected bay weapon / expose Recon camera |
| | `Tab` / `N` | Cycle internal weapons bay (`1`–`4`) |
| | `` ` `` (Backquote) | Weapons Safe toggle |
| | `O` | Toggle weapons bay doors |
| | `X` | Fire 20mm Vulcan cannon |
| | `E` / `I` | Toggle ECM jammer / IR jammer |
| | `C` / `V` / `Y` | Dispense Chaff / Flares / Towed Decoy |
| **Sensors & Views** | `T` / `;` | Cycle locked target / Toggle A/A vs A/G mode |
| | `R` / `J` / `L` | Left MFD (Map 1× / 2× / Minimap) / Right MFD (`W`/`E`/`S`/`R`/`I`) / Radar range |
| | `[` / `Shift+[` | Cycle INS waypoints `1`–`4` / Reposition active WP (or **click Left MFD**) |
| | `F1`–`F4` | Front / Left / Right / Rear cockpit views |
| | `F5` / `F6` / `F7` | Chase / Target / Ordnance external cameras |
| **System** | `K` / `]` | Time compression (`1×`/`4×`) / Cycle 3D draw distance |
| | `Esc` or `P` | Pause / Resume (press `A` while paused to abort mission) |
| | `Shift+E` | Eject (usable during crippled-aircraft plunge) |
| | `M` / `H` | Mute audio / Toggle Controls reference modal |

### Gamepad / Flight Stick & Touch
- **Standard Gamepad:** Left stick = pitch/roll, right stick vertical = throttle, `RT` = cannon, `LT` = bay release, `A` = lock target, `B` = cycle bay.
- **Flight Stick:** X/Y = pitch/roll, 3rd axis = throttle, buttons 1–4 = cannon, release, target, bay.
- **Touch Controls:** Toggle on-screen controls in **SETTINGS** (`THR+` also ignites engines from cold start).

## Repository Structure

```text
.
├── AGENTS.md                 # Guidelines & technical context for AI coding agents
├── README.md                 # Project overview, controls, and quick start
├── data/
│   ├── disk/
│   │   └── F-19_Stealth_Fighter_1987_Microprose.d81   # Source 800 KB 1581 disk image
│   └── extract/              # 100 extracted C64 PRG files (strictly read-only originals)
├── disasm/
│   ├── *.asm                 # Flow-based annotated 6502 disassemblies for all 19 code modules
│   └── symbols/              # Verified per-group symbol maps (side2, side1, debrief, title)
├── docs/
│   ├── ROADMAP.md            # Port status, component map & C64 verification notes
│   ├── FILE_INVENTORY.md     # Complete catalog of all 100 files, RLE format & memory map
│   ├── GAME_FLOW.md          # Boot-to-debriefing state machine, menus & career paths
│   ├── GAMEPLAY_FORMULAS.md  # Exact physics, landing, stealth/RCS, weapons, scoring & SID specs
│   ├── 3D_MODELS.md          # Binary specification for za-zm aircraft & w0-w4 world 3D models
│   ├── THEATER_FORMAT.md     # Binary specification for world tilemaps, placements & math tables
│   ├── MEMORY_MAP.md         # Verified runtime zero-page, RAM state & subroutine reference
│   └── SIM_ARCHITECTURE.md   # Flight simulator loop, 3D pipeline, physics, stealth & audio specs
├── tools/
│   ├── rle.py                # MicroProse RLE decompressor & 3-stage stealth fighter boot unpacker
│   ├── render_vic.py         # Pure-Python VIC-II graphics renderer (PNG exporter, incl. lh sprites)
│   ├── disasm6502.py         # C64-aware flow-based (recursive-descent) MOS 6502 disassembler
│   ├── extract_3d.py         # 3D enemy aircraft (za-zm) & theater objects (w0-w4) extractor
│   ├── extract_world.py      # Theater tilemaps, 3D placements, lamps, tactical PNGs & math tables
│   ├── extract_missions.py   # 18 weapons, enemy/SAM stats, difficulty & airspace config extractor
│   ├── sid_frames.py         # 6502 instruction stepper capturing PAL SID frames from ms + tt
│   └── export_web_assets.py  # Build-time browser asset generator from data/extract/
└── web/                      # TypeScript + Vite Web port (Canvas 2D, WebGL Solid 3D, Web Audio)
```

## Reverse-Engineering Tools (`tools/`)

All scripts in `tools/` use only the Python 3 standard library:

```bash
# Unpack all 48 RLE files (50 streams) + 3-stage `stealth fighter` boot loader
python3 tools/rle.py --all --unpack-boot --out build/unpacked

# Render all VIC-II screens, bitmaps, charsets, sprites & mini-maps to PNG
python3 tools/render_vic.py --all --out build/images

# Extract all 13 3D enemy aircraft & 122 theater ground objects to JSON, OBJ & wireframe PNGs
python3 tools/extract_3d.py --all --out build/models --render build/images/models

# Extract all 5 theater tilemaps, placements, math tables & 512x512 tactical map PNGs
python3 tools/extract_world.py --all --out build/world --render build/images/maps

# Extract all 18 weapons, enemy aircraft/SAM profiles & mission/airspace configs
python3 tools/extract_missions.py --all --out build/world

# Capture all PAL SID register frames from data/extract/ms (Song A, Song B & $080C boot chime)
python3 tools/sid_frames.py --extract-dir data/extract --out build/ms_sid_frames.json

# Disassemble a game module (auto-loads disasm/symbols/<group>.json) or regenerate all 19 modules
python3 tools/disasm6502.py --list-modules
python3 tools/disasm6502.py --module s
python3 tools/disasm6502.py --all-modules --out-dir disasm
```

## Original Game Architecture (Summary)

The source `.d81` image is a 1990 1581 conversion by **DSD** merging both sides of the original 2-sided 1541 release into 103 directory entries (100 unique files after deduplicating `O`, `P`, and `SF`):

- **Boot & Title Sequence:** `stealth fighter` (multi-stage crunched PRG containing DSD's 1581 cracktro + MicroProse boot loader), `ms` (SID music), `d3`/`wd` (3D rotating F-19 intro), `tt`/`lg`/`mm`/`tn`/`cr` (title & credits screens).
- **Pre-Flight & Debriefing (Side 1):** `st` (main menu, pilot logbook, aircraft ID quiz, mission generator), `br` (mission briefing), `in` (weapons bay loadout), `ng` (debriefing, ratings, promotions, medals), plus 9 character-mode UI screens (`am`, `cb`, `cl`, `nb`, `gd`, `bd`, `gr`, `dh`, `ts`) and 15 multicolor bitmap/overlay files (`rc`, `r0`–`r6`, `l0`–`l4`, `bq`).
- **World Theaters & 3D Aircraft:** 5 regions (`0` Libya Training, `1` Libya, `2` Persian Gulf, `3` North Cape, `4` Central Europe), each defined by 4 RLE-compressed files (`w0`–`w4`, `m0`–`m4`, `j0`–`j4`, `f0`–`f4`), plus 13 pre-relocated 3D enemy aircraft models (`za`–`zm`).
- **Flight Simulator (Side 2):** Loaded by `s` (`$0900`) into a tightly packed 64 KB memory map: `m` (`$2583`), `lt` (`$4000`), `i` (`$4800`), `h3`/`h2`/`hd`/`ld`, `mt`, `n`, `ai0`–`ai3`, `sb` (`$8503–$CF7D`, 19 KB simulation core), `cp` (cockpit VIC-II graphics), `lh` (compressed HUD/cockpit sprite shapes), `cd`, `is` (hardware sprites), `mr` (`$F1C8`, combat/ejection results), and `end` (return-to-debriefing loader).

See [docs/FILE_INVENTORY.md](docs/FILE_INVENTORY.md) for the complete file-by-file breakdown, [docs/MEMORY_MAP.md](docs/MEMORY_MAP.md) for the verified runtime memory reference, and [docs/ROADMAP.md](docs/ROADMAP.md) for the port status and C64 parity notes.
