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
  /** Non-primary hostile ground targets destroyed ($CF34) */
  groundKills: number;
  /** Hostile enemy aircraft destroyed ($CF33) */
  airKills: number;
  friendlyHits: number;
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
    const parsed = JSON.parse(raw) as Partial<PilotRecord>;
    if (!parsed || typeof parsed.callsign !== 'string') return null;
    return {
      ...createDefaultPilot(parsed.callsign),
      ...parsed,
      medals:
        Array.isArray(parsed.medals) && parsed.medals.length === 5
          ? (parsed.medals as [number, number, number, number, number])
          : [0, 0, 0, 0, 0],
    };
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
