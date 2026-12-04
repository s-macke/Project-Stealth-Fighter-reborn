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
import { generateMission } from '../state/missionGen';
import {
  LANDING_MODE_NAMES,
  MEDAL_NAMES,
  QUALITY_NAMES,
  RANK_NAMES,
  REGION_NAMES,
  TENSION_NAMES,
  createDefaultPilot,
  escapeHtml,
  loadPilotFromStorage,
  savePilotToStorage,
  type GeneratedMission,
  type MissionSetupConfig,
  type PilotRecord,
} from '../state/types';

export type PreFlightView =
  | 'pilot_clipboard'
  | 'mission_setup'
  | 'notebook_hub'
  | 'mission_brief'
  | 'intel_brief'
  | 'arming';

export class PreFlightScreens {
  private view: PreFlightView = 'pilot_clipboard';
  private setupConfig: MissionSetupConfig;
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

  public unmount(): void {
    this.overlay.innerHTML = '';
    this.overlay.classList.remove('interactive');
  }

  public onKeyDown(e: KeyboardEvent): void {
    if (this.editingCallsign) return;
    if (e.key === 'Escape') {
      if (this.view === 'mission_brief' || this.view === 'intel_brief' || this.view === 'arming') {
        this.audio.playBeep(520, 0.05);
        this.view = 'notebook_hub';
        this.renderUi();
      } else if (this.view === 'mission_setup') {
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
      } else if (e.key === '1') {
        this.editingCallsign = true;
        this.renderUi();
      } else if (e.key === '2') {
        savePilotToStorage(this.getPilot());
        this.statusFlash = `PILOT "${this.getPilot().callsign}" SAVED.`;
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
    } else if (this.view === 'mission_setup') {
      if (e.key === 'Enter' || e.key === ' ') {
        e.preventDefault();
        (this.overlay.querySelector('#btn-next') as HTMLButtonElement | null)?.click();
      } else if (e.key >= '1' && e.key <= '5') {
        const opt = this.overlay.querySelector(`[data-opt="${Number(e.key) - 1}"]`) as HTMLElement | null;
        opt?.click();
      }
    } else if (this.view === 'mission_brief' || this.view === 'intel_brief') {
      if (e.key === 'Enter' || e.key === ' ') {
        e.preventDefault();
        (this.overlay.querySelector('#btn-to-arm') as HTMLButtonElement | null)?.click();
      }
    } else if (this.view === 'notebook_hub') {
      if (e.key === 'Enter' || e.key === ' ') {
        e.preventDefault();
        this.view = 'arming';
        this.renderUi();
      }
    } else if (this.view === 'arming') {
      if (e.key === 'Enter') {
        e.preventDefault();
        (this.overlay.querySelector('#btn-launch') as HTMLButtonElement | null)?.click();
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
    if (this.view === 'pilot_clipboard') this.renderPilotClipboard();
    else if (this.view === 'mission_setup') this.renderMissionSetup();
    else if (this.view === 'notebook_hub') this.renderNotebookHub();
    else if (this.view === 'mission_brief') this.renderBriefing(false);
    else if (this.view === 'intel_brief') this.renderBriefing(true);
    else if (this.view === 'arming') this.renderArming();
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
        if (ev.key === 'Enter') confirm();
        else if (ev.key === 'Escape') {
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
        } else if (act === 'new') {
          this.editingCallsign = true;
          this.renderUi();
        } else if (act === 'save') {
          savePilotToStorage(this.getPilot());
          this.statusFlash = `PILOT "${this.getPilot().callsign}" SAVED.`;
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

  private renderMissionSetup(): void {
    const steps: { title: string; options: string[]; cur: number; set: (i: number) => void }[] = [
      {
        title: 'STEP 1/5 — SELECT THEATER OF OPERATIONS',
        options: [...REGION_NAMES],
        cur: this.setupConfig.region,
        set: (i) => {
          this.setupConfig.region = i;
          if (i > 0 && this.setupConfig.category > 1) this.setupConfig.category = 1;
        },
      },
      {
        title: 'STEP 2/5 — WORLD TENSION LEVEL',
        options: [...TENSION_NAMES],
        cur: this.setupConfig.tension,
        set: (i) => (this.setupConfig.tension = i),
      },
      {
        title: 'STEP 3/5 — MISSION CATEGORY',
        options:
          this.setupConfig.region === 0
            ? ['Bombing Practice', 'Air-to-Air Practice', 'Dress Rehearsal (Tripoli)']
            : ['Air-to-Air Missions', 'Strike Missions'],
        cur: this.setupConfig.category,
        set: (i) => (this.setupConfig.category = i),
      },
      {
        title: 'STEP 4/5 — ENEMY PROFICIENCY',
        options: [...QUALITY_NAMES],
        cur: this.setupConfig.enemyQuality,
        set: (i) => (this.setupConfig.enemyQuality = i),
      },
      {
        title: 'STEP 5/5 — LANDING & FLIGHT REALISM',
        options: [...LANDING_MODE_NAMES],
        cur: this.setupConfig.landingMode,
        set: (i) => (this.setupConfig.landingMode = i),
      },
    ];

    const s = steps[this.setupStep];

    this.overlay.innerHTML = `
      <div class="c64-panel" style="left: 11%; top: 10%; width: 78%;">
        <h2>${s.title}</h2>
        <div style="font-size:0.86em; color:#75cec8; margin-bottom:8px;">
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
        <div class="c64-btn-row">
          ${this.setupStep > 0 ? '<button class="c64-btn" id="btn-prev">&larr; BACK</button>' : '<button class="c64-btn" id="btn-cancel">&larr; CLIPBOARD</button>'}
          <button class="c64-btn primary" id="btn-next">${this.setupStep < 4 ? 'NEXT &rarr;' : 'GENERATE MISSION BRIEF &rarr;'}</button>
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
        this.view = 'mission_brief';
        this.renderUi();
      }
    };

    this.overlay.querySelectorAll('[data-opt]').forEach((el) => {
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

  private renderNotebookHub(): void {
    const m = this.getMission();
    if (!m) {
      this.view = 'mission_setup';
      this.renderUi();
      return;
    }

    this.overlay.innerHTML = `
      <div class="c64-panel" style="left: 10%; top: 9%; width: 80%;">
        <h2>MISSION NOTEBOOK HUB (NB) &mdash; OP ${m.codeName}</h2>
        <div style="color:#a9ff9f; margin-bottom:8px; font-size:0.9em;">
          ${REGION_NAMES[m.config.region]} &bull; Primary: ${m.primaryTargetName} &bull; ${m.isNight ? 'NIGHT' : 'DAY'}
        </div>
        <ul class="c64-menu-list">
          <li class="c64-menu-item selected" data-hub="arm">
            <span>ARM YOUR PLANE &amp; LAUNCH SORTIE</span><span class="c64-badge">AM &rarr; FLIGHT</span>
          </li>
          <li class="c64-menu-item" data-hub="brief">
            <span>MISSION BRIEF &amp; FLIGHT PLAN</span><span>CB + Minimap</span>
          </li>
          <li class="c64-menu-item" data-hub="intel">
            <span>INTELLIGENCE BRIEFING</span><span>Air Defenses</span>
          </li>
          <li class="c64-menu-item" data-hub="new_mission">
            <span>SELECT NEW MISSION</span><span>Change Mission</span>
          </li>
          <li class="c64-menu-item" data-hub="leave">
            <span>GO ON LEAVE (PILOT ROSTER)</span><span>CL Screen</span>
          </li>
        </ul>
      </div>
    `;

    this.overlay.querySelectorAll('[data-hub]').forEach((el) => {
      el.addEventListener('click', () => {
        const act = (el as HTMLElement).dataset.hub;
        this.audio.playBeep(760, 0.06);
        if (act === 'arm') this.view = 'arming';
        else if (act === 'brief') this.view = 'mission_brief';
        else if (act === 'intel') this.view = 'intel_brief';
        else if (act === 'new_mission') {
          this.setupStep = 0;
          this.view = 'mission_setup';
        } else if (act === 'leave') this.view = 'pilot_clipboard';
        this.renderUi();
      });
    });
  }

  private renderBriefing(isIntel: boolean): void {
    const m = this.getMission();
    if (!m) return;
    const lines = isIntel ? m.intelSummary : m.briefingLines;

    this.overlay.innerHTML = `
      <div class="c64-panel" style="left: 5%; top: 34%; width: 90%;">
        <h2>${isIntel ? 'INTELLIGENCE BRIEFING (CB)' : `MISSION BRIEFING — OPERATION ${m.codeName}`}</h2>
        <div style="display:flex; flex-direction:column; gap:3px; font-size:0.88em;">
          ${lines.map((l) => `<div>&bull; ${escapeHtml(l)}</div>`).join('')}
        </div>
        <div class="c64-btn-row">
          <button class="c64-btn primary" id="btn-to-arm">ARM YOUR PLANE &rarr;</button>
          <button class="c64-btn" id="btn-to-hub">NOTEBOOK HUB</button>
          <button class="c64-btn" id="btn-toggle-brief">${isIntel ? 'VIEW MISSION BRIEF' : 'VIEW INTEL BRIEF'}</button>
        </div>
      </div>
    `;

    this.overlay.querySelector('#btn-to-arm')?.addEventListener('click', () => {
      this.audio.playBeep(880, 0.06);
      this.view = 'arming';
      this.renderUi();
    });
    this.overlay.querySelector('#btn-to-hub')?.addEventListener('click', () => {
      this.audio.playBeep(660, 0.05);
      this.view = 'notebook_hub';
      this.renderUi();
    });
    this.overlay.querySelector('#btn-toggle-brief')?.addEventListener('click', () => {
      this.audio.playBeep(720, 0.05);
      this.view = isIntel ? 'mission_brief' : 'intel_brief';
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

    this.overlay.innerHTML = `
      <div class="c64-panel" style="left: 4%; top: 5%; width: 92%; max-height: 90%; display:flex; flex-direction:column;">
        <h2>4-BAY INTERNAL WEAPONS LOADOUT (AM) &mdash; BAY ${this.selectedBay + 1} &bull; FUEL: ${totalFuelLbs.toLocaleString()} LBS</h2>
        <div style="display:flex; gap:6px; margin-bottom:8px;">${bayCards}</div>
        <div style="display:grid; grid-template-columns: 1fr 1fr; gap:2px 10px; overflow-y:auto; max-height:46vh; font-size:0.85em;">
          ${this.assets.weapons
            .map((w) => {
              const tag =
                w.category === 'air_to_air'
                  ? 'AAM'
                  : w.category === 'guided_air_to_ground'
                    ? 'GUIDED'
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
        <div class="c64-btn-row" style="justify-content:space-between;">
          <button class="c64-btn" id="btn-arm-back">&larr; NOTEBOOK</button>
          <button class="c64-btn primary" id="btn-launch" style="font-weight:bold; padding:6px 16px;">
            ARMING COMPLETE &mdash; LAUNCH 60 FPS SORTIE &rarr;
          </button>
        </div>
      </div>
    `;

    this.overlay.querySelectorAll('[data-bay]').forEach((el) => {
      el.addEventListener('click', () => {
        this.selectedBay = Number((el as HTMLElement).dataset.bay);
        this.statusFlash = '';
        this.audio.playBeep(700, 0.05);
        this.renderUi();
      });
    });

    this.overlay.querySelectorAll('[data-wpn]').forEach((el) => {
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

    this.overlay.querySelector('#btn-arm-back')?.addEventListener('click', () => {
      this.view = 'notebook_hub';
      this.renderUi();
    });

    this.overlay.querySelector('#btn-launch')?.addEventListener('click', () => {
      this.audio.playBeep(1040, 0.1);
      this.onLaunchFlight(m);
    });
  }
}
