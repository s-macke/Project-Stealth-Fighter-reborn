/**
 * 60 FPS Continuous-Time Flight Dynamics Engine derived directly from verified
 * C64 formulas in `disasm/m.asm` ($2DCA-$35B6) & `disasm/ng.asm` ($A01B-$A142).
 *
 * Key verified alignments:
 *  - Unified C64 `PLAYER_Z` scale (`6..4040`, `Z_TO_FEET = 10` -> 0..40,340 ft AGL)
 *  - True `m.asm:$30DA` engine-off glide offset (`+28`) + altitude TAS bonus `min(z>>8, 8)`
 *  - True C64 drag terms (bay doors `6`, ordnance/fuel weight factor, gear `4`/`8` overspeed,
 *    flaps `4`, speed brake `max(9, airspeed>>2)` + 2x decel, induced turn drag)
 *  - C64 lift/sink balance (`m.asm:$32C9-$3325`) enabling smooth flared landings
 *  - Bank-angle stall load factor (`10` level -> `28` at 90 deg bank, `-4` flaps)
 *  - Inverted pitch (`cos(roll)`) + vertical loops crossing +/-90 deg
 *  - `hasTakenOff` ($77F6) + continuous on-ground surface/carrier deck checks
 *  - Exact Easy/Realistic touchdown envelope (requires Gear `$83F1`, NOT Flaps)
 *  - Decoupled `realDt` (stick/throttle/UI) vs sub-stepped `simDt` during 4x warp
 */

import type { GameAssets, TheaterRunway } from '../assets';
import { mountainContact } from './mountainTerrain';
import { isPointInFriendlyBox } from '../state/missionGen';
import { selectWaypoint, type FlightSimState, type SimInputState } from './simState';

export const C64_TICKS_PER_SEC = 7.0;

// World horizontal speed scale (1 tile = 2048 units; cruise 55 -> ~185 units/sec)
export const SPEED_TO_WORLD_UNITS = 3.4;
// Exact C64 PLAYER_Z ($0006..$0FC8 = 6..4040) -> 0..40,340 ft AGL
export const GROUND_Z = 6;
export const CEILING_Z = 4040;
export const Z_TO_FEET = 10;

export function altitudeFeet(z: number): number {
  return Math.max(0, Math.round((z - GROUND_Z) * Z_TO_FEET));
}

export function wrapWorldCoord(v: number): number {
  const m = v % 65536;
  return m < 0 ? m + 65536 : m;
}

export function wrapAngle(rad: number): number {
  const twoPi = Math.PI * 2;
  const m = rad % twoPi;
  return m < 0 ? m + twoPi : m;
}

export function shortestAngleDiff(target: number, current: number): number {
  let d = wrapAngle(target - current);
  if (d > Math.PI) d -= Math.PI * 2;
  return d;
}

export function wrappedCoordDelta(a: number, b: number): number {
  return ((((a - b + 32768) % 65536) + 65536) % 65536) - 32768;
}

export function worldToTileCell(x: number, y: number): { col: number; row: number } {
  const wx = wrapWorldCoord(x);
  const wy = wrapWorldCoord(y);
  const col = ((Math.floor(wx) + 0x400) >> 11) & 31;
  const row = ((Math.floor(wy) + 0x400) >> 11) & 31;
  return { col, row };
}

/**
 * Exact C64 `ng.asm:NG_CLASSIFY_LANDING_ZONE` ($BABC-$BB10, table `D_BB07` $B9B8-$BB10).
 * Scans the region's landing/ejection zone rectangles in high-byte coordinates `[x_hi, y_hi]`.
 * First matching rect (`x_hi_min <= xHi < x_hi_max && y_hi_min <= yHi < y_hi_max`) returns its
 * outcome code (`1` or `2` = Friendly SAR Rescue); default is `3` (Hostile / Captured).
 */
export function classifyLandingZone(
  assets: GameAssets,
  region: number,
  x: number,
  y: number
): number {
  const xHi = (Math.floor(wrapWorldCoord(x)) >> 8) & 0xff;
  const yHi = (Math.floor(wrapWorldCoord(y)) >> 8) & 0xff;
  const zones = assets.debriefData.landing_zones_by_region[region] ?? [];
  for (const r of zones) {
    if (xHi >= r.x_hi_min && xHi < r.x_hi_max && yHi >= r.y_hi_min && yHi < r.y_hi_max) {
      return r.outcome_code;
    }
  }
  return 3;
}

export function findRunwayUnderPoint(
  state: FlightSimState,
  x: number,
  y: number
): TheaterRunway | null {
  for (const rw of state.theater.runways) {
    if (rw.x === 0 && rw.y === 0) continue;
    // Slight playability margin over raw C64 byte half-sizes while avoiding overlapping adjacent decks
    const hx = rw.is_carrier ? Math.max(72, rw.half_x * 2.0) : Math.max(64, rw.half_x * 2.2);
    const hy = rw.is_carrier ? Math.max(100, rw.half_y * 2.0) : Math.max(110, rw.half_y * 1.8);
    const dx = Math.abs(wrappedCoordDelta(x, rw.x));
    const dy = Math.abs(wrappedCoordDelta(y, rw.y));
    if (dx <= hx && dy <= hy) {
      return rw;
    }
  }
  return null;
}

export function isCarrierDeck(
  state: FlightSimState,
  rw: TheaterRunway | null
): boolean {
  if (!rw) return false;
  if (rw.is_carrier) return true;
  const { col, row } = worldToTileCell(rw.x, rw.y);
  const tid = state.theater.tilemap[row]?.[col] ?? 4;
  return state.theater.tiles[tid]?.is_water_or_crash ?? false;
}

/**
 * Computes angular heading error (radians, 0..PI) relative to a runway/carrier centerline.
 * Verified across all 5 theaters (`w0`-`w4` / `br` $8399): every runway & carrier is oriented
 * North-South (000° / 180°). In Realistic mode, carriers require stern-to-bow approach (000°).
 */
export function computeRunwayHeadingError(
  heading: number,
  rw: TheaterRunway,
  realisticCarrierOneWay: boolean,
  isCarrierOverride?: boolean
): number {
  const errNorth = Math.abs(shortestAngleDiff(0, heading));
  if ((isCarrierOverride ?? rw.is_carrier) && realisticCarrierOneWay) {
    return errNorth;
  }
  const errSouth = Math.abs(shortestAngleDiff(Math.PI, heading));
  return Math.min(errNorth, errSouth);
}

export interface PhysicsCallbacks {
  onExplosion?: () => void;
  onAlert?: () => void;
  onPullUp?: () => void;
  onTouchdown?: () => void;
}

/**
 * Computes normalized aircraft weight/drag factor (~0.86 clean/low-fuel .. ~1.22 heavy strike/full-fuel)
 * from remaining internal bay ordnance and fuel load.
 */
export function computeAircraftWeightFactor(assets: GameAssets, state: FlightSimState): {
  weightFactor: number;
  ordnanceDrag: number;
} {
  let ordnanceMass = 0;
  for (const b of state.bays) {
    if (b.weaponId < 0 || b.ammo <= 0) continue;
    const wdef = assets.weapons[b.weaponId];
    if (!wdef) continue;
    if (wdef.category === 'air_to_air') ordnanceMass += b.ammo * 0.35;
    else if (wdef.category === 'guided_air_to_ground') ordnanceMass += b.ammo * 1.15;
    else if (wdef.category === 'bomb_unguided') ordnanceMass += b.ammo * 1.05;
    else if (wdef.category === 'fuel_tank') ordnanceMass += b.ammo * 2.2;
    else ordnanceMass += 0.25;
  }
  const fuelRatio = state.maxFuel > 0 ? Math.max(0, Math.min(1, state.fuel / state.maxFuel)) : 0;
  // Nominal mid-load (~4.0 ordnance + 0.65 fuel -> 1.00)
  const weightFactor = Math.max(0.85, Math.min(1.22, 0.85 + ordnanceMass * 0.028 + fuelRatio * 0.14));
  const ordnanceDrag = Math.min(10, Math.round(ordnanceMass * 1.1));
  return { weightFactor, ordnanceDrag };
}

export function stepFlightPhysics(
  assets: GameAssets,
  state: FlightSimState,
  input: SimInputState,
  rawDt: number,
  cb?: PhysicsCallbacks
): void {
  if (state.paused || state.ended) return;

  // Always clamp realDt so tab switches never spike throttle/controls
  const realDt = Math.min(Math.max(rawDt, 0.001), 0.05);
  state.uiClockSec += realDt;

  if (state.hudMessageTimer > 0) {
    state.hudMessageTimer = Math.max(0, state.hudMessageTimer - realDt);
  }
  if (state.rwrToneCooldown > 0) {
    state.rwrToneCooldown = Math.max(0, state.rwrToneCooldown - realDt);
  }

  // C64 sb.asm:$B9CA-$B9DF auto-cancels 4x time compression on radar threat or gear down
  if (state.timeCompression === 4 && (state.rwrAlertLevel >= 2 || state.gearDown || state.onGround)) {
    state.timeCompression = 1;
    state.hudMessage = 'TIME COMPRESSION CANCELLED';
    state.hudMessageTimer = 2.0;
  }

  // 1. Real-time throttle input (0..35, decoupled from 4x warp)
  const throttleRate = 18;
  if (state.engineRunning) {
    if (input.analogThrottle !== undefined) {
      state.engineState = 6 + 29 * Math.max(0, Math.min(1, input.analogThrottle));
    }
    if (input.analogThrottleDelta) {
      state.engineState = Math.max(
        6,
        Math.min(35, state.engineState + input.analogThrottleDelta * throttleRate * realDt)
      );
    }
    if (input.throttleUp) {
      state.engineState = Math.min(35, state.engineState + throttleRate * realDt);
    }
    if (input.throttleDown) {
      state.engineState = Math.max(6, state.engineState - throttleRate * realDt);
    }
  } else {
    state.engineState = 0;
  }

  // 2. Real-time manual stick pitch/roll (decoupled from 4x warp!)
  applyControls(state, input, realDt);

  // 3. Sub-step kinematics & fuel (4 substeps during 4x warp to prevent runway/ground tunneling)
  const substeps = state.timeCompression;
  for (let i = 0; i < substeps; i++) {
    if (state.ended) break;
    stepSimulationSlice(assets, state, realDt, cb);
  }
}

export function computeDynamicStallSpeed(assets: GameAssets, state: FlightSimState): number {
  const { weightFactor } = computeAircraftWeightFactor(assets, state);
  const bankFactor = Math.abs(Math.sin(state.roll));
  return Math.max(6, (10 + bankFactor * 18) * weightFactor - (state.flapsDown ? 4 : 0));
}

function applyControls(state: FlightSimState, input: SimInputState, realDt: number): void {
  const ctrlTier = state.damageFlightCtrlTier > 0 ? state.damageFlightCtrlTier : state.damageFlightCtrl ? 1 : 0;
  const controlAuth = ctrlTier === 2 ? 0.45 : ctrlTier === 1 ? 0.58 : 1.0;
  const sens = input.stickSensitivity ?? 1.0;
  const rollSpeed = 2.05 * controlAuth * sens;
  const pitchSpeed = 1.15 * controlAuth * sens;
  const roll = input.rollLeft || input.rollRight
    ? Number(Boolean(input.rollRight)) - Number(Boolean(input.rollLeft)) : input.analogRoll ?? 0;
  const rawPitch = input.pitchUp || input.pitchDown
    ? Number(Boolean(input.pitchUp)) - Number(Boolean(input.pitchDown)) : input.analogPitch ?? 0;
  const pitch = input.invertPitch ? -rawPitch : rawPitch;
  const manualStick = roll !== 0 || pitch !== 0;

  // Authentic C64 m.asm:$2DF9-$2EA7: Heavy flight control damage ($03 Tier 2) injects random pitch/roll jitter
  if (!state.onGround && ctrlTier >= 2) {
    state.roll += (Math.random() - 0.5) * 0.65 * realDt;
    state.pitch += (Math.random() - 0.5) * 0.32 * realDt;
  }
  // Authentic C64 m.asm:$2E63-$2EA7: Low-altitude high-speed buffeting (airspeed >= 24, 6 < Z < 52; 2x below Z=32)
  if (!state.onGround && state.airspeed >= 24 && state.z > GROUND_Z && state.z < 52) {
    const mult = state.z < 32 ? 2.0 : 1.0;
    state.pitch += (Math.random() - 0.5) * 0.22 * mult * realDt;
    state.screenShakeTimer = Math.max(state.screenShakeTimer, 0.12);
    state.screenShakeMag = Math.max(state.screenShakeMag, 1.4 * mult);
  }

  if (manualStick && state.autopilot) {
    state.autopilot = false;
  }

  if (state.onGround) {
    state.roll = 0;
    // Nosewheel steering only when rolling (m.asm:$2E1F-$2E22)
    if (state.airspeed > 0.8) {
      const steerRate = 0.65 * Math.min(1, state.airspeed / 10);
      state.heading = wrapAngle(state.heading + roll * steerRate * realDt);
    }
    // Liftoff / rotation
    const liftoffSpeed = state.flapsDown ? 13.5 : 16.5;
    if (state.airspeed >= liftoffSpeed && (pitch > .1 || state.catapultActive)) {
      state.onGround = false;
      state.hasTakenOff = true;
      state.catapultActive = false;
      state.arrestedOnCarrier = false;
      state.pitch = 0.16;
      state.z = GROUND_Z + 3;
      state.hudMessage = 'AIRBORNE — RAISE GEAR (G)';
      state.hudMessageTimer = 3.5;
    } else {
      state.pitch = 0;
    }
    return;
  }

  if (state.autopilot) {
    // Auto-sequence intermediate stealth waypoints (WP3 Ingress -> WP1 Primary, WP4 Egress -> WP2 Home)
    const wx = wrappedCoordDelta(state.waypointX, state.x);
    const wy = wrappedCoordDelta(state.waypointY, state.y);
    if (Math.hypot(wx, wy) < 850) {
      if (state.waypointIdx === 2) {
        selectWaypoint(state, 0);
        state.hudMessage = `INS: REACHED WP #3 -> ADVANCING TO WP #1 (${state.waypointLabel})`;
        state.hudMessageTimer = 3.0;
      } else if (state.waypointIdx === 3) {
        selectWaypoint(state, 1);
        state.hudMessage = `INS: REACHED WP #4 -> ADVANCING TO WP #2 (${state.waypointLabel})`;
        state.hudMessageTimer = 3.0;
      }
    }

    // Smooth wrapped-torus steering toward active waypoint & smooth altitude hold
    const awx = wrappedCoordDelta(state.waypointX, state.x);
    const awy = wrappedCoordDelta(state.waypointY, state.y);
    const targetHdg = Math.atan2(awx, awy);
    const hdgErr = shortestAngleDiff(targetHdg, state.heading);
    const desiredRoll = Math.max(-0.62, Math.min(0.62, hdgErr * 1.7));
    const smoothRoll = 1 - Math.exp(-3.2 * realDt);
    state.roll += (desiredRoll - state.roll) * smoothRoll;

    // Hold current cruise altitude cleanly (only climb out if dangerously low < 120 Z = 1,140 ft)
    const desiredPitch =
      state.z < 120
        ? Math.min(0.22, (160 - state.z) * 0.004)
        : Math.max(-0.08, Math.min(0.08, -state.vz * 0.002));
    const smoothPitch = 1 - Math.exp(-2.8 * realDt);
    state.pitch += (desiredPitch - state.pitch) * smoothPitch;
    return;
  }

  // Roll input
  state.roll += roll * rollSpeed * realDt;
  if (roll === 0 && Math.abs(state.roll) < 0.08) {
    state.roll *= Math.exp(-4.5 * realDt);
  }
  if (state.roll > Math.PI) state.roll -= Math.PI * 2;
  if (state.roll < -Math.PI) state.roll += Math.PI * 2;

  // Pitch input modulated by cos(roll) for authentic inverted flight & vertical loops (m.asm:$2EA9-$2F0D)
  const cosR = Math.cos(state.roll);
  const pitchDelta = pitch * pitchSpeed * cosR * realDt;

  state.pitch += pitchDelta;

  // Vertical loop wrap across +/-90 deg (m.asm:$2EDE-$2F0D flips roll by 180 deg & heading by 180 deg)
  const halfPi = Math.PI * 0.5;
  if (state.pitch > halfPi) {
    state.pitch = Math.PI - state.pitch;
    state.heading = wrapAngle(state.heading + Math.PI);
    state.roll = state.roll > 0 ? state.roll - Math.PI : state.roll + Math.PI;
  } else if (state.pitch < -halfPi) {
    state.pitch = -Math.PI - state.pitch;
    state.heading = wrapAngle(state.heading + Math.PI);
    state.roll = state.roll > 0 ? state.roll - Math.PI : state.roll + Math.PI;
  }
}

function stepSimulationSlice(
  assets: GameAssets,
  state: FlightSimState,
  dt: number,
  cb?: PhysicsCallbacks
): void {
  state.elapsedSec += dt;

  // If bay doors were damaged while open ("JAMMED OPEN"), never auto-close them!
  if (state.bayDoorTimer > 0 && !state.damageBayDoors) {
    state.bayDoorTimer -= dt;
    if (state.bayDoorTimer <= 0) {
      state.bayDoorsOpen = false;
    }
  }
  if (state.chaffTimer > 0) state.chaffTimer = Math.max(0, state.chaffTimer - dt);
  if (state.flareTimer > 0) state.flareTimer = Math.max(0, state.flareTimer - dt);

  // 1. Fuel consumption (exact m.asm:$2FDD-$3036)
  const engInt = state.engineRunning ? Math.round(state.engineState) : 0;
  let baseBurn = engInt <= 32 ? engInt >> 2 : engInt === 33 ? 9 : engInt === 34 ? 11 : 13;
  baseBurn += state.fuelLeak;
  state.fuelBurnRate = baseBurn;

  state.fuel = Math.max(0, state.fuel - baseBurn * C64_TICKS_PER_SEC * 0.65 * dt);
  state.bingoFuel = state.fuel < 0x1800; // < 6,144 units (~15% of base tank)
  if (state.fuel <= 0 && state.engineRunning) {
    state.engineRunning = false;
    state.engineState = 0;
    state.hudMessage = 'FLAMEOUT — FUEL EXHAUSTED!';
    state.hudMessageTimer = 3.5;
  }

  // 2. Target airspeed & verified C64 drag equation (m.asm:$3037-$316F)
  const thrustSpeed = state.engineRunning ? state.engineState * 1.5 : 0;
  // Verified m.asm:$30D7-$3117: +28 ($1C) is ENGINE-OFF AIRBORNE GLIDE offset; powered flight gets altitude TAS bonus!
  const altBonus = state.engineRunning ? Math.min(8, Math.floor(state.z / 256)) : 0;
  const glideBaseline = !state.engineRunning && !state.onGround ? 28 : 0;
  const pitchGravityScale = !state.engineRunning ? 32 : 22;
  const gravityDelta = state.onGround ? 0 : -pitchGravityScale * Math.sin(state.pitch);

  const { weightFactor, ordnanceDrag } = computeAircraftWeightFactor(assets, state);
  const bayDrag = (state.bayDoorsOpen ? 6 : 0) + ordnanceDrag;
  const fuelDrag = Math.min(7, Math.floor(state.fuel / 8192));
  // Gear overspeed drag jumps 4 -> 8 when airspeed >= 28 ($1C) (mr.asm:$F405-$F418)
  const gearDrag = state.gearDown ? (state.airspeed >= 28 ? 8 : 4) : 0;
  const flapsDrag = state.flapsDown ? 4 : 0;
  const speedBrakeDrag = state.speedBrake ? Math.max(9, Math.floor(state.airspeed / 4)) : 0;
  const inducedTurnDrag = state.onGround ? 0 : Math.floor(Math.abs(Math.sin(state.roll)) * 10);

  const totalDrag = bayDrag + fuelDrag + gearDrag + flapsDrag + speedBrakeDrag + inducedTurnDrag;

  let targetSpeed = Math.max(0, thrustSpeed + altBonus + glideBaseline + gravityDelta - totalDrag);
  if (state.onGround && (!state.engineRunning || state.engineState <= 6 || state.arrestedOnCarrier)) {
    targetSpeed = 0;
  }

  // Carrier catapult boost on ANY carrier deck (both stern runways[0] and bow catapult deck runways[1])
  const currentRw = state.onGround ? findRunwayUnderPoint(state, state.x, state.y) : null;
  const onCarrierDeck = isCarrierDeck(state, currentRw);
  if (state.onGround && !state.arrestedOnCarrier && onCarrierDeck && state.engineRunning && state.engineState >= 28) {
    state.catapultActive = true;
    targetSpeed = Math.max(targetSpeed, 26);
  } else if (state.catapultActive && (!state.onGround || !state.engineRunning || state.engineState < 20 || state.arrestedOnCarrier)) {
    state.catapultActive = false;
  }

  // Airspeed slew (2x deceleration when speedbrake extended above speed 24, or arresting wire)
  const accelRate = state.catapultActive ? 22 : 5.5 / weightFactor;
  const decelRate = state.arrestedOnCarrier
    ? 30
    : state.speedBrake && state.airspeed >= 24
      ? 12
      : 6.2;

  if (state.airspeed < targetSpeed) {
    state.airspeed = Math.min(targetSpeed, state.airspeed + accelRate * dt);
  } else {
    state.airspeed = Math.max(targetSpeed, state.airspeed - decelRate * dt);
  }

  // Wheel brakes apply at any throttle while on ground (m.asm:$3074-$308A)
  if (state.onGround && state.speedBrake) {
    state.airspeed = Math.max(0, state.airspeed - 9 * dt);
  }

  // 3. Coordinated turn & bank-angle stall load factor (m.asm:$2F7B-$2FDA)
  let aerodynamicStall = false;
  if (!state.onGround) {
    // Bank-angle stall rises from 10 (level/inverted) to 28 (90 deg knife-edge), scaled by aircraft weight, minus 4 with flaps
    const stallSpeed = computeDynamicStallSpeed(assets, state);
    const wasStalling = state.stallWarning;

    // Hysteresis + 0.85s minimum warning hold prevents 1-frame 60 FPS flicker when wing-leveling
    // drops bankFactor below stallSpeed immediately on the next frame!
    if (state.airspeed <= stallSpeed) {
      state.stallWarning = true;
      state.stallWarningTimer = 0.85;
      if (!wasStalling) {
        cb?.onAlert?.();
      }
    } else if (state.stallWarning) {
      state.stallWarningTimer = Math.max(0, state.stallWarningTimer - dt);
      if (state.stallWarningTimer <= 0 && state.airspeed >= stallSpeed + 2.5) {
        state.stallWarning = false;
      }
    }

    // Apply aerodynamic stall nose-drop, wing-leveling & sink ONLY while aerodynamically stalled
    // (decoupled from the 0.85s visual hold timer so recovery feels immediate!)
    aerodynamicStall = state.airspeed <= stallSpeed + (wasStalling ? 1.5 : 0);
    if (aerodynamicStall) {
      // C64 stall: nose drops toward -67.5 deg and wings roll toward nearest level (0 or PI)
      state.pitch = Math.max(-1.18, state.pitch - 0.55 * dt);
      const nearestLevel = Math.abs(state.roll) > Math.PI * 0.5 ? (state.roll > 0 ? Math.PI : -Math.PI) : 0;
      state.roll += (nearestLevel - state.roll) * (1 - Math.exp(-2.2 * dt));
    }

    const turnRate = Math.sin(state.roll) * 0.55 * Math.min(1.25, state.airspeed / 32);
    state.heading = wrapAngle(state.heading + turnRate * dt);
  } else {
    state.stallWarning = false;
    state.stallWarningTimer = 0;
  }

  // 4. Integrate 3D position + C64 lift/sink vertical balance (m.asm:$32C9-$3325)
  const worldSpeed = state.airspeed * SPEED_TO_WORLD_UNITS;
  const horizSpeed = worldSpeed * Math.cos(state.pitch);
  const vx = Math.sin(state.heading) * horizSpeed;
  const vy = Math.cos(state.heading) * horizSpeed;

  let vz = 0;
  if (!state.onGround) {
    // Base climb/dive from flight-path pitch (scaled to C64 Z units: ~1/4 of horizontal)
    const pitchClimb = worldSpeed * Math.sin(state.pitch) * 0.25;
    // C64 lift/sink balance: low throttle (<30) + slow speed gently sinks even while flared!
    const pitchUnits = (state.pitch / (Math.PI * 2)) * 256;
    const thrustLift = ((state.engineRunning ? state.engineState : 0) - 24) * 0.55;
    const flapsLift = state.flapsDown ? 5.5 : 0;
    const speedDeficitSink = Math.max(0, 23 - pitchUnits - state.airspeed) * 1.1;
    const stallSink = aerodynamicStall ? 14 : 0;
    vz = pitchClimb + (thrustLift + flapsLift - speedDeficitSink - stallSink) * 0.48;
    // Authentic C64 m.asm:$32FC-$330C: fatal missile hit triggers uncontrollable -30/tick plunge for live bailout window!
    if (state.crippledPlunge) {
      state.pitch = Math.max(-0.95, state.pitch - 0.35 * dt);
      vz = Math.min(vz, -180);
    }
  }

  const dx = vx * dt;
  const dy = vy * dt;
  const dz = Math.min(CEILING_Z - state.z, vz * dt);
  const hit = mountainContact(state, dx, dy, dz, GROUND_Z, true);
  const travel = hit?.time ?? 1;
  state.vz = vz;
  state.x = wrapWorldCoord(state.x + dx * travel);
  state.y = wrapWorldCoord(state.y + dy * travel);
  state.z += dz * travel;
  if (hit) {
    if (state.mission.config.landingMode === 0) {
      state.z = hit.height + 18;
      state.airspeed = Math.max(state.airspeed, 20);
      state.pitch = Math.max(state.pitch, 0.14);
      state.vz = Math.max(0, vz);
      state.roll = 0;
      state.onGround = false;
      state.hudMessage = `${hit.structure ?? 'MOUNTAIN'} — PULL UP!`;
      state.hudMessageTimer = 2.5;
      cb?.onPullUp?.();
    } else {
      triggerCrash(
        assets,
        state,
        state.crippledPlunge
          ? 'AIRCRAFT DESTROYED BY ENEMY MISSILES — CRASHED BEFORE EJECTING'
          : `CRASHED INTO ${hit.structure ?? 'MOUNTAIN'}`,
        cb,
        state.crippledPlunge ? 3 : 1,
        state.z
      );
    }
    return;
  }

  // Update friendly airspace indicator ($03FF)
  state.inFriendlyAirspace = isPointInFriendlyBox(
    assets,
    state.mission.config.region,
    state.x,
    state.y
  );

  // Low-altitude GPWS warning with hysteresis + 0.75s minimum hold (no 1-frame 60 FPS flicker!)
  if (!state.onGround && !state.gearDown && state.z < 46 && state.vz < -10) {
    if (!state.lowAltWarning) cb?.onPullUp?.();
    state.lowAltWarning = true;
    state.lowAltWarningTimer = 0.75;
  } else if (state.lowAltWarning) {
    state.lowAltWarningTimer = Math.max(0, state.lowAltWarningTimer - dt);
    if (state.onGround || state.gearDown || (state.lowAltWarningTimer <= 0 && (state.z >= 56 || state.vz >= -2))) {
      state.lowAltWarning = false;
      state.lowAltWarningTimer = 0;
    }
  }

  // 5. Touchdown & Continuous On-Ground Surface Checks (no driving off carrier onto ocean!)
  if (!state.onGround && state.z <= GROUND_Z) {
    handleTouchdown(assets, state, cb);
  } else if (state.onGround) {
    validateOnGroundState(assets, state, cb);
  }
}

function validateOnGroundState(
  assets: GameAssets,
  state: FlightSimState,
  cb?: PhysicsCallbacks
): void {
  const rw = findRunwayUnderPoint(state, state.x, state.y);
  const { col, row } = worldToTileCell(state.x, state.y);
  const tileId = state.theater.tilemap[row]?.[col] ?? 4;
  const isWaterOrRough = state.theater.tiles[tileId]?.is_water_or_crash ?? true;

  // Taxiing off carrier deck or runway onto water/rough terrain crashes (except Mode 0)
  if (!rw && isWaterOrRough) {
    if (state.mission.config.landingMode === 0) {
      // No Crashes mode bounces safely back into flight
      state.onGround = false;
      state.z = GROUND_Z + 18;
      state.pitch = 0.14;
      state.airspeed = Math.max(state.airspeed, 20);
      state.hudMessage = 'WATER BOUNDARY — AIRBORNE (NO CRASHES)';
      state.hudMessageTimer = 2.5;
      cb?.onAlert?.();
    } else {
      triggerCrash(assets, state, 'DROVE OFF DECK / RUNWAY INTO WATER', cb, state.fuel <= 0 ? 2 : 1);
    }
    return;
  }

  // Authentic C64 sb.asm:$879F-$87B3: off-runway rough-ground rolling rumble
  if (!rw && state.airspeed > 1) {
    state.screenShakeTimer = Math.max(state.screenShakeTimer, 0.14);
    state.screenShakeMag = Math.max(state.screenShakeMag, 2.4);
  }

  // Mission completion after taking off and rolling to a stop (requires hasTakenOff!)
  if (state.hasTakenOff && state.airspeed < 1.5 && (!state.engineRunning || state.engineState <= 8 || state.speedBrake || state.arrestedOnCarrier)) {
    state.ended = true;
    state.endPilotStatus = 0;
    const zoneCode = classifyLandingZone(assets, state.mission.config.region, state.x, state.y);
    if (rw && (state.inFriendlyAirspace || zoneCode !== 3)) {
      state.welcomeHomeShown = true;
      state.rightMfdMode = 'R';
      state.radioLog.push('WELCOME HOME!');
      if (state.radioLog.length > 5) state.radioLog.shift();
      state.endOutcomeCode = 0;
      state.endReason = isCarrierDeck(state, rw)
        ? 'SAFE CARRIER ARRESTED LANDING'
        : 'SAFE LANDING AT FRIENDLY AIRBASE';
    } else if (zoneCode !== 3) {
      state.endOutcomeCode = zoneCode;
      state.endReason = 'EMERGENCY ROUGH-FIELD LANDING IN FRIENDLY TERRITORY';
    } else {
      state.endOutcomeCode = 3;
      state.endReason = rw
        ? 'LANDED AT HOSTILE AIRBASE — CAPTURED'
        : 'FORCED DOWN IN HOSTILE TERRITORY — CAPTURED';
    }
  }
}

function handleTouchdown(
  assets: GameAssets,
  state: FlightSimState,
  cb?: PhysicsCallbacks
): void {
  // C64 mr.asm:$FA9F / D_BC7E cause 3: hitting terrain during crippled-aircraft plunge without ejecting
  if (state.crippledPlunge) {
    triggerCrash(assets, state, 'AIRCRAFT DESTROYED BY ENEMY MISSILES — CRASHED BEFORE EJECTING', cb, 3);
    return;
  }
  const landingMode = state.mission.config.landingMode; // 0=No Crashes, 1=Easy, 2=Realistic
  const rw = findRunwayUnderPoint(state, state.x, state.y);
  const { col, row } = worldToTileCell(state.x, state.y);
  const tileId = state.theater.tilemap[row]?.[col] ?? 4;
  const isWaterOrRough = state.theater.tiles[tileId]?.is_water_or_crash ?? true;

  // Mode 0: No Crashes — always level safely (with carrier arresting wire!)
  if (landingMode === 0) {
    if (rw || !isWaterOrRough) {
      state.z = GROUND_Z;
      state.onGround = true;
      state.pitch = 0;
      state.roll = 0;
      state.vz = 0;
      state.gearDown = true;
      if (isCarrierDeck(state, rw)) {
        state.arrestedOnCarrier = true;
        state.airspeed = Math.min(state.airspeed, 6);
      }
      state.hudMessage = rw
        ? 'TOUCHDOWN! CUT THROTTLE / BRAKE (B) TO COMPLETE MISSION'
        : 'OFF-FIELD LANDING — CUT THROTTLE TO END SORTIE';
      state.hudMessageTimer = 5;
      cb?.onTouchdown?.();
    } else {
      state.z = GROUND_Z + 18;
      state.pitch = Math.max(0.14, state.pitch);
      state.roll = 0;
      state.hudMessage = 'ALTITUDE FLOOR — PULL UP!';
      state.hudMessageTimer = 2.5;
      cb?.onPullUp?.();
    }
    return;
  }

  // Exact verified C64 Easy (`Y=1`) & Realistic (`Y=2`) thresholds (`m.asm:$3458-$35B1`)
  // NOTE: C64 `$83F1` is LANDING GEAR (required in BOTH Easy & Realistic); Flaps (`$E9`) are optional!
  const maxSpeed = landingMode === 1 ? 25 : 19;
  const maxDescent = landingMode === 1 ? -46 : -22; // Z/sec equivalent of $E9 / $F9 in C64 PLAYER_Z scale
  const minPitch = landingMode === 1 ? -0.172 : -0.025; // -9.8 deg / -1.41 deg
  const maxPitch = landingMode === 1 ? 0.76 : 0.393; // +43.6 deg / +22.5 deg
  const maxRoll = landingMode === 1 ? 0.785 : 0.295; // +/-45 deg / +/-16.9 deg

  if (rw) {
    const okGear = state.gearDown;
    const okSpeed = state.airspeed < maxSpeed;
    const okDescent = state.vz >= maxDescent;
    const okPitch = state.pitch >= minPitch && state.pitch <= maxPitch;
    const okRoll = Math.abs(state.roll) <= maxRoll;
    const carrierDeck = isCarrierDeck(state, rw);
    // Runway centerline heading alignment: ±35° (Easy) or ±22° (Realistic; carriers stern-to-bow 000°)
    const maxHdgErr = landingMode === 1 ? (35 * Math.PI) / 180 : (22 * Math.PI) / 180;
    const hdgErr = computeRunwayHeadingError(state.heading, rw, landingMode === 2, carrierDeck);
    const okHeading = hdgErr <= maxHdgErr;

    if (okGear && okSpeed && okDescent && okPitch && okRoll && okHeading) {
      if (carrierDeck) {
        // Measure arresting-wire zone relative to the carrier's stern arresting deck (runways[0], is_carrier=true)
        const anchorRw = state.theater.runways.find((r) => r.is_carrier) ?? rw;
        const deckHalfY = Math.max(100, anchorRw.half_y * 2.0);
        const headingSouth = landingMode === 1 && Math.cos(state.heading) < 0;
        const rawDy = wrappedCoordDelta(state.y, anchorRw.y);
        const deckDy = headingSouth ? -rawDy : rawDy; // + = forward toward bow along approach direction
        const wireZoneMax = deckHalfY * 0.25;
        if (
          deckDy > wireZoneMax &&
          state.engineRunning &&
          (state.engineState >= 22 || deckDy > deckHalfY * 0.55)
        ) {
          state.z = GROUND_Z + 12;
          state.onGround = false;
          state.arrestedOnCarrier = false;
          state.pitch = Math.max(state.pitch, 0.16);
          state.roll = 0;
          state.vz = Math.max(12, state.vz);
          state.airspeed = Math.max(state.airspeed, 21);
          state.hudMessage = 'BOLTER! MISSED ARRESTING WIRES — GO AROUND!';
          state.hudMessageTimer = 3.5;
          cb?.onTouchdown?.();
          return;
        }
        // Compute which arresting cable (#1 stern .. #4 mid-deck) caught the tailhook
        const frac = Math.max(0, Math.min(0.99, (deckDy + deckHalfY) / Math.max(1, deckHalfY * 1.25)));
        const wireNum = Math.min(4, Math.max(1, Math.floor(frac * 4) + 1));
        state.z = GROUND_Z;
        state.onGround = true;
        state.pitch = 0;
        state.roll = 0;
        state.vz = 0;
        state.arrestedOnCarrier = true;
        state.airspeed = Math.min(state.airspeed, 5);
        state.hudMessage = `WIRE #${wireNum} CAUGHT! CUT THROTTLE TO COMPLETE SORTIE`;
        state.hudMessageTimer = 6;
        cb?.onTouchdown?.();
        return;
      }
      state.z = GROUND_Z;
      state.onGround = true;
      state.pitch = 0;
      state.roll = 0;
      state.vz = 0;
      state.hudMessage = 'SAFE TOUCHDOWN! BRAKE (B) & CUT THROTTLE TO COMPLETE';
      state.hudMessageTimer = 6;
      cb?.onTouchdown?.();
      return;
    }

    const reasons: string[] = [];
    if (!okGear) reasons.push('GEAR UP');
    if (!okSpeed) reasons.push('TOO FAST');
    if (!okDescent) reasons.push('HARD SINK');
    if (!okPitch) reasons.push('BAD PITCH');
    if (!okRoll) reasons.push('EXCESS BANK');
    if (!okHeading) reasons.push(rw.is_carrier && landingMode === 2 ? 'WRONG DECK HDG (USE 360°)' : 'MISALIGNED RWY HDG');

    triggerCrash(assets, state, `CRASHED ON LANDING (${reasons.join(', ')})`, cb, 4);
    return;
  }

  // Off-runway touchdown: water/rough crashes immediately; flat ground requires very low speed (`m.asm:$342A`)
  if (isWaterOrRough) {
    triggerCrash(
      assets,
      state,
      'CRASHED INTO WATER / ROUGH TERRAIN',
      cb,
      state.fuel <= 0 ? 2 : 1
    );
    return;
  }

  // m:$342A indexes $35A5 by landing mode after checking the tile flag.
  const maxOffFieldSpeed = landingMode === 1 ? 3 : 5;
  if (state.airspeed < maxOffFieldSpeed) {
    state.z = GROUND_Z;
    state.onGround = true;
    state.pitch = 0;
    state.roll = 0;
    state.vz = 0;
    state.hudMessage = 'EMERGENCY ROUGH-FIELD LANDING — BRAKE (B) TO STOP & END';
    state.hudMessageTimer = 6;
    cb?.onTouchdown?.();
  } else {
    triggerCrash(assets, state, 'CRASHED INTO TERRAIN', cb, state.fuel <= 0 ? 2 : 1);
  }
}

export function triggerCrash(
  assets: GameAssets,
  state: FlightSimState,
  reason: string,
  cb?: PhysicsCallbacks,
  pilotStatus = 1,
  impactZ = GROUND_Z
): void {
  state.z = impactZ;
  state.airspeed = 0;
  state.ended = true;
  state.screenShakeTimer = 0.85;
  state.screenShakeMag = 9;
  state.borderFlashTimer = 0.7;
  // Exact C64 D_BC7E death cause codes: 1=impact, 2=fuel out, 3=missile, 4=runway crash, 5=failed eject
  state.endPilotStatus = pilotStatus === 1 && state.fuel <= 0 ? 2 : pilotStatus;
  state.endOutcomeCode = classifyLandingZone(assets, state.mission.config.region, state.x, state.y);
  state.endReason = reason;
  cb?.onExplosion?.();
}

/**
 * Ejection survival evaluation modeled on `ng.asm:$A01B-$A142` across all landing modes:
 * evaluates low-altitude envelope (<$00A0 = 160 Z), high-altitude exposure (>=$0461 = 1121 Z),
 * and inverted/steep pitch attitude penalties, then classifies rescue/capture via `NG_CLASSIFY_LANDING_ZONE`.
 */
export function triggerEjection(assets: GameAssets, state: FlightSimState): void {
  if (state.ended) return;
  const zoneCode = classifyLandingZone(assets, state.mission.config.region, state.x, state.y);

  let survivalProb = 0.96;
  const absRoll = Math.abs(state.roll);
  const absPitch = Math.abs(state.pitch);

  if (state.z < 160) {
    // Low-altitude ejection envelope ($00A0): inverted or steep dive is extremely dangerous
    survivalProb = Math.min(0.92, (state.z / 160) * 0.95);
    if (absRoll > Math.PI * 0.55) survivalProb *= 0.25;
    if (state.pitch < -0.35) survivalProb *= 0.4;
  } else if (state.z >= 1121) {
    // High-altitude exposure penalty ($0461+)
    survivalProb = Math.max(0.55, 0.95 - ((state.z - 1121) / 3000) * 0.35);
  }
  if (absRoll > Math.PI * 0.65 || absPitch > 0.9) {
    survivalProb *= 0.7;
  }
  if (state.mission.config.landingMode === 0) {
    survivalProb = 1.0;
  }

  state.rightMfdMode = 'R';
  state.radioLog.push('CANOPY BLOWN!');
  state.radioLog.push('HOLD ON!');
  while (state.radioLog.length > 5) state.radioLog.shift();
  state.hudMessage = 'CANOPY BLOWN — HOLD ON!';
  state.hudMessageTimer = 3.0;
  state.screenShakeTimer = 0.65;
  state.screenShakeMag = 6;
  state.ended = true;
  if (Math.random() > survivalProb) {
    state.endPilotStatus = 5; // C64 ejection fatality code ($A13B)
    state.endOutcomeCode = zoneCode;
    state.endReason =
      state.z < 160
        ? 'EJECTION FAILED — TOO LOW / BAD ATTITUDE'
        : 'EJECTION FAILED — HIGH-ALTITUDE EXPOSURE';
  } else {
    state.endPilotStatus = 0;
    state.endOutcomeCode = zoneCode;
    if (zoneCode === 1 || zoneCode === 2) {
      state.endReason =
        zoneCode === 2
          ? 'EJECTED OVER FRIENDLY WATERS — SAR RESCUE'
          : 'EJECTED OVER FRIENDLY TERRITORY — RESCUED';
    } else {
      state.endReason = 'EJECTED OVER HOSTILE TERRITORY — CAPTURED';
    }
  }
}
