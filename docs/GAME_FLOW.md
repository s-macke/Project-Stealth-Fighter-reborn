# Complete Game Flow & State Machine

End-to-end verified screen flow, menu branches, asset transitions, and career loop for C64 *Project: Stealth Fighter* (1987, MicroProse), traced directly from `disasm/boot_loader_c000.asm`, `disasm/tt.asm`, `disasm/st.asm`, `disasm/br.asm`, `disasm/in.asm`, `disasm/s.asm`, `disasm/m.asm`, `disasm/end.asm`, and `disasm/ng.asm`.

---

## 1. High-Level State Diagram

```mermaid
flowchart TD
    Boot["Boot Loader (boot_loader_c000 @ $C000)"] --> CreditsText["Credits & Tech Order Pages ($C1FC / $C213)"]
    CreditsText --> Blueprint["3D F-19 Blueprint Intro (d3 + wd)"]
    Blueprint --> Title["Animated Title Sequence (tt: lg -> mm + tn)"]
    Title --> CreditsBmp["Copyright Bitmap (cr) -> Load st ($0900)"]
    CreditsBmp --> PilotRoster["Pilot Clipboard Menu (st: CL screen, $0B18)"]

    PilotRoster -->|"0: Format New Disk"| PilotRoster
    PilotRoster -->|"1: Start New Pilot"| PilotRoster
    PilotRoster -->|"2: Save Pilot (XOR $DC)"| PilotRoster
    PilotRoster -->|"3: Recall Pilot"| PilotRoster
    PilotRoster -->|"4: Begin a Mission (if alive)"| MissionSetup["5-Step Mission Setup (st: CL screen, $0E9B)"]

    MissionSetup --> GenBrief["Generate Mission (br @ $5C00)"]
    GenBrief --> MissionBrief["Mission Briefing & Flight Plan (CB screen, $0FBD)"]
    MissionBrief --> NotebookHub["Mission Notebook Hub (st: NB screen, $0EEA)"]

    NotebookHub -->|"Go On Leave"| PilotRoster
    NotebookHub -->|"Select New Mission"| MissionSetup
    NotebookHub -->|"Identify (original copy-protect)"| Quiz["Aircraft ID Quiz (PA-PT, $09A9)"]
    Quiz -->|"Correct"| NotebookHub
    Quiz -->|"Wrong -> Training forced"| MissionSetup
    NotebookHub -->|"Intelligence Brief"| IntelBrief["Intelligence Briefing (CB screen, $0F95)"]
    IntelBrief --> NotebookHub
    NotebookHub -->|"Mission Brief"| MissionBrief
    NotebookHub -->|"Arm Your Plane"| Loadout["4-Bay Weapons Loadout (st: AM screen, $0FE6)"]

    Loadout -->|"Arming Complete"| LoadTheater["Load w*/m*/j*/f* + 2x za-zm ($1203)"]
    LoadTheater --> StageSide2["Stage $CE00->$F000 & Load ai*/s/f6 (in @ $3900)"]
    StageSide2 --> Side2Boot["Side 2 Loader & Init (s @ $0900 -> i @ $4800)"]
    Side2Boot --> FlightSim["3D Flight Simulator (m/sb/n/mr @ $26B7)"]

    FlightSim -->|"Land / Crash / Eject / Abort"| EndLoader["Post-Flight Loader (end @ $7000 -> ng @ $A000)"]
    EndLoader --> Classify["Classify Landing/Eject Zone (ng @ $BABC)"]

    Classify -->|"KIA (PILOT_STATUS != 0)"| DH["Crash/Death Screen (DH)"]
    Classify -->|"Captured (OUTCOME == 3)"| TS["Captured/POW Screen (TS)"]
    Classify -->|"Rescued (OUTCOME == 1 or 2)"| RC["Rescue/SAR Screen (RC)"]
    Classify -->|"Safe Base Landing (OUTCOME == 0)"| PressSelect["Select Debriefing Screen ($A4F7)"]
    DH --> PressSelect
    TS --> PressSelect
    RC --> PressSelect

    PressSelect -->|"KIA in Combat"| GR["Memorial / Grave Screen (GR)"]
    PressSelect -->|"Survived + Success"| GD["Good News Press Screen (GD)"]
    PressSelect -->|"Failed or Training Crash"| BD["Bad News Press Screen (BD)"]

    GR --> RankAward["Rank & Medal Screen (r0-r6 + l0-l4, $BDF3)"]
    GD --> RankAward
    BD --> RankAward

    RankAward -->|"Training or KIA"| LoopBack["Update Pilot Record & Reload st ($0900)"]
    RankAward -->|"Combat + Survived"| Club{"Officers Club Scene (bq)"}
    Club -->|"Promoted / Medal / 99 Missions / Gen"| BQ1["Celebration (bq[0] XOR bq[1])"]
    Club -->|"Success (routine)"| BQ2["Routine Banter (bq[0] XOR bq[2])"]
    Club -->|"Failed or Captured"| BQ0["Somber Scene (bq[0] base)"]
    BQ1 --> LoopBack
    BQ2 --> LoopBack
    BQ0 --> LoopBack
    LoopBack --> PilotRoster
```

---

## 2. Stage-by-Stage Verified Details

### Stage 1 — Boot & Title Sequence (`boot_loader_c000`, `ms`, `d3`, `tt`)
1. `BOOT_MAIN` (`$C000`) loads `MS` (`$0800`, SID soundtrack) and pre-loads `CR` (`$CB00`, copyright hi-res bitmap).
2. Installs `BOOT_IRQ_HANDLER` (`$C3B4`), displays `BOOT_SHOW_CREDITS_PAGE` (`$C1FC`, waits 200 frames), then `BOOT_SHOW_TECH_ORDER` (`$C213`).
3. Loads `D3` (`$8100`), `WD` (`$97FB`), and `TT` (`$2000`), silences SID, scrolls text, and executes `BLUEPRINT_MAIN` (`$8100`) — rotating 3D F-19 vector blueprint over `WD`.
4. Executes `TITLE_MAIN` (`$2000`, `tt`):
   - Loads & displays `LG` (`$A000`, hi-res splash logo) while loading `MM` (`$4000`) and `TN` (`$7800`).
   - Runs 3-band raster-split parallax title animation (`JET_BAND`, `TERRAIN_BAND`, `STEALTH_SPR`, `FIGHTER_SPR`, `SKY_SPR`, `COLOR_CYCLE`) until the player triggers exit (`$EB == 3`).
5. Returns to `$C0F4`: restarts SID, decompresses `CR` (`$CB00` -> `$A000`) and displays it while loading `ST` (`$0900`), then executes `JMP $0900`.

### Stage 2 — Side 1 Pre-Flight Menus (`st`, `br`, `in`)
`ST_MAIN` (`$0900`) loads `IN` (`$3900`), `BR` (`$5C00`), and unpacks all 4 pre-flight character-mode UI screens into RAM:
- `AM` -> `$D000` (Weapons Bay Arming screen)
- `CL` -> `$E000` (Pilot Clipboard / Mission Options screen)
- `NB` -> `$B000` (Mission Notebook Hub screen)
- `CB` -> `$A000` (Corkboard Briefing screen)

*(Note: `$09A9` implements the original 20-aircraft silhouette copy-protection quiz loading `PA`–`PT` into `$C000`. In this DSD 1581 crack, `$09A6: JMP $0AE8` bypasses the startup quiz and `PA` is a dummy file.)*

#### 2.1 Pilot Roster Clipboard (`ST_PILOT_CLIPBOARD` `$0AE8`, `ST_MENU_LOOP` `$0B18`, `CL` screen)
Displays pilot callsign, rank, medals, and mission count from `$CF3A–$CF5D`. Five menu items (`$1EA6–$1EF2`):
- **0 — Format New Disk**: verifies disk (`SF`), sends 1541/1581 format command `"N0:STEALTH PILOT,MP"` (`$37BD`).
- **1 — Start New Pilot**: prompts for callsign (`$9016`), clears `PILOT_STATUS` (`$CF3A`) and rank/stats (`$CF4B–$CF55`).
- **2 — Save This Pilot**: copies `$8E39–$8E3D` -> `$CF57–$CF5B`, computes XOR checksum (`$DC ^ bytes[$CF3A..$CF5C]` -> `$CF5D`), scratches & saves 36-byte body (+ 2-byte PRG header = 38 bytes) as `"STEALTH PILOT"` (`$37F1`).
- **3 — Recall Pilot**: loads `"STEALTH PILOT"` to `$C000`, validates XOR checksum `$DC`, copies into `$CF3A–$CF5C` (`$37D7`).
- **4 — Begin a Mission** *(disabled if `PILOT_STATUS != 0`, i.e., KIA/retired)*: enters `ST_MISSION_OPTIONS` (`$0E9B`).

#### 2.2 5-Step Mission Setup (`ST_MISSION_OPTIONS` `$0E9B`, `CL` screen)
Loops `$31 = 0..4` populating `br`'s `$8E39–$8E3D`:
1. **Region (`$8E39` / `MISSION_REGION`)**: `0` Libya Training, `1` Libya, `2` Persian Gulf, `3` North Cape, `4` Central Europe.
2. **World Tension (`$8E3A` / `$CF58`)**: `0` Cold War, `1` Limited War, `2` Conventional War.
3. **Mission Category (`$8E3B` / `$CF59`)**:
   - In Training (`region == 0`): `0` Bombing Practice, `1` Air-Air Practice, `2` Dress Rehearsal (Tripoli).
   - In Combat (`region > 0`): `0` Air-Air Missions, `1` Strike Missions.
4. **Enemy Quality (`$8E3C` / `$CF5B`)**: `0` Green, `1` Regular, `2` Veteran.
5. **Flight Performance / Landings (`$8E3D` / `$CF5A`)**: `0` No Crashes, `1` Easy Landings, `2` Realistic Landings.

After step 5, `st` calls `BR_BRIEFING_MAIN` (`$5C00`, generates primary/secondary targets, enemy aircraft types `$8E62`/`$8E6C`, air defenses, and default bay loadout `$8E5C[0..3]`), automatically displays the **Mission Briefing & Flight Plan** (`$0FBD`, `CB` screen), and enters the **Notebook Hub**.

#### 2.3 Mission Notebook Hub (`ST_NOTEBOOK_HUB` `$0EEA`, `NB` screen)
Custom-charset menu options (`$1F03–$1F66`):
- **Go On Leave** -> returns to Pilot Clipboard (`$0AE8`) *(or runs Aircraft ID Quiz `$09A9` if copy-protection flag `$CF56 == 0`)*.
- **Select New Mission** -> returns to 5-Step Mission Setup (`$0E9B`).
- **Intelligence Brief** (`$0F95`) -> displays enemy radars, SAMs, interceptor type, crew proficiency, and AEW&C presence on `CB` screen (`ST_PRINT_INTEL_BRIEF` `$32B4`), then returns to Notebook Hub.
- **Mission Brief** (`$0FBD`) -> displays target description, takeoff/landing bases, day/night time, and minimum fuel on `CB` screen (`ST_PRINT_MISSION_BRIEF` `$34B6`), then returns to Notebook Hub.
- **Arm Your Plane** (`$0FE6`) -> switches to `AM` screen (`$D000`) for 4-Bay Weapons Loadout.

#### 2.4 4-Bay Weapons Loadout (`ST_WEAPONS_LOADOUT` `$0FE6–$11F7`, `AM` screen)
Configures 4 internal weapons bays (`$8E5C[0..3]`) from 18 ordnance options (`$1F67–$20BB`):
`AIM-9M Sidewinder (4x)`, `AIM-120A AMRAAM (3x)`, `AGM-88A HARM (1x)`, `Penguin-3 ASM (2x)`, `AGM-84A Harpoon (1x)`, `AGM-65D Maverick (2x)`, `GBU-12 Paveway (2x)`, `Mk 20 Rockeye (2x)`, `Durandal (2x)`, `Mk 82-0 Slick (3x)`, `Mk 82-1 Snakeye (3x)`, `Mk 20 Rockeye II (2x)`, `Mk 122 Fireye (2x)`, `CBU-72 FAE (2x)`, `Mk 35 IN Cluster (2x)`, `ISC B-1 Minelets (1x)`, `135mm/IR Camera (1x)`, and `500 lbs Fuel Tank (1x)`, plus `Change Bay` and `Arming Complete` (`$13`).

#### 2.5 Theater Loading & Side 2 Handoff (`ST_LOAD_THEATER_ASSETS` `$1203` -> `IN_STAGE_SIDE2` `$3900`)
1. `st` verifies Side 2 disk (`Q0`), loads & decompresses the chosen theater's `W*` (`$A000`), `M*` (`$7800`), `J*` (`$8131`), `F*` (`$C000`), and two enemy 3D aircraft models (`ZA`–`ZM` into `$7240` and `$7040`), then jumps to `in` (`$3900`).
2. `in` (`IN_STAGE_SIDE2`) copies `W*` (`$A000` -> `$1200`), populates the `$CE00–$CFFF` Side 2 mission/weapon/airspace parameter block from `br`'s `$8E39–$8E6F`, loads `AI*` (`$8010`), `F9` (`$0400`), `S` (`$0900`), and `F6` (`$6800`), copies `$CE00–$CFFF` -> `$F000–$F1FF` under KERNAL (`$3D5B`), and executes `JMP $0900` (`s`) to start the Flight Simulator (see `docs/SIM_ARCHITECTURE.md`).

---

### Stage 3 — Post-Mission Debriefing (`end` `$7000` -> `ng` `$A000`)
When the flight ends (`SIM_END_AND_LOAD_END` `$2A87` -> `end` `$7000` -> `ng` `$A000`):

1. **State Handoff (`$A00D`)**: Copies `$F100–$F1FF` -> `$CF00–$CFFF`.
2. **Survival & Landing-Zone Classification (`$A01B–$A142`, `NG_CLASSIFY_LANDING_ZONE` `$BABC`)**:
   - Evaluates ejection/crash survival based on altitude (`$CF91/$CF92`), roll (`$CF8F`), pitch (`$CF90`), and cause (`OUTCOME_CODE` `$CF8C`), setting `PILOT_STATUS` (`$CF3A`: `0` = alive, nonzero = KIA cause).
   - If downed/ejected alive, tests final coordinates (`$CF8D`, `$CF8E`) against per-theater zone rectangles (`D_BB07`) to classify `OUTCOME_CODE`:
     - `0` = Landed safely at friendly base/carrier
     - `1` or `2` = Downed/ejected in friendly territory or friendly waters (rescued)
     - `3` = Downed/ejected in hostile territory (captured / POW)
3. **Pilot Outcome Screen (`NG_SHOW_PILOT_OUTCOME` `$BB11`)**:
   - `PILOT_STATUS != 0` -> loads **`DH`** (crash/death illustration + cause-of-death text `$BC8B–$BDEE`).
   - `PILOT_STATUS == 0 && OUTCOME_CODE == 3` -> loads **`TS`** (hostile capture / POW screen).
   - `PILOT_STATUS == 0 && OUTCOME_CODE in (1, 2)` -> loads **`RC`** (friendly SAR rescue screen).
   - `OUTCOME_CODE == 0` -> skips directly to Step 4.
4. **Score Calculation & Press Debriefing (`NG_SELECT_DEBRIEF_SCREEN` `$A4F7`)**:
   - Computes mission score from targets destroyed (`$CF33–$CF35`), primary objective (`$CF32 == $FF`), theater/tension/quality/landing multipliers, and flight time, updating pilot totals (`$CF4C–$CF55`) and determining success flag `D_A97E`, medal `$FF` (`0..4` or `$FF`), and promotion flag `$FE` (`0`/`1`).
   - Loads debriefing screen:
     - `PILOT_STATUS != 0 && MISSION_REGION != 0` -> **`GR`** (combat memorial / grave)
     - `PILOT_STATUS == 0 && D_A97E != 0` -> **`GD`** (positive press / mission success)
     - Otherwise -> **`BD`** (mission failure / training crash)
5. **Rank Promotion & Medal Ceremony (`NG_SHOW_RANK_AND_MEDAL` `$BDF3`)**:
   - Ranks (`PILOT_RANK` `$CF4B`, `0..6`): `0` 2nd Lt -> `1` 1st Lt -> `2` Captain -> `3` Major -> `4` Lt. Colonel -> `5` Colonel -> `6` Brigadier General (final promotion on 99th mission, `$CF55 == $63`).
   - Medals (`$FF`, `0..4`): `0` Commendation (`l0`), `1` Bronze Star (`l1`), `2` Silver Star (`l2`), `3` Distinguished Flying Cross (`l3`), `4` Congressional Medal of Honor (`l4`).
   - Displays `R0`–`R6` (`$4000`) and composites `L0`–`L4` (`$7000`) onto the upper-left 16×20 character cells if a medal was awarded.
6. **Officers' Club Scene (`$A61D–$A705`, combat survivors only)**:
   - Uses 3-stream `BQ` (`bq[0]` base + XOR delta `bq[1]` or `bq[2]`):
     - **Celebration (`bq[0] ^ bq[1]`)**: Brigadier General (`PILOT_RANK == 6`), 99 missions (`$CF55 == 99`), promotion (`$FE != 0`), or medal (`$FF != $FF`).
     - **Routine (`bq[0] ^ bq[2]`)**: Mission succeeded (`D_A97E != 0`) and not captured (`OUTCOME_CODE != 3`) with no promotion/medal.
     - **Somber (`bq[0]` base)**: Mission failed (`D_A97E == 0`) or captured (`OUTCOME_CODE == 3`).
7. **Career Update & Loop Back (`$A706–$A723`)**:
   - Training (`MISSION_REGION == 0`) resets `PILOT_STATUS = 0` so training accidents never kill the pilot.
   - Combat KIA sets `PILOT_STATUS = 1` (locks out missions until a new/saved pilot is chosen); 99 missions retires the pilot.
   - Loads `ST` (`$0900`) and jumps to `$0900` (`ST_MAIN`).
