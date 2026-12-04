/**
 * Stealth / RCS, Radar & SAM Net, Countermeasures, Weapons Release, Enemy AI,
 * and Ground Destruction Engine verified against `disasm/m.asm`, `sb.asm`, and `mr.asm`.
 */

import type { GameAssets, WeaponDef } from '../assets';
import {
  GROUND_Z,
  SPEED_TO_WORLD_UNITS,
  shortestAngleDiff,
  triggerCrash,
  wrapAngle,
  wrapWorldCoord,
  wrappedCoordDelta,
} from './flightPhysics';
import type {
  EnemyAircraftEntity,
  FlightSimState,
  GroundTargetState,
} from './simState';

// Exact C64 10-entry stealth RCS scale table (m.asm:$3F9F-$3FA8, indexed by stealthBars-1 = 0..9)
const RCS_SCALE_TBL = [1, 2, 3, 5, 7, 9, 11, 13, 15, 17] as const;
// Exact C64 15-entry range attenuation table (m.asm:$3FA8-$3FB6)
const RANGE_ATTEN_TBL = [17, 27, 17, 13, 10, 8, 6, 4, 3, 2, 1, 1, 1, 1, 1] as const;

export interface CombatCallbacks {
  onWeaponFire?: (kind: 'cannon' | 'missile' | 'bomb' | 'camera' | 'fuel') => void;
  onExplosion?: () => void;
  onSamAlert?: (urgent: boolean) => void;
  onHitPlayer?: () => void;
}

export function wrappedDelta(a: number, b: number): number {
  return wrappedCoordDelta(a, b);
}

function pushRadioLog(state: FlightSimState, msg: string): void {
  state.radioLog.push(msg.slice(0, 17));
  if (state.radioLog.length > 5) state.radioLog.shift();
}

export function findGroundTargetBySlot(
  state: FlightSimState,
  slot: number
): GroundTargetState | undefined {
  return state.groundTargets.find((t) => t.slot === slot);
}

function computeAltitudeRcsTerm(z: number): number {
  // Verified C64 bell-shaped altitude RCS table (cd:$E95B/$E961/$E967)
  if (z < 39) return 0;
  if (z < 135) return 1;
  if (z < 256) return 2;
  if (z < 1024) return 3;
  if (z < 2048) return 2;
  if (z < 4050) return 1;
  return 0;
}

export function stepCombatAndStealth(
  assets: GameAssets,
  state: FlightSimState,
  rawDt: number,
  fireCannonHeld: boolean,
  cb?: CombatCallbacks
): void {
  if (state.paused || state.ended) return;
  const dt = Math.min(Math.max(rawDt, 0.001), 0.05) * state.timeCompression;

  // 1. Step ECM / IRJ overheat-cooldown & timed Decoy (mr.asm:$F457-$F4DA)
  const tickRate = 7.0;
  if (state.damageJammers) {
    state.ecmActive = false;
    state.irJammerActive = false;
  } else {
    if (state.ecmActive) {
      state.ecmHeat += tickRate * dt;
      if (state.ecmHeat >= 40) {
        state.ecmActive = false;
        state.ecmCooling = true;
        state.hudMessage = 'ECM OVERHEATED — COOLING DOWN';
        state.hudMessageTimer = 2.5;
      }
    } else if (state.ecmHeat > 0) {
      state.ecmHeat = Math.max(0, state.ecmHeat - tickRate * 2 * dt);
      if (state.ecmHeat <= 0) state.ecmCooling = false;
    }

    if (state.irJammerActive) {
      state.irjHeat += tickRate * dt;
      if (state.irjHeat >= 33) {
        state.irJammerActive = false;
        state.irjCooling = true;
        state.hudMessage = 'IR JAMMER OVERHEATED — COOLING DOWN';
        state.hudMessageTimer = 2.5;
      }
    } else if (state.irjHeat > 0) {
      state.irjHeat = Math.max(0, state.irjHeat - tickRate * 2 * dt);
      if (state.irjHeat <= 0) state.irjCooling = false;
    }
  }

  if (state.decoyActive) {
    state.decoyTimer -= dt;
    if (state.decoyTimer <= 0) {
      state.decoyActive = false;
      state.decoyTimer = 0;
      state.hudMessage = 'TOWED DECOY EXPENDED';
      state.hudMessageTimer = 2.0;
    }
  }

  // 2. Exact C64 Stealth RCS visibility meter (sb.asm:$B960-$B9C5: Y = 0..9 -> $C6 = Y+1 = 1..10)
  let y = 0;
  if (state.speedBrake) y += 3;
  if (state.flapsDown) y += 3;
  if (state.bayDoorsOpen) y += 6;
  if (state.damageFlightCtrl || state.damageBayDoors || state.damageJammers || state.fuelLeak > 0) {
    y += 1;
  }
  // Verified sb.asm:$B980-$B990: active ECM/Decoy (+2) & IRJ (+1) INCREASE radar/IR visibility!
  if (state.ecmActive || state.decoyActive) y += 2;
  if (state.irJammerActive) y += 1;
  y += computeAltitudeRcsTerm(state.z);
  if (state.engineRunning) {
    if (state.engineState >= 32) y += 2;
    else if (state.engineState >= 28) y += 1;
  }
  state.stealthBars = Math.max(1, Math.min(10, y + 1));

  // 3. Radar & SAM site detection sweep (m.asm:$3BD7-$3EEF)
  if (state.globalSamCooldown > 0) {
    state.globalSamCooldown = Math.max(0, state.globalSamCooldown - dt);
  }

  let highestAlert = 0;
  let closestThreatBearing: number | null = null;
  let closestThreatDist = Infinity;
  let activeSams = 0;
  for (const p of state.projectiles) {
    if (p.kind === 'enemy_sam') activeSams += 1;
  }
  const maxActiveSams = 1 + state.mission.config.tension;

  const rcsScale = RCS_SCALE_TBL[state.stealthBars - 1];
  const playerXHi = (Math.floor(state.x) >> 8) & 0xff;
  const playerYHi = (Math.floor(state.y) >> 8) & 0xff;
  const playerZHi = (Math.floor(state.z) >> 8) & 0xff;

  // C64 m.asm:$3C40-$3C45 skips the entire radar/SAM loop inside friendly airspace!
  if (!state.inFriendlyAirspace && !state.onGround) {
    for (const site of state.groundTargets) {
      if (!site.alive || !site.isHostile || !site.isSamSite) continue;
      const dx = wrappedDelta(state.x, site.x);
      const dy = wrappedDelta(state.y, site.y);
      const dist = Math.hypot(dx, dy);

      const maxRadarRange = Math.max(site.samMaxRange * 1.4, (7 + state.mission.config.tension * 2) * 1024);
      if (dist > maxRadarRange) {
        site.lockLevel = 0;
        continue;
      }

      // Terrain masking zone check (m.asm:$3C5B-$3C80) + nap-of-the-earth horizon masking
      let terrainMasked = state.z < 36 && dist > 1600;
      if (!terrainMasked && site.maskZoneIdx >= 0) {
        const mz = state.terrainMaskZones[site.maskZoneIdx];
        if (
          mz &&
          playerZHi < mz.maxZHi &&
          playerXHi >= mz.xHiMin &&
          playerXHi <= mz.xHiMax &&
          playerYHi >= mz.yHiMin &&
          playerYHi <= mz.yHiMax
        ) {
          terrainMasked = true;
        }
      }
      if (terrainMasked) {
        site.lockLevel = 0;
        continue;
      }

      state.radarChecksInRange += dt;

      // Exact C64 log-domain return score: (gain * rcsScale / 32) * rangeAtten vs randomized threshold
      const distBucket = Math.min(14, Math.floor(dist / 768));
      const rangeAtten = RANGE_ATTEN_TBL[distBucket];
      const effectiveGain = site.lockLevel >= 30 ? Math.max(site.radarGain, 8) : site.radarGain;
      const signal = ((effectiveGain * (14 + state.mission.config.enemyQuality * 4) * rcsScale) / 32) * rangeAtten;
      const threshold = 92 - state.mission.config.tension * 10 - state.mission.config.enemyQuality * 8;

      if (signal >= threshold) {
        state.radarChecksDetected += dt;
        site.lockLevel = Math.min(100, site.lockLevel + (14 + state.mission.config.enemyQuality * 6) * dt);
        // Fixed wrapped bearing from player -> site: (-dx, -dy)
        const bearing = wrapAngle(Math.atan2(-dx, -dy));
        if (dist < closestThreatDist) {
          closestThreatDist = dist;
          closestThreatBearing = bearing;
        }
        if (site.lockLevel >= 28) highestAlert = Math.max(highestAlert, 1);
        if (site.lockLevel >= 65) highestAlert = Math.max(highestAlert, 2);

        // SAM Launch check with global cooldown ($5609) & incrementing activeSams!
        if (
          site.lockLevel >= 90 &&
          state.globalSamCooldown <= 0 &&
          activeSams < maxActiveSams &&
          dist <= site.samMaxRange &&
          state.z <= site.samMaxAlt
        ) {
          state.globalSamCooldown = 11 - state.mission.config.tension * 2.5;
          site.lockLevel = 55;
          spawnEnemySam(state, site);
          activeSams += 1;
          highestAlert = 3;
          state.hudMessage = site.samIsIr
            ? 'WARNING! IR SAM LAUNCH — IRJ (I) / FLARES (V)!'
            : 'WARNING! RADAR SAM LAUNCH — ECM (E) / DECOY (Y)!';
          state.hudMessageTimer = 3.5;
          pushRadioLog(state, 'SAM LAUNCH WARN!');
          cb?.onSamAlert?.(true);
        }
      } else {
        // C64 resets undetected site tracking cleanly
        site.lockLevel = Math.max(0, site.lockLevel - 25 * dt);
      }
    }
  } else {
    for (const site of state.groundTargets) {
      site.lockLevel = 0;
    }
  }

  const incomingThreat = state.projectiles.some(
    (p) => p.kind === 'enemy_sam' || p.kind === 'enemy_aam'
  );
  state.incomingMissileWarning = incomingThreat;
  if (incomingThreat) highestAlert = 3;

  if (highestAlert >= 2 && state.rwrAlertLevel < 2) {
    cb?.onSamAlert?.(highestAlert === 3);
  }
  state.rwrAlertLevel = highestAlert;
  state.rwrThreatBearing = closestThreatBearing;

  // 4. Enemy Aircraft Spawner (suppressed inside friendly airspace, spawns at nearest hostile airbase!)
  const maxEnemies = state.mission.config.region === 0 ? 1 : 2 + Math.min(1, state.mission.config.tension);
  let activeEnemyCount = 0;
  for (const e of state.enemies) {
    if (e.active) activeEnemyCount += 1;
  }
  state.aiSpawnTimer -= dt;
  const allowSpawn =
    !state.onGround &&
    activeEnemyCount < maxEnemies &&
    state.aiSpawnTimer <= 0 &&
    (!state.inFriendlyAirspace || state.mission.isAirToAir);

  if (allowSpawn) {
    spawnEnemyAircraft(assets, state);
    state.aiSpawnTimer = 25 - state.mission.config.tension * 5;
  }

  // 5. Step Enemy Aircraft AI (radar-net vectored interceptors!)
  for (const enemy of state.enemies) {
    if (!enemy.active) continue;
    stepEnemyAircraft(state, enemy, dt, cb);
  }
  state.enemies = state.enemies.filter((e) => e.active);

  // 6. Cannon auto-fire
  if (state.cannonCooldown > 0) state.cannonCooldown -= dt;
  if (fireCannonHeld && !state.onGround && state.cannonAmmo > 0 && state.cannonCooldown <= 0) {
    fireCannonRound(state);
    cb?.onWeaponFire?.('cannon');
  }

  // 7. Step Projectiles & Collisions
  stepProjectiles(assets, state, dt, cb);

  // 8. Step Effects
  for (const fx of state.effects) {
    fx.age += dt;
  }
  state.effects = state.effects.filter((fx) => fx.age < fx.duration);
}

function spawnEnemySam(state: FlightSimState, site: GroundTargetState): void {
  const dx = wrappedDelta(state.x, site.x);
  const dy = wrappedDelta(state.y, site.y);
  const hdg = wrapAngle(Math.atan2(dx, dy));
  const speed = 78 * SPEED_TO_WORLD_UNITS;
  state.projectiles.push({
    id: state.nextEntityId++,
    kind: 'enemy_sam',
    weaponName: site.samIsIr ? 'SA-9/13 IR SAM' : 'SA-6/SA-10 SAM',
    weaponId: -1,
    x: site.x,
    y: site.y,
    z: GROUND_Z + 4,
    vx: Math.sin(hdg) * speed,
    vy: Math.cos(hdg) * speed,
    vz: 38,
    heading: hdg,
    speed,
    ttl: 14,
    targetEnemyId: null,
    targetGroundSlot: null,
    isGuided: true,
    armorHitMask: 0xff,
    minReleaseAlt: 0,
    maxReleaseAlt: 9999,
    releaseAlt: GROUND_Z,
    homingType: site.samIsIr ? 'ir' : 'radar',
  });
}

function spawnEnemyAircraft(assets: GameAssets, state: FlightSimState): void {
  const spawnFighter = Math.random() < 0.72 || state.enemies.some((e) => !e.isFighter);
  const acId = Math.max(2, spawnFighter ? state.mission.enemyFighterId : state.mission.enemyHeavyId);
  const model = assets.aircraftById.get(acId);

  // C64 FIND_NEAREST_AIRBASE ($C7B2): prefer nearest hostile runway if within 8500 units, else ahead of player
  let spawnX = wrapWorldCoord(state.x + Math.sin(state.heading) * 4800);
  let spawnY = wrapWorldCoord(state.y + Math.cos(state.heading) * 4800);
  let bestBaseDist = 8500;
  for (const rw of state.theater.runways) {
    if (rw.x === 0 && rw.y === 0) continue;
    if (rw.index === state.mission.takeoffRunwayIndex) continue;
    const d = Math.hypot(wrappedDelta(rw.x, state.x), wrappedDelta(rw.y, state.y));
    if (d > 1800 && d < bestBaseDist) {
      bestBaseDist = d;
      spawnX = rw.x;
      spawnY = rw.y;
    }
  }

  const ez = Math.max(120, Math.min(1800, state.z + (Math.random() - 0.5) * 240));
  const toPlayer = wrapAngle(Math.atan2(wrappedDelta(state.x, spawnX), wrappedDelta(state.y, spawnY)));

  state.enemies.push({
    id: state.nextEntityId++,
    active: true,
    aircraftId: acId,
    name: model?.name ?? (spawnFighter ? 'MiG-23 Flogger' : 'Tu-95D Bear'),
    isFighter: spawnFighter,
    x: spawnX,
    y: spawnY,
    z: ez,
    heading: toPlayer,
    pitch: 0,
    roll: 0,
    speed: spawnFighter ? 46 + state.mission.config.enemyQuality * 5 : 32,
    hp: spawnFighter ? 2 : 3,
    fireCooldown: 8,
  });

  state.hudMessage = `AIR CONTACT: ${model?.name.toUpperCase() ?? 'BANDIT'} SCRAMBLED`;
  state.hudMessageTimer = 3.5;
  pushRadioLog(state, `BANDIT: ${(model?.name ?? 'MIG').slice(0, 9)}`);
}

function stepEnemyAircraft(
  state: FlightSimState,
  enemy: EnemyAircraftEntity,
  dt: number,
  cb?: CombatCallbacks
): void {
  const dx = wrappedDelta(state.x, enemy.x);
  const dy = wrappedDelta(state.y, enemy.y);
  const dist = Math.hypot(dx, dy);

  if (dist > 15000) {
    enemy.active = false;
    return;
  }

  // Radar-net vectoring ($5C != 0) or close visual/radar pickup
  const vectoredByNet = enemy.isFighter && !state.onGround && state.rwrAlertLevel >= 1;
  const visualPickup = enemy.isFighter && !state.onGround && (dist < 2200 || (dist < 5200 && state.stealthBars >= 5));

  let desiredHdg = enemy.heading;
  let desiredZ = enemy.z;
  if (vectoredByNet || visualPickup) {
    desiredHdg = wrapAngle(Math.atan2(dx, dy));
    desiredZ = Math.max(80, state.z);
  } else {
    desiredHdg = wrapAngle(enemy.heading + 0.08 * dt);
  }

  const hdgErr = shortestAngleDiff(desiredHdg, enemy.heading);
  const turnMax = (enemy.isFighter ? 0.55 : 0.22) * dt;
  const turn = Math.max(-turnMax, Math.min(turnMax, hdgErr));
  enemy.heading = wrapAngle(enemy.heading + turn);
  enemy.roll = Math.max(-0.9, Math.min(0.9, hdgErr * 1.4));

  const dz = desiredZ - enemy.z;
  enemy.pitch = Math.max(-0.3, Math.min(0.3, dz * 0.002));

  const spd = enemy.speed * SPEED_TO_WORLD_UNITS;
  enemy.x = wrapWorldCoord(enemy.x + Math.sin(enemy.heading) * spd * dt);
  enemy.y = wrapWorldCoord(enemy.y + Math.cos(enemy.heading) * spd * dt);
  enemy.z = Math.max(60, Math.min(3600, enemy.z + spd * Math.sin(enemy.pitch) * 0.25 * dt));

  // Fighter AAM launch (C64 m.asm:$3E3D-$3E51: IR AAM at close range <= 1800, Radar AAM beyond!)
  if (enemy.fireCooldown > 0) enemy.fireCooldown -= dt;
  if (
    (vectoredByNet || visualPickup) &&
    enemy.fireCooldown <= 0 &&
    dist < 3400 &&
    dist > 500 &&
    Math.abs(hdgErr) < 0.45 &&
    state.mission.config.region > 0
  ) {
    enemy.fireCooldown = 14 - state.mission.config.enemyQuality * 2;
    const isIr = dist <= 1800;
    const mSpd = 84 * SPEED_TO_WORLD_UNITS;
    state.projectiles.push({
      id: state.nextEntityId++,
      kind: 'enemy_aam',
      weaponName: isIr ? 'AA-8 IR AAM' : 'AA-10 RADAR AAM',
      weaponId: -1,
      x: enemy.x,
      y: enemy.y,
      z: enemy.z,
      vx: Math.sin(enemy.heading) * mSpd,
      vy: Math.cos(enemy.heading) * mSpd,
      vz: 0,
      heading: enemy.heading,
      speed: mSpd,
      ttl: 11,
      targetEnemyId: null,
      targetGroundSlot: null,
      isGuided: true,
      armorHitMask: 0xff,
      minReleaseAlt: 0,
      maxReleaseAlt: 9999,
      releaseAlt: enemy.z,
      homingType: isIr ? 'ir' : 'radar',
    });
    state.hudMessage = isIr
      ? `IR MISSILE FROM ${enemy.name.toUpperCase()} — IRJ (I) / FLARES (V)!`
      : `RADAR MISSILE FROM ${enemy.name.toUpperCase()} — ECM (E) / CHAFF (C)!`;
    state.hudMessageTimer = 3.5;
    pushRadioLog(state, isIr ? 'IR AAM INBOUND!' : 'RDR AAM INBOUND!');
    cb?.onSamAlert?.(true);
  }
}

export function fireActiveBayWeapon(
  assets: GameAssets,
  state: FlightSimState,
  cb?: CombatCallbacks
): void {
  if (state.onGround || state.paused || state.ended) return;

  const bay = state.bays[state.activeBay];
  if (!bay || bay.weaponId < 0 || bay.ammo <= 0) {
    state.hudMessage = `BAY ${state.activeBay + 1} EMPTY — CYCLE BAY (TAB)`;
    state.hudMessageTimer = 2.0;
    return;
  }

  const wdef: WeaponDef | undefined = assets.weapons[bay.weaponId];
  if (!wdef) return;

  // Special: Active Internal Fuel Tank transfer (verified m.asm:$2931-$295C: +$1800 fuel & empties bay!)
  if (wdef.category === 'fuel_tank') {
    bay.ammo -= 1;
    if (bay.ammo <= 0) bay.weaponId = -1;
    state.fuel = Math.min(state.maxFuel, state.fuel + 0x1800);
    state.hudMessage = 'INTERNAL FUEL TANK TRANSFERRED (+15% FUEL, BAY EMPTY)';
    state.hudMessageTimer = 3.0;
    pushRadioLog(state, 'AUX FUEL XFER OK');
    cb?.onWeaponFire?.('fuel');
    return;
  }

  if (state.damageBayDoors) {
    state.hudMessage = 'WEAPONS BAY DOORS JAMMED BY BATTLE DAMAGE!';
    state.hudMessageTimer = 2.5;
    return;
  }

  // Special: 135mm/IR Recon Camera (validate exact C64 $CF86-$CF89 areaBox or target BEFORE opening bay doors!)
  if (wdef.category === 'camera') {
    const tgt = findGroundTargetBySlot(state, state.lockedGroundSlot);
    const box = state.mission.areaBox;
    const xHi = (Math.floor(state.x) >> 8) & 0xff;
    const yHi = (Math.floor(state.y) >> 8) & 0xff;
    const inAreaBox = Boolean(
      box && xHi >= box.x_hi_min && xHi <= box.x_hi_max && yHi >= box.y_hi_min && yHi <= box.y_hi_max
    );
    const nearTarget = Boolean(
      tgt && tgt.alive && Math.hypot(wrappedDelta(tgt.x, state.x), wrappedDelta(tgt.y, state.y)) <= 1600
    );
    const levelEnough = Math.abs(state.roll) < 0.35 && Math.abs(state.pitch) < 0.35;
    if ((!inAreaBox && !nearTarget) || state.z < 120 || state.z > 2500 || !levelEnough) {
      state.hudMessage = 'CAMERA: FLY LEVEL (<20°) OVER TARGET AREA AT 1,200–25,000 FT';
      state.hudMessageTimer = 2.8;
      return;
    }
    state.bayDoorsOpen = true;
    state.bayDoorTimer = 2.0;
    bay.ammo -= 1;
    const label = tgt?.name ?? state.mission.primaryTargetName;
    state.hudMessage = `RECON PHOTO CAPTURED: ${label}! RTB TO ${state.mission.landingBaseName}`;
    state.hudMessageTimer = 4.5;
    pushRadioLog(state, `PHOTO: ${label.slice(0, 10)}`);
    if (inAreaBox || tgt?.slot === state.mission.primaryTargetSlot) {
      state.primaryDestroyed = true;
      state.waypointIdx = 1;
      state.waypointX = state.mission.landingX;
      state.waypointY = state.mission.landingY;
      state.waypointLabel = state.mission.landingBaseName;
    }
    cb?.onWeaponFire?.('camera');
    return;
  }

  const isAam = wdef.category === 'air_to_air';
  const isGuided = wdef.is_guided;
  const isBomb = wdef.category === 'bomb_unguided';

  // Validate C64 limits BEFORE opening bay doors or expending ordnance
  if (isBomb && Math.abs(state.roll) > Math.PI * 0.5) {
    state.hudMessage = 'BOMB RELEASE BLOCKED — ROLL EXCEEDS 90°!';
    state.hudMessageTimer = 2.2;
    return;
  }
  const activePlayerMissiles = state.projectiles.filter((p) => p.kind === 'player_missile').length;
  const activePlayerBombs = state.projectiles.filter((p) => p.kind === 'player_bomb').length;
  if ((isAam || isGuided) && activePlayerMissiles >= 2) {
    state.hudMessage = 'MAX 2 MISSILES IN FLIGHT — WAIT FOR IMPACT';
    state.hudMessageTimer = 2.0;
    return;
  }
  if (isBomb && activePlayerBombs >= 1) {
    state.hudMessage = 'BOMB ALREADY IN FLIGHT';
    state.hudMessageTimer = 1.8;
    return;
  }

  // Open bay doors now that release is valid
  state.bayDoorsOpen = true;
  state.bayDoorTimer = 2.6;
  bay.ammo -= 1;
  cb?.onWeaponFire?.(isBomb ? 'bomb' : 'missile');

  // Find best air target in front hemisphere if firing AAM
  let targetEnemyId: number | null = null;
  if (isAam) {
    if (state.lockedEnemyId !== null && state.enemies.some((e) => e.id === state.lockedEnemyId)) {
      targetEnemyId = state.lockedEnemyId;
    } else {
      let bestDist = 7500;
      for (const e of state.enemies) {
        const dx = wrappedDelta(e.x, state.x);
        const dy = wrappedDelta(e.y, state.y);
        const d = Math.hypot(dx, dy);
        const brg = wrapAngle(Math.atan2(dx, dy));
        if (d < bestDist && Math.abs(shortestAngleDiff(brg, state.heading)) < 0.7) {
          bestDist = d;
          targetEnemyId = e.id;
        }
      }
    }
  }

  const baseSpeed = isAam
    ? 92 * SPEED_TO_WORLD_UNITS
    : isGuided
      ? 64 * SPEED_TO_WORLD_UNITS
      : Math.max(25, state.airspeed) * SPEED_TO_WORLD_UNITS;

  state.projectiles.push({
    id: state.nextEntityId++,
    kind: isAam || isGuided ? 'player_missile' : 'player_bomb',
    weaponName: wdef.hud_name,
    weaponId: wdef.id,
    x: state.x,
    y: state.y,
    z: Math.max(GROUND_Z + 2, state.z - 2),
    vx: Math.sin(state.heading) * baseSpeed,
    vy: Math.cos(state.heading) * baseSpeed,
    vz: isAam ? Math.sin(state.pitch) * baseSpeed * 0.25 : -10,
    heading: state.heading,
    speed: baseSpeed,
    ttl: isAam ? 10 : 18,
    targetEnemyId,
    targetGroundSlot: !isAam ? state.lockedGroundSlot : null,
    isGuided,
    // CRITICAL FIX: never use `|| 0xff`! AAMs have armor_hit_mask === 0 and cannot destroy ground armor!
    armorHitMask: wdef.armor_hit_mask_CF6D,
    minReleaseAlt: wdef.min_release_alt_CF5C,
    maxReleaseAlt: wdef.max_release_alt_CF64,
    releaseAlt: state.z,
    homingType: isAam ? (wdef.id === 0 ? 'ir' : 'radar') : 'none',
  });

  state.hudMessage = `${wdef.hud_name} AWAY! (${bay.ammo} LEFT)`;
  state.hudMessageTimer = 2.5;
}

function fireCannonRound(state: FlightSimState): void {
  state.cannonAmmo = Math.max(0, state.cannonAmmo - 1);
  state.cannonCooldown = 0.09;
  const spd = 115 * SPEED_TO_WORLD_UNITS;
  state.projectiles.push({
    id: state.nextEntityId++,
    kind: 'player_cannon',
    weaponName: '20MM VULCAN',
    weaponId: -1,
    x: state.x,
    y: state.y,
    z: Math.max(GROUND_Z + 1, state.z - 1),
    vx: Math.sin(state.heading) * Math.cos(state.pitch) * spd,
    vy: Math.cos(state.heading) * Math.cos(state.pitch) * spd,
    vz: Math.sin(state.pitch) * spd * 0.25,
    heading: state.heading,
    speed: spd,
    ttl: 2.0,
    targetEnemyId: null,
    targetGroundSlot: null,
    isGuided: false,
    // Cannon penetrates unarmored/light ground targets (classes 0..3 -> mask 0x0f), not heavy bunkers/runways
    armorHitMask: 0x0f,
    minReleaseAlt: 0,
    maxReleaseAlt: 9999,
    releaseAlt: state.z,
    homingType: 'none',
  });
}

function stepProjectiles(
  assets: GameAssets,
  state: FlightSimState,
  dt: number,
  cb?: CombatCallbacks
): void {
  const remaining = [];

  for (const p of state.projectiles) {
    p.ttl -= dt;
    if (p.ttl <= 0) continue;

    if (p.kind === 'player_missile' && p.isGuided) {
      if (p.targetEnemyId !== null) {
        const tgt = state.enemies.find((e) => e.id === p.targetEnemyId && e.active);
        if (tgt) {
          const dx = wrappedDelta(tgt.x, p.x);
          const dy = wrappedDelta(tgt.y, p.y);
          const dz = (tgt.z - p.z) * 4;
          const d3 = Math.max(1, Math.hypot(dx, dy, dz));
          p.vx = (dx / d3) * p.speed;
          p.vy = (dy / d3) * p.speed;
          p.vz = ((tgt.z - p.z) / Math.max(1, d3)) * p.speed;
          p.heading = wrapAngle(Math.atan2(dx, dy));
        }
      } else if (p.targetGroundSlot !== null) {
        const gt = findGroundTargetBySlot(state, p.targetGroundSlot);
        if (gt && gt.alive) {
          const dx = wrappedDelta(gt.x, p.x);
          const dy = wrappedDelta(gt.y, p.y);
          const dz = GROUND_Z - p.z;
          const dist2d = Math.max(1, Math.hypot(dx, dy));
          const timeToGo = Math.max(0.2, dist2d / p.speed);
          p.vx = (dx / dist2d) * p.speed;
          p.vy = (dy / dist2d) * p.speed;
          p.vz = Math.max(-p.speed * 0.45, dz / timeToGo);
          p.heading = wrapAngle(Math.atan2(dx, dy));
        }
      }
    } else if (p.kind === 'player_bomb') {
      p.vz -= 42 * dt; // Gravity in C64 Z units
    } else if (p.kind === 'enemy_sam' || p.kind === 'enemy_aam') {
      // Verified mr.asm:$F766-$F793: Decoy works against BOTH radar & IR missiles!
      const spoofedRadar =
        p.homingType === 'radar' &&
        (state.chaffTimer > 0 || state.ecmActive || state.decoyActive);
      const spoofedIr =
        p.homingType === 'ir' &&
        (state.flareTimer > 0 || state.irJammerActive || state.decoyActive);

      if ((spoofedRadar || spoofedIr) && Math.random() < 0.8 * dt) {
        p.isGuided = false;
        state.hudMessage = spoofedRadar ? 'MISSILE SPOOFED BY ECM/DECOY!' : 'IR MISSILE DECOYED!';
        state.hudMessageTimer = 2.5;
        pushRadioLog(state, 'MISSILE EVADED!');
      }

      if (p.isGuided) {
        const dx = wrappedDelta(state.x, p.x);
        const dy = wrappedDelta(state.y, p.y);
        const dz = state.z - p.z;
        const dist2d = Math.max(1, Math.hypot(dx, dy));
        const timeToGo = Math.max(0.15, dist2d / p.speed);
        const steer = 3.2 * dt;
        p.vx += ((dx / dist2d) * p.speed - p.vx) * Math.min(1, steer);
        p.vy += ((dy / dist2d) * p.speed - p.vy) * Math.min(1, steer);
        p.vz += (Math.max(-95, Math.min(95, dz / timeToGo)) - p.vz) * Math.min(1, steer);
      }
    }

    p.x = wrapWorldCoord(p.x + p.vx * dt);
    p.y = wrapWorldCoord(p.y + p.vy * dt);
    p.z += p.vz * dt;

    // Check enemy missile hit on player (with C64 hard-bank 90° evasion roll, mr.asm:$FA4D!)
    if (p.kind === 'enemy_sam' || p.kind === 'enemy_aam') {
      const distPlayer = Math.hypot(
        wrappedDelta(state.x, p.x),
        wrappedDelta(state.y, p.y),
        (state.z - p.z) * 4
      );
      if (distPlayer < 95) {
        const hardBank = Math.abs(Math.abs(state.roll) - Math.PI * 0.5) < 0.4;
        if (hardBank && Math.random() < 0.45) {
          state.hudMessage = 'HARD-BANK EVASION — MISSILE MISSED!';
          state.hudMessageTimer = 2.5;
          continue;
        }
        state.effects.push({ x: p.x, y: p.y, z: p.z, age: 0, duration: 1.0, kind: 'flak' });
        applyPlayerDamage(assets, state, p.kind === 'enemy_sam' ? 45 : 35, p.weaponName, cb);
        continue;
      }
      if (p.z <= GROUND_Z) {
        state.effects.push({ x: p.x, y: p.y, z: GROUND_Z + 2, age: 0, duration: 0.9, kind: 'explosion' });
        continue;
      }
      remaining.push(p);
      continue;
    }

    // Player projectile vs Enemy Aircraft
    let consumed = false;
    if (p.kind === 'player_missile' || p.kind === 'player_cannon') {
      for (const e of state.enemies) {
        if (!e.active) continue;
        const d = Math.hypot(wrappedDelta(e.x, p.x), wrappedDelta(e.y, p.y), (e.z - p.z) * 4);
        const hitRad = p.kind === 'player_cannon' ? 115 : 155;
        if (d < hitRad) {
          e.hp -= p.kind === 'player_cannon' ? 1 : 3;
          consumed = true;
          state.effects.push({ x: e.x, y: e.y, z: e.z, age: 0, duration: 1.1, kind: 'explosion' });
          cb?.onExplosion?.();
          if (e.hp <= 0) {
            e.active = false;
            if (state.lockedEnemyId === e.id) state.lockedEnemyId = null;
            if (state.mission.isAirToAir && !state.primaryDestroyed) {
              // Verified ng.asm:$A176: Primary air kill counts as Primary, not double-counted in airKills!
              state.primaryDestroyed = true;
              state.hudMessage = `PRIMARY INTERCEPT COMPLETE: ${e.name.toUpperCase()} DOWN! RTB!`;
              pushRadioLog(state, 'PRIMARY AIR KILL!');
              state.waypointIdx = 1;
              state.waypointX = state.mission.landingX;
              state.waypointY = state.mission.landingY;
              state.waypointLabel = state.mission.landingBaseName;
            } else {
              state.airKills += 1;
              state.hudMessage = `SPLASH ONE! ${e.name.toUpperCase()} DESTROYED!`;
              pushRadioLog(state, `SPLASH ${e.name.slice(0, 9)}`);
            }
            state.hudMessageTimer = 4.2;
          }
          break;
        }
      }
    }
    if (consumed) continue;

    // Player projectile vs Ground Impact (`CHECK_GROUND_TARGET_HIT` $8DA3)
    if (p.z <= GROUND_Z) {
      state.effects.push({ x: p.x, y: p.y, z: GROUND_Z + 2, age: 0, duration: 1.3, kind: 'explosion' });
      cb?.onExplosion?.();
      checkGroundImpact(state, p);
      continue;
    }

    remaining.push(p);
  }

  state.projectiles = remaining;
}

function checkGroundImpact(
  state: FlightSimState,
  p: {
    x: number;
    y: number;
    kind: string;
    weaponName: string;
    armorHitMask: number;
    minReleaseAlt: number;
    maxReleaseAlt: number;
    releaseAlt: number;
  }
): void {
  const maskBits = [0x7f, 0xbf, 0xdf, 0xef, 0xf7]; // C64 $8F90
  const blastRadius = p.kind === 'player_cannon' ? 105 : 220;

  for (const t of state.groundTargets) {
    if (!t.alive) continue;
    const dx = Math.abs(wrappedDelta(t.x, p.x));
    const dy = Math.abs(wrappedDelta(t.y, p.y));
    if (dx > Math.max(blastRadius, t.hitboxHalfX * 2.2) || dy > Math.max(blastRadius, t.hitboxHalfY * 2.2)) {
      continue;
    }

    // Verified C64 sb.asm:$8E41-$8E5B: release altitude envelope checked at impact
    if (
      p.kind !== 'player_cannon' &&
      (p.releaseAlt < p.minReleaseAlt || p.releaseAlt > p.maxReleaseAlt)
    ) {
      state.hudMessage = `${p.weaponName}: OUT OF RELEASE ALTITUDE ENVELOPE — MISSED!`;
      state.hudMessageTimer = 3.0;
      pushRadioLog(state, 'TARGET MISSED');
      return;
    }

    // Verified C64 sb.asm:$8E2B-$8E40: weapon armor vulnerability bitmask check!
    const armorBit = 1 << (t.armorClass & 7);
    if ((p.armorHitMask & armorBit) === 0) {
      state.hudMessage = `${p.weaponName} INEFFECTIVE AGAINST ${t.name}!`;
      state.hudMessageTimer = 3.0;
      pushRadioLog(state, 'HIT INEFFECTIVE');
      return;
    }

    // Target destroyed — clear WORLD_ALIVE_MASK bit so 3D renderer swaps in crater model!
    t.alive = false;
    const bitMask = maskBits[t.maskBitIndex] ?? 0x7f;
    if (state.aliveMask[t.worldRow] && state.aliveMask[t.worldRow][t.worldCol] !== undefined) {
      state.aliveMask[t.worldRow][t.worldCol] &= bitMask;
    }

    if (!t.isHostile) {
      state.friendlyHits += 1;
      state.hudMessage = `WARNING! FRIENDLY TARGET HIT (${t.name})!`;
      pushRadioLog(state, 'FRIENDLY HIT!');
      state.hudMessageTimer = 4.0;
    } else if (t.slot === state.mission.primaryTargetSlot && !state.primaryDestroyed) {
      // Verified ng.asm:$A17C: Primary target does NOT double-count into groundKills ($CF34)!
      state.primaryDestroyed = true;
      state.hudMessage = `PRIMARY TARGET DESTROYED: ${t.name}! RTB NOW!`;
      pushRadioLog(state, 'PRIME TARGET HIT!');
      state.hudMessageTimer = 5.5;
      state.waypointIdx = 1;
      state.waypointX = state.mission.landingX;
      state.waypointY = state.mission.landingY;
      state.waypointLabel = state.mission.landingBaseName;
    } else {
      state.groundKills += 1;
      state.hudMessage = `TARGET DESTROYED: ${t.name}!`;
      pushRadioLog(state, `HIT: ${t.name.slice(0, 11)}`);
      state.hudMessageTimer = 3.5;
    }
    return;
  }
}

function applyPlayerDamage(
  assets: GameAssets,
  state: FlightSimState,
  dmg: number,
  source: string,
  cb?: CombatCallbacks
): void {
  cb?.onHitPlayer?.();
  if (state.mission.config.landingMode === 0) {
    state.hudMessage = `HIT BY ${source} — NO-CRASH ARMOR ABSORBED DAMAGE`;
    state.hudMessageTimer = 3.0;
    return;
  }
  state.hullHp = Math.max(0, state.hullHp - dmg);
  if (state.hullHp <= 0) {
    triggerCrash(assets, state, `SHOT DOWN BY ${source}`, cb);
    return;
  }
  // Exact 4 C64 $83FA damage pairs: Flight Controls, Bay Doors, Fuel Leak, Jammers
  const r = Math.random();
  if (r < 0.25) {
    state.fuelLeak = Math.min(6, state.fuelLeak + 3);
    state.hudMessage = `HIT BY ${source}! FUEL TANK LEAK!`;
    pushRadioLog(state, 'DMG: FUEL LEAK');
  } else if (r < 0.5) {
    state.damageFlightCtrl = true;
    state.hudMessage = `HIT BY ${source}! FLIGHT CONTROLS DAMAGED!`;
    pushRadioLog(state, 'DMG: FLGT CNTL');
  } else if (r < 0.75) {
    state.damageBayDoors = true;
    state.hudMessage = `HIT BY ${source}! WEAPONS BAY DOORS JAMMED!`;
    pushRadioLog(state, 'DMG: BAY DOORS');
  } else {
    state.damageJammers = true;
    state.ecmActive = false;
    state.irJammerActive = false;
    state.hudMessage = `HIT BY ${source}! ECM/IR JAMMERS KNOCKED OUT!`;
    pushRadioLog(state, 'DMG: JAMMERS OUT');
  }
  state.hudMessageTimer = 4.0;
}

export function cycleLockedTarget(state: FlightSimState): void {
  if (state.targetMode === 'aa' && state.enemies.length > 0) {
    const curIdx = state.enemies.findIndex((e) => e.id === state.lockedEnemyId);
    const next = state.enemies[(curIdx + 1) % state.enemies.length];
    state.lockedTargetKind = 'air';
    state.lockedEnemyId = next.id;
    state.waypointX = next.x;
    state.waypointY = next.y;
    state.waypointLabel = next.name.toUpperCase();
    state.hudMessage = `A/A LOCK: ${next.name.toUpperCase()}`;
    state.hudMessageTimer = 2.5;
    return;
  }

  if (state.enemies.length > 0 && state.lockedTargetKind !== 'air') {
    const e = state.enemies[0];
    state.lockedTargetKind = 'air';
    state.lockedEnemyId = e.id;
    state.waypointX = e.x;
    state.waypointY = e.y;
    state.waypointLabel = e.name.toUpperCase();
    state.hudMessage = `AIR LOCK: ${e.name.toUpperCase()}`;
    state.hudMessageTimer = 2.5;
    return;
  }

  const aliveHostiles = state.groundTargets.filter((t) => t.alive && t.isHostile);
  if (aliveHostiles.length === 0) {
    state.lockedTargetKind = 'waypoint';
    state.waypointIdx = 1;
    state.waypointX = state.mission.landingX;
    state.waypointY = state.mission.landingY;
    state.waypointLabel = state.mission.landingBaseName;
    state.hudMessage = `WAYPOINT: ${state.waypointLabel}`;
    state.hudMessageTimer = 2.5;
    return;
  }

  aliveHostiles.sort((a, b) => {
    const da = Math.hypot(wrappedDelta(a.x, state.x), wrappedDelta(a.y, state.y));
    const db = Math.hypot(wrappedDelta(b.x, state.x), wrappedDelta(b.y, state.y));
    return da - db;
  });

  const curIdx = aliveHostiles.findIndex((t) => t.slot === state.lockedGroundSlot);
  const next = aliveHostiles[(curIdx + 1) % aliveHostiles.length];
  state.lockedTargetKind = 'ground';
  state.lockedEnemyId = null;
  state.lockedGroundSlot = next.slot;
  state.waypointX = next.x;
  state.waypointY = next.y;
  state.waypointLabel = next.name;
  state.hudMessage = `TARGET LOCK: ${next.name} (GRID ${next.worldCol},${next.worldRow})`;
  state.hudMessageTimer = 2.5;
}
