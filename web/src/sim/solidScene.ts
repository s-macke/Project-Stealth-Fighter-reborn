type Vertex = [number, number, number];
type Edge = [number, number];
type Mesh = { vertices: Vertex[]; edges: Edge[] };
interface CameraPoint { x: number; y: number; z: number }
const faces = new WeakMap<Mesh, number[][]>();
const mountainFans = new WeakMap<Mesh, number[][]>();
const subtract = (a: Vertex, b: Vertex): Vertex => [a[0]-b[0], a[1]-b[1], a[2]-b[2]];
const dot = (a: Vertex, b: Vertex) => a[0]*b[0] + a[1]*b[1] + a[2]*b[2];
const cross = (a: Vertex, b: Vertex): Vertex => [a[1]*b[2]-a[2]*b[1], a[2]*b[0]-a[0]*b[2], a[0]*b[1]-a[1]*b[0]];

/** Triangulate open ridge-line mountain meshes (all LODs) around elevated crests. */
export function mountainFanTriangles(mesh: Mesh): number[][] {
  const cached = mountainFans.get(mesh);
  if (cached) return cached;
  const { vertices, edges } = mesh;
  const rims = new Map<number, number[]>();
  vertices.forEach(([x, y, z], peak) => {
    if (z <= 0) return;
    const rim: number[] = [];
    for (const [a, b] of edges) {
      if (a === peak) rim.push(b);
      else if (b === peak) rim.push(a);
    }
    rim.sort((i, j) => Math.atan2(vertices[i][1] - y, vertices[i][0] - x) - Math.atan2(vertices[j][1] - y, vertices[j][0] - x));
    rims.set(peak, rim);
  });
  const tris: number[][] = [];
  const seen = new Set<string>();
  const isCcw = (p: number, a: number, b: number) => {
    const [px, py] = vertices[p], [ax, ay] = vertices[a], [bx, by] = vertices[b];
    return (ax - px) * (by - py) > (ay - py) * (bx - px);
  };
  const add = (p: number, a: number, b: number) => {
    if (p === a || p === b || a === b) return;
    const key = [p, a, b].sort((x, y) => x - y).join(',');
    if (seen.has(key)) return;
    if (isCcw(p, a, b)) {
      seen.add(key);
      tris.push([p, a, b]);
    }
  };
  // Track ridge edges between two crests so each side of a ridge quad is triangulated once (no crossing faces).
  const ridgePairs: [number, number][] = [];
  for (const [peak, rim] of rims) {
    if (rim.length <= 2) continue;
    for (const nb of rim) {
      if (rims.has(nb) && (rims.get(nb)?.length ?? 0) > 2 && peak < nb) {
        ridgePairs.push([peak, nb]);
      }
    }
  }
  const handledRidgeSides = new Set<string>();
  for (const [p1, p2] of ridgePairs) {
    const r1 = rims.get(p1)!, r2 = rims.get(p2)!;
    const i1 = r1.indexOf(p2), i2 = r2.indexOf(p1);
    const aCcw = r1[(i1 + 1) % r1.length];
    const bCw = r2[(i2 - 1 + r2.length) % r2.length];
    const aCw = r1[(i1 - 1 + r1.length) % r1.length];
    const bCcw = r2[(i2 + 1) % r2.length];
    if (aCcw !== bCw && isCcw(p1, p2, aCcw) && isCcw(p2, bCw, p1)) {
      if (isCcw(p2, bCw, aCcw)) {
        add(p1, p2, aCcw);
        add(p2, bCw, aCcw);
        handledRidgeSides.add(`${p1},${p2},${aCcw}`);
        handledRidgeSides.add(`${p2},${bCw},${p1}`);
      } else if (isCcw(p1, bCw, aCcw)) {
        add(p2, bCw, p1);
        add(p1, bCw, aCcw);
        handledRidgeSides.add(`${p1},${p2},${aCcw}`);
        handledRidgeSides.add(`${p2},${bCw},${p1}`);
      }
    }
    if (aCw !== bCcw && isCcw(p1, aCw, p2) && isCcw(p2, p1, bCcw)) {
      if (isCcw(p2, aCw, bCcw)) {
        add(p1, aCw, p2);
        add(p2, aCw, bCcw);
        handledRidgeSides.add(`${p1},${aCw},${p2}`);
        handledRidgeSides.add(`${p2},${p1},${bCcw}`);
      } else if (isCcw(p1, aCw, bCcw)) {
        add(p2, p1, bCcw);
        add(p1, aCw, bCcw);
        handledRidgeSides.add(`${p1},${aCw},${p2}`);
        handledRidgeSides.add(`${p2},${p1},${bCcw}`);
      }
    }
  }
  for (const [peak, rim] of rims) {
    if (rim.length === 2) {
      const n = cross(subtract(vertices[rim[0]], vertices[peak]), subtract(vertices[rim[1]], vertices[peak]));
      if (Math.hypot(...n) > 1e-3) {
        const key = [peak, rim[0], rim[1]].sort((x, y) => x - y).join(',');
        if (!seen.has(key)) {
          seen.add(key);
          tris.push([peak, rim[0], rim[1]]);
        }
      }
      continue;
    }
    for (let i = 0; i < rim.length; i++) {
      const a = rim[i], b = rim[(i + 1) % rim.length];
      if (handledRidgeSides.has(`${peak},${a},${b}`)) continue;
      if (isCcw(peak, a, b)) add(peak, a, b);
      else if (rims.has(b)) {
        const nrim = rims.get(b)!;
        add(peak, a, nrim[(nrim.indexOf(peak) + 1) % nrim.length]);
      } else if (rims.has(a)) {
        const nrim = rims.get(a)!;
        add(peak, nrim[(nrim.indexOf(peak) + nrim.length - 1) % nrim.length], b);
      }
    }
  }
  mountainFans.set(mesh, tris);
  return tris;
}

/** Walk bounded coplanar edge loops, then ear-clip each loop in its own plane. */
export function meshTriangles(mesh: Mesh): number[][] {
  const cached = faces.get(mesh);
  if (cached) return cached;
  const triangles: number[][] = [];
  const { vertices, edges } = mesh;
  const neighbors = vertices.map(() => new Set<number>());
  for (const [a,b] of edges) {
    neighbors[a].add(b);
    neighbors[b].add(a);
  }
  const planes = new Map<string, {normal: Vertex; offset: number}>();
  neighbors.forEach((group, a) => {
    const adjacent = [...group];
    for (let i=0; i<adjacent.length; i++) for (let j=i+1; j<adjacent.length; j++) {
      const n = cross(subtract(vertices[adjacent[i]], vertices[a]), subtract(vertices[adjacent[j]], vertices[a]));
      const length = Math.hypot(...n);
      if (!length) continue;
      const sign = Math.sign(n.find(x => x !== 0)!);
      const normal = n.map(x => sign * x / length) as Vertex;
      const offset = dot(normal, vertices[a]);
      planes.set([...normal, offset].map(x => Math.round(x * 1e5)).join(','), {normal, offset});
    }
  });
  for (const {normal, offset} of planes.values()) {
    const axis = normal.map(Math.abs).indexOf(Math.max(...normal.map(Math.abs)));
    const u = (axis+1)%3, v = (axis+2)%3;
    const same2d = (a: number, b: number) =>
      Math.abs(vertices[a][u] - vertices[b][u]) < 1e-6 && Math.abs(vertices[a][v] - vertices[b][v]) < 1e-6;
    const turn = (a: number,b: number,c: number) =>
      (vertices[b][u]-vertices[a][u])*(vertices[c][v]-vertices[a][v]) -
      (vertices[b][v]-vertices[a][v])*(vertices[c][u]-vertices[a][u]);
    const inside = vertices.map(p => Math.abs(dot(normal,p)-offset) < 1e-5);
    const graph = neighbors.map((group,a) => !inside[a] ? [] : [...group].filter(b => inside[b]).sort((b,c) => {
      const angle = (b: number) => Math.atan2(vertices[b][v]-vertices[a][v],vertices[b][u]-vertices[a][u]);
      return angle(b)-angle(c);
    }));
    const visited = new Set<number>();
    graph.forEach((group, start) => {
      for (const next of group) {
        const loop: number[] = [];
        let a=start, b=next;
        while (!visited.has(a*vertices.length+b)) {
          visited.add(a*vertices.length+b);
          loop.push(a);
          const exits=graph[b];
          const c=exits[(exits.indexOf(a)+exits.length-1)%exits.length];
          a=b; b=c;
        }
        if (a !== start || b !== next || loop.length < 3 || new Set(loop).size !== loop.length) continue;
        // Remove consecutive coincident projected vertices (present in e.g. MiG-29/Su-27 LOD 1).
        const poly = loop.filter((id, i) => !same2d(id, loop[(i + loop.length - 1) % loop.length]));
        if (poly.length < 3) continue;
        const area=poly.reduce((sum,id,i) => {
          const p=vertices[id], q=vertices[poly[(i+1)%poly.length]];
          return sum + p[u]*q[v]-p[v]*q[u];
        },0);
        if (area <= 0) continue;
        while (poly.length >= 3) {
          const ear=poly.findIndex((b,i) => {
            const a=poly[(i+poly.length-1)%poly.length], c=poly[(i+1)%poly.length];
            return turn(a,b,c)>1e-6 && !poly.some(p => p!==a && p!==b && p!==c &&
              !same2d(p,a) && !same2d(p,b) && !same2d(p,c) &&
              turn(a,b,p)>=-1e-6 && turn(b,c,p)>=-1e-6 && turn(c,a,p)>=-1e-6);
          });
          if (ear < 0) {
            // Strip a collinear vertex along an edge so remaining non-degenerate ears can clip.
            const flat = poly.findIndex((b, i) => {
              const a = poly[(i + poly.length - 1) % poly.length], c = poly[(i + 1) % poly.length];
              return Math.abs(turn(a, b, c)) <= 1e-6;
            });
            if (flat >= 0) { poly.splice(flat, 1); continue; }
            break;
          }
          triangles.push([poly[(ear+poly.length-1)%poly.length],poly[ear],poly[(ear+1)%poly.length]]);
          poly.splice(ear,1);
        }
      }
    });
  }
  faces.set(mesh, triangles);
  return triangles;
}

const colors = new Map<string, number[]>();
function rgb(color: string) {
  let value = colors.get(color);
  if (!value) {
    const hex = color.startsWith('#') ? color.slice(1) : color;
    const full = hex.length === 3 ? hex.replace(/./g, c => c + c) : hex;
    const n = parseInt(full, 16);
    value = [n >> 16, (n >> 8) & 255, n & 255].map(c => c/255);
    colors.set(color,value);
  }
  return value;
}

export class SolidScene {
  private floor: number[] = [];
  private triangles: number[] = [];
  private lines: number[] = [];
  private dots: number[] = [];
  private gl: WebGLRenderingContext;
  private program: WebGLProgram;
  private buffer: WebGLBuffer;
  private projLoc: WebGLUniformLocation | null;
  private ptSizeLoc: WebGLUniformLocation | null;
  private posLoc: number;
  private colLoc: number;

  constructor(private canvas = document.createElement('canvas')) {
    const gl = canvas.getContext('webgl', { alpha:true, depth:true, antialias:true });
    if (!gl) throw Error('WebGL unavailable');
    this.gl = gl;
    const program = gl.createProgram()!;
    const shaders = [
      [gl.VERTEX_SHADER, `attribute vec3 p; attribute vec3 color; uniform vec2 projection; uniform float pointSize;
        varying lowp vec3 tint; void main(){ tint=color; gl_PointSize=pointSize;
          gl_Position=vec4(p.xy*projection,p.z*1.00024-16.002,p.z); }`],
      [gl.FRAGMENT_SHADER, 'precision mediump float; varying lowp vec3 tint; void main(){gl_FragColor=vec4(tint,1.);}'],
    ] as const;
    for (const [kind,source] of shaders) {
      const shader=gl.createShader(kind)!;
      gl.shaderSource(shader,source); gl.compileShader(shader);
      gl.attachShader(program,shader); gl.deleteShader(shader);
    }
    gl.linkProgram(program);
    if (!gl.getProgramParameter(program,gl.LINK_STATUS)) throw Error('WebGL shader link failed');
    this.program=program;
    this.buffer=gl.createBuffer()!;
    this.projLoc=gl.getUniformLocation(program,'projection');
    this.ptSizeLoc=gl.getUniformLocation(program,'pointSize');
    this.posLoc=gl.getAttribLocation(program,'p');
    this.colLoc=gl.getAttribLocation(program,'color');
  }

  begin(w: number, h: number, focal: number, scale = 1): boolean {
    const gl=this.gl;
    if (gl.isContextLost()) return false;
    if (this.canvas.width!==w || this.canvas.height!==h) { this.canvas.width=w; this.canvas.height=h; }
    gl.viewport(0,0,w,h);
    gl.clearColor(0,0,0,0);
    gl.clear(gl.COLOR_BUFFER_BIT | gl.DEPTH_BUFFER_BIT);
    gl.enable(gl.DEPTH_TEST);
    gl.depthFunc(gl.LEQUAL);
    gl.useProgram(this.program);
    gl.uniform2f(this.projLoc, 2*focal/w, 2*focal/h);
    gl.uniform1f(this.ptSizeLoc, Math.max(2, Math.round(scale * 2.2)));
    gl.bindBuffer(gl.ARRAY_BUFFER,this.buffer);
    gl.enableVertexAttribArray(this.posLoc);
    gl.vertexAttribPointer(this.posLoc,3,gl.FLOAT,false,24,0);
    gl.enableVertexAttribArray(this.colLoc);
    gl.vertexAttribPointer(this.colLoc,3,gl.FLOAT,false,24,12);
    this.floor.length=this.triangles.length=this.lines.length=this.dots.length=0;
    return true;
  }

  private vertex(list: number[], p: CameraPoint,color: string, light=1) {
    const [r,g,b]=rgb(color);
    list.push(p.x,p.y,p.z,r*light,g*light,b*light);
  }

  ground(points: CameraPoint[], color: string) {
    for (const i of [0,1,2,0,2,3]) this.vertex(this.floor,points[i],color);
  }

  point(p: CameraPoint,color: string) { this.vertex(this.dots,p,color); }

  line(a: CameraPoint, b: CameraPoint, color: string, light = 1) {
    this.vertex(this.lines, a, color, light);
    this.vertex(this.lines, b, color, light);
  }

  mesh(mesh: Mesh, points: CameraPoint[], color: string, explicitFaces?: number[][], sunDir: Vertex = [0.35, 0.4, 0.85]) {
    const tris = explicitFaces && explicitFaces.length > 0 ? explicitFaces : meshTriangles(mesh);
    for (const tri of tris) {
      const [a,b,c]=tri.map(i => mesh.vertices[i]);
      if (!a || !b || !c) continue;
      const n=cross(subtract(b,a),subtract(c,a));
      const light=.48+.45*Math.abs(dot(n,sunDir)) / Math.max(1,Math.hypot(...n));
      for (const i of tri) this.vertex(this.triangles,points[i],color,light);
    }
    for (const [a,b] of mesh.edges) {
      this.vertex(this.lines,points[a],color);
      this.vertex(this.lines,points[b],color);
    }
  }

  composite(ctx: CanvasRenderingContext2D) {
    const gl=this.gl;
    if (gl.isContextLost()) return;
    const draw=(mode: number, vertices: number[]) => {
      if (!vertices.length) return;
      gl.bufferData(gl.ARRAY_BUFFER,new Float32Array(vertices),gl.STREAM_DRAW);
      gl.drawArrays(mode,0,vertices.length/6);
    };
    gl.enable(gl.POLYGON_OFFSET_FILL);
    // Push the floor farther back than coplanar runway markings and object faces.
    gl.polygonOffset(2,4);
    draw(gl.TRIANGLES,this.floor);
    gl.polygonOffset(1,2);
    draw(gl.TRIANGLES,this.triangles);
    gl.disable(gl.POLYGON_OFFSET_FILL);
    draw(gl.LINES,this.lines);
    draw(gl.POINTS,this.dots);
    ctx.drawImage(this.canvas,0,0);
  }
}
