/**
 * Mission generator matching C64 `br.asm` + `in.asm` theater configurations.
 * Selects authentic takeoff base/carrier (with runway orientation), primary & secondary
 * targets from `j0`–`j4`, verified enemy aircraft pairing (`za`–`zm`), unsigned-wrap
 * friendly airspace boxes (including North Cape Box 0 [252..92]), and default 4-bay ordnance.
 */

import type { GameAssets } from '../assets';
import {
  LANDING_MODE_NAMES,
  QUALITY_NAMES,
  REGION_NAMES,
  TENSION_NAMES,
  type GeneratedMission,
  type MissionSetupConfig,
} from './types';

const CODE_NAMES = [
  'NIGHT HAWK',
  'BLACK EAGLE',
  'SILENT THUNDER',
  'SHADOW STRIKE',
  'PHANTOM LANCE',
  'IRON VEIL',
  'DARK HORIZON',
  'COBRA VEIL',
  'GHOST SABER',
  'STEALTH FURY',
];

// Verified against br.asm:$8767 (Persian Gulf has only F-4E [13] and F-5E [14])
const THEATER_AIRCRAFT: Record<number, { heavies: number[]; fighters: number[] }> = {
  0: { heavies: [4, 2], fighters: [7, 8] }, // Libya Training: An-72/Tu-95, MiG-23/25
  1: { heavies: [4, 3], fighters: [7, 8, 9] }, // Libya: An-72/Il-76, MiG-23/25/29
  2: { heavies: [5, 6], fighters: [13, 14] }, // Persian Gulf: P-3/C-130, F-4E/F-5E ONLY
  3: { heavies: [2, 3], fighters: [10, 11, 12] }, // North Cape: Tu-95/Il-76, MiG-31/Su-27/Yak-38
  4: { heavies: [3, 4], fighters: [9, 11, 7] }, // Central Europe: Il-76/An-72, MiG-29/Su-27/MiG-23
};

/**
 * Exact C64 half-open unsigned byte range check (`m.asm:$3EFC-$3F14`), handling
 * wrap-around boxes like North Cape Box 0 (`x_hi_min: 252, x_hi_max: 92`).
 */
function inUnsignedRange(val: number, min: number, max: number): boolean {
  if (min <= max) {
    return val >= min && val < max;
  }
  // Wraps around 255 -> 0 (e.g., North Cape Western Norway $FC..$5C)
  return val >= min || val < max;
}

export function isPointInFriendlyBox(
  assets: GameAssets,
  region: number,
  worldX: number,
  worldY: number
): boolean {
  const cfg = assets.missionConfigs.theater_configs[region];
  if (!cfg) return false;
  const xHi = (Math.floor(((worldX % 65536) + 65536) % 65536) >> 8) & 0xff;
  const yHi = (Math.floor(((worldY % 65536) + 65536) % 65536) >> 8) & 0xff;
  for (const b of cfg.friendly_airspace_boxes) {
    if (b.x_hi_min === 0 && b.x_hi_max === 0 && b.y_hi_min === 0 && b.y_hi_max === 0) {
      continue;
    }
    if (inUnsignedRange(xHi, b.x_hi_min, b.x_hi_max) && inUnsignedRange(yHi, b.y_hi_min, b.y_hi_max)) {
      return true;
    }
  }
  return false;
}

export function generateMission(
  assets: GameAssets,
  config: MissionSetupConfig
): GeneratedMission {
  const theater = assets.theaters[config.region] ?? assets.theaters[0];

  // Collect all friendly takeoff runways/carriers and pick one
  const friendlyRunways: number[] = [];
  for (let i = 0; i < theater.runways.length; i++) {
    const rw = theater.runways[i];
    if (rw.x === 0 && rw.y === 0) continue;
    if (isPointInFriendlyBox(assets, config.region, rw.x, rw.y)) {
      friendlyRunways.push(i);
    }
  }
  const takeoffIdx =
    friendlyRunways.length > 0
      ? friendlyRunways[Math.floor(Math.random() * friendlyRunways.length)]
      : 0;
  const takeoffRw = theater.runways[takeoffIdx] ?? theater.runways[0];

  // Align initial heading along the runway/carrier long axis (N-S vs E-W)
  const takeoffHeading = takeoffRw.half_y >= takeoffRw.half_x ? 0 : Math.PI / 2;

  const isAirToAir =
    (config.region === 0 && config.category === 1) ||
    (config.region > 0 && config.category === 0);

  // Collect alive hostile targets for primary & secondary objectives
  const hostileTargets = theater.targets.filter(
    (t) =>
      t.alive_initially &&
      t.is_hostile_flag &&
      !isPointInFriendlyBox(assets, config.region, t.x, t.y)
  );
  const pool =
    hostileTargets.length > 0
      ? hostileTargets
      : theater.targets.filter((t) => t.alive_initially);

  const primary = pool[Math.floor(Math.random() * pool.length)] ?? theater.targets[0];
  const otherPool = pool.filter((t) => t.slot !== primary.slot);
  const secondary = otherPool[Math.floor(Math.random() * otherPool.length)] ?? primary;

  // Determine target names from world objects in that tile, or properly read `target_types[i].name`
  const getTargetLabel = (slot: number, tileId: number): string => {
    const tile = theater.tiles[tileId];
    if (tile) {
      for (const p of [...tile.pass1_objects, ...tile.pass2_objects]) {
        const obj = assets.worldObjectByAddr[config.region]?.get(p.model_addr.toUpperCase());
        if (obj && obj.target_index >= 2) {
          return obj.name;
        }
      }
    }
    const types = theater.target_types;
    const fallback = types[(slot % Math.max(1, types.length - 1)) + 1];
    return fallback?.name ?? 'STRATEGIC SITE';
  };

  const primaryName = isAirToAir
    ? 'HOSTILE AIR PATROL'
    : getTargetLabel(primary.slot, primary.tile_id);
  const secondaryName = getTargetLabel(secondary.slot, secondary.tile_id);

  // Enemy aircraft selection
  const acSpec = THEATER_AIRCRAFT[config.region] ?? THEATER_AIRCRAFT[0];
  const enemyHeavyId = acSpec.heavies[Math.floor(Math.random() * acSpec.heavies.length)];
  const enemyFighterId = acSpec.fighters[Math.floor(Math.random() * acSpec.fighters.length)];

  const isRecon = !isAirToAir && config.tension === 0 && config.region > 0 && Math.random() < 0.4;

  // Default 4-bay loadout
  const bayWeapons: [number, number, number, number] = isAirToAir
    ? [0, 1, 1, 0]
    : isRecon
      ? [0, 6, 5, 16] // Cold War recon: Sidewinders + Paveway + Maverick + 135mm/IR Camera
      : [0, 2, 6, 5]; // Strike: Sidewinders + HARM + Paveway + Maverick

  // Verified br.asm:$5EC9-$5ED6: photo-recon is daylight; other missions (incl. training) 50% night
  const isNight = !isRecon && Math.random() < 0.45;
  const codeName = CODE_NAMES[Math.floor(Math.random() * CODE_NAMES.length)];
  const takeoffBaseName = takeoffRw.is_carrier
    ? 'USS CARRIER TASK FORCE'
    : `FRIENDLY AIRBASE #${takeoffIdx + 1}`;

  const fighterName = assets.aircraftById.get(enemyFighterId)?.name ?? 'MiG-23 Flogger';
  const heavyName = assets.aircraftById.get(enemyHeavyId)?.name ?? 'Tu-95D Bear';

  const catLabel =
    config.region === 0
      ? ['BOMBING PRACTICE', 'AIR-AIR PRACTICE', 'DRESS REHEARSAL'][config.category] ?? 'TRAINING'
      : config.category === 0
        ? 'AIR SUPERIORITY'
        : isRecon
          ? 'COVERT RECONNAISSANCE'
          : 'DEEP PENETRATION STRIKE';

  let dx = primary.x - takeoffRw.x;
  let dy = primary.y - takeoffRw.y;
  if (dx > 32768) dx -= 65536;
  if (dx < -32768) dx += 65536;
  if (dy > 32768) dy -= 65536;
  if (dy < -32768) dy += 65536;
  const distNm = Math.round(Math.hypot(dx, dy) / 650);

  // Mission distance / minimum required fuel rating ($CFBD: ~50..130, 100 lbs units)
  const minFuelRating = Math.max(55, Math.min(130, 50 + Math.round(distNm * 2.1)));

  const briefingLines = [
    `OPERATION ${codeName} — ${REGION_NAMES[config.region].toUpperCase()}`,
    `MISSION TYPE: ${catLabel} (${isNight ? 'NIGHT' : 'DAYLIGHT'})`,
    `WORLD TENSION: ${TENSION_NAMES[config.tension]} | LANDINGS: ${LANDING_MODE_NAMES[config.landingMode]}`,
    `DEPARTURE: ${takeoffBaseName} (GRID ${takeoffRw.world_col},${takeoffRw.world_row})`,
    `PRIMARY OBJECTIVE: ${primaryName} NEAR GRID ${primary.world_col},${primary.world_row} (~${distNm} NM)`,
    `SECONDARY TARGET: ${secondaryName} AT GRID ${secondary.world_col},${secondary.world_row}`,
    `MINIMUM RECOMMENDED FUEL: ${(minFuelRating * 100).toLocaleString()} LBS`,
    isAirToAir
      ? 'ORDERS: INTERCEPT & DOWN HOSTILE AIRCRAFT, THEN RETURN TO BASE.'
      : isRecon
        ? 'ORDERS: PHOTOGRAPH PRIMARY TARGET WITH 135MM/IR CAMERA & RTB.'
        : 'ORDERS: PENETRATE RADAR NET AT LOW RCS, DESTROY PRIMARY & RTB.',
  ];

  const samCount = theater.targets.filter((t) => t.alive_initially && t.is_hostile_flag).length;

  const intelSummary = [
    `THEATER: ${REGION_NAMES[config.region].toUpperCase()}`,
    `ENEMY PROFICIENCY: ${QUALITY_NAMES[config.enemyQuality].toUpperCase()}`,
    `PRIMARY INTERCEPTOR: ${fighterName.toUpperCase()}`,
    `PATROL / AEW AIRCRAFT: ${heavyName.toUpperCase()}`,
    `ACTIVE HOSTILE SITES & SAM NET: ${samCount} CONFIRMED INSTALLATIONS`,
    `DEFENSE ALERT: ${
      config.tension === 0
        ? 'PEACETIME RADAR WATCH — AVOID OVERFLIGHTS'
        : config.tension === 1
          ? 'HEIGHTENED SAM & INTERCEPTOR SCRAMBLES'
          : 'FULL WARTIME INTEGRATED AIR DEFENSE'
    }`,
    'TACTICAL NOTE: KEEP BAYS, FLAPS & BRAKES CLOSED; ECM/IRJ INCREASE RCS!',
  ];

  return {
    config: { ...config },
    isNight,
    isAirToAir,
    isRecon,
    minFuelRating,
    codeName,
    primaryTargetSlot: primary.slot,
    primaryTargetName: primaryName,
    primaryX: primary.x,
    primaryY: primary.y,
    secondaryTargetSlot: secondary.slot,
    secondaryTargetName: secondaryName,
    secondaryX: secondary.x,
    secondaryY: secondary.y,
    takeoffRunwayIndex: takeoffIdx,
    takeoffBaseName,
    takeoffX: takeoffRw.x,
    takeoffY: takeoffRw.y,
    takeoffHeading,
    takeoffIsCarrier: takeoffRw.is_carrier,
    enemyHeavyId,
    enemyFighterId,
    bayWeapons,
    intelSummary,
    briefingLines,
  };
}
