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
import {
  MEDAL_NAMES,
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
    if (evalResult.clubVariant !== null) this.stages.push('officers_club');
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
    const safeName = escapeHtml(this.pilot.callsign);
    const isLast = this.stageIdx === this.stages.length - 1;
    const nextLabel = isLast
      ? this.isQuickFlight
        ? 'RETURN TO PILOT ROSTER (SANDBOX) &rarr;'
        : 'RETURN TO PILOT ROSTER &rarr;'
      : 'CONTINUE &rarr;';

    if (stage === 'outcome') {
      const title =
        this.evalResult.outcomeScreen === 'dh'
          ? 'PILOT LOST IN ACTION (DH)'
          : this.evalResult.outcomeScreen === 'ts'
            ? 'PILOT CAPTURED — POW (TS)'
            : 'SEARCH & RESCUE RECOVERY (RC)';
      this.overlay.innerHTML = `
        <div class="c64-panel" style="left:10%; bottom:7%; width:80%;">
          <h2>${title}</h2>
          <div>${escapeHtml(r.endReason)}</div>
          <div style="color:#75cec8; font-size:0.9em; margin-top:4px;">
            Flight Time: ${Math.floor(r.flightTimeSec / 60)}m ${r.flightTimeSec % 60}s &bull; Stealth: ${r.stealthPercent}% Undetected
          </div>
          <div class="c64-btn-row">
            <button class="c64-btn primary" id="btn-debrief-next">${nextLabel}</button>
          </div>
        </div>
      `;
    } else if (stage === 'press') {
      const headline =
        this.evalResult.pressScreen === 'gr'
          ? `MEMORIAL SERVICE FOR ${safeName}`
          : this.evalResult.pressScreen === 'gd'
            ? `OPERATION ${this.mission.codeName} DEEMED A SUCCESS!`
            : `OPERATION ${this.mission.codeName} FALLS SHORT OF OBJECTIVES`;
      this.overlay.innerHTML = `
        <div class="c64-panel" style="left:6%; bottom:5%; width:88%;">
          <h2>${headline}${this.isQuickFlight ? ' (QUICK FLIGHT)' : ''}</h2>
          <div style="display:grid; grid-template-columns: 1fr auto; gap:2px 12px; font-size:0.86em;">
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
      const promoLine = this.evalResult.promoted
        ? `<div class="c64-badge">PROMOTED TO ${RANK_NAMES[this.evalResult.newRank].toUpperCase()}!</div>`
        : `<div>CURRENT RANK: ${RANK_NAMES[this.evalResult.newRank].toUpperCase()}</div>`;
      const medalLine =
        this.evalResult.awardedMedal >= 0
          ? `<div style="color:#edf171; font-weight:bold;">DECORATION AWARDED: ${MEDAL_NAMES[this.evalResult.awardedMedal].toUpperCase()}!</div>`
          : `<div style="color:#8b95aa;">No new decoration awarded on this sortie.</div>`;

      this.overlay.innerHTML = `
        <div class="c64-panel" style="left:8%; bottom:5%; width:84%;">
          <h2>CAREER RECORD &amp; CITATIONS &mdash; ${safeName}</h2>
          ${promoLine}
          ${medalLine}
          <div style="font-size:0.88em; color:#75cec8; margin-top:4px;">
            Career Total: ${this.pilot.totalScore} pts &bull; Missions: ${this.pilot.missionsCompleted}
            ${this.isQuickFlight ? ' (Quick Flight does not modify saved career)' : ''}
          </div>
          <div class="c64-btn-row">
            <button class="c64-btn primary" id="btn-debrief-next">${nextLabel}</button>
          </div>
        </div>
      `;
    } else {
      const clubText =
        this.evalResult.clubVariant === 1
          ? "OFFICERS' CLUB — TOASTING YOUR PROMOTION & DECORATION!"
          : this.evalResult.clubVariant === 2
            ? "OFFICERS' CLUB — ANOTHER SUCCESSFUL STEALTH SORTIE IN THE BOOKS."
            : "OFFICERS' CLUB — A QUIET NIGHT AFTER A ROUGH MISSION.";
      this.overlay.innerHTML = `
        <div class="c64-panel" style="left:10%; bottom:6%; width:80%;">
          <h2>${clubText}</h2>
          <div class="c64-btn-row">
            <button class="c64-btn primary" id="btn-debrief-next">${nextLabel}</button>
          </div>
        </div>
      `;
    }

    this.overlay.querySelector('#btn-debrief-next')?.addEventListener('click', () => this.advance());
  }
}
