import type { TitleScore } from './audio/titleMusic';
/**
 * Typed asset definitions & loader for all C64 assets deterministically exported
 * by `tools/export_web_assets.py` into `public/assets/`.
 */

export interface TilePlacement {
  pass_mask: number;
  subtile_index: number;
  offset_xyz: [number, number, number];
  model_addr: string;
}

export interface TileDef {
  tile_id: number;
  is_water_or_crash: boolean;
  pass1_ptr: string;
  pass1_objects: TilePlacement[];
  pass2_ptr: string;
  pass2_objects: TilePlacement[];
}

export interface TargetTypeInfo {
  type_id: number;
  name: string;
  destroyed_model_addr: string;
}

export interface TheaterTarget {
  slot: number;
  x: number;
  y: number;
  world_col: number;
  world_row: number;
  tile_ptr: string;
  tile_col: number;
  tile_row: number;
  tile_id: number;
  mask_bit_index: number;
  status_byte: number;
  alive_initially: boolean;
  is_hostile_flag: boolean;
  type_flags: number;
  hitbox_class: number;
  hitbox_half_x: number;
  hitbox_half_y: number;
  armor_class: number;
  score_or_link: number;
}

export interface TheaterRunway {
  index: number;
  flags: number;
  is_carrier: boolean;
  size_class: number;
  x: number;
  y: number;
  half_x: number;
  half_y: number;
  world_col: number;
  world_row: number;
}

export interface TheaterData {
  region_id: number;
  slug: string;
  name: string;
  map_width: number;
  map_height: number;
  player_spawn: { x: number; y: number; z: number };
  tilemap: number[][];
  alive_mask: number[][];
  tiles: TileDef[];
  target_types: TargetTypeInfo[];
  targets: TheaterTarget[];
  runways: TheaterRunway[];
}

export interface WorldObjectLod {
  lod: number;
  mesh_addr: string;
  draw_color: number;
  vertex_count: number;
  edge_count: number;
  point_count: number;
  bounds?: { min: [number, number, number]; max: [number, number, number] };
  vertices: [number, number, number][];
  edges: [number, number][];
  points: number[];
}

export interface WorldObjectDef {
  index: number;
  addr: string;
  slug: string;
  header_byte: string;
  target_index: number;
  name: string;
  lod_slots: (
    | { kind: 'hidden' }
    | { kind: 'point'; color: number }
    | { kind: 'mesh'; mesh_index: number }
  )[];
  lods: WorldObjectLod[];
  obstacle_roofs?: [number, number, number, number, number][];
  mountain_faces?: [number, number, number][]; // indices into LOD 0
  /** Precomputed 3D bounding radius for frustum & near-Z culling */
  boundingRadius?: number;
}

export interface WorldTheaterObjects {
  file: string;
  theater_index: number;
  theater: string;
  objects: WorldObjectDef[];
}

export interface WorldObjectsFile {
  theaters: WorldTheaterObjects[];
}

export interface AircraftLod {
  lod: number;
  name: string;
  vertex_count: number;
  edge_count: number;
  bounds?: { min: [number, number, number]; max: [number, number, number] };
  vertices: [number, number, number][];
  edges: [number, number][];
}

export interface AircraftModel {
  file: string;
  slug: string;
  name: string;
  aircraft_id: number;
  runtime_base: string;
  lods: AircraftLod[];
}

export interface AircraftFile {
  models: AircraftModel[];
}

export type WeaponCategory =
  | 'air_to_air'
  | 'guided_air_to_ground'
  | 'bomb_unguided'
  | 'camera'
  | 'fuel_tank';

export interface WeaponDef {
  id: number;
  full_name: string;
  hud_name: string;
  category: WeaponCategory;
  ammo_per_bay: number;
  flags_byte_CE02: number;
  is_guided: boolean;
  guidance_params_CE62_CE57: number[];
  armor_hit_mask_CF6D: number;
  min_release_alt_CF5C: number;
  max_release_alt_CF64: number;
  ballistic_params_CF94_CF98: number[];
}

export interface EnemyAircraftStat {
  id: number;
  label_hint: string;
  raw_6bytes?: number[];
  radar_range_bucket: number;
  aam_range_bucket: number;
  patrol_throttle: number;
  corner_throttle: number;
  burner_throttle: number;
  ir_split_bucket: number;
}

export interface SamStat {
  id: number;
  raw_5bytes?: number[];
  speed: number;
  agility: number;
  flight_ticks: number;
  homing_flags: number;
  max_alt: number;
}

export interface EnemiesFile {
  aircraft_stats_4392: EnemyAircraftStat[];
  sam_stats_43FA: SamStat[];
  ground_systems_4435: number[][];
  ai_profiles: { file: string; bytes: number[] }[];
}

export interface FriendlyBox {
  x_hi_min: number;
  x_hi_max: number;
  y_hi_min: number;
  y_hi_max: number;
}

export interface TheaterConfig {
  index: number;
  name: string;
  friendly_airspace_boxes: FriendlyBox[];
  staging_block_87bytes?: number[];
  sam_site_indices_31bytes?: number[];
  ground_site_roles: number[];
  theater_extra_8bytes?: number[];
}

export interface MissionConfigsFile {
  landing_modes: { id: number; name: string; params_9bytes: number[] }[];
  tension_quality_matrix: {
    index: number;
    tension: string;
    enemy_quality: string;
    params_10bytes: number[];
  }[];
  theater_configs: TheaterConfig[];
}

export interface CockpitLampDef {
  lamp_id: number;
  lit_c64_color: number;
  cells_row_col: [number, number][];
}

export interface MathTablesFile {
  world_lod_thresholds: number[][];
  cockpit_lamps: CockpitLampDef[];
}

export interface LhSpritesFile {
  width: number;
  height: number;
  sprites: number[][];
}

export interface CockpitSpritesFile {
  /** 24x21 row bitmasks for C64 is[7] ($EDC0) throttle handle sprite */
  throttle_knob: number[];
  /** 8 directions (N, NE, E, SE, S, SW, W, NW) x 8 row bytes from mr:$FFA0 */
  f19_map_icons: number[][];
  /** 8 directions x 3 row bytes from ld:$06F8/$07EF/$07F7 for center radar scope */
  radar_dir_icons: number[][];
}

export interface C64CharsetFile {
  cockpit_advance: number;
  ui_advance: number;
  height: number;
  cockpit: Record<string, number[]>;
  ui: Record<string, number[]>;
}

export interface PaletteModeData {
  raw_8bytes: number[];
  sky: number;
  ground: number;
  water: number;
  draw_colors: [number, number, number, number];
  hud_color: number;
  mfd_screen_ram: number;
}

export interface TheaterPaletteEntry {
  region_id: number;
  day: PaletteModeData;
  night: PaletteModeData;
}

export interface PalettesFile {
  theaters: TheaterPaletteEntry[];
}

export interface BrAirbase {
  id: number;
  name: string;
  x: number;
  y: number;
  heading_byte: number;
  is_carrier: boolean;
  flags: number;
}

export interface BrAreaBox {
  id: number;
  x_hi_min: number;
  x_hi_max: number;
  y_hi_min: number;
  y_hi_max: number;
}

export interface BrDefenseProfile {
  tension: number;
  enemy_quality: number;
  radar_type?: 'doppler' | 'pulse';
  has_radar_net: boolean;
  fighter_id: number;
  fighter_name: string;
  fighter_skill: number;
  aew_id: number;
  has_aew: boolean;
  sam_system_ids: number[];
  sam_system_names: string[];
}

export interface BrMissionRecord {
  id: number;
  region: number;
  mission_type: number;
  tension_mask: number;
  target_desc: string;
  full_briefing: string;
  target_entity_id: number;
  target_slot: number;
  min_fuel: number;
  area_id: number;
  area_box: BrAreaBox;
  takeoff_base_id: number;
  landing_base_id: number;
  night_eligible: boolean;
  is_air_to_air: boolean;
  is_recon: boolean;
  default_bays: [number, number, number, number];
}

export interface BrMissionsFile {
  airbases: BrAirbase[];
  sam_names: string[];
  air_to_air_targets: number[][];
  defense_profiles: BrDefenseProfile[][];
  missions: BrMissionRecord[];
}

export interface D3BlueprintFile {
  width: number;
  height: number;
  fg_c64_color: number;
  border: (['P', number, number, number] | ['L', number, number, number, number, number])[];
  strokes: (['P', number, number, number] | ['L', number, number, number, number, number])[];
}

export interface NgLandingZoneRect {
  x_hi_min: number;
  x_hi_max: number;
  y_hi_min: number;
  y_hi_max: number;
  outcome_code: number;
}

export interface DebriefDataFile {
  landing_zones_by_region: NgLandingZoneRect[][];
  death_causes: Record<string, string>;
  medal_citations: string[];
  rank_unchanged: string;
  rank_promotions: string[];
  press_phrases: {
    training_real_prefix?: string;
    training_would_be_dead: string;
    mission_success: string;
    mission_failed: string;
    kia_success: string;
    kia_failed: string;
    pow_prefix: string;
    pow_suffix: string;
    eject_success: string;
    eject_failed: string;
    landed_failed: string;
    landed_success: string;
    one_air_kill: string;
    multi_air_kills: string;
    ace_prefix: string;
    ace_suffix: string;
    ground_war_prefix?: string;
    ground_war_multi_suffix?: string;
    ground_war_one_suffix?: string;
    ground_cold_one: string;
    ground_cold_multi: string;
  };
  officers_club: {
    general: string;
    retire_99: string;
    celebration: string[];
    routine: string[];
    somber: string[];
  };
}

export interface C64TextsFile {
  boot_page1: string[];
  boot_page2: string[];
  cr_credits: string[];
  setup_descriptions: {
    regions: string[];
    tensions: string[];
    categories_cold_war: string[];
    categories_war: string[];
    categories_training: string[];
    qualities: string[];
    landings: string[];
  };
  weapon_descriptions: string[];
  risk_labels: string[];
  risk_weights: {
    regions: number[];
    tensions: number[];
    categories: number[];
    qualities: number[];
    landings: number[];
  };
}

export interface GameAssets {
  titleScore: TitleScore;
  theaters: TheaterData[];
  worldObjects: WorldTheaterObjects[];
  /** Lookup map per theater: model_addr ("$1E72") -> WorldObjectDef */
  worldObjectByAddr: Map<string, WorldObjectDef>[];
  aircraft: AircraftModel[];
  aircraftById: Map<number, AircraftModel>;
  weapons: WeaponDef[];
  enemies: EnemiesFile;
  missionConfigs: MissionConfigsFile;
  missions: BrMissionsFile;
  debriefData: DebriefDataFile;
  cockpitLamps: CockpitLampDef[];
  worldLodThresholds: number[][];
  c64Charset: C64CharsetFile;
  lhSprites: LhSpritesFile;
  /** Precomputed active-pixel centroid (cx, cy) for each of the 62 lh sprites */
  lhCentroids: [number, number][];
  /** Authentic C64 cockpit hardware sprite bitmasks (`is[7]`, `mr:$FFA0`, `ld:$06F8`) */
  cockpitSprites?: CockpitSpritesFile;
  /** Authentic C64 boot pages, `cr` credits, 20 setup descriptions, 18 weapon descriptions & Risk table */
  c64Texts?: C64TextsFile;
  d3Blueprint: D3BlueprintFile;
  palettes: TheaterPaletteEntry[];
  images: Record<string, HTMLImageElement>;
}

const IMAGE_MANIFEST: Record<string, string> = {
  // Character-mode UI & debriefing screens
  am: 'assets/images/screens/am.png',
  cb: 'assets/images/screens/cb.png',
  cl: 'assets/images/screens/cl.png',
  nb: 'assets/images/screens/nb.png',
  gd: 'assets/images/screens/gd.png',
  bd: 'assets/images/screens/bd.png',
  gr: 'assets/images/screens/gr.png',
  dh: 'assets/images/screens/dh.png',
  ts: 'assets/images/screens/ts.png',
  // Bitmaps
  cp_panel: 'assets/images/bitmaps/cp_panel.png',
  cr: 'assets/images/bitmaps/cr.png',
  lg: 'assets/images/bitmaps/lg.png',
  wd: 'assets/images/bitmaps/wd.png',
  mm: 'assets/images/bitmaps/mm.png',
  rc: 'assets/images/bitmaps/rc.png',
  r0: 'assets/images/bitmaps/r0.png',
  r1: 'assets/images/bitmaps/r1.png',
  r2: 'assets/images/bitmaps/r2.png',
  r3: 'assets/images/bitmaps/r3.png',
  r4: 'assets/images/bitmaps/r4.png',
  r5: 'assets/images/bitmaps/r5.png',
  r6: 'assets/images/bitmaps/r6.png',
  l0: 'assets/images/bitmaps/l0.png',
  l1: 'assets/images/bitmaps/l1.png',
  l2: 'assets/images/bitmaps/l2.png',
  l3: 'assets/images/bitmaps/l3.png',
  l4: 'assets/images/bitmaps/l4.png',
  bq_0: 'assets/images/bitmaps/bq_0.png',
  bq_1: 'assets/images/bitmaps/bq_1.png',
  bq_2: 'assets/images/bitmaps/bq_2.png',
  // Title parallax layers
  title_top_0: 'assets/images/title/title_top_0.png',
  title_top_1: 'assets/images/title/title_top_1.png',
  title_top_2: 'assets/images/title/title_top_2.png',
  title_top_3: 'assets/images/title/title_top_3.png',
  title_jet_0: 'assets/images/title/title_jet_0.png',
  title_jet_1: 'assets/images/title/title_jet_1.png',
  title_jet_2: 'assets/images/title/title_jet_2.png',
  title_jet_3: 'assets/images/title/title_jet_3.png',
  title_sky_hidden: 'assets/images/title/title_sky_hidden.png',
  title_sky_project: 'assets/images/title/title_sky_project.png',
  title_terrain: 'assets/images/title/title_terrain.png',
  title_logo_overlay: 'assets/images/title/title_logo_overlay.png',
  title_logo_stealth: 'assets/images/title/title_logo_stealth.png',
  title_logo_fighter: 'assets/images/title/title_logo_fighter.png',
  title_moon: 'assets/images/title/title_moon.png',
  title_cloud_0: 'assets/images/title/title_cloud_0.png',
  title_cloud_1: 'assets/images/title/title_cloud_1.png',
  title_cloud_2: 'assets/images/title/title_cloud_2.png',
  title_cloud_3: 'assets/images/title/title_cloud_3.png',
  title_cloud_4: 'assets/images/title/title_cloud_4.png',
  // Minimaps
  m0: 'assets/images/minimaps/m0.png',
  m1: 'assets/images/minimaps/m1.png',
  m2: 'assets/images/minimaps/m2.png',
  m3: 'assets/images/minimaps/m3.png',
  m4: 'assets/images/minimaps/m4.png',
  // Full 512x512 tactical maps
  map_0: 'assets/images/maps/theater_0_libya_training.png',
  map_1: 'assets/images/maps/theater_1_libya.png',
  map_2: 'assets/images/maps/theater_2_persian_gulf.png',
  map_3: 'assets/images/maps/theater_3_north_cape.png',
  map_4: 'assets/images/maps/theater_4_central_europe.png',
};

function assetUrl(relPath: string): string {
  const base = import.meta.env.BASE_URL || './';
  return `${base.replace(/\/?$/, '/')}${relPath.replace(/^\//, '')}`;
}

async function fetchJson<T>(relPath: string): Promise<T> {
  const url = assetUrl(relPath);
  const res = await fetch(url);
  if (!res.ok) throw new Error(`Failed to fetch ${url} (${res.status})`);
  return (await res.json()) as T;
}

function loadImage(relPath: string): Promise<HTMLImageElement> {
  const url = assetUrl(relPath);
  return new Promise((resolve, reject) => {
    const img = new Image();
    img.onload = () => resolve(img);
    img.onerror = () => reject(new Error(`Failed to load image ${url}`));
    img.src = url;
  });
}

function computeBoundingRadius(obj: WorldObjectDef): number {
  let maxSq = 64 * 64;
  for (const lod of obj.lods) {
    for (const [vx, vy, vz] of lod.vertices) {
      const d2 = vx * vx + vy * vy + vz * vz;
      if (d2 > maxSq) maxSq = d2;
    }
  }
  return Math.sqrt(maxSq);
}

function computeLhCentroid(rows: number[]): [number, number] {
  let minX = 24;
  let maxX = -1;
  let minY = 21;
  let maxY = -1;
  for (let y = 0; y < 21; y++) {
    const bits = rows[y];
    if (!bits) continue;
    for (let x = 0; x < 24; x++) {
      if (bits & (1 << (23 - x))) {
        if (x < minX) minX = x;
        if (x > maxX) maxX = x;
        if (y < minY) minY = y;
        if (y > maxY) maxY = y;
      }
    }
  }
  if (maxX < minX) return [12, 10.5];
  return [(minX + maxX + 1) * 0.5, (minY + maxY + 1) * 0.5];
}

export async function loadAllAssets(
  onProgress?: (msg: string) => void
): Promise<GameAssets> {
  onProgress?.('Loading theater maps, 3D models, palettes & weapon tables...');
  const [
    theaters,
    worldObjectsFile,
    aircraftFile,
    weapons,
    enemies,
    missionConfigs,
    missions,
    debriefData,
    mathTables,
    c64Charset,
    lhSprites,
    cockpitSprites,
    c64Texts,
    d3Blueprint,
    titleScore,
    palettesFile,
  ] = await Promise.all([
    fetchJson<TheaterData[]>('assets/data/theaters.json'),
    fetchJson<WorldObjectsFile>('assets/data/world_objects.json'),
    fetchJson<AircraftFile>('assets/data/aircraft.json'),
    fetchJson<WeaponDef[]>('assets/data/weapons.json'),
    fetchJson<EnemiesFile>('assets/data/enemies.json'),
    fetchJson<MissionConfigsFile>('assets/data/mission_configs.json'),
    fetchJson<BrMissionsFile>('assets/data/missions.json'),
    fetchJson<DebriefDataFile>('assets/data/debrief_data.json'),
    fetchJson<MathTablesFile>('assets/data/math_tables.json'),
    fetchJson<C64CharsetFile>('assets/data/c64_charset.json'),
    fetchJson<LhSpritesFile>('assets/data/lh_sprites.json'),
    fetchJson<CockpitSpritesFile>('assets/data/cockpit_sprites.json'),
    fetchJson<C64TextsFile>('assets/data/c64_texts.json'),
    fetchJson<D3BlueprintFile>('assets/data/d3_blueprint.json'),
    fetchJson<TitleScore>('assets/data/ms_sid_frames.json'),
    fetchJson<PalettesFile>('assets/data/palettes.json'),
  ]);

  onProgress?.('Loading C64 VIC-II screens, cockpit & tactical maps...');
  const entries = Object.entries(IMAGE_MANIFEST);
  const loadedImgs = await Promise.all(
    entries.map(async ([k, rel]) => [k, await loadImage(rel)] as const)
  );
  const images: Record<string, HTMLImageElement> = {};
  for (const [k, img] of loadedImgs) {
    images[k] = img;
  }

  const worldObjectByAddr = worldObjectsFile.theaters.map((wt) => {
    const m = new Map<string, WorldObjectDef>();
    for (const o of wt.objects) {
      o.boundingRadius = computeBoundingRadius(o);
      m.set(o.addr.toUpperCase(), o);
    }
    return m;
  });

  const aircraftById = new Map<number, AircraftModel>();
  for (const model of aircraftFile.models) {
    aircraftById.set(model.aircraft_id, model);
  }

  const lhCentroids = lhSprites.sprites.map(computeLhCentroid);

  return {
    theaters,
    titleScore,
    worldObjects: worldObjectsFile.theaters,
    worldObjectByAddr,
    aircraft: aircraftFile.models,
    aircraftById,
    weapons,
    enemies,
    missionConfigs,
    missions,
    debriefData,
    cockpitLamps: mathTables.cockpit_lamps,
    worldLodThresholds: mathTables.world_lod_thresholds,
    c64Charset,
    lhSprites,
    lhCentroids,
    cockpitSprites,
    c64Texts,
    d3Blueprint,
    palettes: palettesFile.theaters,
    images,
  };
}
