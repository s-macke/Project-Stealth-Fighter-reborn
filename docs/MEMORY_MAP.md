# Runtime Memory Map & Symbol Reference

Verified runtime memory layouts, zero-page variables, shared RAM tables, and key subroutine entry points for C64 *Project: Stealth Fighter* (1987, MicroProse). Every address below is verified directly against the flow-based disassemblies in `disasm/` and kept in sync with the machine-readable symbol maps under `disasm/symbols/`:

- `disasm/symbols/side2.json` — Flight simulator (`s`, `m`, `i`, `n`, `sb`, `mr`, `end`)
- `disasm/symbols/side1.json` — Pre-flight menus, loadout & briefing (`st`, `in`, `br`)
- `disasm/symbols/debrief.json` — Post-mission debriefing, awards & promotions (`ng`)
- `disasm/symbols/title.json` — Boot loader, SID soundtrack & title/intro (`boot_loader_c000`, `ms`, `tt`, `d3`)

`tools/disasm6502.py` automatically loads the matching `disasm/symbols/<group>.json` whenever `--module` is used (or regenerate all 19 modules at once with `python3 tools/disasm6502.py --all-modules --out-dir disasm`).

---

## 1. Side 2 — Flight Simulator (`$0900–$FFF8`)

Loaded by `s` (`$0900`) via its load table at `$0C08` (`S_LOAD_TABLE`). The flight simulator uses almost the entire 64 KB C64 RAM map, banking out BASIC, I/O, and KERNAL ROM via CPU port `$01` (`$30`, `$34`, `$35`, `$36`).

### 1.1 Zero-Page Variables (`$00–$FF`)

| Address | Symbol | Verified Role |
|---|---|---|
| `$0000` / `$0001` | `CPU_DDR` / `CPU_PORT` | 6510 data direction & banking (`$30`=all RAM, `$35`=I/O visible, `$36`=KERNAL+I/O) |
| `$0015` / `$0022` | *(HUD cursor col / row)* | Column (`$15`) and row (`$22`) passed to `HUD_PRINT_STR` (`$C2C4`) and `VIEWPORT_PRINT_STR` (`$C2DB`) |
| `$0038` | `VIEWPORT_BUF_IDX` | Active 3D double-buffer index toggled by `SWAP_VIEWPORT_BUFFER` (`$7A3C`) |
| `$0044` | *(viewport page mask)* | High-byte bitmap base OR-mask used by `VIEWPORT_PRINT_STR` (`$C2DB`) |
| `$0061` / `$0062` | `STICK_Y` / `STICK_X` | Filtered pitch (`Y`) and roll (`X`) stick input derived from `$83E8`/`$83E9` |
| `$0063` / `$0064` | `FUEL_LO` / `FUEL_HI` | 16-bit remaining fuel counter |
| `$0071` | `VSYNC_WAIT_FLAG` | Raster-IRQ synchronization flag polled each frame in `SIM_MAIN_LOOP` (`$26FE`) |
| `$0083` | `MFD_MODE` | Active Multi-Function Display page/mode |
| `$0088` | `TARGET_MODE_STATE` | Targeting mode and phase. `$28E5–$28F0` toggles the two groups (below 5 and 5 or above). Bay selection initializes the mode at `$296B–$2978`. |
| `$0089` | `FIRE_TRIGGER` | Weapon release trigger latch (set by `KEY_FIRE_WEAPON` `$297E`) |
| `$00A5`–`$00AA` | *(trig/mul scratch)* | Input operand `$A9/$AA` (signed 16-bit), angle `$A8`, result `$A6/$A7` for `m.asm` math routines (`$3897–$39CA`) |
| `$00D4` / `$00D5` | `HUD_STR_PTR_LO` / `HUD_STR_PTR_HI` | Pointer to null-terminated string printed by `HUD_PRINT_STR` / `VIEWPORT_PRINT_STR` |
| `$00D6` | `KEY_ACTION_IDX` | Keyboard action index (0–31) dispatched via `KEY_DISPATCH_LO/HI` (`$26BE`/`$26DE`) |
| `$00D7` | `VIEW_ANGLE_OFFSET` | Camera look-direction yaw offset (`$00` front, `$40` right, `$C0` left, `$80` rear) |
| `$00D8` / `$00D9` | `STICK_Y_HOLD_CNT` / `STICK_X_HOLD_CNT` | Stick hold repeat/damping counters |
| `$00DA` | `FRAME_COUNTER` | Incremented simulation frame tick counter |
| `$00DC` | `AIRBORNE_FLAG` | `0` = on ground, nonzero = airborne (cleared by `TOUCHDOWN_LEVEL_AIRCRAFT` `$3586`) |
| `$00DD` | `ENTITY_LOOP_IDX` | Active aircraft slot index (`0..2` = enemies, `3` = player) in `SIM_UPDATE_ENEMIES` |
| `$00E9` | `FLAPS_STATE` | `KEY_TOGGLE_FLAPS` (`$28AE`) toggles 0/4. The value reduces the stall threshold at `$2F88` and contributes lift at `$32F4`. |
| `$00F8` | `ECM_STATE` | Radar ECM jammer active state (`KEY_TOGGLE_ECM` `$2A38`) |
| `$00F9` | `IR_JAMMER_STATE` | Infrared jammer active state (`KEY_TOGGLE_IR_JAMMER` `$2A54`) |
| `$00FA` | `DECOY_TRIGGER` | Chaff/flare decoy deployment trigger (`KEY_DEPLOY_DECOY` `$2A70`) |
| `$00FF` | `AUTOPILOT_FLAG` | Autopilot engaged / active waypoint index (`KEY_TOGGLE_AUTOPILOT` `$2A26`, `COMPUTE_AUTOPILOT_BEARING` `$7AC0`) |

### 1.2 Resident Segment Layout (`$0900–$FFF8`)

| Range | Module / Asset | Contents |
|---|---|---|
| `$0200–$07FF` | `ld` *(relocated from `$6000`)* | 3D tile-grid scratch arrays (`X/Y/Z lo/hi`) + page-tail constant tables (cockpit lamp tables `$02CF`/`$03CF`, pixel masks, render-pass masks `$06EF–$06F7`) |
| `$0900–$0BFF` | `lt` *(relocated from `$4000`)* | Overwrites `s` loader during `SIM_INIT` (`$4B58`): `LOG2_TABLE` (`$0900`), `EXP2_TABLE_LO` (`$0A00`), `EXP2_TABLE_HI` (`$0B00`) |
| `$0900–$0D60` | `s` *(boot-time only)* | Side 2 loader (`S_LOAD_ENTRY` `$0BD3`, `S_LOAD_TABLE` `$0C08`, `S_MEMCPY_UNDER_IO` `$0D00`) |
| `$1200–$2582` | `w0`–`w4` | Unpacked theater world: `WORLD_ALIVE_MASK` (`$1200–$15FF`), `WORLD_TILEMAP` (`$1600–$19FF`), tile two-pass placement pointers/counts (`$1A01–$1AD8`), `DESTROYED_MODEL_LO/HI` (`$1AD9–$1AF6`), 3D basis/models/placements (`$1AF7–$2582`, see `docs/THEATER_FORMAT.md` & `docs/3D_MODELS.md`) |
| `$2583–$4000` | `m` | Main loop (`SIM_ENTRY` `$26B7`, `SIM_MAIN_LOOP` `$26FE`), 32-entry keyboard dispatch (`$26BE`/`$26DE`), enemy update (`$2B67`), runway landing check (`$33B5`), fixed-point trig & atan2 library (`$3897–$3BC5`) |
| `$4000–$42FF` | `lt` *(initial load)* | Loaded here by `s`, copied to `$0900–$0BFF` by `SIM_INIT` (`$4B58`) before viewport bitmap takes `$4000–$5FFF` |
| `$4800–$4FCD` | `i` | Flight simulator initializer (`SIM_INIT` `$4800`, `SIM_INSTALL_NMI_IRQ` `$4B3E`) |
| `$5240–$5607` | `h3` | HUD bitmap glyph tables (`$5250`/`$528C`, used by `DRAW_HUD_GLYPH` `$C21A`) & lower-HUD row offset tables (`$53E8`/`$53F4`) |
| `$5608–$57FF` | `h2` | Additional HUD graphics/tables |
| `$5800–$5FFF` | `f0`–`f4` | HUD/MFD font (`$5800–$5B7F`, 112 chars) + 36 × 2×2 multicolor MFD tactical map tiles (`$5B80–$5FFF`) |
| `$5960–$5B5F` | `hd` | HUD/MFD status message strings (`STR_PITCH` `$5960` .. `STR_TARG` `$5AF8`) & `DECOY_COUNT` (`$5B4C`) |
| `$6000–$65FF` | `ld` *(initial load)* | Loaded here by `s`, copied to `$0200–$07FF` by `SIM_INIT` (`$4B72`) |
| `$6800–$6BFF` | `f6` | Fastloader stub (patched to `RTS` in DSD 1581 crack) |
| `$7000–$725E` | `end` | Post-flight transition loader (`END_LOADER_MAIN` `$7000` — loaded over `$7000` when mission ends to launch `ng`) |
| `$7040–$723F` | `zf`–`zm` | Pre-relocated 3D enemy aircraft model slot 2 (`AIRCRAFT_MODEL_SLOT2`) |
| `$7240–$743F` | `za`–`ze` | Pre-relocated 3D enemy aircraft model slot 1 (`AIRCRAFT_MODEL_SLOT1`) |
| `$7608–$77F7` | `mt` | Math lookup tables: `ATAN_TABLE` (`$7608`, 128 B), `ABS_SIN_TABLE` (`$7688`, 256 B), `TAN_TABLE` (`$7788`, 64 B), `THROTTLE_SPR_Y_TBL` (`$77C8`, 30 B), `LOD_THRESHOLDS` (`$77E6`, 16 B) |
| `$7800–$7A2F` | `m0`–`m4` | Theater MFD mini-map bitmap |
| `$7A30–$7FFF` | `n` | Low-level 3D pixel/line/viewport/SFX primitives (`SWAP_VIEWPORT_BUFFER` `$7A3C`, `SFX_SILENCE_VOICE2` `$7C22`, `PLOT_PIXEL_3D` `$7C47`, `DRAW_LINE_OR_DOT` `$7C7C`, `DRAW_LINE_3D` `$7C9D`, `SET_DRAW_COLOR` `$7FD4`) |
| `$8010–$8130` | `ai0`–`ai3` | Difficulty/AI parameters (Airman / Veteran / Ace / Top Gun) |
| `$8131–$8502` | `j0`–`j4` | Initialized live theater state (978 B): camera/player/aircraft arrays, 40 destructible ground target sites (`$815A..$838C`), 8 hitbox classes (`$838D/$8395`), 12 runways/carriers (`$83A1..$83E4`), 15 target names (`$83FE–$84DE`), and `TILE_WATER_CRASH_TBL` (`$84DF–$8502`, see `docs/THEATER_FORMAT.md`) |
| `$8503–$CF7D` | `sb` | Main Simulation Body (~19 KB): raster IRQ, horizon/sky renderer, 3D projection & primitive drawer, HUD sprite unpacker, cockpit indicator lamps, MFD, HUD text renderer |
| `$CF3A–$CF8C` | Pilot & mission record | Persistent pilot record and mission parameters shared across Side 1, Side 2, and `ng` (Section 3) |
| `$D040` / `$EE08` | `cp` | Cockpit VIC-II bitmap & color chunks (under I/O / KERNAL) |
| `$E000–$E8CB` | `lh` | Compressed HUD/cockpit hardware sprite shape bank (pointer table at `$E000`, unpacked into sprite slots by `LOAD_HUD_SPRITE_SHAPE` `$8D29`) |
| `$E8CC–$EBFF` | `cd` | Cockpit/3D auxiliary tables (under KERNAL) |
| `$EC00–$EE07` | `is` | Hardware sprite definitions (under KERNAL) |
| `$F1C8–$FFF8` | `mr` | Combat/hit messages (`$F1C8–$F250`), hit recording (`$F251`), bay ammo & drag (`$F330`, `$F371`, `$FD5F`), flight systems tick (`$F3FF`), speed-brake handler (`$FD3A`) |

### 1.3 Player, Camera & Aircraft State (`$8131–$83FB`)

| Address | Symbol | Verified Role |
|---|---|---|
| `$8131–$8136` | `CAM_X_LO/HI`, `CAM_Y_LO/HI`, `CAM_Z_LO/HI` | 16-bit camera world coordinates (copied from `PLAYER_*` at start of `SIM_MAIN_LOOP`) |
| `$8137–$8139` | `CAM_YAW`, `CAM_PITCH`, `CAM_ROLL` | Camera orientation angles (`CAM_YAW = PLAYER_HDG_HI + VIEW_ANGLE_OFFSET`) |
| `$8145` | `ENGINE_STATE` | Engine on/off / thrust state (`KEY_TOGGLE_ENGINES` `$29C6`) |
| `$8151` | `SPEED_BRAKE_STATE` | `KEY_TOGGLE_SPEED_BRAKE` (`$2878`) switches the player brake between 0 and 1. Carrier arrest can also set it to 6 at `$34A4`. |
| `$8155` | `AIRSPEED` | Current aircraft airspeed |
| `$8159` / `$8185` | `PLAYER_X_LO` / `PLAYER_X_HI` | Player 16-bit world X coordinate (parallel entity array stride) |
| `$81B1` / `$81DD` | `PLAYER_Y_LO` / `PLAYER_Y_HI` | Player 16-bit world Y coordinate |
| `$8209` / `$8235` | `PLAYER_Z_LO` / `PLAYER_Z_HI` | Player 16-bit world Z (altitude) coordinate |
| `$8261` / `$8265` | `PLAYER_HDG_LO` / `PLAYER_HDG_HI` | Player heading (fractional + 8-bit angle, 256 = 360°) |
| `$8269` / `$826D` | `PLAYER_PITCH` / `PLAYER_ROLL` | Player pitch and roll angles |
| `$826E` | `ENEMY_ACTIVE_FLAGS` | Active enemy/entity flags array |
| `$83E8` / `$83E9` | `JOY_X_LATCH` / `JOY_Y_LATCH` | Raw latched stick/keyboard deflection read into `STICK_X`/`STICK_Y` |
| `$83EC` | `ACTIVE_WEAPON` | Currently selected weapon / bay (`0` = 20mm M61 cannon, `1–4` = bays) |
| `$83ED` | `HUD_REDRAW_FLAG` | Requests HUD refresh |
| `$83EE` / `$83EF` | `CANNON_AMMO_LO` / `CANNON_AMMO_HI` | 20mm M61 Vulcan cannon remaining rounds |
| `$83F0` | `BAY_DOOR_STATE` | Bay doors open (6) or closed (0). `$FD3A` handles manual operation. Selecting a bay weapon opens the doors at `$9D35–$9D3C`. |
| `$83F1` | `LANDING_GEAR_STATE` | `KEY_TOGGLE_GEAR` (`$28B5`) retracts or extends the gear. While extended, `$F405–$F416` sets its drag to 4 or 8 according to airspeed. |
| `$83F7` | `VIEW_FRONT_FLAG` | Forward cockpit view active flag (`KEY_VIEW_FRONT` `$29AF`) |
| `$83FB` | `PAUSE_FLAG` | Simulation paused flag (`KEY_PAUSE` `$2A32`) |

### Recon camera and debrief state

| Address | Meaning |
|---|---|
| `$7A30/$7A31` | `CAMERA_FILM_LO/HI`, shared film supply initialized to 500 by the first word of `n`. The camera subtracts 10 units per exposure at `sb:$A850–$A863`. |
| `$05FF` | `IN_RECON_AREA`, set by `mr:$F9DB–$F9FC` when the high bytes of both player coordinates lie inside the mission box. The upper bounds are exclusive. |
| `$F18A/$F18B` in flight, `$CF8A/$CF8B` in debrief | `RECON_TARGET_FILM_LO/HI`, film exposed on target. `sb:$A866–$A89B` credits 10 units inside the box with Z high byte 5 and signed pitch and roll bytes each in −14..13. `ng:$A182–$A196` awards recon success to a surviving pilot with outcome 0 and at least 300 units. |

### 1.4 Key Flight Simulator Subroutines

See [`docs/SIM_ARCHITECTURE.md`](SIM_ARCHITECTURE.md) for the full per-frame call graph, 3D rendering pipeline, flight physics, stealth/SAM detection, and SID audio architecture. Key entry points across `m`, `n`, `sb`, and `mr`:

| Address | Symbol | Module | Role |
|---|---|---|---|
| `$26B7` / `$26FE` | `SIM_ENTRY` / `SIM_MAIN_LOOP` | `m` | Flight sim entry & main loop (camera sync, VSync, blink/systems/flip tick, stick & 32-key dispatch) |
| `$2A87` | `SIM_END_AND_LOAD_END` | `m` | Exits flight loop and loads `end` (`$7000`) to transition back to Side 1 debriefing |
| `$2B67` / `$2DCA` | `SIM_UPDATE_ENEMIES` / `UPDATE_PLAYER_FLIGHT` | `m` | Aircraft loop (`0..2` enemies, `3` player: `UPDATE_ENGINE_AND_FUEL` `$2FDD`, `UPDATE_DRAG_AND_AIRSPEED` `$3037`, `INTEGRATE_AIRCRAFT_POS` `$3170`, `UPDATE_GROUND_ROLL_AND_ALT` `$32C9`) |
| `$33B5` | `CHECK_RUNWAY_LANDING` | `m` | Checks all 12 runways/carriers (`CHECK_COORD_IN_RUNWAY_BOUNDS` `$353C`) or water/crash flag (`$84DF`) on touchdown |
| `$35B7` | `CLIP_AND_DRAW_LINE_2D` | `m` | 2D viewport line clipper (outcodes `$36ED`, midpoint bisection `$35EE`, single-end clip `$374F`) |
| `$3897–$3B66` | `MATH_TAN/COS/SIN_MUL16`, `MATH_DIV16_SIGNED/UNSIGNED`, `MATH_ATAN2_16` | `m` | Fixed-point trig, log-domain 16-bit divide (`$3A18`/`$3A2B`), and octant `atan2` (`$3AEB`/`$3B66`) |
| `$3BD7` / `$3EEF` | `UPDATE_RADAR_AND_SAMS` / `CHECK_AIRSPACE_AND_SPAWN_AI` | `m` | Log-domain stealth RCS detection, SAM tracking/firing, friendly airspace check (`$03FF`), interceptor spawning |
| `$7A3C` / `$7AC0` | `SWAP_VIEWPORT_BUFFER` / `COMPUTE_AUTOPILOT_BEARING` | `n` | Double-buffer swap & waypoint bearing computation |
| `$7B87` / `$7BCF` | `DRAW_MFD_RADAR_BLIPS` / `SFX_PLAY_SAM_ALERT` | `n` | MFD radar blip plotting & SID Voice 3 threat alerts |
| `$7C47` / `$7C9D` / `$7E7D` | `PLOT_PIXEL_3D` / `DRAW_LINE_3D` / `TRACE_POLY_EDGE_A/B` | `n` | Viewport bitmap pixel, line & polygon edge primitives (`SET_DRAW_COLOR` `$7FD4`) |
| `$851C` | `SIM_FRAME_RENDER_TICK` | `sb` | Flips `VIEWPORT_BUF_IDX`, updates `$44`/`$2E`, arms `VSYNC_WAIT_FLAG` |
| `$8D29` | `LOAD_HUD_SPRITE_SHAPE` | `sb` | Unpack compressed HUD sprite shape `A` from `lh` (`$E000`) into VIC sprite slot `X` |
| `$8D94` / `$8DA3` / `$8F67` | `TICK_WEAPON_IMPACT_TIMER` / `CHECK_GROUND_TARGET_HIT` / `MARK_TILE_OBJECT_DESTROYED` | `sb` | Ground ordnance impact check, crater bitmask clearing & primary target check (`$8F95`) |
| `$9090` / `$931B` | `COMPUTE_HORIZON_LINE` / `DRAW_HORIZON_AND_SKY` | `sb` | Horizon pitch/roll math and sky/ground fill |
| `$95F3` / `$A07D` / `$A0C4` | `RENDER_WORLD_TILES_PASS` / `RENDER_TILE_PLACEMENTS` / `TRANSFORM_AND_DRAW_3D_OBJ` | `sb` | Two-pass 3D world tile traversal, destruction-model swap & object rendering |
| `$A34E` / `$A40F` / `$A47A` | `DRAW_3D_PRIMITIVES` / `PROJECT_VERTEX_3D` / `CLIP_3D_SEGMENT_NEAR_Z` | `sb` | 3D perspective projection (`X/Z`, `Y/Z`), near-Z clipping & primitive dispatch |
| `$AB93` / `$AE5C` / `$AFDB–$B0C6` | `BUILD_ROT_MATRIX_TRIG` / `TRANSFORM_BASIS_AXES` / `BUILD_*_WORLD_VERTS` | `sb` | Euler trig matrix & shared world-object vertex table reconstruction |
| `$B1E1` / `$B380` | `SELECT_AIRCRAFT_MODEL_PTR` / `RENDER_ENEMY_AIRCRAFT_3D` | `sb` | Enemy aircraft LOD model selection & 3D rendering |
| `$B6E9` | `SCAN_KEYBOARD_MATRIX` | `sb` | CIA1 keyboard matrix scanner |
| `$B832` / `$CD0F` | `UPDATE_COCKPIT_INSTRUMENTS` / `UPDATE_MFD_DISPLAY` | `sb` | Per-frame cockpit lamps, HUD digits (`$C365`/`$C4E3`), stealth bar (`$C4C6`), compass (`$C141`) & MFD refresh |
| `$C2C4` / `$C2DB` | `HUD_PRINT_STR` / `VIEWPORT_PRINT_STR` | `sb` | Print string `($D4/$D5)` onto cockpit/MFD or 3D viewport (banks `$01=$30` under KERNAL) |
| `$C482` / `$C485` / `$C48A` | `SET_COCKPIT_LAMP_ON` / `SET_COCKPIT_LAMP_OFF` / `DRAW_COCKPIT_LAMP` | `sb` | Light/extinguish/blink (`$C2B1`) cockpit warning indicator lamps |
| `$C5D3–$C766` | `SFX_ENGINE_START`, `SFX_IRQ_TICK`, `SFX_PLAY_EXPLOSION`, `SID_SILENCE_ALL` | `sb` | 3-voice SID flight sound effects engine |
| `$C76F` / `$C7B2` | `SPAWN_ENEMY_AIRCRAFT` / `FIND_NEAREST_AIRBASE` | `sb` | Enemy interceptor airbase lookup & aircraft spawning |
| `$CD64` / `$CE3E` / `$CEE1` | `COMPUTE_MISSILE_LEAD_ANGLES` / `UPDATE_INFLIGHT_WEAPONS` / `CHECK_WEAPON_IN_RETICLE` | `sb` | In-flight weapon updates, lead angles & seeker reticle checks |
| `$F251` / `$F3FF` / `$FD6D` | `MR_RECORD_HIT` / `MR_FLIGHT_SYSTEMS_TICK` / `UPDATE_MFD_TACTICAL_MAP` | `mr` | Combat hit recording, flight systems tick, speed-brake (`$FD3A`), and Left MFD zoomed tactical map renderer |

---

## 2. Side 1 — Pre-Flight Menus, Loadout & Briefing (`$0900–$9ED3`)

Loaded contiguously in RAM (`st` + `in` + `br`).

| Address | Symbol | Module | Role |
|---|---|---|---|
| `$0900` | `ST_MAIN` | `st` | Entry point: loads `in` (`$3900`), `br` (`$5C00`), `am` (`$A000`), initializes UI |
| `$0B18` | `ST_MENU_LOOP` | `st` | Main menu, pilot logbook, aircraft ID quiz & mission dispatch loop |
| `$0CC8` | `ST_DISPLAY_STATUS_MSG` | `st` | Render menu status prompt |
| `$12A6` | `ST_PROMPT_DISK_SWAP` | `st` | Prompt for Side 1 / Side 2 disk swap |
| `$1722` | `RLE_DECOMPRESS` | `st` | Resident in-place MicroProse RLE decompressor |
| `$17FF` | `INLINE_LOAD` | `st` | Inline-argument file loader (`JSR $17FF` followed by 2-byte filename + 2-byte load address) |
| `$3637` | `ST_IRQ_HANDLER_TBL` | `st` | Raster IRQ vector table (`ST_RASTER_IRQ_SPLIT` `$363B`, `ST_RASTER_IRQ_SPRITES` `$369A`) |
| `$36E3` / `$3730` | `ST_INIT_SPRITE_BANKS` / `ST_POSITION_CURSOR_SPR` | `st` | Menu cursor sprite setup and positioning |
| `$3900` | `IN_STAGE_SIDE2` | `in` | Stages `$CE00–$CFFF` -> `$F000–$F1FF`, copies `w*` `$A000` -> `$1200`, loads `ai*`/`s`/`f6` and launches Side 2 (`JMP $0900`) |
| `$5A81` / `$5AB5` | `IN_LOAD_FILE_BY_IDX` / `IN_FILE_NAME_TABLE` | `in` | Indexed file loader used by loadout & Side 2 launch |
| `$5C00` | `BR_BRIEFING_MAIN` | `br` | Mission briefing generator & text/icon display |
| `$8935` | `BR_AIRCRAFT_NAME_TABLE` | `br` | Aircraft identification names table |
| `$8F1E` / `$9384` / `$95F2` | `BR_MEMCPY_PAGES` / `BR_CLEAR_DISPLAY` / `BR_DRAW_WEAPON_ICON` | `br` | Briefing screen helpers |

---

## 3. Persistent Pilot Record & Post-Mission Debriefing (`ng`, `$A000–$C6DB`)

Shared state surviving across Side 1 -> Side 2 -> `end` -> `ng`:

| Address | Symbol | Verified Role |
|---|---|---|
| `$CF3A` | `PILOT_STATUS` | Pilot roster record header / status byte (matches 38-byte `stealth pilot` save file at `$CF3A–$CF5F`) |
| `$CF3B` | `PILOT_NAME_LEN` | Length of pilot callsign string |
| `$CF3C` | `PILOT_NAME` | Pilot callsign string buffer |
| `$CF4B` | `PILOT_RANK` | Current pilot rank index (`0–6`, selects rank screen `r0`–`r6`) |
| `$CF57` | `MISSION_REGION` | Selected theater region (`0` Libya Training, `1` Libya, `2` Persian Gulf, `3` North Cape, `4` Central Europe) |
| `$CF8C` | `OUTCOME_CODE` | Mission outcome code evaluated by `ng` |

Key `ng` routines (`$A000–$C6DB`):

| Address | Symbol | Role |
|---|---|---|
| `$A000` | `NG_DEBRIEF_MAIN` | Post-mission debriefing entry point (loaded by `end`) |
| `$A4F7` | `NG_SELECT_DEBRIEF_SCREEN` | Choose outcome screen based on mission results |
| `$A726` / `$A75D` | `NG_UNPACK_BQ_SCENE1` / `NG_UNPACK_BQ_SCENE2` | Unpack base `bq[0]` and apply XOR delta `bq[1]` or `bq[2]` (`NG_UNPACK_BQ_BASE` `$A7A4`, `NG_XOR_BQ_DELTA` `$A7CE`) |
| `$BB13` | `NG_SHOW_PILOT_OUTCOME` | Display KIA/MIA/capture/survival outcome |
| `$BDF3` | `NG_SHOW_RANK_AND_MEDAL` | Load rank screen `r0`–`r6` (`NG_RANK_FILE_DIGIT` `$C69B`) and composite medal overlay `l0`–`l4` (`NG_MEDAL_FILE_DIGIT` `$C69D`) |
| `$C574` | `NG_RLE_DECOMPRESS` | Local RLE decompressor inside `ng` |
| `$C652` / `$C686` | `NG_LOAD_FILE_BY_IDX` / `NG_FILE_NAME_TABLE` | Indexed debrief asset loader |

---

## 4. Boot Loader, SID Music & Title Sequence (`title`)

| Address | Symbol | Module | Role |
|---|---|---|---|
| `$0800` / `$0803` | `SID_INIT` / `SID_PLAY` | `ms` | SID soundtrack initialization & per-frame player (`SID_PLAY_SONG_A` `$0806`, `SID_PLAY_SONG_B` `$0809`, `SID_SILENCE` `$080C`) |
| `$0890` / `$08A3` | `SID_DUP_VOICE_ADSR` / `SID_DUP_GLOBAL_VOL` | `ms` | Helper routines mirroring ADSR & global volume registers |
| `$2000` | `TITLE_MAIN` | `tt` | Animated 3-band raster-split title controller (`mm` + `tn` + 18 sprites) |
| `$2120` / `$2142` | `TITLE_INIT_JET_BAND` / `TITLE_UPDATE_JET_BAND` | `tt` | Parallax jet band animation (column pointer tables `$2335`/`$2354`) |
| `$24D2` / `$24E7` | `TITLE_INIT_TERRAIN_BAND` / `TITLE_UPDATE_TERRAIN_BAND` | `tt` | Parallax terrain band animation (column pointer tables `$2633`/`$2683`) |
| `$26D5` / `$28EC` / `$2AF9` | `TITLE_INIT_STEALTH_SPR` / `TITLE_INIT_FIGHTER_SPR` / `TITLE_INIT_SKY_SPR` | `tt` | Title logo & sky hardware sprite initializers + per-frame updaters (`$26F5`, `$290C`, `$2B27`) |
| `$2D7C` / `$2D8F` | `TITLE_INIT_COLOR_CYCLE` / `TITLE_UPDATE_COLOR_CYCLE` | `tt` | Title screen color cycling |
| `$2DC7` / `$2DF8` | `TITLE_INSTALL_IRQ` / `TITLE_RASTER_IRQ` | `tt` | 3-band raster-split IRQ handler driving VIC Bank 1 scroll & sprites |
| `$8100` | `BLUEPRINT_MAIN` | `d3` | Rotating 3D vector F-19 blueprint intro drawer (over `wd` hi-res backdrop) |
| `$C000` | `BOOT_MAIN` | `boot_loader_c000` | Unpacked MicroProse Stage-3 boot controller (relocated from `$084E`) |
| `$C1FC` / `$C213` | `BOOT_SHOW_CREDITS_PAGE` / `BOOT_SHOW_TECH_ORDER` | `boot_loader_c000` | Intro text pages (`BOOT_CLEAR_TEXT_SCR` `$C24D`, `BOOT_SCROLL_TEXT_PAGE` `$C277`, `BOOT_PRINT_CHAR` `$C2F5`) |
| `$C364` / `$C3B4` | `BOOT_INSTALL_IRQ` / `BOOT_IRQ_HANDLER` | `boot_loader_c000` | Intro IRQ handler driving `SID_PLAY` |
| `$C7AE` / `$C7F2` | `TT_INLINE_LOAD` / `BOOT_RLE_DECOMPRESS` | `boot_loader_c000` | Title-sequence inline file loader (called by `tt` & boot) and RLE unpacker |
