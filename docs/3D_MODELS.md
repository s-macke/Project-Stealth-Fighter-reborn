# 3D Enemy Aircraft Model Format (`za`–`zm`)

Complete binary specification for the 13 enemy aircraft wireframe models in `data/extract/za`–`data/extract/zm`, verified directly against the C64 flight simulator renderer ([`disasm/sb.asm`](../disasm/sb.asm) `$B1E0–$B31F`), the mission loader ([`disasm/st.asm`](../disasm/st.asm) `$8960–$898A`), and the briefing aircraft table ([`disasm/br.asm`](../disasm/br.asm) `$8935`).

---

## 1. Aircraft Catalog & Load Slots

Each mission loads **two** enemy aircraft models via `st` (`$897B`, `$8982`):
- **Slot 1 (`$7240`, coordinate page `$7300`)**: Heavy / patrol / AEW / transport aircraft (`za`–`ze`). Mission aircraft IDs `< 2` (e.g. `Tu-95D`) clamp to `2` (`za`).
- **Slot 2 (`$7040`, coordinate page `$7100`)**: Fighters & interceptors (`zf`–`zm`).

Filename mapping in `st` (`$8964`/`$896C`): `chr(aircraft_id + $3F)` → `'A'`..`'M'`.

| File | ID | Slot Base | Coord Page | Aircraft | LOD 0 (Far) | LOD 1 (Close) | Notes |
| :--- | :-: | :---: | :---: | :--- | :---: | :---: | :--- |
| `za` | 2 | `$7240` | `$7300` | **Tu-95D/H Bear** | 11v / 12e | 29v / 41e | Also used for IDs 0–1 (`Tu-95D`) |
| `zb` | 3 | `$7240` | `$7300` | **Il-76 Mainstay** | 11v / 12e | 31v / 35e | Dorsal AWACS rotodome + T-tail |
| `zc` | 4 | `$7240` | `$7300` | **An-72 Coaler** | 11v / 12e | 31v / 38e | Over-wing engines + T-tail |
| `zd` | 5 | `$7240` | `$7300` | **P-3 Orion** | 11v / 12e | 26v / 32e | Straight-wing turboprop |
| `ze` | 6 | `$7240` | `$7300` | **C-130 Hercules** | 11v / 12e | 26v / 32e | High-wing transport |
| `zf` | 7 | `$7040` | `$7100` | **MiG-23 Flogger** | 9v / 9e | 26v / 34e | Single tail |
| `zg` | 8 | `$7040` | `$7100` | **MiG-25 Foxbat** | 9v / 9e | 33v / 34e | Twin tail; byte-identical to `zi` |
| `zh` | 9 | `$7040` | `$7100` | **MiG-29 Fulcrum** | 9v / 9e | 29v / 30e | Twin tail; byte-identical to `zj` |
| `zi` | 10 | `$7040` | `$7100` | **MiG-31 Foxhound** | 9v / 9e | 33v / 34e | Byte-identical to `zg` |
| `zj` | 11 | `$7040` | `$7100` | **Su-27 Flanker** | 9v / 9e | 29v / 30e | Byte-identical to `zh` |
| `zk` | 12 | `$7040` | `$7100` | **Yak-38 Forger** | 9v / 9e | 28v / 36e | VTOL fighter |
| `zl` | 13 | `$7040` | `$7100` | **F-4E Phantom II** | 9v / 9e | 30v / 42e | Iran (Persian Gulf) |
| `zm` | 14 | `$7040` | `$7100` | **F-5E Tiger II** | 9v / 9e | 28v / 36e | Iran (Persian Gulf) |

---

## 2. Binary Layout (PRG Payload, 2-Byte Dummy `$2000` Header Stripped)

All absolute addresses inside each file are pre-relocated for `BASE` (`$7240` for `za`–`ze`, `$7040` for `zf`–`zm`), with vertex arrays placed in `COORD_PAGE = (BASE & $FF00) + $0100` (`$7300` or `$7100`).

### 2.1 20-Byte LOD Dispatch Table (`BASE+$000 .. BASE+$013`)

Indexed by LOD slot `k = 0..3` (`sb` at `$B1F4`, `$B241`, `$B272`):
- `k = 0, 1`: Distant/point sentinel entries (`edge_ptr = $FFFF`, `$0102`, `edge_len = 0`, `coord_ptr = $0000`).
- `k = 2`: **LOD 0 (Far)** low-detail wireframe.
- `k = 3`: **LOD 1 (Close)** high-detail wireframe.

| Offset | Size | Field |
| :--- | :-: | :--- |
| `+$000..+$003` | 4 B | `edge_block_ptr_lo[0..3]` |
| `+$004..+$007` | 4 B | `edge_block_ptr_hi[0..3]` |
| `+$008..+$00B` | 4 B | `edge_block_len[0..3]` (total byte size of the edge block) |
| `+$00C..+$00F` | 4 B | `coord_desc_ptr_lo[0..3]` |
| `+$010..+$013` | 4 B | `coord_desc_ptr_hi[0..3]` |

### 2.2 7-Byte Coordinate Descriptors (`BASE+$014` for LOD 0, `BASE+$01B` for LOD 1)

Read by `sb` at `$B284..$B2AC` to patch self-modifying `LDA $xx00,Y` instructions:

| Offset | Field | Meaning |
| :-: | :--- | :--- |
| `+0` | `nv_minus_1` | Number of vertices minus 1 (`N = nv_minus_1 + 1`) |
| `+1` | `x_lo_off` | Low byte of `X_lo[0..N-1]` address in `COORD_PAGE` |
| `+2` | `x_hi_off` | Low byte of `X_hi[0..N-1]` address in `COORD_PAGE` |
| `+3` | `y_lo_off` | Low byte of `Y_lo[0..N-1]` address in `COORD_PAGE` |
| `+4` | `y_hi_off` | Low byte of `Y_hi[0..N-1]` address in `COORD_PAGE` |
| `+5` | `z_lo_off` | Low byte of `Z_lo[0..N-1]` address in `COORD_PAGE` |
| `+6` | `z_hi_off` | Low byte of `Z_hi[0..N-1]` address in `COORD_PAGE` |

### 2.3 Edge & Vertex-Remap Block (`edge_block_ptr`, length `edge_block_len`)

| Offset | Size | Field | Meaning |
| :--- | :--- | :--- | :--- |
| `+0` | 1 B | `nv_minus_1` | Vertex count minus 1 (matches coordinate descriptor) |
| `+1 .. +N` | `N` B | `remap[0..N-1]` | Zeroed on disk; filled at runtime (`sb` `$B267`) with global projected vertex pool indices (`$94 + pool_off + i`) |
| `+(N+1)` | 1 B | `prim_type` | Always `$02` (wireframe line-segment list) |
| `+(N+2)` | 1 B | `ne_minus_1` | Number of line segments minus 1 (`E = ne_minus_1 + 1`) |
| `+(N+3) ..` | `2*E` B | `edges[0..E-1]` | Pairs of local vertex indices `(v0, v1)`, each `0 <= v < N` |

### 2.4 Vertex Coordinate Arrays (`COORD_PAGE`, `$7300` or `$7100`)

Vertices are stored in **Structure-of-Arrays (SoA)** layout as signed 16-bit two's-complement integers (`(hi << 8) | lo`), with LOD 0 and LOD 1 packed back-to-back inside the 256-byte page `COORD_PAGE`:

- **`X`**: Lateral axis (`+X` = starboard / right wing, `-X` = port / left wing)
- **`Y`**: Longitudinal axis (`+Y` = forward / nose, `-Y` = aft / tail)
- **`Z`**: Vertical axis (`+Z` = dorsal / up toward tail fin, `-Z` = ventral / down)

---

## 3. Extracted Outputs

Generated deterministically via [`tools/extract_3d.py`](../tools/extract_3d.py):

```bash
python3 tools/extract_3d.py --all --out build/models --render build/images/models
```

- [`build/models/aircraft.json`](../build/models/aircraft.json) — Complete JSON export of all 13 aircraft (both LOD 0 and LOD 1).
- `build/models/obj/*.obj` — 26 Wavefront OBJ wireframe files (`*_lod0.obj` and `*_lod1.obj`).
- `build/images/models/*.png` — 13 multi-view wireframe sheets (`ISO 3/4`, `TOP`, `SIDE`, `LOD 0`) plus [`all_aircraft.png`](../build/images/models/all_aircraft.png).

---

## 4. Theater Ground, Airport, Ship & Landscape 3D Models (`w0`–`w4`)

All non-aircraft 3D objects — **airfields (runways & control towers), SAM radars/launchers/AFVs, depots, oil wells & terminals, HQ bunkers, sub pens, OTH radars, aircraft carriers, destroyers, missile boats, cities, roads, coastlines, and 3D mountains** — live inside the 5 RLE-compressed theater files **`w0`–`w4`**, unpacked at runtime to **`$1200`** (`w1` ends at `$2583`, immediately before `m`).

Verified against [`disasm/sb.asm`](../disasm/sb.asm) (`$AE64–$B1DE` vertex pool, `$A34E–$A39D` primitive stream) and [`disasm/i.asm`](../disasm/i.asm) (`$4800–$4B3D` theater table init).

### 4.1 Shared Axis-Aligned Vertex Pool (`$1AF7–$1E71` in `w0`)

To render dozens of ground objects at playable framerates on a 1 MHz 6502, MicroProse pre-rotates a **single shared vertex pool** (`126–148` vertices per theater) once per frame using three compact basis-scalar arrays:

1. **Basis Coordinate Arrays (`$1AF7–$1CEE`)** — signed 16-bit `(lo, hi)` basis scalars:
   - `X_basis`: `X_lo` at `$1AF7`, `X_hi` at `$1B50` (89-byte stride; slots `0..2` are world tile steps `-2048, 0, +2048`)
   - `Y_basis`: `Y_lo` at `$1BA9`, `Y_hi` at `$1C05` (92-byte stride; slots `0..2` are `0, +2048, -2048`)
   - `Z_basis`: `Z_lo` at `$1C61`, `Z_hi` at `$1CA8` (71-byte stride; vertical elevations, up to `576` for the Central Europe mountains)
2. **Base Vertices (`$00 .. nv_base - 1`)**:
   - `V[i] = (X_basis[mem[$1CEF + i]], Y_basis[mem[$1D52 + i]], Z_basis[mem[$1DB5 + i]])`
3. **8 Negated Vertices (`$1E18..$1E1F`)**:
   - `V[nv_base + k] = -V[mem[$1E18 + k]]` for `k = 0..7`
4. **Power-of-2 Scaled Vertices (`$1E20 .. $1E20 + 2 * n_shift - 1`)**:
   - `V[nv_base + 8 + k] = V[mem[$1E20 + k]] >> mem[$1E20 + n_shift + k]`
   - Vertex `nv_base + 8` (`$67` in `w0`/`w1`, `$5D` in `w2`, `$6B` in `w3`, `$59` in `w4`) is always the local origin `(0, 0, 0)`.
   - **Important (`w4` unplaced block):** The exact per-theater counts `(nv_base - 1, n_neg - 1, n_shift - 1)` are **not** inferred from `min(obj_ptrs) - $1E20` (because `w4` places an unplaced 46-byte object block at `$1E6A–$1E97` immediately after its 74-byte shift table). Instead, `in` (`$4013`, 5 theaters × 8 bytes, bytes `+4/+5/+6`, patched into `sb` by `i.asm:$4A97–$4B3A`) supplies the authoritative counts:
     - Libya Training (`w0`) & Libya (`w1`): `nv_base=95, n_neg=8, n_shift=41` (144 vertices)
     - Persian Gulf (`w2`): `nv_base=85, n_neg=8, n_shift=48` (141 vertices)
     - North Cape (`w3`): `nv_base=99, n_neg=8, n_shift=41` (148 vertices)
     - Central Europe (`w4`): `nv_base=81, n_neg=8, n_shift=37` (126 vertices)

### 4.2 Ground Object Records & Primitive Stream

Each 3D object record (referenced by the 4-byte world placement table at the tail of `w0`–`w4`) has:

- **9-byte Header**: `[hdr_byte] [lod0_ptr] [lod1_ptr] [lod2_ptr] [lod3_ptr]` (16-bit LE pointers into `$1200+`)
  - The four slots preserve their order even when pointers repeat. At `sb:$A1C7–$A1DC`, high byte `$00` skips drawing, `$01` projects the placement origin as a single point in the low byte’s draw color (`$A281–$A2DE`), and higher bytes address a mesh. The JSON export keeps these slots in `lod_slots` and stores each distinct mesh once in `lods`.
  - The normal distance comparison at `sb:$A176–$A1C7` uses the high byte of absolute camera depth plus one quarter of the summed absolute horizontal and vertical camera offsets. It compares against three thresholds at `$EBD0/$EBE0/$EBF0` in `cd`, indexed by the high byte of player altitude. C64 draw-distance mode uses this comparison with the Web camera coordinates.
  - The C64 also forces slot four for tile groups marked with bit 7 in the heading-dependent traversal table (`sb:$95AB`, `$95FF–$9612`, `$A103–$A109`). Its group origins shift with camera orientation and elevation (`$A640–$A6B0`), and a group can visit multiple tiles (`$962D–$967B`). The Web port scans a player-centered 3×3 window and uses the distance comparison for every visible placement. Reproducing the override requires matching each placement to its original traversal group.
  - `target_idx = hdr_byte >> 3`: `0` = scenery/landscape (roads, coastlines, cities, mountains); `1` = friendly carrier/base; `>= 2` indexes `j0`–`j4`'s 14-byte target name table at entry `target_idx - 1` (`RUNWAY`, `TOWER`, `SAM RADAR`, `VSTOL CARRIER`, `SUB PENS`, `OTH RADAR`, etc.).
- **Per-LOD Mesh Block** (parsed by `sb` at `$A34E–$A39D`):
  - Byte `0`: `nv_minus_1` (`N = nv_minus_1 + 1`)
  - Bytes `1..N`: `N` indices into the theater's shared vertex pool `V[]`
  - Byte `N+1`: `draw_color` (`0..3` VIC-II multicolor pixel value, passed to `JSR $7FD4`)
  - Byte `N+2`: `n_prims - 1`
  - Primitive stream (`n_prims` items):
    - **Bit 7 SET (`b0 & $80 != 0`)**: **1-byte 3D Point/Dot** at local vertex `b0 & $7F` (used for runway lights, trees/clutter, radar dots, SAM AFVs)
    - **Bit 7 CLEAR (`b0 & $80 == 0`)**: **2-byte 3D Line Segment** `(b0, b1)` between local vertices `b0` and `b1`

### Web mountain collision

The C64 touchdown path compares player Z with 6 at `m:$33A9–$33B3`, checks runway bounds at `$33B5–$33F0`, and consults the tile flag and speed at `$341F–$342D`. The Web port adds flight contact with the mountains drawn by the renderer. The original models encode wire segments. The extractor constructs a triangle between each pair of consecutive spokes around an elevated vertex, ordered by angle in the horizontal plane. It skips collinear spokes and gaps of half a turn or more. These inferred faces reference the original highest-detail vertices.

| Theater | Mountain model addresses | Highest local Z |
| --- | --- | --- |
| Libya Training and Libya | `$2359`, `$23BD` | 192 |
| Persian Gulf | `$22A7`, `$230E` | 512 |
| North Cape | `$2371` | 288 |
| Central Europe | `$21EF`, `$2232` | 576 |

For other structures the exporter groups connected edges with an above-ground endpoint and builds a solid, axis-aligned footprint for each group. Each footprint takes its height from the highest vertex. Vertical masts have a minimum half-width of one game unit. These are Web collision approximations. Ground markings and submerged hull edges contribute no footprint.

Each flight substep tests the full path against nearby active placements, including slopes extending into neighboring cells. Collision is independent of the selected draw distance. In Easy and Realistic modes the first impact ends the sortie. No Crashes mode lifts the aircraft above the contact surface.

The regression track flies east through the summit of Libya Training model `$23BD` in cell (14, 8). Its local summit at (−512, −512, 192) gives world coordinates (28160, 15872, 192). The same level track clears at Z=193 and strikes the slope just west of the summit at Z=191.

### 4.3 Theater Object Counts & Extracted Outputs

The counts include the crater and rubble models referenced by each theater’s destroyed-model table.

| Theater File | Region | 3D Objects | World Placements | Shared Verts | Key 3D Models |
| :--- | :--- | :---: | :---: | :---: | :--- |
| `w0` | Libya Training | 24 | 77 | 144 | Runway, Tower, US Carrier, Escort Ship, SAM Radar/Launcher, Oil Well/Terminal, HQ Bunker, Mountains, Cities |
| `w1` | Libya | 25 | 81 | 144 | Same as `w0` + Missile Boat |
| `w2` | Persian Gulf | 26 | 72 | 141 | Runway, Tower, Oil Well/Terminal, Missile Boat, HQ Building, SAM Site/Radar/Launcher, Iraqi/Iranian Lines, Mountains |
| `w3` | North Cape | 26 | 75 | 148 | Runway, Tower, Kiev VSTOL Carrier, Destroyer, Sub Pens, OTH Radar, Depot, SAM AFV/Radar/Launcher, HQ Bunker, Mountains |
| `w4` | Central Europe | 21 | 76 | 149 | Runway, Tower, Depot, OTH Radar, HQ Bunker, SAM AFV/Radar/Launcher, Oil Terminal, Cities, Mountains |

Exported by [`tools/extract_3d.py`](../tools/extract_3d.py) (`--all --out build/models --render build/images/models`):
- [`build/models/world_objects.json`](../build/models/world_objects.json) — All **122 theater 3D objects** (all LODs, vertices, edges, points, draw colors, target names).
- `build/models/world_obj/w0/`..`w4/` — 122 Wavefront OBJ files (one per theater object).
- `build/images/models/world_w0.png`..`world_w4.png` — Labeled wireframe contact sheets for all 5 theaters.

---

## 5. Other Geometry Assets Note

- **`d3` (`$2000`, intro F-19 screen)**: Uses a **2D vector blueprint polyline stream** (`$2600–$282A`, opcodes `$FF` moveTo, `$FE` lineTo, `$F9` end-stroke) drawn onto the `wd` `"PROJECT: STEALTH FIGHTER / CLASSIFIED"` frame, rather than a 3D mesh.
- **`lh` (`$E000`, 2,249 B)**: Contains a 16-bit pointer table (`$E000–$E07F`) to 2D monochrome bitmap/box/reticle graphics (`$E080+`), not 3D meshes.

