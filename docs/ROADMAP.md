# Port Status & Remaining Gaps (`docs/ROADMAP.md`)

Tracks what has been reverse-engineered and ported to the 60 FPS Web version (`web/`) versus remaining authentic 1987 C64 *Project: Stealth Fighter* features and quality-of-life enhancements still to implement.

---

## 1. Completed & Verified Against `data/extract/`

- **Assets & Intro**: All 5 theaters (`w0`–`w4`, `j0`–`j4`, `m0`–`m4`, `f0`–`f4`), 13 enemy 3D aircraft (`za`–`zm`), 122 ground/ship/crater 3D objects, Day/Night palettes (`in.asm:$3FB4–$4004`), 62 `lh` HUD/effect sprites, authentic `f0`/`am` 8×8 C64 pixel charsets (`c64_charset.json`), `d3` animated 2D CAD F-19 blueprint intro over `wd`, `lg` splash, and `mm`/`tn` parallax title sequence.
- **Pre-Flight & Mission Database**: All 138 handcrafted `br` missions, 25 named airbases/carriers, 67 recon area boxes, defense profiles, 18 internal-bay weapons (`in` `$4048`), unified pre-flight tab bar (`Mission Brief`, `Intel Brief`, `Arm Plane`, `New Mission`, `Pilot Roster`) with 1-click mission reroll.
- **Flight, 3D Renderer & Cockpit**: Unified C64 `PLAYER_Z` (`6..4040`), drag/lift/stall hysteresis & vertical loops, 3D wireframe renderer with `FULL` (32×32) / `5×5` / `C64 3×3` draw distances, torus-seam-safe projection, 2-pass crater substitution, live CCIP unguided bombing pipper, recon camera alignment cue, runway heading alignment & ILS approach HUD, 4-waypoint INS stealth routing (click Left MFD to edit), authentic `cp` cockpit panel + 5-mode Right MFD + 33 lamps, and `Esc`/`P` pause + `A`-to-abort flow.
- **Stealth, AI & Weapons**: Exact `sb.asm:$B960–$B9C5` Stealth RCS, ECM/IRJ overheat cooldowns, timed Decoy, full `ai0`–`ai3` 64-entry dogfight/patrol tables + Last-Known-Position (LKP) stealth memory + dynamic patrol/corner/burner throttle + airborne RCS sweep + AAM firing gate, isotropic 3D cannon boresight & tracers, and exact per-weapon C64 lock/fire ranges (`weapons.json`).
- **Post-Mission Debriefing**: Exact `ng.asm` 51 landing-zone rescue/capture rects (`D_BB07`), 5 death causes (`D_BC7E`), score multipliers & `>> 3` scale, rank promotions (`r0`–`r6`), medal awards (`l0`–`l4`), verbatim press narratives, and 24 Officers' Club banter pools (`bq_0`/`bq_1`/`bq_2`).

---

## 2. Still Missing / Simplified

### 2.1 Combat & Weapons (High Impact)
1. **Real Guided-Weapon Lock-On Cone & Seeker Specialization** (`web/src/sim/combatAndStealth.ts`)
   - Guided A/G missiles (`Maverick`, `HARM`, `Harpoon`, `Penguin`, `Paveway`) can currently be launched even if the target is behind the aircraft or outside lock range.
   - Missing seeker rules:
     - **AGM-88A HARM**: Lock onto actively emitting hostile SAM/radar sites only.
     - **AGM-84A Harpoon / Penguin-3 ASM**: Restrict lock to naval/coastal targets (carriers, destroyers, missile boats, offshore terminals).
     - **GBU-12 Paveway / Mk 20 Rockeye II**: Require forward line-of-sight laser illumination within `2.1 NM`.
     - **Smart `T` Target Cycling**: Filter/prioritize targets matching the currently selected bay weapon.
2. **Authentic Per-Theater SAM Types, Names & Missile Speeds** (`web/src/sim/simState.ts`, `web/src/sim/combatAndStealth.ts`)
   - SAM launches currently hardcode `'SA-6/SA-10 SAM'` and speed `78` instead of binding each theater's exact `defense_profiles[region][tq].sam_system_ids` -> `missions.json` `sam_names` (`SA-2 Guideline`, `SA-6 Gainful`, `SA-10 Grumble`, `SA-11 Gadfly`, `Hawk`, `Rapier`, etc.) and `enemies.json` `sam_stats_43FA` speeds/ceilings.
3. **3D Missile Smoke Trails & Close-In Enemy Dogfight Guns** (`web/src/sim/renderer3d.ts`, `web/src/sim/combatAndStealth.ts`)
   - Missiles currently render as single dots rather than visible 3D smoke plumes/trails (making incoming SAMs/AAMs harder to spot visually).
   - Enemy fighters only fire AAMs and never engage with cannons inside close dogfight range (`< 0.8 NM`).

### 2.2 Flight, Terrain & Audio
4. **3D Mountain & Obstacle Collision** (`web/src/sim/flightPhysics.ts`)
   - Ground collision currently only checks flat `state.z <= GROUND_Z` (`6`), allowing aircraft to fly straight through 3D mountains (`Z` up to `288` = 2,880 ft in `w0`–`w4`) and airport control towers without crashing.
5. **Authentic C64 `ms` SID Title Music** (`data/extract/ms` `$0800–$080C`, `web/src/audio/sidAudio.ts`)
   - Title screen currently plays a synthesized placeholder arpeggio rather than the original 1987 MicroProse SID composition in `data/extract/ms`.
   - Plan: Step `ms` (`$0800` init / `$0803` 50–60 Hz play) via a build-time Python 6502 CPU stepper in `tools/` to export an exact frame-by-frame SID register stream (`ms_sid_frames.json`) and play it directly through Web Audio.
6. **Additional Cockpit & Warning Audio Cues** (`web/src/audio/sidAudio.ts`, `web/src/screens/FlightScreen.ts`)
   - Distinct audio feedback for landing gear cycle, weapons bay doors opening/closing, chaff/flare dispense, GPWS `PULL UP!`, and separate RWR search vs. lock vs. launch pulses.

### 2.3 Pre-Flight, Controls & Extras
7. **Interactive Pre-Flight Tactical Map & Waypoint Planner** (`web/src/screens/PreFlightScreens.ts`)
   - Mission Brief currently shows only the static `80×56` `m0`–`m4` minimap; adding an interactive view of the full `512×512` tactical map (`theater_N.png` with SAM threat rings, bases, and primary target) would allow plotting the 4 stealth waypoints before takeoff.
8. **Gamepad / Flight Stick Support** (`web/src/screens/FlightScreen.ts`)
   - Web Gamepad API mapping for analog pitch/roll stick, throttle axis, fire/cannon triggers, and target/bay cycling.
9. **Optional Retro & Modern Extras**
   - **Retro Aircraft ID Quiz** (`st.asm:$16A7`): Optional retro copy-protection quiz mode using the 13 already-extracted 3D aircraft wireframes (`za`–`zm`).
   - **Optional Solid-Shaded 3D Mode (WebGL + Z-Buffer)**: Toggleable filled-polygon renderer alongside authentic C64 wireframe (with depth bias for `z = 0` ground markings).
   - **Automated Unit / Regression Test Suite**: Vitest coverage for C64 scoring (`ng.asm`), landing-zone classification, Stealth RCS, `ai0`–`ai3` octant lookup, and flight/ballistic physics invariants.
