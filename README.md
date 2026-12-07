# F-19 Stealth Fighter (C64) — Reverse Engineering & Web Port

> ### ▶ [Play Project: Stealth Fighter in Your Browser](https://s-macke.github.io/Project-Stealth-Fighter-reborn/)
> **Live 60 FPS Web Port:** https://s-macke.github.io/Project-Stealth-Fighter-reborn/

![Web port gameplay: chase-view takeoff from a Libyan airbase, then a cockpit-view low pass over the coast](docs/media/gameplay.gif)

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
