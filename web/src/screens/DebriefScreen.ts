/**
 * Stage 3: Complete Post-Mission Debriefing Sequence (`docs/GAME_FLOW.md` §3)
 *
 * Steps through the exact verified C64 `ng.asm` screens:
 *   1. Pilot Outcome Screen (`dh` Crash/Death, `ts` Captured/POW, `rc` Rescue — skipped in Training or safe landing)
 *   2. Press Debriefing (`gr` Memorial, `gd` Good News, `bd` Bad News) + exact C64 score breakdown
 *   3. Rank & Medal Ceremony (`r0`-`r6` composited live with `l0`-`l4` in upper-left 160x128 pane)
 *   4. Officers' Club (`bq_0` somber, `bq_1` celebration, `bq_2` routine banter — combat survivors only)
 */

import type { GameAssets } from '../assets';
import type { SidAudioEngine } from '../audio/sidAudio';
import { drawC64Text } from '../sim/c64Font';
import {
  MEDAL_NAMES,
  RANK_ABBR,
  RANK_NAMES,
  escapeHtml,
  type DebriefEvaluation,
  type GeneratedMission,
  type PilotRecord,
} from '../state/types';

type DebriefStage = 'outcome' | 'press' | 'rank_medal' | 'officers_club';

export class DebriefScreen {
  private stages: DebriefStage[] = [];
  private stageIdx = 0;
  private selectedClubBanter = '';

  constructor(
    private assets: GameAssets,
    private audio: SidAudioEngine,
    private overlay: HTMLElement,
    private pilot: PilotRecord,
    private mission: GeneratedMission,
    private evalResult: DebriefEvaluation,
    private isQuickFlight: boolean,
    private onComplete: () => void
  ) {
    if (evalResult.outcomeScreen) this.stages.push('outcome');
    this.stages.push('press');
    this.stages.push('rank_medal');
    if (evalResult.clubVariant !== null) {
      this.stages.push('officers_club');
      this.selectedClubBanter = this.pickClubBanter();
    }
  }

  /** Selects authentic Officers' Club banter directly from `data/extract/ng` (`ng.asm:$A635-$A6D5`). */
  private pickClubBanter(): string {
    const club = this.assets.debriefData.officers_club;
    if (this.evalResult.newRank === 6) return club.general;
    if (this.pilot.missionsCompleted >= 99) return club.retire_99;

    if (this.evalResult.clubVariant === 1) {
      const pool = club.celebration;
      return pool[Math.floor(Math.random() * pool.length)] ?? '';
    }
    if (this.evalResult.clubVariant === 2) {
      const pool = club.routine;
      // Verified ng.asm:$A670-$A678: checks $CF93 (missiles fired at player) >= 2 -> intense combat pool [5..9] vs quiet [0..4]
      const intenseCombat = (this.evalResult.report.missilesFiredAtPlayer ?? 0) >= 2;
      const start = intenseCombat ? Math.min(5, Math.max(0, pool.length - 5)) : 0;
      const span = Math.min(5, pool.length - start);
      return pool[start + Math.floor(Math.random() * Math.max(1, span))] ?? '';
    }
    const pool = club.somber;
    return pool[Math.floor(Math.random() * pool.length)] ?? '';
  }

  private rankedPilotName(): string {
    // Authentic C64 ng.asm:$A591-$A598: narrative & promotion citation refer to the pilot's pre-promotion rank
    const displayRank = this.evalResult.promoted
      ? Math.max(0, this.evalResult.newRank - 1)
      : this.pilot.rank;
    const abbr = RANK_ABBR[displayRank] ?? '2nd Lt.';
    return `${abbr} ${this.pilot.callsign}`;
  }

  /** Builds authentic C64 Press Debriefing narrative from `ng.asm:$A379-$A4F4`. */
  private buildPressNarrative(): string {
    const p = this.assets.debriefData.press_phrases;
    const r = this.evalResult.report;
    const name = this.rankedPilotName();
    const ok = this.evalResult.missionSuccess;
    const sentences: string[] = [];

    if (this.mission.config.region === 0 && r.pilotStatus !== 0) {
      const prefix = (p.training_real_prefix ?? 'If this had been a REAL mission,').trimEnd();
      sentences.push(`${prefix} ${name} ${p.training_would_be_dead} ${ok ? p.mission_success : p.mission_failed}`);
    } else if (r.pilotStatus !== 0) {
      sentences.push(`${name} ${ok ? p.kia_success : p.kia_failed}`);
    } else if (r.outcomeCode === 3) {
      // Verified ng.asm:$A3C8-$A3D9: POW narrative stands alone without mission_success/mission_failed suffix
      sentences.push(`${p.pow_prefix} ${name} ${p.pow_suffix}`);
    } else if (r.outcomeCode === 1 || r.outcomeCode === 2) {
      sentences.push(`${name} ${ok ? p.eject_success : p.eject_failed}`);
    } else {
      sentences.push(`${name} ${ok ? p.landed_success : p.landed_failed}`);
    }

    const totalAirKills = r.airKills + (this.mission.isAirToAir && r.primaryDestroyed ? 1 : 0);
    if (totalAirKills === 1) {
      sentences.push(p.one_air_kill);
    } else if (totalAirKills >= 5) {
      sentences.push(`${p.ace_prefix} ${totalAirKills} ${p.ace_suffix}`);
    } else if (totalAirKills > 1) {
      sentences.push(`${totalAirKills} ${p.multi_air_kills}`);
    }

    // Additional ground target commentary: Cold War UN fallout ($A4C8) vs Limited/Conventional War USAF praise ($A492)
    const extraGround = r.groundKills + (r.secondaryDestroyed ? 1 : 0);
    if (this.mission.config.region > 0 && extraGround > 0) {
      if (this.mission.config.tension === 0) {
        if (extraGround === 1) {
          sentences.push(p.ground_cold_one);
        } else {
          sentences.push(`${extraGround} ${p.ground_cold_multi}`);
        }
      } else {
        const warPre = (p.ground_war_prefix ?? 'USAF command appreciated the effort put forth to hit the').trimEnd();
        const warSuf =
          extraGround === 1
            ? (p.ground_war_one_suffix ?? 'additional ground target.').trimStart()
            : `${extraGround} ${(p.ground_war_multi_suffix ?? 'additional ground targets.').trimStart()}`;
        sentences.push(`${warPre} ${warSuf}`);
      }
    }

    return sentences.join(' ');
  }

  public mount(): void {
    this.stageIdx = 0;
    this.overlay.classList.add('interactive');
    this.renderUi();
  }

  public unmount(): void {
    this.overlay.innerHTML = '';
    this.overlay.classList.remove('interactive');
  }

  public onKeyDown(e: KeyboardEvent): void {
    if (e.key === 'Enter' || e.key === ' ') {
      e.preventDefault();
      this.advance();
    }
  }

  private advance(): void {
    this.audio.playBeep(760, 0.06);
    if (this.stageIdx + 1 < this.stages.length) {
      this.stageIdx += 1;
      this.renderUi();
    } else {
      this.onComplete();
    }
  }

  public renderCanvas(ctx: CanvasRenderingContext2D, w: number, h: number): void {
    ctx.imageSmoothingEnabled = false;
    ctx.fillStyle = '#000';
    ctx.fillRect(0, 0, w, h);

    const stage = this.stages[this.stageIdx];
    if (stage === 'outcome' && this.evalResult.outcomeScreen) {
      const img = this.assets.images[this.evalResult.outcomeScreen];
      if (img) ctx.drawImage(img, 0, 0, w, h);
      // Authentic ng.asm:$BB6E-$BB8B: print "<Rank Abbr> <Callsign>," directly into blank row 6 of TASS (`ts`)!
      if (this.evalResult.outcomeScreen === 'ts') {
        const sx = w / 320;
        const sy = h / 200;
        drawC64Text(
          ctx,
          this.assets.c64Charset,
          `${this.rankedPilotName()},`,
          w * 0.5,
          49 * sy,
          '#000000',
          sx * 1.0,
          sy * 1.0,
          'center',
          'ui'
        );
      }
    } else if (stage === 'press') {
      const img = this.assets.images[this.evalResult.pressScreen];
      if (img) ctx.drawImage(img, 0, 0, w, h);
    } else if (stage === 'rank_medal') {
      const rImg = this.assets.images[`r${this.evalResult.newRank}`];
      if (rImg) ctx.drawImage(rImg, 0, 0, w, h);
      if (this.evalResult.awardedMedal >= 0) {
        const lImg = this.assets.images[`l${this.evalResult.awardedMedal}`];
        if (lImg) {
          ctx.drawImage(lImg, 0, 0, 160, 128, 0, 0, w * 0.5, h * 0.64);
        }
      }
    } else if (stage === 'officers_club' && this.evalResult.clubVariant !== null) {
      const img = this.assets.images[`bq_${this.evalResult.clubVariant}`];
      if (img) ctx.drawImage(img, 0, 0, w, h);
    }
  }

  private renderUi(): void {
    const stage = this.stages[this.stageIdx];
    const r = this.evalResult.report;
    const safeName = escapeHtml(this.rankedPilotName());
    const isLast = this.stageIdx === this.stages.length - 1;
    const nextLabel = isLast
      ? this.isQuickFlight
        ? 'RETURN TO PILOT ROSTER (SANDBOX) &rarr;'
        : 'RETURN TO PILOT ROSTER &rarr;'
      : 'CONTINUE &rarr;';

    if (stage === 'outcome') {
      if (this.evalResult.outcomeScreen === 'rc' || this.evalResult.outcomeScreen === 'ts') {
        // Let authentic raster-split `rc` OV-22 Osprey text (rows 20..24) and `ts` TASS newspaper show unobstructed!
        this.overlay.innerHTML = `
          <div style="position:absolute; right:3%; top:3%; display:flex; align-items:center; gap:8px;">
            <span style="background:rgba(0,0,0,0.75); color:#75cec8; padding:3px 7px; font-size:0.78em; border:1px solid #75cec8;">
              ${Math.floor(r.flightTimeSec / 60)}m ${r.flightTimeSec % 60}s &bull; Stealth ${r.stealthPercent}%
            </span>
            <button class="c64-btn primary" id="btn-debrief-next">${nextLabel}</button>
          </div>
        `;
      } else {
        const deathCause = this.assets.debriefData.death_causes[String(r.pilotStatus)] ?? r.endReason;
        this.overlay.innerHTML = `
          <div class="c64-panel" style="left:8%; bottom:6%; width:84%;">
            <h2>PILOT LOST IN ACTION (DH)</h2>
            <div style="color:#edf171; line-height:1.35;">${escapeHtml(deathCause)}</div>
            <div style="color:#b8c7ff; font-size:0.86em; margin-top:4px;">${escapeHtml(r.endReason)}</div>
            <div style="color:#75cec8; font-size:0.86em; margin-top:4px;">
              Flight Time: ${Math.floor(r.flightTimeSec / 60)}m ${r.flightTimeSec % 60}s &bull; Stealth: ${r.stealthPercent}% Undetected
            </div>
            <div class="c64-btn-row">
              <button class="c64-btn primary" id="btn-debrief-next">${nextLabel}</button>
            </div>
          </div>
        `;
      }
    } else if (stage === 'press') {
      const headline =
        this.evalResult.pressScreen === 'gr'
          ? `MEMORIAL SERVICE FOR ${safeName}`
          : this.evalResult.pressScreen === 'gd'
            ? `OPERATION ${this.mission.codeName} DEEMED A SUCCESS!`
            : `OPERATION ${this.mission.codeName} FALLS SHORT OF OBJECTIVES`;
      const narrative = this.buildPressNarrative();
      this.overlay.innerHTML = `
        <div class="c64-panel" style="left:5%; bottom:4%; width:90%;">
          <h2>${headline}${this.isQuickFlight ? ' (QUICK FLIGHT)' : ''}</h2>
          <div style="color:#edf171; font-size:0.85em; line-height:1.35; margin-bottom:6px;">
            ${escapeHtml(narrative)}
          </div>
          <div style="display:grid; grid-template-columns: 1fr auto; gap:2px 12px; font-size:0.82em;">
            ${this.evalResult.scoreBreakdown
              .map(
                (row, i) => `
              <div style="${i === this.evalResult.scoreBreakdown.length - 1 ? 'color:#edf171;font-weight:bold' : ''}">${escapeHtml(row.label)}</div>
              <div style="text-align:right; ${i === this.evalResult.scoreBreakdown.length - 1 ? 'color:#a9ff9f;font-weight:bold' : ''}">${escapeHtml(row.value)}</div>`
              )
              .join('')}
          </div>
          <div class="c64-btn-row">
            <button class="c64-btn primary" id="btn-debrief-next">${nextLabel}</button>
          </div>
        </div>
      `;
    } else if (stage === 'rank_medal') {
      const db = this.assets.debriefData;
      const promoCitation =
        this.evalResult.promoted && this.evalResult.newRank >= 1
          ? db.rank_promotions[this.evalResult.newRank - 1] ?? `was promoted to ${RANK_NAMES[this.evalResult.newRank]}.`
          : db.rank_unchanged;
      const promoLine = this.evalResult.promoted
        ? `<div class="c64-badge">PROMOTED TO ${RANK_NAMES[this.evalResult.newRank].toUpperCase()}!</div>
           <div style="color:#a9ff9f; font-size:0.88em; margin-top:3px;">${safeName} ${escapeHtml(promoCitation)}</div>`
        : `<div>CURRENT RANK: ${RANK_NAMES[this.evalResult.newRank].toUpperCase()} &mdash; <span style="color:#b8c7ff;">${safeName} ${escapeHtml(promoCitation)}</span></div>`;

      const medalCitation =
        this.evalResult.awardedMedal >= 0
          ? db.medal_citations[this.evalResult.awardedMedal] ?? ''
          : '';
      const medalLine =
        this.evalResult.awardedMedal >= 0
          ? `<div style="color:#edf171; font-weight:bold; margin-top:5px;">DECORATION: ${MEDAL_NAMES[this.evalResult.awardedMedal].toUpperCase()}</div>
             <div style="color:#edf171; font-size:0.86em; line-height:1.3;">${safeName} ${escapeHtml(medalCitation)}</div>`
          : `<div style="color:#8b95aa; margin-top:4px;">No new decoration awarded on this sortie.</div>`;

      this.overlay.innerHTML = `
        <div class="c64-panel" style="left:6%; bottom:4%; width:88%;">
          <h2>CAREER RECORD &amp; CITATIONS &mdash; ${safeName}</h2>
          ${promoLine}
          ${medalLine}
          <div style="font-size:0.86em; color:#75cec8; margin-top:5px;">
            Career Total: ${this.pilot.totalScore} pts &bull; Missions: ${this.pilot.missionsCompleted}
            ${this.isQuickFlight ? ' (Quick Flight does not modify saved career)' : ''}
          </div>
          <div class="c64-btn-row">
            <button class="c64-btn primary" id="btn-debrief-next">${nextLabel}</button>
          </div>
        </div>
      `;
    } else {
      const clubHeader =
        this.evalResult.clubVariant === 1
          ? "OFFICERS' CLUB — CELEBRATION"
          : this.evalResult.clubVariant === 2
            ? "OFFICERS' CLUB — POST-FLIGHT DEBRIEF"
            : "OFFICERS' CLUB — QUIET EVENING";
      const banterHtml = this.selectedClubBanter
        .split('\n')
        .filter((line) => line.trim().length > 0)
        .map((line) => `<div>${escapeHtml(line)}</div>`)
        .join('');
      this.overlay.innerHTML = `
        <div class="c64-panel" style="left:8%; bottom:5%; width:84%;">
          <h2>${clubHeader}</h2>
          <div style="color:#edf171; font-size:0.92em; line-height:1.4; margin:4px 0;">
            ${banterHtml}
          </div>
          <div class="c64-btn-row">
            <button class="c64-btn primary" id="btn-debrief-next">${nextLabel}</button>
          </div>
        </div>
      `;
    }

    this.overlay.querySelector('#btn-debrief-next')?.addEventListener('click', () => this.advance());
  }
}
