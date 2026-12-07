/**
 * Stage 2: Authentic Side 1 Pre-Flight Menus (`docs/GAME_FLOW.md` §2)
 *
 * Uses the real decoded C64 VIC-II character screens (`cl`, `nb`, `cb`, `am`) and
 * theater minimaps (`m0`–`m4`):
 *   - Pilot Clipboard (`cl`): New Pilot, Save/Recall (`localStorage`), Begin Mission
 *     (shows `lastScore` & `bestScore`, HTML-escaped callsign, JS KIA lockout guard)
 *   - 5-Step Mission Setup (`cl`) with keyboard & mouse support
 *   - Mission Notebook Hub (`nb`)
 *   - Mission & Intelligence Briefings (`cb` + `m0`–`m4` minimap)
 *   - 4-Bay Weapons Loadout (`am`): all 18 C64 weapons (fixed `guided_air_to_ground`,
 *     1-camera uniqueness rule, live 10,000 + 1,500/tank lbs fuel display!)
 */

import type { GameAssets } from '../assets';
import type { SidAudioEngine } from '../audio/sidAudio';
import { getWeaponRangeSpec } from '../sim/combatAndStealth';
import { worldToMapPx } from '../sim/cockpit';
import { missionGroundTargets, missionWaypoints } from '../sim/simState';
import { generateMission } from '../state/missionGen';
import {
  LANDING_MODE_NAMES,
  MEDAL_NAMES,
  QUALITY_NAMES,
  RANK_NAMES,
  REGION_NAMES,
  TENSION_NAMES,
  createDefaultPilot,
  deletePilotFromRoster,
  escapeHtml,
  exportRosterJson,
  importRosterJson,
  loadPilotFromStorage,
  loadPilotRoster,
  savePilotToStorage,
  type GeneratedMission,
  type MissionSetupConfig,
  type PilotRecord,
} from '../state/types';

export type PreFlightView =
  | 'pilot_clipboard'
  | 'roster'
  | 'notebook_hub'
  | 'planner'
  | 'quiz'
  | 'mission_setup'
  | 'mission_brief'
  | 'intel_brief'
  | 'arming';

export class PreFlightScreens {
  private view: PreFlightView = 'pilot_clipboard';
  private setupConfig: MissionSetupConfig;
  private quizCorrect = 0;
  private quizTotal = 0;
  private quizStreak = 0;
  private quizRaf: number | null = null;
  private setupStep = 0; // 0..4
  private selectedBay = 0; // 0..3
  private statusFlash = '';
  private editingCallsign = false;

  constructor(
    private assets: GameAssets,
    private audio: SidAudioEngine,
    private overlay: HTMLElement,
    private getPilot: () => PilotRecord,
    private setPilot: (p: PilotRecord) => void,
    private getMission: () => GeneratedMission | null,
    private setMission: (m: GeneratedMission) => void,
    private onLaunchFlight: (m: GeneratedMission) => void
  ) {
    this.setupConfig = this.configFromPilot(this.getPilot());
  }

  private configFromPilot(p: PilotRecord): MissionSetupConfig {
    return {
      region: p.lastRegion,
      tension: p.lastTension,
      category: p.lastCategory,
      enemyQuality: p.lastQuality,
      landingMode: p.lastLandingMode,
    };
  }

  public mount(initialView: PreFlightView = 'pilot_clipboard'): void {
    this.view = initialView;
    this.setupConfig = this.configFromPilot(this.getPilot());
    this.statusFlash = '';
    this.editingCallsign = false;
    this.overlay.classList.add('interactive');
    this.renderUi();
  }

  private stopQuizAnim(): void {
    if (this.quizRaf !== null) {
      cancelAnimationFrame(this.quizRaf);
      this.quizRaf = null;
    }
  }

  public unmount(): void {
    this.stopQuizAnim();
    this.overlay.innerHTML = '';
    this.overlay.classList.remove('interactive');
  }

  public onKeyDown(e: KeyboardEvent): void {
    if (this.editingCallsign) return;
    if (this.view === 'planner') {
      if (e.key === 'Escape') {
        this.view = 'mission_brief';
        this.renderUi();
      }
      return;
    }
    if (this.view === 'quiz') {
      if (e.key === 'Escape') {
        this.stopQuizAnim();
        this.audio.playBeep(520, 0.05);
        this.view = 'pilot_clipboard';
        this.renderUi();
        return;
      }
      if (e.key >= '1' && e.key <= '4') {
        const btns = this.overlay.querySelectorAll<HTMLButtonElement>('[data-answer]');
        const btn = btns[Number(e.key) - 1];
        if (btn && !btn.disabled) btn.click();
        return;
      }
      if (e.key === 'Enter' || e.key === ' ') {
        const next = this.overlay.querySelector<HTMLButtonElement>('#quiz-next');
        if (next && !next.hidden) {
          e.preventDefault();
          next.click();
        }
        return;
      }
      return;
    }
    if (e.key === 'Escape') {
      if (
        this.view === 'mission_brief' ||
        this.view === 'intel_brief' ||
        this.view === 'arming' ||
        this.view === 'mission_setup' ||
        this.view === 'roster'
      ) {
        this.audio.playBeep(520, 0.05);
        this.view = 'pilot_clipboard';
        this.renderUi();
      }
      return;
    }

    // Keyboard shortcuts across pre-flight screens
    if (this.view === 'pilot_clipboard') {
      if (e.key === '4' || e.key === 'Enter') {
        if (this.getPilot().status !== 0) return;
        this.audio.playBeep(760, 0.06);
        this.setupStep = 0;
        this.view = 'mission_setup';
        this.renderUi();
      } else if (e.key === '5') {
        this.view = 'quiz';
        this.renderUi();
      } else if (e.key === '6') {
        this.view = 'roster';
        this.renderUi();
      } else if (e.key === '1') {
        e.preventDefault();
        this.editingCallsign = true;
        this.renderUi();
      } else if (e.key === '2') {
        this.saveCurrentPilot();
        this.audio.playBeep(760, 0.06);
        this.renderUi();
      } else if (e.key === '3') {
        const loaded = loadPilotFromStorage();
        if (loaded) {
          this.setPilot(loaded);
          this.setupConfig = this.configFromPilot(loaded);
          this.statusFlash = `RECALLED "${loaded.callsign}" (${RANK_NAMES[loaded.rank]}).`;
        } else {
          this.statusFlash = 'NO SAVED PILOT RECORD FOUND.';
        }
        this.audio.playBeep(760, 0.06);
        this.renderUi();
      }
    } else if (this.view === 'notebook_hub') {
      const nbMap: Record<string, string> = {
        '1': 'mission_brief',
        '2': 'intel_brief',
        '3': 'planner',
        '4': 'arming',
        '5': 'new_mission',
        '6': 'roster',
      };
      if (e.key === 'Enter' || e.key === ' ') {
        e.preventDefault();
        (this.overlay.querySelector('[data-nb="mission_brief"]') as HTMLElement | null)?.click();
      } else if (nbMap[e.key]) {
        (this.overlay.querySelector(`[data-nb="${nbMap[e.key]}"]`) as HTMLElement | null)?.click();
      }
    } else if (this.view === 'mission_setup') {
      if (e.key === 'Enter' || e.key === ' ') {
        e.preventDefault();
        (this.overlay.querySelector('#btn-next') as HTMLButtonElement | null)?.click();
      } else if (e.key >= '1' && e.key <= '5') {
        const opt = this.overlay.querySelector(`[data-opt="${Number(e.key) - 1}"]`) as HTMLElement | null;
        opt?.click();
      }
    } else if (this.view === 'mission_brief' || this.view === 'intel_brief' || this.view === 'arming') {
      if (e.key === '1') {
        this.audio.playBeep(720, 0.05);
        this.view = 'mission_brief';
        this.renderUi();
      } else if (e.key === '2') {
        this.audio.playBeep(720, 0.05);
        this.view = 'intel_brief';
        this.renderUi();
      } else if (e.key === '3') {
        this.audio.playBeep(720, 0.05);
        this.view = 'arming';
        this.renderUi();
      } else if (e.key === 'Enter') {
        e.preventDefault();
        if (this.view === 'arming') {
          (this.overlay.querySelector('#btn-launch') as HTMLButtonElement | null)?.click();
        } else {
          this.audio.playBeep(880, 0.06);
          this.view = 'arming';
          this.renderUi();
        }
      }
    }
  }

  public renderCanvas(ctx: CanvasRenderingContext2D, w: number, h: number): void {
    ctx.imageSmoothingEnabled = false;
    const bgKey =
      this.view === 'pilot_clipboard' || this.view === 'mission_setup'
        ? 'cl'
        : this.view === 'notebook_hub'
          ? 'nb'
          : this.view === 'arming'
            ? 'am'
            : 'cb';
    const img = this.assets.images[bgKey];
    if (img) {
      ctx.drawImage(img, 0, 0, w, h);
    } else {
      ctx.fillStyle = '#000';
      ctx.fillRect(0, 0, w, h);
    }

    if (this.view === 'mission_brief' || this.view === 'intel_brief') {
      const m = this.getMission();
      if (m) {
        const mini = this.assets.images[`m${m.config.region}`];
        if (mini) {
          const sx = w / 320;
          const sy = h / 200;
          ctx.drawImage(mini, 224 * sx, 16 * sy, 80 * sx, 56 * sy);
        }
      }
    }
  }

  private renderUi(): void {
    this.stopQuizAnim();
    if (this.view === 'pilot_clipboard') this.renderPilotClipboard();
    else if (this.view === 'roster') this.renderHallOfFame();
    else if (this.view === 'notebook_hub') this.renderNotebookHub();
    else if (this.view === 'mission_setup') this.renderMissionSetup();
    else if (this.view === 'quiz') this.renderQuiz();
    else if (this.view === 'planner') {
      const mission = this.getMission();
      if (mission) this.renderPlanner(mission);
    }
    else if (this.view === 'mission_brief') this.renderBriefing(false);
    else if (this.view === 'intel_brief') this.renderBriefing(true);
    else if (this.view === 'arming') this.renderArming();
  }

  private saveCurrentPilot(): void {
    const pilot = this.getPilot();
    this.statusFlash = savePilotToStorage(pilot)
      ? `PILOT "${pilot.callsign}" SAVED.`
      : 'SAVE FAILED — BROWSER STORAGE UNAVAILABLE.';
  }

  private renderPilotClipboard(): void {
    const p = this.getPilot();
    const safeName = escapeHtml(p.callsign);
    const medalsStr = p.medals
      .map((cnt, i) => (cnt > 0 ? `${MEDAL_NAMES[i].split(' ')[0]}×${cnt}` : ''))
      .filter(Boolean)
      .join(', ');
    const avg = p.missionsCompleted > 0 ? Math.round(p.totalScore / p.missionsCompleted) : 0;
    const statusText =
      p.status === 0
        ? '<span class="c64-badge">ACTIVE DUTY</span>'
        : p.status === 1
          ? '<span class="c64-warn">KIA — START NEW OR RECALL PILOT</span>'
          : '<span class="c64-badge">RETIRED (99 MISSIONS)</span>';

    this.overlay.innerHTML = `
      <div class="c64-panel" style="left: 8%; top: 7%; width: 84%;">
        <h2>PILOT ROSTER CLIPBOARD (CL)</h2>
        <div style="margin-bottom:8px; display:grid; grid-template-columns: 1fr 1fr; gap:4px 14px;">
          <div>CALLSIGN: <strong style="color:#edf171">${safeName}</strong></div>
          <div>STATUS: ${statusText}</div>
          <div>RANK: <strong style="color:#75cec8">${RANK_NAMES[p.rank]}</strong></div>
          <div>MISSIONS: <strong>${p.missionsCompleted}</strong> (AVG ${avg})</div>
          <div>TOTAL SCORE: <strong style="color:#a9ff9f">${p.totalScore}</strong></div>
          <div>LAST / BEST: <strong>${p.lastScore} / ${p.bestScore}</strong></div>
          <div style="grid-column: 1 / -1;">MEDALS: ${medalsStr || 'None yet'}</div>
        </div>
        ${
          this.editingCallsign
            ? `
          <div style="margin:8px 0;">
            <label>NEW PILOT CALLSIGN (MAX 15 CHARS):</label>
            <input id="pilot-name-in" class="c64-input" maxlength="15" value="${safeName}" />
            <div class="c64-btn-row">
              <button class="c64-btn primary" id="btn-save-name">CREATE PILOT</button>
              <button class="c64-btn" id="btn-cancel-name">CANCEL</button>
            </div>
          </div>`
            : `
          <ul class="c64-menu-list">
            <li class="c64-menu-item ${p.status !== 0 ? 'disabled' : 'selected'}" data-act="begin">
              <span>4. BEGIN A MISSION</span><span class="c64-badge">&rarr; SELECT THEATER</span>
            </li>
            <li class="c64-menu-item" data-act="new">
              <span>1. START NEW PILOT</span><span>Reset Career</span>
            </li>
            <li class="c64-menu-item" data-act="save">
              <span>2. SAVE THIS PILOT</span><span>Explicit Save Slot</span>
            </li>
            <li class="c64-menu-item" data-act="recall">
              <span>3. RECALL SAVED PILOT</span><span>Load Saved Slot</span>
            </li>
            <li class="c64-menu-item" data-act="quiz">
              <span>5. AIRCRAFT IDENTIFICATION</span><span>3D Recognition</span>
            </li>
            <li class="c64-menu-item" data-act="roster">
              <span>6. HALL OF FAME / ROSTER</span><span>Multi-Pilot &amp; Backup</span>
            </li>
          </ul>`
        }
        ${this.statusFlash ? `<div style="margin-top:6px; color:#edf171;">${escapeHtml(this.statusFlash)}</div>` : ''}
      </div>
    `;

    if (this.editingCallsign) {
      const inp = this.overlay.querySelector('#pilot-name-in') as HTMLInputElement | null;
      inp?.focus();
      inp?.select();
      const confirm = () => {
        const name = (inp?.value.trim() || 'MAVERICK').slice(0, 15).toUpperCase();
        const np = createDefaultPilot(name);
        this.setPilot(np);
        this.setupConfig = this.configFromPilot(np);
        this.editingCallsign = false;
        this.statusFlash = `WELCOME ABOARD, 2ND LT. ${name}!`;
        this.audio.playBeep(880, 0.08);
        this.renderUi();
      };
      inp?.addEventListener('keydown', (ev) => {
        if (ev.key === 'Enter') {
          ev.preventDefault();
          ev.stopPropagation();
          confirm();
        } else if (ev.key === 'Escape') {
          ev.preventDefault();
          ev.stopPropagation();
          this.editingCallsign = false;
          this.renderUi();
        }
      });
      this.overlay.querySelector('#btn-save-name')?.addEventListener('click', confirm);
      this.overlay.querySelector('#btn-cancel-name')?.addEventListener('click', () => {
        this.editingCallsign = false;
        this.renderUi();
      });
      return;
    }

    this.overlay.querySelectorAll('[data-act]').forEach((el) => {
      el.addEventListener('click', () => {
        const act = (el as HTMLElement).dataset.act;
        this.audio.playBeep(760, 0.06);
        if (act === 'begin') {
          // Explicit JS guard for KIA/Retired lockout
          if (this.getPilot().status !== 0) return;
          this.setupStep = 0;
          this.view = 'mission_setup';
          this.renderUi();
        } else if (act === 'quiz') {
          this.view = 'quiz';
          this.renderUi();
        } else if (act === 'roster') {
          this.view = 'roster';
          this.renderUi();
        } else if (act === 'new') {
          this.editingCallsign = true;
          this.renderUi();
        } else if (act === 'save') {
          this.saveCurrentPilot();
          this.renderUi();
        } else if (act === 'recall') {
          const loaded = loadPilotFromStorage();
          if (loaded) {
            this.setPilot(loaded);
            this.setupConfig = this.configFromPilot(loaded);
            this.statusFlash = `RECALLED "${loaded.callsign}" (${RANK_NAMES[loaded.rank]}).`;
          } else {
            this.statusFlash = 'NO SAVED PILOT RECORD FOUND.';
          }
          this.renderUi();
        }
      });
    });
  }

  /** Exact C64 `st.asm:$1525-$158F` Risk rating from the 5 setup weights (`D_157F..$158E`). */
  private computeMissionRisk(): { label: string; color: string } {
    const t = this.assets.c64Texts;
    const labels = t?.risk_labels ?? ['Risk: Low', 'Risk: Moderate', 'Risk: High', 'Risk: Extreme', 'Risk: Ultimate'];
    const colors = ['#a9ff9f', '#75cec8', '#edf171', '#d68a3e', '#c46c71'];
    if (this.setupConfig.region === 0) return { label: labels[0], color: colors[0] };
    const w = t?.risk_weights ?? {
      regions: [0, 0, 1, 3, 5],
      tensions: [0, 2, 4],
      categories: [0, 2],
      qualities: [0, 3, 6],
      landings: [0, 4, 6],
    };
    const sum =
      (w.regions[this.setupConfig.region] ?? 0) +
      (w.tensions[this.setupConfig.tension] ?? 0) +
      (w.categories[Math.min(1, this.setupConfig.category)] ?? 0) +
      (w.qualities[this.setupConfig.enemyQuality] ?? 0) +
      (w.landings[this.setupConfig.landingMode] ?? 0);
    const idx = sum < 5 ? 0 : sum < 10 ? 1 : sum < 15 ? 2 : sum < 20 ? 3 : 4;
    return { label: labels[idx] ?? 'Risk: Moderate', color: colors[idx] };
  }

  private renderMissionSetup(): void {
    const descDb = this.assets.c64Texts?.setup_descriptions;
    const catDescs =
      this.setupConfig.region === 0
        ? descDb?.categories_training
        : this.setupConfig.tension === 0
          ? descDb?.categories_cold_war
          : descDb?.categories_war;

    const steps: { title: string; options: string[]; descs?: string[]; cur: number; set: (i: number) => void }[] = [
      {
        title: 'STEP 1/5 — SELECT THEATER OF OPERATIONS',
        options: [...REGION_NAMES],
        descs: descDb?.regions,
        cur: this.setupConfig.region,
        set: (i) => {
          this.setupConfig.region = i;
          if (i > 0 && this.setupConfig.category > 1) this.setupConfig.category = 1;
        },
      },
      {
        title: 'STEP 2/5 — WORLD TENSION LEVEL',
        options: [...TENSION_NAMES],
        descs: descDb?.tensions,
        cur: this.setupConfig.tension,
        set: (i) => (this.setupConfig.tension = i),
      },
      {
        title: 'STEP 3/5 — MISSION CATEGORY',
        options:
          this.setupConfig.region === 0
            ? ['Bombing Practice', 'Air-to-Air Practice', 'Dress Rehearsal (Tripoli)']
            : ['Air-to-Air Missions', 'Strike Missions'],
        descs: catDescs,
        cur: this.setupConfig.category,
        set: (i) => (this.setupConfig.category = i),
      },
      {
        title: 'STEP 4/5 — ENEMY PROFICIENCY',
        options: [...QUALITY_NAMES],
        descs: descDb?.qualities,
        cur: this.setupConfig.enemyQuality,
        set: (i) => (this.setupConfig.enemyQuality = i),
      },
      {
        title: 'STEP 5/5 — LANDING & FLIGHT REALISM',
        options: [...LANDING_MODE_NAMES],
        descs: descDb?.landings,
        cur: this.setupConfig.landingMode,
        set: (i) => (this.setupConfig.landingMode = i),
      },
    ];

    const s = steps[this.setupStep];
    const risk = this.computeMissionRisk();
    const activeDesc = s.descs?.[s.cur] ?? '';

    this.overlay.innerHTML = `
      <div class="c64-panel" style="left: 9%; top: 7%; width: 82%;">
        <div style="display:flex; justify-content:space-between; align-items:center; gap:8px;">
          <h2 style="margin:0;">${s.title}</h2>
          <span style="color:${risk.color}; font-weight:bold; font-size:0.86em; border:1px solid ${risk.color}; padding:2px 6px;">${escapeHtml(risk.label.toUpperCase())}</span>
        </div>
        <div style="font-size:0.84em; color:#75cec8; margin:6px 0 8px;">
          ${REGION_NAMES[this.setupConfig.region]} &bull;
          ${TENSION_NAMES[this.setupConfig.tension]} &bull;
          ${QUALITY_NAMES[this.setupConfig.enemyQuality]} &bull;
          ${LANDING_MODE_NAMES[this.setupConfig.landingMode]}
        </div>
        <ul class="c64-menu-list">
          ${s.options
            .map(
              (opt, idx) => `
            <li class="c64-menu-item ${idx === s.cur ? 'selected' : ''}" data-opt="${idx}">
              <span>${idx + 1}. ${opt}</span>
              ${idx === s.cur ? '<span class="c64-badge">SELECTED</span>' : ''}
            </li>`
            )
            .join('')}
        </ul>
        <div id="setup-option-desc" style="margin-top:8px; padding:6px 8px; background:rgba(0,0,0,0.45); border-left:2px solid #75cec8; color:#dce6ff; font-size:0.8em; line-height:1.35; min-height:3.2em;">
          ${escapeHtml(activeDesc)}
        </div>
        <div class="c64-btn-row">
          ${this.setupStep > 0 ? '<button class="c64-btn" id="btn-prev">&larr; BACK</button>' : '<button class="c64-btn" id="btn-cancel">&larr; CLIPBOARD</button>'}
          <button class="c64-btn primary" id="btn-next">${this.setupStep < 4 ? 'NEXT &rarr;' : 'OPEN MISSION NOTEBOOK &rarr;'}</button>
        </div>
      </div>
    `;

    const advance = () => {
      this.audio.playBeep(820, 0.06);
      if (this.setupStep < 4) {
        this.setupStep += 1;
        this.renderUi();
      } else {
        const p = this.getPilot();
        p.lastRegion = this.setupConfig.region;
        p.lastTension = this.setupConfig.tension;
        p.lastCategory = this.setupConfig.category;
        p.lastQuality = this.setupConfig.enemyQuality;
        p.lastLandingMode = this.setupConfig.landingMode;

        const mission = generateMission(
          this.assets,
          this.setupConfig,
          this.getMission()?.missionId
        );
        this.setMission(mission);
        this.view = 'notebook_hub';
        this.renderUi();
      }
    };

    const descEl = this.overlay.querySelector('#setup-option-desc');
    this.overlay.querySelectorAll('[data-opt]').forEach((el) => {
      el.addEventListener('mouseenter', () => {
        const idx = Number((el as HTMLElement).dataset.opt);
        if (descEl && s.descs?.[idx]) descEl.textContent = s.descs[idx];
      });
      el.addEventListener('click', () => {
        const idx = Number((el as HTMLElement).dataset.opt);
        s.set(idx);
        advance();
      });
    });

    this.overlay.querySelector('#btn-prev')?.addEventListener('click', () => {
      this.setupStep = Math.max(0, this.setupStep - 1);
      this.renderUi();
    });
    this.overlay.querySelector('#btn-cancel')?.addEventListener('click', () => {
      this.view = 'pilot_clipboard';
      this.renderUi();
    });
    this.overlay.querySelector('#btn-next')?.addEventListener('click', advance);
  }

  /** Authentic C64 Mission Notebook Hub (`nb.png`, `st.asm:$0EEA-$0FE5`). */
  private renderNotebookHub(): void {
    const m = this.getMission();
    if (!m) {
      this.view = 'mission_setup';
      this.renderUi();
      return;
    }
    const risk = this.computeMissionRisk();
    this.overlay.innerHTML = `
      <div class="c64-panel" style="left: 9%; top: 10%; width: 82%;">
        <div style="display:flex; justify-content:space-between; align-items:center;">
          <h2 style="margin:0;">MISSION NOTEBOOK &mdash; OP ${escapeHtml(m.codeName)}</h2>
          <span style="color:${risk.color}; font-size:0.84em; font-weight:bold;">${escapeHtml(risk.label.toUpperCase())}</span>
        </div>
        <div style="font-size:0.84em; color:#75cec8; margin:5px 0 8px;">
          PRIMARY: ${escapeHtml(m.primaryTargetName)} &bull; BASE: ${escapeHtml(m.takeoffBaseName)}
        </div>
        <ul class="c64-menu-list">
          <li class="c64-menu-item selected" data-nb="mission_brief"><span>1. MISSION BRIEFING</span><span class="c64-badge">ORDERS</span></li>
          <li class="c64-menu-item" data-nb="intel_brief"><span>2. INTELLIGENCE BRIEFING</span><span class="c64-badge">SAM / RADAR</span></li>
          <li class="c64-menu-item" data-nb="planner"><span>3. INS ROUTE PLANNER</span><span class="c64-badge">WAYPOINTS</span></li>
          <li class="c64-menu-item" data-nb="arming"><span>4. ARM YOUR PLANE</span><span class="c64-badge">4 BAYS</span></li>
          <li class="c64-menu-item" data-nb="new_mission"><span>5. SELECT NEW MISSION</span><span class="c64-badge">CATEGORY</span></li>
          <li class="c64-menu-item" data-nb="roster"><span>6. GO ON LEAVE (PILOT ROSTER)</span><span class="c64-badge">CLIPBOARD</span></li>
        </ul>
      </div>
    `;
    this.overlay.querySelectorAll('[data-nb]').forEach((el) => {
      el.addEventListener('click', () => {
        const dest = (el as HTMLElement).dataset.nb;
        this.audio.playBeep(780, 0.05);
        if (dest === 'mission_brief' || dest === 'intel_brief' || dest === 'planner' || dest === 'arming') {
          this.view = dest;
        } else if (dest === 'new_mission') {
          // Authentic C64 st.asm:$0F85: Select New Mission jumps straight to Step 3 (Category), keeping region/tension!
          this.setupStep = 2;
          this.view = 'mission_setup';
        } else {
          this.view = 'pilot_clipboard';
        }
        this.renderUi();
      });
    });
  }

  private renderMissionTabBar(active: 'mission_brief' | 'intel_brief' | 'arming'): string {
    return `
      <div class="c64-tabbar">
        <button class="c64-tab subtle" data-tab="notebook_hub">NOTEBOOK</button>
        <button class="c64-tab ${active === 'mission_brief' ? 'active' : ''}" data-tab="mission_brief">1. MISSION BRIEF</button>
        <button class="c64-tab ${active === 'intel_brief' ? 'active' : ''}" data-tab="intel_brief">2. INTEL BRIEF</button>
        <button class="c64-tab ${active === 'arming' ? 'active' : ''}" data-tab="arming">3. ARM PLANE</button>
        <button class="c64-tab subtle" data-tab="new_mission">NEW MISSION</button>
        <button class="c64-tab subtle" data-tab="roster">PILOT ROSTER</button>
      </div>
    `;
  }

  private bindMissionTabBar(): void {
    this.overlay.querySelectorAll('[data-tab]').forEach((el) => {
      el.addEventListener('click', () => {
        const tab = (el as HTMLElement).dataset.tab;
        this.statusFlash = '';
        this.audio.playBeep(720, 0.05);
        if (tab === 'notebook_hub' || tab === 'mission_brief' || tab === 'intel_brief' || tab === 'arming') {
          this.view = tab;
        } else if (tab === 'new_mission') {
          this.setupStep = 2;
          this.view = 'mission_setup';
        } else if (tab === 'roster') {
          this.view = 'pilot_clipboard';
        }
        this.renderUi();
      });
    });
  }

  private renderHallOfFame(): void {
    const roster = loadPilotRoster();
    const statusLabel = (s: number) => (s === 0 ? 'ACTIVE' : s === 1 ? 'KIA' : 'RETIRED');
    this.overlay.innerHTML = `
      <div class="c64-panel" style="left: 5%; top: 8%; width: 90%; max-height: 84%; overflow: auto;">
        <h2>HALL OF FAME &amp; SQUADRON ROSTER (${roster.length})</h2>
        ${
          roster.length === 0
            ? '<p style="color:#a8b3cf;">No saved pilots yet. Save a pilot from the Clipboard or import a JSON backup below.</p>'
            : `<div style="display:grid; gap:4px; margin-bottom:10px;">
                ${roster
                  .map(
                    (rp, i) => `
                  <div style="display:flex; align-items:center; justify-content:space-between; gap:8px; padding:4px 8px; background:rgba(255,255,255,0.05); border:1px solid rgba(117,206,200,0.22); font-size:0.85em;">
                    <span><b>#${i + 1}</b> ${escapeHtml(rp.callsign)} &bull; ${escapeHtml(RANK_NAMES[rp.rank] ?? '2ND LT.')} &bull; ${rp.missionsCompleted} SRT &bull; <b>${rp.totalScore}</b> PTS &bull; ${statusLabel(rp.status)}</span>
                    <span style="display:flex; gap:4px;">
                      <button class="c64-btn" data-load="${escapeHtml(rp.callsign)}">LOAD</button>
                      <button class="c64-btn" data-del="${escapeHtml(rp.callsign)}">DEL</button>
                    </span>
                  </div>`
                  )
                  .join('')}
              </div>`
        }
        <div class="c64-btn-row" style="flex-wrap:wrap;">
          <button class="c64-btn" id="roster-export">EXPORT JSON</button>
          <button class="c64-btn" id="roster-import">IMPORT JSON</button>
          <input type="file" id="roster-file" accept=".json,application/json" style="display:none;" />
          <button class="c64-btn primary" id="roster-back">RETURN TO CLIPBOARD</button>
        </div>
        <p id="roster-msg" style="margin-top:6px; color:#edf171; font-size:0.85em;"></p>
      </div>`;

    this.overlay.querySelectorAll<HTMLButtonElement>('[data-load]').forEach((btn) => {
      btn.onclick = () => {
        const target = loadPilotRoster().find((p) => p.callsign === btn.dataset.load);
        if (!target) return;
        this.setPilot(target);
        this.setupConfig = this.configFromPilot(target);
        this.statusFlash = `LOADED "${target.callsign}" FROM ROSTER.`;
        this.audio.playBeep(820, 0.06);
        this.view = 'pilot_clipboard';
        this.renderUi();
      };
    });
    this.overlay.querySelectorAll<HTMLButtonElement>('[data-del]').forEach((btn) => {
      btn.onclick = () => {
        if (btn.dataset.del) deletePilotFromRoster(btn.dataset.del);
        this.audio.playBeep(420, 0.06);
        this.renderHallOfFame();
      };
    });
    this.overlay.querySelector('#roster-export')?.addEventListener('click', () => {
      const json = exportRosterJson(this.getPilot());
      const blob = new Blob([json], { type: 'application/json' });
      const url = URL.createObjectURL(blob);
      const a = document.createElement('a');
      a.href = url;
      a.download = 'f19-stealth-roster.json';
      a.click();
      setTimeout(() => URL.revokeObjectURL(url), 1000);
      this.audio.playBeep(760, 0.06);
      const msg = this.overlay.querySelector('#roster-msg');
      if (msg) msg.textContent = 'EXPORTED f19-stealth-roster.json.';
    });
    const fileInput = this.overlay.querySelector<HTMLInputElement>('#roster-file');
    this.overlay.querySelector('#roster-import')?.addEventListener('click', () => fileInput?.click());
    fileInput?.addEventListener('change', async () => {
      const f = fileInput.files?.[0];
      if (!f) return;
      try {
        const text = await f.text();
        if (this.view !== 'roster') return;
        const res = importRosterJson(text);
        this.audio.playBeep(res.ok ? 860 : 320, 0.08);
        if (res.ok) {
          this.renderHallOfFame();
          const msg = this.overlay.querySelector('#roster-msg');
          if (msg) msg.textContent = `IMPORTED ${res.count} PILOT(S).`;
        } else {
          const msg = this.overlay.querySelector('#roster-msg');
          if (msg) msg.textContent = 'INVALID ROSTER JSON FILE.';
        }
      } finally {
        fileInput.value = '';
      }
    });
    this.overlay.querySelector('#roster-back')?.addEventListener('click', () => {
      this.audio.playBeep(520, 0.05);
      this.view = 'pilot_clipboard';
      this.renderUi();
    });
  }

  private renderQuiz(): void {
    this.stopQuizAnim();
    const choices = [...this.assets.aircraft];
    for (let i = choices.length - 1; i > 0; i--) {
      const j = Math.floor(Math.random() * (i + 1));
      [choices[i], choices[j]] = [choices[j], choices[i]];
    }
    choices.length = Math.min(4, choices.length);
    const answer = choices[Math.floor(Math.random() * choices.length)];
    this.overlay.innerHTML = `
      <div class="c64-panel route-planner aircraft-quiz">
        <canvas width="320" height="240" aria-label="Aircraft wireframe"></canvas>
        <div><h2>AIRCRAFT IDENTIFICATION</h2>
          <p id="quiz-score" style="color:#edf171; font-size:0.85em;">SCORE: ${this.quizCorrect}/${this.quizTotal} &bull; STREAK: ${this.quizStreak} &bull; KEYS 1-4 / ENTER</p>
          <p>Select the aircraft.</p>
          ${choices.map((c, idx) => `<button class="c64-btn" data-answer="${c.aircraft_id}">${idx + 1}. ${escapeHtml(c.name)}</button>`).join(' ')}
          <p role="status"></p><button id="quiz-next" class="c64-btn" hidden>NEXT AIRCRAFT (ENTER)</button>
          <button id="quiz-done" class="c64-btn">RETURN TO ROSTER</button>
        </div>
      </div>`;
    const canvas = this.overlay.querySelector('canvas')!;
    const ctx = canvas.getContext('2d')!;
    const mesh = answer.lods[1] ?? answer.lods[0];
    const maxR = Math.max(1, ...mesh.vertices.map(([x, y, z]) => Math.hypot(x, y, z)));
    const scalePx = 102 / maxR;
    let yaw = 0.48;
    let lastTs = 0;
    const drawFrame = (ts?: number) => {
      if (typeof ts === 'number') {
        const dt = lastTs > 0 ? Math.min(0.05, Math.max(0, (ts - lastTs) / 1000)) : 0;
        lastTs = ts;
        yaw += 0.72 * dt;
      }
      ctx.clearRect(0, 0, 320, 240);
      const cy = Math.cos(yaw), sy = Math.sin(yaw);
      // Smoothly rotating 3D wireframe with +z strictly upward (120 - py)
      const pts = mesh.vertices.map(([x, y, z]) => {
        const rx = x * cy - y * sy;
        const ry = x * sy + y * cy;
        return [rx * scalePx, (ry * 0.34 + z * 0.92) * scalePx];
      });
      ctx.strokeStyle = '#75cec8';
      ctx.lineWidth = 1.4;
      ctx.beginPath();
      for (const [a, b] of mesh.edges) {
        ctx.moveTo(160 + pts[a][0], 120 - pts[a][1]);
        ctx.lineTo(160 + pts[b][0], 120 - pts[b][1]);
      }
      ctx.stroke();
      if (this.view === 'quiz' && typeof requestAnimationFrame === 'function') {
        this.quizRaf = requestAnimationFrame(drawFrame);
      }
    };
    drawFrame();
    const next = this.overlay.querySelector<HTMLButtonElement>('#quiz-next')!;
    const buttons = this.overlay.querySelectorAll<HTMLButtonElement>('[data-answer]');
    buttons.forEach(button => button.onclick = () => {
      const correct = Number(button.dataset.answer) === answer.aircraft_id;
      this.quizTotal += 1;
      if (correct) {
        this.quizCorrect += 1;
        this.quizStreak += 1;
      } else {
        this.quizStreak = 0;
      }
      this.audio.playBeep(correct ? 880 : 320, 0.08);
      const sc = this.overlay.querySelector('#quiz-score');
      if (sc) sc.textContent = `SCORE: ${this.quizCorrect}/${this.quizTotal} • STREAK: ${this.quizStreak} • KEYS 1-4 / ENTER`;
      this.overlay.querySelector('[role=status]')!.textContent = correct ? 'Correct.' : `Aircraft identified as ${answer.name}.`;
      buttons.forEach(b => b.disabled = true);
      next.hidden = false;
    });
    next.onclick = () => {
      this.audio.playBeep(660, 0.05);
      this.renderQuiz();
    };
    this.overlay.querySelector('#quiz-done')?.addEventListener('click', () => {
      this.stopQuizAnim();
      this.audio.playBeep(520, 0.05);
      this.view = 'pilot_clipboard';
      this.renderUi();
    });
  }

  private renderPlanner(mission: GeneratedMission): void {
    this.overlay.innerHTML = `
      <div class="c64-panel route-planner">
        <canvas width="512" height="512" aria-label="Theater route map"></canvas>
        <div><h2>INS FLIGHT PLAN</h2>
          <p>Choose a waypoint, then click the map to move it.</p>
          <div class="route-points"></div>
          <p>Red rings: defenses<br>Blue squares: bases<br>Yellow cross: primary<br>Cyan diamond: secondary</p>
          <button class="c64-btn" id="route-done">RETURN TO BRIEF</button>
        </div>
      </div>`;
    const canvas = this.overlay.querySelector('canvas')!;
    const ctx = canvas.getContext('2d')!;
    const region = mission.config.region;
    const defenses = missionGroundTargets(this.assets, mission).filter(s => s.alive && s.samType && s.isHostile);
    let selected = 0;
    const draw = () => {
      ctx.drawImage(this.assets.images[`map_${region}`], 0, 0, 512, 512);
      ctx.strokeStyle = '#ff655b';
      for (const site of defenses) {
        const { mx, my } = worldToMapPx(site.x, site.y);
        for (const dx of [-512, 0, 512]) for (const dy of [-512, 0, 512]) {
          ctx.beginPath();
          ctx.arc(mx + dx, my + dy, site.samMaxRange / 128, 0, 2 * Math.PI);
          ctx.stroke();
        }
      }
      ctx.fillStyle = '#75ceff';
      for (const base of this.assets.theaters[region].runways) {
        if (base.x === 0 && base.y === 0) continue;
        const { mx, my } = worldToMapPx(base.x, base.y);
        ctx.fillRect(mx - 3, my - 3, 6, 6);
      }
      const target = worldToMapPx(mission.primaryX, mission.primaryY);
      ctx.fillStyle = '#ffdc40';
      ctx.fillRect(target.mx - 7, target.my - 1, 15, 3);
      ctx.fillRect(target.mx - 1, target.my - 7, 3, 15);
      // Secondary target of opportunity (cyan diamond)
      const sec = worldToMapPx(mission.secondaryX, mission.secondaryY);
      ctx.save();
      ctx.strokeStyle = '#75cec8';
      ctx.lineWidth = 1.8;
      ctx.beginPath();
      ctx.moveTo(sec.mx, sec.my - 5);
      ctx.lineTo(sec.mx + 5, sec.my);
      ctx.lineTo(sec.mx, sec.my + 5);
      ctx.lineTo(sec.mx - 5, sec.my);
      ctx.lineTo(sec.mx, sec.my - 5);
      ctx.stroke();
      ctx.restore();
      const points = missionWaypoints(mission);
      // Connect route leg order with toroidal wrapping: WP 3 -> WP 1 -> WP 4 -> WP 2
      const legOrder = [2, 0, 3, 1];
      ctx.save();
      ctx.strokeStyle = 'rgba(157, 255, 166, 0.75)';
      ctx.lineWidth = 1.5;
      ctx.setLineDash?.([5, 4]);
      ctx.beginPath();
      for (let step = 0; step < legOrder.length - 1; step++) {
        const a = worldToMapPx(points[legOrder[step]].x, points[legOrder[step]].y);
        const b = worldToMapPx(points[legOrder[step + 1]].x, points[legOrder[step + 1]].y);
        let dx = b.mx - a.mx;
        let dy = b.my - a.my;
        if (dx > 256) dx -= 512;
        else if (dx < -256) dx += 512;
        if (dy > 256) dy -= 512;
        else if (dy < -256) dy += 512;
        ctx.moveTo(a.mx, a.my);
        ctx.lineTo(a.mx + dx, a.my + dy);
        if (a.mx + dx < 0 || a.mx + dx > 512 || a.my + dy < 0 || a.my + dy > 512) {
          ctx.moveTo(b.mx - dx, b.my - dy);
          ctx.lineTo(b.mx, b.my);
        }
      }
      ctx.stroke();
      ctx.restore();
      const controls = this.overlay.querySelector('.route-points')!;
      controls.replaceChildren();
      points.forEach((point, index) => {
        const button = document.createElement('button');
        button.className = 'c64-btn';
        button.textContent = `WP ${index + 1} · ${point.label}`;
        button.setAttribute('aria-pressed', String(index === selected));
        button.onclick = () => { selected = index; draw(); };
        controls.append(button);
        const { mx, my } = worldToMapPx(point.x, point.y);
        ctx.fillStyle = index === selected ? '#fff' : '#9dffa6';
        ctx.fillRect(mx - 2, my - 2, 5, 5);
        ctx.font = 'bold 15px monospace';
        ctx.strokeStyle = '#000';
        const lx = Math.min(496, Math.max(4, mx + 5));
        const ly = Math.min(506, Math.max(16, my - 4));
        ctx.strokeText(String(index + 1), lx, ly);
        ctx.fillText(String(index + 1), lx, ly);
      });
    };
    canvas.onclick = event => {
      const rect = canvas.getBoundingClientRect();
      // Account for object-fit: contain letterboxing when the canvas box is non-square.
      const size = Math.min(rect.width, rect.height);
      const ox = rect.left + (rect.width - size) * 0.5;
      const oy = rect.top + (rect.height - size) * 0.5;
      const pixel = (offset: number, extent: number) => Math.max(0, Math.min(511, Math.floor(offset * 512 / extent)));
      const x = pixel(event.clientX - ox, size);
      const y = pixel(event.clientY - oy, size);
      mission.plannedWaypoints ??= [null, null, null, null];
      mission.plannedWaypoints[selected] = { x: (x * 128 - 1024) & 65535, y: ((511-y) * 128 - 1024) & 65535 };
      draw();
    };
    this.overlay.querySelector('#route-done')?.addEventListener('click', () => {
      this.view = 'mission_brief';
      this.renderUi();
    });
    draw();
  }

  private renderBriefing(isIntel: boolean): void {
    const m = this.getMission();
    if (!m) return;
    const lines = isIntel ? m.intelSummary : m.briefingLines;
    const activeTab = isIntel ? 'intel_brief' : 'mission_brief';

    this.overlay.innerHTML = `
      <div class="c64-panel" style="left: 5%; top: 32%; width: 90%;">
        ${this.renderMissionTabBar(activeTab)}
        <h2>${isIntel ? `INTELLIGENCE BRIEFING &mdash; ${REGION_NAMES[m.config.region].toUpperCase()}` : `OPERATION ${m.codeName} &mdash; ${REGION_NAMES[m.config.region].toUpperCase()}`}</h2>
        <div style="display:flex; flex-direction:column; gap:3px; font-size:0.88em;">
          ${lines.map((l) => `<div>&bull; ${escapeHtml(l)}</div>`).join('')}
        </div>
        <div class="c64-btn-row" style="justify-content:space-between;">
          ${isIntel ? '' : '<button class="c64-btn" id="route-open">PLAN ROUTE</button>'}
          <button class="c64-btn" id="btn-reroll">REROLL MISSION</button>
          <button class="c64-btn primary" id="btn-to-arm">PROCEED TO ARM PLANE &rarr;</button>
        </div>
      </div>
    `;

    this.bindMissionTabBar();
    this.overlay.querySelector('#route-open')?.addEventListener('click', () => {
      this.view = 'planner';
      this.renderUi();
    });
    this.overlay.querySelector('#btn-reroll')?.addEventListener('click', () => {
      this.audio.playBeep(760, 0.06);
      const next = generateMission(this.assets, m.config, m.missionId);
      this.setMission(next);
      this.renderUi();
    });
    this.overlay.querySelector('#btn-to-arm')?.addEventListener('click', () => {
      this.audio.playBeep(880, 0.06);
      this.view = 'arming';
      this.renderUi();
    });
  }

  private renderArming(): void {
    const m = this.getMission();
    if (!m) return;

    const fuelTanks = m.bayWeapons.filter((id) => id === 17).length;
    const totalFuelLbs = 10000 + fuelTanks * 1500; // Exact st.asm:$10C0-$10E0 (10,000 + 1,500/tank)

    const bayCards = m.bayWeapons
      .map((wid, i) => {
        const w = this.assets.weapons[wid];
        const sel = i === this.selectedBay;
        return `
          <button class="c64-btn ${sel ? 'primary' : ''}" data-bay="${i}" style="flex:1; text-align:left;">
            <div style="font-size:0.8em; opacity:0.85;">BAY ${i + 1}</div>
            <div>${w ? `${w.hud_name} ×${w.ammo_per_bay}` : 'EMPTY'}</div>
          </button>
        `;
      })
      .join('');

    const curWid = m.bayWeapons[this.selectedBay];
    const wpnDescs = this.assets.c64Texts?.weapon_descriptions ?? [];
    const curDesc = curWid >= 0 ? (wpnDescs[curWid] ?? '').replace(/\n/g, ' ') : 'Select a weapon to load into this internal bay.';

    this.overlay.innerHTML = `
      <div class="c64-panel" style="left: 4%; top: 3%; width: 92%; max-height: 94%; display:flex; flex-direction:column;">
        ${this.renderMissionTabBar('arming')}
        <h2>4-BAY WEAPONS LOADOUT (BAY ${this.selectedBay + 1}) &mdash; FUEL: ${totalFuelLbs.toLocaleString()} LBS</h2>
        <div style="display:flex; gap:6px; margin-bottom:6px;">${bayCards}</div>
        <div id="armory-wpn-desc" style="margin-bottom:6px; padding:5px 8px; background:rgba(0,0,0,0.48); border-left:2px solid #edf171; color:#edf171; font-size:0.8em; line-height:1.3;">
          ${escapeHtml(curDesc)}
        </div>
        <div style="display:grid; grid-template-columns: 1fr 1fr; gap:2px 10px; overflow-y:auto; max-height:38vh; font-size:0.84em;">
          ${this.assets.weapons
            .map((w) => {
              const spec = getWeaponRangeSpec(w);
              const tag =
                w.category === 'air_to_air'
                  ? `AAM ${spec ? `${spec.fireRangeNm.toFixed(1)}NM` : ''}`
                  : w.category === 'guided_air_to_ground'
                    ? `AG ${spec ? `${spec.fireRangeNm.toFixed(1)}NM` : ''}`
                    : w.category === 'camera'
                      ? 'RECON'
                      : w.category === 'fuel_tank'
                        ? 'FUEL'
                        : 'BOMB';
              const displayName = w.id === 17 ? '1500 lbs Fuel Tank (+15%)' : w.full_name;
              return `
                <div class="c64-menu-item ${w.id === curWid ? 'selected' : ''}" data-wpn="${w.id}">
                  <span>${displayName} (×${w.ammo_per_bay})</span>
                  <span style="color:#75cec8">${tag}</span>
                </div>`;
            })
            .join('')}
        </div>
        ${this.statusFlash ? `<div style="margin-top:4px; color:#edf171; font-size:0.85em;">${escapeHtml(this.statusFlash)}</div>` : ''}
        <div class="c64-btn-row" style="justify-content:flex-end;">
          <button class="c64-btn primary" id="btn-launch" style="font-weight:bold; padding:6px 16px;">
            ARMING COMPLETE &mdash; LAUNCH 60 FPS SORTIE &rarr;
          </button>
        </div>
      </div>
    `;

    this.bindMissionTabBar();
    this.overlay.querySelectorAll('[data-bay]').forEach((el) => {
      el.addEventListener('click', () => {
        this.selectedBay = Number((el as HTMLElement).dataset.bay);
        this.statusFlash = '';
        this.audio.playBeep(700, 0.05);
        this.renderUi();
      });
    });

    const wpnDescEl = this.overlay.querySelector('#armory-wpn-desc');
    this.overlay.querySelectorAll('[data-wpn]').forEach((el) => {
      el.addEventListener('mouseenter', () => {
        const wid = Number((el as HTMLElement).dataset.wpn);
        if (wpnDescEl && wpnDescs[wid]) wpnDescEl.textContent = wpnDescs[wid].replace(/\n/g, ' ');
      });
      el.addEventListener('click', () => {
        const wid = Number((el as HTMLElement).dataset.wpn);
        // Verified st.asm:$107A-$1087: enforce max 1 Recon Camera (id 16) per aircraft
        if (wid === 16 && m.bayWeapons.some((id, idx) => id === 16 && idx !== this.selectedBay)) {
          this.statusFlash = 'ONLY ONE 135MM/IR CAMERA MAY BE LOADED PER AIRCRAFT.';
          this.audio.playBeep(420, 0.08);
          this.renderUi();
          return;
        }
        m.bayWeapons[this.selectedBay] = wid;
        this.statusFlash = '';
        this.selectedBay = (this.selectedBay + 1) % 4;
        this.audio.playBeep(840, 0.05);
        this.renderUi();
      });
    });

    this.overlay.querySelector('#btn-launch')?.addEventListener('click', () => {
      this.audio.playBeep(1040, 0.1);
      this.onLaunchFlight(m);
    });
  }
}
