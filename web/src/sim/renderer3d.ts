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
import { airReleaseCue, findGroundTargetBySlot, groundReleaseCue, getWeaponRangeSpec, reconCameraConditions, wrappedDelta } from './combatAndStealth';
import {
  GROUND_Z,
  SPEED_TO_WORLD_UNITS,
  altitudeFeet,
  computeDynamicStallSpeed,
  computeRunwayHeadingError,
  shortestAngleDiff,
  worldToTileCell,
  wrapAngle,
  wrapWorldCoord,
} from './flightPhysics';
import type { FlightSimState } from './simState';

import { mountainFanTriangles, type SolidScene } from './solidScene';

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

// Sleek 3D F-19 Stealth Fighter player mesh for F5 Chase camera (delta-wing + twin canted fins)
const PLAYER_F19_MESH = {
  vertices: [
    [0, 26, 0],     // 0: nose tip
    [0, 8, 5],      // 1: canopy peak
    [-5, 4, 1],     // 2: left intake/fuselage
    [5, 4, 1],      // 3: right intake/fuselage
    [-20, -14, 0],  // 4: left wingtip
    [20, -14, 0],   // 5: right wingtip
    [-6, -16, 0],   // 6: left tail root
    [6, -16, 0],    // 7: right tail root
    [-8, -18, 9],   // 8: left canted fin tip
    [8, -18, 9],    // 9: right canted fin tip
    [0, -16, -2],   // 10: belly/exhaust center
  ] as [number, number, number][],
  edges: [
    [0, 1], [0, 2], [0, 3], [1, 2], [1, 3], [1, 6], [1, 7],
    [2, 4], [3, 5], [4, 6], [5, 7], [6, 7],
    [6, 8], [7, 9], [2, 8], [3, 9], [0, 10], [6, 10], [7, 10],
  ] as [number, number][],
};

// Explicit closed triangle faces for PLAYER_F19_MESH so WebGL solid shading renders wings, fins, flanks & belly
const PLAYER_F19_FACES: number[][] = [
  // Nose & canopy
  [0, 2, 1], [0, 1, 3],
  // Upper fuselage flanks & rear deck
  [1, 2, 6], [1, 7, 3], [1, 6, 7],
  // Delta wings
  [2, 4, 6], [3, 7, 5],
  // Canted twin vertical fins
  [2, 6, 8], [3, 9, 7],
  // Belly & exhaust cone
  [0, 10, 2], [0, 3, 10], [2, 10, 6], [3, 7, 10], [6, 10, 7],
];

function buildLookAtBasis(fromX: number, fromY: number, fromZ: number, toX: number, toY: number, toZ: number) {
  const dx = wrappedDelta(toX, fromX);
  const dy = wrappedDelta(toY, fromY);
  const dz = toZ - fromZ;
  const rawLen = Math.hypot(dx, dy, dz);
  const forward: Vec3 = rawLen < 1e-3
    ? { x: 0, y: 1, z: 0 }
    : { x: dx / rawLen, y: dy / rawLen, z: dz / rawLen };
  const worldUp: Vec3 = Math.abs(forward.z) > 0.96 ? { x: 0, y: 1, z: 0 } : { x: 0, y: 0, z: 1 };
  const rx = forward.y * worldUp.z - forward.z * worldUp.y;
  const ry = forward.z * worldUp.x - forward.x * worldUp.z;
  const rz = forward.x * worldUp.y - forward.y * worldUp.x;
  const rLen = Math.max(1e-3, Math.hypot(rx, ry, rz));
  const right: Vec3 = { x: rx / rLen, y: ry / rLen, z: rz / rLen };
  const up: Vec3 = {
    x: right.y * forward.z - right.z * forward.y,
    y: right.z * forward.x - right.x * forward.z,
    z: right.x * forward.y - right.y * forward.x,
  };
  return { right, forward, up };
}

function buildCameraBasis(state: FlightSimState, vw: number, vh: number): CameraBasis {
  const body = buildOrientationBasis(state.heading, state.pitch, state.roll);
  let pos: Vec3 = { x: state.x, y: state.y, z: state.z + 6 };
  let right = body.right;
  let forward = body.forward;
  let up = body.up;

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
  } else if (state.cameraView === 'chase') {
    // F5 Chase Camera: trailing 95 units behind and 22 units above the F-19
    pos = {
      x: wrapWorldCoord(state.x - body.forward.x * 95 + body.up.x * 22),
      y: wrapWorldCoord(state.y - body.forward.y * 95 + body.up.y * 22),
      z: Math.max(GROUND_Z + 8, state.z - body.forward.z * 95 + body.up.z * 22),
    };
    const look = buildLookAtBasis(pos.x, pos.y, pos.z, state.x, state.y, state.z + 4);
    right = look.right;
    forward = look.forward;
    up = look.up;
  } else if (state.cameraView === 'target') {
    // F6 Target Camera: looks from F-19 straight toward locked air/ground target (or primary)
    let tx = state.mission.primaryX;
    let ty = state.mission.primaryY;
    let tz = GROUND_Z + 12;
    if (state.lockedTargetKind === 'air' && state.lockedEnemyId !== null) {
      const e = state.enemies.find((en) => en.id === state.lockedEnemyId && en.active);
      if (e) { tx = e.x; ty = e.y; tz = e.z; }
    } else {
      const gt = findGroundTargetBySlot(state, state.lockedGroundSlot);
      if (gt && gt.alive) { tx = gt.x; ty = gt.y; }
    }
    const look = buildLookAtBasis(pos.x, pos.y, pos.z, tx, ty, tz);
    right = look.right;
    forward = look.forward;
    up = look.up;
  } else if (state.cameraView === 'weapon') {
    // F7 Ordnance Camera: tracks active player missile or bomb; falls back to chase cam when none in flight
    const ord = [...state.projectiles].reverse().find((p) => p.kind === 'player_missile' || p.kind === 'player_bomb');
    if (ord) {
      const spd = Math.max(1, Math.hypot(ord.vx, ord.vy, ord.vz));
      pos = {
        x: wrapWorldCoord(ord.x - (ord.vx / spd) * 48),
        y: wrapWorldCoord(ord.y - (ord.vy / spd) * 48),
        z: Math.max(GROUND_Z + 6, ord.z - (ord.vz / spd) * 48 + 10),
      };
      const look = buildLookAtBasis(pos.x, pos.y, pos.z, ord.x + ord.vx * 0.25, ord.y + ord.vy * 0.25, Math.max(GROUND_Z, ord.z + ord.vz * 0.25));
      right = look.right;
      forward = look.forward;
      up = look.up;
    } else {
      pos = {
        x: wrapWorldCoord(state.x - body.forward.x * 95 + body.up.x * 22),
        y: wrapWorldCoord(state.y - body.forward.y * 95 + body.up.y * 22),
        z: Math.max(GROUND_Z + 8, state.z - body.forward.z * 95 + body.up.z * 22),
      };
      const look = buildLookAtBasis(pos.x, pos.y, pos.z, state.x, state.y, state.z + 4);
      right = look.right;
      forward = look.forward;
      up = look.up;
    }
  }

  return {
    pos,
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
  if (p.z < 3.5) return null;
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
  // Strictly greater than projectCam's 3.5 guard so clipped runway/carrier rails NEVER drop!
  const near = 4;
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

/** Draw a decoded 24x21 `lh` sprite at an exact top-left box coordinate (for stitched multi-sprite pairs). */
function drawLhSpriteBox(
  ctx: CanvasRenderingContext2D,
  assets: GameAssets,
  spriteIdx: number,
  topLeftX: number,
  topLeftY: number,
  color: string,
  pixelScale: number
): void {
  const rows = assets.lhSprites.sprites[spriteIdx];
  if (!rows) return;
  const ox = Math.round(topLeftX);
  const oy = Math.round(topLeftY);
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
  const [centX, centY] = assets.lhCentroids[spriteIdx] ?? [12, 10.5];
  drawLhSpriteBox(
    ctx,
    assets,
    spriteIdx,
    centerX - centX * pixelScale,
    centerY - centY * pixelScale,
    color,
    pixelScale
  );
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
    const explicitFaces = objDef.mountain_faces
      ? chosenLod === objDef.lods[0]
        ? objDef.mountain_faces
        : mountainFanTriangles(chosenLod)
      : undefined;
    solid.mesh(chosenLod, camVerts, color, explicitFaces);
    const ptColor = isNight ? C64_PALETTE[7] : color;
    for (const i of chosenLod.points) solid.point(camVerts[i], ptColor);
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

  // Authentic C64 hit/crash/buffeting/rough-ground vertical viewport shake (`sb.asm:$8782-$87B3`)
  // Clear viewport before translating so exposed top/bottom strips never smear stale pixels from prior frames!
  if (state.screenShakeTimer > 0) {
    const amp = state.screenShakeMag * scale * Math.min(1, state.screenShakeTimer * 2.5);
    const dyShake = Math.round(Math.sin(state.uiClockSec * 95) * amp);
    if (dyShake !== 0) {
      ctx.fillStyle = '#000000';
      ctx.fillRect(0, 0, vw, vh);
      ctx.translate(0, dyShake);
    }
  }

  const region = state.mission.config.region;
  const isNight = state.mission.isNight;
  const pal = resolveTheaterPalette(assets.palettes[region], region, isNight);
  const cam = buildCameraBasis(state, vw, vh);
  const activeSolid = solid?.begin(vw, vh, cam.focal, scale) ? solid : undefined;

  // Keep base horizon backdrop fixed to the theater's dominant surface (North Cape is >50% ocean;
  // Libya / Persian Gulf / Central Europe are majority land) so crossing a coast NEVER flashes the horizon!
  // Center tile collection on cam.pos so F7 Ordnance Camera renders terrain/targets around the missile.
  const { col: pCol, row: pRow } = worldToTileCell(cam.pos.x, cam.pos.y);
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
  const tileHalf = activeSolid ? 1024 : 1026; // +2 overlap in 2D avoids hairline cracks; exact 1024 in WebGL avoids coastline overlap
  const groundDz = -cam.pos.z;
  for (const t of visibleTiles) {
    const tileDef = state.theater.tiles[t.tid];
    if (!tileDef) continue;
    const tileIsWater = tileDef.is_water_or_crash;
    if (!activeSolid && tileIsWater === baseIsWater) continue;

    const corners = [
      deltaToCam(cam, t.dx - tileHalf, t.dy - tileHalf, groundDz),
      deltaToCam(cam, t.dx + tileHalf, t.dy - tileHalf, groundDz),
      deltaToCam(cam, t.dx + tileHalf, t.dy + tileHalf, groundDz),
      deltaToCam(cam, t.dx - tileHalf, t.dy + tileHalf, groundDz),
    ];
    if (activeSolid) { activeSolid.ground(corners, tileIsWater ? pal.water : pal.ground); continue; }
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
  const altitudeBand = Math.min(15, Math.max(0, Math.floor(cam.pos.z / 256)));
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
      for (let pIdx = 0; pIdx < placements.length; pIdx++) {
        const pl = placements[pIdx];
        const isAlive = pIdx < 5
          ? (maskShift & 0x80) !== 0
          : !state.destroyedExtraPlacements?.has(`${t.row},${t.col},${pIdx}`);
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

        drawWorldObject(ctx, cam, objDef, odx, ody, oz, pal.draw, isNight, scale, maxDist, c64Thresholds, activeSolid);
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

      const enemyColor = isNight ? C64_PALETTE[15] : C64_PALETTE[1];
      if (activeSolid) {
        // Transform fixed world sun direction [0.35, 0.4, 0.85] into enemy local frame
        const sunLocal: [number, number, number] = [
          0.35 * eb.right.x + 0.4 * eb.right.y + 0.85 * eb.right.z,
          0.35 * eb.forward.x + 0.4 * eb.forward.y + 0.85 * eb.forward.z,
          0.35 * eb.up.x + 0.4 * eb.up.y + 0.85 * eb.up.z,
        ];
        activeSolid.mesh(lod, camVerts, enemyColor, undefined, sunLocal);
      } else {
        ctx.strokeStyle = enemyColor;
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
    } else if (activeSolid) {
      activeSolid.point(centerCam, isNight ? C64_PALETTE[15] : C64_PALETTE[1]);
    } else {
      const sp = projectCam(cam, centerCam);
      if (sp) {
        ctx.fillStyle = isNight ? C64_PALETTE[15] : C64_PALETTE[1];
        ctx.fillRect(sp.sx - scale, sp.sy - scale, scale * 2.2, scale * 2.2);
      }
    }
  }

  // 3b. Render Player F-19 3D Mesh in External Chase / Weapon-fallback Camera (F5/F7)
  if (state.cameraView === 'chase' || state.cameraView === 'weapon') {
    const pdx = wrappedDelta(state.x, cam.pos.x);
    const pdy = wrappedDelta(state.y, cam.pos.y);
    const pdz = state.z - cam.pos.z;
    const pCenter = deltaToCam(cam, pdx, pdy, pdz);
    if (pCenter.z > 14 && pCenter.z < 5000) {
      const pb = buildOrientationBasis(state.heading, state.pitch, state.roll);
      const camVerts = PLAYER_F19_MESH.vertices.map(([lx, ly, lz]) =>
        deltaToCam(
          cam,
          pdx + pb.right.x * lx + pb.forward.x * ly + pb.up.x * lz,
          pdy + pb.right.y * lx + pb.forward.y * ly + pb.up.y * lz,
          pdz + pb.right.z * lx + pb.forward.z * ly + pb.up.z * lz
        )
      );
      const f19Color = isNight ? C64_PALETTE[11] : C64_PALETTE[12];
      if (activeSolid) {
        const sunLocal: [number, number, number] = [
          0.35 * pb.right.x + 0.4 * pb.right.y + 0.85 * pb.right.z,
          0.35 * pb.forward.x + 0.4 * pb.forward.y + 0.85 * pb.forward.z,
          0.35 * pb.up.x + 0.4 * pb.up.y + 0.85 * pb.up.z,
        ];
        activeSolid.mesh(PLAYER_F19_MESH, camVerts, f19Color, PLAYER_F19_FACES, sunLocal);
      } else {
        ctx.strokeStyle = C64_PALETTE[3];
        ctx.lineWidth = Math.max(1.2, scale * 0.9);
        ctx.beginPath();
        for (const [i0, i1] of PLAYER_F19_MESH.edges) {
          const seg = clipAndProjectSegment(cam, camVerts[i0], camVerts[i1]);
          if (!seg) continue;
          ctx.moveTo(seg[0].sx, seg[0].sy);
          ctx.lineTo(seg[1].sx, seg[1].sy);
        }
        ctx.stroke();
      }
    }
  }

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

  if (activeSolid) {
    const clipToNear = (a: Vec3, b: Vec3, nearZ = 8.2): [Vec3, Vec3] | null => {
      if (a.z <= nearZ && b.z <= nearZ) return null;
      let p0 = a;
      let p1 = b;
      if (p0.z <= nearZ) {
        const t = (nearZ - p0.z) / (p1.z - p0.z);
        p0 = { x: p0.x + (p1.x - p0.x) * t, y: p0.y + (p1.y - p0.y) * t, z: nearZ };
      } else if (p1.z <= nearZ) {
        const t = (nearZ - p1.z) / (p0.z - p1.z);
        p1 = { x: p1.x + (p0.x - p1.x) * t, y: p1.y + (p0.y - p1.y) * t, z: nearZ };
      }
      return [p0, p1];
    };
    // Submit smoke trails and 3D tracers into WebGL so mountains depth-occlude them cleanly!
    for (const { p, pdx, pdy, pdz, c: pc } of sortedProj) {
      if (p.smoke?.length) {
        let prev = pc;
        for (let i = p.smoke.length - 1; i >= 0; i--) {
          const sample = p.smoke[i];
          const pt = worldToCam(cam, sample.x, sample.y, sample.z);
          const seg = clipToNear(prev, pt);
          if (seg) {
            activeSolid.line(seg[0], seg[1], C64_PALETTE[15], 0.35 + 0.65 * (i + 1) / p.smoke.length);
          }
          prev = pt;
        }
      }
      if (p.kind === 'player_cannon' || p.kind === 'enemy_cannon') {
        const tailCam = deltaToCam(cam, pdx - p.vx * 0.045, pdy - p.vy * 0.045, pdz - p.vz * 0.045);
        const seg = clipToNear(tailCam, pc);
        if (seg) {
          activeSolid.line(seg[0], seg[1], p.kind === 'enemy_cannon' ? C64_PALETTE[10] : C64_PALETTE[7]);
        }
      } else if (pc.z > 8) {
        const isEnemy = p.kind === 'enemy_sam' || p.kind === 'enemy_aam';
        activeSolid.point(pc, isEnemy ? C64_PALETTE[10] : C64_PALETTE[7]);
      }
    }
    activeSolid.composite(ctx);
  }

  for (const { p, pdx, pdy, pdz, c: pc } of sortedProj) {
    if (activeSolid) continue;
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
    // Authentic C64 distance-bucketed missile plume sprites (`mr.asm:$F956`: lh[27..31] player, lh[54..58] enemy)
    const isEnemy = p.kind === 'enemy_sam' || p.kind === 'enemy_aam';
    if (p.kind === 'player_bomb') {
      const r = Math.max(1.5, scale * Math.min(3.0, 420 / Math.max(120, pc.z)));
      ctx.fillStyle = C64_PALETTE[7];
      ctx.beginPath();
      ctx.arc(sp.sx, sp.sy, r, 0, Math.PI * 2);
      ctx.fill();
    } else {
      const distBucket = Math.min(4, Math.floor(pc.z / 750));
      const sprIdx = (isEnemy ? 54 : 27) + distBucket;
      const flicker = Math.floor(state.uiClockSec * 24) % 2 === 0;
      const col = isEnemy
        ? flicker ? C64_PALETTE[10] : C64_PALETTE[8]
        : flicker ? C64_PALETTE[7] : C64_PALETTE[1];
      drawLhSprite(ctx, assets, sprIdx, sp.sx, sp.sy, col, Math.max(0.65, scale * 0.8));
    }
  }

  // 5. Render Explosions / Flak / Chaff / Flares using exact C64 `lh` sprite banks!
  const sortedFx = state.effects
    .map((fx) => ({ fx, c: worldToCam(cam, fx.x, fx.y, fx.z) }))
    .filter((item) => item.c.z > 12 && item.c.z < 8500)
    .sort((a, b) => b.c.z - a.c.z);

  for (const { fx, c: fc } of sortedFx) {
    const sp = projectCam(cam, fc);
    if (!sp) continue;
    const frac = Math.min(0.99, fx.age / fx.duration);
    const frame = Math.min(6, Math.floor(frac * 7));
    const flicker = Math.floor(state.uiClockSec * 30) % 2 === 0;
    const col =
      fx.kind === 'chaff'
        ? C64_PALETTE[15]
        : fx.kind === 'flare'
          ? C64_PALETTE[7]
          : frac < 0.35
            ? flicker ? C64_PALETTE[1] : C64_PALETTE[7]
            : flicker ? C64_PALETTE[8] : C64_PALETTE[10];
    const sz = Math.max(0.65, scale * Math.min(1.6, 950 / Math.max(220, fc.z)));
    if (fx.kind === 'explosion' && fc.z < 2400) {
      // Authentic C64 48x21 two-sprite stitched explosion: lh[33..39] left + lh[40..46] right (`sb.asm:$8964`)
      // Use exact fixed 24x21 sprite-box offsets so the two halves stitch seamlessly without drifting or overlapping.
      const leftIdx = 33 + frame;
      const rightIdx = 40 + frame;
      const topY = sp.sy - 10.5 * sz;
      drawLhSpriteBox(ctx, assets, leftIdx, sp.sx - 24 * sz, topY, col, sz);
      drawLhSpriteBox(ctx, assets, rightIdx, sp.sx, topY, col, sz);
    } else {
      // Distant air explosions & flak/chaff/flare bursts: lh[47..53] (`sb.asm:$98CA`)
      drawLhSprite(ctx, assets, 47 + frame, sp.sx, sp.sy, col, sz);
    }
  }

  // 5b. Authentic C64 2-sprite under-nose missile launch plume (`sb.asm:$8A38`: lh[7..16] top + lh[17..26] bottom)
  if (state.cameraView === 'front' && state.launchPlumeTimer > 0) {
    const pFrac = 1 - Math.min(1, state.launchPlumeTimer / 0.52);
    const pFrame = Math.min(9, Math.floor(pFrac * 10));
    const pCol = pFrame < 4 ? C64_PALETTE[7] : C64_PALETTE[8];
    const plScale = scale * 0.95;
    const leftX = vw * 0.5 - 12 * plScale;
    const topY = vh - 42 * plScale;
    drawLhSpriteBox(ctx, assets, 7 + pFrame, leftX, topY, pCol, plScale);
    drawLhSpriteBox(ctx, assets, 17 + pFrame, leftX, topY + 21 * plScale, pCol, plScale);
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

  // Authentic C64 hit/crash border flash strobe (`sb.asm:$8782`, `D_8510`: red/orange/yellow)
  if (state.borderFlashTimer > 0) {
    const strobeCols = [C64_PALETTE[2], C64_PALETTE[8], C64_PALETTE[7], C64_PALETTE[10]];
    const bCol = strobeCols[Math.floor(state.uiClockSec * 28) % strobeCols.length];
    ctx.strokeStyle = bCol;
    ctx.lineWidth = Math.max(2, 3 * scale);
    ctx.strokeRect(1.5 * scale, 1.5 * scale, vw - 3 * scale, vh - 3 * scale);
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
  if (state.onGround || state.weaponsSafe || state.selectedWeaponType === 'gun') return;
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
    if (state.weaponReleasedTimer <= 0) {
      drawHudShadowText(ctx, assets, ccipStatus, cx, 16 * scale, pipperColor, scale * 0.62, 'center');
    }
    return;
  }

  // 2. Recon Camera Alignment Cue + Persistent C64 FILM / TARG Counters (`sb.asm:$BA68-$BAC2`)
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

    // Persistent C64 top-row FILM:XXX and TARG:XXX counters (`sb.asm:$BA7B-$BAC2`)
    const filmStr = `FILM:${String(state.cameraFilm).padStart(3, '0')}`;
    const targStr = `TARG:${String(state.reconTargetFilm).padStart(3, '0')}`;
    drawHudShadowText(ctx, assets, filmStr, 92 * scale, 16 * scale, C64_PALETTE[7], scale * 0.64, 'center');
    drawHudShadowText(ctx, assets, targStr, 228 * scale, 16 * scale, ready ? C64_PALETTE[13] : C64_PALETTE[3], scale * 0.64, 'center');

    const camText = state.cameraFilm === 0 ? 'CAM: OUT OF FILM' : ready
      ? 'CAM READY - HOLD SPACE'
      : !inZone
        ? 'CAM: FLY TO RECON ZONE'
        : !altOk
          ? 'CAM: ALT 12740-15290 FT'
          : 'CAM: LEVEL WINGS (<20°)';
    drawHudShadowText(ctx, assets, camText, cx, 23.5 * scale, col, scale * 0.6, 'center');
    return;
  }

  // 3. Guided Missile / Guided Bomb Exact C64 Range & Release Envelope Cue (`$F061/$F193`)
  const rangeSpec = getWeaponRangeSpec(wdef);
  if (rangeSpec) {
    const isAam = wdef.category === 'air_to_air';
    const cue = isAam ? airReleaseCue(state, wdef) : groundReleaseCue(state, wdef);
    const cueText = cue.text;
    const cueCol = cue.ready
      ? Math.floor(state.uiClockSec * 8) % 2 === 0
        ? C64_PALETTE[7]
        : C64_PALETTE[13]
      : C64_PALETTE[15];

    if (state.weaponReleasedTimer <= 0) {
      drawHudShadowText(ctx, assets, cueText, cx, 16 * scale, cueCol, scale * 0.62, 'center');
    }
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

  // Place ILS panel cleanly to the left of the right-hand scrolling altitude tape
  const boxX = vw - 103 * scale;
  const boxY = 55 * scale;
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
    rw.is_carrier ? 'OLS CVN 360°' : 'ILS RWY N/S',
    boxX + 3 * scale,
    boxY + 2 * scale,
    C64_PALETTE[3],
    scale * 0.56,
    scale * 0.56,
    'left'
  );

  // Localizer & Glideslope crosshair box on right half of ILS panel (plus Carrier Fresnel "Meatball"!)
  const gx = boxX + 47 * scale;
  const gy = boxY + 17 * scale;
  const gr = 9 * scale;
  ctx.strokeStyle = C64_PALETTE[11];
  ctx.strokeRect(gx - gr, gy - gr, gr * 2, gr * 2);
  if (rw.is_carrier) {
    // Green datum horizon lights flanking the optical landing ball
    // gsNorm < 0 when high (state.z > idealZ) -> ball ABOVE datum ("high ball"); gsNorm > 0 when low -> ball BELOW datum!
    ctx.fillStyle = C64_PALETTE[13];
    ctx.fillRect(gx - gr + scale, gy - 0.8 * scale, 4 * scale, 1.6 * scale);
    ctx.fillRect(gx + gr - 5 * scale, gy - 0.8 * scale, 4 * scale, 1.6 * scale);
    const ballY = gy + gsNorm * (gr - 2 * scale);
    ctx.fillStyle = Math.abs(gsNorm) < 0.25 ? C64_PALETTE[7] : C64_PALETTE[10];
    ctx.beginPath();
    ctx.arc(gx, ballY, 2.2 * scale, 0, Math.PI * 2);
    ctx.fill();
  } else {
    // Center target dot
    ctx.fillStyle = C64_PALETTE[1];
    ctx.fillRect(gx - 0.8 * scale, gy - 0.8 * scale, 1.6 * scale, 1.6 * scale);
  }
  // Vertical Localizer needle
  const locX = gx + locNorm * (gr - 1.5 * scale);
  ctx.strokeStyle = Math.abs(locNorm) < 0.25 ? C64_PALETTE[13] : C64_PALETTE[7];
  ctx.beginPath();
  ctx.moveTo(locX, gy - gr + scale);
  ctx.lineTo(locX, gy + gr - scale);
  ctx.stroke();
  // Horizontal Glideslope needle (land ILS only; carrier uses Fresnel OLS meatball above)
  if (!rw.is_carrier) {
    const gsY = gy - gsNorm * (gr - 1.5 * scale);
    ctx.strokeStyle = Math.abs(gsNorm) < 0.25 ? C64_PALETTE[13] : C64_PALETTE[7];
    ctx.beginPath();
    ctx.moveTo(gx - gr + scale, gsY);
    ctx.lineTo(gx + gr - scale, gsY);
    ctx.stroke();
  }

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

function drawHudShadowText(
  ctx: CanvasRenderingContext2D,
  assets: GameAssets,
  text: string,
  x: number,
  y: number,
  color: string,
  size: number,
  align: 'left' | 'center' | 'right' = 'left'
): void {
  const off = Math.max(0.75, size * 0.9);
  drawC64Text(ctx, assets.c64Charset, text, x + off, y + off, '#000000', size, size, align);
  drawC64Text(ctx, assets.c64Charset, text, x, y, color, size, size, align);
}

/**
 * Selects the authentic C64 `lh` HUD reticle sprite index (`sb.asm:$8CC6` / `$EB85 = [0..6]`):
 *  - `6`: 20mm M61 Vulcan cannon gunsight circle with 4 outer ticks
 *  - `3`: A/A locked-on pipper circle (`SHOOT!`)
 *  - `2`: A/A acquisition search circle
 *  - `5`: A/G precision crosshair box with 4 outer ticks
 *  - `4`: none / hidden (camera framing brackets or empty bay)
 */
export function selectHudReticleSprite(state: FlightSimState, assets: GameAssets): number {
  if (state.selectedWeaponType === 'gun') return 6;
  const bay = state.bays[state.activeBay];
  const wdef = bay && bay.weaponId >= 0 ? assets.weapons[bay.weaponId] : undefined;
  if (!wdef) return 6;
  if (wdef.category === 'camera' || wdef.category === 'fuel_tank') return 4;
  if (wdef.category === 'air_to_air') {
    return airReleaseCue(state, wdef).ready ? 3 : 2;
  }
  return 5;
}

/**
 * Projects a world target into the front HUD window `[42..278, 16..86]` with authentic C64
 * edge clamping (`CLAMP_HUD_TARGET_BOX_X`, `sb.asm:$9774`) when the target is outside the FOV.
 */
export function projectHudTargetClamped(
  cam: CameraBasis,
  wx: number,
  wy: number,
  wz: number,
  scale: number
): { sx: number; sy: number; clamped: boolean; dirX: number; dirY: number; rangeNm: number } {
  const c = worldToCam(cam, wx, wy, wz);
  const rangeNm = Math.hypot(c.x, c.y, c.z) / 650;
  const minX = 43 * scale;
  const maxX = cam.vw - 43 * scale;
  const minY = 17 * scale;
  const maxY = cam.vh - 18 * scale;

  if (c.z > 16) {
    const sp = projectCam(cam, c);
    if (sp && sp.sx >= minX && sp.sx <= maxX && sp.sy >= minY && sp.sy <= maxY) {
      return { sx: sp.sx, sy: sp.sy, clamped: false, dirX: 0, dirY: 0, rangeNm };
    }
  }

  // Clamp along screen-space direction from boresight center (handles targets behind camera too)
  let dx = c.x;
  let dy = -c.y; // +y camera is up -> -y screen
  if (c.z <= 16 && Math.hypot(dx, dy) < 1) {
    dx = 1;
    dy = 0;
  }
  const halfW = (maxX - minX) * 0.5;
  const halfH = (maxY - minY) * 0.5;
  const boxCx = (minX + maxX) * 0.5;
  const boxCy = (minY + maxY) * 0.5;
  const len = Math.max(1e-4, Math.hypot(dx, dy));
  const ux = dx / len;
  const uy = dy / len;
  const tX = Math.abs(ux) > 1e-4 ? halfW / Math.abs(ux) : 1e9;
  const tY = Math.abs(uy) > 1e-4 ? halfH / Math.abs(uy) : 1e9;
  const t = Math.min(tX, tY);
  return {
    sx: Math.max(minX, Math.min(maxX, boxCx + ux * t)),
    sy: Math.max(minY, Math.min(maxY, boxCy + uy * t)),
    clamped: true,
    dirX: ux,
    dirY: uy,
    rangeNm,
  };
}

/** Top horizontal scrolling C64 compass ribbon (`sb.asm:$BF70-$BFC2`, `LOAD_COMPASS_GLYPH` `$C141`). */
function drawCompassRibbon(
  ctx: CanvasRenderingContext2D,
  assets: GameAssets,
  state: FlightSimState,
  cx: number,
  scale: number,
  hudColor: string
): void {
  const left = 84 * scale;
  const width = 152 * scale;
  const top = 1.5 * scale;
  const pxPerDeg = 1.25 * scale;
  const hdgDeg = ((state.heading * 180) / Math.PI + 360) % 360;
  const cardinals = ['N', 'NE', 'E', 'SE', 'S', 'SW', 'W', 'NW'];

  ctx.save();
  ctx.beginPath();
  ctx.rect(left, top, width, 12.5 * scale);
  ctx.clip();

  // Horizontal baseline rule
  ctx.strokeStyle = hudColor;
  ctx.lineWidth = Math.max(1, scale * 0.75);
  ctx.beginPath();
  ctx.moveTo(left, 11 * scale);
  ctx.lineTo(left + width, 11 * scale);
  ctx.stroke();

  // Scrolling degree ticks (every 15 deg) + 8-point cardinal labels (every 45 deg)
  const startStep = Math.floor((hdgDeg - 65) / 15);
  const endStep = Math.ceil((hdgDeg + 65) / 15);
  for (let step = startStep; step <= endStep; step++) {
    const deg = step * 15;
    const x = cx + (deg - hdgDeg) * pxPerDeg;
    const normDeg = ((deg % 360) + 360) % 360;
    const isCardinal = normDeg % 45 === 0;
    const tickH = isCardinal ? 3.2 * scale : 1.8 * scale;
    ctx.strokeStyle = isCardinal ? C64_PALETTE[3] : hudColor;
    ctx.beginPath();
    ctx.moveTo(x, 11 * scale - tickH);
    ctx.lineTo(x, 11 * scale);
    ctx.stroke();
    if (isCardinal) {
      const label = cardinals[(normDeg / 45) & 7];
      drawHudShadowText(ctx, assets, label, x, 2.2 * scale, C64_PALETTE[3], scale * 0.62, 'center');
    } else if (normDeg % 30 === 0) {
      const num = String(Math.round(normDeg / 10)).padStart(2, '0');
      drawHudShadowText(ctx, assets, num, x, 3.2 * scale, hudColor, scale * 0.5, 'center');
    }
  }

  // Waypoint steering bug riding along the ribbon
  const wpBrg = wrapAngle(
    Math.atan2(wrappedDelta(state.waypointX, state.x), wrappedDelta(state.waypointY, state.y))
  );
  const wpErrDeg = (shortestAngleDiff(wpBrg, state.heading) * 180) / Math.PI;
  const bugX = cx + Math.max(-width * 0.47, Math.min(width * 0.47, wpErrDeg * pxPerDeg));
  ctx.fillStyle = C64_PALETTE[7];
  ctx.beginPath();
  ctx.moveTo(bugX, 10.6 * scale);
  ctx.lineTo(bugX - 2.6 * scale, 13.8 * scale);
  ctx.lineTo(bugX + 2.6 * scale, 13.8 * scale);
  ctx.closePath();
  ctx.fill();

  ctx.restore();

  // Fixed center lubber tick + compact digital heading readout
  ctx.strokeStyle = C64_PALETTE[7];
  ctx.lineWidth = Math.max(1, scale * 0.85);
  ctx.beginPath();
  ctx.moveTo(cx, 11 * scale);
  ctx.lineTo(cx, 14.5 * scale);
  ctx.stroke();
}

/** Left vertical scrolling C64 Airspeed Tape (`sb.asm:$BF20-$BF6F`). */
function drawAirspeedTape(
  ctx: CanvasRenderingContext2D,
  assets: GameAssets,
  state: FlightSimState,
  scale: number,
  hudColor: string,
  warnColor: string
): void {
  const knots = Math.max(0, state.airspeed * 10);
  const axisX = 34 * scale;
  const top = 18 * scale;
  const height = 62 * scale;
  const midY = top + height * 0.5;
  const pxPerKt = 0.18 * scale; // 18 px per 100 kts
  const col = state.stallWarning ? warnColor : hudColor;

  ctx.save();
  ctx.beginPath();
  ctx.rect(1 * scale, top, 36 * scale, height);
  ctx.clip();

  // Vertical tape rail
  ctx.strokeStyle = col;
  ctx.lineWidth = Math.max(1, scale * 0.75);
  ctx.beginPath();
  ctx.moveTo(axisX, top);
  ctx.lineTo(axisX, top + height);
  ctx.stroke();

  // Authentic C64 HUD dynamic Stall-Margin Bar along the left airspeed rail (`sb.asm:$BE0C-$BE2C`)
  if (!state.onGround) {
    const stallKts = computeDynamicStallSpeed(assets, state) * 10;
    const stallY = midY - (stallKts - knots) * pxPerKt;
    if (stallY < top + height) {
      const barTop = Math.max(top, stallY);
      ctx.fillStyle = state.stallWarning ? C64_PALETTE[2] : C64_PALETTE[10];
      ctx.fillRect(axisX + 0.5 * scale, barTop, 2.2 * scale, top + height - barTop);
    }
  }

  // Scrolling ticks every 50 kts, labels every 100 kts
  const minStep = Math.max(0, Math.floor((knots - 200) / 50));
  const maxStep = Math.ceil((knots + 200) / 50);
  for (let step = minStep; step <= maxStep; step++) {
    const k = step * 50;
    const y = midY - (k - knots) * pxPerKt;
    const isMajor = k % 100 === 0;
    ctx.strokeStyle = col;
    ctx.beginPath();
    ctx.moveTo(axisX - (isMajor ? 4 : 2.2) * scale, y);
    ctx.lineTo(axisX, y);
    ctx.stroke();
    if (isMajor && Math.abs(y - midY) > 6.5 * scale) {
      drawHudShadowText(
        ctx,
        assets,
        String(k).padStart(3, '0'),
        axisX - 5.5 * scale,
        y - 2.6 * scale,
        col,
        scale * 0.56,
        'right'
      );
    }
  }
  ctx.restore();

  // Fixed center index caret + crisp digital airspeed readout
  ctx.fillStyle = 'rgba(0,0,0,0.68)';
  ctx.fillRect(3 * scale, midY - 4.5 * scale, 28 * scale, 9 * scale);
  ctx.strokeStyle = col;
  ctx.lineWidth = Math.max(1, scale * 0.75);
  ctx.strokeRect(3 * scale, midY - 4.5 * scale, 28 * scale, 9 * scale);
  ctx.beginPath();
  ctx.moveTo(31 * scale, midY - 2.5 * scale);
  ctx.lineTo(35.5 * scale, midY);
  ctx.lineTo(31 * scale, midY + 2.5 * scale);
  ctx.stroke();
  drawC64Text(
    ctx,
    assets.c64Charset,
    String(Math.round(knots)).padStart(3, '0'),
    29 * scale,
    midY - 2.8 * scale,
    col,
    scale * 0.68,
    scale * 0.68,
    'right'
  );
}

/** Right vertical scrolling C64 Dual-Scale Altitude Tape (`sb.asm:$BEBB-$BF01`). */
function drawAltitudeTape(
  ctx: CanvasRenderingContext2D,
  assets: GameAssets,
  state: FlightSimState,
  vw: number,
  scale: number,
  hudColor: string,
  warnColor: string
): void {
  const altFt = Math.max(0, altitudeFeet(state.z));
  const axisX = vw - 35 * scale;
  const top = 18 * scale;
  const height = 62 * scale;
  const midY = top + height * 0.5;
  const lowScale = altFt < 2000;
  const minorStep = lowScale ? 100 : 500;
  const majorStep = lowScale ? 200 : 1000;
  const pxPerFt = (lowScale ? 0.08 : 0.016) * scale; // 16px per major tick
  const col = state.lowAltWarning ? warnColor : hudColor;

  ctx.save();
  ctx.beginPath();
  ctx.rect(axisX - 2 * scale, top, 36 * scale, height);
  ctx.clip();

  // Vertical tape rail
  ctx.strokeStyle = col;
  ctx.lineWidth = Math.max(1, scale * 0.75);
  ctx.beginPath();
  ctx.moveTo(axisX, top);
  ctx.lineTo(axisX, top + height);
  ctx.stroke();

  const spanFt = (height * 0.55) / pxPerFt;
  const minIdx = Math.max(0, Math.floor((altFt - spanFt) / minorStep));
  const maxIdx = Math.ceil((altFt + spanFt) / minorStep);
  for (let idx = minIdx; idx <= maxIdx; idx++) {
    const ft = idx * minorStep;
    const y = midY - (ft - altFt) * pxPerFt;
    const isMajor = ft % majorStep === 0;
    ctx.strokeStyle = col;
    ctx.beginPath();
    ctx.moveTo(axisX, y);
    ctx.lineTo(axisX + (isMajor ? 4 : 2.2) * scale, y);
    ctx.stroke();
    if (isMajor && Math.abs(y - midY) > 6.5 * scale) {
      const label = lowScale ? String(ft).padStart(4, ' ') : `${Math.round(ft / 1000)}K`;
      drawHudShadowText(ctx, assets, label, axisX + 5.5 * scale, y - 2.6 * scale, col, scale * 0.54, 'left');
    }
  }
  ctx.restore();

  // Fixed center index caret + crisp digital altitude readout
  ctx.fillStyle = 'rgba(0,0,0,0.68)';
  ctx.fillRect(axisX + 3.5 * scale, midY - 4.5 * scale, 30 * scale, 9 * scale);
  ctx.strokeStyle = col;
  ctx.lineWidth = Math.max(1, scale * 0.75);
  ctx.strokeRect(axisX + 3.5 * scale, midY - 4.5 * scale, 30 * scale, 9 * scale);
  ctx.beginPath();
  ctx.moveTo(axisX + 3.5 * scale, midY - 2.5 * scale);
  ctx.lineTo(axisX - 1 * scale, midY);
  ctx.lineTo(axisX + 3.5 * scale, midY + 2.5 * scale);
  ctx.stroke();
  drawC64Text(
    ctx,
    assets.c64Charset,
    String(altFt).padStart(5, ' '),
    vw - 3 * scale,
    midY - 2.8 * scale,
    col,
    scale * 0.62,
    scale * 0.62,
    'right'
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

  const activeBay = state.bays[state.activeBay];
  const activeWdef = activeBay && activeBay.weaponId >= 0 ? assets.weapons[activeBay.weaponId] : undefined;

  // 1. Locked Air / Ground Target Box + Authentic C64 Edge Clamping (`CLAMP_HUD_TARGET_BOX_X` $9774)
  //    and dedicated `RNG:XX.X` readout (`HUD_PRINT_TARGET_RANGE` $C420)
  let lockedRangeNm: number | null = null;
  const hudAirTargetId =
    state.lockedTargetKind === 'air' && state.lockedEnemyId !== null
      ? state.lockedEnemyId
      : !state.weaponsSafe && state.selectedWeaponType !== 'gun' && activeWdef?.category === 'air_to_air'
        ? airReleaseCue(state, activeWdef).targetId
        : null;

  let lockedEnemy = hudAirTargetId !== null
    ? state.enemies.find((e) => e.id === hudAirTargetId && e.active) ?? null
    : null;
  if (lockedEnemy) {
    const proj = projectHudTargetClamped(cam, lockedEnemy.x, lockedEnemy.y, lockedEnemy.z, scale);
    lockedRangeNm = proj.rangeNm;
    const aamReady = activeWdef?.category === 'air_to_air' && airReleaseCue(state, activeWdef).ready;
    // Authentic C64 target lock box morph (`sb.asm:$8CC6`, `$EB85`): lh[0] off-axis -> lh[2] in-FOV -> lh[3] locked!
    const sprIdx = proj.clamped ? 0 : aamReady ? 3 : 2;
    const boxCol = proj.clamped ? C64_PALETTE[7] : aamReady ? C64_PALETTE[7] : C64_PALETTE[10];
    drawLhSprite(ctx, assets, sprIdx, proj.sx, proj.sy, boxCol, scale * 0.8);

    // Cannon / close-in A/A lead-computing pipper (`mr.asm:$F9D8` + `sb.asm:$8AE4` lh[3] pipper & lh[59..61] sparks)
    if (!proj.clamped && (state.selectedWeaponType === 'gun' || proj.rangeNm < 1.8)) {
      const dist3d = proj.rangeNm * 650;
      const eSpd = lockedEnemy.speed * SPEED_TO_WORLD_UNITS;
      const tof = Math.min(2.0, dist3d / 620);
      const lx = wrapWorldCoord(lockedEnemy.x + Math.sin(lockedEnemy.heading) * Math.cos(lockedEnemy.pitch) * eSpd * tof);
      const ly = wrapWorldCoord(lockedEnemy.y + Math.cos(lockedEnemy.heading) * Math.cos(lockedEnemy.pitch) * eSpd * tof);
      const lz = Math.max(GROUND_Z, lockedEnemy.z + Math.sin(lockedEnemy.pitch) * eSpd * tof);
      const leadCam = worldToCam(cam, lx, ly, lz);
      if (leadCam.z > 16) {
        const lp = projectCam(cam, leadCam);
        if (lp && lp.sx >= 42 * scale && lp.sx <= vw - 42 * scale && lp.sy >= 16 * scale && lp.sy <= vh - 16 * scale) {
          ctx.strokeStyle = C64_PALETTE[3];
          ctx.lineWidth = Math.max(1, scale * 0.7);
          ctx.setLineDash([2 * scale, 2 * scale]);
          ctx.beginPath();
          ctx.moveTo(proj.sx, proj.sy);
          ctx.lineTo(lp.sx, lp.sy);
          ctx.stroke();
          ctx.setLineDash([]);
          drawLhSprite(ctx, assets, 3, lp.sx, lp.sy, C64_PALETTE[7], scale * 0.65);
          if (state.gunSparkTimer > 0) {
            const sparkIdx = 59 + (Math.floor(state.uiClockSec * 36) % 3);
            const sparkCol = state.gunSparkHit ? C64_PALETTE[7] : C64_PALETTE[0];
            drawLhSprite(ctx, assets, sparkIdx, lp.sx, lp.sy, sparkCol, scale * 0.85);
          }
        }
      }
    }
  } else if (state.lockedTargetKind === 'ground') {
    const gt = findGroundTargetBySlot(state, state.lockedGroundSlot);
    if (gt && gt.alive) {
      const proj = projectHudTargetClamped(cam, gt.x, gt.y, 12, scale);
      lockedRangeNm = proj.rangeNm;
      const agReady = activeWdef?.category === 'guided_air_to_ground' && groundReleaseCue(state, activeWdef).ready;
      const sprIdx = proj.clamped ? 0 : agReady ? 6 : 5;
      drawLhSprite(ctx, assets, sprIdx, proj.sx, proj.sy, agReady ? C64_PALETTE[13] : C64_PALETTE[7], scale * 0.78);
    }
  }
  // Center gun spark when firing without an air lock
  if (state.gunSparkTimer > 0 && state.lockedTargetKind !== 'air') {
    const sparkIdx = 59 + (Math.floor(state.uiClockSec * 36) % 3);
    drawLhSprite(ctx, assets, sparkIdx, cx, cy, state.gunSparkHit ? C64_PALETTE[7] : C64_PALETTE[15], scale * 0.8);
  }

  // 2. Center F-19 Boresight Watermark + Authentic C64 `lh[0..6]` Weapon Mode Reticle (`sb.asm:$8CC6`)
  ctx.strokeStyle = hudColor;
  ctx.lineWidth = Math.max(1, scale * 0.9);
  ctx.beginPath();
  ctx.moveTo(cx - 8 * scale, cy);
  ctx.lineTo(cx - 3 * scale, cy);
  ctx.lineTo(cx, cy + 3 * scale);
  ctx.lineTo(cx + 3 * scale, cy);
  ctx.lineTo(cx + 8 * scale, cy);
  ctx.stroke();

  if (!state.onGround) {
    const reticleIdx = selectHudReticleSprite(state, assets);
    if (reticleIdx !== 4) {
      const reticleCol =
        reticleIdx === 3
          ? C64_PALETTE[7]
          : reticleIdx === 6
            ? C64_PALETTE[3]
            : hudColor;
      drawLhSprite(ctx, assets, reticleIdx, cx, cy, reticleCol, scale * 0.85);
    }
  }

  // 3. Exact tangent Pitch Ladder (+/-75 deg, clipped neatly between the scrolling tapes!)
  ctx.save();
  ctx.beginPath();
  ctx.rect(40 * scale, 16 * scale, vw - 80 * scale, vh - 30 * scale);
  ctx.clip();
  ctx.translate(cx, cy);
  ctx.rotate(-state.roll);
  for (let deg = -75; deg <= 75; deg += 15) {
    const rad = (deg * Math.PI) / 180;
    const diff = state.pitch - rad;
    if (Math.abs(diff) > 1.25) continue;
    const py = cam.focal * Math.tan(diff);
    if (Math.abs(py) > vh * 0.45) continue;
    const halfW = deg === 0 ? 28 * scale : 15 * scale;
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

  // 4. Unguided Bombing CCIP Pipper, Recon Camera Cue + Persistent FILM/TARG & ILS Approach Guidance
  drawBombingCcipAndCameraCue(ctx, assets, state, cam, scale);
  drawIlsApproachHud(ctx, assets, state, cam, scale);

  // 5. Three Authentic C64 Scrolling Aviation Tapes: Compass Ribbon, Airspeed Tape, Altitude Tape
  drawCompassRibbon(ctx, assets, state, cx, scale, hudColor);
  drawAirspeedTape(ctx, assets, state, scale, hudColor, warnColor);
  drawAltitudeTape(ctx, assets, state, vw, scale, hudColor, warnColor);

  // 6. Compact Top-Left (Throttle/AB + Active Weapon) & Top-Right (Waypoint + Airspace) Corner Readouts
  const thrPct = state.engineRunning ? Math.round((Math.min(32, state.engineState) / 32) * 100) : 0;
  const abStage = state.engineRunning && state.engineState >= 32.5 ? Math.min(3, Math.ceil(state.engineState - 32)) : 0;
  const thrText = !state.engineRunning ? 'ENG OFF' : abStage > 0 ? `AB STG${abStage}` : `THR ${String(thrPct).padStart(3, ' ')}%`;
  drawHudShadowText(
    ctx,
    assets,
    thrText,
    4 * scale,
    2.5 * scale,
    !state.engineRunning ? warnColor : abStage > 0 ? C64_PALETTE[7] : hudColor,
    scale * 0.62,
    'left'
  );
  const wLabel =
    state.selectedWeaponType === 'gun'
      ? `20MM:${state.cannonAmmo}`
      : activeWdef
        ? `${activeWdef.hud_name.slice(0, 7)}:${activeBay?.ammo ?? 0}`
        : 'BAY EMPTY';
  drawHudShadowText(ctx, assets, wLabel, 4 * scale, 10 * scale, C64_PALETTE[3], scale * 0.58, 'left');

  const wpDistNm = (
    Math.hypot(wrappedDelta(state.waypointX, state.x), wrappedDelta(state.waypointY, state.y)) / 650
  ).toFixed(1);
  drawHudShadowText(ctx, assets, `W${state.waypointIdx + 1} ${wpDistNm}NM`, vw - 4 * scale, 2.5 * scale, C64_PALETTE[7], scale * 0.62, 'right');
  drawHudShadowText(
    ctx,
    assets,
    state.autopilot ? 'AUTO-PLT' : state.inFriendlyAirspace ? 'FRIENDLY' : 'HOSTILE',
    vw - 4 * scale,
    10 * scale,
    state.autopilot ? C64_PALETTE[3] : state.inFriendlyAirspace ? hudColor : warnColor,
    scale * 0.58,
    'right'
  );

  // 7. Authentic C64 "WEAPON RELEASED" Flash (`sb.asm:$BA2F-$BA46`, `hd:$59BC`)
  if (state.weaponReleasedTimer > 0 && activeWdef?.category !== 'camera') {
    drawHudShadowText(ctx, assets, 'WEAPON RELEASED', cx, 16 * scale, C64_PALETTE[7], scale * 0.68, 'center');
  }

  // 8. Critical Warnings (nested blink prevents lower-priority warnings strobing during blink off-phase!)
  const warnY = activeWdef?.category === 'camera' ? 31 * scale : 24 * scale;
  if (state.incomingMissileWarning) {
    if (Math.floor(state.uiClockSec * 7) % 2 === 0) {
      drawHudShadowText(ctx, assets, '!! MISSILE INBOUND - ECM/IRJ/DECOY !!', cx, warnY, warnColor, scale * 0.64, 'center');
    }
  } else if (state.stallWarning) {
    drawHudShadowText(ctx, assets, 'STALL WARNING - ADD THROTTLE!', cx, warnY, warnColor, scale * 0.64, 'center');
  } else if (state.lowAltWarning) {
    drawHudShadowText(ctx, assets, 'PULL UP! LOW ALTITUDE', cx, warnY, warnColor, scale * 0.64, 'center');
  } else if (state.timeCompression === 4) {
    drawHudShadowText(ctx, assets, 'TIME COMPRESSION 4X', cx, warnY, C64_PALETTE[7], scale * 0.64, 'center');
  }

  // 9. Transient Status Banner (framed cleanly between the tapes above the PITCH/ROLL strip)
  if (state.hudMessageTimer > 0 && state.hudMessage) {
    ctx.fillStyle = 'rgba(0,0,0,0.72)';
    ctx.fillRect(42 * scale, vh - 21 * scale, vw - 84 * scale, 9 * scale);
    drawC64Text(
      ctx,
      assets.c64Charset,
      state.hudMessage.slice(0, 44),
      cx,
      vh - 19.5 * scale,
      C64_PALETTE[7],
      scale * 0.6,
      scale * 0.6,
      'center'
    );
  }

  // 10. Authentic C64 Bottom Viewport Strip: `RNG:XX.X` ($C420), `PITCH:+XX°`, `ROLL:+XX°` ($BA00-$BA67)
  const pitchDeg = Math.round((state.pitch * 180) / Math.PI);
  const rollDeg = Math.round((state.roll * 180) / Math.PI);
  const fmtSigned = (deg: number, width: number) =>
    `${deg >= 0 ? '+' : '-'}${String(Math.abs(deg)).padStart(width, '0')}°`;

  if (lockedRangeNm !== null) {
    drawHudShadowText(
      ctx,
      assets,
      `RNG:${lockedRangeNm.toFixed(1).padStart(4, '0')}`,
      4 * scale,
      vh - 9 * scale,
      C64_PALETTE[7],
      scale * 0.62,
      'left'
    );
  }
  drawHudShadowText(ctx, assets, `PITCH:${fmtSigned(pitchDeg, 2)}`, 114 * scale, vh - 9 * scale, hudColor, scale * 0.62, 'center');
  drawHudShadowText(ctx, assets, `ROLL:${fmtSigned(rollDeg, 3)}`, 206 * scale, vh - 9 * scale, hudColor, scale * 0.62, 'center');

  const hdgDeg = Math.round(((state.heading * 180) / Math.PI + 360) % 360) % 360;
  const hdgStr = String(hdgDeg === 0 ? 360 : hdgDeg).padStart(3, '0');
  drawHudShadowText(ctx, assets, `HDG:${hdgStr}°`, vw - 4 * scale, vh - 9 * scale, C64_PALETTE[3], scale * 0.62, 'right');
}
