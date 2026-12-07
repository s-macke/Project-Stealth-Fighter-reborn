import type { TheaterData, WorldObjectDef } from '../assets';
import type { FlightSimState } from './simState';

type Vertex = [number, number, number];
interface Slope {
  a: Vertex;
  b: Vertex;
  c: Vertex;
  aliveBit: number;
  placementIndex: number;
  structure?: string;
}

export function buildMountainTerrain(theater: TheaterData, models: Map<string, WorldObjectDef>) {
  let reach = 0;
  let ceiling = 0;
  const tiles = theater.tiles.map(tile => {
    const slopes: Slope[] = [];
    for (const pass of [tile.pass1_objects, tile.pass2_objects]) {
      pass.forEach((placement, index) => {
        const model = models.get(placement.model_addr);
        if (!model || (!model.mountain_faces && !model.obstacle_roofs?.length)) return;
        const [dx, dy, dz] = placement.offset_xyz;
        const vertices = model.lods[0].vertices.map(([x, y, z]): Vertex => {
          reach = Math.max(reach, Math.abs(x + dx), Math.abs(y + dy));
          ceiling = Math.max(ceiling, z + dz);
          return [x + dx, y + dy, z + dz];
        });
        // The original renderer reloads its alive bits for each placement pass.
        const aliveBit = index < 5 ? 0x80 >> index : 0;
        for (const [a, b, c] of model.mountain_faces ?? []) {
          slopes.push({ a: vertices[a], b: vertices[b], c: vertices[c], aliveBit, placementIndex: index });
        }
        for (const [left, bottom, right, top, z] of model.obstacle_roofs ?? []) {
          const a: Vertex = [left + dx, bottom + dy, z + dz];
          const b: Vertex = [right + dx, bottom + dy, z + dz];
          const c: Vertex = [right + dx, top + dy, z + dz];
          const d: Vertex = [left + dx, top + dy, z + dz];
          const structure = model.target_index ? model.name.toUpperCase() : 'STRUCTURE';
          reach = Math.max(reach, Math.abs(a[0]), Math.abs(a[1]), Math.abs(c[0]), Math.abs(c[1]));
          slopes.push(
            { a, b, c, aliveBit, placementIndex: index, structure },
            { a, b: c, c: d, aliveBit, placementIndex: index, structure }
          );
        }
      });
    }
    return slopes;
  });
  return { tiles, reach, ceiling };
}

// Clip the flight segment against the three sides of the counterclockwise
// triangle and the half-space below its slope. Each constraint is linear in t.
function slopeContact(slope: Slope, x: number, y: number, z: number,
                      dx: number, dy: number, dz: number, floor: number) {
  let enter = 0;
  let leave = 1;
  function clip(start: number, change: number) {
    if (change > 0) enter = Math.max(enter, -start / change);
    else if (change < 0) leave = Math.min(leave, -start / change);
    else if (start < 0) return false;
    return enter <= leave;
  }

  const { a, b, c } = slope;
  const bx = b[0] - a[0], by = b[1] - a[1];
  const cx = c[0] - a[0], cy = c[1] - a[1];
  const area = bx * cy - by * cx;
  const u = ((x - a[0]) * cy - (y - a[1]) * cx) / area;
  const v = (bx * (y - a[1]) - by * (x - a[0])) / area;
  const du = (dx * cy - dy * cx) / area;
  const dv = (bx * dy - by * dx) / area;
  if (!clip(u, du) || !clip(v, dv) || !clip(1 - u - v, -du - dv)) return null;

  const height = a[2] + u * (b[2] - a[2]) + v * (c[2] - a[2]);
  const rise = du * (b[2] - a[2]) + dv * (c[2] - a[2]);
  if (!clip(height - z, rise - dz) || !clip(height - floor, rise)) return null;
  return { time: enter, height: height + enter * rise };
}

export function pointMountainContact(
  state: FlightSimState,
  x: number,
  y: number,
  z: number,
  dx: number,
  dy: number,
  dz: number,
  floor: number,
  includeStructures = false
) {
  const terrain = state.mountainTerrain;
  if (Math.min(z, z + dz) > terrain.ceiling) return null;
  // Search every placement origin that could reach the path. Only tile lookups
  // wrap: geometry stays continuous while crossing a 16-bit coordinate seam.
  const minCol = Math.ceil((Math.min(x, x + dx) - terrain.reach) / 2048);
  const maxCol = Math.floor((Math.max(x, x + dx) + terrain.reach) / 2048);
  const minRow = Math.ceil((Math.min(y, y + dy) - terrain.reach) / 2048);
  const maxRow = Math.floor((Math.max(y, y + dy) + terrain.reach) / 2048);
  let first = null;
  for (let row = minRow; row <= maxRow; row++) {
    for (let col = minCol; col <= maxCol; col++) {
      const alive = state.aliveMask[row & 31][col & 31];
      if (!(alive & 6)) continue;
      const tileId = state.theater.tilemap[row & 31][col & 31];
      for (const slope of terrain.tiles[tileId]) {
        if (slope.structure && !includeStructures) continue;
        if (slope.aliveBit && !(alive & slope.aliveBit)) continue;
        if (
          slope.placementIndex >= 5 &&
          state.destroyedExtraPlacements?.has(`${row & 31},${col & 31},${slope.placementIndex}`)
        ) {
          continue;
        }
        const hit = slopeContact(slope, x - col * 2048, y - row * 2048, z, dx, dy, dz, floor);
        if (hit && (!first || hit.time < first.time || (hit.time === first.time && hit.height > first.height))) {
          first = { ...hit, structure: slope.structure };
        }
      }
    }
  }
  return first;
}

export function mountainContact(state: FlightSimState, dx: number, dy: number, dz: number, floor: number, includeStructures = false) {
  return pointMountainContact(state, state.x, state.y, state.z, dx, dy, dz, floor, includeStructures);
}
