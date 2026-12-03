# Flight Simulator Architecture (`m`, `sb`, `n`, `mr`, `i`)

Verified subsystem architecture and per-frame execution flow for the C64 *Project: Stealth Fighter* flight simulator (Side 2), derived directly from `disasm/m.asm` (100% JSR coverage), `disasm/sb.asm` (99.3% JSR coverage), `disasm/n.asm` (100% JSR coverage), and `disasm/mr.asm`.

---

## 1. Per-Frame Execution Loop (`SIM_ENTRY` `$26B7` -> `SIM_MAIN_LOOP` `$26FE`)

1. **Initialization (`s` `$0900` -> `SIM_INIT` `$4800` -> `SIM_ENTRY` `$26B7`)**:
   - `s` loads cockpit/HUD/math/code modules and copies `cp` chunks under I/O/KERNAL and `f0`–`f4` to `$5800–$5FFF`.
   - `SIM_INIT` (`i.asm`) copies `lt` (`$4000` -> `$0900–$0BFF`), copies `ld` (`$6000` -> `$0200–$07FF`), initializes HUD/MFD screen RAM (`$F0D4`), and jumps to `SIM_ENTRY` (`$26B7`), which installs the raster IRQ + NMI handlers (`SIM_INSTALL_NMI_IRQ` `$4B3E`).

2. **Camera Sync & VSync (`SIM_MAIN_LOOP` `$26FE`)**:
   - Copies `PLAYER_X/Y/Z` (`$8159/$8185`, `$81B1/$81DD`, `$8209/$8235`) into `CAM_X/Y/Z` (`$8131–$8136`).
   - Computes `CAM_YAW = PLAYER_HDG_HI + VIEW_ANGLE_OFFSET` (`$00` front, `$40` right, `$C0` left, `$80` rear), clamping look direction back to front (`KEY_VIEW_FRONT`) during steep rolls when not in front view.
   - Polls `VSYNC_WAIT_FLAG` (`$71`), then invokes `SIM_BLINK_INDICATORS` (`$C7E4`), `MR_FLIGHT_SYSTEMS_TICK` (`$F3FF`, including `UPDATE_INFLIGHT_WEAPONS` `$CE3E`), and `SIM_FRAME_RENDER_TICK` (`$851C` — flips `VIEWPORT_BUF_IDX` `$38`, updates bitmap base `$44` and screen base `$2E`, arms `$71`).

3. **Stick & 32-Key Input Dispatch (`m.asm` `$27A0–$2A7C`)**:
   - Reads latched joystick/keyboard deflection (`JOY_X_LATCH` `$83E8`, `JOY_Y_LATCH` `$83E9`) into filtered `STICK_X`/`STICK_Y` (`$62`/`$61`).
   - Dispatches `KEY_ACTION_IDX` (`$D6`, 0..31) through `KEY_DISPATCH_LO/HI` (`$26BE`/`$26DE`) with return address `$2A7C` (`SIM_POST_INPUT` `$2A7D`) pushed onto the stack.

4. **Aircraft Physics & Enemy Loop (`SIM_UPDATE_ENEMIES` `$2B67`)**:
   - Loops `ENTITY_LOOP_IDX` (`$DD`) from `0` to `3`:
     - **Slots `0..2` (`$2B8B–$2DC9`)**: Active enemy fighters / airborne threats (`ENEMY_ACTIVE_FLAGS,X` bit 7).
     - **Slot `3` (`UPDATE_PLAYER_FLIGHT` `$2DCA`)**: Player F-19 aerodynamics:
       - Roll/pitch input & autopilot heading (`COMPUTE_AUTOPILOT_BEARING` `$7AC0`), coordinated turn rate from `cos(PLAYER_ROLL)`.
       - `UPDATE_ENGINE_AND_FUEL` (`$2FDD`): Engine thrust & 16-bit `FUEL_LO/HI` consumption (flameout at 0).
       - `UPDATE_DRAG_AND_AIRSPEED` (`$3037`): Drag from `LANDING_GEAR_STATE`, `FLAPS_STATE`, `SPEED_BRAKE_STATE`, bay drag (`MR_GET_BAY_DRAG` `$FD5F`), fuel weight, and gravity pitch term `sin(PLAYER_PITCH)`.
       - `INTEGRATE_AIRCRAFT_POS` (`$3170`): Integrates 3D `(X, Y, Z)` velocity via `MATH_COS_MUL16` / `MATH_SIN_MUL16`.
       - `UPDATE_GROUND_ROLL_AND_ALT` (`$32C9`): Ground contact & altitude clamping -> falls into `CHECK_RUNWAY_LANDING` (`$33B5`) when `Z <= 0`.

5. **Runway, Carrier & Terrain Landing Check (`CHECK_RUNWAY_LANDING` `$33B5`)**:
   - Scans all 12 theater runways/carriers (`RUNWAY_FLAGS` `$83A1`, `RUNWAY_COORD_LO/HI` `$83AD`/`$83C5`, `RUNWAY_HALF_SIZES` `$83DD`) via `CHECK_COORD_IN_RUNWAY_BOUNDS` (`$353C`).
   - On-runway touchdown validates flaps (`FLAPS_STATE`) and touchdown airspeed; off-runway touchdown checks `TILE_WATER_CRASH_TBL[CURRENT_TILE_ID]` (`$84DF`): nonzero (water/rough) crashes immediately and transitions to `SIM_END_AND_LOAD_END` (`$2A87`), while `0` (flat open ground) permits rough-field landing below safe speed (`TOUCHDOWN_LEVEL_AIRCRAFT` `$3586`).

6. **Radar, Stealth RCS, SAMs & Interceptor Spawner (`UPDATE_RADAR_AND_SAMS` `$3BD7`)**:
   - Iterates over active theater radar/SAM sites (`$F06B` count): computes 3D range/elevation via `MATH_NORM_ABS16_VEC` (`$FBAA`), then evaluates the **log-domain stealth detection equation** (`$3D26–$3D65`) using `LOG2_TABLE` (`$0900`) and `EXP2_TABLE_LO/HI` (`$0A00`/`$0B00`).
   - Updates per-site lock tracking (`$E8CC,X`, `$E8EA,X`), computes threat bearing (`MATH_ATAN2_16` `$3AEB`), triggers RWR alarm (`SFX_PLAY_SAM_ALERT` `$7BCF`), and records hits (`MR_RECORD_HIT` `$F251`).
   - `CHECK_AIRSPACE_AND_SPAWN_AI` (`$3EEF`): Tests player `(X_HI, Y_HI)` against friendly airspace rectangles (`$F0D5–$F0E5`) -> sets `IN_FRIENDLY_AIRSPACE` (`$03FF`); outside friendly airspace, decrements `$5608` and launches interceptors from the nearest active base (`FIND_NEAREST_AIRBASE` `$C7B2` -> `SPAWN_ENEMY_AIRCRAFT` `$C76F`).
   - Exits via `$3BD4: JMP UPDATE_COCKPIT_INSTRUMENTS` (`$B832`), which refreshes cockpit lamps, stealth threat bar (`DRAW_STEALTH_BAR_METER` `$C4C6`), HUD readouts, and MFD (`UPDATE_MFD_DISPLAY` `$CD0F`, `UPDATE_MFD_TACTICAL_MAP` `$FD6D`, `DRAW_MFD_RADAR_BLIPS` `$7B87`), then loops back to `SIM_MAIN_LOOP`.

---

## 2. 3D Rendering Pipeline (`sb.asm` `$9090–$B6E8` + `m.asm` `$35B7–$3896` + `n.asm`)

1. **Horizon & Sky (`$9090–$95F2`)**:
   - `COMPUTE_HORIZON_LINE` (`$9090`) computes pitch/roll horizon slope and Y-intercept, then `DRAW_HORIZON_AND_SKY` (`$931B`) fills sky/ground via indirect vector `HORIZON_DRAW_VEC_LO/HI` (`$951E`/`$951F`).
2. **Visible Tile Window & Basis Transform (`$AE5C–$B6E8`)**:
   - `COMPUTE_VISIBLE_GROUND_RANGE` (`$B56C`) computes `CAM_Z * tan(CAM_PITCH + $2E)` via `MATH_TAN_MUL16`.
   - `CLAMP_WORLD_TILE_WINDOW` (`$B5D7`) clamps the 3×3 tile window pointers (`$EB19`/`$EB22`) to the 32×32 world grid.
   - `BUILD_ROT_MATRIX_TRIG` (`$AB93`) + `TRANSFORM_BASIS_AXES` (`$AE5C`) transform the world X/Y/Z basis axes (`$1AF7–$1CA8`), then `BUILD_SHARED_WORLD_VERTS` (`$AFDB`), `BUILD_NEGATED_WORLD_VERTS` (`$B07E`), and `BUILD_SHIFTED_WORLD_VERTS` (`$B0C6`) populate the `$0200–$07FF` transformed sub-tile vertex tables.
3. **Two-Pass World Rendering (`$95F3–$A34D`)**:
   - `RENDER_WORLD_TILES_PASS` (`$95F3`) runs twice per frame: **Pass 1** (`TILE_P1_COUNT`/`TILE_P1_PTR`) and **Pass 2** (`TILE_P2_COUNT`/`TILE_P2_PTR`), calling `RENDER_TILE_PLACEMENTS` (`$A07D`).
   - For each 4-byte placement record, `RENDER_TILE_PLACEMENTS` checks `WORLD_ALIVE_MASK` (`$1200–$15FF`), substitutes `DESTROYED_MODEL_LO/HI` (`$1AD9`/`$1AE8`) if destroyed, translates vertices (`TRANSLATE_3D_OBJECT_VERTS` `$A2E4`), and invokes `TRANSFORM_AND_DRAW_3D_OBJ` (`$A0C4`).
4. **Enemy Aircraft Rendering (`$A900–$B56B`)**:
   - `RENDER_ENEMY_AIRCRAFT_3D` (`$B380`) selects LOD 0/1 model pointers from `AIRCRAFT_MODEL_SLOT1/2` (`$7240`/`$7040`) via `SELECT_AIRCRAFT_MODEL_PTR` (`$B1E1`), copies vertices (`COPY_AIRCRAFT_VERTS` `$A900`), and transforms them into camera space.
5. **Projection, Clipping & Rasterization (`$A34E–$A5FD`, `m.asm` `$35B7`, `n.asm` `$7C47–$7FD4`)**:
   - `PROJECT_VERTEX_3D` (`$A40F`) projects camera-space `(X, Y, Z)` via `MATH_DIV16_SIGNED` (`$3A18`, log-domain divide using `LOG2_TABLE`/`EXP2_TABLE`).
   - `CLIP_3D_SEGMENT_NEAR_Z` (`$A47A` + `COPY_VERTEX_TO_CLIP_BUF` `$A5BE`) clips segments against the near Z plane.
   - `DRAW_3D_PRIMITIVES` (`$A34E`) dispatches points, lines, and filled polygons using `SET_DRAW_COLOR` (`$7FD4`), 2D outcode/bisection clipper `CLIP_AND_DRAW_LINE_2D` (`$35B7`), `PLOT_PIXEL_3D` (`$7C47`), `DRAW_LINE_3D` (`$7C9D`), and polygon edge tracers `TRACE_POLY_EDGE_A/B` (`$7E7D`/`$7F2A`).

---

## 3. Weapons, HUD/Cockpit & SID Audio

- **Weapons & Impact (`$8D94–$8FB0`, `$96DC–$9E78`, `$CD64–$CF7C`, `mr.asm`)**:
  - `IS_TARGET_IN_HUD_BOX` (`$96DC`) / `IS_ENTITY_IN_HUD_BOX` (`$974B`) check viewport seeker bounds (`X ∈ [$19..$88]`, `Y ∈ [$0B..$64]`).
  - `CHECK_WEAPON_IN_RETICLE` (`$CEE1`) tests target lock against reticle bounds (`SET_RETICLE_X/Y_LO/HI` `$CF61–$CF76`), while `COMPUTE_MISSILE_LEAD_ANGLES` (`$CD64`) computes relative heading/pitch/roll.
  - `TICK_WEAPON_IMPACT_TIMER` (`$8D94`) -> `CHECK_GROUND_TARGET_HIT` (`$8DA3`) -> `MARK_TILE_OBJECT_DESTROYED` (`$8F67`) + `CHECK_PRIMARY_TARGET_HIT` (`$8F95`) handle ordnance detonation, crater substitution, and primary-target scoring.
- **HUD, Cockpit Lamps & Gauges (`$8D29`, `$B832–$C5D2`)**:
  - `LOAD_HUD_SPRITE_SHAPE` (`$8D29`) unpacks compressed sprite shapes from `lh` (`$E000`).
  - `HUD_PRINT_STR` (`$C2C4`) & `VIEWPORT_PRINT_STR` (`$C2DB`) print strings (banking `$01=$30` to read `mr` strings under KERNAL), with `HUD_PRINT_SIGNED_DECIMAL` (`$C365`) and `HUD_PRINT_HEADING_DEGREES` (`$C4E3`, multiplies 0..255 by 360/256).
  - `SET_COCKPIT_LAMP_ON/OFF` (`$C482`/`$C485`), `BLINK_COCKPIT_LAMP` (`$C2B1`), `LOAD_COMPASS_GLYPH` (`$C141`), and `DRAW_STEALTH_BAR_METER` (`$C4C6`, 10-cell Color RAM meter at `$DA72–$DA7B`).
- **SID Audio Engine (`sb.asm` `$C5D3–$C76E`, `n.asm` `$7BCF–$7C46`)**:
  - **Voice 1**: Jet engine rumble (`SFX_ENGINE_START` `$C5D3`, `SFX_ENGINE_UPDATE_PITCH` `$C6D0`).
  - **Voice 2**: Explosions, cannon bursts, warning pulses (`SFX_PLAY_PULSE_BEEP` `$C708`, `SFX_PLAY_EXPLOSION` `$C72A`, `SFX_PLAY_CANNON_OR_HIT` `$C732`, `SFX_START_VOICE2` `$7C30`).
  - **Voice 3**: SAM/RWR lock alerts (`SFX_PLAY_SAM_ALERT` `$7BCF`, `SFX_START_VOICE3` `$7C08`, `SFX_SILENCE_VOICE3` `$C766`).
  - Driven at raster-IRQ rate by `SFX_IRQ_TICK` (`$C5F0`).
