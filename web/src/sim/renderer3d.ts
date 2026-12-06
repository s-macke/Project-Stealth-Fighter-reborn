/**
 * 60 FPS 3D Wireframe, Horizon, Two-Pass World Tile, Aircraft & HUD Renderer.
 *
 * Verified fixes against `disasm/sb.asm` ($9090-$B6E8) & `disasm/m.asm` ($35B7):
 *  - Exact body-basis permutation for front/left/right/rear views (0 error at any pitch/roll)
 *  - Exact C64 Day/Night 3D palettes from `in.asm:$3FB4-$4004` (`palettes.json`)
 *  - Four original world-object detail slots in C64 mode
 *  - Per-object `boundingRadius` near-Z & frustum culling (no carrier/runway/mountain pop-out)
 *  - Consistent water vs land quads (`is_water_or_crash`, so carriers always float on water)
 *  - Two-pass tile rendering (Pass 1 then Pass 2, sorted back-to-front), `(aliveByte & 0x06)` gate,
 *    and real 3D crater/rubble mesh substitution from `DESTROYED_MODEL_LO/HI`
 *  - Exact tangent HUD pitch ladder (`focal * tan(pitch - rad)`), front-only target lock boxes,
 *    and centroid-aligned `lh` sprite blitting with verified animation banks
 */

import type { GameAssets, TheaterRunway, WorldObjectDef, WorldObjectLod } from '../assets';
import { C64_PALETTE, resolveTheaterPalette } from '../palette';
import { drawC64Text } from './c64Font';
import { findGroundTargetBySlot, groundReleaseCue, getWeaponRangeSpec, reconCameraConditions, wrappedDelta } from './combatAndStealth';
import {
  GROUND_Z,
  SPEED_TO_WORLD_UNITS,
  altitudeFeet,
  computeRunwayHeadingError,
  shortestAngleDiff,
  worldToTileCell,
  wrapAngle,
  wrapWorldCoord,
} from './flightPhysics';
import type { FlightSimState } from './simState';

import type { SolidScene } from './solidScene';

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

function deltaToCam(cam: CameraBasis, dx: number, dy: number, dz: number): Vec3 {
  return {
    x: dx * cam.right.x + dy * cam.right.y + dz * cam.right.z,
    y: dx * cam.up.x + dy * cam.up.y + dz * cam.up.z,
    z: dx * cam.forward.x + dy * cam.forward.y + dz * cam.forward.z,
  };
}

function worldToCam(cam: CameraBasis, wx: number, wy: number, wz: number): Vec3 {
  const dx = wrappedDelta(wx, cam.pos.x);
  const dy = wrappedDelta(wy, cam.pos.y);
  const dz = wz - cam.pos.z;
  return deltaToCam(cam, dx, dy, dz);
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
  odx: number,
  ody: number,
  oz: number,
  drawPalette: [string, string, string, string],
  isNight: boolean,
  scale: number,
  maxDist: number,
  c64Thresholds: number[] | null,
  solid?: SolidScene
): void {
  const odz = oz - cam.pos.z;
  const centerCam = deltaToCam(cam, odx, ody, odz);
  const radius = objDef.boundingRadius ?? 256;
  // Per-object bounding radius near-Z & roll-safe diagonal frustum culling (no carrier/runway/mountain pop-out!)
  if (centerCam.z < -radius || centerCam.z > maxDist + radius) return;
  const diagSlope = Math.hypot(cam.vw * 0.55, cam.vh * 0.55) / cam.focal;
  const maxLateral = Math.max(radius, centerCam.z * diagSlope + radius);
  if (Math.abs(centerCam.x) > maxLateral || Math.abs(centerCam.y) > maxLateral) return;

  let chosenLod: WorldObjectLod;
  if (c64Thresholds) {
    // sb $A176–$A1C7 compares the high byte of |depth| + (|x| + |y|)/4.
    const distance = Math.abs(centerCam.z) + (Math.abs(centerCam.x) + Math.abs(centerCam.y)) / 4;
    const distanceHi = Math.floor(distance / 256);
    const band = c64Thresholds.findIndex(threshold => distanceHi < threshold);
    const slot = objDef.lod_slots[band === -1 ? 3 : band];
    if (slot.kind === 'hidden') return;
    if (slot.kind === 'point') {
      if (solid) { solid.point(centerCam, drawPalette[slot.color & 3]); return; }
      const projected = projectCam(cam, centerCam);
      if (projected) {
        ctx.fillStyle = drawPalette[slot.color & 3];
        ctx.fillRect(projected.sx, projected.sy, 2 * scale, scale);
      }
      return;
    }
    chosenLod = objDef.lods[slot.mesh_index];
  } else {
    // The longer draw distances retain visible meshes beyond the original dot/cull ranges.
    const count = objDef.lods.length;
    if (!count) return;
    let meshIndex = 0;
    if (centerCam.z > 3600) meshIndex = count - 1;
    else if (count === 4 && centerCam.z > 2750) meshIndex = 2;
    else if (centerCam.z > 1900) meshIndex = Math.min(1, count - 1);
    chosenLod = objDef.lods[meshIndex];
  }

  const color = drawPalette[chosenLod.draw_color & 3] ?? C64_PALETTE[1];
  // Use unwrapped relative deltas so objects near the +/-32768 torus seam NEVER tear across the screen!
  const camVerts: Vec3[] = chosenLod.vertices.map((v) =>
    deltaToCam(cam, odx + v[0], ody + v[1], odz + v[2])
  );

  if (solid) {
    solid.mesh(chosenLod, camVerts, color);
    for (const i of chosenLod.points) solid.point(camVerts[i], color);
    return;
  }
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
  drawDistance: DrawDistanceMode = 'extended',
  solid?: SolidScene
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
  solid?.begin(vw, vh, cam.focal);

  // Keep base horizon backdrop fixed to the theater's dominant surface (North Cape is >50% ocean;
  // Libya / Persian Gulf / Central Europe are majority land) so crossing a coast NEVER flashes the horizon!
  const { col: pCol, row: pRow } = worldToTileCell(state.x, state.y);
  const baseIsWater = region === 3;

  // 1. Sky & Ground Horizon
  drawHorizonAndSky(ctx, cam, pal.sky, baseIsWater ? pal.water : pal.ground);

  // 2. Collect visible tiles based on DrawDistanceMode:
  //    - 'c64':      3x3 window (authentic 1987 C64 CLAMP_WORLD_TILE_WINDOW)
  //    - 'extended': 5x5 window
  //    - 'full':     ENTIRE 32x32 theater to the horizon (frustum-culled!)
  const maxDist = drawDistance === 'c64' ? 4800 : drawDistance === 'extended' ? 7600 : 48000;
  // Roll-invariant diagonal frustum slope so banking/pitching NEVER pops out visible tiles!
  const frustumSlope = Math.hypot(cam.vw * 0.55, cam.vh * 0.55) / cam.focal;
  const visibleTiles: {
    col: number;
    row: number;
    tid: number;
    depth: number;
    dx: number;
    dy: number;
  }[] = [];

  const pushTileIfVisible = (col: number, row: number) => {
    const tid = state.theater.tilemap[row]?.[col] ?? 4;
    const dx = wrappedDelta(col * 2048, cam.pos.x);
    const dy = wrappedDelta(row * 2048, cam.pos.y);
    const c = deltaToCam(cam, dx, dy, -cam.pos.z);
    // Never cull tiles immediately around the plane (corners can fill viewport at any pitch/roll!)
    const isNearPlayer = Math.abs(dx) <= 2560 && Math.abs(dy) <= 2560;
    if (!isNearPlayer) {
      if (c.z < -2200 || c.z > maxDist + 2200) return;
      const maxLat = Math.max(0, c.z) * frustumSlope + 2400;
      if (Math.abs(c.x) > maxLat || Math.abs(c.y) > maxLat) return;
    }
    visibleTiles.push({ col, row, tid, depth: c.z, dx, dy });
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

  // 2a. Render contrasting water/land tile quads using UNWRAPPED tile-center deltas!
  //     (Prevents +/-32768 torus-seam quads from stretching 63,000 units across the camera!)
  const tileHalf = 1026; // slight +2 overlap prevents 1px subpixel hairline cracks between tiles
  const groundDz = -cam.pos.z;
  for (const t of visibleTiles) {
    const tileDef = state.theater.tiles[t.tid];
    if (!tileDef) continue;
    const tileIsWater = tileDef.is_water_or_crash;
    if (!solid && tileIsWater === baseIsWater) continue;

    const corners = [
      deltaToCam(cam, t.dx - tileHalf, t.dy - tileHalf, groundDz),
      deltaToCam(cam, t.dx + tileHalf, t.dy - tileHalf, groundDz),
      deltaToCam(cam, t.dx + tileHalf, t.dy + tileHalf, groundDz),
      deltaToCam(cam, t.dx - tileHalf, t.dy + tileHalf, groundDz),
    ];
    if (solid) { solid.ground(corners, tileIsWater ? pal.water : pal.ground); continue; }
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
  const altitudeBand = Math.min(15, Math.max(0, Math.floor(state.z / 256)));
  const c64Thresholds = drawDistance === 'c64'
    ? assets.worldLodThresholds.map(row => row[altitudeBand])
    : null;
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

        const odx = t.dx + pl.offset_xyz[0];
        const ody = t.dy + pl.offset_xyz[1];
        const oz = pl.offset_xyz[2];

        let objDef = objMap?.get(pl.model_addr.toUpperCase());
        if (!objDef) continue;

        if (!isAlive) {
          // Real 3D crater substitution from DESTROYED_MODEL_LO/HI ($1AD9/$1AE8);
          // sentinel $0102/$0000 means object disappears completely (e.g., sunk ship)
          const typeIdx = objDef.target_index;
          const craterAddr = state.theater.target_types[typeIdx]?.destroyed_model_addr;
          const craterObj = craterAddr ? objMap?.get(craterAddr.toUpperCase()) : undefined;
          if (!craterObj) continue;
          objDef = craterObj;
        }

        drawWorldObject(ctx, cam, objDef, odx, ody, oz, pal.draw, isNight, scale, maxDist, c64Thresholds, solid);
      }
    }
  }

  // 3. Render 3D Enemy Aircraft Wireframes (`za`-`zm`, sorted back-to-front)
  const maxEntityDist = drawDistance === 'full' ? 32000 : 9000;
  const sortedEnemies = state.enemies
    .filter((e) => e.active)
    .map((e) => {
      const edx = wrappedDelta(e.x, cam.pos.x);
      const edy = wrappedDelta(e.y, cam.pos.y);
      const edz = e.z - cam.pos.z;
      return { e, edx, edy, edz, c: deltaToCam(cam, edx, edy, edz) };
    })
    .filter((item) => item.c.z > 16 && item.c.z < maxEntityDist)
    .sort((a, b) => b.c.z - a.c.z);

  let airLock: { sx: number; sy: number } | null = null;
  for (const { e: enemy, edx, edy, edz, c: centerCam } of sortedEnemies) {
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
        return deltaToCam(
          cam,
          edx + eb.right.x * sx + eb.forward.x * sy + eb.up.x * sz,
          edy + eb.right.y * sx + eb.forward.y * sy + eb.up.y * sz,
          edz + eb.right.z * sx + eb.forward.z * sy + eb.up.z * sz
        );
      });

      if (solid) solid.mesh(lod, camVerts, C64_PALETTE[1]);
      else {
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
      }
    } else if (solid) {
      solid.point(centerCam, C64_PALETTE[1]);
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
      airLock = projectCam(cam, centerCam);
    }
  }

  solid?.composite(ctx);
  if (airLock) drawLhSprite(ctx, assets, 0, airLock.sx, airLock.sy, C64_PALETTE[10], scale * .85);

  // 4. Render Projectiles (missiles, bombs, 3D cannon tracer streaks) sorted back-to-front
  const sortedProj = state.projectiles
    .map((p) => {
      const pdx = wrappedDelta(p.x, cam.pos.x);
      const pdy = wrappedDelta(p.y, cam.pos.y);
      const pdz = p.z - cam.pos.z;
      return { p, pdx, pdy, pdz, c: deltaToCam(cam, pdx, pdy, pdz) };
    })
    .filter(item => item.c.z < 8200 && (item.c.z > 10 || item.p.smoke?.length))
    .sort((a, b) => b.c.z - a.c.z);

  for (const { p, pdx, pdy, pdz, c: pc } of sortedProj) {
    if (p.smoke?.length) {
      ctx.save();
      ctx.strokeStyle = C64_PALETTE[15];
      let previous = pc;
      for (let i = p.smoke.length - 1; i >= 0; i--) {
        const sample = p.smoke[i];
        const point = worldToCam(cam, sample.x, sample.y, sample.z);
        const segment = clipAndProjectSegment(cam, previous, point);
        if (segment) {
          ctx.globalAlpha = 0.12 + 0.45 * (i + 1) / p.smoke.length;
          ctx.lineWidth = scale * (1 + (p.smoke.length - i) / 8);
          ctx.beginPath();
          ctx.moveTo(segment[0].sx, segment[0].sy);
          ctx.lineTo(segment[1].sx, segment[1].sy);
          ctx.stroke();
        }
        previous = point;
      }
      ctx.restore();
    }
    if (p.kind === 'player_cannon' || p.kind === 'enemy_cannon') {
      const tailDt = 0.045;
      const tailCam = deltaToCam(cam, pdx - p.vx * tailDt, pdy - p.vy * tailDt, pdz - p.vz * tailDt);
      const seg = clipAndProjectSegment(cam, tailCam, pc);
      if (seg) {
        ctx.strokeStyle = C64_PALETTE[7];
        ctx.lineWidth = Math.max(1.2, scale * 1.1);
        ctx.beginPath();
        ctx.moveTo(seg[0].sx, seg[0].sy);
        ctx.lineTo(seg[1].sx, seg[1].sy);
        ctx.stroke();
      }
      continue;
    }

    const sp = projectCam(cam, pc);
    if (!sp) continue;
    // Compact exhaust dot (don't use lh[10..15] ground mushroom clouds!)
    const isEnemy = p.kind === 'enemy_sam' || p.kind === 'enemy_aam';
    const r = Math.max(1.5, scale * Math.min(3.5, 500 / Math.max(120, pc.z)));
    ctx.fillStyle = isEnemy ? C64_PALETTE[10] : C64_PALETTE[7];
    ctx.beginPath();
    ctx.arc(sp.sx, sp.sy, r, 0, Math.PI * 2);
    ctx.fill();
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
    ctx.fillStyle = 'rgba(0,0,0,0.58)';
    ctx.fillRect(vw * 0.5 - 40 * scale, 4 * scale, 80 * scale, 11 * scale);
    drawC64Text(
      ctx,
      assets.c64Charset,
      `VIEW: ${state.cameraView.toUpperCase()}`,
      vw * 0.5,
      6 * scale,
      C64_PALETTE[13],
      scale * 0.85,
      scale * 0.85,
      'center'
    );
  }

  // Pause menu overlay works in all camera views (F1-F4)
  if (state.paused) {
    const { cx, cy } = cam;
    ctx.fillStyle = 'rgba(0,0,0,0.82)';
    ctx.fillRect(cx - 72 * scale, cy - 18 * scale, 144 * scale, 36 * scale);
    ctx.strokeStyle = C64_PALETTE[3];
    ctx.lineWidth = Math.max(1, scale * 0.9);
    ctx.strokeRect(cx - 72 * scale, cy - 18 * scale, 144 * scale, 36 * scale);
    drawC64Text(
      ctx,
      assets.c64Charset,
      'FLIGHT PAUSED',
      cx,
      cy - 13 * scale,
      C64_PALETTE[7],
      scale * 0.95,
      scale * 0.95,
      'center'
    );
    drawC64Text(
      ctx,
      assets.c64Charset,
      'ESC / P : RESUME FLIGHT',
      cx,
      cy - 1 * scale,
      C64_PALETTE[13],
      scale * 0.68,
      scale * 0.68,
      'center'
    );
    drawC64Text(
      ctx,
      assets.c64Charset,
      'A       : ABORT MISSION',
      cx,
      cy + 8 * scale,
      C64_PALETTE[10],
      scale * 0.68,
      scale * 0.68,
      'center'
    );
  }

  ctx.restore();
}

function findNearestApproachRunway(state: FlightSimState): { rw: TheaterRunway; dist: number } | null {
  let best: TheaterRunway | null = null;
  let bestDist = 5600;
  for (const rw of state.theater.runways) {
    if (rw.x === 0 && rw.y === 0) continue;
    const d = Math.hypot(wrappedDelta(rw.x, state.x), wrappedDelta(rw.y, state.y));
    if (d < bestDist) {
      bestDist = d;
      best = rw;
    }
  }
  return best ? { rw: best, dist: bestDist } : null;
}

function drawBombingCcipAndCameraCue(
  ctx: CanvasRenderingContext2D,
  assets: GameAssets,
  state: FlightSimState,
  cam: CameraBasis,
  scale: number
): void {
  if (state.onGround) return;
  const bay = state.bays[state.activeBay];
  if (!bay || bay.weaponId < 0 || bay.ammo <= 0) return;
  const wdef = assets.weapons[bay.weaponId];
  if (!wdef) return;

  const { vw, vh, cx, cy } = cam;

  // 1. Unguided Bombing CCIP Impact Pipper (matches combatAndStealth.ts ballistic drop equation!)
  if (wdef.category === 'bomb_unguided') {
    const z0 = Math.max(GROUND_Z + 2, state.z - 2);
    const dz = Math.max(0, z0 - GROUND_Z);
    // Exact solution to z(t) = z0 - 10*t - 21*t^2 = GROUND_Z (vz0 = -10, g = -42)
    const tImpact = (-10 + Math.sqrt(100 + 84 * dz)) / 42;
    const bSpd = Math.max(25, state.airspeed) * SPEED_TO_WORLD_UNITS;
    const impX = wrapWorldCoord(state.x + Math.sin(state.heading) * bSpd * tImpact);
    const impY = wrapWorldCoord(state.y + Math.cos(state.heading) * bSpd * tImpact);

    const impCam = worldToCam(cam, impX, impY, GROUND_Z);
    const altOk = state.z >= wdef.min_release_alt_CF5C && state.z <= wdef.max_release_alt_CF64;
    const rollOk = Math.abs(state.roll) <= Math.PI * 0.5;
    const releaseOk = altOk && rollOk;

    // Check if predicted impact falls within blast radius of locked ground target
    const gt = findGroundTargetBySlot(state, state.lockedGroundSlot);
    const onTarget = Boolean(
      gt &&
        gt.alive &&
        Math.hypot(wrappedDelta(gt.x, impX), wrappedDelta(gt.y, impY)) <= Math.max(240, gt.hitboxHalfX * 2.4)
    );

    const pipperColor = !releaseOk
      ? C64_PALETTE[10]
      : onTarget
        ? C64_PALETTE[7]
        : C64_PALETTE[13];

    if (impCam.z > 12) {
      const sp = projectCam(cam, impCam);
      if (sp) {
        const px = Math.max(6 * scale, Math.min(vw - 6 * scale, sp.sx));
        const py = Math.max(14 * scale, Math.min(vh - 14 * scale, sp.sy));
        const clamped = Math.abs(px - sp.sx) > 1 || Math.abs(py - sp.sy) > 1;

        // Dashed bomb fall line from boresight to CCIP pipper
        ctx.strokeStyle = pipperColor;
        ctx.lineWidth = Math.max(1, scale * 0.8);
        ctx.setLineDash([2.5 * scale, 2 * scale]);
        ctx.beginPath();
        ctx.moveTo(cx, cy + 3 * scale);
        ctx.lineTo(px, py);
        ctx.stroke();
        ctx.setLineDash([]);

        // CCIP impact reticle (circle + cross + center dot)
        const r = (onTarget ? 5.5 : 4.2) * scale;
        ctx.beginPath();
        ctx.arc(px, py, r, 0, Math.PI * 2);
        ctx.stroke();
        ctx.beginPath();
        ctx.moveTo(px - r - 2 * scale, py);
        ctx.lineTo(px - r * 0.4, py);
        ctx.moveTo(px + r * 0.4, py);
        ctx.lineTo(px + r + 2 * scale, py);
        ctx.moveTo(px, py - r - 2 * scale);
        ctx.lineTo(px, py - r * 0.4);
        ctx.moveTo(px, py + r * 0.4);
        ctx.lineTo(px, py + r + 2 * scale);
        ctx.stroke();

        if (!clamped && onTarget && releaseOk && Math.floor(state.uiClockSec * 8) % 2 === 0) {
          drawC64Text(
            ctx,
            assets.c64Charset,
            'DROP!',
            px,
            py - r - 8 * scale,
            C64_PALETTE[7],
            scale * 0.72,
            scale * 0.72,
            'center'
          );
        }
      }
    }

    // Compact CCIP envelope banner under compass
    const ccipStatus = !rollOk
      ? 'CCIP: ROLL > 90°'
      : state.z < wdef.min_release_alt_CF5C
        ? `CCIP: PULL UP >${altitudeFeet(wdef.min_release_alt_CF5C)}FT`
        : state.z > wdef.max_release_alt_CF64
          ? `CCIP: DESCEND <${altitudeFeet(wdef.max_release_alt_CF64)}FT`
          : onTarget
            ? 'CCIP: ON TARGET - DROP!'
            : 'CCIP: IN ENVELOPE';
    ctx.fillStyle = 'rgba(0,0,0,0.52)';
    ctx.fillRect(cx - 56 * scale, 16 * scale, 112 * scale, 8 * scale);
    drawC64Text(
      ctx,
      assets.c64Charset,
      ccipStatus,
      cx,
      17.2 * scale,
      pipperColor,
      scale * 0.62,
      scale * 0.62,
      'center'
    );
    return;
  }

  // 2. Recon Camera Alignment Cue (matches combatAndStealth.ts exact $CF86-$CF89 camera check!)
  if (wdef.category === 'camera') {
    const { inZone, altOk, ready } = reconCameraConditions(state);

    // Draw camera framing brackets around boresight
    const bw = 22 * scale;
    const bh = 14 * scale;
    const col = ready ? C64_PALETTE[13] : inZone ? C64_PALETTE[7] : C64_PALETTE[3];
    ctx.strokeStyle = col;
    ctx.lineWidth = Math.max(1, scale * 0.85);
    const tick = 5 * scale;
    ctx.beginPath();
    // 4 corner brackets
    ctx.moveTo(cx - bw, cy - bh + tick);
    ctx.lineTo(cx - bw, cy - bh);
    ctx.lineTo(cx - bw + tick, cy - bh);
    ctx.moveTo(cx + bw - tick, cy - bh);
    ctx.lineTo(cx + bw, cy - bh);
    ctx.lineTo(cx + bw, cy - bh + tick);
    ctx.moveTo(cx - bw, cy + bh - tick);
    ctx.lineTo(cx - bw, cy + bh);
    ctx.lineTo(cx - bw + tick, cy + bh);
    ctx.moveTo(cx + bw - tick, cy + bh);
    ctx.lineTo(cx + bw, cy + bh);
    ctx.lineTo(cx + bw, cy + bh - tick);
    ctx.stroke();

    const camText = state.cameraFilm === 0 ? 'CAM: OUT OF FILM' : ready
      ? 'CAM READY - HOLD SPACE'
      : !inZone
        ? 'CAM: FLY TO RECON ZONE'
        : !altOk
          ? 'CAM: ALT 12740-15290 FT'
          : 'CAM: LEVEL WINGS (<20°)';
    ctx.fillStyle = 'rgba(0,0,0,0.55)';
    ctx.fillRect(cx - 58 * scale, 16 * scale, 116 * scale, 8 * scale);
    drawC64Text(
      ctx,
      assets.c64Charset,
      camText,
      cx,
      17.2 * scale,
      col,
      scale * 0.62,
      scale * 0.62,
      'center'
    );
    return;
  }

  // 3. Guided Missile / Guided Bomb Exact C64 Range & Release Envelope Cue (`$F061/$F193`)
  const rangeSpec = getWeaponRangeSpec(wdef);
  if (rangeSpec) {
    const isAam = wdef.category === 'air_to_air';
    let tgtDist: number | null = null;
    if (isAam) {
      const locked =
        state.lockedEnemyId !== null
          ? state.enemies.find((e) => e.id === state.lockedEnemyId && e.active)
          : state.enemies.find((e) => e.active);
      if (locked) {
        tgtDist = Math.hypot(wrappedDelta(locked.x, state.x), wrappedDelta(locked.y, state.y));
      }
    }

    const altOk = state.z >= wdef.min_release_alt_CF5C && state.z <= wdef.max_release_alt_CF64;
    const maxFireStr = rangeSpec.fireRangeNm.toFixed(1);
    let cueText = `${wdef.hud_name.slice(0, 7)} MAX ${maxFireStr}NM`;
    let cueCol = C64_PALETTE[3];

    if (!isAam) {
      const cue = groundReleaseCue(state, wdef);
      cueText = cue.text;
      cueCol = cue.ready ? C64_PALETTE[7] : C64_PALETTE[15];
    } else if (tgtDist !== null) {
      const distNm = (tgtDist / 650).toFixed(1);
      if (!altOk) {
        cueText =
          state.z < wdef.min_release_alt_CF5C
            ? `PULL UP >${altitudeFeet(wdef.min_release_alt_CF5C)}FT`
            : `DESCEND <${altitudeFeet(wdef.max_release_alt_CF64)}FT`;
        cueCol = C64_PALETTE[10];
      } else if (tgtDist <= rangeSpec.fireRangeUnits) {
        cueText = `SHOOT! ${distNm}/${maxFireStr}NM`;
        cueCol = Math.floor(state.uiClockSec * 8) % 2 === 0 ? C64_PALETTE[7] : C64_PALETTE[13];
      } else if (tgtDist <= rangeSpec.lockRangeUnits) {
        cueText = `LOCK ${distNm}NM (MAX ${maxFireStr})`;
        cueCol = C64_PALETTE[3];
      } else {
        cueText = `OUT OF RNG ${distNm}/${maxFireStr}NM`;
        cueCol = C64_PALETTE[15];
      }
    }

    ctx.fillStyle = 'rgba(0,0,0,0.52)';
    ctx.fillRect(cx - 58 * scale, 16 * scale, 116 * scale, 8 * scale);
    drawC64Text(
      ctx,
      assets.c64Charset,
      cueText,
      cx,
      17.2 * scale,
      cueCol,
      scale * 0.62,
      scale * 0.62,
      'center'
    );
  }
}

function drawIlsApproachHud(
  ctx: CanvasRenderingContext2D,
  assets: GameAssets,
  state: FlightSimState,
  cam: CameraBasis,
  scale: number
): void {
  if (state.onGround || !state.inFriendlyAirspace) return;
  const approach = findNearestApproachRunway(state);
  if (!approach) return;
  const { rw, dist } = approach;
  // Show ILS when Gear Down, Home Base WP active, or low altitude close to runway/carrier
  const showIls = state.gearDown || state.waypointIdx === 1 || (dist < 3200 && state.z < 550);
  if (!showIls) return;

  const { vw } = cam;
  const realistic = state.mission.config.landingMode === 2;
  const maxHdgErr = realistic ? (22 * Math.PI) / 180 : (35 * Math.PI) / 180;
  const hdgErr = computeRunwayHeadingError(state.heading, rw, realistic);
  const hdgOk = hdgErr <= maxHdgErr;

  // All runways/carriers in w0-w4 are North-South: cross-track error is dx (East/West of centerline)
  const dx = wrappedDelta(state.x, rw.x);
  const dy = wrappedDelta(rw.y, state.y); // positive if runway is North of player
  const headingNorth = Math.abs(shortestAngleDiff(0, state.heading)) <= Math.PI * 0.5;
  // Localizer needle deflects toward centerline (+ = fly right, - = fly left)
  const locSign = headingNorth ? -1 : 1;
  const locNorm = Math.max(-1, Math.min(1, (dx * locSign) / 650));

  // Ideal 4.5° glideslope Z relative to longitudinal distance along runway axis
  const idealZ = GROUND_Z + Math.max(0, Math.abs(dy) - rw.half_y) * 0.11;
  const gsNorm = Math.max(-1, Math.min(1, (idealZ - state.z) / 180)); // + = climb/glideslope above, - = descend

  const boxX = vw - 66 * scale;
  const boxY = 61 * scale;
  const boxW = 62 * scale;
  const boxH = 29 * scale;
  ctx.fillStyle = 'rgba(0,0,0,0.58)';
  ctx.fillRect(boxX, boxY, boxW, boxH);
  ctx.strokeStyle = hdgOk && state.gearDown ? C64_PALETTE[13] : C64_PALETTE[7];
  ctx.lineWidth = Math.max(1, scale * 0.7);
  ctx.strokeRect(boxX, boxY, boxW, boxH);

  // Header: ILS CVN 360 or ILS RWY N/S
  drawC64Text(
    ctx,
    assets.c64Charset,
    rw.is_carrier ? 'ILS CVN 360°' : 'ILS RWY N/S',
    boxX + 3 * scale,
    boxY + 2 * scale,
    C64_PALETTE[3],
    scale * 0.56,
    scale * 0.56,
    'left'
  );

  // Localizer & Glideslope crosshair box on right half of ILS panel
  const gx = boxX + 47 * scale;
  const gy = boxY + 17 * scale;
  const gr = 9 * scale;
  ctx.strokeStyle = C64_PALETTE[11];
  ctx.strokeRect(gx - gr, gy - gr, gr * 2, gr * 2);
  // Center target dot
  ctx.fillStyle = C64_PALETTE[1];
  ctx.fillRect(gx - 0.8 * scale, gy - 0.8 * scale, 1.6 * scale, 1.6 * scale);
  // Vertical Localizer needle
  const locX = gx + locNorm * (gr - 1.5 * scale);
  ctx.strokeStyle = Math.abs(locNorm) < 0.25 ? C64_PALETTE[13] : C64_PALETTE[7];
  ctx.beginPath();
  ctx.moveTo(locX, gy - gr + scale);
  ctx.lineTo(locX, gy + gr - scale);
  ctx.stroke();
  // Horizontal Glideslope needle
  const gsY = gy - gsNorm * (gr - 1.5 * scale);
  ctx.strokeStyle = Math.abs(gsNorm) < 0.25 ? C64_PALETTE[13] : C64_PALETTE[7];
  ctx.beginPath();
  ctx.moveTo(gx - gr + scale, gsY);
  ctx.lineTo(gx + gr - scale, gsY);
  ctx.stroke();

  // Status lines on left half of ILS panel
  const distNm = (dist / 650).toFixed(1);
  drawC64Text(
    ctx,
    assets.c64Charset,
    `${distNm}NM`,
    boxX + 3 * scale,
    boxY + 9.5 * scale,
    C64_PALETTE[1],
    scale * 0.54,
    scale * 0.54,
    'left'
  );
  drawC64Text(
    ctx,
    assets.c64Charset,
    hdgOk ? 'HDG OK' : 'ALIGN!',
    boxX + 3 * scale,
    boxY + 16 * scale,
    hdgOk ? C64_PALETTE[13] : C64_PALETTE[10],
    scale * 0.54,
    scale * 0.54,
    'left'
  );
  drawC64Text(
    ctx,
    assets.c64Charset,
    state.gearDown ? 'GEAR DN' : 'GEAR!',
    boxX + 3 * scale,
    boxY + 22.5 * scale,
    state.gearDown ? C64_PALETTE[13] : C64_PALETTE[10],
    scale * 0.54,
    scale * 0.54,
    'left'
  );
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

  // Unguided Bombing CCIP Pipper, Recon Camera Cue & ILS Approach Guidance
  drawBombingCcipAndCameraCue(ctx, assets, state, cam, scale);
  drawIlsApproachHud(ctx, assets, state, cam, scale);

  // Top Heading Compass Tape
  const hdgDeg = Math.round((state.heading * 180) / Math.PI) % 360;
  const hdgStr = String(hdgDeg === 0 ? 360 : hdgDeg).padStart(3, '0');
  ctx.fillStyle = 'rgba(0,0,0,0.52)';
  ctx.fillRect(cx - 52 * scale, 2 * scale, 104 * scale, 10.5 * scale);

  // Waypoint bearing bug on compass tape
  const wpBrg = wrapAngle(
    Math.atan2(wrappedDelta(state.waypointX, state.x), wrappedDelta(state.waypointY, state.y))
  );
  const wpErr = shortestAngleDiff(wpBrg, state.heading);
  const bugX = cx + Math.max(-46, Math.min(46, (wpErr / (Math.PI / 3)) * 46)) * scale;
  ctx.fillStyle = C64_PALETTE[7];
  ctx.beginPath();
  ctx.moveTo(bugX, 11.5 * scale);
  ctx.lineTo(bugX - 3 * scale, 15 * scale);
  ctx.lineTo(bugX + 3 * scale, 15 * scale);
  ctx.closePath();
  ctx.fill();

  drawC64Text(
    ctx,
    assets.c64Charset,
    `HDG ${hdgStr}° W${state.waypointIdx + 1}`,
    cx,
    4 * scale,
    hudColor,
    scale * 0.78,
    scale * 0.78,
    'center'
  );

  // Left HUD Readout: Airspeed (kts), Throttle / Afterburner, Selected Bay Weapon
  const knots = Math.round(state.airspeed * 10);
  const altFt = altitudeFeet(state.z);
  const thrPct = state.engineRunning ? Math.round((Math.min(32, state.engineState) / 32) * 100) : 0;
  const abStage = state.engineRunning && state.engineState >= 32.5 ? Math.min(3, Math.ceil(state.engineState - 32)) : 0;

  ctx.fillStyle = 'rgba(0,0,0,0.52)';
  ctx.fillRect(4 * scale, 30 * scale, 64 * scale, 27 * scale);
  drawC64Text(
    ctx,
    assets.c64Charset,
    `SPD ${String(knots).padStart(3, '0')}`,
    7 * scale,
    33 * scale,
    state.stallWarning ? warnColor : hudColor,
    scale * 0.72,
    scale * 0.72,
    'left'
  );
  drawC64Text(
    ctx,
    assets.c64Charset,
    !state.engineRunning ? 'ENG  OFF' : abStage > 0 ? `AB  STG${abStage}` : `THR ${String(thrPct).padStart(3, ' ')}%`,
    7 * scale,
    41 * scale,
    !state.engineRunning ? warnColor : abStage > 0 ? C64_PALETTE[7] : hudColor,
    scale * 0.72,
    scale * 0.72,
    'left'
  );
  const activeBay = state.bays[state.activeBay];
  const wName = activeBay && activeBay.weaponId >= 0 ? assets.weapons[activeBay.weaponId]?.hud_name ?? 'EMPTY' : 'EMPTY';
  drawC64Text(
    ctx,
    assets.c64Charset,
    `${wName.slice(0, 8)}:${activeBay?.ammo ?? 0}`,
    7 * scale,
    49 * scale,
    C64_PALETTE[3],
    scale * 0.68,
    scale * 0.68,
    'left'
  );

  // Right HUD Readout: Altitude (ft), Waypoint Range & Status
  const wpDistNm = (
    Math.hypot(wrappedDelta(state.waypointX, state.x), wrappedDelta(state.waypointY, state.y)) / 650
  ).toFixed(1);
  ctx.fillStyle = 'rgba(0,0,0,0.52)';
  ctx.fillRect(vw - 68 * scale, 30 * scale, 64 * scale, 27 * scale);
  drawC64Text(
    ctx,
    assets.c64Charset,
    `ALT ${String(altFt).padStart(5, ' ')}`,
    vw - 7 * scale,
    33 * scale,
    state.lowAltWarning ? warnColor : hudColor,
    scale * 0.72,
    scale * 0.72,
    'right'
  );
  drawC64Text(
    ctx,
    assets.c64Charset,
    `W${state.waypointIdx + 1} ${wpDistNm}NM`,
    vw - 7 * scale,
    41 * scale,
    C64_PALETTE[7],
    scale * 0.72,
    scale * 0.72,
    'right'
  );
  drawC64Text(
    ctx,
    assets.c64Charset,
    state.autopilot ? 'AUTO-PLT' : state.inFriendlyAirspace ? 'FRIENDLY' : 'HOSTILE',
    vw - 7 * scale,
    49 * scale,
    state.autopilot ? C64_PALETTE[3] : state.inFriendlyAirspace ? hudColor : warnColor,
    scale * 0.72,
    scale * 0.72,
    'right'
  );

  // Critical Warnings (nested blink checks prevent lower-priority warnings strobing during blink off-phase!)
  if (state.incomingMissileWarning) {
    if (Math.floor(state.uiClockSec * 7) % 2 === 0) {
      drawC64Text(
        ctx,
        assets.c64Charset,
        '!! MISSILE INBOUND - ECM/IRJ/DECOY !!',
        cx,
        25 * scale,
        warnColor,
        scale * 0.68,
        scale * 0.68,
        'center'
      );
    }
  } else if (state.stallWarning) {
    drawC64Text(
      ctx,
      assets.c64Charset,
      'STALL WARNING - ADD THROTTLE!',
      cx,
      25 * scale,
      warnColor,
      scale * 0.68,
      scale * 0.68,
      'center'
    );
  } else if (state.lowAltWarning) {
    drawC64Text(
      ctx,
      assets.c64Charset,
      'PULL UP! LOW ALTITUDE',
      cx,
      25 * scale,
      warnColor,
      scale * 0.68,
      scale * 0.68,
      'center'
    );
  } else if (state.timeCompression === 4) {
    drawC64Text(
      ctx,
      assets.c64Charset,
      'TIME COMPRESSION 4X',
      cx,
      25 * scale,
      C64_PALETTE[7],
      scale * 0.68,
      scale * 0.68,
      'center'
    );
  }

  // Bottom Viewport Status Banner
  if (state.hudMessageTimer > 0 && state.hudMessage) {
    ctx.fillStyle = 'rgba(0,0,0,0.74)';
    ctx.fillRect(4 * scale, vh - 12 * scale, vw - 8 * scale, 10 * scale);
    drawC64Text(
      ctx,
      assets.c64Charset,
      state.hudMessage.slice(0, 56),
      cx,
      vh - 10 * scale,
      C64_PALETTE[7],
      scale * 0.68,
      scale * 0.68,
      'center'
    );
  }
}
