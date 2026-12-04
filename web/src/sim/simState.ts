/**
 * Complete runtime state for the 60 FPS C64 Project: Stealth Fighter flight simulator.
 * Unified on verified C64 `PLAYER_Z` altitude scale (`6..4040`, `Z_TO_FEET = 10`).
 */

import type { GameAssets, TheaterData } from '../assets';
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
}

export interface ProjectileEntity {
  id: number;
  kind: 'player_missile' | 'player_bomb' | 'player_cannon' | 'enemy_sam' | 'enemy_aam';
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
  name: string;
  /** Per-site radar tracking / lock counter ($E8EA,X) */
  lockLevel: number;
  /** Per-site radar gain ($E8CC,X) */
  radarGain: number;
  isSamSite: boolean;
  samType: number;
  samMaxRange: number;
  samMaxAlt: number;
  samIsIr: boolean;
  maskZoneIdx: number; // -1 if none
}

export type CameraView = 'front' | 'left' | 'right' | 'rear';
export type LeftMfdMode = 'map_near' | 'map_far' | 'minimap';
export type RightMfdMode = 'E' | 'W' | 'S' | 'R' | 'I';

export interface SimInputState {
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
  /** Mutable 32x32 copy of WORLD_ALIVE_MASK ($1200-$15FF) */
  aliveMask: number[][];
  terrainMaskZones: TerrainMaskZone[];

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
  rwrThreatBearing: number | null; // radians relative to North
  rwrRangeNm: 100 | 25 | 12; // Center scope range ($CD0F)
  incomingMissileWarning: boolean;
  globalSamCooldown: number; // C64 $5609

  // Damage flags ($83FA subsystem pairs)
  hullHp: number; // 0..100
  damageFlightCtrl: boolean; // $03
  damageBayDoors: boolean; // $0C
  damageJammers: boolean; // $C0

  // Weapons & targeting
  bays: [BaySlotState, BaySlotState, BaySlotState, BaySlotState];
  activeBay: number; // 0..3
  selectedWeaponType: 'gun' | 'bomb' | 'missile' | 'special';
  targetMode: 'aa' | 'ag'; // $88 (<5 A/A blue, >=5 A/G green)
  cannonAmmo: number; // 0..250
  cannonCooldown: number;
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
  stallWarning: boolean;
  stallWarningTimer: number;
  lowAltWarning: boolean;
  lowAltWarningTimer: number;
  rwrToneCooldown: number;
  bingoFuel: boolean;

  // Combat / mission counters (exact C64 $CF32/$CF33/$CF34/$CF35)
  primaryDestroyed: boolean;
  groundKills: number; // non-primary hostile ground targets ($CF34)
  airKills: number; // hostile aircraft ($CF33)
  friendlyHits: number; // ($CF35)

  // Termination state
  ended: boolean;
  endOutcomeCode: number;
  endPilotStatus: number;
  endReason: string;
}

function parseTerrainMaskZones(stagingBlock: number[] | undefined): TerrainMaskZone[] {
  if (!stagingBlock || stagingBlock.length < 87) return [];
  // Per in.asm:$3B80-$3C20, staging_block_87bytes holds up to 8 mask zone rects
  const zones: TerrainMaskZone[] = [];
  for (let i = 0; i < 8; i++) {
    const xMin = stagingBlock[47 + i] ?? 0;
    const xMax = stagingBlock[55 + i] ?? 0;
    const yMin = stagingBlock[63 + i] ?? 0;
    const yMax = stagingBlock[71 + i] ?? 0;
    const maxZHi = stagingBlock[79 + i] ?? 0;
    if (xMin === 0 && xMax === 0 && yMin === 0 && yMax === 0) continue;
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

export function createInitialFlightState(
  assets: GameAssets,
  mission: GeneratedMission
): FlightSimState {
  const theater = assets.theaters[mission.config.region] ?? assets.theaters[0];
  const theaterCfg = assets.missionConfigs.theater_configs[mission.config.region];
  const aliveMask = theater.alive_mask.map((row) => [...row]);
  const terrainMaskZones = parseTerrainMaskZones(theaterCfg?.staging_block_87bytes);
  const samSiteIndices = new Set<number>(
    (theaterCfg?.sam_site_indices_31bytes ?? []).filter((v) => v > 0 && v < 40)
  );
  const samStats = assets.enemies.sam_stats_43FA;

  // Build mutable ground target list from j0-j4
  const groundTargets: GroundTargetState[] = theater.targets.map((t) => {
    const tile = theater.tiles[t.tile_id];
    const fallbackType = theater.target_types[(t.slot % Math.max(1, theater.target_types.length - 1)) + 1];
    let name = fallbackType?.name ?? 'SITE';
    let isSamSite = samSiteIndices.has(t.slot);

    if (tile) {
      for (const p of [...tile.pass1_objects, ...tile.pass2_objects]) {
        const obj = assets.worldObjectByAddr[mission.config.region]?.get(p.model_addr.toUpperCase());
        if (obj && obj.target_index >= 2) {
          name = obj.name;
          const up = obj.name.toUpperCase();
          if (up.includes('SAM') || up.includes('RADAR') || up.includes('SA-')) {
            isSamSite = true;
          }
          break;
        }
      }
    }
    if (!isSamSite && t.is_hostile_flag && (t.armor_class === 2 || t.armor_class === 4)) {
      isSamSite = true;
    }

    // Bind verified C64 SAM stats (`sam_stats_43FA`, entries 1..8)
    const samType = isSamSite ? 1 + ((t.slot + mission.config.tension) % Math.max(1, samStats.length - 1)) : 0;
    const sStat = samStats[samType];
    const samMaxRange = sStat && sStat.max_range > 0 ? Math.max(2400, sStat.max_range * 420) : 4800;
    const samMaxAlt = sStat && sStat.min_alt_or_ceiling > 0 ? Math.max(350, sStat.min_alt_or_ceiling * 64) : 1800;
    const samIsIr = Boolean(sStat && (sStat.guidance_flags & 0x20) !== 0);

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
      name,
      lockLevel: 0,
      radarGain: [4, 6, 8, 10][Math.min(3, mission.config.tension + (mission.config.enemyQuality >= 2 ? 1 : 0))],
      isSamSite,
      samType,
      samMaxRange,
      samMaxAlt,
      samIsIr,
      maskZoneIdx: terrainMaskZones.length > 0 ? t.slot % terrainMaskZones.length : -1,
    };
  });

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
  const waypoints: [InsWaypoint, InsWaypoint, InsWaypoint, InsWaypoint] = [
    wpPrimary,
    wpHome,
    wpIngress,
    wpEgress,
  ];

  return {
    mission,
    theater,
    aliveMask,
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
    decoyCount: 2,
    chaffCount: 16,
    flareCount: 16,
    chaffTimer: 0,
    flareTimer: 0,
    stealthBars: 1,
    radarChecksInRange: 0,
    radarChecksDetected: 0,
    inFriendlyAirspace: true,
    rwrAlertLevel: 0,
    rwrThreatBearing: null,
    rwrRangeNm: 25,
    incomingMissileWarning: false,
    globalSamCooldown: 3,

    hullHp: 100,
    damageFlightCtrl: false,
    damageBayDoors: false,
    damageJammers: false,

    bays,
    activeBay: 0,
    selectedWeaponType: initWpnType,
    targetMode: mission.isAirToAir ? 'aa' : 'ag',
    cannonAmmo: 250,
    cannonCooldown: 0,
    lockedTargetKind: mission.isAirToAir ? 'waypoint' : 'ground',
    lockedGroundSlot: mission.primaryTargetSlot,
    lockedEnemyId: null,
    waypoints,
    waypointIdx: 0,
    waypointX: wpPrimary.x,
    waypointY: wpPrimary.y,
    waypointLabel: wpPrimary.label,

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
    stallWarning: false,
    stallWarningTimer: 0,
    lowAltWarning: false,
    lowAltWarningTimer: 0,
    rwrToneCooldown: 0,
    bingoFuel: false,

    primaryDestroyed: false,
    groundKills: 0,
    airKills: 0,
    friendlyHits: 0,

    ended: false,
    endOutcomeCode: 0,
    endPilotStatus: 0,
    endReason: '',
  };
}
