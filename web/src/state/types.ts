/**
 * Core game state types spanning Boot/Title -> Pilot Roster -> Mission Setup
 * -> Briefing/Loadout -> 60 FPS 3D Flight Sim -> Debriefing & Career Loop.
 */

export type GameScreenId =
  | 'title'
  | 'pilot_clipboard'
  | 'mission_setup'
  | 'notebook_hub'
  | 'mission_brief'
  | 'intel_brief'
  | 'arming'
  | 'flight'
  | 'debrief';

export const RANK_NAMES = [
  '2nd Lieutenant',
  '1st Lieutenant',
  'Captain',
  'Major',
  'Lt. Colonel',
  'Colonel',
  'Brigadier General',
] as const;

export const RANK_ABBR = [
  '2nd Lt.',
  '1st Lt.',
  'Capt.',
  'Maj.',
  'Lt.Col.',
  'Col.',
  'Brig.G.',
] as const;

// Verified against ng.asm:$AE51 ("AIRMAN's MEDAL") & br.asm:$92F0 ("AM")
export const MEDAL_NAMES = [
  "Airman's Medal",
  'Bronze Star',
  'Silver Star',
  'Distinguished Flying Cross',
  'Congressional Medal of Honor',
] as const;

export const REGION_NAMES = [
  'Libya (Training)',
  'Libya',
  'Persian Gulf',
  'North Cape',
  'Central Europe',
] as const;

export const TENSION_NAMES = [
  'Cold War',
  'Limited War',
  'Conventional War',
] as const;

export const QUALITY_NAMES = ['Green', 'Regular', 'Veteran'] as const;

export const LANDING_MODE_NAMES = [
  'No Crashes',
  'Easy Landings',
  'Realistic Landings',
] as const;

export interface PilotRecord {
  callsign: string;
  /** 0 = Active/Alive, 1 = KIA, 2 = Retired (99 missions) */
  status: number;
  /** 0..6 (2nd Lt .. Brig Gen) */
  rank: number;
  missionsCompleted: number;
  totalScore: number;
  /** Last mission score ($CF53/$CF54) */
  lastScore: number;
  /** Best single-mission score ($CF4F/$CF50) */
  bestScore: number;
  /** Count of each medal 0..4 (Airman's Medal..Medal of Honor) */
  medals: [number, number, number, number, number];
  /** Last mission setup defaults */
  lastRegion: number;
  lastTension: number;
  lastCategory: number;
  lastQuality: number;
  lastLandingMode: number;
}

export interface MissionSetupConfig {
  region: number; // 0..4
  tension: number; // 0..2
  /** Combat: 0 = Air-Air, 1 = Strike; Training: 0 = Bombing, 1 = Air-Air, 2 = Dress Rehearsal */
  category: number;
  enemyQuality: number; // 0..2
  landingMode: number; // 0..2
}

export interface GeneratedMission {
  plannedWaypoints?: Array<{ x: number; y: number } | null>;
  /** Authentic C64 `br` mission database ID (1..138) */
  missionId: number;
  /** Authentic C64 `br` mission type (0..22) */
  missionType: number;
  config: MissionSetupConfig;
  isNight: boolean;
  isAirToAir: boolean;
  isRecon: boolean;
  /** Mission min-fuel distance rating ($CFBD in br.asm:$5CC5, used as 7th score factor in ng.asm:$A240) */
  minFuelRating: number;
  codeName: string;
  /** Exact C64 stitched briefing paragraph from `br` ($96F2 + $609D + $9721) */
  fullBriefingText: string;
  primaryTargetSlot: number;
  primaryTargetName: string;
  primaryX: number;
  primaryY: number;
  /** Optional photo-recon target box ($CF86-$CF89 from `br` $8611) */
  areaBox: { x_hi_min: number; x_hi_max: number; y_hi_min: number; y_hi_max: number } | null;
  secondaryTargetSlot: number;
  secondaryTargetName: string;
  secondaryX: number;
  secondaryY: number;
  takeoffRunwayIndex: number;
  takeoffBaseName: string;
  takeoffX: number;
  takeoffY: number;
  /** Runway orientation in radians (0 = North, PI/2 = East, PI = South) */
  takeoffHeading: number;
  takeoffIsCarrier: boolean;
  landingBaseName: string;
  landingX: number;
  landingY: number;
  /** Heavy/patrol/target aircraft ID (2..6 -> za..ze) */
  enemyHeavyId: number;
  /** Fighter/interceptor aircraft ID (7..14 -> zf..zm) */
  enemyFighterId: number;
  /** 4 internal weapons bay weapon IDs (0..17, -1 = empty) */
  bayWeapons: [number, number, number, number];
  intelSummary: string[];
  briefingLines: string[];
}

export const REQUIRED_RECON_FILM = 300; // ng $A18C–$A196

export interface FlightOutcomeReport {
  returnedReconFilm: number;
  /** 0 = Safe Base Landing, 1 = Friendly Land Rescue, 2 = Sea Rescue, 3 = Captured/POW */
  outcomeCode: number;
  /** 0 = Alive, 1 = Crash, 2 = Shot Down, 3 = Eject Failure */
  pilotStatus: number;
  endReason: string;
  primaryDestroyed: boolean;
  secondaryDestroyed?: boolean;
  /** Non-primary hostile ground targets destroyed ($CF34) */
  groundKills: number;
  /** Hostile enemy aircraft destroyed ($CF33) */
  airKills: number;
  friendlyHits: number;
  /** Cold War (tension=0) unauthorized attack count */
  roeViolations?: number;
  /** C64 $CF93: total enemy missiles launched at player (selects Officers' Club routine banter pool) */
  missilesFiredAtPlayer?: number;
  /** Display-only radar evasion stealth percentage (0..100%) */
  stealthPercent: number;
  flightTimeSec: number;
  finalX: number;
  finalY: number;
  finalAltFt: number;
}

export interface DebriefEvaluation {
  report: FlightOutcomeReport;
  missionScore: number;
  missionSuccess: boolean;
  promoted: boolean;
  newRank: number;
  awardedMedal: number; // -1 if none, else 0..4
  /** Outcome screen: 'dh' | 'ts' | 'rc' | null */
  outcomeScreen: 'dh' | 'ts' | 'rc' | null;
  /** Press screen: 'gr' | 'gd' | 'bd' */
  pressScreen: 'gr' | 'gd' | 'bd';
  /** Officers club variant: 0 (somber) | 1 (celebration) | 2 (routine) | null (training/KIA) */
  clubVariant: 0 | 1 | 2 | null;
  scoreBreakdown: { label: string; value: string }[];
}

export function createDefaultPilot(callsign = 'MAVERICK'): PilotRecord {
  return {
    callsign: callsign.slice(0, 15).toUpperCase(),
    status: 0,
    rank: 0,
    missionsCompleted: 0,
    totalScore: 0,
    lastScore: 0,
    bestScore: 0,
    medals: [0, 0, 0, 0, 0],
    lastRegion: 0,
    lastTension: 0,
    lastCategory: 0,
    lastQuality: 0,
    lastLandingMode: 1,
  };
}

/** Explicit manual Save/Recall slot matching C64 Option 2 / Option 3 ("STEALTH PILOT") */
const MANUAL_SAVE_KEY = 'f19_stealth_fighter_saved_pilot_v1';
const ROSTER_STORAGE_KEY = 'f19_stealth_fighter_roster_v1';
const SETTINGS_STORAGE_KEY = 'f19_stealth_fighter_settings_v1';

export interface UserSettings {
  musicVolume: number; // 0..1
  sfxVolume: number;   // 0..1
  invertPitch: boolean;
  stickSensitivity: number; // 0.5..1.8
  touchControls?: boolean;
}

export function defaultUserSettings(): UserSettings {
  return { musicVolume: 0.75, sfxVolume: 0.85, invertPitch: false, stickSensitivity: 1.0 };
}

export function loadUserSettings(): UserSettings {
  try {
    const raw = localStorage.getItem(SETTINGS_STORAGE_KEY);
    if (!raw) return defaultUserSettings();
    const p = JSON.parse(raw) as Partial<UserSettings>;
    const d = defaultUserSettings();
    return {
      musicVolume: typeof p.musicVolume === 'number' && Number.isFinite(p.musicVolume) ? Math.max(0, Math.min(1, p.musicVolume)) : d.musicVolume,
      sfxVolume: typeof p.sfxVolume === 'number' && Number.isFinite(p.sfxVolume) ? Math.max(0, Math.min(1, p.sfxVolume)) : d.sfxVolume,
      invertPitch: Boolean(p.invertPitch),
      stickSensitivity: typeof p.stickSensitivity === 'number' && Number.isFinite(p.stickSensitivity) ? Math.max(0.5, Math.min(1.8, p.stickSensitivity)) : d.stickSensitivity,
      ...(typeof p.touchControls === 'boolean' ? { touchControls: p.touchControls } : {}),
    };
  } catch {
    return defaultUserSettings();
  }
}

export function saveUserSettings(settings: UserSettings): boolean {
  try {
    localStorage.setItem(SETTINGS_STORAGE_KEY, JSON.stringify(settings));
    return true;
  } catch {
    return false;
  }
}

function clampInt(val: unknown, min: number, max: number, fallback: number): number {
  const n = typeof val === 'number' ? val : Number(val);
  if (!Number.isFinite(n)) return fallback;
  return Math.max(min, Math.min(max, Math.floor(n)));
}

function normalizePilot(parsed: Partial<PilotRecord>): PilotRecord | null {
  if (!parsed || typeof parsed.callsign !== 'string' || !parsed.callsign.trim()) return null;
  const cleanCallsign = parsed.callsign.trim().slice(0, 15).toUpperCase();
  const base = createDefaultPilot(cleanCallsign);
  return {
    ...base,
    callsign: cleanCallsign,
    rank: clampInt(parsed.rank, 0, 6, base.rank),
    status: clampInt(parsed.status, 0, 2, base.status) as 0 | 1 | 2,
    missionsCompleted: clampInt(parsed.missionsCompleted, 0, 9999, base.missionsCompleted),
    totalScore: clampInt(parsed.totalScore, 0, 10_000_000, base.totalScore),
    lastScore: clampInt(parsed.lastScore, 0, 1_000_000, base.lastScore),
    bestScore: clampInt(parsed.bestScore, 0, 1_000_000, Math.max(base.bestScore, clampInt(parsed.lastScore, 0, 1_000_000, 0))),
    medals:
      Array.isArray(parsed.medals) && parsed.medals.length === 5
        ? (parsed.medals.map((m) => clampInt(m, 0, 9, 0)) as [number, number, number, number, number])
        : [0, 0, 0, 0, 0],
    lastRegion: clampInt(parsed.lastRegion, 0, 4, base.lastRegion),
    lastTension: clampInt(parsed.lastTension, 0, 2, base.lastTension),
    lastCategory: clampInt(parsed.lastCategory, 0, 2, base.lastCategory),
    lastQuality: clampInt(parsed.lastQuality, 0, 2, base.lastQuality),
    lastLandingMode: clampInt(parsed.lastLandingMode, 0, 2, base.lastLandingMode),
  };
}

export function loadPilotRoster(): PilotRecord[] {
  try {
    const raw = localStorage.getItem(ROSTER_STORAGE_KEY);
    const list: PilotRecord[] = [];
    if (raw) {
      const arr = JSON.parse(raw);
      if (Array.isArray(arr)) {
        for (const item of arr) {
          const norm = normalizePilot(item as Partial<PilotRecord>);
          if (norm) list.push(norm);
        }
      }
    }
    const single = loadPilotFromStorage();
    if (single && !list.some((p) => p.callsign === single.callsign)) {
      list.push(single);
      list.sort((a, b) => b.totalScore - a.totalScore || b.missionsCompleted - a.missionsCompleted);
    }
    return list;
  } catch {
    return [];
  }
}

export function upsertPilotInRoster(pilot: PilotRecord): boolean {
  try {
    const roster = loadPilotRoster().filter((p) => p.callsign !== pilot.callsign);
    roster.push({ ...pilot, medals: [...pilot.medals] as [number, number, number, number, number] });
    roster.sort((a, b) => b.totalScore - a.totalScore || b.missionsCompleted - a.missionsCompleted);
    localStorage.setItem(ROSTER_STORAGE_KEY, JSON.stringify(roster.slice(0, 20)));
    return true;
  } catch {
    return false;
  }
}

export function deletePilotFromRoster(callsign: string): boolean {
  try {
    const roster = loadPilotRoster().filter((p) => p.callsign !== callsign);
    localStorage.setItem(ROSTER_STORAGE_KEY, JSON.stringify(roster));
    if (loadPilotFromStorage()?.callsign === callsign) {
      localStorage.removeItem(MANUAL_SAVE_KEY);
    }
    return true;
  } catch {
    return false;
  }
}

export function exportRosterJson(activePilot?: PilotRecord): string {
  const roster = loadPilotRoster();
  if (activePilot && !roster.some((p) => p.callsign === activePilot.callsign)) {
    roster.unshift(activePilot);
  }
  return JSON.stringify({ version: 1, pilots: roster }, null, 2);
}

export function importRosterJson(jsonText: string): { ok: boolean; count: number; pilots: PilotRecord[] } {
  try {
    const parsed = JSON.parse(jsonText) as { pilots?: Partial<PilotRecord>[] } | Partial<PilotRecord>[];
    const list = Array.isArray(parsed) ? parsed : Array.isArray(parsed?.pilots) ? parsed.pilots : [];
    const valid = list.map(normalizePilot).filter((p): p is PilotRecord => p !== null);
    if (valid.length === 0) return { ok: false, count: 0, pilots: [] };
    for (const p of valid) upsertPilotInRoster(p);
    return { ok: true, count: valid.length, pilots: loadPilotRoster() };
  } catch {
    return { ok: false, count: 0, pilots: [] };
  }
}

export function savePilotToStorage(pilot: PilotRecord): boolean {
  try {
    localStorage.setItem(MANUAL_SAVE_KEY, JSON.stringify(pilot));
    return true;
  } catch {
    return false;
  }
}

export function loadPilotFromStorage(): PilotRecord | null {
  try {
    const raw = localStorage.getItem(MANUAL_SAVE_KEY);
    if (!raw) return null;
    return normalizePilot(JSON.parse(raw) as Partial<PilotRecord>);
  } catch {
    return null;
  }
}

export function escapeHtml(str: string): string {
  return str
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;')
    .replace(/'/g, '&#39;');
}
