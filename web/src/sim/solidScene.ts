type Vertex = [number, number, number];
type Edge = [number, number];
type Mesh = { vertices: Vertex[]; edges: Edge[] };
interface CameraPoint { x: number; y: number; z: number }
const faces = new WeakMap<Mesh, number[][]>();
const subtract = (a: Vertex, b: Vertex): Vertex => [a[0]-b[0], a[1]-b[1], a[2]-b[2]];
const dot = (a: Vertex, b: Vertex) => a[0]*b[0] + a[1]*b[1] + a[2]*b[2];
const cross = (a: Vertex, b: Vertex): Vertex => [a[1]*b[2]-a[2]*b[1], a[2]*b[0]-a[0]*b[2], a[0]*b[1]-a[1]*b[0]];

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
        const area=loop.reduce((sum,id,i) => {
          const p=vertices[id], q=vertices[loop[(i+1)%loop.length]];
          return sum + p[u]*q[v]-p[v]*q[u];
        },0);
        if (area <= 0) continue;
        while (loop.length >= 3) {
          const ear=loop.findIndex((b,i) => {
            const a=loop[(i+loop.length-1)%loop.length], c=loop[(i+1)%loop.length];
            return turn(a,b,c)>0 && !loop.some(p => p!==a && p!==b && p!==c &&
              turn(a,b,p)>=0 && turn(b,c,p)>=0 && turn(c,a,p)>=0);
          });
          if (ear < 0) break;
          triangles.push([loop[(ear+loop.length-1)%loop.length],loop[ear],loop[(ear+1)%loop.length]]);
          loop.splice(ear,1);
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
    const n = parseInt(color.slice(1),16);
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

  constructor(private canvas = document.createElement('canvas')) {
    const gl = canvas.getContext('webgl', { alpha:true, depth:true, antialias:true });
    if (!gl) throw Error('WebGL unavailable');
    this.gl = gl;
    const program = gl.createProgram()!;
    const shaders = [
      [gl.VERTEX_SHADER, `attribute vec3 p; attribute vec3 color; uniform vec2 projection;
        varying lowp vec3 tint; void main(){ tint=color; gl_PointSize=3.;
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
  }

  begin(w: number,h: number,focal: number) {
    const gl=this.gl;
    if (this.canvas.width!==w || this.canvas.height!==h) { this.canvas.width=w; this.canvas.height=h; }
    gl.viewport(0,0,w,h);
    gl.clearColor(0,0,0,0);
    gl.clear(gl.COLOR_BUFFER_BIT | gl.DEPTH_BUFFER_BIT);
    gl.enable(gl.DEPTH_TEST);
    gl.depthFunc(gl.LEQUAL);
    gl.useProgram(this.program);
    gl.uniform2f(gl.getUniformLocation(this.program,'projection'),2*focal/w,2*focal/h);
    gl.bindBuffer(gl.ARRAY_BUFFER,this.buffer);
    for (const [name, offset] of [['p',0],['color',12]] as const) {
      const loc=gl.getAttribLocation(this.program,name);
      gl.enableVertexAttribArray(loc); gl.vertexAttribPointer(loc,3,gl.FLOAT,false,24,offset);
    }
    this.floor.length=this.triangles.length=this.lines.length=this.dots.length=0;
  }

  private vertex(list: number[], p: CameraPoint,color: string, light=1) {
    const [r,g,b]=rgb(color);
    list.push(p.x,p.y,p.z,r*light,g*light,b*light);
  }

  ground(points: CameraPoint[], color: string) {
    for (const i of [0,1,2,0,2,3]) this.vertex(this.floor,points[i],color);
  }

  point(p: CameraPoint,color: string) { this.vertex(this.dots,p,color); }

  mesh(mesh: Mesh, points: CameraPoint[],color: string) {
    for (const tri of meshTriangles(mesh)) {
      const [a,b,c]=tri.map(i => mesh.vertices[i]);
      const n=cross(subtract(b,a),subtract(c,a));
      const light=.48+.45*Math.abs(dot(n,[.35,.4,.85])) / Math.max(1,Math.hypot(...n));
      for (const i of tri) this.vertex(this.triangles,points[i],color,light);
    }
    for (const [a,b] of mesh.edges) {
      this.vertex(this.lines,points[a],color);
      this.vertex(this.lines,points[b],color);
    }
  }

  composite(ctx: CanvasRenderingContext2D) {
    const gl=this.gl;
    const draw=(mode: number, vertices: number[]) => {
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
