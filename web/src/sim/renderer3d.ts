/**
 * 60 FPS 3D Wireframe, Horizon, Two-Pass World Tile, Aircraft & HUD Renderer.
 *
 * Verified fixes against `disasm/sb.asm` ($9090-$B6E8) & `disasm/m.asm` ($35B7):
 *  - Exact body-basis permutation for front/left/right/rear views (0 error at any pitch/roll)
 *  - Exact C64 Day/Night 3D palettes from `in.asm:$3FB4-$4004` (`palettes.json`)
 *  - Correct `w0`-`w4` LOD order (`lods[0]` closest/highest detail -> `lods[last]` farthest)
 *  - Per-object `boundingRadius` near-Z & frustum culling (no carrier/runway/mountain pop-out)
 *  - Consistent water vs land quads (`is_water_or_crash`, so carriers always float on water)
 *  - Two-pass tile rendering (Pass 1 then Pass 2, sorted back-to-front), `(aliveByte & 0x06)` gate,
 *    and real 3D crater/rubble mesh substitution from `DESTROYED_MODEL_LO/HI`
 *  - Exact tangent HUD pitch ladder (`focal * tan(pitch - rad)`), front-only target lock boxes,
 *    and centroid-aligned `lh` sprite blitting with verified animation banks
 */

import type { GameAssets, WorldObjectDef, WorldObjectLod } from '../assets';
import { C64_PALETTE, resolveTheaterPalette } from '../palette';
import { findGroundTargetBySlot, wrappedDelta } from './combatAndStealth';
import { altitudeFeet, shortestAngleDiff, worldToTileCell, wrapAngle } from './flightPhysics';
import type { FlightSimState } from './simState';

export type DrawDistanceMode = 'c64' | 'extended' | 'full';

interface Vec3 {
  x: number;
  y: number;
  z: number;
}

interface OrientationBasis {
  right: Vec3;
  forward: Vec3;
  up: Vec3;
}

interface CameraBasis extends OrientationBasis {
  pos: Vec3;
  cx: number;
  cy: number;
  focal: number;
  vw: number;
  vh: number;
}

function buildOrientationBasis(heading: number, pitch: number, roll: number): OrientationBasis {
  const sy = Math.sin(heading);
  const cy = Math.cos(heading);
  const sp = Math.sin(pitch);
  const cp = Math.cos(pitch);
  const sr = Math.sin(roll);
  const cr = Math.cos(roll);

  // World axes: X = East, Y = North, Z = Up
  const f0: Vec3 = { x: sy, y: cy, z: 0 };
  const r0: Vec3 = { x: cy, y: -sy, z: 0 };

  const forward: Vec3 = { x: f0.x * cp, y: f0.y * cp, z: sp };
  const u1: Vec3 = { x: -f0.x * sp, y: -f0.y * sp, z: cp };

  const right: Vec3 = {
    x: r0.x * cr - u1.x * sr,
    y: r0.y * cr - u1.y * sr,
    z: r0.z * cr - u1.z * sr,
  };
  const up: Vec3 = {
    x: r0.x * sr + u1.x * cr,
    y: r0.y * sr + u1.y * cr,
    z: r0.z * sr + u1.z * cr,
  };

  return { right, forward, up };
}

function buildCameraBasis(state: FlightSimState, vw: number, vh: number): CameraBasis {
  const body = buildOrientationBasis(state.heading, state.pitch, state.roll);
  let right = body.right;
  let forward = body.forward;
  const up = body.up;

  // Exact orthonormal camera permutations for side & rear views
  if (state.cameraView === 'right') {
    right = { x: -body.forward.x, y: -body.forward.y, z: -body.forward.z };
    forward = body.right;
  } else if (state.cameraView === 'left') {
    right = body.forward;
    forward = { x: -body.right.x, y: -body.right.y, z: -body.right.z };
  } else if (state.cameraView === 'rear') {
    right = { x: -body.right.x, y: -body.right.y, z: -body.right.z };
    forward = { x: -body.forward.x, y: -body.forward.y, z: -body.forward.z };
  }

  return {
    pos: { x: state.x, y: state.y, z: state.z + 6 },
    right,
    forward,
    up,
    cx: vw * 0.5,
    cy: vh * 0.5,
    focal: vw * 0.62,
    vw,
    vh,
  };
}

function worldToCam(cam: CameraBasis, wx: number, wy: number, wz: number): Vec3 {
  const dx = wrappedDelta(wx, cam.pos.x);
  const dy = wrappedDelta(wy, cam.pos.y);
  const dz = wz - cam.pos.z;
  return {
    x: dx * cam.right.x + dy * cam.right.y + dz * cam.right.z,
    y: dx * cam.up.x + dy * cam.up.y + dz * cam.up.z,
    z: dx * cam.forward.x + dy * cam.forward.y + dz * cam.forward.z,
  };
}

function projectCam(cam: CameraBasis, p: Vec3): { sx: number; sy: number } | null {
  if (p.z <= 8) return null;
  const inv = cam.focal / p.z;
  return {
    sx: cam.cx + p.x * inv,
    sy: cam.cy - p.y * inv,
  };
}

function clipAndProjectSegment(
  cam: CameraBasis,
  a: Vec3,
  b: Vec3
): [{ sx: number; sy: number }, { sx: number; sy: number }] | null {
  const near = 8;
  if (a.z < near && b.z < near) return null;
  let pa = a;
  let pb = b;
  if (pa.z < near) {
    const t = (near - pa.z) / (pb.z - pa.z);
    pa = { x: pa.x + (pb.x - pa.x) * t, y: pa.y + (pb.y - pa.y) * t, z: near };
  } else if (pb.z < near) {
    const t = (near - pb.z) / (pa.z - pb.z);
    pb = { x: pb.x + (pa.x - pb.x) * t, y: pb.y + (pa.y - pb.y) * t, z: near };
  }
  const sa = projectCam(cam, pa);
  const sb = projectCam(cam, pb);
  if (!sa || !sb) return null;
  return [sa, sb];
}

function drawHorizonAndSky(
  ctx: CanvasRenderingContext2D,
  cam: CameraBasis,
  skyColor: string,
  groundColor: string
): void {
  const { vw, vh, cx, cy, focal } = cam;
  ctx.fillStyle = skyColor;
  ctx.fillRect(0, 0, vw, vh);

  const rz = cam.right.z;
  const uz = cam.up.z;
  const fz = cam.forward.z;

  const corners: { x: number; y: number; v: number }[] = [
    { x: 0, y: 0, v: ((-cx) / focal) * rz + (cy / focal) * uz + fz },
    { x: vw, y: 0, v: ((vw - cx) / focal) * rz + (cy / focal) * uz + fz },
    { x: vw, y: vh, v: ((vw - cx) / focal) * rz + ((cy - vh) / focal) * uz + fz },
    { x: 0, y: vh, v: ((-cx) / focal) * rz + ((cy - vh) / focal) * uz + fz },
  ];

  // Sutherland-Hodgman clip viewport quad to half-plane v <= 0 (ground)
  const poly: { x: number; y: number }[] = [];
  for (let i = 0; i < 4; i++) {
    const c1 = corners[i];
    const c2 = corners[(i + 1) % 4];
    const in1 = c1.v <= 0;
    const in2 = c2.v <= 0;
    if (in1) poly.push({ x: c1.x, y: c1.y });
    if (in1 !== in2) {
      const t = c1.v / (c1.v - c2.v);
      poly.push({ x: c1.x + (c2.x - c1.x) * t, y: c1.y + (c2.y - c1.y) * t });
    }
  }

  if (poly.length >= 3) {
    ctx.fillStyle = groundColor;
    ctx.beginPath();
    ctx.moveTo(poly[0].x, poly[0].y);
    for (let i = 1; i < poly.length; i++) {
      ctx.lineTo(poly[i].x, poly[i].y);
    }
    ctx.closePath();
    ctx.fill();
  }
}

/** Draw a decoded 24x21 `lh` sprite centered on its actual active-pixel centroid using run-length rects. */
function drawLhSprite(
  ctx: CanvasRenderingContext2D,
  assets: GameAssets,
  spriteIdx: number,
  centerX: number,
  centerY: number,
  color: string,
  pixelScale: number
): void {
  const rows = assets.lhSprites.sprites[spriteIdx];
  if (!rows) return;
  const [centX, centY] = assets.lhCentroids[spriteIdx] ?? [12, 10.5];
  const ox = Math.round(centerX - centX * pixelScale);
  const oy = Math.round(centerY - centY * pixelScale);
  ctx.fillStyle = color;
  for (let y = 0; y < 21; y++) {
    const bits = rows[y];
    if (bits === 0) continue;
    let x = 0;
    while (x < 24) {
      if (bits & (1 << (23 - x))) {
        const start = x;
        while (x < 24 && (bits & (1 << (23 - x)))) x++;
        ctx.fillRect(
          ox + start * pixelScale,
          oy + y * pixelScale,
          (x - start) * pixelScale,
          pixelScale
        );
      } else {
        x++;
      }
    }
  }
}

function drawWorldObject(
  ctx: CanvasRenderingContext2D,
  cam: CameraBasis,
  objDef: WorldObjectDef,
  ox: number,
  oy: number,
  oz: number,
  drawPalette: [string, string, string, string],
  isNight: boolean,
  scale: number,
  maxDist: number
): void {
  if (objDef.lods.length === 0) return;

  const centerCam = worldToCam(cam, ox, oy, oz);
  const radius = objDef.boundingRadius ?? 256;
  // Per-object bounding radius near-Z & lateral frustum culling (no carrier/runway pop-out!)
  if (centerCam.z < -radius || centerCam.z > maxDist + radius) return;
  const maxX = Math.max(radius, centerCam.z * (cam.vw * 0.55 / cam.focal) + radius);
  if (Math.abs(centerCam.x) > maxX) return;

  // VERIFIED C64 `w0`-`w4` LOD ORDER (sb.asm:$A1A7-$A1C7):
  // lods[0] = CLOSEST / HIGHEST detail; lods[last] = FARTHEST / LOWEST detail!
  const dist = Math.max(0, centerCam.z);
  let lodIdx = 0;
  if (dist > 3600 && objDef.lods.length > 2) {
    lodIdx = objDef.lods.length - 1;
  } else if (dist > 1900 && objDef.lods.length > 1) {
    lodIdx = Math.min(1, objDef.lods.length - 1);
  }
  const chosenLod: WorldObjectLod = objDef.lods[lodIdx];

  const color = drawPalette[chosenLod.draw_color & 3] ?? C64_PALETTE[1];
  const camVerts: Vec3[] = chosenLod.vertices.map((v) =>
    worldToCam(cam, ox + v[0], oy + v[1], oz + v[2])
  );

  ctx.strokeStyle = color;
  if (chosenLod.edges.length > 0) {
    ctx.beginPath();
    for (const [i0, i1] of chosenLod.edges) {
      const va = camVerts[i0];
      const vb = camVerts[i1];
      if (!va || !vb) continue;
      const seg = clipAndProjectSegment(cam, va, vb);
      if (!seg) continue;
      ctx.moveTo(seg[0].sx, seg[0].sy);
      ctx.lineTo(seg[1].sx, seg[1].sy);
    }
    ctx.stroke();
  }

  if (chosenLod.points.length > 0) {
    ctx.fillStyle = isNight ? C64_PALETTE[7] : color;
    const ptSz = Math.max(1.5, scale * 1.1);
    for (const pi of chosenLod.points) {
      const vp = camVerts[pi];
      if (!vp) continue;
      const sp = projectCam(cam, vp);
      if (sp && sp.sx >= 0 && sp.sx < cam.vw && sp.sy >= 0 && sp.sy < cam.vh) {
        ctx.fillRect(sp.sx - ptSz * 0.5, sp.sy - ptSz * 0.5, ptSz, ptSz);
      }
    }
  }
}

export function render3DViewport(
  ctx: CanvasRenderingContext2D,
  assets: GameAssets,
  state: FlightSimState,
  canvasW: number,
  canvasH: number,
  drawDistance: DrawDistanceMode = 'extended'
): void {
  const scale = canvasW / 320;
  const vw = canvasW;
  const vh = Math.round((104 / 200) * canvasH);

  ctx.save();
  ctx.beginPath();
  ctx.rect(0, 0, vw, vh);
  ctx.clip();

  const region = state.mission.config.region;
  const isNight = state.mission.isNight;
  const pal = resolveTheaterPalette(assets.palettes[region], region, isNight);
  const cam = buildCameraBasis(state, vw, vh);

  // Determine water vs land cleanly using `tileDef.is_water_or_crash` (consistent for tile 4 & carrier tile 28!)
  const { col: pCol, row: pRow } = worldToTileCell(state.x, state.y);
  const centerTileId = state.theater.tilemap[pRow]?.[pCol] ?? 4;
  const overWater = state.theater.tiles[centerTileId]?.is_water_or_crash ?? centerTileId === 4;

  // 1. Sky & Ground Horizon
  drawHorizonAndSky(ctx, cam, pal.sky, overWater ? pal.water : pal.ground);

  // 2. Collect visible tiles based on DrawDistanceMode:
  //    - 'c64':      3x3 window (authentic 1987 C64 CLAMP_WORLD_TILE_WINDOW)
  //    - 'extended': 5x5 window
  //    - 'full':     ENTIRE 32x32 theater to the horizon (frustum-culled!)
  const maxDist = drawDistance === 'c64' ? 4800 : drawDistance === 'extended' ? 7600 : 48000;
  const frustumSlopeX = (cam.vw * 0.58) / cam.focal;
  const visibleTiles: { col: number; row: number; tid: number; depth: number; wx: number; wy: number }[] = [];

  const pushTileIfVisible = (col: number, row: number) => {
    const tid = state.theater.tilemap[row]?.[col] ?? 4;
    const wx = col * 2048;
    const wy = row * 2048;
    const c = worldToCam(cam, wx, wy, 0);
    // Frustum cull tiles completely behind camera or outside lateral FOV (+1800 margin for 2048 tile + tall mountains)
    if (c.z < -1800 || c.z > maxDist + 1800) return;
    if (Math.abs(c.x) > Math.max(0, c.z) * frustumSlopeX + 2000) return;
    visibleTiles.push({ col, row, tid, depth: c.z, wx, wy });
  };

  if (drawDistance === 'full') {
    for (let row = 0; row < 32; row++) {
      for (let col = 0; col < 32; col++) {
        pushTileIfVisible(col, row);
      }
    }
  } else {
    const tileRadius = drawDistance === 'c64' ? 1 : 2;
    for (let dr = -tileRadius; dr <= tileRadius; dr++) {
      const row = (pRow + dr + 32) & 31;
      for (let dc = -tileRadius; dc <= tileRadius; dc++) {
        const col = (pCol + dc + 32) & 31;
        pushTileIfVisible(col, row);
      }
    }
  }
  visibleTiles.sort((a, b) => b.depth - a.depth);

  // 2a. Render contrasting water/land tile quads (using consistent `is_water_or_crash`!)
  for (const t of visibleTiles) {
    const tileDef = state.theater.tiles[t.tid];
    if (!tileDef) continue;
    const tileIsWater = tileDef.is_water_or_crash;
    if (tileIsWater === overWater) continue;

    const half = 1024;
    const corners = [
      worldToCam(cam, t.wx - half, t.wy - half, 0),
      worldToCam(cam, t.wx + half, t.wy - half, 0),
      worldToCam(cam, t.wx + half, t.wy + half, 0),
      worldToCam(cam, t.wx - half, t.wy + half, 0),
    ];
    const clipped: Vec3[] = [];
    for (let i = 0; i < 4; i++) {
      const a = corners[i];
      const b = corners[(i + 1) % 4];
      if (a.z >= 12) clipped.push(a);
      if ((a.z >= 12) !== (b.z >= 12)) {
        const frac = (12 - a.z) / (b.z - a.z);
        clipped.push({
          x: a.x + (b.x - a.x) * frac,
          y: a.y + (b.y - a.y) * frac,
          z: 12,
        });
      }
    }
    if (clipped.length >= 3) {
      ctx.fillStyle = tileIsWater ? pal.water : pal.ground;
      ctx.beginPath();
      const p0 = projectCam(cam, clipped[0]);
      if (p0) {
        ctx.moveTo(p0.sx, p0.sy);
        for (let i = 1; i < clipped.length; i++) {
          const pi = projectCam(cam, clipped[i]);
          if (pi) ctx.lineTo(pi.sx, pi.sy);
        }
        ctx.closePath();
        ctx.fill();
      }
    }
  }

  // 2b. Two-Pass World 3D Objects (Pass 1 across all tiles, then Pass 2 across all tiles; sb.asm:$9984-$99F4)
  const objMap = assets.worldObjectByAddr[region];
  ctx.lineWidth = Math.max(1, scale * 0.9);

  for (const pass of [1, 2] as const) {
    for (const t of visibleTiles) {
      const aliveByte = state.aliveMask[t.row]?.[t.col] ?? 0xff;
      // Verified sb.asm:$9639-$963F: skip tiles with (WORLD_ALIVE_MASK & 0x06) == 0 (no bogus craters!)
      if ((aliveByte & 0x06) === 0) continue;

      const tileDef = state.theater.tiles[t.tid];
      if (!tileDef) continue;
      const placements = pass === 1 ? tileDef.pass1_objects : tileDef.pass2_objects;
      if (placements.length === 0) continue;

      let maskShift = aliveByte | 0x07; // reloaded per pass per sb.asm:$9645
      for (const pl of placements) {
        const isAlive = (maskShift & 0x80) !== 0;
        maskShift = ((maskShift << 1) | 1) & 0xff; // exact `SEC; ROL $EB` ($A0A4)

        const ox = t.wx + pl.offset_xyz[0];
        const oy = t.wy + pl.offset_xyz[1];
        const oz = pl.offset_xyz[2];

        let objDef = objMap?.get(pl.model_addr.toUpperCase());
        if (!objDef) continue;

        if (!isAlive) {
          // Real 3D crater substitution from DESTROYED_MODEL_LO/HI ($1AD9/$1AE8);
          // sentinel $0102/$0000 means object disappears completely (e.g., sunk ship)
          const typeIdx = objDef.header_byte >> 3;
          const craterAddr = state.theater.target_types[typeIdx]?.destroyed_model_addr;
          const craterObj = craterAddr ? objMap?.get(craterAddr.toUpperCase()) : undefined;
          if (!craterObj) continue;
          objDef = craterObj;
        }

        drawWorldObject(ctx, cam, objDef, ox, oy, oz, pal.draw, isNight, scale, maxDist);
      }
    }
  }

  // 3. Render 3D Enemy Aircraft Wireframes (`za`-`zm`, sorted back-to-front)
  const maxEntityDist = drawDistance === 'full' ? 32000 : 9000;
  const sortedEnemies = state.enemies
    .filter((e) => e.active)
    .map((e) => ({ e, c: worldToCam(cam, e.x, e.y, e.z) }))
    .filter((item) => item.c.z > 16 && item.c.z < maxEntityDist)
    .sort((a, b) => b.c.z - a.c.z);

  for (const { e: enemy, c: centerCam } of sortedEnemies) {
    const clampedId = Math.max(2, enemy.aircraftId);
    const model = assets.aircraftById.get(clampedId);
    const isClose = centerCam.z < 2400;
    // Verified za-zm LOD order: lods[1] = close/high, lods[0] = far/low
    const lod = model ? (isClose ? model.lods[1] ?? model.lods[0] : model.lods[0]) : null;

    if (lod && centerCam.z < 5000) {
      const eb = buildOrientationBasis(enemy.heading, enemy.pitch, enemy.roll);
      const modelScale = 1.65;
      const camVerts: Vec3[] = lod.vertices.map(([lx, ly, lz]) => {
        const sx = lx * modelScale;
        const sy = ly * modelScale;
        const sz = lz * modelScale;
        const wx = enemy.x + eb.right.x * sx + eb.forward.x * sy + eb.up.x * sz;
        const wy = enemy.y + eb.right.y * sx + eb.forward.y * sy + eb.up.y * sz;
        const wz = enemy.z + eb.right.z * sx + eb.forward.z * sy + eb.up.z * sz;
        return worldToCam(cam, wx, wy, wz);
      });

      ctx.strokeStyle = isNight ? C64_PALETTE[15] : C64_PALETTE[1];
      ctx.lineWidth = Math.max(1.2, scale * 0.9);
      ctx.beginPath();
      for (const [i0, i1] of lod.edges) {
        const seg = clipAndProjectSegment(cam, camVerts[i0], camVerts[i1]);
        if (!seg) continue;
        ctx.moveTo(seg[0].sx, seg[0].sy);
        ctx.lineTo(seg[1].sx, seg[1].sy);
      }
      ctx.stroke();
    } else {
      const sp = projectCam(cam, centerCam);
      if (sp) {
        ctx.fillStyle = C64_PALETTE[1];
        ctx.fillRect(sp.sx - scale, sp.sy - scale, scale * 2.2, scale * 2.2);
      }
    }

    // Air target lock box ONLY in front HUD view (IS_ENTITY_IN_HUD_BOX $974B)
    if (
      state.cameraView === 'front' &&
      state.lockedTargetKind === 'air' &&
      state.lockedEnemyId === enemy.id
    ) {
      const spCenter = projectCam(cam, centerCam);
      if (spCenter) {
        drawLhSprite(ctx, assets, 0, spCenter.sx, spCenter.sy, C64_PALETTE[10], scale * 0.85);
      }
    }
  }

  // 4. Render Projectiles (missiles, bombs, cannon tracers) sorted back-to-front
  const sortedProj = state.projectiles
    .map((p) => ({ p, c: worldToCam(cam, p.x, p.y, p.z) }))
    .filter((item) => item.c.z > 12 && item.c.z < 8000)
    .sort((a, b) => b.c.z - a.c.z);

  for (const { p, c: pc } of sortedProj) {
    const sp = projectCam(cam, pc);
    if (!sp) continue;

    if (p.kind === 'player_cannon') {
      ctx.fillStyle = C64_PALETTE[7];
      ctx.fillRect(sp.sx - scale, sp.sy - scale, scale * 2, scale * 2);
    } else {
      // Compact exhaust dot + tail vector (don't use lh[10..15] ground mushroom clouds!)
      const isEnemy = p.kind === 'enemy_sam' || p.kind === 'enemy_aam';
      const r = Math.max(1.5, scale * Math.min(3.5, 500 / Math.max(120, pc.z)));
      ctx.fillStyle = isEnemy ? C64_PALETTE[10] : C64_PALETTE[7];
      ctx.beginPath();
      ctx.arc(sp.sx, sp.sy, r, 0, Math.PI * 2);
      ctx.fill();
    }
  }

  // 5. Render Explosions / Flak / Chaff / Flares using verified `lh` sprite banks!
  const sortedFx = state.effects
    .map((fx) => ({ fx, c: worldToCam(cam, fx.x, fx.y, fx.z) }))
    .filter((item) => item.c.z > 12 && item.c.z < 8500)
    .sort((a, b) => b.c.z - a.c.z);

  for (const { fx, c: fc } of sortedFx) {
    const sp = projectCam(cam, fc);
    if (!sp) continue;
    const frac = Math.min(0.99, fx.age / fx.duration);
    // Verified `lh` animation banks:
    //  - Fireballs / ground explosions: lh[7..22]
    //  - Flak / chaff / flare bursts:   lh[47..53]
    const sprIdx =
      fx.kind === 'explosion'
        ? 7 + Math.floor(frac * 15)
        : 47 + Math.floor(frac * 6);
    const col =
      fx.kind === 'chaff'
        ? C64_PALETTE[15]
        : fx.kind === 'flare'
          ? C64_PALETTE[7]
          : frac < 0.4
            ? C64_PALETTE[7]
            : C64_PALETTE[10];
    const sz = Math.max(0.65, scale * Math.min(1.8, 900 / Math.max(200, fc.z)));
    drawLhSprite(ctx, assets, sprIdx, sp.sx, sp.sy, col, sz);
  }

  // 6. Front-View F-19 HUD Overlay
  if (state.cameraView === 'front') {
    drawHudOverlay(ctx, assets, state, cam, scale);
  } else {
    ctx.fillStyle = 'rgba(0,0,0,0.55)';
    ctx.fillRect(vw * 0.5 - 38 * scale, 4 * scale, 76 * scale, 12 * scale);
    ctx.fillStyle = C64_PALETTE[13];
    ctx.font = `bold ${Math.round(8 * scale)}px monospace`;
    ctx.textAlign = 'center';
    ctx.fillText(`VIEW: ${state.cameraView.toUpperCase()}`, vw * 0.5, 13 * scale);
  }

  ctx.restore();
}

function drawHudOverlay(
  ctx: CanvasRenderingContext2D,
  assets: GameAssets,
  state: FlightSimState,
  cam: CameraBasis,
  scale: number
): void {
  const { vw, vh, cx, cy } = cam;
  const hudColor = C64_PALETTE[13];
  const warnColor = C64_PALETTE[10];

  // Ground Target Lock Box projected onto 3D viewport (front view only)
  if (state.lockedTargetKind === 'ground') {
    const gt = findGroundTargetBySlot(state, state.lockedGroundSlot);
    if (gt && gt.alive) {
      const gc = worldToCam(cam, gt.x, gt.y, 12);
      if (gc.z > 20 && gc.z < 12000) {
        const sp = projectCam(cam, gc);
        if (sp && sp.sx >= 12 * scale && sp.sx <= vw - 12 * scale && sp.sy >= 12 * scale && sp.sy <= vh - 8 * scale) {
          drawLhSprite(ctx, assets, 1, sp.sx, sp.sy, C64_PALETTE[7], scale * 0.8);
        }
      }
    }
  }

  // Center F-19 Boresight Watermark
  ctx.strokeStyle = hudColor;
  ctx.lineWidth = Math.max(1, scale * 0.9);
  ctx.beginPath();
  ctx.moveTo(cx - 8 * scale, cy);
  ctx.lineTo(cx - 3 * scale, cy);
  ctx.lineTo(cx, cy + 3 * scale);
  ctx.lineTo(cx + 3 * scale, cy);
  ctx.lineTo(cx + 8 * scale, cy);
  ctx.stroke();

  // Exact tangent Pitch Ladder (+/-75 deg, dashed for negative pitch, locked 1:1 to 3D horizon!)
  ctx.save();
  ctx.translate(cx, cy);
  ctx.rotate(-state.roll);
  for (let deg = -75; deg <= 75; deg += 15) {
    const rad = (deg * Math.PI) / 180;
    const diff = state.pitch - rad;
    if (Math.abs(diff) > 1.25) continue;
    const py = cam.focal * Math.tan(diff);
    if (Math.abs(py) > vh * 0.45) continue;
    const halfW = deg === 0 ? 30 * scale : 16 * scale;
    const gap = 8 * scale;
    ctx.strokeStyle = deg === 0 ? C64_PALETTE[3] : hudColor;
    ctx.setLineDash(deg < 0 ? [3 * scale, 2 * scale] : []);
    ctx.beginPath();
    ctx.moveTo(-halfW, py);
    ctx.lineTo(-gap, py);
    ctx.moveTo(gap, py);
    ctx.lineTo(halfW, py);
    ctx.stroke();
  }
  ctx.setLineDash([]);
  ctx.restore();

  // Top Heading Compass Tape
  const hdgDeg = Math.round((state.heading * 180) / Math.PI) % 360;
  const hdgStr = String(hdgDeg === 0 ? 360 : hdgDeg).padStart(3, '0');
  ctx.fillStyle = 'rgba(0,0,0,0.48)';
  ctx.fillRect(cx - 52 * scale, 2 * scale, 104 * scale, 11 * scale);

  // Waypoint bearing bug on compass tape
  const wpBrg = wrapAngle(
    Math.atan2(wrappedDelta(state.waypointX, state.x), wrappedDelta(state.waypointY, state.y))
  );
  const wpErr = shortestAngleDiff(wpBrg, state.heading);
  const bugX = cx + Math.max(-46, Math.min(46, (wpErr / (Math.PI / 3)) * 46)) * scale;
  ctx.fillStyle = C64_PALETTE[7];
  ctx.beginPath();
  ctx.moveTo(bugX, 12 * scale);
  ctx.lineTo(bugX - 3 * scale, 16 * scale);
  ctx.lineTo(bugX + 3 * scale, 16 * scale);
  ctx.closePath();
  ctx.fill();

  ctx.fillStyle = hudColor;
  ctx.font = `bold ${Math.round(7.5 * scale)}px monospace`;
  ctx.textAlign = 'center';
  ctx.fillText(`HDG ${hdgStr}°`, cx, 10.5 * scale);

  // Left HUD Readout: Airspeed (kts), Throttle / Afterburner, Selected Bay Weapon
  const knots = Math.round(state.airspeed * 10);
  const altFt = altitudeFeet(state.z);
  const thrPct = state.engineRunning ? Math.round((Math.min(32, state.engineState) / 32) * 100) : 0;
  const abStage = state.engineRunning && state.engineState >= 32.5 ? Math.min(3, Math.ceil(state.engineState - 32)) : 0;

  ctx.textAlign = 'left';
  ctx.fillStyle = 'rgba(0,0,0,0.48)';
  ctx.fillRect(4 * scale, 30 * scale, 58 * scale, 28 * scale);
  ctx.fillStyle = state.stallWarning ? warnColor : hudColor;
  ctx.fillText(`SPD ${String(knots).padStart(3, '0')}`, 7 * scale, 39 * scale);
  ctx.fillStyle = !state.engineRunning ? warnColor : abStage > 0 ? C64_PALETTE[7] : hudColor;
  ctx.fillText(
    !state.engineRunning ? 'ENG  OFF' : abStage > 0 ? `AB  STG${abStage}` : `THR ${String(thrPct).padStart(3, ' ')}%`,
    7 * scale,
    48 * scale
  );
  const activeBay = state.bays[state.activeBay];
  const wName = activeBay && activeBay.weaponId >= 0 ? assets.weapons[activeBay.weaponId]?.hud_name ?? 'EMPTY' : 'EMPTY';
  ctx.fillStyle = C64_PALETTE[3];
  ctx.fillText(`${wName.slice(0, 8)}:${activeBay?.ammo ?? 0}`, 7 * scale, 56 * scale);

  // Right HUD Readout: Altitude (ft), Waypoint Range & Status
  const wpDistNm = (
    Math.hypot(wrappedDelta(state.waypointX, state.x), wrappedDelta(state.waypointY, state.y)) / 650
  ).toFixed(1);
  ctx.textAlign = 'right';
  ctx.fillStyle = 'rgba(0,0,0,0.48)';
  ctx.fillRect(vw - 64 * scale, 30 * scale, 60 * scale, 28 * scale);
  ctx.fillStyle = state.lowAltWarning ? warnColor : hudColor;
  ctx.fillText(`ALT ${String(altFt).padStart(5, ' ')}`, vw - 7 * scale, 39 * scale);
  ctx.fillStyle = C64_PALETTE[7];
  ctx.fillText(`RNG ${wpDistNm}NM`, vw - 7 * scale, 48 * scale);
  ctx.fillStyle = state.autopilot ? C64_PALETTE[3] : state.inFriendlyAirspace ? hudColor : warnColor;
  ctx.fillText(
    state.autopilot ? 'AUTO-PLT' : state.inFriendlyAirspace ? 'FRIENDLY' : 'HOSTILE',
    vw - 7 * scale,
    56 * scale
  );

  // Critical Warnings
  ctx.textAlign = 'center';
  if (state.incomingMissileWarning && Math.floor(state.elapsedSec * 8) % 2 === 0) {
    ctx.fillStyle = warnColor;
    ctx.fillText('!! MISSILE INBOUND — ECM/IRJ/DECOY !!', cx, 26 * scale);
  } else if (state.stallWarning) {
    ctx.fillStyle = warnColor;
    ctx.fillText('STALL WARNING — ADD THROTTLE!', cx, 26 * scale);
  } else if (state.lowAltWarning) {
    ctx.fillStyle = warnColor;
    ctx.fillText('PULL UP! LOW ALTITUDE', cx, 26 * scale);
  } else if (state.timeCompression === 4) {
    ctx.fillStyle = C64_PALETTE[7];
    ctx.fillText('TIME COMPRESSION 4X', cx, 26 * scale);
  }

  // Bottom Viewport Status Banner
  if (state.hudMessageTimer > 0 && state.hudMessage) {
    ctx.fillStyle = 'rgba(0,0,0,0.72)';
    ctx.fillRect(6 * scale, vh - 13 * scale, vw - 12 * scale, 11 * scale);
    ctx.fillStyle = C64_PALETTE[7];
    ctx.font = `bold ${Math.round(6.8 * scale)}px monospace`;
    ctx.fillText(state.hudMessage.slice(0, 62), cx, vh - 5 * scale);
  }

  if (state.paused) {
    ctx.fillStyle = 'rgba(0,0,0,0.65)';
    ctx.fillRect(cx - 56 * scale, cy - 12 * scale, 112 * scale, 24 * scale);
    ctx.strokeStyle = C64_PALETTE[3];
    ctx.strokeRect(cx - 56 * scale, cy - 12 * scale, 112 * scale, 24 * scale);
    ctx.fillStyle = C64_PALETTE[7];
    ctx.font = `bold ${Math.round(9 * scale)}px monospace`;
    ctx.fillText('PAUSED (P)', cx, cy + 3 * scale);
  }
}
