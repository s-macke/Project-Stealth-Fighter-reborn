/**
 * Authentic C64 Mission Generator implementing `disasm/br.asm` (`BR_BRIEFING_MAIN` $5C00-$5EED)
 * directly from all 138 handcrafted MicroProse missions (`missions.json`), 25 named airbases
 * & carriers (`$8399`), exact per-mission default 4-bay loadouts (`$8B72`), exact enemy
 * fighter/AEW/SAM profiles (`$8767`/`$89DF`/`$8A94`), and verified `in.asm` friendly airspace boxes.
 */

import type { BrAirbase, BrMissionRecord, GameAssets } from '../assets';
import {
  LANDING_MODE_NAMES,
  QUALITY_NAMES,
  REQUIRED_RECON_FILM,
  REGION_NAMES,
  TENSION_NAMES,
  type GeneratedMission,
  type MissionSetupConfig,
} from './types';

/**
 * Exact C64 half-open unsigned byte range check (`m.asm:$3EFC-$3F14`), handling
 * wrap-around boxes like North Cape Box 0 (`x_hi_min: 252, x_hi_max: 92`).
 */
function inUnsignedRange(val: number, min: number, max: number): boolean {
  if (min <= max) {
    return val >= min && val < max;
  }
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

function selectBrMission(
  assets: GameAssets,
  config: MissionSetupConfig,
  lastMissionId?: number
): BrMissionRecord {
  const all = assets.missions.missions;

  // Exact br.asm:$5C05-$5C1A: Training (region == 0) maps category 0/1/2 -> mission types 11/4/19 (#2/#1/#3)
  if (config.region === 0) {
    const trainMtypes = [11, 4, 19];
    const targetMt = trainMtypes[Math.min(2, config.category)] ?? 11;
    const exact = all.find((m) => m.region === 0 && m.mission_type === targetMt);
    if (exact) return exact;
  }

  // Exact br.asm:$5C1D-$5CA4: filter by region, category (0 = A/A mt 0..4, 1 = Strike mt 5..22), and tension bitmask!
  const wantAirAir = config.category === 0;
  const tensionBit = 1 << Math.max(0, Math.min(2, config.tension));

  let candidates = all.filter(
    (m) =>
      m.region === config.region &&
      m.is_air_to_air === wantAirAir &&
      (m.tension_mask & tensionBit) !== 0
  );
  if (candidates.length === 0) {
    candidates = all.filter((m) => m.region === config.region && m.is_air_to_air === wantAirAir);
  }
  if (candidates.length === 0) {
    candidates = all.filter((m) => m.region === config.region);
  }
  // Avoid repeating immediately previous mission (`CMP D_8E6E` at br.asm:$5C5D)
  if (lastMissionId && candidates.length > 1) {
    candidates = candidates.filter((m) => m.id !== lastMissionId);
  }

  return candidates[Math.floor(Math.random() * candidates.length)] ?? all[0];
}

function findNearestRunwayIndex(
  theater: GameAssets['theaters'][number],
  x: number,
  y: number
): number {
  let bestIdx = 0;
  let bestDist = Infinity;
  for (const rw of theater.runways) {
    if (rw.x === 0 && rw.y === 0) continue;
    let dx = Math.abs(rw.x - x);
    let dy = Math.abs(rw.y - y);
    if (dx > 32768) dx = 65536 - dx;
    if (dy > 32768) dy = 65536 - dy;
    const d = Math.hypot(dx, dy);
    if (d < bestDist) {
      bestDist = d;
      bestIdx = rw.index;
    }
  }
  return bestIdx;
}

export function generateMission(
  assets: GameAssets,
  config: MissionSetupConfig,
  lastMissionId?: number
): GeneratedMission {
  const theater = assets.theaters[config.region] ?? assets.theaters[0];
  const rec = selectBrMission(assets, config, lastMissionId);

  const airbaseById = new Map<number, BrAirbase>();
  for (const b of assets.missions.airbases) {
    airbaseById.set(b.id, b);
  }
  const tkBase = airbaseById.get(rec.takeoff_base_id) ?? assets.missions.airbases[0];
  const ldBase = airbaseById.get(rec.landing_base_id) ?? tkBase;

  const takeoffRunwayIndex = findNearestRunwayIndex(theater, tkBase.x, tkBase.y);
  // Exact C64 heading byte ($CF81: 0..255 -> 0..2PI radians, 0=North, 128=South)
  const takeoffHeading = (tkBase.heading_byte / 256) * Math.PI * 2;

  // Resolve primary target coordinates from `j0`-`j4` slot (`target_slot = target_entity_id - 4`)
  // or from `br`'s target area box (`$8611`) / hostile pool for air-to-air missions
  const hasAreaBox =
    rec.area_box &&
    (rec.area_box.x_hi_min !== 0 || rec.area_box.x_hi_max !== 0 || rec.area_box.y_hi_min !== 0);

  let primaryX = tkBase.x;
  let primaryY = tkBase.y;
  let primaryTargetSlot = rec.target_slot;
  let primaryTargetName = rec.target_desc.slice(0, 32).toUpperCase();

  const exactGroundTarget =
    rec.target_slot >= 0 ? theater.targets.find((t) => t.slot === rec.target_slot) : undefined;

  if (exactGroundTarget && exactGroundTarget.x !== 0 && !(rec.is_recon && hasAreaBox)) {
    primaryX = exactGroundTarget.x;
    primaryY = exactGroundTarget.y;
    const tile = theater.tiles[exactGroundTarget.tile_id];
    if (tile) {
      for (const p of [...tile.pass1_objects, ...tile.pass2_objects]) {
        const obj = assets.worldObjectByAddr[config.region]?.get(p.model_addr.toUpperCase());
        if (obj && obj.target_index >= 2) {
          primaryTargetName = obj.name;
          break;
        }
      }
    }
  } else if (hasAreaBox) {
    primaryX = Math.round(((rec.area_box.x_hi_min + rec.area_box.x_hi_max) * 0.5) * 256);
    primaryY = Math.round(((rec.area_box.y_hi_min + rec.area_box.y_hi_max) * 0.5) * 256);
  } else {
    // Air-to-air patrol area: aim toward hostile heartland
    const hostile = theater.targets.find(
      (t) => t.alive_initially && t.is_hostile_flag && !isPointInFriendlyBox(assets, config.region, t.x, t.y)
    );
    if (hostile) {
      primaryX = hostile.x;
      primaryY = hostile.y;
    }
  }

  // Pick a distinct hostile ground site as secondary target of opportunity, resolving its real 3D model name
  const resolveTargetModelName = (target: typeof theater.targets[number]): string | null => {
    const tile = theater.tiles[target.tile_id];
    if (!tile) return null;
    const byAddr = assets.worldObjectByAddr[config.region];
    for (const pass of [tile.pass1_objects, tile.pass2_objects]) {
      const pl = pass[target.mask_bit_index];
      const obj = pl && byAddr?.get(pl.model_addr.toUpperCase());
      if (obj && obj.target_index >= 2) return obj.name;
    }
    for (const pl of [...tile.pass1_objects, ...tile.pass2_objects]) {
      const obj = byAddr?.get(pl.model_addr.toUpperCase());
      if (obj && obj.target_index >= 2) return obj.name;
    }
    return null;
  };
  const allHostileCandidates = theater.targets.filter(
    (t) =>
      t.alive_initially &&
      t.is_hostile_flag &&
      t.slot !== primaryTargetSlot &&
      !isPointInFriendlyBox(assets, config.region, t.x, t.y)
  );
  const namedCandidates = allHostileCandidates.filter((t) => resolveTargetModelName(t) !== null);
  const secondaryPool = namedCandidates.length > 0 ? namedCandidates : allHostileCandidates;
  const secondary =
    secondaryPool[Math.floor(Math.random() * secondaryPool.length)] ??
    theater.targets.find((t) => t.alive_initially) ??
    theater.targets[0];
  const secondaryTargetName = resolveTargetModelName(secondary) ?? 'OPPORTUNITY TARGET';

  // Exact C64 Defense Profile (`br.asm:$5D66-$5DC9`, tables `$8767` & `$89DF` & `$8752`)
  const tq = Math.max(0, Math.min(2, config.tension)) * 3 + Math.max(0, Math.min(2, config.enemyQuality));
  const def = assets.missions.defense_profiles[config.region]?.[tq];
  const enemyFighterId = def?.fighter_id ?? 7;

  // Heavy/target aircraft ID: for A/A mission types 0..3 read `$8752` (clamped >= 2 for `za`-`ze`);
  // otherwise use AEW Il-76 (`3`) if `def.has_aew`, else default heavy
  let enemyHeavyId = 4;
  if (rec.mission_type < 4) {
    const rawTargetAc = assets.missions.air_to_air_targets[config.region]?.[rec.mission_type] ?? 4;
    enemyHeavyId = Math.max(2, rawTargetAc); // C64 st.asm:$8960 clamps IDs < 2 (Tu-95D) to 2 (`za`)
  } else if (def?.has_aew) {
    enemyHeavyId = 3; // Il-76 Mainstay AEW&C
  } else {
    enemyHeavyId = config.region === 2 ? 5 : 4;
  }

  // Exact C64 Day/Night selection (`br.asm:$5EC9-$5ED6`, `D_5EEE`)
  const isNight = rec.night_eligible && Math.random() < 0.5;

  // Exact C64 4-Bay Default Weapons Loadout (`br.asm:$5EAF-$5EC6`, `$8B72`)
  const bayWeapons: [number, number, number, number] = [
    rec.default_bays[0] ?? 0,
    rec.default_bays[1] ?? 1,
    rec.default_bays[2] ?? 5,
    rec.default_bays[3] ?? 6,
  ];

  // Authentic Mission Briefing + Flight Plan (`st.asm:$34B6-$35DB`)
  const briefingLines = [
    rec.full_briefing,
    ...(rec.is_recon ? [`WEB ALTIMETER: 12,740–15,290 ft in the photo area. Hold Space with the camera selected. Return to base with ${REQUIRED_RECON_FILM} units of target film.`] : []),
    `SECONDARY OPPORTUNITY: ${secondaryTargetName} (GRID ${secondary.world_col},${secondary.world_row})`,
    ...(config.region > 0 && config.tension === 0
      ? ['COLD WAR ROE: Engage only assigned primary/secondary targets or units locking onto you.']
      : []),
    `TAKEOFF: From ${tkBase.name}`,
    `LANDING: At ${ldBase.name}`,
    `TIME: This will be a ${isNight ? 'night' : 'day'} mission (${TENSION_NAMES[config.tension]} / ${LANDING_MODE_NAMES[config.landingMode]})`,
    `FUEL: Minimum required: ${(rec.min_fuel * 100).toLocaleString()} lbs`,
  ];

  // Authentic Intelligence Briefing (`st.asm:$32B4-$334D`)
  const samList = def && def.sam_system_names.length > 0 ? def.sam_system_names.join(', ') : 'SA-2, SA-5';
  const fighterLabel = def?.fighter_name || assets.aircraftById.get(enemyFighterId)?.name || 'MiG-23 Flogger';
  const heavyLabel = assets.aircraftById.get(enemyHeavyId)?.name ?? 'An-72 Coaler';

  const radarType = def?.radar_type ?? (def?.has_radar_net ? 'pulse' : 'doppler');
  const intelSummary = [
    `THEATER: ${REGION_NAMES[config.region].toUpperCase()} — MISSION #${rec.id} (TYPE ${rec.mission_type})`,
    `RADAR NETWORK: Enemy air defenses include ${radarType} radars controlling ${samList}.`,
    `SAM DEFENSES: Confirmed deployments of ${samList}.`,
    `INTERCEPTORS: Expect ${fighterLabel} fighters flown by ${QUALITY_NAMES[config.enemyQuality].toLowerCase()} pilots.`,
    `AIRBORNE SUPPORT: ${def?.has_aew ? 'Il-76 Mainstay AEW&C radar plane IS on station!' : `Patrol aircraft (${heavyLabel}) in sector; no AEW&C reported.`}`,
    'STEALTH ADVISORY: Keep weapons bay & landing gear closed; A/A mode, ECM & IRJ increase radar signature.',
  ];

  return {
    missionId: rec.id,
    missionType: rec.mission_type,
    config: { ...config },
    isNight,
    isAirToAir: rec.is_air_to_air,
    isRecon: rec.is_recon,
    minFuelRating: rec.min_fuel,
    codeName: `#${rec.id} ${REGION_NAMES[config.region].toUpperCase()}`,
    fullBriefingText: rec.full_briefing,
    primaryTargetSlot,
    primaryTargetName,
    primaryX,
    primaryY,
    areaBox: hasAreaBox ? rec.area_box : null,
    secondaryTargetSlot: secondary.slot,
    secondaryTargetName,
    secondaryX: secondary.x,
    secondaryY: secondary.y,
    takeoffRunwayIndex,
    takeoffBaseName: tkBase.name,
    takeoffX: tkBase.x,
    takeoffY: tkBase.y,
    takeoffHeading,
    takeoffIsCarrier: tkBase.is_carrier,
    landingBaseName: ldBase.name,
    landingX: ldBase.x,
    landingY: ldBase.y,
    enemyHeavyId,
    enemyFighterId,
    bayWeapons,
    intelSummary,
    briefingLines,
  };
}
