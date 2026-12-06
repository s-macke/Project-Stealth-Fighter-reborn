# Verified Gameplay Formulas & Constants

Exact mathematical equations, thresholds, and data formats reversed directly from the C64 *Project: Stealth Fighter* (1987, MicroProse) 6502 binaries (`m.asm`, `sb.asm`, `n.asm`, `mr.asm`, `in.asm`, `ng.asm`, `d3.asm`).

---

## 1. 3D World Sub-Tile Positioning (`w0`–`w4` + `sb.asm` `$AFDB–$B14E`)

Every 4-byte tile placement record `{pass_mask, subtile_index, model_ptr}` uses `subtile_index` (`0..147`) to index the **exact same shared 3D vertex pool** decoded by `extract_3d.decode_world_shared_vertices(w)` (and exported as `"offset_xyz"` in `build/world/theaters.json`).

- **Scale**: **1:1 with 16-bit world coordinates**!
- A tile `(col, row)` is centered at `(col * 2048, row * 2048, 0)` (spanning `[-1024, +1024]` on X and Y).
- An object placed in tile `(col, row)` with `offset_xyz = [dx, dy, dz]` sits at world position:
  ```text
  world_x = col * 2048 + dx
  world_y = row * 2048 + dy
  world_z = dz
  ```
  Verified directly against `j0` target sites (e.g. `w0` tile 17 objects `[0]` `dx=64, dy=-256` and `[2]` `dx=0, dy=+512` match `j0` `site[6]` and `site[8]` to the exact world unit).

---

## 2. Flight Physics, Fuel, Drag & Landing (`m.asm` `$2FDD–$35B6`)

### 2.1 Fuel Consumption (`UPDATE_ENGINE_AND_FUEL` `$2FDD–$3036`)
- `ENGINE_STATE` (`$8145`) ranges `0..35` (`$00..$23`):
  ```text
  if ENGINE_STATE <= 32:  base_burn = ENGINE_STATE >> 2
  elif ENGINE_STATE == 33: base_burn = 9   # Afterburner stage 1
  elif ENGINE_STATE == 34: base_burn = 11  # Afterburner stage 2
  elif ENGINE_STATE == 35: base_burn = 13  # Full afterburner
  ```
- **Fuel leak damage** (`$83FA & $30`): one bit set adds `+3`, both bits (`$30`) add `+6`.
- **Time compression** (`$04FF != 0`): multiplies total burn by `4` (`<< 2`).
- Subtracted from 16-bit `FUEL_LO/HI` (`$63/$64`) each tick; underflow (`FUEL_HI >= $F8`) triggers flameout (`ENGINE_STATE = 0`, `FUEL = 0`).

### 2.2 Target Airspeed & Drag (`UPDATE_DRAG_AND_AIRSPEED` `$3037–$316F`)
```text
thrust_speed  = ENGINE_STATE + (ENGINE_STATE >> 1)        # 1.5 * throttle
gravity_delta = -MATH_SIN_MUL16(sin(PLAYER_PITCH))        # climb slows, dive accelerates
glide_or_alt  = +28 ($1C) if ENGINE_STATE == 0 (unpowered glide) else min(PLAYER_Z_HI, 8)
bay_drag      = 2 * count(non-empty bays in $F002..$F005) # 0..8
fuel_drag     = FUEL_HI >> 5                              # 0..7
total_drag    = bay_drag + fuel_drag + FLAPS($E9: 0/4) + LANDING_GEAR($83F1: 4/8) + BAY_DOORS($83F0: 0/6) + SPEED_BRAKE($8151: max(9, AIRSPEED>>2)) + induced_turn_drag

target_speed  = thrust_speed + gravity_delta + glide_or_alt - total_drag
AIRSPEED     += clamp(target_speed - AIRSPEED, -1, +1)    # slews +/-1 per C64 tick
```
*(Note: Internal altitude `$813D/$8141` (`$0018..$3F20`) is shifted right by 2 (`$338F–$339B`) into `PLAYER_Z` (`$0006..$0FC8` = `6..4040`, ~10 ft/unit).)*

### 2.3 Exact Safe Touchdown Envelope (`CHECK_RUNWAY_LANDING` `$33B5–$34C4`)
Indexed by landing difficulty `Y = $F15A` (`0` = No Crashes, `1` = Easy Landings, `2` = Realistic Landings):
- **`Y == 0` (No Crashes)**: Touchdown always succeeds (`TOUCHDOWN_LEVEL_AIRCRAFT` `$3586`).
- **`Y in {1, 2}` on one of the 12 runways/carriers** (`$3458–$349F`):

| Parameter | Table | Easy (`Y = 1`) | Realistic (`Y = 2`) |
|---|---|---|---|
| Landing Gear deployed | `LANDING_GEAR_STATE` (`$83F1`) | Required (`!= 0`) | Required (`!= 0`) |
| Max Airspeed | `D_35B1[Y]` | `< 25` (`$19`) | `< 19` (`$13`, ~190 kts) |
| Max Descent Rate (`$E2 == $FF`) | `D_35AF[Y]` | `$E1 >= -23` (`$E9`) | `$E1 >= -7` (`$F9`) |
| Pitch Range (`PLAYER_PITCH`, 256=360°) | `D_35A9[Y]..D_35A7[Y]` | `-7..+31` (`-9.8°..+43.6°`) | `-1..+16` (`-1.4°..+22.5°`) |
| Roll Range (`PLAYER_ROLL`, 256=360°) | `D_35AD[Y]..D_35AB[Y]` | `-32..+32` (`±45°`) | `-12..+12` (`±16.9°`) |

- Off the runway, Easy and Realistic first check `TILE_WATER_CRASH_TBL[CURRENT_TILE_ID]` at `$341F–$3425`. A nonzero flag causes a crash. On passable ground, `$342A–$342D` accepts airspeed strictly below 3 on Easy or 5 on Realistic (bytes at `$35A6` and `$35A7`).

---

## 3. Stealth / RCS & Radar/SAM Detection (`m.asm` `$3BD7–$3F57`)

The cockpit meter in `sb` adds 3 for open bay doors (`$83F0`), 3 for extended gear (`$83F1`), and 6 for targeting mode `$88 < 5` (`$B960–$B979`). After the damage, jammer, altitude, and engine modifiers, it caps the sum at 9 and stores the one-based display level in `$C6` (`$B9BD–$B9C5`).

For each active radar/SAM site `X` (`0..$F06B-1`):
1. **Terrain Masking (`$3C5B–$3C80`)**: If site has a mask zone `Y = $F0E6[X] >= 0`, `PLAYER_Z_HI < $F124[Y]`, and `(PLAYER_X_HI, PLAYER_Y_HI)` is inside `[$F104[Y]..$F10C[Y], $F114[Y]..$F11C[Y]]`, player is terrain-masked -> **undetected**.
2. **Maximum Radar Range (`$3C82–$3CEE`)**: Computes 3D distance `$F5` (`MATH_NORM_ABS16_VEC` `$FBAA`). If `$F5 > $F0B3[radar_type]` -> **undetected**.
3. **Log-Domain Radar Return (`$3D1B–$3D6C`)**:
   - Let `RCS_scale = D_3F9E[$C6]` from `[1, 2, 3, 5, 7, 9, 11, 13, 15]` (indexed by stealth meter level `$C6`).
   - Let `range_atten = D_3FA8[$F5]` from `[17, 27, 17, 13, 10, 8, 6, 4, 3, 2, 1, 1, 1, 1, 1]`.
   - Computes `S = (track_gain($E8CC[X]) * (base_RCS + modifiers) * RCS_scale) >> 5` using `LOG2_TABLE` (`$0900`) & `EXP2_TABLE` (`$0A00`/`$0B00`), then multiplies by `range_atten`.
   - If `S >= threshold`: **DETECTED** -> increments lock counter `$E8EA[X]` (clamped at `$F0AD`):
     - `$E8EA[X] >= $F0AE`: radar tracking / RWR alert (`$5C = 1`).
     - `$E8EA[X] >= $F0AF`: **SAM launch** if `$F5 <= $F0C3[sam_type]`, `PLAYER_Z_HI <= $F0CB[sam_type]`, cooldown `$5609 < 0`, and active SAM count `$F20C < $F0A9`.
4. **Friendly Airspace & Interceptor Spawning (`$3EEF–$3F57`)**:
   - Checks `(PLAYER_X_HI, PLAYER_Y_HI)` against the theater's 1–4 friendly airspace boxes (`$F0D5–$F0E5`, extracted in `build/world/mission_configs.json`). Inside any box sets `IN_FRIENDLY_AIRSPACE` (`$03FF = 1`) and suppresses spawns; outside decrements `$5608` and spawns enemy fighters via `FIND_NEAREST_AIRBASE` (`$C7B2`) -> `SPAWN_ENEMY_AIRCRAFT` (`$C76F`).

---

## 4. Weapons, Enemies, Sprites & Cockpit Lamps (`in`, `lh`, `sb`, `d3`)

Extracted deterministically by `tools/extract_missions.py`, `tools/extract_world.py`, and `tools/render_vic.py`:
- **18 Internal-Bay Weapons** (`in` `$4048`, 1-byte header + 18 × 25 B -> `build/world/weapons.json`):
  - Byte `11` (`$F002,X`): bits `7..5` = category (`$80` AAM, `$40` guided AGM/LGB, `$20` unguided bomb/camera/fuel), bits `4..2` = ammo count per bay (`1..4`), bits `1..0` = bay index (`0..3`).
  - Byte `18` (`$F16D,X`): target armor-class vulnerability bitmask (ANDed with `$E996[armor_class]` in `CHECK_GROUND_TARGET_HIT` `$8E3C`).
  - Bytes `19..22` (`$F15C`/`$F164`): 16-bit min and max release altitude (verified in `$8E44–$8E58`).
- **138 Handcrafted MicroProse Missions & 25 Named Airbases** (`br` `$5C00–$9ED3` -> `build/world/missions.json`):
  - `br` `$5F35` (5×23 B): per-region tension eligibility bitmask (`bit 0` Cold War, `bit 1` Limited, `bit 2` Conventional).
  - `br` `$5FB6` (5×23×2 B): `(start_mission_id, count)` mapping each `(region, mission_type 0..22)` into `$609D`.
  - `br` `$609D` (138 × 7 B): `[desc_ptr_lo, desc_ptr_hi, target_entity_id ($CF32), min_fuel ($CFBD), area_id ($8611), takeoff_base_id ($8399), landing_base_id ($8399)]` (`target_slot = target_entity_id - 4` for ground targets `>= 4`, `1..3` for A/A targets).
  - `br` `$8399` (25 × 8 B): named takeoff/landing bases (`CV America, UD70`, `Ragusa Airbase UD15`, `Bahrain base`, `Banak`, `Ramstein`, etc.) with exact 16-bit `(x, y)`, heading byte, and carrier/land flag.
  - `br` `$8611` (67 × 4 B): target/recon area boxes `[x_hi_min, x_hi_max, y_hi_min, y_hi_max]` (`$CF86–$CF89`).
  - `br` `$8752` (5×4 B), `$8767` (5×9×6 B), `$89DF` (5×9×4 B), `$8A94` (16 SAM names), `$8B72` (5×23×4 B default bay loadouts), `$5EEE` (23 B night eligibility), and `$96F2`/`$9721` (23 mission briefing prefix/suffix templates).
- **15 Enemy Aircraft Profiles** (`in` `$4392`, 6 B each: `[radar_range_bucket ($F0B9), aam_range_bucket ($F0C9), patrol_throttle ($F006), corner_throttle ($F007), burner_throttle ($F008), ir_split_bucket ($F0AB)]`, loaded by `in.asm:$3B76–$3BA8`), **9 Enemy AAM Profiles** (`in` `$43FA`, 5 B each, loaded by `in.asm:$3BAB–$3BE7`), **17 Ground SAM/Radar Systems** (`in` `$4436`, 7 B each, see Section 8), & **`ai0`–`ai3`** (289 B each at `$8010–$8130`) -> `build/world/enemies.json`.
  - **AI Profile Selector (`in.asm:$3909–$391A`)**: Loads `ai[enemyQuality + (missionType < 5 ? 1 : 0)]` (`ai0`/`ai1` = horizontal pursuit; `ai2` = vertical yo-yo & loops; `ai3` = Veteran Air-to-Air ace dogfighter).
  - **289-Byte Layout & Full AI Loop (`m.asm:$2B9E–$2F78`, `$3C4D–$3E51`)**:
    - **Last-Known-Position (LKP) Snapshot (`$2B9E–$2BE8`, `$829E–$82B9`)**: Updated only while radar net (`$5C != 0`) or airborne radar detects the player; breaking radar lock via stealth leaves interceptors chasing the stale LKP until they arrive without re-acquisition and drop back to Patrol.
    - `$8010–$804F` (`[0..63]`): Intercept desired **roll** (signed 8-bit, 256 = 360°), indexed by 6-bit aspect `(octEnemy << 3) | octTarget` with bank-lead shifts (`[0x30..0x7F]` -> `+1`, `[0x80..0xD0]` -> `-1`).
    - `$8050–$808F` (`[64..127]`): Intercept desired **pitch** (signed 8-bit; `0` triggers dynamic altitude chase `±2`/`±6`/`±32`, values like `96` trigger Immelmann vertical loops; negative pitch is clamped by ground avoidance `(z - 10) >> 2`).
    - **Dynamic Throttle & Energy (`$2D7B–$2DA4`, `$2F78 -> $3037`)**: Patrol uses `$F006`; Intercept uses `$F007` (cornering) when `|roll| >= $15` (`~29.5°`) and `$F008` (afterburner) when wings level, feeding into the same climb/dive gravity and induced-turn-drag airspeed equation.
    - `$8090–$80B0` (`[128..160]`): 33-entry symmetric **turn-rate table** (`0..21` 10-bit heading units/tick), indexed by `abs(roll ^ $80) >> 2`.
    - `$80B1–$80F0` (`[161..224]`) & `$80F1–$8130` (`[225..288]`): Patrol desired **roll** and **pitch** tables.
    - **Airborne Radar & AAM Firing Gate (`$3C4D–$3E51`)**: Slots `0..2` (fighters + AEW Il-76/Tu-95 search radars) run through the same Stealth RCS lock loop; AAM launch requires dead-ahead nose octant (`$82BC == 0`), vertical cone `|dz| < 256`, range `<= $F0C9`, shared cooldown `$5609` & missile cap `$F0A9`, and selects IR vs. Radar AAM via `$F0AB`.
- **31 Cockpit Warning Lamps** (`ld` `$02CF`/`$03CF` + `sb` `$C525`/`$C546` -> `build/world/math_tables.json` `"cockpit_lamps"`): exact `(row, col)` Color RAM coordinates and C64 lit color index for all 31 annunciators.
- **62 Compressed HUD/Effect Sprites** (`lh` `$E000` -> `build/images/sprites/lh.png`): 62 × 24×21 C64 sprites compressed as `[lead_zeros, copy_bytes, tail_zeros, data...]` (`lead + copy + tail == 63`): HUD lock boxes/reticles (0–6), missile launch plumes (8–22), and explosion/flak/chaff clouds (27–61).
- **F-19 Blueprint Intro (`d3` `$8100`)**: 2D pen-plotter command streams (`$8548`, `$859D`, and pointer table `$81BF`) drawn over `wd` (`$FF` move-to, `$FE` draw-to, `$FC` color/mode, `$FB` offset, `$FA` end).

---

## 5. Post-Mission Scoring, Promotions & Medals (`ng.asm` `$A198–$A97D`)

### 5.1 Mission Score Calculation
Let `X = World Tension` (`0` Cold War, `1` Limited War, `2` Conventional War):
```text
base = primary_pts[X]                               # [125, 100, 100] (if primary complete)
     + secondary_kills($CF33) * [10, 16, 16][X]
     + ground_kills($CF34)    * [10, 24, 24][X]
     - friendly_hits($CF35)   * [45, 40, 40][X]     # clamped >= 0
```
Then `base` is multiplied sequentially by 7 fixed-point factors (each stored as numerator over `8` via `L_A850`):

| Factor | Table | Values (× 1/8) |
|---|---|---|
| Tension (`$CF58`) | `D_A93C` | Cold War `8`, Limited `10`, Conventional `12` |
| Region (`$CF57`) | `D_A937` | Libya `8`, Persian Gulf `10`, North Cape `12`, Central Europe `13` *(Training uses `D_A941`: `1, 2, 2`)* |
| Category (`$CF59`) | `D_A93F` | Air-Air `7`, Strike `9` |
| Enemy Quality (`$CEA8`) | `D_A944` | Green `8`, Regular `10`, Veteran `12` |
| Landing Mode (`$CF5A`) | `D_A947` | No Crashes `8`, Easy `10`, Realistic `12` |
| Outcome (`$CF8C`) | `D_A94A` | Safe Base `8`, Land Rescue `6`, Sea Rescue `4`, Captured `2` |
| Mission Min-Fuel / Distance (`$CFBD`) | `$A240–$A25F` | `<70`: `8`, `70–89`: `9`, `90–114`: `10`, `>=115`: `11` |

After the 7th multiply (`$A25F`), `ng.asm:$A262` executes a **final `>> 3` (`/ 8`) shift** (`JSR L_A85F`) into the internal career/medal score scale (displayed with a trailing `'0'` = `×10`). Note that in Training (`$CF57 == 0`), `D_A941[category]` replaces **both** Region and Category multipliers (`$A1FF–$A21C`).

### 5.2 Career Rank Promotion Rules (`ng.asm` `$A322–$A363`)
A pilot at rank `Y` (`0..5`) is promoted to rank `Y + 1` iff **all four** conditions hold (`mission_score > 0`):

| Target Rank | Min Missions (`D_A94E`) | Min Career Score (`D_A954/$A95A`) | Min Avg Score/Mission (`D_A960`) |
|---|---:|---:|---:|
| `1` — 1st Lieutenant (`r1`) | 2 | 40 | 15 |
| `2` — Captain (`r2`) | 5 | 150 | 20 |
| `3` — Major (`r3`) | 10 | 330 | 23 |
| `4` — Lt. Colonel (`r4`) | 20 | 725 | 26 |
| `5` — Colonel (`r5`) | 40 | 1,600 | 28 |
| `6` — Brigadier General (`r6`) | 99 | 2,200 | 22 |

### 5.3 Medal Award Thresholds (`ng.asm` `$A7F4–$A84F`)
Checked highest-to-lowest against single-mission score (`$CF53/$CF54`); holding `n` (`0..8`) prior copies scales the threshold by `base + floor(n * base * 9 / 8)`:

| Medal ID | Award | Overlay | Base Score (`D_A846`) | Repeatable? |
|---:|---|---|---:|---|
| `4` | Congressional Medal of Honor | `l4` | 220 | Once only (`n == 0`) |
| `3` | Distinguished Flying Cross | `l3` | 165 | Up to 9× (oak-leaf) |
| `2` | Silver Star | `l2` | 115 | Up to 9× |
| `1` | Bronze Star | `l1` | 70 | Up to 9× |
| `0` | Airman's Medal | `l0` | 30 | Up to 9× |

### 5.4 Rescue/Capture Zones, Death Causes & Debriefing Text (`ng.asm` `$A9A2–$BC88`)
Extracted deterministically into `build/world/debrief_data.json` by `tools/extract_missions.py`:
- **`NG_CLASSIFY_LANDING_ZONE` (`$BABC–$BB10`, pointer table `D_BB07` `$B9B8–$BB10`)**: 51 `0x00`-terminated 5-byte rectangles `[x_hi_min, x_hi_max, y_hi_min, y_hi_max, outcome_code]` across regions `0..4` (`8, 8, 14, 10, 11` rects). Default `OUTCOME_CODE = 3` (Captured/POW); first matching rect with `x_hi_min <= x_hi < x_hi_max && y_hi_min <= y_hi < y_hi_max` sets `OUTCOME_CODE` (`1` or `2` = Friendly Land/Sea SAR Rescue).
- **Death Causes (`D_BC7E`, `PILOT_STATUS 1..5`, shown on `DH`)**: `1` zero-altitude impact, `2` main fuel tank exhausted, `3` destroyed by enemy missiles before ejecting, `4` crashed onto runway, `5` failed ejection.
- **Narratives, Citations & Officers' Club**: 17 press narrative templates (`$A9A2–$ADB7`), 5 medal citations (`$AE3F–$AF67`), 6 promotion citations + unchanged rank (`$AFEF–$B0AD`), and all 24 Officers' Club banter entries (`general` `$B121`, `retire_99` `$B1AD`, 6 `celebration` `bq_1`, 9 `routine` `bq_2` split by Green/Regular vs Veteran, and 7 `somber` `bq_0` at `$B89B`).

---

## 6. 3-Voice SID Audio Specification (`sb.asm` `$C5D3–$C76E`, `n.asm` `$7BCF–$7C46`)

For Web Audio synthesis in the browser port:
- **Voice 1 — Jet Engine (`$D400–$D406`)**: Sawtooth (`$21`/`$20`) turbine spool-up/down sweep, transitioning to **pure SID noise (`$81`)** (`$C67B`) with global volume scaled via `SID_MODVOL = $74 + (ENGINE_STATE >> 2)` and noise clock stepping with `AIRSPEED` (no SID filter routing; `SID_RESFILT=$F0`).
- **Voice 2 — Weapons, Explosions & Touchdown (`$D407–$D40D`)**:
  - 20mm Vulcan cannon (`$C708`): 14.7 Hz narrow pulse wave (`$41`, `PWHI=$01`, `FREQ=$00F2`, `AD=$41`, `SR=$F2`, 30 frames).
  - Explosion rumble (`$7C22`): deep low-clocked SID noise (`$81`, `FREQ=$0202`, `AD=$32`, `SR=$FA`, 24 frames).
  - Bomb / weapon drop (`$C72A`): triangle wave (`$11`, `AD=$32`, `SR=$32`), 40-frame oscillating downward sweep.
  - Missile launch (`$7C16`): SID noise (`$81`), 24-frame alternating high/low pitch sweep.
  - Touchdown tire screech (`$C732`): triangle + ringmod (`$15`), 17-frame alternating high chirp (`$AF`).
- **Voice 3 — RWR / SAM Lock Tones & Cockpit Pings (`$D40E–$D414`)**:
  - `SFX_PLAY_SAM_ALERT` (`$7BCF`): 4 single-pitch sawtooth pulses (`$21`, `FREQHI=$86` ~2050 Hz, 14-frame duty).
  - Radar lock (`$7BEC`): sustained 96-frame sawtooth (`$21`, `FREQHI=$37` ~858 Hz).
  - Low/High cockpit pings (`$7BF9`/`$7BFD`): soft triangle wave (`$11`, `FREQHI=$20`/`$60`).
- **Title Music (`ms` `$0800–$080C`)**: Standard 50/60 Hz IRQ-driven SID player (`SID_INIT` `$0800`, `SID_PLAY` `$0803`, `SID_SILENCE` `$080C`).

### Ground-system selection in the Web port

The four system IDs prepared by `br:$5E41–$5E4F` index seven-byte rows at `in:$4436` (header at `$4435`). The loader at `$3BFD–$3C3A` copies all seven bytes. The third byte (`record[2]`) reaches the projectile motion calculation through `mr:$F3B9–$F3BC` and `$F603` at 1 world unit per C64 tick (`~7 Hz`), and `record[4]` gives flight lifetime in C64 ticks; the Web port scales SAM speed by `C64_TICKS_PER_SEC` (`7`) and TTL by `record[4] / 7`. The theater entity list at `in:$4219` starts with a count and three aircraft IDs. Ground IDs follow, offset by four from target slots. Each corresponding byte at `$42B5` selects one of the four mission systems with its low three bits (`in:$3B48–$3B61`). A zero selector supplies no launcher.
