# Port Status & Roadmap (`docs/ROADMAP.md`)

Records the C64 systems and original assets used by the Web port, the implemented roadmap, and checks against the 1987 game.

---

## Component map

| Area | Responsibility | Implementation | C64 comparison |
| --- | --- | --- | --- |
| Functional · Mission and pilot lifecycle | Pilot selection and saves, mission generation, loadout, scoring and debriefing | `web/src/state/`, `PreFlightScreens.ts`, `DebriefScreen.ts` | `st`, `br`, `in`, `end`, `ng` |
| Functional · Flight simulation | Flight controls and physics, terrain contact, AI, combat and cockpit state | `FlightScreen.ts`, `simState.ts`, `flightPhysics.ts`, `combatAndStealth.ts` | `s`, `m`, `i`, `n`, `sb`, `mr` |
| Technical · Asset pipeline and presentation | Decode game data, package and load browser assets, draw screens and instruments, play sound | `tools/rle.py`, `tools/extract_*.py`, `tools/render_vic.py`, `tools/export_web_assets.py`, `assets.ts`, `TitleScreen.ts`, `renderer3d.ts`, `cockpit.ts`, `web/src/audio/` | `st` loader, `d3`, `tt`, `ms`, `sb` drawing routines and original asset files |
| Technical · Disassembly tooling | Map modules into memory, trace code, apply symbols and reproduce listings | `tools/disasm6502.py`, `disasm/symbols/`, `disasm/*.asm` | Loader-supplied runtime addresses and instruction bytes in `data/extract/` |

## 1. Implemented in the Web Port

- **Assets & Intro**: All 5 theaters (`w0`–`w4`, `j0`–`j4`, `m0`–`m4`, `f0`–`f4`), 13 enemy 3D aircraft (`za`–`zm`), 122 ground/ship/crater 3D objects, Day/Night palettes (`in.asm:$3FB4–$4004`), 62 `lh` HUD/effect sprites, authentic `f0`/`am` 8×8 C64 pixel charsets (`c64_charset.json`), `d3` animated 2D CAD F-19 blueprint intro over `wd`, `lg` splash, and `mm`/`tn` parallax title sequence.
- **Pre-Flight & Mission Database**: All 138 handcrafted `br` missions, 25 named airbases/carriers, 67 recon area boxes, defense profiles, 18 internal-bay weapons (`in` `$4048`), unified pre-flight tab bar (`Mission Brief`, `Intel Brief`, `Arm Plane`, `New Mission`, `Pilot Roster`) with 1-click mission reroll.
- **Flight, 3D Renderer & Cockpit**: Unified C64 `PLAYER_Z` (`6..4040`), drag/lift/stall hysteresis & vertical loops, 3D wireframe renderer with `FULL` (32×32) / `5×5` / `C64 3×3` draw distances, torus-seam-safe projection, 2-pass crater substitution, live CCIP unguided bombing pipper, recon camera alignment cue, runway heading alignment & ILS approach HUD, 4-waypoint INS stealth routing (click Left MFD to edit), authentic `cp` cockpit panel + 5-mode Right MFD + 33 lamps, and `Esc`/`P` pause + `A`-to-abort flow.
- **Stealth, AI & Weapons**: Cockpit visibility meter based on `sb.asm:$B960–$B9C5`, ECM/IRJ overheat cooldowns, timed Decoy, full `ai0`–`ai3` 64-entry dogfight/patrol tables + Last-Known-Position (LKP) stealth memory + dynamic patrol/corner/burner throttle + airborne RCS sweep + AAM firing gate, isotropic 3D cannon boresight & tracers, and exact per-weapon C64 lock/fire ranges (`weapons.json`).
- **Post-Mission Debriefing**: Exact `ng.asm` 51 landing-zone rescue/capture rects (`D_BB07`), 5 death causes (`D_BC7E`), score multipliers & `>> 3` scale, rank promotions (`r0`–`r6`), medal awards (`l0`–`l4`), verbatim press narratives, and 24 Officers' Club banter pools (`bq_0`/`bq_1`/`bq_2`).

---

## 2. Implemented roadmap

### 2.1 Simulation

1. **Guided ground release and target cycling.** The HUD and bay release share the arcade reticle, altitude, lock and fire range decisions. Radar, naval and illuminated targets have distinct eligibility checks. The short-range illumination cue tests the flight-to-target segment against mountain slopes. A rejected release preserves ammunition and the bay doors.
2. **Theater defense profiles.** Ground sites use the mission’s four system IDs and original names. The original ground-system records are seven bytes at `in:$4436` after the table header. The previously listed `$43FA` table is a separate five-byte format. [Ground-system loader](../disasm/in.asm#L365)
3. **Projectile presentation and close combat.** Missiles leave bounded 3D smoke trails. Fighters have a short-range arcade gun burst with a visible tracer, collision and cooldown.
4. **Terrain and obstacles.** Aircraft can hit mountains and elevated structures. Separate collision footprints for a tower, mast or carrier island keep the intervening space and flat deck clear. [Collision geometry](3D_MODELS.md#web-mountain-collision)

### 2.2 Audio
5. **Authentic C64 `ms` SID Title Music** (`data/extract/ms` `$0800–$080C`, `web/src/audio/sidAudio.ts`)
   - Implemented. The exporter executes the original `ms` driver and follows the unattended `tt` title sequence. `ms_sid_frames.json` retains ordered SID writes across the transition at frame 11,462. On the title screen, press L or click Play Music to listen. VICE reproduced all 41,451 ordered SID writes across 11,760 ticks. The Web synthesizer approximates SID timbre at PAL timing and stops on leaving the title.
6. **Additional Cockpit & Warning Audio Cues** (`web/src/audio/sidAudio.ts`, `web/src/screens/FlightScreen.ts`)
   - Implemented distinct audio feedback for landing gear cycle, weapons bay doors opening/closing, chaff/flare dispense, GPWS `PULL UP!`, and separate RWR search vs. lock vs. launch pulses.

### 2.3 Pre-Flight, Controls & Extras
7. **Interactive Pre-Flight Tactical Map & Waypoint Planner** (`web/src/screens/PreFlightScreens.ts`)
   - Implemented. Mission Brief → Plan Route opens the full tactical map with defense rings, bases, the primary objective, and four editable INS waypoints. The flight starts with the edited coordinates.
8. **Gamepad / Flight Stick Support** (`web/src/screens/FlightScreen.ts`)
   - Implemented Web Gamepad API mapping for analog pitch/roll stick, throttle axis, fire/cannon triggers, and target/bay cycling.
9. **Optional Retro & Modern Extras**
   - **Retro Aircraft ID Quiz** (`st.asm:$16A7`): Pilot Roster → Aircraft Identification draws from all 13 extracted wireframes (`za`–`zm`).
   - **Optional Solid-Shaded 3D Mode (WebGL + Z-Buffer)**: The 3D toolbar button switches between wireframe and WebGL. The solid renderer infers faces from closed coplanar edge loops, depth-tests geometry, and offsets terrain to keep flat markings visible.
   - **Regression coverage.** Run `npm test` in `web/` to regenerate the C64 assets and run Vitest. Cases cover scoring, all 327,680 theater/coordinate combinations for landing-zone classification, cockpit visibility, all four AI profiles and their octant lookups, flight and projectile physics, and the optional renderer.

## 3. Corrections from component review

| Component | Corrected behavior | C64 reference |
| --- | --- | --- |
| Mission and pilot lifecycle | The roster reports the result of the browser storage write for both mouse and keyboard saves. | [`st` save result at $0C48](../disasm/st.asm#L388) |
| Mission and pilot lifecycle | Recon success requires returning alive with the required on-target film. The camera starts with 500 film units, spends 10 per exposure, and needs 300 on target for primary credit. | [`ng` recon debrief at $A182](../disasm/ng.asm#L212) |
| Mission and pilot lifecycle | A surviving pilot retires after sortie 99, including a training sortie. | [`ng` retirement check at $A712](../disasm/ng.asm#L886) |
| Flight simulation | With controls released at 89°, pitch and heading remain stable. Pitch reflects when the aircraft crosses vertical in either direction. | [`m` attitude update at $2EDE](../disasm/m.asm#L1119) |
| Flight simulation | The visibility meter responds to the bay doors, landing gear and targeting mode. The flap and brake controls no longer claim a meter penalty. | [`sb` meter at $B960](../disasm/sb.asm#L6597) |
| Flight simulation | On passable off-field terrain, the speed cutoff is strictly below 3 in Easy and below 5 in Realistic, in game speed units. | [`m` touchdown check at $342A](../disasm/m.asm#L1844), [threshold bytes](../disasm/m.asm#L2038) |
| Asset pipeline and presentation | The title scroll uses all 640 pixels of the terrain strip and draws across the wrap boundary. | [`tt` column wrap at $254C](../disasm/tt.asm#L507) |
| Asset pipeline and presentation | C64 draw distance uses all four world-model detail slots, including mesh aliases, colored points and hidden objects. Extended draw distances retain visible meshes farther out. | [`sb` slot selection at $A1A7](../disasm/sb.asm#L3618) |
| Disassembly tooling | The disassembler recognizes the boot program’s single-line BASIC SYS stub. The regenerated listing shows the header as data and starts instructions at `$0810`. | [Boot listing](../disasm/boot_loader_0801.asm#L2) |
