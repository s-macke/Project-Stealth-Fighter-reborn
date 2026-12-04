/**
 * Authentic C64 `cp` Cockpit Panel Renderer (`y = 104..199` in 320x200 space).
 *
 * Verified pixel-by-pixel against `cp.png`, `sb.asm` ($B810-$CD63), `mr.asm` ($FD6D),
 * and `n.asm` ($7A3C):
 *  - Left MFD (x=32..111, y=136..191): 3x3 wrapped tactical map + `m0`-`m4` Strategic Minimap
 *  - Center Scope (x=134..183, y=112..143, clipped): Combined 100/25/12nm Radar + RWR Scope
 *  - Center Vertical Gauges (y=167..199): `V` VSI (zero at y=183), `C` Fuel Consumption, `F` Fuel
 *  - 10-cell Stealth RCS Bar (x=208+i*8, y=120..122)
 *  - Right MFD (x=198..303, y=136..183, clipped): Authentic 5-mode C64 MFD (`E`/`W`/`S`/`R`/`I`)
 *  - Authentic C64 lamps: `WB`/`LG`/`SB`/`FLP`, `A T G B M`, `E W S R I`, 3-state `ECM`/`IRJ`/`RWR`,
 *    top-center `T`, and right-edge 5 green active-weapon indicators!
 */

import type { GameAssets } from '../assets';
import { C64_PALETTE } from '../palette';
import { findGroundTargetBySlot, wrappedDelta } from './combatAndStealth';
import { altitudeFeet } from './flightPhysics';
import type { FlightSimState } from './simState';

function worldToMapPx(wx: number, wy: number): { mx: number; my: number } {
  const fx = (((wx + 0x400) & 0xffff) * 512) / 65536;
  const fy = 511 - ((((wy + 0x400) & 0xffff) * 512) / 65536);
  return { mx: fx, my: fy };
}

export function renderCockpit(
  ctx: CanvasRenderingContext2D,
  assets: GameAssets,
  state: FlightSimState,
  canvasW: number,
  canvasH: number
): void {
  const sx = canvasW / 320;
  const sy = canvasH / 200;

  // 1. Authentic C64 cockpit bitmap (`cp_panel.png`, transparent top 104px)
  const cpImg = assets.images['cp_panel'];
  if (cpImg) {
    ctx.imageSmoothingEnabled = false;
    ctx.drawImage(cpImg, 0, 0, canvasW, canvasH);
  }

  // 2. Left MFD: 3x3 Wrapped Tactical Map OR Strategic Minimap (`m0`-`m4`)
  renderLeftMfd(ctx, assets, state, sx, sy);

  // 3. Center Scope: Clipped 100/25/12nm Combined Radar + RWR Scope
  renderCenterScope(ctx, state, sx, sy);

  // 4. Center Vertical Bar Gauges (V = VSI, C = Fuel Consumption, F = Fuel) + Throttle
  renderCenterGauges(ctx, state, sx, sy);

  // 5. Right 10-cell Stealth RCS Bar Meter (exact cp.png x=208+i*8, y=120..122)
  renderStealthMeter(ctx, state, sx, sy);

  // 6. Right MFD: Clipped Authentic 5-Mode C64 MFD (`E`, `W`, `S`, `R`, `I`)
  renderRightMfd(ctx, assets, state, sx, sy);

  // 7. Authentic C64 Cockpit Annunciator Lamps
  renderCockpitLamps(ctx, state, sx, sy);
}

function renderLeftMfd(
  ctx: CanvasRenderingContext2D,
  assets: GameAssets,
  state: FlightSimState,
  sx: number,
  sy: number
): void {
  const x0 = Math.round(32 * sx);
  const y0 = Math.round(136 * sy);
  const w = Math.round(80 * sx);
  const h = Math.round(56 * sy);

  ctx.save();
  ctx.beginPath();
  ctx.rect(x0, y0, w, h);
  ctx.clip();

  if (state.leftMfdMode === 'minimap') {
    // Authentic C64 Strategic Theater Minimap (`m0`-`m4`, n.asm:$7A3C)
    const mini = assets.images[`m${state.mission.config.region}`];
    ctx.fillStyle = C64_PALETTE[6];
    ctx.fillRect(x0, y0, w, h);
    if (mini) {
      ctx.imageSmoothingEnabled = false;
      ctx.drawImage(mini, x0, y0, w, h);
    }

    const blinkOn = Math.floor(state.elapsedSec * 5) % 2 === 0;
    // Blinking INS Waypoint marker
    const wpx = x0 + ((state.waypointX / 65536) * w);
    const wpy = y0 + ((1 - state.waypointY / 65536) * h);
    if (blinkOn) {
      ctx.strokeStyle = C64_PALETTE[7];
      ctx.lineWidth = Math.max(1, sx * 0.7);
      ctx.strokeRect(wpx - 2 * sx, wpy - 2 * sy, 4 * sx, 4 * sy);
    }
    // Player blip
    const px = x0 + ((state.x / 65536) * w);
    const py = y0 + ((1 - state.y / 65536) * h);
    ctx.fillStyle = C64_PALETTE[1];
    ctx.fillRect(px - 1.5 * sx, py - 1.5 * sy, 3 * sx, 3 * sy);

    ctx.fillStyle = 'rgba(0,0,0,0.65)';
    ctx.fillRect(x0, y0, 28 * sx, 7.5 * sy);
    ctx.fillStyle = C64_PALETTE[3];
    ctx.font = `bold ${Math.round(5.2 * sy)}px monospace`;
    ctx.fillText('THEATER', x0 + 2 * sx, y0 + 6 * sy);
  } else {
    // Live Tactical Map (`theater_N.png` 512x512) with 3x3 seamless torus wrapping across 0/512 edges!
    const mapImg = assets.images[`map_${state.mission.config.region}`];
    const { mx, my } = worldToMapPx(state.x, state.y);
    const zoom = state.leftMfdMode === 'map_near' ? 1.0 : 0.45;
    const dstMapW = 512 * zoom * sx;
    const dstMapH = 512 * zoom * sy;
    const baseDstX = x0 + w * 0.5 - mx * zoom * sx;
    const baseDstY = y0 + h * 0.5 - my * zoom * sy;

    ctx.fillStyle = C64_PALETTE[6];
    ctx.fillRect(x0, y0, w, h);

    if (mapImg) {
      ctx.imageSmoothingEnabled = false;
      for (let ty = -1; ty <= 1; ty++) {
        const dy = baseDstY + ty * dstMapH;
        if (dy + dstMapH < y0 || dy > y0 + h) continue;
        for (let tx = -1; tx <= 1; tx++) {
          const dx = baseDstX + tx * dstMapW;
          if (dx + dstMapW < x0 || dx > x0 + w) continue;
          ctx.drawImage(mapImg, dx, dy, dstMapW, dstMapH);
        }
      }
    }

    const toMfd = (wx: number, wy: number) => {
      const dx = wrappedDelta(wx, state.x);
      const dy = wrappedDelta(wy, state.y);
      const px = x0 + w * 0.5 + ((dx * 512) / 65536) * zoom * sx;
      const py = y0 + h * 0.5 - ((dy * 512) / 65536) * zoom * sy;
      return { px, py };
    };

    // Runways & carriers
    for (const rw of state.theater.runways) {
      if (rw.x === 0 && rw.y === 0) continue;
      const p = toMfd(rw.x, rw.y);
      ctx.fillStyle = rw.is_carrier ? C64_PALETTE[3] : C64_PALETTE[1];
      ctx.fillRect(p.px - sx, p.py - sy, sx * 2.5, sy * 2.5);
    }

    // Active ground targets & SAM envelopes
    for (const t of state.groundTargets) {
      if (!t.alive) continue;
      const p = toMfd(t.x, t.y);
      if (p.px < x0 - 16 || p.px > x0 + w + 16 || p.py < y0 - 16 || p.py > y0 + h + 16) continue;

      if (t.isSamSite && t.isHostile) {
        ctx.strokeStyle = t.lockLevel > 28 ? 'rgba(196,108,113,0.75)' : 'rgba(237,241,113,0.32)';
        ctx.lineWidth = Math.max(1, sx * 0.5);
        ctx.beginPath();
        ctx.arc(p.px, p.py, ((t.samMaxRange * 512) / 65536) * zoom * sx, 0, Math.PI * 2);
        ctx.stroke();
      }

      const isPrimary = t.slot === state.mission.primaryTargetSlot;
      const isLocked = state.lockedTargetKind === 'ground' && t.slot === state.lockedGroundSlot;
      ctx.fillStyle = isPrimary ? C64_PALETTE[7] : t.isHostile ? C64_PALETTE[10] : C64_PALETTE[13];
      const sz = isPrimary || isLocked ? 2.4 : 1.5;
      ctx.fillRect(p.px - sz * 0.5 * sx, p.py - sz * 0.5 * sy, sz * sx, sz * sy);
    }

    // Enemy aircraft blips
    for (const e of state.enemies) {
      if (!e.active) continue;
      const p = toMfd(e.x, e.y);
      ctx.fillStyle = C64_PALETTE[1];
      ctx.fillRect(p.px - sx, p.py - sy, sx * 2.2, sy * 2.2);
    }

    // Player F-19 center marker + heading needle
    const pcx = x0 + w * 0.5;
    const pcy = y0 + h * 0.5;
    ctx.strokeStyle = C64_PALETTE[1];
    ctx.lineWidth = Math.max(1, sx * 0.85);
    ctx.beginPath();
    ctx.moveTo(pcx, pcy);
    ctx.lineTo(pcx + Math.sin(state.heading) * 7 * sx, pcy - Math.cos(state.heading) * 7 * sy);
    ctx.stroke();
    ctx.fillStyle = C64_PALETTE[13];
    ctx.fillRect(pcx - sx, pcy - sy, sx * 2.2, sy * 2.2);

    ctx.fillStyle = 'rgba(0,0,0,0.62)';
    ctx.fillRect(x0, y0, 26 * sx, 7.5 * sy);
    ctx.fillStyle = C64_PALETTE[7];
    ctx.font = `bold ${Math.round(5.2 * sy)}px monospace`;
    ctx.fillText(state.leftMfdMode === 'map_near' ? 'MAP 1X' : 'MAP 2X', x0 + 2 * sx, y0 + 6 * sy);
  }

  ctx.restore();
}

function renderCenterScope(
  ctx: CanvasRenderingContext2D,
  state: FlightSimState,
  sx: number,
  sy: number
): void {
  // Top bezel range readout (`UPDATE_MFD_DISPLAY` $CD0F: 100 / 25 / 12 NM at x=136..159, y=104..110)
  ctx.fillStyle = '#000';
  ctx.fillRect(136 * sx, 105 * sy, 23 * sx, 6 * sy);
  ctx.fillStyle = C64_PALETTE[3];
  ctx.font = `bold ${Math.round(5 * sy)}px monospace`;
  ctx.textAlign = 'center';
  ctx.fillText(`${state.rwrRangeNm}NM`, 147.5 * sx, 109.8 * sy);

  // Clip strictly to the asymmetric RWR/Radar dome (x=134..183, y=112..143) so vectors NEVER bleed onto RWR/INR!
  ctx.save();
  ctx.beginPath();
  ctx.rect(134 * sx, 112 * sy, 50 * sx, 32 * sy);
  ctx.clip();

  const cx = 158.5 * sx;
  const cy = 135 * sy;
  const maxPxFwd = 22 * sy;
  const rangeWorld = state.rwrRangeNm * 650;
  const cosH = Math.cos(-state.heading);
  const sinH = Math.sin(-state.heading);

  const projectScope = (wx: number, wy: number) => {
    const dx = wrappedDelta(wx, state.x);
    const dy = wrappedDelta(wy, state.y);
    const rx = dx * cosH - dy * sinH; // starboard
    const ry = dx * sinH + dy * cosH; // forward
    const px = cx + (rx / rangeWorld) * maxPxFwd;
    const py = cy - (ry / rangeWorld) * maxPxFwd;
    return { px, py, dist: Math.hypot(dx, dy) };
  };

  // Plot active hostile SAM/radar emitters in scope
  for (const s of state.groundTargets) {
    if (!s.alive || !s.isHostile || !s.isSamSite) continue;
    const sp = projectScope(s.x, s.y);
    if (sp.dist > rangeWorld) continue;
    ctx.fillStyle = s.lockLevel >= 65 ? C64_PALETTE[10] : s.lockLevel >= 28 ? C64_PALETTE[7] : C64_PALETTE[8];
    ctx.fillRect(sp.px - sx, sp.py - sy, sx * 2, sy * 2);
  }

  // Plot enemy aircraft (verified C64 sb.asm:$C895: cyan if above player, green if below!)
  for (const e of state.enemies) {
    if (!e.active) continue;
    const sp = projectScope(e.x, e.y);
    if (sp.dist > rangeWorld) continue;
    ctx.fillStyle = e.z >= state.z ? C64_PALETTE[3] : C64_PALETTE[13];
    ctx.fillRect(sp.px - 1.4 * sx, sp.py - 1.4 * sy, 2.8 * sx, 2.8 * sy);
  }

  // Plot active enemy missiles as blinking red dots
  const blink = Math.floor(state.elapsedSec * 12) % 2 === 0;
  for (const p of state.projectiles) {
    if (p.kind !== 'enemy_sam' && p.kind !== 'enemy_aam') continue;
    const sp = projectScope(p.x, p.y);
    ctx.fillStyle = blink ? C64_PALETTE[10] : C64_PALETTE[7];
    ctx.fillRect(sp.px - 1.5 * sx, sp.py - 1.5 * sy, 3 * sx, 3 * sy);
  }

  // Threat bearing line clamped to dome edge
  if (state.rwrAlertLevel > 0 && state.rwrThreatBearing !== null) {
    const rel = state.rwrThreatBearing - state.heading;
    const dirX = Math.sin(rel);
    const dirY = -Math.cos(rel);
    // Asymmetric aft clamp (only 7px aft vs 20px forward)
    const maxR = dirY > 0 ? Math.min(18, 7 / Math.max(0.35, dirY)) : 20;
    const tx = cx + dirX * maxR * sx;
    const ty = cy + dirY * maxR * sy;
    ctx.strokeStyle = state.rwrAlertLevel >= 3 ? C64_PALETTE[10] : C64_PALETTE[7];
    ctx.lineWidth = Math.max(1, sx * 0.8);
    ctx.beginPath();
    ctx.moveTo(cx, cy);
    ctx.lineTo(tx, ty);
    ctx.stroke();
  }

  if (state.incomingMissileWarning && blink) {
    ctx.strokeStyle = C64_PALETTE[10];
    ctx.lineWidth = Math.max(1.2, sx);
    ctx.beginPath();
    ctx.arc(cx, cy, 6.5 * sx, 0, Math.PI * 2);
    ctx.stroke();
  }

  ctx.restore();
}

function renderCenterGauges(
  ctx: CanvasRenderingContext2D,
  state: FlightSimState,
  sx: number,
  sy: number
): void {
  // Exact cp.png channels: y=167..199 (h=33), VSI zero line baked at y=183!
  const gy = 167 * sy;
  const gh = 32 * sy;

  // V = Vertical Speed Indicator (zero at y=183)
  const vsiFrac = Math.max(-1, Math.min(1, state.vz / 55));
  const zeroY = 183 * sy;
  ctx.fillStyle = vsiFrac >= 0 ? C64_PALETTE[13] : C64_PALETTE[10];
  if (vsiFrac >= 0) {
    const h = vsiFrac * 15 * sy;
    ctx.fillRect(135 * sx, zeroY - h, 6 * sx, h);
  } else {
    const h = -vsiFrac * 15 * sy;
    ctx.fillRect(135 * sx, zeroY, 6 * sx, h);
  }

  // C = Fuel CONSUMPTION rate (verified m.asm:$2FF9, sb.asm:$BFC7, 0..19 burn units!)
  const cFrac = Math.min(1, state.fuelBurnRate / 16);
  ctx.fillStyle = state.fuelLeak > 0 ? C64_PALETTE[10] : C64_PALETTE[3];
  ctx.fillRect(147 * sx, gy + gh * (1 - cFrac), 6 * sx, gh * cFrac);

  // F = Fuel Remaining (0..maxFuel)
  const fFrac = Math.min(1, state.fuel / Math.max(1, state.maxFuel));
  ctx.fillStyle = state.bingoFuel ? C64_PALETTE[10] : C64_PALETTE[7];
  ctx.fillRect(159 * sx, gy + gh * (1 - fFrac), 6 * sx, gh * fFrac);

  // Throttle marker slider (x=174..178, y=167..196)
  const thrFrac = state.engineRunning ? state.engineState / 35 : 0;
  const thrY = (196 - thrFrac * 28) * sy;
  ctx.fillStyle = state.engineRunning && state.engineState >= 32.5 ? C64_PALETTE[10] : C64_PALETTE[1];
  ctx.fillRect(173.5 * sx, thrY - sy, 5 * sx, 2.5 * sy);
}

function renderStealthMeter(
  ctx: CanvasRenderingContext2D,
  state: FlightSimState,
  sx: number,
  sy: number
): void {
  // Exact cp.png coordinates: 10 cells at x=208+i*8, w=6, y=120..122 (h=3)
  for (let i = 0; i < 10; i++) {
    if (i >= state.stealthBars) continue;
    const cellX = (208 + i * 8) * sx;
    const cellY = 120 * sy;
    ctx.fillStyle = i < 4 ? C64_PALETTE[5] : i < 7 ? C64_PALETTE[7] : C64_PALETTE[10];
    ctx.fillRect(cellX, cellY, 6 * sx, 3 * sy);
  }
}

function renderRightMfd(
  ctx: CanvasRenderingContext2D,
  assets: GameAssets,
  state: FlightSimState,
  sx: number,
  sy: number
): void {
  // Exact cp.png interior: x=198..303 (w=106), y=136..183 (h=48), strictly clipped!
  const x0 = Math.round(198 * sx);
  const y0 = Math.round(136 * sy);
  const w = Math.round(106 * sx);
  const h = Math.round(48 * sy);

  ctx.save();
  ctx.beginPath();
  ctx.rect(x0, y0, w, h);
  ctx.clip();

  ctx.fillStyle = '#04060c';
  ctx.fillRect(x0, y0, w, h);

  ctx.font = `bold ${Math.round(5.3 * sy)}px monospace`;
  ctx.textAlign = 'left';
  const mode = state.rightMfdMode;

  if (mode === 'W') {
    // Weapons Inventory + 20MM M61 Cannon Ammo (sb.asm:$BB07-$BB25)
    ctx.fillStyle = C64_PALETTE[7];
    ctx.fillText(`20MM M61: ${String(state.cannonAmmo).padStart(3, ' ')} RDS`, x0 + 3 * sx, y0 + 7 * sy);
    for (let i = 0; i < 4; i++) {
      const b = state.bays[i];
      const isSel = i === state.activeBay;
      const wdef = b.weaponId >= 0 ? assets.weapons[b.weaponId] : null;
      const label = wdef ? `${wdef.hud_name.slice(0, 10)} x${b.ammo}` : 'EMPTY';
      const ry = y0 + (15 + i * 7) * sy;
      if (isSel) {
        ctx.fillStyle = C64_PALETTE[6];
        ctx.fillRect(x0 + 2 * sx, ry - 5.2 * sy, w - 4 * sx, 6.2 * sy);
      }
      ctx.fillStyle = isSel ? C64_PALETTE[7] : b.ammo > 0 ? C64_PALETTE[13] : C64_PALETTE[11];
      ctx.fillText(`B${i + 1}: ${label}`, x0 + 3 * sx, ry);
    }
    ctx.fillStyle = C64_PALETTE[3];
    ctx.fillText(`DCY:${state.decoyCount} CHF:${state.chaffCount} FLR:${state.flareCount}`, x0 + 3 * sx, y0 + 45 * sy);
  } else if (mode === 'E') {
    // Enemy / Target ID page (sb.asm:$BAD1)
    ctx.fillStyle = C64_PALETTE[3];
    ctx.fillText('TARGET IDENTIFIED:', x0 + 3 * sx, y0 + 7.5 * sy);
    if (state.lockedTargetKind === 'air' && state.lockedEnemyId !== null) {
      const e = state.enemies.find((en) => en.id === state.lockedEnemyId);
      ctx.fillStyle = C64_PALETTE[7];
      ctx.fillText(e ? e.name.toUpperCase().slice(0, 17) : 'NO AIR CONTACT', x0 + 3 * sx, y0 + 16 * sy);
      if (e) {
        const rng = (Math.hypot(wrappedDelta(e.x, state.x), wrappedDelta(e.y, state.y)) / 650).toFixed(1);
        ctx.fillStyle = C64_PALETTE[13];
        ctx.fillText(`RNG: ${rng} NM`, x0 + 3 * sx, y0 + 25 * sy);
        ctx.fillText(`ALT: ${altitudeFeet(e.z)} FT`, x0 + 3 * sx, y0 + 33 * sy);
        ctx.fillText(`SPD: ${Math.round(e.speed * 10)} KTS`, x0 + 3 * sx, y0 + 41 * sy);
      }
    } else {
      const gt = findGroundTargetBySlot(state, state.lockedGroundSlot);
      ctx.fillStyle = C64_PALETTE[7];
      ctx.fillText((gt ? gt.name : state.waypointLabel).slice(0, 17), x0 + 3 * sx, y0 + 16 * sy);
      const rng = (Math.hypot(wrappedDelta(state.waypointX, state.x), wrappedDelta(state.waypointY, state.y)) / 650).toFixed(1);
      ctx.fillStyle = C64_PALETTE[13];
      ctx.fillText(`RNG: ${rng} NM`, x0 + 3 * sx, y0 + 25 * sy);
      ctx.fillText(gt ? `STATUS: ${gt.alive ? 'INTACT' : 'DESTROYED'}` : 'NAV WAYPOINT', x0 + 3 * sx, y0 + 33 * sy);
      ctx.fillText(gt?.isSamSite ? 'THREAT: SAM/RADAR' : 'CLASS: GROUND SITE', x0 + 3 * sx, y0 + 41 * sy);
    }
  } else if (mode === 'S') {
    // Systems & Damage page (sb.asm:$BC20: FLGT CNTL / BAY DOORS / FUEL / JAMMERS / DECOYS)
    ctx.fillStyle = C64_PALETTE[3];
    ctx.fillText(`SYSTEMS  HULL:${state.hullHp}%`, x0 + 3 * sx, y0 + 7.5 * sy);
    const rows: [string, string, boolean][] = [
      ['FLGT CNTL', state.damageFlightCtrl ? 'HVY' : 'OK', state.damageFlightCtrl],
      ['BAY DOORS', state.damageBayDoors ? 'JAM' : 'OK', state.damageBayDoors],
      ['FUEL TANK', state.fuelLeak > 0 ? 'LEAK' : 'OK', state.fuelLeak > 0],
      ['JAMMERS', state.damageJammers ? 'OUT' : state.ecmCooling || state.irjCooling ? 'COOL' : 'OK', state.damageJammers],
      ['DECOYS', `${state.decoyCount} LEFT`, state.decoyCount === 0],
    ];
    rows.forEach(([k, v, bad], idx) => {
      const ry = y0 + (15.5 + idx * 6.8) * sy;
      ctx.fillStyle = C64_PALETTE[15];
      ctx.fillText(k, x0 + 3 * sx, ry);
      ctx.fillStyle = bad ? C64_PALETTE[10] : C64_PALETTE[13];
      ctx.fillText(v, x0 + 66 * sx, ry);
    });
  } else if (mode === 'R') {
    // Radio / Combat Results log (sb.asm:$BD00)
    ctx.fillStyle = C64_PALETTE[3];
    ctx.fillText('RADIO / INTEL LOG:', x0 + 3 * sx, y0 + 7.5 * sy);
    state.radioLog.slice(-5).forEach((line, idx) => {
      ctx.fillStyle = idx === state.radioLog.length - 1 ? C64_PALETTE[7] : C64_PALETTE[13];
      ctx.fillText(line.slice(0, 17), x0 + 3 * sx, y0 + (15.5 + idx * 6.8) * sy);
    });
  } else {
    // INS Waypoint Navigation page ('I')
    ctx.fillStyle = C64_PALETTE[3];
    ctx.fillText(`INS WAYPOINT #${state.waypointIdx + 1}`, x0 + 3 * sx, y0 + 7.5 * sy);
    ctx.fillStyle = C64_PALETTE[7];
    ctx.fillText(state.waypointLabel.slice(0, 17), x0 + 3 * sx, y0 + 16 * sy);
    const rng = (Math.hypot(wrappedDelta(state.waypointX, state.x), wrappedDelta(state.waypointY, state.y)) / 650).toFixed(1);
    const brg = Math.round(((Math.atan2(wrappedDelta(state.waypointX, state.x), wrappedDelta(state.waypointY, state.y)) * 180) / Math.PI + 360) % 360);
    ctx.fillStyle = C64_PALETTE[13];
    ctx.fillText(`BRG: ${String(brg).padStart(3, '0')}°  ${rng}NM`, x0 + 3 * sx, y0 + 25 * sy);
    ctx.fillText(`PRIM: ${state.primaryDestroyed ? 'DESTROYED' : 'ACTIVE'}`, x0 + 3 * sx, y0 + 34 * sy);
    ctx.fillStyle = C64_PALETTE[15];
    ctx.fillText('[[] TOGGLE WP 1/2', x0 + 3 * sx, y0 + 43 * sy);
  }

  ctx.restore();
}

function renderCockpitLamps(
  ctx: CanvasRenderingContext2D,
  state: FlightSimState,
  sx: number,
  sy: number
): void {
  const blink = Math.floor(state.elapsedSec * 6) % 2 === 0;

  const glow = (x: number, y: number, w: number, h: number, color: string) => {
    ctx.fillStyle = color;
    ctx.globalAlpha = 0.5;
    ctx.fillRect(x * sx, y * sy, w * sx, h * sy);
    ctx.globalAlpha = 1.0;
    ctx.strokeStyle = color;
    ctx.lineWidth = Math.max(1, sx * 0.6);
    ctx.strokeRect(x * sx, y * sy, w * sx, h * sy);
  };

  // Left column switch boxes (exact cp.png h=7 so WB/LG/SB/FLP labels below remain crisp!)
  if (state.bayDoorsOpen) glow(4, 111, 19, 7, C64_PALETTE[7]);
  if (state.gearDown) glow(4, 135, 19, 7, C64_PALETTE[13]);
  if (state.speedBrake) glow(4, 159, 19, 7, C64_PALETTE[7]);
  if (state.flapsDown) glow(4, 183, 19, 7, C64_PALETTE[3]);

  // Top-left A T G B M lamps (exact C64 sb.asm:$B93F-$B9E7 & $9D5C-$A004 roles!)
  // A = Accelerated Time 4x (blinking yellow)
  if (state.timeCompression === 4 && blink) glow(36, 116, 9, 9, C64_PALETTE[7]);
  // T = Target Mode (lt-blue A/A vs green A/G — Lamps $04 & $20!)
  glow(52, 116, 9, 9, state.targetMode === 'aa' ? C64_PALETTE[14] : C64_PALETTE[5]);
  // G = Gun, B = Bomb, M = Missile (cyan)
  if (state.selectedWeaponType === 'gun') glow(70, 116, 9, 9, C64_PALETTE[3]);
  if (state.selectedWeaponType === 'bomb') glow(86, 116, 9, 9, C64_PALETTE[3]);
  if (state.selectedWeaponType === 'missile') glow(102, 116, 9, 9, C64_PALETTE[3]);

  // Top-center `T` Tracking/Target lock indicator (lamps $11/$12, x=162..174, y=105..111)
  if (state.lockedEnemyId !== null || state.lockedTargetKind === 'ground') {
    glow(162, 105, 12, 6, state.lockedTargetKind === 'air' ? C64_PALETTE[14] : C64_PALETTE[5]);
  }

  // Center RWR & INR lamps (exact C64 multi-state colors + blink: lt-blue search / yellow lock / orange launch!)
  if (state.rwrAlertLevel === 1) {
    glow(134, 146, 25, 9, C64_PALETTE[14]);
  } else if (state.rwrAlertLevel === 2) {
    glow(134, 146, 25, 9, C64_PALETTE[7]);
  } else if (state.rwrAlertLevel >= 3 && blink) {
    glow(134, 146, 25, 9, C64_PALETTE[8]);
  }
  if (state.incomingMissileWarning && blink) {
    glow(162, 146, 21, 9, C64_PALETTE[10]);
  }

  // Right ECM / IRJ / DCY switches (exact cp.png coords & 3-state cyan/blue/blinking orange!)
  if (state.damageJammers && blink) {
    glow(202, 128, 25, 6, C64_PALETTE[8]);
    glow(236, 128, 25, 6, C64_PALETTE[8]);
  } else {
    if (state.ecmActive) glow(202, 128, 25, 6, C64_PALETTE[3]);
    else if (state.ecmCooling) glow(202, 128, 25, 6, C64_PALETTE[6]);
    if (state.irJammerActive) glow(236, 128, 25, 6, C64_PALETTE[3]);
    else if (state.irjCooling) glow(236, 128, 25, 6, C64_PALETTE[6]);
  }
  if (state.decoyActive) glow(270, 128, 25, 6, C64_PALETTE[13]);

  // Bottom-right E W S R I lamps = Active Right MFD Mode selector (exact 8x8 C64 cells, cyan!)
  const mfdLampX: Record<FlightSimState['rightMfdMode'], number> = {
    E: 216,
    W: 232,
    S: 248,
    R: 264,
    I: 280,
  };
  glow(mfdLampX[state.rightMfdMode], 184, 8, 8, C64_PALETTE[3]);

  // Right-edge 5 green active-weapon bay lamps (lamps $13..$17: Cannon + Bays 1..4)
  if (state.cannonAmmo > 0) glow(306, 138, 12, 6, C64_PALETTE[5]);
  const bayLampY = [154, 162, 170, 178];
  for (let i = 0; i < 4; i++) {
    if (state.bays[i].weaponId >= 0 && state.bays[i].ammo > 0) {
      glow(306, bayLampY[i], 12, 6, i === state.activeBay ? C64_PALETTE[13] : C64_PALETTE[5]);
    }
  }
}
