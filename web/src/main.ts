import { SolidScene } from './sim/solidScene';
/**
 * Main entry point for the 60 FPS C64 Project: Stealth Fighter Web Port.
 *
 * Orchestrates asset loading, screen transitions (Title -> Pre-Flight -> Flight -> Debrief),
 * 60 FPS `requestAnimationFrame` rendering, Hi-Res (640x400) vs Native C64 (320x200) toggle,
 * SID Web Audio unlock/mute, isolated Quick Flight sandbox, stuck-key blur reset, and Help modal.
 */

import { loadAllAssets, type GameAssets } from './assets';
import { SidAudioEngine } from './audio/sidAudio';
import { DebriefScreen } from './screens/DebriefScreen';
import { FlightScreen } from './screens/FlightScreen';
import { PreFlightScreens } from './screens/PreFlightScreens';
import { TitleScreen } from './screens/TitleScreen';
import type { DrawDistanceMode } from './sim/renderer3d';
import { generateMission } from './state/missionGen';
import { applyDebriefToPilot, evaluateDebriefing } from './state/scoring';
import {
  createDefaultPilot,
  loadPilotFromStorage,
  loadUserSettings,
  saveUserSettings,
  upsertPilotInRoster,
  type FlightOutcomeReport,
  type GeneratedMission,
  type PilotRecord,
  type UserSettings,
} from './state/types';

type ActiveMode = 'loading' | 'title' | 'preflight' | 'flight' | 'debrief';

class StealthFighterApp {
  private canvas: HTMLCanvasElement;
  private ctx: CanvasRenderingContext2D;
  private overlay: HTMLElement;
  private statusLeft: HTMLElement;
  private statusRight: HTMLElement;

  private audio = new SidAudioEngine();
  private assets: GameAssets | null = null;
  private hiRes = true;
  private solidScene?: SolidScene;
  private solidEnabled = false;
  private drawDistance: DrawDistanceMode = 'full';

  private mode: ActiveMode = 'loading';
  private pilot: PilotRecord = loadPilotFromStorage() ?? createDefaultPilot('MAVERICK');
  private settings: UserSettings = loadUserSettings();
  private touchControlsEnabled =
    this.settings.touchControls ??
    (typeof window !== 'undefined' && window.matchMedia?.('(pointer: coarse)').matches);
  private mission: GeneratedMission | null = null;
  private isQuickFlightRun = false;

  private titleScreen: TitleScreen | null = null;
  private preFlight: PreFlightScreens | null = null;
  private flightScreen: FlightScreen | null = null;
  private debriefScreen: DebriefScreen | null = null;

  private lastTime = performance.now();
  private fpsFrames = 0;
  private fpsAccum = 0;
  private currentFps = 60;

  constructor() {
    this.canvas = document.getElementById('screen') as HTMLCanvasElement;
    this.ctx = this.canvas.getContext('2d')!;
    this.overlay = document.getElementById('ui-overlay') as HTMLElement;
    this.statusLeft = document.getElementById('status-left') as HTMLElement;
    this.statusRight = document.getElementById('status-right') as HTMLElement;

    this.audio.setVolumes(this.settings.musicVolume, this.settings.sfxVolume);
    this.bindChromeButtons();
    this.bindSettingsAndTouch();
    this.bindGlobalEvents();
    void this.boot();
  }

  private bindChromeButtons(): void {
    const btnAudio = document.getElementById('btn-audio')!;
    btnAudio.addEventListener('click', () => {
      this.audio.unlock();
      const muted = this.audio.toggleMute();
      btnAudio.textContent = muted ? 'SFX: OFF' : 'SFX: ON';
      btnAudio.classList.toggle('active', !muted);
      btnAudio.blur();
    });
    btnAudio.classList.add('active');

    const btnRes = document.getElementById('btn-res')!;
    btnRes.addEventListener('click', () => {
      this.hiRes = !this.hiRes;
      this.canvas.width = this.hiRes ? 640 : 320;
      this.canvas.height = this.hiRes ? 400 : 200;
      btnRes.textContent = this.hiRes ? '3D: HI-RES' : '3D: C64 320×200';
      this.audio.playBeep(760, 0.05);
      btnRes.blur();
    });

    const btnSolid = document.getElementById('btn-solid') as HTMLButtonElement;
    btnSolid.onclick = () => {
      try {
        this.solidScene ??= new SolidScene();
        this.solidEnabled = !this.solidEnabled;
        btnSolid.textContent = this.solidEnabled ? '3D: SOLID' : '3D: WIRE';
        btnSolid.setAttribute('aria-pressed', String(this.solidEnabled));
        btnSolid.classList.toggle('active', this.solidEnabled);
        this.audio.playBeep(760, 0.05);
      } catch {
        btnSolid.textContent = '3D: WIRE (WEBGL UNAVAILABLE)';
        btnSolid.disabled = true;
      }
      btnSolid.blur();
    };
    const btnDist = document.getElementById('btn-dist')!;
    const cycleDist = () => {
      const order: DrawDistanceMode[] = ['full', 'extended', 'c64'];
      this.drawDistance = order[(order.indexOf(this.drawDistance) + 1) % order.length];
      btnDist.textContent =
        this.drawDistance === 'full'
          ? 'DRAW: FULL'
          : this.drawDistance === 'extended'
            ? 'DRAW: 5×5'
            : 'DRAW: C64 3×3';
      btnDist.classList.toggle('active', this.drawDistance === 'full');
      this.audio.playBeep(760, 0.05);
      btnDist.blur();
    };
    btnDist.addEventListener('click', cycleDist);
    btnDist.classList.add('active');

    const btnQuick = document.getElementById('btn-quickflight')!;
    btnQuick.addEventListener('click', () => {
      this.audio.unlock();
      this.startQuickFlight();
      btnQuick.blur();
    });

    const helpModal = document.getElementById('help-modal')!;
    const toggleHelp = () => {
      const opening = helpModal.classList.contains('hidden');
      helpModal.classList.toggle('hidden');
      if (opening) {
        document.getElementById('settings-modal')?.classList.add('hidden');
        this.flightScreen?.resetInput();
      }
      (document.activeElement as HTMLElement | null)?.blur();
    };
    document.getElementById('btn-help')!.addEventListener('click', toggleHelp);
    document.getElementById('btn-close-help')!.addEventListener('click', toggleHelp);
  }

  private updateTouchOverlayVisibility(): void {
    const el = document.getElementById('touch-controls');
    if (!el) return;
    el.classList.toggle('hidden', !(this.mode === 'flight' && this.touchControlsEnabled));
  }

  private bindSettingsAndTouch(): void {
    const modal = document.getElementById('settings-modal');
    const btnOpen = document.getElementById('btn-settings');
    const btnClose = document.getElementById('btn-close-settings');
    const rngMusic = document.getElementById('set-music-vol') as HTMLInputElement | null;
    const rngSfx = document.getElementById('set-sfx-vol') as HTMLInputElement | null;
    const chkInvert = document.getElementById('set-invert-y') as HTMLInputElement | null;
    const rngSens = document.getElementById('set-stick-sens') as HTMLInputElement | null;
    const chkTouch = document.getElementById('set-touch-ui') as HTMLInputElement | null;

    const syncControls = () => {
      if (rngMusic) rngMusic.value = String(Math.round(this.settings.musicVolume * 100));
      if (rngSfx) rngSfx.value = String(Math.round(this.settings.sfxVolume * 100));
      if (chkInvert) chkInvert.checked = this.settings.invertPitch;
      if (rngSens) rngSens.value = String(Math.round(this.settings.stickSensitivity * 100));
      if (chkTouch) chkTouch.checked = this.touchControlsEnabled;
    };
    syncControls();

    const applySettings = () => {
      if (rngMusic) this.settings.musicVolume = Number(rngMusic.value) / 100;
      if (rngSfx) this.settings.sfxVolume = Number(rngSfx.value) / 100;
      if (chkInvert) this.settings.invertPitch = chkInvert.checked;
      if (rngSens) this.settings.stickSensitivity = Number(rngSens.value) / 100;
      if (chkTouch) {
        this.touchControlsEnabled = chkTouch.checked;
        this.settings.touchControls = chkTouch.checked;
      }
      this.audio.setVolumes(this.settings.musicVolume, this.settings.sfxVolume);
      this.flightScreen?.setControlSettings(this.settings.invertPitch, this.settings.stickSensitivity);
      this.updateTouchOverlayVisibility();
      saveUserSettings(this.settings);
    };

    rngMusic?.addEventListener('input', applySettings);
    rngSfx?.addEventListener('input', applySettings);
    chkInvert?.addEventListener('change', applySettings);
    rngSens?.addEventListener('input', applySettings);
    chkTouch?.addEventListener('change', applySettings);

    const toggleSettings = () => {
      if (!modal) return;
      const opening = modal.classList.contains('hidden');
      modal.classList.toggle('hidden');
      if (opening) {
        document.getElementById('help-modal')?.classList.add('hidden');
        this.flightScreen?.resetInput();
        syncControls();
      }
      (document.activeElement as HTMLElement | null)?.blur();
    };
    btnOpen?.addEventListener('click', toggleSettings);
    btnClose?.addEventListener('click', toggleSettings);

    // Bind on-screen touch flight controls with per-pointerId tracking so hover-out never cancels keyboard inputs
    const holdBtns = document.querySelectorAll<HTMLElement>('#touch-controls [data-hold]');
    holdBtns.forEach((btn) => {
      const ctrl = btn.dataset.hold as
        | 'pitchUp'
        | 'pitchDown'
        | 'rollLeft'
        | 'rollRight'
        | 'throttleUp'
        | 'throttleDown'
        | 'fireCannon';
      const activePointers = new Set<number>();
      btn.addEventListener('pointerdown', (ev) => {
        ev.preventDefault();
        this.audio.unlock();
        activePointers.add(ev.pointerId);
        btn.setPointerCapture?.(ev.pointerId);
        this.flightScreen?.setTouchControl(ctrl, true);
      });
      const release = (ev: PointerEvent) => {
        if (!activePointers.delete(ev.pointerId)) return;
        ev.preventDefault();
        if (activePointers.size === 0) {
          this.flightScreen?.setTouchControl(ctrl, false);
        }
      };
      btn.addEventListener('pointerup', release);
      btn.addEventListener('pointercancel', release);
      btn.addEventListener('lostpointercapture', release);
    });
    const actBtns = document.querySelectorAll<HTMLElement>('#touch-controls [data-act]');
    actBtns.forEach((btn) => {
      const activePointers = new Set<number>();
      btn.addEventListener('pointerdown', (ev) => {
        ev.preventDefault();
        this.audio.unlock();
        activePointers.add(ev.pointerId);
        btn.setPointerCapture?.(ev.pointerId);
        if (btn.dataset.act) this.flightScreen?.triggerTouchAction(btn.dataset.act);
      });
      const release = (ev: PointerEvent) => {
        if (!activePointers.delete(ev.pointerId)) return;
        ev.preventDefault();
        if (activePointers.size === 0 && btn.dataset.act) {
          this.flightScreen?.releaseTouchAction(btn.dataset.act);
        }
      };
      btn.addEventListener('pointerup', release);
      btn.addEventListener('pointercancel', release);
      btn.addEventListener('lostpointercapture', release);
    });
  }

  private bindGlobalEvents(): void {
    // Global pointer unlock for browser Web Audio autoplay policy
    window.addEventListener('pointerdown', () => this.audio.unlock(), { passive: true });

    // Click inside Left MFD on canvas during flight to plot active INS waypoint (#1-#4)
    this.canvas.addEventListener('pointerdown', (e) => {
      if (this.mode !== 'flight' || !this.flightScreen) return;
      const rect = this.canvas.getBoundingClientRect();
      if (rect.width <= 0 || rect.height <= 0) return;
      const normX = (e.clientX - rect.left) / rect.width;
      const normY = (e.clientY - rect.top) / rect.height;
      this.flightScreen.onCanvasClick(normX, normY);
    });

    // Prevent stuck flight keys on Alt-Tab / window focus loss / tab hide
    window.addEventListener('blur', () => this.flightScreen?.resetInput());
    document.addEventListener('visibilitychange', () => {
      if (document.hidden) this.flightScreen?.resetInput();
    });

    window.addEventListener('keydown', (e) => {
      this.audio.unlock();
      const helpModal = document.getElementById('help-modal')!;
      const settingsModal = document.getElementById('settings-modal');
      const helpOpen = !helpModal.classList.contains('hidden');
      const settingsOpen = Boolean(settingsModal && !settingsModal.classList.contains('hidden'));
      if (helpOpen || settingsOpen) {
        if (e.key === 'Escape' || (helpOpen && e.key.toLowerCase() === 'h' && !(document.activeElement instanceof HTMLInputElement))) {
          helpModal.classList.add('hidden');
          settingsModal?.classList.add('hidden');
          (document.activeElement as HTMLElement | null)?.blur();
        }
        return;
      }
      if (e.key.toLowerCase() === 'h' && !(document.activeElement instanceof HTMLInputElement)) {
        helpModal.classList.remove('hidden');
        this.flightScreen?.resetInput();
        return;
      }
      if (e.key.toLowerCase() === 'm' && !(document.activeElement instanceof HTMLInputElement)) {
        const muted = this.audio.toggleMute();
        const btnAudio = document.getElementById('btn-audio')!;
        btnAudio.textContent = muted ? 'SFX: OFF' : 'SFX: ON';
        btnAudio.classList.toggle('active', !muted);
        return;
      }

      if (e.code === 'BracketRight' && !(document.activeElement instanceof HTMLInputElement)) {
        document.getElementById('btn-dist')?.click();
        return;
      }

      if (this.mode === 'title') this.titleScreen?.onKeyDown(e);
      else if (this.mode === 'preflight') this.preFlight?.onKeyDown(e);
      else if (this.mode === 'flight') this.flightScreen?.onKeyDown(e);
      else if (this.mode === 'debrief') this.debriefScreen?.onKeyDown(e);
    });

    window.addEventListener('keyup', (e) => {
      if (this.mode === 'flight') this.flightScreen?.onKeyUp(e);
    });
  }

  private async boot(): Promise<void> {
    try {
      this.assets = await loadAllAssets((msg) => {
        this.statusLeft.textContent = msg;
      });
      this.enterTitle();
      this.lastTime = performance.now();
      requestAnimationFrame((t) => this.loop(t));
    } catch (err) {
      this.statusLeft.textContent = `Asset load error: ${String(err)}`;
      this.ctx.fillStyle = '#000';
      this.ctx.fillRect(0, 0, this.canvas.width, this.canvas.height);
      this.ctx.fillStyle = '#c46c71';
      this.ctx.font = '14px monospace';
      this.ctx.fillText('Failed to load C64 assets. Run `npm run extract-assets`.', 20, 40);
    }
  }

  private unmountAll(): void {
    this.titleScreen?.unmount();
    this.preFlight?.unmount();
    this.flightScreen?.unmount();
    this.debriefScreen?.unmount();
    this.titleScreen = null;
    this.preFlight = null;
    this.flightScreen = null;
    this.debriefScreen = null;
    document.getElementById('touch-controls')?.classList.add('hidden');
  }

  private enterTitle(): void {
    if (!this.assets) return;
    this.unmountAll();
    this.mode = 'title';
    this.titleScreen = new TitleScreen(
      this.assets,
      this.audio,
      this.overlay,
      () => this.enterPreFlight(),
      () => this.startQuickFlight()
    );
    this.titleScreen.mount();
    this.statusLeft.textContent = 'Title Sequence (Press Space/Enter to start career, F for Quick Flight)';
  }

  private enterPreFlight(): void {
    if (!this.assets) return;
    this.unmountAll();
    this.mode = 'preflight';
    this.preFlight = new PreFlightScreens(
      this.assets,
      this.audio,
      this.overlay,
      () => this.pilot,
      (p) => {
        this.pilot = p;
      },
      () => this.mission,
      (m) => {
        this.mission = m;
      },
      (m) => {
        this.isQuickFlightRun = false;
        this.enterFlight(m);
      }
    );
    this.preFlight.mount('pilot_clipboard');
    this.statusLeft.textContent = `Pilot Clipboard — ${this.pilot.callsign}`;
  }

  private startQuickFlight(): void {
    if (!this.assets) return;
    const mission = generateMission(this.assets, {
      region: 1, // Libya combat theater with USS Carrier + Tripoli SAM net
      tension: 1,
      category: 1,
      enemyQuality: 1,
      landingMode: 1,
    });
    mission.isNight = false;
    this.mission = mission;
    this.isQuickFlightRun = true;
    this.enterFlight(mission);
  }

  private enterFlight(mission: GeneratedMission): void {
    if (!this.assets) return;
    this.unmountAll();
    this.mode = 'flight';
    this.flightScreen = new FlightScreen(
      this.assets,
      this.audio,
      this.overlay,
      mission,
      (report) => this.enterDebrief(mission, report)
    );
    this.flightScreen.setControlSettings(this.settings.invertPitch, this.settings.stickSensitivity);
    this.flightScreen.mount();
    this.updateTouchOverlayVisibility();
  }

  private enterDebrief(mission: GeneratedMission, report: FlightOutcomeReport): void {
    if (!this.assets) return;
    this.unmountAll();
    this.mode = 'debrief';
    this.updateTouchOverlayVisibility();

    // Isolate Quick Flight from the career pilot (never kills or mutates career record!)
    const debriefPilot = this.isQuickFlightRun
      ? createDefaultPilot('TEST PILOT')
      : this.pilot;

    const evalResult = evaluateDebriefing(debriefPilot, mission, report);
    if (!this.isQuickFlightRun) {
      applyDebriefToPilot(this.pilot, mission, evalResult);
      // Record career progression in the Hall of Fame roster without overwriting manual Option 2/3 save slot
      upsertPilotInRoster(this.pilot);
    } else {
      applyDebriefToPilot(debriefPilot, mission, evalResult);
    }

    this.debriefScreen = new DebriefScreen(
      this.assets,
      this.audio,
      this.overlay,
      debriefPilot,
      mission,
      evalResult,
      this.isQuickFlightRun,
      () => this.enterPreFlight()
    );
    this.debriefScreen.mount();
    this.statusLeft.textContent = `Debriefing — Score: ${evalResult.missionScore} (${evalResult.missionScore * 10} pts)`;
  }

  private loop(now: number): void {
    const dt = Math.min(0.05, Math.max(0.001, (now - this.lastTime) / 1000));
    this.lastTime = now;

    this.fpsFrames += 1;
    this.fpsAccum += dt;
    if (this.fpsAccum >= 0.5) {
      this.currentFps = Math.round(this.fpsFrames / this.fpsAccum);
      this.fpsFrames = 0;
      this.fpsAccum = 0;
      this.statusRight.textContent = `${this.currentFps} FPS • ${this.canvas.width}×${this.canvas.height} • Colodore C64`;
    }

    const w = this.canvas.width;
    const h = this.canvas.height;

    if (this.mode === 'title' && this.titleScreen) {
      this.titleScreen.updateAndRender(this.ctx, w, h, dt);
    } else if (this.mode === 'preflight' && this.preFlight) {
      this.preFlight.renderCanvas(this.ctx, w, h);
    } else if (this.mode === 'flight' && this.flightScreen) {
      const fs = this.flightScreen;
      fs.updateAndRender(this.ctx, w, h, dt, this.drawDistance, this.solidEnabled ? this.solidScene : undefined);
      if (this.mode === 'flight' && this.flightScreen === fs) {
        this.statusLeft.textContent = fs.getTelemetrySummary();
      }
    } else if (this.mode === 'debrief' && this.debriefScreen) {
      this.debriefScreen.renderCanvas(this.ctx, w, h);
    }

    requestAnimationFrame((t) => this.loop(t));
  }
}

new StealthFighterApp();
