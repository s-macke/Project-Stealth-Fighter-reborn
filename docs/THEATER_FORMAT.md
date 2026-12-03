# Theater World Maps, Placement Tables & Math Lookup Tables

Verified binary specifications for the 5 theater datasets (`w0`–`w4`, `j0`–`j4`, `f0`–`f4`, `m0`–`m4`) and the flight-simulator math/constant lookup tables (`lt`, `mt`, `ld`) in C64 *Project: Stealth Fighter* (1987, MicroProse).

All formats below are verified directly against the 6502 code in `disasm/m.asm`, `disasm/sb.asm`, `disasm/i.asm`, and `disasm/mr.asm`, and are extracted reproducibly by `tools/extract_world.py`.

| Region ID | Theater | Files |
|---:|---|---|
| `0` | Libya (Training) | `w0`, `j0`, `f0`, `m0` |
| `1` | Libya | `w1`, `j1`, `f1`, `m1` |
| `2` | Persian Gulf | `w2`, `j2`, `f2`, `m2` |
| `3` | North Cape | `w3`, `j3`, `f3`, `m3` |
| `4` | Central Europe | `w4`, `j4`, `f4`, `m4` |

---

## 1. World Coordinate System

- **World coordinates** are unsigned 16-bit `(X, Y)` in `$0000..$FFFF`:
  - `X`: West (`$0000`) to East (`$FFFF`).
  - `Y`: South (`$0000`) to North (`$FFFF`).
- The world is divided into a **32×32 grid** of tiles, each **2048×2048** (`$0800`) world units.
- Tile `(col, row)` is **centered** at `(col * $0800, row * $0800)`:
  ```text
  col = ((X + $0400) >> 11) & 31   # 0 = West,  31 = East
  row = ((Y + $0400) >> 11) & 31   # 0 = South, 31 = North
  ```
- Memory address of cell `(col, row)` in `WORLD_TILEMAP`: `$1600 + row * 32 + col`.

---

## 2. `w0`–`w4` — World Tilemap, Destruction Mask & Placement Tables (`$1200–$2582`)

Each `w0`–`w4` file is RLE-compressed (4,655–4,995 bytes unpacked) and loaded at `$1200`:

| Runtime Range | Offset | Size | Symbol / Contents |
|---|---|---|---|
| `$1200–$15FF` | `+$0000` | 1024 B | `WORLD_ALIVE_MASK`: 32×32 per-cell destruction/alive bitmask (`$F8`/`$FA`/`$FE`/`$00`) |
| `$1600–$19FF` | `+$0400` | 1024 B | `WORLD_TILEMAP`: 32×32 grid of tile IDs (`0..35`; `$04` = open water, `$05` = open land) |
| `$1A00` | `+$0800` | 1 B | Padding (`$00`) |
| `$1A01–$1A24` | `+$0801` | 36 B | `TILE_P2_PTR_LO[36]`: Pass 2 placement list pointer LO |
| `$1A25–$1A48` | `+$0825` | 36 B | `TILE_P2_PTR_HI[36]`: Pass 2 placement list pointer HI |
| `$1A49–$1A6C` | `+$0849` | 36 B | `TILE_P1_PTR_LO[36]`: Pass 1 placement list pointer LO |
| `$1A6D–$1A90` | `+$086D` | 36 B | `TILE_P1_PTR_HI[36]`: Pass 1 placement list pointer HI |
| `$1A91–$1AB4` | `+$0891` | 36 B | `TILE_P2_COUNT[36]`: Number of 4-byte records in Pass 2 for tile `0..35` |
| `$1AB5–$1AD8` | `+$08B5` | 36 B | `TILE_P1_COUNT[36]`: Number of 4-byte records in Pass 1 for tile `0..35` |
| `$1AD9–$1AE7` | `+$08D9` | 15 B | `DESTROYED_MODEL_LO[15]`: Crater/rubble 3D model pointer LO by target type (`0..14`) |
| `$1AE8–$1AF6` | `+$08E8` | 15 B | `DESTROYED_MODEL_HI[15]`: Crater/rubble 3D model pointer HI by target type (`0..14`) |
| `$1AF7–$1E71` | `+$08F7` | 891 B | Shared 3D basis & vertex index tables (see `docs/3D_MODELS.md`) |
| `$1E72–$243E` | `+$0C72` | var. | 3D world object definitions (see `docs/3D_MODELS.md`) |
| `$243F–end` | var. | var. | Concatenated 4-byte tile placement records referenced by `TILE_P1_PTR` / `TILE_P2_PTR` |

### 2.1 Two-Pass Rendering & 4-Byte Placement Records (`sb.asm` `$9984–$99F4`, `$A07D–$A0C4`)

For every visible tile around the camera, `sb.asm` runs two passes via `RENDER_WORLD_TILES_PASS` (`$95F3`) by self-modifying `$964B/$9655/$965A`:
- **Pass 1 (`$9A = 0`)**: Uses `TILE_P1_COUNT` (`$1AB5`) and `TILE_P1_PTR` (`$1A49`/`$1A6D`) — coastline/terrain features, buildings, SAMs, ships, hills.
- **Pass 2 (`$9A = 1`)**: Uses `TILE_P2_COUNT` (`$1A91`) and `TILE_P2_PTR` (`$1A01`/`$1A25`) — overlay/secondary ground features.

Each placement record is **4 bytes**:
```text
Byte 0: pass_mask      (ANDed with active LOD/pass bitmask at $A082; e.g. $06 or $02)
Byte 1: subtile_index  (0..147 index into w0-w4's shared 3D vertex pool -> exact 1:1 [dx, dy, dz] world units relative to tile center!)
Byte 2: model_ptr_lo   (absolute 16-bit pointer into w0-w4 3D models at $1E72-$243E)
Byte 3: model_ptr_hi
```

### 2.2 Per-Cell Destruction Bitmask (`$1200–$15FF`)

Before rendering each object in a tile (`$A0A4–$A0B8`), `sb.asm` shifts bit 7 of the tile's `WORLD_ALIVE_MASK` byte (`$1200 + cell`) into Carry via `SEC; ROL $EB`:
- **Carry = 1**: Object is intact — render the 3D model at `(model_ptr_lo, model_ptr_hi)`.
- **Carry = 0**: Object is destroyed — look up `type = model_hdr >> 3` (`0..14`) and substitute the crater/rubble model from `DESTROYED_MODEL_LO/HI[type]` (`$1AD9`/`$1AE8`).

When a ground target is hit, `MARK_TILE_OBJECT_DESTROYED` (`$8F67`) clears bit `7 - TARGET_MASK_BIT_IDX[slot]` in `($8315/$833D) - $0400` using mask table `$8F90 = [$7F, $BF, $DF, $EF, $F7]`.

---

## 3. `j0`–`j4` — Live Theater Entities, Targets, Runways & Tile Flags (`$8131–$8502`)

Every `j0`–`j4` file unpacks to **978 bytes (`$03D2`)** and loads directly at `$8131–$8502` (immediately before `sb` at `$8503`). It initializes both dynamic aircraft arrays (`slots 0..3`, where **slot 3 = Player F-19**) and static theater data:

| Runtime Range | Offset | Size | Symbol / Contents |
|---|---|---|---|
| `$8131–$8139` | `+$000` | 9 B | `CAM_X/Y/Z` (16-bit) & `CAM_YAW/PITCH/ROLL` |
| `$8156–$8159` | `+$025` | 4 B | Dynamic slots 0..3 `X_LO` (`$8159` = `PLAYER_X_LO`) |
| `$815A–$8181` | `+$029` | 40 B | `TARGET_X_LO[40]` — 40 destructible ground sites' X low byte |
| `$8182–$8185` | `+$051` | 4 B | Dynamic slots 0..3 `X_HI` (`$8185` = `PLAYER_X_HI`) |
| `$8186–$81AD` | `+$055` | 40 B | `TARGET_X_HI[40]` |
| `$81AE–$81B1` | `+$07D` | 4 B | Dynamic slots 0..3 `Y_LO` (`$81B1` = `PLAYER_Y_LO`) |
| `$81B2–$81D9` | `+$081` | 40 B | `TARGET_Y_LO[40]` |
| `$81DA–$81DD` | `+$0A9` | 4 B | Dynamic slots 0..3 `Y_HI` (`$81DD` = `PLAYER_Y_HI`) |
| `$81DE–$8205` | `+$0AD` | 40 B | `TARGET_Y_HI[40]` |
| `$8206–$825D` | `+$0D5` | 88 B | Dynamic + static `Z_LO` (`$8209` = `PLAYER_Z_LO`) & `Z_HI` (`$8235` = `PLAYER_Z_HI`) |
| `$825E–$8271` | `+$12D` | 20 B | Dynamic `HDG_LO/HI`, `PITCH`, `ROLL`, `ENEMY_ACTIVE_FLAGS` (`$826E`) |
| `$8272–$8299` | `+$141` | 40 B | `TARGET_STATUS[40]`: bit 7 = alive, bit 6 = hostile/scoring bucket, bits 0–5 = group ID |
| `$82C0–$82E7` | `+$18F` | 40 B | `TARGET_TYPE_FLAGS[40]`: bits 5–3 (`>>3`) = hitbox class (`0..7`), bits 2–0 (`&7`) = weapon armor class |
| `$82E8–$830F` | `+$1B7` | 40 B | `TARGET_SCORE_LINK[40]`: target score / mission link value |
| `$8314` | `+$1E3` | 1 B | `NUM_TARGETS_MINUS1` (`39` -> 40 sites) |
| `$8315–$833C` | `+$1E4` | 40 B | `TARGET_TILE_PTR_LO[40]`: pointer LO into `WORLD_TILEMAP` (`$1600–$19FF`) |
| `$833D–$8364` | `+$20C` | 40 B | `TARGET_TILE_PTR_HI[40]`: pointer HI (subtract `$04` for `WORLD_ALIVE_MASK`) |
| `$8365–$838C` | `+$234` | 40 B | `TARGET_MASK_BIT_IDX[40]`: bit index (`0..4`) cleared on destruction |
| `$838D–$8394` | `+$25C` | 8 B | `TARGET_HITBOX_X[8]`: X half-width for hitbox classes 0..7 (`$40,$40,$28,$20,$10,$40,$20,$00`) |
| `$8395–$839C` | `+$264` | 8 B | `TARGET_HITBOX_Y[8]`: Y half-height for hitbox classes 0..7 (`$FF,$40,$28,$20,$18,$80,$80,$00`) |
| `$83A1–$83AC` | `+$270` | 12 B | `RUNWAY_FLAGS[12]`: bit 7 (`$80`) = aircraft carrier deck, bits 1–0 (`&3`) = size class (`0..3`) |
| `$83AD–$83C4` | `+$27C` | 24 B | `RUNWAY_COORD_LO`: `[0..11]` = Runway X_LO, `[12..23]` = Runway Y_LO |
| `$83C5–$83DC` | `+$294` | 24 B | `RUNWAY_COORD_HI`: `[0..11]` = Runway X_HI, `[12..23]` = Runway Y_HI |
| `$83DD–$83E4` | `+$2AC` | 8 B | `RUNWAY_HALF_SIZES`: `[0..3]` = half-width X (`$28,$20,$10,$00`), `[4..7]` = half-length Y (`$38,$40,$FF,$00`) |
| `$83E5–$83FD` | `+$2B4` | 25 B | Flight UI/control flags (`JOY_X/Y_LATCH`, `ACTIVE_WEAPON`, `CANNON_AMMO`, `SPEED_BRAKE`, `FLAPS`, `PAUSE`, `$83FC` current tile ID) |
| `$83FE–$84C0` | `+$2CD` | 195 B | 15 `$0D`-terminated 13-char Target Type Names (`NONE ACQUIRED`, `RUNWAY`, `TOWER`, `SAM RADAR`, ...) |
| `$84C1–$84CF` | `+$390` | 15 B | `TARGET_NAME_PTR_LO[15]` |
| `$84D0–$84DE` | `+$39F` | 15 B | `TARGET_NAME_PTR_HI[15]` |
| `$84DF–$8502` | `+$3AE` | 36 B | `TILE_WATER_CRASH_TBL[36]`: `1` = water/unlandable (off-runway touchdown crashes in `CHECK_RUNWAY_LANDING` `$3422`), `0` = flat land |

---

## 4. `f0`–`f4` — HUD Font & 2×2 Multicolor MFD Tactical Map Tiles (`$5800–$5FFF`)

Each `f0`–`f4` file unpacks to **2048 bytes (`$0800`)** and is copied by `s` (`$0A11–$0A21`) to `$5800–$5FFF`:
- **`$5800–$5B7F` (896 B, 112 chars)**: HUD/MFD font & icon glyphs.
- **`$5B80–$5FFF` (1152 B, 144 chars = 36 tiles × 4 chars)**: 2×2 C64 multicolor bitmap tiles drawn onto the Left MFD tactical map by `mr.asm` (`$FDE9–$FF37`):
  - Tile `tid` (`0..35`) starts at `$5B80 + tid * 32`:
    - Char 0 (`+0`): top-left (NW) 4×8 fat pixels (`8×8` square pixels)
    - Char 1 (`+8`): top-right (NE)
    - Char 2 (`+16`): bottom-left (SW)
    - Char 3 (`+24`): bottom-right (SE)
  - 2-bit multicolor codes (`cp` left MFD screen RAM `$68`, color RAM `$09`):
    - `00` = Black (runways, target markers, roads)
    - `01` = Blue (water — tile `$04` is all `$55`)
    - `10` = Land (orange/tan in desert theaters, green in Europe/North Cape — tile `$05` is all `$AA`)
    - `11` = Terrain features (mountains, hills, borders)

---

## 5. Math & Constant Lookup Tables (`lt`, `mt`, `ld`)

### 5.1 `lt` — Logarithm & Antilogarithm Tables (768 B: loaded at `$4000`, relocated to `$0900–$0BFF`)

Loaded by `s` at `$4000`, then copied by `SIM_INIT` (`i.asm` `$4B58–$4B6F`) over the dead `s` loader at **`$0900–$0BFF`** before the 3D viewport bitmaps claim `$4000–$5FFF`. Used throughout `m.asm`, `sb.asm`, and `mr.asm` for fast 6502 multiplication (`exp2(log2(x) + log2(y))`) and perspective division (`exp2(log2(y) - log2(x))`).

| Runtime Address | Size | Symbol | Exact Formula (verified `max_err = 0`) |
|---|---|---|---|
| `$0900–$09FF` | 256 B | `LOG2_TABLE` | `log2[0] = 0`; `log2[x] = min(255, round(32 * log2(x)))` for `x = 1..255` |
| `$0A00–$0AFF` | 256 B | `EXP2_TABLE_LO` | Low byte of `round(256 * 2^(x / 32))` for `x = 0..255` |
| `$0B00–$0BFF` | 256 B | `EXP2_TABLE_HI` | High byte of `round(256 * 2^(x / 32))` for `x = 0..255` |

### 5.2 `mt` — Trigonometry, Throttle & LOD Tables (496 B at `$7608–$77F7`)

| Runtime Address | Size | Symbol | Exact Formula / Verified Role |
|---|---|---|---|
| `$7608–$7687` | 128 B | `ATAN_TABLE` | Octant `atan2` table (`MATH_ATAN2_OCTANT` `$3B66`): indexed by floating-point `Y = (e << 4) | m` (`0..127`), values `64..128` (`45°..90°` in 512-unit circle before final `ROR`) |
| `$7688–$7787` | 256 B | `ABS_SIN_TABLE` | `round(255 * |sin(i * 2π / 256)|)` (`max_err = 0`); sign taken from angle bit 7 (`MATH_SIN_MUL16` `$38CB`, `MATH_COS_MUL16` `$38C2`) |
| `$7788–$77C7` | 64 B | `TAN_TABLE` | `i = 0..31`: `round(256 * tan(i * 2π / 256))`; `i = 32..63`: `round(tan(i * 2π / 256))` (`max_err = 0`, `MATH_TAN_MUL16` `$3897`) |
| `$77C8–$77E5` | 30 B | `THROTTLE_SPR_Y_TBL` | Descending VIC sprite Y positions `$ED` down to `$D0` for throttle indicator |
| `$77E6–$77F5` | 16 B | `LOD_THRESHOLDS` | 3 sets of 5 bit-shifted distance thresholds (`12..192`, `8..128`, `4..64`) + `$40` read by `sb.asm` `$98A6–$98CF` |
| `$77F6–$77F7` | 2 B | *(runtime flags)* | Writable flight/runway state flags (`m.asm` `$2DE8`, `$3444`, `$34B0`) |

### 5.3 `ld` — 3D Grid Scratch Pages & Constant Tail Tables (1536 B: loaded at `$6000`, relocated to `$0200–$07FF`)

Copied by `SIM_INIT` (`i.asm` `$4B72–$4B86`) to `$0200–$07FF`. The first ~207 bytes of each page hold zero-initialized runtime transformed 3D tile-grid coordinates (`X_LO/HI`, `Y_LO/HI`, `Z_LO/HI` read by `sb.asm` `$9682` and `$A0C4`), while the page tails hold constant tables:
- `$02CF–$02ED` / `$03CF–$03ED`: Cockpit warning lamp cell counts & lit colors (`DRAW_COCKPIT_LAMP` `$C48A`).
- `$02F0–$02FF`: C64 multicolor 2-bit pixel masks (`01,04,10,40` / `02,08,20,80` / `03,0C,30,C0`).
- `$03F4–$03FB` / `$04F7–$04FE`: Multicolor (`FC,F3,CF,3F`) and hi-res (`FE..7F`) bit-clear masks.
- `$06EF–$06F7`: 3-pass world-tile render masks, tile start offsets, and loop counts (`sb.asm` `$998A–$999C`).
