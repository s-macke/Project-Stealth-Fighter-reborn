/**
 * Complete runtime state for the 60 FPS C64 Project: Stealth Fighter flight simulator.
 * Unified on verified C64 `PLAYER_Z` altitude scale (`6..4040`, `Z_TO_FEET = 10`).
 */

import type { GameAssets, TheaterData } from '../assets';
import { buildMountainTerrain } from './mountainTerrain';
import type { GeneratedMission } from '../state/types';

export interface BaySlotState {
  weaponId: number; // 0..17, or -1 if empty
  ammo: number;
}

export interface InsWaypoint {
  x: number;
  y: number;
  label: string;
  kind: 'primary' | 'home' | 'custom';
}

export interface EnemyAircraftEntity {
  id: number;
  active: boolean;
  aircraftId: number; // 2..14 -> za..zm
  name: string;
  isFighter: boolean;
  x: number;
  y: number;
  z: number; // C64 Z units (6..4040)
  heading: number; // rad, 0 = North (+Y), PI/2 = East (+X)
  pitch: number;
  roll: number;
  speed: number; // C64 airspeed units (0..80)
  hp: number;
  fireCooldown: number;
  /** C64 ENEMY_ACTIVE_FLAGS bit 1 ($02): true = Intercepting, false = Patrolling */
  interceptMode: boolean;
  /** Own airborne radar tracking/lock counter ($E8EA,X: 0..100) */
  lockLevel: number;
  /** Airborne radar max range bucket ($F0B9, from aircraft_stats_4392[id].raw_6bytes[0]) */
  radarRangeBucket: number;
  /** AAM max range bucket ($F0C9, from aircraft_stats_4392[id].raw_6bytes[1]) */
  aamRangeBucket: number;
  /** Patrol / cornering / afterburner throttle settings ($F006/$F007/$F008) */
  patrolThrottle: number;
  cornerThrottle: number;
  burnerThrottle: number;
  /** IR vs Radar AAM range bucket split ($F0AB, from raw_6bytes[5]) */
  irSplitBucket: number;
  /** Current engine throttle ($8142,X) */
  engineState: number;
  /** Last computed nose-to-target octant ($82BC,X; 0 = dead-ahead ±22.5°) */
  lastOctEnemy: number;
  /** Last-Known-Position (LKP) target snapshot ($829E-$82B9), updated only while detected */
  hasTargetSnapshot: boolean;
  targetX: number;
  targetY: number;
  targetZ: number;
  targetHeading: number;
  targetPitch: number;
  targetRoll: number;
  /** Cooldown before bandit can dispense defensive chaff/flares against incoming player AAMs */
  cmCooldown?: number;
}

export interface ProjectileEntity {
  id: number;
  kind: 'player_missile' | 'player_bomb' | 'player_cannon' | 'enemy_sam' | 'enemy_aam' | 'enemy_cannon';
  smoke?: { x: number; y: number; z: number }[];
  weaponName: string;
  weaponId: number;
  x: number;
  y: number;
  z: number;
  vx: number;
  vy: number;
  vz: number;
  heading: number;
  speed: number;
  ttl: number;
  targetEnemyId: number | null;
  targetGroundSlot: number | null;
  isGuided: boolean;
  armorHitMask: number;
  minReleaseAlt: number;
  maxReleaseAlt: number;
  releaseAlt: number;
  homingType: 'radar' | 'ir' | 'none';
  /** Launching ground SAM slot (so destroying/breaking radar lock cuts SAM guidance per mr.asm:$F784) */
  sourceGroundSlot?: number;
  /** True for C64 bit-$02 guided glide bombs (GBU-12 Paveway, Mk 20 Rockeye II) */
  isGlideBomb?: boolean;
}

export interface ExplosionEffect {
  x: number;
  y: number;
  z: number;
  age: number;
  duration: number;
  kind: 'explosion' | 'flak' | 'chaff' | 'flare' | 'splash';
}

export interface TerrainMaskZone {
  xHiMin: number;
  xHiMax: number;
  yHiMin: number;
  yHiMax: number;
  maxZHi: number;
}

export interface GroundTargetState {
  slot: number;
  x: number;
  y: number;
  worldCol: number;
  worldRow: number;
  tileId: number;
  maskBitIndex: number;
  alive: boolean;
  isHostile: boolean;
  hitboxHalfX: number;
  hitboxHalfY: number;
  armorClass: number;
  scoreLink: number;
  statusByte: number;
  /** C64 ENEMY_ACTIVE_FLAGS ($826E) bits 2..3: remaining active SAM launchers linked to this radar */
  linkedLaunchers: number;
  /** True when status_byte bit 1 ($02) marks this site as a linked SAM LAUNCHER (sb.asm:$8EE6-$8F02) */
  isLinkedLauncher: boolean;
  /** True when parent SAM RADAR was destroyed, silencing this launcher */
  radarDisabled: boolean;
  name: string;
  /** Per-site radar tracking / lock counter ($E8EA,X) */
  lockLevel: number;
  /** Per-site radar gain ($E8CC,X) */
  radarGain: number;
  isSamSite: boolean;
  emitting: boolean;
  samType: number;
  samName: string;
  samSpeed: number;
  samFlightTicks: number;
  radarMaxRange: number;
  samMaxRange: number;
  samMaxAlt: number;
  samIsIr: boolean;
  maskZoneIdx: number; // -1 if none
}

export type CameraView = 'front' | 'left' | 'right' | 'rear' | 'chase' | 'target' | 'weapon';
export type LeftMfdMode = 'map_near' | 'map_far' | 'minimap';
export type RightMfdMode = 'E' | 'W' | 'S' | 'R' | 'I';

export interface SimInputState {
  analogRoll?: number;
  analogPitch?: number;
  analogThrottle?: number;
  analogThrottleDelta?: number;
  invertPitch?: boolean;
  stickSensitivity?: number;
  pitchUp: boolean;
  pitchDown: boolean;
  rollLeft: boolean;
  rollRight: boolean;
  throttleUp: boolean;
  throttleDown: boolean;
  fireCannon: boolean;
}

export interface FlightSimState {
  mission: GeneratedMission;
  theater: TheaterData;
  mountainTerrain: ReturnType<typeof buildMountainTerrain>;
  /** Mutable 32x32 copy of WORLD_ALIVE_MASK ($1200-$15FF) */
  aliveMask: number[][];
  /** Destroyed placements with maskBitIndex >= 5 (e.g., North Cape tile 22/19 SAMs), keyed as "row,col,index" */
  destroyedExtraPlacements: Set<string>;
  terrainMaskZones: (TerrainMaskZone | null)[];

  // Player aircraft kinematics (C64 PLAYER_Z scale: 6..4040, 1 unit = 10 ft)
  x: number;
  y: number;
  z: number;
  heading: number; // radians, 0 = North, PI/2 = East
  pitch: number; // radians, + = nose up
  roll: number; // radians, + = right bank
  airspeed: number; // C64 scale 0..85 (~airspeed*10 kts)
  vz: number; // vertical velocity in C64 Z/sec
  onGround: boolean;
  hasTakenOff: boolean; // C64 $77F6
  catapultActive: boolean;
  arrestedOnCarrier: boolean; // C64 $8151 == 6

  // Engine, fuel & control surfaces
  engineRunning: boolean;
  engineState: number; // 0..35 (33..35 = afterburner)
  fuel: number; // 0..62976 (starts at $9600 = 38400, +$1800 per transferred tank)
  maxFuel: number;
  fuelBurnRate: number; // current C64 burn units (0..19, drives vertical `C` bar!)
  fuelLeak: number; // 0, 3, or 6 ($83FA & $30)
  gearDown: boolean; // $83F1
  flapsDown: boolean; // $E9
  speedBrake: boolean; // $8151
  bayDoorsOpen: boolean; // $83F0
  bayDoorTimer: number;
  autopilot: boolean;

  // Countermeasures & stealth (C64 ECM/IRJ overheat + timed Decoy)
  ecmActive: boolean;
  ecmHeat: number; // 0..40
  ecmCooling: boolean;
  irJammerActive: boolean;
  irjHeat: number; // 0..33
  irjCooling: boolean;
  decoyActive: boolean;
  decoyTimer: number; // expires after ~3s (20 C64 ticks)
  decoyCount: number;
  chaffCount: number;
  flareCount: number;
  chaffTimer: number;
  flareTimer: number;
  stealthBars: number; // 0..10 cockpit bar meter (higher = more visible to radar!)
  radarChecksInRange: number; // $F136/$F137
  radarChecksDetected: number; // $F138/$F139
  inFriendlyAirspace: boolean;
  rwrAlertLevel: number; // 0 = clear, 1 = search, 2 = lock, 3 = missile launch!
  rwrSearchInRange: boolean; // $5B7D bit 3 ($08): low RWR ping
  rwrDetected: boolean; // $5B7D bit 2 ($04): high RWR ping
  rwrLocked: boolean; // $5B7D bit 0 ($01): solid orange RWR lock
  rwrThreatBearing: number | null; // radians relative to North
  rwrRangeNm: 100 | 25 | 12; // Center scope range ($CD0F)
  incomingMissileWarning: boolean;
  incomingRadarMissile: boolean; // blinks RWR orange (sb.asm:$B8C2)
  incomingIrMissile: boolean; // blinks INR orange ONLY (m.asm:$3E68)
  globalSamCooldown: number; // C64 $5609

  // Two-tier C64 $83FA damage flags (4 x 2-bit pairs) & crippled-descent bailout state
  hullHp: number; // 0..100
  hitsRemaining: number; // C64 $F1BB: 5 (No Crashes), 3 (Easy), 2 (Realistic)
  damageFlightCtrl: boolean; // $03 != 0
  damageFlightCtrlTier: 0 | 1 | 2; // 0=OK, 1=LGT (halved response), 2=HVY (+random pitch/roll jitter)
  damageBayDoors: boolean; // $0C Tier 1: bay doors jammed in current open/closed state
  damageFireCtrl: boolean; // $0C Tier 2: FIRE CNTL OUT (all bay weapons disabled)
  damageFuelTank: boolean; // $30 != 0
  damageJammers: boolean; // $C0 Tier 1: ECM & IRJ OUT
  damageDecoys: boolean; // $C0 Tier 2: DECOYS OUT
  crippledPlunge: boolean; // C64 $F13A: fatal damage -> flameout + uncontrollable plunge for live bailout
  ejectSequenceTimer: number; // 2.0s "CANOPY BLOWN / HOLD ON!" pause before debrief
  cmActiveTicks: number; // C64 countermeasure early-activation ticks (0..6) for damage scaling

  // Weapons & targeting
  bays: [BaySlotState, BaySlotState, BaySlotState, BaySlotState];
  activeBay: number; // 0..3
  weaponsSafe: boolean; // C64 ACTIVE_WEAPON == $FF (required for 4x warp; clears all 5 bay lamps)
  selectedWeaponType: 'gun' | 'bomb' | 'missile' | 'special';
  targetMode: 'aa' | 'ag'; // $88 (<5 A/A blue, >=5 A/G green)
  cannonAmmo: number; // C64 $028A = 650 rounds (25-round bursts)
  cannonCooldown: number;
  targetTrackQuality: number; // C64 $7F (0..10 sustained seeker track quality)
  lockedTargetKind: 'ground' | 'air' | 'waypoint';
  lockedGroundSlot: number;
  lockedEnemyId: number | null;
  /** 4-Waypoint INS Flight Plan (WP1=Primary, WP2=Home Base, WP3=Stealth Ingress, WP4=Stealth Egress) */
  waypoints: [InsWaypoint, InsWaypoint, InsWaypoint, InsWaypoint];
  waypointIdx: 0 | 1 | 2 | 3;
  waypointX: number;
  waypointY: number;
  waypointLabel: string;

  // World entities
  groundTargets: GroundTargetState[];
  enemies: EnemyAircraftEntity[];
  projectiles: ProjectileEntity[];
  effects: ExplosionEffect[];
  nextEntityId: number;
  aiSpawnTimer: number;

  // Telemetry & UI
  cameraView: CameraView;
  leftMfdMode: LeftMfdMode;
  rightMfdMode: RightMfdMode;
  radioLog: string[];
  timeCompression: 1 | 4;
  paused: boolean;
  elapsedSec: number;
  /** Real wall-clock seconds (unaffected by 4x time compression) for steady UI/lamp blinking */
  uiClockSec: number;
  hudMessage: string;
  hudMessageTimer: number;
  /** Brief "WEAPON RELEASED" HUD flash timer (sb.asm:$BA2F-$BA46, real seconds) */
  weaponReleasedTimer: number;
  /** C64 under-nose 2-sprite missile launch plume animation timer (lh[7..26], sb.asm:$8A38) */
  launchPlumeTimer: number;
  /** C64 20mm Vulcan hit/miss spark sprite timer at lead pipper (lh[59..61], sb.asm:$8AE4) */
  gunSparkTimer: number;
  gunSparkHit: boolean;
  /** Viewport shake + border strobe on hit/crash (sb.asm:$8782, m.asm:$2A8B) */
  screenShakeTimer: number;
  screenShakeMag: number;
  borderFlashTimer: number;
  /** Cold-start / landing shutdown radio state */
  welcomeHomeShown: boolean;
  /** Tracks C64 IN_RECON_AREA ($05FF) transitions for "NOW OVER / LEAVING PHOTO AREA" */
  inReconArea: boolean;
  stallWarning: boolean;
  stallWarningTimer: number;
  lowAltWarning: boolean;
  lowAltWarningTimer: number;
  rwrToneCooldown: number;
  bingoFuel: boolean;

  // Combat / mission counters (exact C64 $CF32/$CF33/$CF34/$CF35 + $CF93)
  cameraFilm: number;
  reconTargetFilm: number;
  primaryDestroyed: boolean;
  secondaryDestroyed: boolean;
  groundKills: number; // non-primary hostile ground targets ($CF34)
  airKills: number; // hostile aircraft ($CF33)
  friendlyHits: number; // ($CF35)
  roeViolations: number; // Cold War (tension=0) unauthorized attack count
  missilesFiredAtPlayer: number; // C64 $CF93 (drives Officers' Club routine banter pool!)
  aaaCooldown: number;

  // Termination state
  ended: boolean;
  endOutcomeCode: number;
  endPilotStatus: number;
  endReason: string;
}

function parseTerrainMaskZones(stagingBlock: number[] | undefined): (TerrainMaskZone | null)[] {
  if (!stagingBlock || stagingBlock.length < 87) return [];
  // Per in.asm:$3B80-$3C20 & m.asm:$3C5B-$3C80, staging_block_87bytes holds 8 indexed mask zone rects (0..7)
  const zones: (TerrainMaskZone | null)[] = [];
  for (let i = 0; i < 8; i++) {
    const xMin = stagingBlock[47 + i] ?? 0;
    const xMax = stagingBlock[55 + i] ?? 0;
    const yMin = stagingBlock[63 + i] ?? 0;
    const yMax = stagingBlock[71 + i] ?? 0;
    const maxZHi = stagingBlock[79 + i] ?? 0;
    if (xMin === 0 && xMax === 0 && yMin === 0 && yMax === 0) {
      zones.push(null);
      continue;
    }
    zones.push({ xHiMin: xMin, xHiMax: xMax, yHiMin: yMin, yHiMax: yMax, maxZHi });
  }
  return zones;
}

function wrapCoord64k(v: number): number {
  const m = Math.round(v) % 65536;
  return m < 0 ? m + 65536 : m;
}

function buildFlankingWaypoint(
  ax: number,
  ay: number,
  bx: number,
  by: number,
  sideSign: 1 | -1,
  label: string
): InsWaypoint {
  let dx = ((((bx - ax + 32768) % 65536) + 65536) % 65536) - 32768;
  let dy = ((((by - ay + 32768) % 65536) + 65536) % 65536) - 32768;
  const dist = Math.hypot(dx, dy);
  if (dist < 100) {
    dx = 4096;
    dy = 0;
  }
  // Offset laterally by 26% of leg length to route around direct SAM corridor
  const off = Math.min(4800, Math.max(1400, dist * 0.26)) * sideSign;
  const invLen = 1 / Math.max(1, Math.hypot(dx, dy));
  const px = -dy * invLen;
  const py = dx * invLen;
  return {
    x: wrapCoord64k(ax + dx * 0.5 + px * off),
    y: wrapCoord64k(ay + dy * 0.5 + py * off),
    label,
    kind: 'custom',
  };
}

export function selectWaypoint(state: FlightSimState, idx: 0 | 1 | 2 | 3): void {
  state.waypointIdx = idx;
  const wp = state.waypoints[idx];
  state.waypointX = wp.x;
  state.waypointY = wp.y;
  state.waypointLabel = wp.label;
}

export function missionWaypoints(mission: GeneratedMission): FlightSimState['waypoints'] {
  const wpPrimary: InsWaypoint = {
    x: mission.primaryX,
    y: mission.primaryY,
    label: mission.primaryTargetName,
    kind: 'primary',
  };
  const wpHome: InsWaypoint = {
    x: mission.landingX,
    y: mission.landingY,
    label: mission.landingBaseName,
    kind: 'home',
  };
  const wpIngress = buildFlankingWaypoint(
    mission.takeoffX,
    mission.takeoffY,
    mission.primaryX,
    mission.primaryY,
    1,
    'STEALTH INGRESS'
  );
  const wpEgress = buildFlankingWaypoint(
    mission.primaryX,
    mission.primaryY,
    mission.landingX,
    mission.landingY,
    -1,
    'STEALTH EGRESS'
  );
  const waypoints: FlightSimState['waypoints'] = [
    wpPrimary,
    wpHome,
    wpIngress,
    wpEgress,
  ];
  mission.plannedWaypoints?.forEach((point, index) => {
    if (point) Object.assign(waypoints[index], point, { label: `EDITED WP #${index + 1}` });
  });
  return waypoints;
}

export function missionGroundTargets(
  assets: GameAssets,
  mission: GeneratedMission,
  terrainMaskZones: (TerrainMaskZone | null)[] = []
): GroundTargetState[] {
  const theater = assets.theaters[mission.config.region];
  const theaterCfg = assets.missionConfigs.theater_configs[mission.config.region];
  const siteTable = theaterCfg.sam_site_indices_31bytes ?? [];
  const stagingBlock = theaterCfg.staging_block_87bytes ?? [];
  // Element zero is the count, then three aircraft and the ground entity IDs (slot + 4).
  const groundIds = siteTable.slice(4, 1 + siteTable[0]);
  const profile = assets.missions.defense_profiles[mission.config.region][mission.config.tension * 3 + mission.config.enemyQuality];

  return theater.targets.map((t) => {
    const tile = theater.tiles[t.tile_id];
    let name = 'SITE';
    if (tile) {
      for (const pass of [tile.pass1_objects, tile.pass2_objects]) {
        const placement = pass[t.mask_bit_index];
        const obj = placement && assets.worldObjectByAddr[mission.config.region].get(placement.model_addr);
        if (obj && obj.target_index >= 2) {
          name = obj.name;
          break;
        }
      }
    }
    const index = groundIds.indexOf(t.slot + 4);
    const role = index >= 0 ? theaterCfg.ground_site_roles[index] : 0;
    const profileSlot = role & 7;
    // m.asm:$3CD8-$3CDD skips entities with status_byte bit 0 set (hostile runways);
    // role bits 0..2 select a SAM battery, bits 3..5 select airfield radar gain, and
    // named OTH/SAM radar stations emit early-warning radar even when role === 0.
    const isNonRadarStatus = (t.status_byte & 0x01) !== 0;
    const isNamedRadar = /RADAR/.test(name.toUpperCase());
    const samType = !isNonRadarStatus && profileSlot ? profile.sam_system_ids[profileSlot - 1] : 0;
    const record = assets.enemies.ground_systems_4435[samType];
    const isSamSite = !isNonRadarStatus && ((role & 0x3f) !== 0 || isNamedRadar);
    const samMaxRange = record[1] * 1024;
    const radarMaxRange = samType > 0 ? Math.max(record[0], record[1]) * 1024 : isSamSite ? 6 * 1024 : 0;
    const samMaxAlt = samType > 0 ? (record[6] + 1) * 256 - 1 : 4096;
    const samIsIr = (record[5] & 0x20) !== 0;
    const samFlightTicks = record[4];

    return {
      slot: t.slot,
      x: t.x,
      y: t.y,
      worldCol: t.world_col,
      worldRow: t.world_row,
      tileId: t.tile_id,
      maskBitIndex: t.mask_bit_index,
      alive: t.alive_initially,
      isHostile: t.is_hostile_flag,
      hitboxHalfX: Math.max(32, t.hitbox_half_x),
      hitboxHalfY: Math.max(32, t.hitbox_half_y),
      armorClass: t.armor_class,
      scoreLink: t.score_or_link,
      statusByte: t.status_byte,
      linkedLaunchers: (t.status_byte & 0x0c) >> 2,
      isLinkedLauncher: (t.status_byte & 0x02) !== 0,
      radarDisabled: false,
      name,
      lockLevel: 0,
      radarGain: [4, 6, 8, 10][Math.min(3, mission.config.tension + (mission.config.enemyQuality >= 2 ? 1 : 0))],
      isSamSite,
      emitting: false,
      samType,
      samName: assets.missions.sam_names[samType],
      samSpeed: record[2],
      samFlightTicks,
      radarMaxRange,
      samMaxRange,
      samMaxAlt,
      samIsIr,
      // Authentic C64 m.asm:$3C5B: $F0E6,X (stagingBlock[20 + groundIdx] for X=3..29); >=$80 means no mask zone
      maskZoneIdx: (() => {
        const gIdx = groundIds.indexOf(t.slot + 4);
        if (gIdx < 0 || 20 + gIdx >= stagingBlock.length) return -1;
        const zIdx = stagingBlock[20 + gIdx];
        if (zIdx >= 0x80 || !terrainMaskZones[zIdx]) return -1;
        return zIdx;
      })(),
    };
  });

}

export function createInitialFlightState(
  assets: GameAssets,
  mission: GeneratedMission
): FlightSimState {
  const theater = assets.theaters[mission.config.region] ?? assets.theaters[0];
  const theaterCfg = assets.missionConfigs.theater_configs[mission.config.region];
  const aliveMask = theater.alive_mask.map((row) => [...row]);
  const terrainMaskZones = parseTerrainMaskZones(theaterCfg?.staging_block_87bytes);
  const groundTargets = missionGroundTargets(assets, mission, terrainMaskZones);

  // Load 4 internal weapons bays from mission.bayWeapons (Fuel tanks stay in bay until transferred!)
  const bays = mission.bayWeapons.map((wid) => {
    const wdef = assets.weapons[wid];
    if (!wdef) return { weaponId: -1, ammo: 0 };
    return { weaponId: wid, ammo: wdef.ammo_per_bay };
  }) as [BaySlotState, BaySlotState, BaySlotState, BaySlotState];

  const firstWpn = bays[0].weaponId >= 0 ? assets.weapons[bays[0].weaponId] : null;
  const initWpnType: FlightSimState['selectedWeaponType'] = !firstWpn
    ? 'gun'
    : firstWpn.category === 'air_to_air' || firstWpn.category === 'guided_air_to_ground'
      ? 'missile'
      : firstWpn.category === 'bomb_unguided'
        ? 'bomb'
        : 'special';

  // Verified in.asm:$3CD4: base fuel = $9600 (38,400), cap $F600 (62,976)
  const baseFuel = 0x9600;

  const waypoints = missionWaypoints(mission);

  return {
    mission,
    theater,
    mountainTerrain: buildMountainTerrain(theater, assets.worldObjectByAddr[theater.region_id]),
    aliveMask,
    destroyedExtraPlacements: new Set<string>(),
    terrainMaskZones,

    x: mission.takeoffX,
    y: mission.takeoffY,
    z: 6, // C64 PLAYER_Z ground level ($0006)
    heading: mission.takeoffHeading,
    pitch: 0,
    roll: 0,
    airspeed: 0,
    vz: 0,
    onGround: true,
    hasTakenOff: false,
    catapultActive: false,
    arrestedOnCarrier: false,

    engineRunning: true,
    engineState: 6, // C64 idle running min ($B76C)
    fuel: baseFuel,
    maxFuel: 0xf600,
    fuelBurnRate: 1,
    fuelLeak: 0,
    gearDown: true,
    flapsDown: false,
    speedBrake: false,
    bayDoorsOpen: false,
    bayDoorTimer: 0,
    autopilot: false,

    ecmActive: false,
    ecmHeat: 0,
    ecmCooling: false,
    irJammerActive: false,
    irjHeat: 0,
    irjCooling: false,
    decoyActive: false,
    decoyTimer: 0,
    decoyCount: 15, // Authentic C64 hd:$5B4C = $0F (15 Towed Decoys)
    chaffCount: 16,
    flareCount: 16,
    chaffTimer: 0,
    flareTimer: 0,
    stealthBars: 1,
    radarChecksInRange: 0,
    radarChecksDetected: 0,
    inFriendlyAirspace: true,
    rwrAlertLevel: 0,
    rwrSearchInRange: false,
    rwrDetected: false,
    rwrLocked: false,
    rwrThreatBearing: null,
    rwrRangeNm: 25,
    incomingMissileWarning: false,
    incomingRadarMissile: false,
    incomingIrMissile: false,
    globalSamCooldown: 3,

    hullHp: 100,
    hitsRemaining: [5, 3, 2][Math.max(0, Math.min(2, mission.config.landingMode))] ?? 3,
    damageFlightCtrl: false,
    damageFlightCtrlTier: 0,
    damageBayDoors: false,
    damageFireCtrl: false,
    damageFuelTank: false,
    damageJammers: false,
    damageDecoys: false,
    crippledPlunge: false,
    ejectSequenceTimer: 0,
    cmActiveTicks: 0,

    bays,
    activeBay: 0,
    weaponsSafe: false,
    selectedWeaponType: initWpnType,
    targetMode: mission.isAirToAir ? 'aa' : 'ag',
    cannonAmmo: 650, // Authentic C64 j0..j4:$83EE = $028A (650 rounds, 25-round bursts)
    cannonCooldown: 0,
    targetTrackQuality: 0,
    lockedTargetKind: mission.isAirToAir ? 'waypoint' : 'ground',
    lockedGroundSlot: mission.primaryTargetSlot,
    lockedEnemyId: null,
    waypoints,
    waypointIdx: 0,
    waypointX: waypoints[0].x,
    waypointY: waypoints[0].y,
    waypointLabel: waypoints[0].label,

    groundTargets,
    enemies: [],
    projectiles: [],
    effects: [],
    nextEntityId: 1,
    aiSpawnTimer: 10,

    cameraView: 'front',
    leftMfdMode: 'map_near',
    rightMfdMode: 'W',
    radioLog: [
      `OP ${mission.codeName}`,
      `PRIM: ${mission.primaryTargetName.slice(0, 12)}`,
      'CLEAR FOR TAKEOFF',
    ],
    timeCompression: 1,
    paused: false,
    elapsedSec: 0,
    uiClockSec: 0,
    hudMessage: mission.takeoffIsCarrier
      ? 'CARRIER DECK READY — ADVANCE THROTTLE (0/+) FOR CATAPULT LAUNCH'
      : 'RUNWAY READY — ADVANCE THROTTLE (0/+) TO TAKE OFF',
    hudMessageTimer: 6.5,
    weaponReleasedTimer: 0,
    launchPlumeTimer: 0,
    gunSparkTimer: 0,
    gunSparkHit: false,
    screenShakeTimer: 0,
    screenShakeMag: 0,
    borderFlashTimer: 0,
    welcomeHomeShown: false,
    inReconArea: false,
    stallWarning: false,
    stallWarningTimer: 0,
    lowAltWarning: false,
    lowAltWarningTimer: 0,
    rwrToneCooldown: 0,
    bingoFuel: false,

    cameraFilm: 500, // n $7A30/$7A31, shared by all camera bays
    reconTargetFilm: 0,
    primaryDestroyed: false,
    secondaryDestroyed: false,
    groundKills: 0,
    airKills: 0,
    friendlyHits: 0,
    roeViolations: 0,
    missilesFiredAtPlayer: 0,
    aaaCooldown: 2.0,

    ended: false,
    endOutcomeCode: 0,
    endPilotStatus: 0,
    endReason: '',
  };
}
