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
| `$0088` | `BAY_DOOR_STATE` | Internal weapons bay door state (toggled by `KEY_TOGGLE_BAY_DOORS` `$28D7`) |
| `$0089` | `FIRE_TRIGGER` | Weapon release trigger latch (set by `KEY_FIRE_WEAPON` `$297E`) |
| `$00A5`–`$00AA` | *(trig/mul scratch)* | Input operand `$A9/$AA` (signed 16-bit), angle `$A8`, result `$A6/$A7` for `m.asm` math routines (`$3897–$39CA`) |
| `$00D4` / `$00D5` | `HUD_STR_PTR_LO` / `HUD_STR_PTR_HI` | Pointer to null-terminated string printed by `HUD_PRINT_STR` / `VIEWPORT_PRINT_STR` |
| `$00D6` | `KEY_ACTION_IDX` | Keyboard action index (0–31) dispatched via `KEY_DISPATCH_LO/HI` (`$26BE`/`$26DE`) |
| `$00D7` | `VIEW_ANGLE_OFFSET` | Camera look-direction yaw offset (`$00` front, `$40` right, `$C0` left, `$80` rear) |
| `$00D8` / `$00D9` | `STICK_Y_HOLD_CNT` / `STICK_X_HOLD_CNT` | Stick hold repeat/damping counters |
| `$00DA` | `FRAME_COUNTER` | Incremented simulation frame tick counter |
| `$00F8` | `ECM_STATE` | Radar ECM jammer active state (`KEY_TOGGLE_ECM` `$2A38`) |
| `$00F9` | `IR_JAMMER_STATE` | Infrared jammer active state (`KEY_TOGGLE_IR_JAMMER` `$2A54`) |
| `$00FA` | `DECOY_TRIGGER` | Chaff/flare decoy deployment trigger (`KEY_DEPLOY_DECOY` `$2A70`) |
| `$00FF` | `AUTOPILOT_FLAG` | Autopilot engaged flag (`KEY_TOGGLE_AUTOPILOT` `$2A26`) |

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
| `$8151` | `LANDING_GEAR_STATE` | Landing gear up/down state (`KEY_TOGGLE_GEAR` `$2878`) |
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
| `$83F0` | `SPEED_BRAKE_STATE` | Speed brake deployed (`$06`) / retracted (`$00`) (`KEY_TOGGLE_SPEED_BRAKE` `$FD3A`) |
| `$83F1` | `FLAPS_STATE` | Flaps deployed/retracted (`KEY_TOGGLE_FLAPS` `$28B5`) |
| `$83F7` | `VIEW_FRONT_FLAG` | Forward cockpit view active flag (`KEY_VIEW_FRONT` `$29AF`) |
| `$83FB` | `PAUSE_FLAG` | Simulation paused flag (`KEY_PAUSE` `$2A32`) |

### 1.4 Key Flight Simulator Subroutines

| Address | Symbol | Module | Role |
|---|---|---|---|
| `$26B7` | `SIM_ENTRY` | `m` | Entry point jumped to by `s` after loading all Side 2 segments |
| `$26FE` | `SIM_MAIN_LOOP` | `m` | Per-frame simulation & rendering loop (camera sync, VSync wait, `SIM_BLINK_INDICATORS`, `MR_FLIGHT_SYSTEMS_TICK`, `SIM_FRAME_RENDER_TICK`, stick & 32-key dispatch) |
| `$2A87` | `SIM_END_AND_LOAD_END` | `m` | Exits flight loop and loads `end` (`$7000`) to transition back to Side 1 debriefing |
| `$3897` | `MATH_TAN_MUL16` | `m` | Signed 16-bit `($A9/$AA) * tan($A8 & $3F)` via `TAN_TABLE` (`$7788`) |
| `$38C2` / `$38CB` | `MATH_COS_MUL16` / `MATH_SIN_MUL16` | `m` | Signed 16-bit `($A9/$AA) * cos($A8)` or `sin($A8)` via `ABS_SIN_TABLE` (`$7688`) |
| `$38DE` | `MATH_MUL16X8_SIGNED` | `m` | Unrolled shift-and-add signed 16x8 multiply `($A9/$AA * A) >> 8` -> `$A6/$A7` |
| `$7A3C` | `SWAP_VIEWPORT_BUFFER` | `n` | Flip double-buffered 3D viewport |
| `$7C47` / `$7C9D` | `PLOT_PIXEL_3D` / `DRAW_LINE_3D` | `n` | Viewport bitmap pixel & Bresenham line primitives (`SET_DRAW_COLOR` `$7FD4`) |
| `$851C` | `SIM_FRAME_RENDER_TICK` | `sb` | Main 3D frame render coordinator |
| `$8D29` | `LOAD_HUD_SPRITE_SHAPE` | `sb` | Unpack compressed HUD sprite shape `A` from `lh` (`$E000`) into VIC sprite slot `X` |
| `$931B` | `DRAW_HORIZON_AND_SKY` | `sb` | Draw pitched/rolled horizon & sky gradient (uses indirect vector `$951E/$951F`) |
| `$A34E` | `DRAW_3D_PRIMITIVES` | `sb` | Draw projected 3D polygons/lines/dots for aircraft & world objects |
| `$A900` | `COPY_AIRCRAFT_VERTS` | `sb` | Copy enemy aircraft vertices from `$7040`/`$7240` for transform |
| `$AE5C` | `TRANSFORM_BASIS_AXES` | `sb` | Transform world object basis axes (`$1AF7–$1CA8`) into camera space |
| `$AFDB` / `$B07E` / `$B0C6` | `BUILD_SHARED_WORLD_VERTS` / `BUILD_NEGATED_WORLD_VERTS` / `BUILD_SHIFTED_WORLD_VERTS` | `sb` | Reconstruct `w0`–`w4` 3D object vertices from transformed basis vectors |
| `$B1E0` | `LOAD_AIRCRAFT_MODEL_SLOT` | `sb` | Stream a `za`–`zm` 3D enemy model into `$7240` or `$7040` |
| `$C21A` | `DRAW_HUD_GLYPH` | `sb` | Render clipped HUD bitmap glyph from `h3` (`$5250`/`$528C`) |
| `$C2C4` / `$C2DB` | `HUD_PRINT_STR` / `VIEWPORT_PRINT_STR` | `sb` | Print string `($D4/$D5)` onto static cockpit/MFD or active 3D viewport (banks `$01=$30` to read under I/O/KERNAL) |
| `$C482` / `$C485` / `$C48A` | `SET_COCKPIT_LAMP_ON` / `SET_COCKPIT_LAMP_OFF` / `DRAW_COCKPIT_LAMP` | `sb` | Light or extinguish cockpit warning/status indicator lamps (`$02CF,X` / `$03CF,X` / `$C546+`) |
| `$C744` | `SID_SILENCE_ALL` | `sb` | Mute all SID sound channels |
| `$CD0F` | `UPDATE_MFD_DISPLAY` | `sb` | Refresh Multi-Function Display (`CLEAR_MFD_WINDOW` `$B810`) |
| `$F251` | `MR_RECORD_HIT` | `mr` | Evaluate and record weapon impact & print hit/miss feedback |
| `$F3FF` | `MR_FLIGHT_SYSTEMS_TICK` | `mr` | Per-frame flight systems & weapon-bay state update |
| `$FD2A` | `MATH_MUL_COS_PITCH` | `mr` | Multiply `$A6/$A7` by `cos(PLAYER_PITCH)` via `MATH_COS_MUL16` |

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
| `$3900` | `IN_LOADOUT_MAIN` | `in` | Weapons bay loadout ("Inventory") UI and Side 2 (`s`) launch |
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
