/**
 * Exact verified C64 debriefing scoring, career rank promotion, medal award,
 * and Officers' Club branching rules from `disasm/ng.asm` ($A160-$A97D, $BABC-$BDF3).
 */

import { REQUIRED_RECON_FILM } from './types';
import type {
  DebriefEvaluation,
  FlightOutcomeReport,
  GeneratedMission,
  PilotRecord,
} from './types';

// Exact C64 tables from ng.asm ($A922-$A965, $A846)
const PRIMARY_PTS = [125, 100, 100] as const; // D_A922
const AIR_KILL_PTS = [10, 16, 16] as const; // D_A925 ($CF33 = air kills)
const GROUND_KILL_PTS = [10, 24, 24] as const; // D_A92B ($CF34 = hostile ground kills)
const FRIENDLY_PENALTY = [45, 40, 40] as const; // D_A931/$A934 ($CF35)

const MULT_TENSION = [8, 10, 12] as const; // D_A93C
const MULT_REGION_COMBAT = [8, 8, 10, 12, 13] as const; // D_A937 (1..4: Libya, PG, NC, CE)
const MULT_TRAINING_CAT = [1, 2, 2] as const; // D_A941 (replaces BOTH region & category when region==0)
const MULT_CATEGORY = [7, 9] as const; // D_A93F (0=Air-Air, 1=Strike)
const MULT_QUALITY = [8, 10, 12] as const; // D_A944
const MULT_LANDING = [8, 10, 12] as const; // D_A947
const MULT_OUTCOME = [8, 6, 4, 2] as const; // D_A94A (0=Safe, 1=Land Rescue, 2=Sea Rescue, 3=POW/KIA)

// Career Rank Promotion Rules (target rank 1..6)
const PROMO_MIN_MISSIONS = [2, 5, 10, 20, 40, 99] as const; // D_A94E
const PROMO_MIN_SCORE = [40, 150, 330, 725, 1600, 2200] as const; // D_A954/$A95A
const PROMO_MIN_AVG = [15, 20, 23, 26, 28, 22] as const; // D_A960

// Medal thresholds (0=Airman's Medal .. 4=Medal of Honor)
const MEDAL_BASE_SCORE = [30, 70, 115, 165, 220] as const; // D_A846

function mulOver8(val: number, num: number): number {
  return Math.floor((val * num) / 8);
}

export function evaluateDebriefing(
  pilot: PilotRecord,
  mission: GeneratedMission,
  report: FlightOutcomeReport
): DebriefEvaluation {
  const { region, tension, category, enemyQuality, landingMode } = mission.config;
  const x = Math.max(0, Math.min(2, tension));

  const missionSuccess = mission.isRecon
    ? report.pilotStatus === 0 && report.outcomeCode === 0 && report.returnedReconFilm >= REQUIRED_RECON_FILM
    : report.primaryDestroyed;
  const primaryPts = missionSuccess ? PRIMARY_PTS[x] : 0;
  const secondaryPts = report.secondaryDestroyed ? GROUND_KILL_PTS[x] : 0;
  const airPts = report.airKills * AIR_KILL_PTS[x];
  const groundPts = report.groundKills * GROUND_KILL_PTS[x];
  const friendlyDed = report.friendlyHits * FRIENDLY_PENALTY[x];
  const roeDed = (report.roeViolations ?? 0) * 15;

  let score = Math.max(0, primaryPts + secondaryPts + airPts + groundPts - friendlyDed - roeDed);
  const baseScore = score;

  const tMult = MULT_TENSION[x];
  const rMult =
    region === 0
      ? MULT_TRAINING_CAT[Math.min(2, category)]
      : MULT_REGION_COMBAT[Math.min(4, region)];
  const cMult = MULT_CATEGORY[Math.min(1, category)];
  const qMult = MULT_QUALITY[Math.min(2, enemyQuality)];
  const lMult = MULT_LANDING[Math.min(2, landingMode)];
  const oMult = MULT_OUTCOME[Math.min(3, report.outcomeCode)];
  // 7th multiplier ($CFBD = mission min-fuel/distance rating from br.asm:$5CC5, ng.asm:$A240-$A25F)
  const fMult =
    mission.minFuelRating >= 115
      ? 11
      : mission.minFuelRating >= 90
        ? 10
        : mission.minFuelRating >= 70
          ? 9
          : 8;

  score = mulOver8(score, tMult);
  if (region === 0) {
    // Verified ng.asm:$A1FF-$A21C: Training applies D_A941[cat] ONLY, skipping both D_A937 & D_A93F
    score = mulOver8(score, rMult);
  } else {
    score = mulOver8(score, rMult);
    score = mulOver8(score, cMult);
  }
  score = mulOver8(score, qMult);
  score = mulOver8(score, lMult);
  score = mulOver8(score, oMult);
  score = mulOver8(score, fMult);

  // CRITICAL verified ng.asm:$A262: final >> 3 (/ 8) into internal career/medal score scale!
  score = Math.floor(score / 8);

  // Pilot outcome screen (DH / TS / RC): skipped entirely in Training (ng.asm:$A364)
  let outcomeScreen: 'dh' | 'ts' | 'rc' | null = null;
  if (region !== 0) {
    if (report.pilotStatus !== 0) {
      outcomeScreen = 'dh';
    } else if (report.outcomeCode === 3) {
      outcomeScreen = 'ts';
    } else if (report.outcomeCode === 1 || report.outcomeCode === 2) {
      outcomeScreen = 'rc';
    }
  }

  // Press debriefing screen (GR / GD / BD, ng.asm:$A4F7-$A534)
  let pressScreen: 'gr' | 'gd' | 'bd' = 'bd';
  if (report.pilotStatus !== 0 && region !== 0) {
    pressScreen = 'gr';
  } else if (report.pilotStatus === 0 && missionSuccess) {
    pressScreen = 'gd';
  }

  // Medal award check (ng.asm:$A7F4-$A84F, highest to lowest 4..0)
  let awardedMedal = -1;
  if (score > 0) {
    for (let m = 4; m >= 0; m--) {
      const prior = pilot.medals[m];
      if (m === 4 && prior > 0) continue; // Congressional Medal of Honor once only
      if (prior >= 9) continue;
      const base = MEDAL_BASE_SCORE[m];
      const threshold = base + Math.floor((prior * base * 9) / 8);
      if (score >= threshold) {
        awardedMedal = m;
        break;
      }
    }
  }

  // Promotion check (ng.asm:$A31F-$A363: increments missionsCompleted on all sorties)
  const nextMissions = pilot.missionsCompleted + 1;
  const nextTotal = pilot.totalScore + score;
  const nextAvg = nextMissions > 0 ? Math.floor(nextTotal / nextMissions) : 0;
  let promoted = false;
  let newRank = pilot.rank;

  if (score > 0 && pilot.rank < 6) {
    const idx = pilot.rank;
    if (
      nextMissions >= PROMO_MIN_MISSIONS[idx] &&
      nextTotal >= PROMO_MIN_SCORE[idx] &&
      nextAvg >= PROMO_MIN_AVG[idx]
    ) {
      promoted = true;
      newRank = pilot.rank + 1;
    }
  }

  // Officers' Club branch (combat survivors only, ng.asm:$A61D-$A705)
  let clubVariant: 0 | 1 | 2 | null = null;
  if (region > 0 && report.pilotStatus === 0) {
    if (newRank === 6 || nextMissions >= 99 || promoted || awardedMedal >= 0) {
      clubVariant = 1; // Celebration (bq_1)
    } else if (missionSuccess && report.outcomeCode !== 3) {
      clubVariant = 2; // Routine banter (bq_2)
    } else {
      clubVariant = 0; // Somber (bq_0)
    }
  }

  const multLabel =
    region === 0
      ? `Ten ${tMult}/8 · Trn ${rMult}/8 · Qual ${qMult}/8 · Land ${lMult}/8 · Out ${oMult}/8 · Dist ${fMult}/8 · ÷8`
      : `Ten ${tMult}/8 · Reg ${rMult}/8 · Cat ${cMult}/8 · Qual ${qMult}/8 · Land ${lMult}/8 · Out ${oMult}/8 · Dist ${fMult}/8 · ÷8`;

  const scoreBreakdown: { label: string; value: string }[] = [
    { label: 'Primary Objective', value: missionSuccess ? `+${primaryPts}` : '0 (MISSED)' },
    ...(report.secondaryDestroyed
      ? [{ label: 'Secondary Objective', value: `+${secondaryPts}` }]
      : []),
    { label: `Air-to-Air Kills (${report.airKills})`, value: `+${airPts}` },
    { label: `Ground Kills (${report.groundKills})`, value: `+${groundPts}` },
    ...(report.friendlyHits > 0
      ? [{ label: `Friendly Fire (${report.friendlyHits})`, value: `-${friendlyDed}` }]
      : []),
    ...((report.roeViolations ?? 0) > 0
      ? [{ label: `Cold War ROE Violations (${report.roeViolations})`, value: `-${roeDed}` }]
      : []),
    { label: 'Base Combat Score', value: `${baseScore}` },
    { label: 'C64 Multipliers', value: multLabel },
    { label: 'Stealth Performance (Display)', value: `${report.stealthPercent}% UNDETECTED` },
    { label: 'TOTAL MISSION SCORE', value: `${score} (${score * 10} DISPLAY PTS)` },
  ];

  return {
    report,
    missionScore: score,
    missionSuccess,
    promoted,
    newRank,
    awardedMedal,
    outcomeScreen,
    pressScreen,
    clubVariant,
    scoreBreakdown,
  };
}

export function applyDebriefToPilot(
  pilot: PilotRecord,
  mission: GeneratedMission,
  evalResult: DebriefEvaluation
): void {
  pilot.missionsCompleted += 1;
  pilot.totalScore += evalResult.missionScore;
  pilot.lastScore = evalResult.missionScore;
  if (evalResult.missionScore > pilot.bestScore) {
    pilot.bestScore = evalResult.missionScore;
  }
  if (evalResult.awardedMedal >= 0) {
    pilot.medals[evalResult.awardedMedal] += 1;
  }
  if (evalResult.promoted) {
    pilot.rank = evalResult.newRank;
  }

  if (mission.config.region !== 0 && evalResult.report.pilotStatus !== 0) {
    pilot.status = 1; // KIA
  } else if (pilot.missionsCompleted >= 99) {
    pilot.status = 2; // Retired
  } else {
    pilot.status = 0;
  }
}
