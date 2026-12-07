/**
 * Stealth / RCS, Radar & SAM Net, Countermeasures, Weapons Release, Enemy AI,
 * and Ground Destruction Engine verified against `disasm/m.asm`, `sb.asm`, and `mr.asm`.
 */

import { mountainContact, pointMountainContact } from './mountainTerrain';
import { REQUIRED_RECON_FILM } from '../state/types';
import type { GameAssets, WeaponDef } from '../assets';
import {
  C64_TICKS_PER_SEC,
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
  onRadarInRange?: () => void;
  onRadarSearch?: () => void;
  onRadarClear?: () => void;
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
  const realDt = Math.min(Math.max(rawDt, 0.001), 0.05);
  const dt = realDt * state.timeCompression;
  if (state.weaponReleasedTimer > 0) {
    state.weaponReleasedTimer = Math.max(0, state.weaponReleasedTimer - realDt);
  }
  if (state.launchPlumeTimer > 0) {
    state.launchPlumeTimer = Math.max(0, state.launchPlumeTimer - realDt);
  }
  if (state.gunSparkTimer > 0) {
    state.gunSparkTimer = Math.max(0, state.gunSparkTimer - realDt);
  }
  if (state.screenShakeTimer > 0) {
    state.screenShakeTimer = Math.max(0, state.screenShakeTimer - realDt);
  }
  if (state.borderFlashTimer > 0) {
    state.borderFlashTimer = Math.max(0, state.borderFlashTimer - realDt);
  }
  if (state.ejectSequenceTimer > 0) {
    state.ejectSequenceTimer = Math.max(0, state.ejectSequenceTimer - realDt);
    return;
  }

  // Track C64 IN_RECON_AREA ($05FF, mr.asm:$F9DB) transitions for authentic hd photo-area alerts
  if (state.mission.isRecon && state.mission.areaBox && !state.onGround) {
    const nowInZone = reconCameraConditions(state).inZone;
    if (nowInZone !== state.inReconArea) {
      state.inReconArea = nowInZone;
      state.hudMessage = nowInZone ? 'NOW OVER PHOTO AREA' : 'LEAVING PHOTO AREA';
      state.hudMessageTimer = 2.6;
      pushRadioLog(state, nowInZone ? 'OVER PHOTO AREA' : 'LEFT PHOTO AREA');
    }
  }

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
  if (state.bayDoorsOpen) y += 3;
  if (state.gearDown) y += 3;
  if (state.targetMode === 'aa') y += 6;
  if (
    state.damageFlightCtrl ||
    state.damageFlightCtrlTier > 0 ||
    state.damageBayDoors ||
    state.damageFireCtrl ||
    state.damageJammers ||
    state.damageDecoys ||
    state.fuelLeak > 0
  ) {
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
  let anyRadarInRange = false;
  let anyRadarDetected = false;
  let anyRadarLocked = false;
  let closestThreatBearing: number | null = null;
  let closestThreatAlert = 0;
  let closestThreatDist = Infinity;
  const considerRwrThreat = (alert: number, dist: number, bearing: number) => {
    if (alert > closestThreatAlert || (alert === closestThreatAlert && dist < closestThreatDist)) {
      closestThreatAlert = alert;
      closestThreatDist = dist;
      closestThreatBearing = bearing;
    }
  };
  let activeEnemyMissiles = 0;
  for (const p of state.projectiles) {
    if (p.kind === 'enemy_sam' || p.kind === 'enemy_aam') activeEnemyMissiles += 1;
  }
  const maxActiveMissiles = 1 + state.mission.config.tension;

  const rcsScale = RCS_SCALE_TBL[state.stealthBars - 1];
  const playerXHi = (Math.floor(state.x) >> 8) & 0xff;
  const playerYHi = (Math.floor(state.y) >> 8) & 0xff;
  const playerZHi = (Math.floor(state.z) >> 8) & 0xff;

  // C64 m.asm:$3C40-$3C45 skips the entire radar/SAM/airborne-radar loop inside friendly airspace!
  for (const site of state.groundTargets) site.emitting = false;
  if (!state.inFriendlyAirspace && !state.onGround) {
    for (const site of state.groundTargets) {
      if (!site.alive || !site.isHostile || !site.isSamSite) continue;
      const dx = wrappedDelta(state.x, site.x);
      const dy = wrappedDelta(state.y, site.y);
      const dist = Math.hypot(dx, dy);

      const maxRadarRange =
        site.radarMaxRange > 0
          ? site.radarMaxRange
          : Math.max(site.samMaxRange, 6 * 1024);
      if (dist > maxRadarRange) {
        site.lockLevel = 0;
        continue;
      }

      // Terrain masking zone check (m.asm:$3C5B-$3C80) + nap-of-the-earth horizon masking
      // Verified m.asm:$3C5B-$3C80: when playerZHi < maxZHi, the rect [xHiMin..xHiMax) x [yHiMin..yHiMax)
      // is the radar's unmasked low-alt visibility basin; OUTSIDE the rect is terrain-masked!
      let terrainMasked = state.z < 36 && dist > 1600;
      if (!terrainMasked && site.maskZoneIdx >= 0) {
        const mz = state.terrainMaskZones[site.maskZoneIdx];
        if (mz && playerZHi < mz.maxZHi) {
          const inX = mz.xHiMin <= mz.xHiMax
            ? playerXHi >= mz.xHiMin && playerXHi < mz.xHiMax
            : playerXHi >= mz.xHiMin || playerXHi < mz.xHiMax;
          const inY = mz.yHiMin <= mz.yHiMax
            ? playerYHi >= mz.yHiMin && playerYHi < mz.yHiMax
            : playerYHi >= mz.yHiMin || playerYHi < mz.yHiMax;
          if (!inX || !inY) {
            terrainMasked = true;
          }
        }
      }
      if (terrainMasked) {
        site.lockLevel = 0;
        continue;
      }

      site.emitting = !site.samIsIr;
      if (site.emitting) anyRadarInRange = true;
      state.radarChecksInRange += dt;

      // Exact C64 log-domain return score: (gain * rcsScale / 32) * rangeAtten vs threshold
      const distBucket = Math.min(14, Math.floor(dist / 768));
      const rangeAtten = RANGE_ATTEN_TBL[distBucket];
      const effectiveGain = site.lockLevel >= 30 ? Math.max(site.radarGain, 8) : site.radarGain;
      const signal = ((effectiveGain * (14 + state.mission.config.enemyQuality * 4) * rcsScale) / 32) * rangeAtten;
      const threshold = 92 - state.mission.config.tension * 10 - state.mission.config.enemyQuality * 8;

      if (signal >= threshold) {
        state.radarChecksDetected += dt;
        site.lockLevel = Math.min(100, site.lockLevel + (14 + state.mission.config.enemyQuality * 6) * dt);

        // SAM Launch check with shared global cooldown ($5609), missile cap ($F0A9),
        // and linked launcher count (sb.asm:$8EF5-$8F02: silenced if all linked launchers destroyed)
        const hasLaunchers = (site.statusByte & 0x0c) === 0 || site.linkedLaunchers > 0;
        if (
          site.samType !== 0 &&
          hasLaunchers &&
          site.lockLevel >= 90 &&
          state.globalSamCooldown <= 0 &&
          activeEnemyMissiles < maxActiveMissiles &&
          dist <= site.samMaxRange &&
          state.z <= site.samMaxAlt
        ) {
          state.globalSamCooldown = 11 - state.mission.config.tension * 2.5;
          site.lockLevel = 55;
          spawnEnemySam(state, site);
          activeEnemyMissiles += 1;
          highestAlert = 3;
          state.hudMessage = site.samIsIr
            ? 'WARNING! IR SAM LAUNCH — IRJ (I) / FLARES (V)!'
            : 'WARNING! RADAR SAM LAUNCH — ECM (E) / DECOY (Y)!';
          state.hudMessageTimer = 3.5;
          pushRadioLog(state, `${site.samName} LAUNCH!`);
          cb?.onSamAlert?.(true);
        }
      } else {
        site.lockLevel = Math.max(0, site.lockLevel - 25 * dt);
      }

      // RWR threat alert & bearing come ONLY from radar emitters (!samIsIr) that hold an active track/lock
      // (including smooth lock decay so the strobe doesn't flicker out while lockLevel >= 28).
      if (!site.samIsIr && site.lockLevel >= 28) {
        const siteAlert = site.lockLevel >= 65 ? 2 : 1;
        highestAlert = Math.max(highestAlert, siteAlert);
        anyRadarDetected = true;
        if (siteAlert >= 2) anyRadarLocked = true;
        considerRwrThreat(siteAlert, dist, wrapAngle(Math.atan2(-dx, -dy)));
      }
    }

    // Low-Altitude AAA / Flak defenses over hostile bases, depots, bunkers & warships (`z < 180` = <1,740 ft)
    state.aaaCooldown = Math.max(0, state.aaaCooldown - dt);
    if (state.mission.config.region > 0 && state.z < 180 && state.aaaCooldown <= 0) {
      let aaaSite: GroundTargetState | null = null;
      for (const site of state.groundTargets) {
        if (!site.alive || !site.isHostile) continue;
        if (
          site.armorClass !== 1 &&
          site.armorClass !== 2 &&
          site.armorClass !== 4 &&
          site.armorClass !== 6 &&
          site.armorClass !== 7
        ) continue;
        const d = Math.hypot(wrappedDelta(state.x, site.x), wrappedDelta(state.y, site.y));
        if (d < 750) {
          aaaSite = site;
          break;
        }
      }
      if (aaaSite) {
        state.aaaCooldown = Math.max(1.4, 3.0 - state.mission.config.tension * 0.6);
        const burstX = wrapWorldCoord(state.x + (Math.random() - 0.5) * 140);
        const burstY = wrapWorldCoord(state.y + (Math.random() - 0.5) * 140);
        const burstZ = Math.max(GROUND_Z + 8, state.z + (Math.random() - 0.5) * 40);
        state.effects.push({ x: burstX, y: burstY, z: burstZ, age: 0, duration: 0.75, kind: 'flak' });
        const flyingStraight = Math.abs(state.roll) < 0.35 && state.z < 120;
        if (flyingStraight && Math.random() < 0.25 + state.mission.config.enemyQuality * 0.1) {
          applyPlayerDamage(assets, state, 5, `${aaaSite.name} AAA FLAK`, cb, 0.15);
        } else if (state.hudMessageTimer <= 0) {
          state.hudMessage = `WARNING! LOW-ALTITUDE AAA FLAK NEAR ${aaaSite.name}!`;
          state.hudMessageTimer = 2.0;
        }
      }
    }

    // Airborne Enemy Radar Sweep (C64 slots 0..2 run inside the exact same m.asm:$3C4D-$3EA1 loop!)
    // Includes both fighter fire-control radars (MiG-23/29/31) and AEW/patrol radars (Il-76/Tu-95).
    for (const enemy of state.enemies) {
      if (!enemy.active || enemy.radarRangeBucket <= 0) {
        enemy.lockLevel = 0;
        continue;
      }
      const dx = wrappedDelta(state.x, enemy.x);
      const dy = wrappedDelta(state.y, enemy.y);
      const dist = Math.hypot(dx, dy);
      const distBucket = Math.min(14, Math.floor(dist / 768));

      // Ground-clutter look-down masking when player hugs the deck below an airborne radar
      const lookDownMasked = state.z < 36 && enemy.z > 220 && dist > 1800;
      if (lookDownMasked || distBucket > enemy.radarRangeBucket + 1) {
        enemy.lockLevel = Math.max(0, enemy.lockLevel - 28 * dt);
        continue;
      }

      anyRadarInRange = true;
      state.radarChecksInRange += dt;

      const rangeAtten = RANGE_ATTEN_TBL[distBucket];
      const baseAirGain = enemy.isFighter ? 5 : 7; // AEW Il-76 / Tu-95 have stronger search radars
      const effectiveGain = enemy.lockLevel >= 30 ? Math.max(baseAirGain, 8) : baseAirGain;
      const signal = ((effectiveGain * (14 + state.mission.config.enemyQuality * 4) * rcsScale) / 32) * rangeAtten;
      const threshold = 92 - state.mission.config.tension * 10 - state.mission.config.enemyQuality * 8;

      if (signal >= threshold || dist < 1400) {
        state.radarChecksDetected += dt;
        enemy.lockLevel = Math.min(100, enemy.lockLevel + (16 + state.mission.config.enemyQuality * 6) * dt);
      } else {
        enemy.lockLevel = Math.max(0, enemy.lockLevel - 28 * dt);
      }

      if (enemy.lockLevel >= 28) {
        const airAlert = enemy.lockLevel >= 65 ? 2 : 1;
        highestAlert = Math.max(highestAlert, airAlert);
        anyRadarDetected = true;
        if (airAlert >= 2) anyRadarLocked = true;
        considerRwrThreat(airAlert, dist, wrapAngle(Math.atan2(-dx, -dy)));
      }
    }
  } else {
    for (const site of state.groundTargets) {
      site.lockLevel = 0;
    }
    for (const enemy of state.enemies) {
      enemy.lockLevel = 0;
    }
  }

  // Exact C64 radar-net vectoring flag (`$5C != 0`) before incoming missile override
  const radarNetDetected = highestAlert >= 1;

  const incomingRadar = state.projectiles.some(
    (p) => (p.kind === 'enemy_sam' || p.kind === 'enemy_aam') && p.homingType === 'radar'
  );
  const incomingIr = state.projectiles.some(
    (p) => (p.kind === 'enemy_sam' || p.kind === 'enemy_aam') && p.homingType === 'ir'
  );
  const incomingThreat = incomingRadar || incomingIr;
  state.incomingMissileWarning = incomingThreat;
  state.incomingRadarMissile = incomingRadar;
  state.incomingIrMissile = incomingIr;
  if (incomingThreat) {
    highestAlert = 3;
    // Always point the red missile-warning strobe at the closest active enemy missile (preferring radar-homing)
    let bestMissileDist = Infinity;
    let bestMissileRadar = false;
    let bestMissileBearing: number | null = null;
    for (const p of state.projectiles) {
      if (p.kind !== 'enemy_sam' && p.kind !== 'enemy_aam') continue;
      const mdx = wrappedDelta(p.x, state.x);
      const mdy = wrappedDelta(p.y, state.y);
      const mDist = Math.hypot(mdx, mdy);
      const isRadar = p.homingType === 'radar';
      if ((isRadar && !bestMissileRadar) || (isRadar === bestMissileRadar && mDist < bestMissileDist)) {
        bestMissileRadar = isRadar;
        bestMissileDist = mDist;
        bestMissileBearing = wrapAngle(Math.atan2(mdx, mdy));
      }
    }
    if (bestMissileBearing !== null) {
      closestThreatBearing = bestMissileBearing;
    }
    const cmOn =
      (incomingRadar && (state.ecmActive || state.decoyActive || state.chaffTimer > 0)) ||
      (incomingIr && (state.irJammerActive || state.decoyActive || state.flareTimer > 0));
    if (cmOn) {
      state.cmActiveTicks = Math.min(6, state.cmActiveTicks + 7.0 * dt);
    }
  } else {
    state.cmActiveTicks = 0;
  }

  const wasInRange = state.rwrSearchInRange;
  state.rwrSearchInRange = anyRadarInRange;
  state.rwrDetected = anyRadarDetected;
  state.rwrLocked = anyRadarLocked;

  // C64 Voice 3 4-tier RWR audio & explicit threat-clear silence (sb.asm:$B8D7-$B928, $C766)
  if (highestAlert === 0 && !anyRadarInRange && (state.rwrAlertLevel > 0 || wasInRange)) {
    cb?.onRadarClear?.();
  } else if (highestAlert === 0 && anyRadarInRange && !wasInRange && state.rwrToneCooldown <= 0) {
    state.rwrToneCooldown = 1.4;
    cb?.onRadarInRange?.();
  }
  if (highestAlert === 1 && state.rwrAlertLevel === 0) cb?.onRadarSearch?.();
  if (highestAlert === 2 && state.rwrAlertLevel < 2 && state.rwrToneCooldown <= 0) {
    state.rwrToneCooldown = 1.2;
    cb?.onSamAlert?.(false);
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

  // 5. Step Enemy Aircraft AI (full C64 m.asm:$2B9E-$2F78 LKP, ai0-ai3 tables, dynamic throttle & AAM gate)
  for (const enemy of state.enemies) {
    if (!enemy.active) continue;
    const firedAam = stepEnemyAircraft(
      assets,
      state,
      enemy,
      dt,
      radarNetDetected,
      activeEnemyMissiles,
      maxActiveMissiles,
      cb
    );
    if (firedAam) {
      activeEnemyMissiles += 1;
    }
  }
  state.enemies = state.enemies.filter((e) => e.active);

  // 6. Cannon auto-fire
  if (state.cannonCooldown > 0) state.cannonCooldown -= dt;
  if (fireCannonHeld && !state.onGround && state.cannonAmmo > 0 && state.cannonCooldown <= 0) {
    fireCannonRound(state);
    cb?.onWeaponFire?.('cannon');
  }

  // 7. Step Projectiles & Collisions (sub-stepped during 4x time compression to prevent hitbox tunneling!)
  const projSteps = state.timeCompression;
  const subDt = dt / projSteps;
  for (let i = 0; i < projSteps; i++) {
    if (state.ended) break;
    stepProjectiles(assets, state, subDt, cb);
  }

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
  // Verified mr.asm:$F7DD-$F86B: SAM speed byte is world units per C64 tick (~7 Hz),
  // and record[4] is flight lifetime in C64 ticks.
  state.missilesFiredAtPlayer += 1;
  const speed = (site.samSpeed > 0 ? site.samSpeed : 45) * C64_TICKS_PER_SEC;
  const ttl = site.samFlightTicks > 0 ? site.samFlightTicks / C64_TICKS_PER_SEC : 14;
  state.projectiles.push({
    id: state.nextEntityId++,
    kind: 'enemy_sam',
    weaponName: site.samName,
    weaponId: -1,
    x: site.x,
    y: site.y,
    z: GROUND_Z + 4,
    vx: Math.sin(hdg) * speed,
    vy: Math.cos(hdg) * speed,
    vz: 38,
    heading: hdg,
    speed,
    ttl,
    targetEnemyId: null,
    targetGroundSlot: null,
    isGuided: true,
    armorHitMask: 0xff,
    minReleaseAlt: 0,
    maxReleaseAlt: 9999,
    releaseAlt: GROUND_Z,
    homingType: site.samIsIr ? 'ir' : 'radar',
    sourceGroundSlot: site.slot,
  });
}

function spawnEnemyAircraft(assets: GameAssets, state: FlightSimState): void {
  const spawnFighter = Math.random() < 0.72 || state.enemies.some((e) => !e.isFighter);
  const acId = Math.max(2, spawnFighter ? state.mission.enemyFighterId : state.mission.enemyHeavyId);
  const model = assets.aircraftById.get(acId);

  // C64 FIND_NEAREST_AIRBASE ($C7B2): prefer nearest alive HOSTILE runway in groundTargets if within 8500 units, else ahead of player
  let spawnX = wrapWorldCoord(state.x + Math.sin(state.heading) * 4800);
  let spawnY = wrapWorldCoord(state.y + Math.cos(state.heading) * 4800);
  let bestBaseDist = 8500;
  for (const gt of state.groundTargets) {
    if (!gt.alive || !gt.isHostile) continue;
    if ((gt.statusByte & 0x01) === 0 && !/RUNWAY/.test(gt.name.toUpperCase())) continue;
    const d = Math.hypot(wrappedDelta(gt.x, state.x), wrappedDelta(gt.y, state.y));
    if (d > 1800 && d < bestBaseDist) {
      bestBaseDist = d;
      spawnX = gt.x;
      spawnY = gt.y;
    }
  }

  const ez = Math.max(120, Math.min(1800, state.z + (Math.random() - 0.5) * 240));
  const toPlayer = wrapAngle(Math.atan2(wrappedDelta(state.x, spawnX), wrappedDelta(state.y, spawnY)));

  // Exact C64 `in.asm:$3B76-$3BA8` aircraft performance profile (`aircraft_stats_4392[acId]`)
  const stat = assets.enemies.aircraft_stats_4392[acId];
  const raw = stat?.raw_6bytes;
  const radarRangeBucket = raw ? raw[0] : spawnFighter ? 3 : 8;
  const aamRangeBucket = spawnFighter ? Math.max(2, raw ? raw[1] : 2) : 0;
  const patrolThrottle = raw && raw[2] > 0 ? raw[2] : spawnFighter ? 29 : 22;
  const cornerThrottle = raw && raw[3] > 0 ? raw[3] : spawnFighter ? 32 : 22;
  const burnerThrottle = raw && raw[4] > 0 ? raw[4] : spawnFighter ? 38 : 24;
  const irSplitBucket = raw && raw[5] > 0 ? raw[5] : 1;
  const initialIntercept = spawnFighter && state.rwrAlertLevel >= 1;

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
    speed: Math.round(patrolThrottle * 1.45),
    hp: spawnFighter ? 2 : 3,
    fireCooldown: 6,
    interceptMode: initialIntercept,
    lockLevel: 0,
    radarRangeBucket,
    aamRangeBucket,
    patrolThrottle,
    cornerThrottle,
    burnerThrottle,
    irSplitBucket,
    engineState: patrolThrottle,
    lastOctEnemy: 0,
    hasTargetSnapshot: initialIntercept,
    targetX: state.x,
    targetY: state.y,
    targetZ: state.z,
    targetHeading: state.heading,
    targetPitch: state.pitch,
    targetRoll: state.roll,
  });

  state.hudMessage = `AIR CONTACT: ${model?.name.toUpperCase() ?? 'BANDIT'} SCRAMBLED`;
  state.hudMessageTimer = 3.5;
  pushRadioLog(state, `BANDIT: ${(model?.name ?? 'MIG').slice(0, 9)}`);
}

const TWO_PI = Math.PI * 2;
const C64_AI_TICKS_PER_SEC = 7.0;

function toSignedByte(b: number): number {
  const u = b & 0xff;
  return u >= 128 ? u - 256 : u;
}

/**
 * Exact C64 `in.asm:$3909-$391A` AI table selector (`ai0`–`ai3`):
 *   base = enemyQuality (0=Green, 1=Regular, 2=Veteran)
 *   if missionType < 5 (Air-to-Air / Intercept / Sweep): base += 1 (giving ai1/ai2/ai3)
 */
function selectAiProfileIndex(state: FlightSimState): number {
  const base = Math.max(0, Math.min(2, state.mission.config.enemyQuality));
  const bonus = state.mission.missionType < 5 ? 1 : 0;
  return Math.min(3, base + bonus);
}

/** Computes exact C64 nose-to-target octant (`$82BC,X`, 0 = dead-ahead ±22.5°) with enemy bank-lead shift. */
function computeEnemyAspectOctant(
  enemyHdg: number,
  enemyRoll: number,
  dxEnemyToTarget: number,
  dyEnemyToTarget: number
): { octEnemy: number; bearingByte: number } {
  // $3E = bearing from target -> enemy = atan2(enemy - target) = atan2(-dx, -dy)
  const bearingByte = Math.round((wrapAngle(Math.atan2(-dxEnemyToTarget, -dyEnemyToTarget)) / TWO_PI) * 256) & 0xff;
  const enemyHdgByte = Math.round((wrapAngle(enemyHdg) / TWO_PI) * 256) & 0xff;
  const enemyRollByte = Math.round((wrapAngle(enemyRoll) / TWO_PI) * 256) & 0xff;

  let octEnemy = (((enemyHdgByte ^ 0x80) - bearingByte + 0x10) & 0xff) >> 5;
  if (enemyRollByte < 0x80) {
    if (enemyRollByte >= 0x30) octEnemy = (octEnemy + 1) & 7;
  } else if (enemyRollByte < 0xd1) {
    octEnemy = (octEnemy - 1) & 7;
  }
  return { octEnemy, bearingByte };
}

export function lookupAiAttitude(aiBytes: number[], intercept: boolean, octEnemy: number,
  bearingByte: number, tgtHdg: number, tgtRoll: number) {
  const targetHdgByte = Math.round((wrapAngle(tgtHdg) / TWO_PI) * 256) & 0xff;
  const targetRollByte = Math.round((wrapAngle(tgtRoll) / TWO_PI) * 256) & 0xff;

  // Low 3 bits: target aspect octant relative to enemy (`m.asm:$2C84-$2CBE`) with bank-lead shift
  let octTarget = ((bearingByte - targetHdgByte + 0x10) & 0xff) >> 5;
  if (targetRollByte < 0x80) {
    if (targetRollByte >= 0x30) octTarget = (octTarget + 1) & 7;
  } else if (targetRollByte < 0xd1) {
    octTarget = (octTarget - 1) & 7;
  }

  const idx = (octEnemy << 3) | octTarget;

  // Intercept (`ENEMY_ACTIVE_FLAGS & $02`) uses $8010/$8050; Patrol uses $80B1/$80F1
  const rollTableOff = intercept ? 0 : 161;
  const pitchTableOff = intercept ? 64 : 225;

  return { roll: toSignedByte(aiBytes[rollTableOff + idx]), pitch: toSignedByte(aiBytes[pitchTableOff + idx]) };

}

function stepEnemyAircraft(
  assets: GameAssets,
  state: FlightSimState,
  enemy: EnemyAircraftEntity,
  dt: number,
  radarNetDetected: boolean,
  activeEnemyMissiles: number,
  maxActiveMissiles: number,
  cb?: CombatCallbacks
): boolean {
  const liveDx = wrappedDelta(state.x, enemy.x);
  const liveDy = wrappedDelta(state.y, enemy.y);
  const liveDist = Math.hypot(liveDx, liveDy);

  if (liveDist > 15000) {
    enemy.active = false;
    return false;
  }

  // 1. C64 Last-Known-Position (LKP) Target Snapshot (`m.asm:$2B9E-$2BE8`, `$829E-$82B9`):
  //    Updated ONLY while radar net (`$5C != 0`), own radar lock, or close visual sees the player!
  //    Breaking radar lock via stealth leaves the bandit flying toward your STALE LKP!
  const closeVisual = !state.onGround && liveDist < 1400;
  const detectedNow =
    enemy.isFighter && !state.onGround && !state.inFriendlyAirspace && (radarNetDetected || enemy.lockLevel >= 28 || closeVisual);

  if (detectedNow) {
    enemy.targetX = state.x;
    enemy.targetY = state.y;
    enemy.targetZ = state.z;
    enemy.targetHeading = state.heading;
    enemy.targetPitch = state.pitch;
    enemy.targetRoll = state.roll;
    enemy.hasTargetSnapshot = true;
    enemy.interceptMode = true;
  } else if (enemy.interceptMode && enemy.hasTargetSnapshot) {
    // Check if bandit reached stale LKP without re-acquiring player -> drop back to Patrol
    const lkpDist = Math.hypot(wrappedDelta(enemy.targetX, enemy.x), wrappedDelta(enemy.targetY, enemy.y));
    if (lkpDist < 650 || state.inFriendlyAirspace || state.onGround) {
      enemy.interceptMode = false;
    }
  }

  const aiProfile = assets.enemies.ai_profiles[selectAiProfileIndex(state)];
  const aiBytes = aiProfile?.bytes;

  if (enemy.isFighter && aiBytes && aiBytes.length >= 289) {
    // Steering vector points to LKP snapshot (`$829E-$82B9`) — equals live player when detected,
    // stays frozen at last known coordinates when player breaks radar lock!
    const tgtDx = enemy.hasTargetSnapshot ? wrappedDelta(enemy.targetX, enemy.x) : liveDx;
    const tgtDy = enemy.hasTargetSnapshot ? wrappedDelta(enemy.targetY, enemy.y) : liveDy;
    const tgtZ = enemy.hasTargetSnapshot ? enemy.targetZ : Math.max(220, enemy.z);
    const tgtHdg = enemy.hasTargetSnapshot ? enemy.targetHeading : state.heading;
    const tgtRoll = enemy.hasTargetSnapshot ? enemy.targetRoll : state.roll;

    const { octEnemy, bearingByte } = computeEnemyAspectOctant(enemy.heading, enemy.roll, tgtDx, tgtDy);
    enemy.lastOctEnemy = octEnemy;

    let { roll: desiredRollByte, pitch: desiredPitchByte } = lookupAiAttitude(
      aiBytes, enemy.interceptMode, octEnemy, bearingByte, tgtHdg, tgtRoll
    );

    // When patrolling undetected without an active intercept track, orbit CAP cleanly
    if (!enemy.interceptMode) {
      desiredRollByte = 16; // gentle right CAP orbit (~22.5 deg bank)
      desiredPitchByte = 0;
    }

    // Dynamic altitude chase when table pitch == 0 (`m.asm:$2CEE-$2D32`)
    if (desiredPitchByte === 0) {
      const targetZ = enemy.interceptMode ? Math.max(80, tgtZ) : Math.max(260, Math.min(1400, enemy.z));
      const dz = targetZ - enemy.z;
      const absDz = Math.abs(dz);
      if (absDz < 16) {
        desiredPitchByte = 0;
      } else if (absDz < 32) {
        desiredPitchByte = dz > 0 ? 2 : -2;
      } else if (absDz < 64) {
        desiredPitchByte = dz > 0 ? 6 : -6;
      } else {
        desiredPitchByte = dz > 0 ? 32 : -32;
      }
    }

    // Ground-avoidance dive clamp (`m.asm:$2D33-$2D64`): clamp dive <= (z - 10) >> 2
    if (desiredPitchByte < 0) {
      const maxDive = Math.max(0, Math.floor((enemy.z - 10) / 4));
      if (-desiredPitchByte > maxDive) {
        desiredPitchByte = -maxDive;
      }
    }

    // Slew roll toward desired roll (`m.asm:$2D65-$2D7A`: +/-8 byte-units per 7Hz tick)
    // Defensive break-turn & chaff/flare countermeasures when a guided player AAM is closing in
    if ((enemy.cmCooldown ?? 0) > 0) enemy.cmCooldown = Math.max(0, (enemy.cmCooldown ?? 0) - dt);
    const threatMissile = state.projectiles.find(
      (p) =>
        p.kind === 'player_missile' &&
        p.isGuided &&
        p.targetEnemyId === enemy.id &&
        Math.hypot(wrappedDelta(enemy.x, p.x), wrappedDelta(enemy.y, p.y)) < 2200
    );
    if (threatMissile) {
      // Pull defensive hard break-turn perpendicular to missile
      const breakSign = enemy.roll >= 0 ? 1 : -1;
      desiredRollByte = breakSign * 64; // ~90 deg hard bank
      desiredPitchByte = Math.max(desiredPitchByte, 8);
      if ((enemy.cmCooldown ?? 0) <= 0) {
        enemy.cmCooldown = 3.2 - state.mission.config.enemyQuality * 0.5;
        const isIrThreat = threatMissile.homingType === 'ir';
        state.effects.push({
          x: enemy.x,
          y: enemy.y,
          z: enemy.z,
          age: 0,
          duration: 1.4,
          kind: isIrThreat ? 'flare' : 'chaff',
        });
        const evadeChance = 0.2 + state.mission.config.enemyQuality * 0.14;
        if (Math.random() < evadeChance) {
          threatMissile.isGuided = false;
          state.hudMessage = `${enemy.name.toUpperCase()} DECOYED MISSILE WITH ${isIrThreat ? 'FLARES' : 'CHAFF'}!`;
          state.hudMessageTimer = 2.6;
          pushRadioLog(state, 'BANDIT DECOYED');
        }
      }
    }

    const desiredRollRad = (desiredRollByte / 256) * TWO_PI;
    const maxRollStep = (8 / 256) * TWO_PI * C64_AI_TICKS_PER_SEC * dt;
    const rollDiff = shortestAngleDiff(desiredRollRad, enemy.roll);
    enemy.roll += Math.max(-maxRollStep, Math.min(maxRollStep, rollDiff));
    if (enemy.roll > Math.PI) enemy.roll -= TWO_PI;
    if (enemy.roll < -Math.PI) enemy.roll += TWO_PI;

    // 2. Dynamic Enemy Throttle Control (`m.asm:$2D7B-$2DA4`, `$F006/$F007/$F008`):
    //    Patrol -> $F006; Intercept & |roll| >= $15 (~29.5°) -> $F007 (cornering); wings level -> $F008 (burner)!
    const curRollByte = Math.round((wrapAngle(enemy.roll) / TWO_PI) * 256) & 0xff;
    const absRollByte = curRollByte < 0x80 ? curRollByte : 256 - curRollByte;
    if (!enemy.interceptMode) {
      enemy.engineState = enemy.patrolThrottle;
    } else if (absRollByte >= 0x15) {
      enemy.engineState = enemy.cornerThrottle;
    } else {
      enemy.engineState = enemy.burnerThrottle;
    }

    // Slew pitch toward desired pitch (`m.asm:$2D99-$2DC7`: +/-4 byte-units/tick; supports Immelmann 96!)
    const desiredPitchRad = (desiredPitchByte / 256) * TWO_PI;
    const maxPitchStep = (4 / 256) * TWO_PI * C64_AI_TICKS_PER_SEC * dt;
    const pitchDiff = desiredPitchRad - enemy.pitch;
    enemy.pitch += Math.max(-maxPitchStep, Math.min(maxPitchStep, pitchDiff));

    // Vertical loop / Immelmann wrap across +/-88 deg (`m.asm:$2EDE-$2F0D`)
    const halfPi = Math.PI * 0.5;
    if (enemy.pitch > halfPi - 0.04) {
      enemy.pitch = Math.PI - enemy.pitch;
      enemy.heading = wrapAngle(enemy.heading + Math.PI);
      enemy.roll = enemy.roll > 0 ? enemy.roll - Math.PI : enemy.roll + Math.PI;
    } else if (enemy.pitch < -(halfPi - 0.04)) {
      enemy.pitch = -Math.PI - enemy.pitch;
      enemy.heading = wrapAngle(enemy.heading + Math.PI);
      enemy.roll = enemy.roll > 0 ? enemy.roll - Math.PI : enemy.roll + Math.PI;
    }

    // Exact C64 turn-rate table lookup (`m.asm:$2F24-$2F73`, `$8090-$80B0`, 33 bytes)
    const turnRollByte = Math.round((wrapAngle(enemy.roll) / TWO_PI) * 256) & 0xff;
    const inv = turnRollByte ^ 0x80;
    const absInv = inv >= 0x80 ? 256 - inv : inv;
    const turnIdx = Math.min(32, absInv >> 2);
    const turnRaw = aiBytes[128 + turnIdx];
    const turnSign = turnRollByte === 0 || turnRollByte === 0x80 ? 0 : turnRollByte < 0x80 ? 1 : -1;
    // C64 heading is 10-bit (0..1023 = 2*PI); turnRaw adds per 7Hz tick
    const turnRadPerSec = (turnRaw / 1024) * TWO_PI * C64_AI_TICKS_PER_SEC * turnSign;
    enemy.heading = wrapAngle(enemy.heading + turnRadPerSec * dt);
  } else {
    // Non-fighter heavy/transport/AEW aircraft: steady patrol & gentle turns
    enemy.engineState = enemy.patrolThrottle;
    const desiredHdg = wrapAngle(enemy.heading + 0.07 * dt);
    const hdgErr = shortestAngleDiff(desiredHdg, enemy.heading);
    const turnMax = 0.2 * dt;
    enemy.heading = wrapAngle(enemy.heading + Math.max(-turnMax, Math.min(turnMax, hdgErr)));
    enemy.roll = Math.max(-0.35, Math.min(0.35, hdgErr * 1.2));
    enemy.pitch *= Math.exp(-2.0 * dt);
  }

  // 3. Enemy Flight Physics Energy & Drag (`m.asm:$2F78 -> $3037 UPDATE_DRAG_AND_AIRSPEED`):
  //    Steep climbs bleed airspeed, dives accelerate, hard bank induces turn drag!
  const thrustSpeed = enemy.engineState * 1.45;
  const altBonus = Math.min(8, Math.floor(enemy.z / 256));
  const gravityDelta = -22 * Math.sin(enemy.pitch);
  const inducedTurnDrag = Math.floor(Math.abs(Math.sin(enemy.roll)) * 8);
  const targetSpeed = Math.max(18, thrustSpeed + altBonus + gravityDelta - inducedTurnDrag);
  if (enemy.speed < targetSpeed) {
    enemy.speed = Math.min(targetSpeed, enemy.speed + 6.0 * dt);
  } else {
    enemy.speed = Math.max(targetSpeed, enemy.speed - 6.5 * dt);
  }

  // 3D Mountain Terrain Avoidance: look 1.5s ahead (frame-rate independent) and climb over ridges smoothly!
  const spd = enemy.speed * SPEED_TO_WORLD_UNITS;
  const horizSpd0 = spd * Math.cos(enemy.pitch);
  const vx0 = Math.sin(enemy.heading) * horizSpd0;
  const vy0 = Math.cos(enemy.heading) * horizSpd0;
  const vz0 = spd * Math.sin(enemy.pitch) * 0.25;
  const terrainAhead = pointMountainContact(
    state,
    enemy.x,
    enemy.y,
    enemy.z,
    vx0 * 1.5,
    vy0 * 1.5,
    vz0 * 1.5,
    GROUND_Z
  );
  if (terrainAhead) {
    enemy.pitch = Math.max(enemy.pitch, 0.42);
  }
  const horizSpd = spd * Math.cos(enemy.pitch);
  const stepDx = Math.sin(enemy.heading) * horizSpd * dt;
  const stepDy = Math.cos(enemy.heading) * horizSpd * dt;
  const stepDz = spd * Math.sin(enemy.pitch) * 0.25 * dt;
  const immediateTerrain = pointMountainContact(
    state,
    enemy.x,
    enemy.y,
    enemy.z,
    stepDx,
    stepDy,
    stepDz,
    GROUND_Z
  );
  enemy.x = wrapWorldCoord(enemy.x + stepDx);
  enemy.y = wrapWorldCoord(enemy.y + stepDy);
  const nextZ = immediateTerrain
    ? Math.max(enemy.z + stepDz, immediateTerrain.height + 16)
    : enemy.z + stepDz;
  enemy.z = Math.max(60, Math.min(3600, nextZ));

  // 4. Exact C64 AAM Firing Gate (`m.asm:$3DF0-$3E51`):
  //    Requires armed fighter, live radar/IR lock, dead-ahead nose octant (`$82BC == 0`),
  //    vertical cone `|dz| < 260`, within AAM range (`$F0C9`), shared cooldown (`$5609`) & cap (`$F0A9`).
  if (enemy.fireCooldown > 0) enemy.fireCooldown -= dt;
  const liveDistBucket = Math.min(14, Math.floor(liveDist / 768));
  const maxAamDist = Math.max(2200, enemy.aamRangeBucket * 1024);
  const { octEnemy: liveOctEnemy } = computeEnemyAspectOctant(enemy.heading, enemy.roll, liveDx, liveDy);
  const hasFireLock = enemy.lockLevel >= 85 || (liveDist <= 1800 && enemy.lockLevel >= 40);

  // Short-range dogfight burst: require true geometric boresight alignment (unshifted by bank angle).
  const gunForward = Math.sin(enemy.heading) * liveDx + Math.cos(enemy.heading) * liveDy;
  const inGunCone = liveDist > 0 && gunForward >= Math.cos(0.35) * liveDist;
  if (enemy.isFighter && enemy.fireCooldown <= 0 && !state.onGround && !state.inFriendlyAirspace &&
      state.mission.config.region > 0 && liveDist < 0.8 * 650 && inGunCone &&
      Math.abs(state.z - enemy.z) < 70) {
    const speed = 500;
    state.projectiles.push({
      id: state.nextEntityId++, kind: 'enemy_cannon', weaponName: enemy.name + ' GUNS', weaponId: -1,
      x: enemy.x, y: enemy.y, z: enemy.z, heading: enemy.heading, speed,
      vx: Math.sin(enemy.heading) * Math.cos(enemy.pitch) * speed,
      vy: Math.cos(enemy.heading) * Math.cos(enemy.pitch) * speed, vz: Math.sin(enemy.pitch) * speed,
      ttl: 1.1, targetEnemyId: null, targetGroundSlot: null, isGuided: false,
      armorHitMask: 0, minReleaseAlt: 0, maxReleaseAlt: 0, releaseAlt: enemy.z, homingType: 'none',
    });
    enemy.fireCooldown = 1.5;
    cb?.onWeaponFire?.('cannon');
    return false;
  }

  if (
    enemy.isFighter &&
    enemy.aamRangeBucket > 0 &&
    state.mission.config.region > 0 &&
    !state.onGround &&
    !state.inFriendlyAirspace &&
    hasFireLock &&
    liveOctEnemy === 0 &&
    Math.abs(state.z - enemy.z) <= 260 &&
    liveDist <= maxAamDist &&
    liveDist > 450 &&
    enemy.fireCooldown <= 0 &&
    state.globalSamCooldown <= 0 &&
    activeEnemyMissiles < maxActiveMissiles
  ) {
    enemy.fireCooldown = 12 - state.mission.config.enemyQuality * 2;
    enemy.lockLevel = 50;
    state.globalSamCooldown = 11 - state.mission.config.tension * 2.5;
    // Exact C64 m.asm:$3E41 (`$F0AB` IR vs Radar AAM range split)
    state.missilesFiredAtPlayer += 1;
    const isIr = liveDistBucket <= enemy.irSplitBucket || liveDist <= 1600;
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
    return true;
  }

  return false;
}

export interface WeaponRangeSpec {
  lockRangeUnits: number;
  fireRangeUnits: number;
  lockRangeNm: number;
  fireRangeNm: number;
  missileSpeedUnitsPerSec: number;
  ttlSec: number;
}

/**
 * Exact C64 weapon lock range (`$F061/$F066`), fire range (`$F193/$F197`), cruise speed (`g[2]`),
 * and flight duration derived directly from `data/extract/in` (`weapons.json`).
 */
export function getWeaponRangeSpec(wdef: WeaponDef): WeaponRangeSpec | null {
  if (!wdef.is_guided) return null;
  const g = wdef.guidance_params_CE62_CE57;
  const b = wdef.ballistic_params_CF94_CF98;
  if (!g || g.length < 5 || g[0] === 255 || !b || b.length < 2 || b[0] === 255) return null;

  const lockRangeUnits = (g[0] | (g[1] << 8)) * 4;
  const fireRangeUnits = (b[0] | (b[1] << 8)) * 4;
  const rawSpeed = g[2]; // 15 (Penguin/Paveway) .. 70 (AMRAAM)
  const missileSpeedUnitsPerSec = Math.max(48, Math.min(110, 34 + rawSpeed * 1.15)) * SPEED_TO_WORLD_UNITS;
  // Exact C64 fireRange / speed (+15% tail-chase margin so shots fired at max range reliably reach target)
  const ttlSec = Math.max(4, (fireRangeUnits * 1.15) / missileSpeedUnitsPerSec);

  return {
    lockRangeUnits,
    fireRangeUnits,
    lockRangeNm: lockRangeUnits / 650,
    fireRangeNm: fireRangeUnits / 650,
    missileSpeedUnitsPerSec,
    ttlSec,
  };
}

function matchesGroundSeeker(weapon: WeaponDef, target: GroundTargetState): boolean {
  if (!target.alive || !target.isHostile) return false;
  switch (weapon.id) {
    case 2: return target.emitting;
    // Harpoon / Penguin-3 have armor_hit_mask_CF6D = 0x02 (armorClass === 1 ships only).
    case 3:
    case 4: return target.armorClass === 1 || /CARRIER|DESTROYER|MISSILE BOAT/.test(target.name.toUpperCase());
    default: return true;
  }
}

/** Shared arcade reticle decision for the HUD and release. Distances use wrapped game coordinates. */
export function groundReleaseCue(state: FlightSimState, weapon: WeaponDef) {
  const target = findGroundTargetBySlot(state, state.lockedGroundSlot);
  const range = getWeaponRangeSpec(weapon);
  if (!range || state.lockedTargetKind !== 'ground' || !target || !matchesGroundSeeker(weapon, target)) {
    return { ready: false, text: 'NO MATCHING TARGET' };
  }
  const dx = wrappedDelta(target.x, state.x);
  const dy = wrappedDelta(target.y, state.y);
  const dz = GROUND_Z - state.z;
  const horizDist = Math.hypot(dx, dy);
  const distance = Math.hypot(dx, dy, dz);
  const illuminated = weapon.id === 6 || weapon.id === 11;
  // Illuminated bombs require 3D laser boresight; standoff missiles (HARM/Maverick/ASM) use horizontal forward cone
  // so high-altitude level launches up to max_release_alt_CF64 work cleanly.
  if (illuminated) {
    const forward = Math.cos(state.pitch) * (Math.sin(state.heading) * dx + Math.cos(state.heading) * dy)
      + Math.sin(state.pitch) * dz;
    if (distance === 0 || forward < Math.cos(0.7) * distance) return { ready: false, text: 'OUTSIDE RETICLE' };
  } else {
    const horizForward = Math.sin(state.heading) * dx + Math.cos(state.heading) * dy;
    if (horizDist === 0 || horizForward < Math.cos(0.7) * horizDist) return { ready: false, text: 'OUTSIDE RETICLE' };
  }
  if (state.z < weapon.min_release_alt_CF5C || state.z > weapon.max_release_alt_CF64) {
    return { ready: false, text: 'OUTSIDE RELEASE ALT' };
  }
  // Use horizontal range for HARM/missiles so high-altitude releases up to max_release_alt_CF64 work.
  const rangeDist = illuminated ? distance : horizDist;
  if (rangeDist > range.lockRangeUnits || (illuminated && distance > 2.1 * 650)) {
    return { ready: false, text: 'OUT OF LOCK RANGE' };
  }
  if (illuminated && mountainContact(state, dx, dy, dz, GROUND_Z)) {
    return { ready: false, text: 'TARGET MASKED' };
  }
  const nm = (rangeDist / 650).toFixed(1);
  if (rangeDist > range.fireRangeUnits) return { ready: false, text: `LOCK ${nm}NM - OUT OF RANGE` };
  return { ready: true, text: `SHOOT! ${nm}NM` };
}

/** Shared AAM seeker lock/cone/envelope check for both HUD cue and weapon release. */
export function airReleaseCue(state: FlightSimState, weapon: WeaponDef) {
  const range = getWeaponRangeSpec(weapon);
  if (!range) return { ready: false, text: 'NO AIR TARGET', targetId: null as number | null };

  const inConeAndDist = (e: EnemyAircraftEntity) => {
    const dx = wrappedDelta(e.x, state.x);
    const dy = wrappedDelta(e.y, state.y);
    const dz = e.z - state.z;
    const dist = Math.hypot(dx, dy, dz);
    const forward = Math.cos(state.pitch) * (Math.sin(state.heading) * dx + Math.cos(state.heading) * dy)
      + Math.sin(state.pitch) * dz;
    return { dist, inCone: dist > 0 && forward >= Math.cos(0.7) * dist };
  };

  let target =
    state.lockedTargetKind === 'air' && state.lockedEnemyId !== null
      ? state.enemies.find((e) => e.id === state.lockedEnemyId && e.active) ?? null
      : null;

  // Fallback: auto-acquire nearest bandit inside forward seeker cone & lock range
  if (!target) {
    let bestDist = range.lockRangeUnits;
    for (const e of state.enemies) {
      if (!e.active) continue;
      const { dist, inCone } = inConeAndDist(e);
      if (inCone && dist <= bestDist) {
        bestDist = dist;
        target = e;
      }
    }
  }

  if (!target) return { ready: false, text: 'NO AIR LOCK', targetId: null as number | null };
  const { dist, inCone } = inConeAndDist(target);
  if (!inCone) return { ready: false, text: 'OUTSIDE RETICLE', targetId: null as number | null };
  if (state.z < weapon.min_release_alt_CF5C || state.z > weapon.max_release_alt_CF64) {
    return { ready: false, text: 'OUTSIDE RELEASE ALT', targetId: null as number | null };
  }
  if (dist > range.lockRangeUnits) return { ready: false, text: 'OUT OF LOCK RANGE', targetId: null as number | null };
  const nm = (dist / 650).toFixed(1);
  if (dist > range.fireRangeUnits) {
    return { ready: false, text: `LOCK ${nm}NM - OUT OF RANGE`, targetId: null as number | null };
  }
  return { ready: true, text: `SHOOT! ${nm}NM`, targetId: target.id };
}

/** Camera conditions from mr $F9DB and sb $A866. */
export function reconCameraConditions(state: FlightSimState) {
  const box = state.mission.areaBox;
  const x = (Math.floor(state.x) >> 8) & 255;
  const y = (Math.floor(state.y) >> 8) & 255;
  const inZone = !!box && x >= box.x_hi_min && x < box.x_hi_max && y >= box.y_hi_min && y < box.y_hi_max;
  const altOk = state.z >= 0x500 && state.z < 0x600;
  const nearLevel = (angle: number) => {
    const byte = Math.round(angle * 128 / Math.PI) & 255;
    return byte < 14 || byte >= 242;
  };
  return { inZone, altOk, ready: inZone && altOk && nearLevel(state.roll) && nearLevel(state.pitch) };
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

  if (state.weaponsSafe) {
    state.hudMessage = 'WEAPONS SAFE — SELECT A BAY (TAB) OR GUN (X)';
    state.hudMessageTimer = 2.0;
    return;
  }

  // C64 $83FA Tier 2 (`FIRE CNTL: OUT`) disables all bay weapons even when doors are open!
  if (state.damageFireCtrl) {
    state.hudMessage = 'FIRE CONTROL DAMAGED / OUT — BAY WEAPONS INOP!';
    state.hudMessageTimer = 2.5;
    return;
  }
  // C64 $83FA Tier 1 (`BAY DOORS: JAM`): jammed in current state — if already OPEN, can still fire!
  if (state.damageBayDoors && !state.bayDoorsOpen) {
    state.hudMessage = 'WEAPONS BAY DOORS JAMMED CLOSED BY BATTLE DAMAGE!';
    state.hudMessageTimer = 2.5;
    return;
  }

  if (wdef.category === 'camera') {
    if (state.cameraFilm === 0) {
      state.hudMessage = 'CAMERA OUT OF FILM';
      state.hudMessageTimer = 2;
      return;
    }
    const before = state.reconTargetFilm;
    state.cameraFilm -= 10;
    if (reconCameraConditions(state).ready) state.reconTargetFilm += 10;
    state.bayDoorsOpen = true;
    state.bayDoorTimer = state.damageBayDoors ? 999 : 2;
    state.hudMessage = `FILM: ${state.cameraFilm}  TARGET: ${state.reconTargetFilm}/${REQUIRED_RECON_FILM}`;
    state.hudMessageTimer = 2;
    if (state.mission.isRecon && before < REQUIRED_RECON_FILM && state.reconTargetFilm >= REQUIRED_RECON_FILM) {
      pushRadioLog(state, 'RECON FILM READY');
      state.hudMessage = `RECON FILM READY — RETURN TO ${state.mission.landingBaseName}`;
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
  // Authentic C64 mr.asm:$F309-$F31A: bit 1 ($02) marks guided glide bombs (GBU-12 Paveway id=6 & Mk 20 Rockeye II id=11)
  const isGlideBomb = isGuided && !isAam && ((wdef.guidance_params_CE62_CE57?.[5] ?? 0) & 0x02) !== 0;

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

  if (wdef.category === 'guided_air_to_ground') {
    const cue = groundReleaseCue(state, wdef);
    if (!cue.ready) {
      state.hudMessage = cue.text;
      state.hudMessageTimer = 2;
      return;
    }
  }

  let targetEnemyId: number | null = null;
  if (isAam) {
    const cue = airReleaseCue(state, wdef);
    if (!cue.ready || cue.targetId === null) {
      state.hudMessage = cue.text;
      state.hudMessageTimer = 2;
      return;
    }
    targetEnemyId = cue.targetId;
  }

  // Open bay doors now that release is valid
  state.bayDoorsOpen = true;
  state.bayDoorTimer = state.damageBayDoors ? 999 : 2.6;
  state.weaponReleasedTimer = 1.2;
  if (!isBomb && !isGlideBomb) {
    // Authentic C64 sb.asm:$8A38 under-nose 2-sprite rocket launch plume (lh[7..26])
    state.launchPlumeTimer = 0.52;
  }
  bay.ammo -= 1;
  cb?.onWeaponFire?.(isBomb || isGlideBomb ? 'bomb' : 'missile');

  const rangeSpec = getWeaponRangeSpec(wdef);

  const baseSpeed = rangeSpec
    ? rangeSpec.missileSpeedUnitsPerSec
    : Math.max(25, state.airspeed) * SPEED_TO_WORLD_UNITS;
  let projTtl = rangeSpec ? rangeSpec.ttlSec : 18;
  // High-altitude standoff A/G shots (e.g., HARM at z <= 4096) fly along the 3D slant vector, so size TTL for 3D slant distance.
  if (rangeSpec && isGuided && !isAam) {
    const gt = findGroundTargetBySlot(state, state.lockedGroundSlot);
    const slantDist = gt
      ? Math.hypot(wrappedDelta(gt.x, state.x), wrappedDelta(gt.y, state.y), Math.max(0, state.z - GROUND_Z))
      : Math.hypot(rangeSpec.fireRangeUnits, Math.max(0, state.z - GROUND_Z));
    projTtl = Math.max(projTtl, (slantDist * 1.25) / baseSpeed);
  }

  const cosP = Math.cos(state.pitch);
  const sinP = Math.sin(state.pitch);

  state.projectiles.push({
    id: state.nextEntityId++,
    kind: isAam || isGuided ? 'player_missile' : 'player_bomb',
    weaponName: wdef.hud_name,
    weaponId: wdef.id,
    x: state.x,
    y: state.y,
    z: Math.max(GROUND_Z + 2, state.z - 2),
    vx: Math.sin(state.heading) * (isAam ? cosP : 1) * baseSpeed,
    vy: Math.cos(state.heading) * (isAam ? cosP : 1) * baseSpeed,
    vz: isAam ? sinP * baseSpeed : -10,
    heading: state.heading,
    speed: baseSpeed,
    ttl: projTtl,
    targetEnemyId,
    targetGroundSlot: !isAam ? state.lockedGroundSlot : null,
    isGuided,
    // CRITICAL FIX: never use `|| 0xff`! AAMs have armor_hit_mask === 0 and cannot destroy ground armor!
    armorHitMask: wdef.armor_hit_mask_CF6D,
    minReleaseAlt: wdef.min_release_alt_CF5C,
    maxReleaseAlt: wdef.max_release_alt_CF64,
    releaseAlt: state.z,
    homingType: isAam ? (wdef.id === 0 ? 'ir' : 'radar') : 'none',
    isGlideBomb,
  });

  state.hudMessage = `${wdef.hud_name} AWAY! (${bay.ammo} LEFT)`;
  state.hudMessageTimer = 2.5;
}

function fireCannonRound(state: FlightSimState): void {
  // Authentic C64 sb.asm:$A833 (SBC #$19 = 25-round bursts out of 650 rounds)
  state.cannonAmmo = Math.max(0, state.cannonAmmo - 25);
  state.cannonCooldown = 0.24;
  state.gunSparkTimer = 0.18;
  state.gunSparkHit = false;

  // Exact isotropic 3D boresight unit vector matching renderer3d.ts `buildOrientationBasis`
  // (No 0.25 Z compression — cannon tracers now fly dead-straight along crosshair at ANY pitch/roll!)
  const sy = Math.sin(state.heading);
  const cy = Math.cos(state.heading);
  const sp = Math.sin(state.pitch);
  const cp = Math.cos(state.pitch);
  const sr = Math.sin(state.roll);
  const cr = Math.cos(state.roll);

  const fx = sy * cp;
  const fy = cy * cp;
  const fz = sp;

  // Camera "up" axis so nose-gun muzzle sits cleanly 3 units below cockpit eye even while banked/inverted
  const ux = cy * sr - sy * sp * cr;
  const uy = -sy * sr - cy * sp * cr;
  const uz = cp * cr;

  const spd = Math.max(150, state.airspeed + 115) * SPEED_TO_WORLD_UNITS;
  const muzzleFwd = 32;
  const muzzleDown = 3;

  state.projectiles.push({
    id: state.nextEntityId++,
    kind: 'player_cannon',
    weaponName: '20MM VULCAN',
    weaponId: -1,
    x: wrapWorldCoord(state.x + fx * muzzleFwd - ux * muzzleDown),
    y: wrapWorldCoord(state.y + fy * muzzleFwd - uy * muzzleDown),
    z: Math.max(GROUND_Z + 1, state.z + 6 + fz * muzzleFwd - uz * muzzleDown),
    vx: fx * spd,
    vy: fy * spd,
    vz: fz * spd,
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
          const dz = tgt.z - p.z;
          const d3 = Math.max(1, Math.hypot(dx, dy, dz));
          p.vx = (dx / d3) * p.speed;
          p.vy = (dy / d3) * p.speed;
          p.vz = (dz / d3) * p.speed;
          p.heading = wrapAngle(Math.atan2(dx, dy));
        }
      } else if (p.targetGroundSlot !== null) {
        const gt = findGroundTargetBySlot(state, p.targetGroundSlot);
        if (gt && gt.alive) {
          const dx = wrappedDelta(gt.x, p.x);
          const dy = wrappedDelta(gt.y, p.y);
          const dz = GROUND_Z - p.z;
          const d3 = Math.max(1, Math.hypot(dx, dy, dz));
          p.vx = (dx / d3) * p.speed;
          p.vy = (dy / d3) * p.speed;
          // C64 mr.asm:$F63B-$F66A: glide bombs (Paveway/Rockeye) follow the true 3D glide slope without climbing
          const rawVz = (dz / d3) * p.speed;
          p.vz = p.isGlideBomb ? Math.min(-1, rawVz) : rawVz;
          p.heading = wrapAngle(Math.atan2(dx, dy));
        } else {
          // C64 sb.asm:$8F42-$8F55: target already destroyed -> second missile goes ballistic
          p.isGuided = false;
        }
      }
    } else if (p.kind === 'player_bomb') {
      p.vz -= 42 * dt; // Gravity in C64 Z units
    } else if (p.kind === 'enemy_sam' || p.kind === 'enemy_aam') {
      // Authentic C64 mr.asm:$F784-$F793 / $F9A7-$F9BC:
      // Radar-guided SAM immediately loses guidance if its launching radar dies or loses lock!
      if (p.kind === 'enemy_sam' && p.isGuided && p.homingType === 'radar' && p.sourceGroundSlot !== undefined) {
        const src = findGroundTargetBySlot(state, p.sourceGroundSlot);
        if (!src || !src.alive || src.radarDisabled || src.lockLevel < 28) {
          p.isGuided = false;
          state.hudMessage = 'SAM LOST RADAR LOCK — MISSILE BALLISTIC!';
          state.hudMessageTimer = 2.5;
          pushRadioLog(state, 'SAM LOCK BROKEN!');
        }
      }
      // Verified mr.asm:$F766-$F793: Decoy works against BOTH radar & IR missiles!
      const spoofedRadar =
        p.homingType === 'radar' &&
        (state.chaffTimer > 0 || state.ecmActive || state.decoyActive);
      const spoofedIr =
        p.homingType === 'ir' &&
        (state.flareTimer > 0 || state.irJammerActive || state.decoyActive);

      if (p.isGuided && (spoofedRadar || spoofedIr) && Math.random() < 0.8 * dt) {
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
        const maxClimb = p.speed * 0.85;
        p.vx += ((dx / dist2d) * p.speed - p.vx) * Math.min(1, steer);
        p.vy += ((dy / dist2d) * p.speed - p.vy) * Math.min(1, steer);
        p.vz += (Math.max(-maxClimb, Math.min(maxClimb, dz / timeToGo)) - p.vz) * Math.min(1, steer);
      }
    }

    if (p.kind === 'player_missile' || p.kind === 'enemy_sam' || p.kind === 'enemy_aam') {
      const trail = p.smoke ??= [];
      const last = trail[trail.length - 1];
      if (!last || Math.hypot(wrappedDelta(p.x, last.x), wrappedDelta(p.y, last.y), p.z - last.z) >= 16) {
        trail.push({ x: p.x, y: p.y, z: p.z });
        if (trail.length > 12) trail.shift();
      }
    }

    p.x = wrapWorldCoord(p.x + p.vx * dt);
    p.y = wrapWorldCoord(p.y + p.vy * dt);
    p.z += p.vz * dt;

    if (p.kind === 'enemy_cannon') {
      const dist = Math.hypot(wrappedDelta(state.x, p.x), wrappedDelta(state.y, p.y), state.z - p.z);
      if (dist < 32) {
        state.effects.push({ x: p.x, y: p.y, z: p.z, age: 0, duration: 0.45, kind: 'flak' });
        applyPlayerDamage(assets, state, 6, p.weaponName, cb, 0.2);
      } else if (p.z > GROUND_Z) {
        remaining.push(p);
      }
      continue;
    }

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
        // Isotropic 1:1 3D collision distance matching visual 3D renderer
        const d = Math.hypot(wrappedDelta(e.x, p.x), wrappedDelta(e.y, p.y), e.z - p.z);
        const hitRad = p.kind === 'player_cannon' ? 115 : 155;
        if (d < hitRad) {
          e.hp -= p.kind === 'player_cannon' ? 1 : 3;
          if (p.kind === 'player_cannon') {
            state.gunSparkTimer = 0.22;
            state.gunSparkHit = true;
          }
          consumed = true;
          state.effects.push({ x: e.x, y: e.y, z: e.z, age: 0, duration: 1.1, kind: 'explosion' });
          cb?.onExplosion?.();
          if (e.hp <= 0) {
            e.active = false;
            // C64 sb.asm:$8F42: any other missile tracking this killed aircraft goes ballistic
            for (const other of state.projectiles) {
              if (other !== p && other.targetEnemyId === e.id) other.isGuided = false;
            }
            if (state.lockedEnemyId === e.id) state.lockedEnemyId = null;
            state.rightMfdMode = 'R';
            pushRadioLog(state, 'ENEMY RADIO BDA:');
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
              // Cold War ROE check: shooting down a non-engaging aircraft on a Strike/Recon mission
              if (
                state.mission.config.region > 0 &&
                state.mission.config.tension === 0 &&
                !state.mission.isAirToAir &&
                e.lockLevel < 28 &&
                !e.interceptMode
              ) {
                state.roeViolations += 1;
                state.hudMessage = `COLD WAR ROE VIOLATION! UNPROVOKED KILL (${e.name.toUpperCase()})`;
                pushRadioLog(state, 'ROE VIOLATION!');
              } else {
                state.hudMessage = `SPLASH ONE! ${e.name.toUpperCase()} DESTROYED!`;
                pushRadioLog(state, `SPLASH ${e.name.slice(0, 9)}`);
              }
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
    targetGroundSlot?: number | null;
    isGuided?: boolean;
  }
): void {
  const maskBits = [0x7f, 0xbf, 0xdf, 0xef, 0xf7]; // C64 $8F90
  const blastRadius = p.kind === 'player_cannon' ? 105 : 220;

  // Gather all overlapping alive targets, then prioritize:
  // 1) armor-vulnerable targets over armor-immune neighbors (e.g. Durandal runway vs adjacent tower),
  // 2) exact guided targetGroundSlot, 3) closest impact distance.
  const candidates: { t: GroundTargetState; dist: number; isLocked: boolean; isVulnerable: boolean }[] = [];
  for (const t of state.groundTargets) {
    if (!t.alive) continue;
    const dx = Math.abs(wrappedDelta(t.x, p.x));
    const dy = Math.abs(wrappedDelta(t.y, p.y));
    if (dx > Math.max(blastRadius, t.hitboxHalfX * 2.2) || dy > Math.max(blastRadius, t.hitboxHalfY * 2.2)) {
      continue;
    }
    const armorBit = 1 << (t.armorClass & 7);
    const isVulnerable = (p.armorHitMask & armorBit) !== 0;
    const isLocked = Boolean(p.isGuided) && p.targetGroundSlot !== null && p.targetGroundSlot !== undefined && t.slot === p.targetGroundSlot;
    candidates.push({ t, dist: Math.hypot(dx, dy), isLocked, isVulnerable });
  }
  if (candidates.length === 0) return;

  candidates.sort((a, b) => {
    if (a.isVulnerable !== b.isVulnerable) return a.isVulnerable ? -1 : 1;
    if (a.isLocked !== b.isLocked) return a.isLocked ? -1 : 1;
    return a.dist - b.dist;
  });

  const t = candidates[0].t;
  {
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
    t.emitting = false;
    // C64 sb.asm:$BC36 auto-interrupts Right MFD to R (Radio) on combat BDA!
    state.rightMfdMode = 'R';
    pushRadioLog(state, 'ENEMY RADIO BDA:');
    // C64 sb.asm:$8F42: any other in-flight missile targeting this slot goes ballistic
    for (const other of state.projectiles) {
      if (other.targetGroundSlot === t.slot) other.isGuided = false;
    }
    if (t.maskBitIndex >= 0 && t.maskBitIndex < maskBits.length) {
      if (state.aliveMask[t.worldRow] && state.aliveMask[t.worldRow][t.worldCol] !== undefined) {
        state.aliveMask[t.worldRow][t.worldCol] &= maskBits[t.maskBitIndex];
      }
    } else if (t.maskBitIndex >= maskBits.length) {
      state.destroyedExtraPlacements.add(`${t.worldRow},${t.worldCol},${t.maskBitIndex}`);
    }

    // Authentic C64 linked SAM Radar / SAM Launcher coupling (sb.asm:$8EE6-$8F02):
    // 1. Destroying a SAM LAUNCHER (status_byte & $02) walks back ONLY to its immediate parent radar slot.
    let linkedNote = '';
    if (t.isLinkedLauncher) {
      for (let slot = t.slot - 1; slot >= 0; slot--) {
        const parent = findGroundTargetBySlot(state, slot);
        if (!parent || parent.isLinkedLauncher) continue;
        // Stop unconditionally at the battery's own parent slot so we never cross into an unrelated battery!
        if (parent.alive && parent.linkedLaunchers > 0) {
          parent.linkedLaunchers -= 1;
          if (parent.linkedLaunchers === 0) {
            linkedNote = ` — ${parent.name} BATTERY SILENCED!`;
            pushRadioLog(state, 'BATTERY SILENCED');
          }
        }
        break;
      }
    } else {
      // 2. Destroying a SAM RADAR immediately disables all surviving adjacent linked SAM LAUNCHERs!
      t.linkedLaunchers = 0;
      let disabledCount = 0;
      for (let slot = t.slot + 1; slot < t.slot + 5; slot++) {
        const child = findGroundTargetBySlot(state, slot);
        if (!child || !child.isLinkedLauncher) break;
        if (child.alive && !child.radarDisabled) {
          child.radarDisabled = true;
          disabledCount += 1;
        }
      }
      if (disabledCount > 0) {
        linkedNote = ` — ${disabledCount} LINKED LAUNCHER(S) BLINDED!`;
      }
    }

    if (!t.isHostile) {
      state.friendlyHits += 1;
      state.hudMessage = `WARNING! FRIENDLY TARGET HIT (${t.name})!`;
      pushRadioLog(state, 'FRIENDLY HIT!');
      state.hudMessageTimer = 4.0;
    } else if (!state.mission.isRecon && t.slot === state.mission.primaryTargetSlot && !state.primaryDestroyed) {
      // Verified ng.asm:$A17C: Primary target does NOT double-count into groundKills ($CF34)!
      state.primaryDestroyed = true;
      state.hudMessage = `PRIMARY TARGET DESTROYED: ${t.name}!${linkedNote} RTB NOW!`;
      pushRadioLog(state, 'PRIME TARGET HIT!');
      state.hudMessageTimer = 5.5;
      state.waypointIdx = 1;
      state.waypointX = state.mission.landingX;
      state.waypointY = state.mission.landingY;
      state.waypointLabel = state.mission.landingBaseName;
    } else if (t.slot === state.mission.secondaryTargetSlot && !state.secondaryDestroyed) {
      state.secondaryDestroyed = true;
      state.hudMessage = `SECONDARY TARGET DESTROYED: ${t.name}!${linkedNote}`;
      pushRadioLog(state, 'SECOND TGT HIT!');
      state.hudMessageTimer = 4.2;
    } else {
      state.groundKills += 1;
      // Cold War ROE check: striking a non-engaging, non-primary, non-secondary site
      if (
        state.mission.config.region > 0 &&
        state.mission.config.tension === 0 &&
        t.lockLevel < 28 &&
        !t.isLinkedLauncher
      ) {
        state.roeViolations += 1;
        state.hudMessage = `COLD WAR ROE VIOLATION! UNAUTHORIZED STRIKE ON ${t.name}`;
        pushRadioLog(state, 'ROE VIOLATION!');
        state.hudMessageTimer = 4.0;
      } else {
        state.hudMessage = `TARGET DESTROYED: ${t.name}!${linkedNote}`;
        pushRadioLog(state, `HIT: ${t.name.slice(0, 11)}`);
        state.hudMessageTimer = 3.5;
      }
    }
    return;
  }
}

function applyPlayerDamage(
  assets: GameAssets,
  state: FlightSimState,
  dmg: number,
  source: string,
  cb?: CombatCallbacks,
  subsystemDamageChance = 1.0
): void {
  cb?.onHitPlayer?.();
  // Authentic C64 hit screen shake + red/orange/yellow border strobe (sb.asm:$8782, mr.asm:$FA90)
  state.screenShakeTimer = Math.max(state.screenShakeTimer, 0.55);
  state.screenShakeMag = Math.max(state.screenShakeMag, dmg >= 30 ? 7 : 3);
  state.borderFlashTimer = Math.max(state.borderFlashTimer, 0.45);

  if (state.mission.config.landingMode === 0) {
    state.hudMessage = `HIT BY ${source} — NO-CRASH ARMOR ABSORBED DAMAGE`;
    state.hudMessageTimer = 3.0;
    return;
  }
  // C64 mr.asm:$FA74-$FA9B: early countermeasure activation (0..6 ticks) scales missile damage down
  const cmMitigation = dmg >= 30 ? Math.max(0.15, 1 - Math.floor(state.cmActiveTicks) * 0.16) : 1;
  const scaledDmg = Math.round(dmg * cmMitigation);
  state.hullHp = Math.max(0, state.hullHp - scaledDmg);
  if (dmg >= 30 && state.cmActiveTicks < 5) {
    state.hitsRemaining = Math.max(0, state.hitsRemaining - 1);
  }
  if (state.hullHp <= 0 || (dmg >= 30 && state.hitsRemaining <= 0)) {
    // Authentic C64 mr.asm:$FA9F / m.asm:$32FC: fatal missile hit triggers crippled plunge for live EJECT window!
    if (!state.onGround && state.z > GROUND_Z + 18) {
      state.crippledPlunge = true;
      state.fuel = 0;
      state.engineRunning = false;
      state.engineState = 0;
      state.rightMfdMode = 'R';
      state.hudMessage = `CRITICAL HIT BY ${source}! ENGINE OUT — EJECT NOW (SHIFT+E)!`;
      state.hudMessageTimer = 6.0;
      pushRadioLog(state, 'MAYDAY! EJECT!');
      return;
    }
    triggerCrash(assets, state, `SHOT DOWN BY ${source}`, cb, 3);
    return;
  }
  if (subsystemDamageChance < 1.0 && Math.random() >= subsystemDamageChance) {
    state.hudMessage = `HIT BY ${source}! (HULL ${state.hullHp}%)`;
    state.hudMessageTimer = 2.0;
    return;
  }
  // Exact 4 two-tier C64 $83FA damage pairs:
  //  1. FLGT CNTL (OK -> LGT -> HVY + random roll/pitch jitter)
  //  2. BAY DOORS (Tier 1: JAM in current state) -> FIRE CNTL (Tier 2: OUT)
  //  3. FUEL TANK (leak 3 -> 6)
  //  4. JAMMERS (Tier 1: OUT) -> DECOYS (Tier 2: OUT)
  const r = Math.random();
  state.rightMfdMode = 'S';
  if (r < 0.25) {
    state.damageFuelTank = true;
    state.fuelLeak = Math.min(6, state.fuelLeak + 3);
    state.hudMessage = `HIT BY ${source}! FUEL TANK LEAK!`;
    pushRadioLog(state, 'DMG: FUEL LEAK');
  } else if (r < 0.5) {
    state.damageFlightCtrl = true;
    state.damageFlightCtrlTier = state.damageFlightCtrlTier < 2 ? ((state.damageFlightCtrlTier + 1) as 1 | 2) : 2;
    const lvl = state.damageFlightCtrlTier === 2 ? 'HEAVY (CONTROLS UNSTABLE)' : 'LIGHT';
    state.hudMessage = `HIT BY ${source}! FLIGHT CONTROLS ${lvl}!`;
    pushRadioLog(state, state.damageFlightCtrlTier === 2 ? 'DMG: FLGT HVY!' : 'DMG: FLGT LGT');
  } else if (r < 0.75) {
    if (!state.damageBayDoors) {
      state.damageBayDoors = true;
      state.hudMessage = `HIT BY ${source}! BAY DOORS JAMMED ${state.bayDoorsOpen ? 'OPEN' : 'CLOSED'}!`;
      pushRadioLog(state, 'DMG: BAY JAMMED');
    } else {
      state.damageFireCtrl = true;
      state.hudMessage = `HIT BY ${source}! FIRE CONTROL KNOCKED OUT!`;
      pushRadioLog(state, 'DMG: FIRE CNTL');
    }
  } else {
    if (!state.damageJammers) {
      state.damageJammers = true;
      state.ecmActive = false;
      state.irJammerActive = false;
      state.hudMessage = `HIT BY ${source}! ECM/IR JAMMERS OUT!`;
      pushRadioLog(state, 'DMG: JAMMERS OUT');
    } else {
      state.damageDecoys = true;
      state.decoyActive = false;
      state.hudMessage = `HIT BY ${source}! TOWED DECOYS KNOCKED OUT!`;
      pushRadioLog(state, 'DMG: DECOYS OUT');
    }
  }
  state.hudMessageTimer = 4.0;
}

export function cycleLockedTarget(state: FlightSimState, weapon?: WeaponDef): void {
  const guidedGround = weapon?.category === 'guided_air_to_ground';
  const airWeapon = weapon?.category === 'air_to_air';
  const groundWeapon =
    guidedGround || weapon?.category === 'bomb_unguided' || weapon?.category === 'camera';

  if (airWeapon || (!groundWeapon && state.targetMode === 'aa')) {
    const activeEnemies = state.enemies.filter((e) => e.active);
    if (activeEnemies.length > 0) {
      const curIdx = activeEnemies.findIndex((e) => e.id === state.lockedEnemyId);
      const next = activeEnemies[(curIdx + 1) % activeEnemies.length];
      state.lockedTargetKind = 'air';
      state.lockedEnemyId = next.id;
      state.waypointX = next.x;
      state.waypointY = next.y;
      state.waypointLabel = next.name.toUpperCase();
      state.hudMessage = `A/A LOCK: ${next.name.toUpperCase()}`;
      state.hudMessageTimer = 2.5;
      return;
    }
    if (airWeapon) {
      state.lockedEnemyId = null;
      state.lockedTargetKind = 'waypoint';
      state.hudMessage = 'NO AIR TARGETS';
      state.hudMessageTimer = 2;
      return;
    }
  }

  if (!groundWeapon && state.enemies.some((e) => e.active) && state.lockedTargetKind !== 'air') {
    const e = state.enemies.find((en) => en.active)!;
    state.lockedTargetKind = 'air';
    state.lockedEnemyId = e.id;
    state.waypointX = e.x;
    state.waypointY = e.y;
    state.waypointLabel = e.name.toUpperCase();
    state.hudMessage = `AIR LOCK: ${e.name.toUpperCase()}`;
    state.hudMessageTimer = 2.5;
    return;
  }

  const aliveHostiles = state.groundTargets.filter(t => guidedGround ? matchesGroundSeeker(weapon, t) : t.alive && t.isHostile);
  if (guidedGround && !aliveHostiles.length) {
    state.lockedGroundSlot = -1;
    state.lockedEnemyId = null;
    state.lockedTargetKind = 'waypoint';
    state.hudMessage = 'NO MATCHING TARGET';
    state.hudMessageTimer = 2;
    return;
  }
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
