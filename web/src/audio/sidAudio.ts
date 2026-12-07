import { playSidFramesOnce, playTitleScore, type TitleScore } from './titleMusic';
/**
 * Authentic 3-Voice C64 SID Web Audio Synthesizer verified against `disasm/sb.asm`
 * ($C5D3-$C76E) & `disasm/n.asm` ($7BCF-$7C46):
 *   - Voice 1: Pure SID LFSR noise ($81) with variable clock playbackRate & linear
 *              volume scaling + sawtooth ($21/$20) turbine spool-up/down sweep.
 *   - Voice 2 (monophonic slot):
 *       * $C708 Vulcan Cannon: 14.7 Hz narrow pulse wave buzz
 *       * $7C22 Explosion: deep low-clocked SID noise rumble
 *       * $C72A Bomb Drop: oscillating downward triangle sweep
 *       * $7C16 Missile Launch: alternating SID noise rocket sweep
 *       * $C732 Touchdown Screech: high alternating triangle chirp
 *   - Voice 3 (monophonic slot):
 *       * $7BCF SAM Launch: 4 sawtooth pulses (~2050 Hz, 14-frame duty)
 *       * $7BEC Radar Lock: sustained ~858 Hz sawtooth tone
 *       * $7BF9/$7BFD Cockpit Ping: soft triangle wave blip
 */

interface ActiveVoiceCleanup {
  stop: () => void;
}

export class SidAudioEngine {
  private ctx: AudioContext | null = null;
  private master: GainNode | null = null;
  private musicGain: GainNode | null = null;
  private compressor: DynamicsCompressorNode | null = null;
  private muted = false;
  private paused = false;
  private musicVolume = 0.75;
  private sfxVolume = 0.85;

  // Voice 1 (Jet Engine — pure SID noise with variable playbackRate)
  private engineNoise: AudioBufferSourceNode | null = null;
  private engineGain: GainNode | null = null;
  private engineRunning = false;
  private engineStopTimer: number | null = null;
  private pendingEngineCleanup?: () => void;

  // Monophonic Voice 2 & Voice 3 handles (preempts prior SFX like real SID hardware)
  private voice2Active: ActiveVoiceCleanup | null = null;
  private voice3Active: ActiveVoiceCleanup | null = null;
  private activeCues = new Set<() => void>();

  private noiseBuffer: AudioBuffer | null = null;
  private narrowPulseWave: PeriodicWave | null = null;
  private visibilityBound = false;

  public isMuted(): boolean {
    return this.muted;
  }

  public setMuted(m: boolean): void {
    this.muted = m;
    if (!m && this.ctx && this.ctx.state === 'suspended') {
      void this.ctx.resume().then(() => this.applyMasterGain()).catch(() => {});
    }
    this.applyMasterGain();
  }

  public setPaused(p: boolean): void {
    this.paused = p;
    this.applyMasterGain();
  }

  public toggleMute(): boolean {
    this.setMuted(!this.muted);
    return this.muted;
  }

  public setVolumes(musicVol: number, sfxVol: number): void {
    this.musicVolume = Math.max(0, Math.min(1, musicVol));
    this.sfxVolume = Math.max(0, Math.min(1, sfxVol));
    this.applyMasterGain();
  }

  private applyMasterGain(): void {
    if (!this.master || !this.ctx) return;
    const targetSfx = this.muted || this.paused ? 0 : 0.32 * this.sfxVolume;
    const targetMusic = this.muted ? 0 : 0.34 * this.musicVolume;
    if (this.ctx.state !== 'running') {
      this.master.gain.value = targetSfx;
      if (this.musicGain) this.musicGain.gain.value = targetMusic;
      return;
    }
    const now = this.ctx.currentTime;
    this.master.gain.cancelScheduledValues(now);
    this.master.gain.setValueAtTime(this.master.gain.value, now);
    this.master.gain.setTargetAtTime(targetSfx, now, 0.02);
    if (this.musicGain) {
      this.musicGain.gain.cancelScheduledValues(now);
      this.musicGain.gain.setValueAtTime(this.musicGain.gain.value, now);
      this.musicGain.gain.setTargetAtTime(targetMusic, now, 0.02);
    }
  }

  private ensureContext(): AudioContext | null {
    if (typeof window === 'undefined') return null;
    if (!this.ctx) {
      const AudioCtx =
        window.AudioContext ||
        (window as unknown as { webkitAudioContext: typeof AudioContext }).webkitAudioContext;
      if (!AudioCtx) return null;
      this.ctx = new AudioCtx();

      this.compressor = this.ctx.createDynamicsCompressor();
      this.compressor.threshold.value = -10;
      this.compressor.knee.value = 12;
      this.compressor.ratio.value = 6;
      this.compressor.attack.value = 0.004;
      this.compressor.release.value = 0.08;

      this.master = this.ctx.createGain();
      this.master.gain.value = this.muted || this.paused ? 0 : 0.32 * this.sfxVolume;
      this.master.connect(this.compressor);
      this.musicGain = this.ctx.createGain();
      this.musicGain.gain.value = this.muted ? 0 : 0.34 * this.musicVolume;
      this.musicGain.connect(this.compressor);
      this.compressor.connect(this.ctx.destination);

      // Build 2-second authentic MOS 6581/8580 23-bit LFSR noise buffer using real output taps (20,18,14,11,9,5,2,0)
      const sr = this.ctx.sampleRate;
      const buf = this.ctx.createBuffer(1, sr * 2, sr);
      const ch = buf.getChannelData(0);
      let lfsr = 0x7ffff8;
      for (let i = 0; i < ch.length; i++) {
        if ((i & 3) === 0) {
          const bit = ((lfsr >> 22) ^ (lfsr >> 17)) & 1;
          lfsr = ((lfsr << 1) | bit) & 0x7fffff;
        }
        const out8 =
          (((lfsr >> 20) & 1) << 7) |
          (((lfsr >> 18) & 1) << 6) |
          (((lfsr >> 14) & 1) << 5) |
          (((lfsr >> 11) & 1) << 4) |
          (((lfsr >> 9) & 1) << 3) |
          (((lfsr >> 5) & 1) << 2) |
          (((lfsr >> 2) & 1) << 1) |
          (lfsr & 1);
        ch[i] = out8 / 127.5 - 1;
      }
      this.noiseBuffer = buf;

      // Narrow ~6% duty cycle pulse wave for C64 $C708 Vulcan cannon (PWHI=$01)
      const harmonics = 32;
      const real = new Float32Array(harmonics + 1);
      const imag = new Float32Array(harmonics + 1);
      const duty = 0.065;
      for (let n = 1; n <= harmonics; n++) {
        imag[n] = (2 / (n * Math.PI)) * Math.sin(n * Math.PI * duty);
      }
      this.narrowPulseWave = this.ctx.createPeriodicWave(real, imag);

      if (!this.visibilityBound) {
        this.visibilityBound = true;
        document.addEventListener('visibilitychange', () => {
          if (!this.ctx) return;
          if (document.hidden) {
            void this.ctx.suspend().catch(() => {});
          } else if (!this.muted) {
            void this.ctx
              .resume()
              .then(() => this.applyMasterGain())
              .catch(() => {});
          }
        });
      }
    }
    return this.ctx;
  }

  private stopScore?: () => void;
  private stopStinger?: () => void;
  private stingerGen = 0;

  public isAudioRunning(): boolean {
    return this.ctx?.state === 'running' && !this.muted;
  }

  public startTitleMusic(score: TitleScore): void {
    this.unlock();
    const dest = this.musicGain ?? this.master;
    if (this.ctx && dest && !this.stopScore) {
      this.stopScore = playTitleScore(this.ctx, dest, score);
    }
  }

  public stopTitleMusic(): void {
    this.stopScore?.();
    this.stopScore = undefined;
  }

  private cancelStinger(): void {
    this.stingerGen += 1;
    this.stopStinger?.();
    this.stopStinger = undefined;
  }

  /** Plays the authentic 3rd `ms` track (`$080C`, 77-frame classified teletype/page-scroll chime). */
  public playBootChime(score: TitleScore): void {
    if (!score.boot_chime?.length || this.muted) return;
    const ctx = this.ensureContext();
    const dest = this.musicGain ?? this.master;
    if (!ctx || !dest || ctx.state !== 'running') return;
    this.cancelStinger();
    this.stopStinger = playSidFramesOnce(ctx, dest, score.boot_chime, score.hz);
  }

  /** Plays authentic `Song B` (`$0809`, 298-frame jet afterburner fly-off + 3-note closing fanfare). */
  public playTitleExitStinger(score: TitleScore): void {
    if (this.muted) return;
    const ctx = this.ensureContext();
    const dest = this.musicGain ?? this.master;
    if (!ctx || !dest) return;
    const songB = score.song_b?.length ? score.song_b : score.frames.slice(score.transition);
    if (!songB.length) return;
    this.stopTitleMusic();
    this.cancelStinger();
    const gen = this.stingerGen;
    const start = () => {
      if (this.muted || this.stingerGen !== gen || ctx.state !== 'running') return;
      this.stopStinger = playSidFramesOnce(ctx, dest, songB, score.hz);
    };
    if (ctx.state === 'running') {
      start();
    } else if (ctx.state === 'suspended') {
      void ctx.resume().then(() => {
        this.applyMasterGain();
        start();
      }).catch(() => {});
    }
  }

  public unlock(): void {
    const ctx = this.ensureContext();
    if (ctx && ctx.state === 'suspended') {
      void ctx.resume().then(() => this.applyMasterGain()).catch(() => {});
    }
  }

  private getRunningContext(): AudioContext | null {
    const ctx = this.ensureContext();
    if (!ctx || !this.master || ctx.state !== 'running') return null;
    if (this.muted || this.paused) return null;
    return ctx;
  }

  private setVoice2(cleanup: ActiveVoiceCleanup): void {
    this.voice2Active?.stop();
    this.voice2Active = cleanup;
  }

  private setVoice3(cleanup: ActiveVoiceCleanup): void {
    this.voice3Active?.stop();
    this.voice3Active = cleanup;
  }

  // ---- Voice 1: Jet Engine Rumble ($C5D3-$C707) ----
  public startEngine(): void {
    // Entering flight silences any lingering title exit fanfare (`Song B`)
    this.cancelStinger();
    const ctx = this.ensureContext();
    if (!ctx || !this.master || !this.noiseBuffer) return;
    if (this.engineStopTimer !== null) {
      window.clearTimeout(this.engineStopTimer);
      this.engineStopTimer = null;
      this.pendingEngineCleanup?.();
      this.pendingEngineCleanup = undefined;
    }
    if (this.engineRunning) return;

    const gain = ctx.createGain();
    gain.gain.value = 0;

    const noise = ctx.createBufferSource();
    noise.buffer = this.noiseBuffer;
    noise.loop = true;
    noise.playbackRate.value = 0.12;

    noise.connect(gain);
    gain.connect(this.master);
    noise.start(0, Math.random() * 1.5);

    this.engineNoise = noise;
    this.engineGain = gain;
    this.engineRunning = true;
  }

  public updateEngine(engineState: number, airspeed: number, paused: boolean): void {
    if (!this.engineRunning || !this.ctx || this.ctx.state !== 'running') return;
    if (!this.engineNoise || !this.engineGain) return;

    const now = this.ctx.currentTime;
    if (paused || this.muted || engineState <= 0) {
      this.engineGain.gain.setTargetAtTime(0, now, 0.04);
      return;
    }
    // Pure SID noise clock scaling (sb.asm:$C67B-$C699: linear vol 4..12, pitch tracks airspeed/thrust)
    const rate = 0.08 + (engineState / 35) * 0.22 + (airspeed / 80) * 0.16;
    const vol = 0.05 + (engineState / 35) * 0.18;
    this.engineNoise.playbackRate.setTargetAtTime(rate, now, 0.05);
    this.engineGain.gain.setTargetAtTime(vol, now, 0.05);
  }

  /** Authentic C64 Voice 1 turbine spool-up (`$C5D3`: 1,924 -> 3,834 Hz sawtooth whine) & spin-down (`$C6D0`). */
  public playEngineSpool(spoolUp: boolean): void {
    const ctx = this.getRunningContext();
    if (!ctx || !this.master) return;
    const now = ctx.currentTime;
    const osc = ctx.createOscillator();
    const g = ctx.createGain();
    osc.type = 'sawtooth';
    if (spoolUp) {
      osc.frequency.setValueAtTime(1924, now);
      osc.frequency.exponentialRampToValueAtTime(3834, now + 2.4);
      g.gain.setValueAtTime(0.004, now);
      g.gain.linearRampToValueAtTime(0.09, now + 1.4);
      g.gain.exponentialRampToValueAtTime(0.001, now + 2.6);
    } else {
      osc.frequency.setValueAtTime(3834, now);
      osc.frequency.exponentialRampToValueAtTime(1400, now + 1.8);
      g.gain.setValueAtTime(0.08, now);
      g.gain.exponentialRampToValueAtTime(0.001, now + 1.9);
    }
    osc.connect(g);
    g.connect(this.master);
    const stopCue = () => {
      this.activeCues.delete(stopCue);
      try {
        osc.stop();
      } catch {
        // ignore
      }
      osc.disconnect();
      g.disconnect();
    };
    this.activeCues.add(stopCue);
    osc.onended = () => {
      this.activeCues.delete(stopCue);
      osc.disconnect();
      g.disconnect();
    };
    osc.start(now);
    osc.stop(now + (spoolUp ? 2.65 : 1.95));
  }

  public stopEngine(): void {
    this.cancelStinger();
    this.voice2Active?.stop();
    this.voice2Active = null;
    this.voice3Active?.stop();
    this.voice3Active = null;
    for (const stopCue of Array.from(this.activeCues)) stopCue();
    this.activeCues.clear();

    if (!this.engineRunning) return;
    const noise = this.engineNoise;
    const gain = this.engineGain;
    this.engineNoise = null;
    this.engineGain = null;
    this.engineRunning = false;

    const cleanup = () => {
      try {
        noise?.stop();
      } catch {
        // ignore
      }
      noise?.disconnect();
      gain?.disconnect();
    };

    if (this.ctx && gain && this.ctx.state === 'running') {
      const now = this.ctx.currentTime;
      gain.gain.cancelScheduledValues(now);
      gain.gain.setValueAtTime(gain.gain.value, now);
      gain.gain.linearRampToValueAtTime(0, now + 0.025);
      this.pendingEngineCleanup = cleanup;
      this.engineStopTimer = window.setTimeout(() => {
        cleanup();
        this.pendingEngineCleanup = undefined;
        this.engineStopTimer = null;
      }, 40);
    } else {
      cleanup();
    }
  }

  // ---- Voice 2: Authentic C64 Weapons, Explosions & Touchdown ----

  /** $C708: 20mm Vulcan Cannon — 14.7 Hz narrow pulse wave machine-gun buzz (~0.36s C64 burst) */
  public playCannonBurst(): void {
    const ctx = this.getRunningContext();
    if (!ctx || !this.master) return;
    const now = ctx.currentTime;
    const osc = ctx.createOscillator();
    const g = ctx.createGain();
    if (this.narrowPulseWave) osc.setPeriodicWave(this.narrowPulseWave);
    else osc.type = 'sawtooth';
    osc.frequency.setValueAtTime(14.7, now);
    g.gain.setValueAtTime(0.28, now);
    g.gain.setValueAtTime(0.26, now + 0.28);
    g.gain.exponentialRampToValueAtTime(0.001, now + 0.36);
    osc.connect(g);
    g.connect(this.master);

    const stop = () => {
      try {
        osc.stop();
      } catch {
        // ignore
      }
      osc.disconnect();
      g.disconnect();
    };
    osc.onended = () => {
      osc.disconnect();
      g.disconnect();
    };
    this.setVoice2({ stop });
    osc.start(now);
    osc.stop(now + 0.38);
  }

  /** $7C16: Missile Launch — 24-frame 10:1 alternating-pitch SID noise rocket sweep + 1.1s release tail */
  public playMissileLaunch(): void {
    const ctx = this.getRunningContext();
    if (!ctx || !this.master || !this.noiseBuffer) return;
    const now = ctx.currentTime;
    const src = ctx.createBufferSource();
    src.buffer = this.noiseBuffer;
    src.loop = true;
    // Authentic C64 24-frame alternating high hiss ($FE->$F4) / low rumble ($19->$0E, ~10:1 ratio)
    for (let i = 0; i < 24; i++) {
      const t = now + i * 0.02;
      src.playbackRate.setValueAtTime(
        i % 2 === 0 ? Math.max(0.4, 1.35 - i * 0.02) : Math.max(0.08, 0.14 - i * 0.002),
        t
      );
    }
    const g = ctx.createGain();
    g.gain.setValueAtTime(0.32, now);
    g.gain.setValueAtTime(0.26, now + 0.48);
    g.gain.exponentialRampToValueAtTime(0.001, now + 1.18);
    src.connect(g);
    g.connect(this.master);

    const stop = () => {
      try {
        src.stop();
      } catch {
        // ignore
      }
      src.disconnect();
      g.disconnect();
    };
    src.onended = () => {
      src.disconnect();
      g.disconnect();
    };
    this.setVoice2({ stop });
    src.start(now, Math.random() * 1.5);
    src.stop(now + 1.2);
  }

  /** $C72A: Bomb / Glide-Bomb Drop — 40-frame (0.80s) oscillating downward triangle sweep (316/271 -> 35 Hz) */
  public playBombDrop(): void {
    const ctx = this.getRunningContext();
    if (!ctx || !this.master) return;
    const now = ctx.currentTime;
    const osc = ctx.createOscillator();
    const g = ctx.createGain();
    osc.type = 'triangle';
    for (let i = 0; i < 40; i++) {
      const baseHz = Math.max(35, 316 - i * 7.2);
      osc.frequency.setValueAtTime(i % 2 === 0 ? baseHz : Math.max(30, baseHz - 45), now + i * 0.02);
    }
    g.gain.setValueAtTime(0.24, now);
    g.gain.setValueAtTime(0.20, now + 0.65);
    g.gain.exponentialRampToValueAtTime(0.001, now + 0.82);
    osc.connect(g);
    g.connect(this.master);

    const stop = () => {
      try {
        osc.stop();
      } catch {
        // ignore
      }
      osc.disconnect();
      g.disconnect();
    };
    osc.onended = () => {
      osc.disconnect();
      g.disconnect();
    };
    this.setVoice2({ stop });
    osc.start(now);
    osc.stop(now + 0.84);
  }

  /** $7C22: Explosion — deep low-clocked SID noise rumble (0.48s gate + 1.05s release tail) */
  public playExplosion(): void {
    const ctx = this.getRunningContext();
    if (!ctx || !this.master || !this.noiseBuffer) return;
    const now = ctx.currentTime;
    const src = ctx.createBufferSource();
    src.buffer = this.noiseBuffer;
    src.loop = true;
    src.playbackRate.setValueAtTime(0.16, now);
    src.playbackRate.exponentialRampToValueAtTime(0.045, now + 1.2);

    const g = ctx.createGain();
    g.gain.setValueAtTime(0.45, now);
    g.gain.setValueAtTime(0.36, now + 0.48);
    g.gain.exponentialRampToValueAtTime(0.001, now + 1.5);
    src.connect(g);
    g.connect(this.master);

    const stop = () => {
      try {
        src.stop();
      } catch {
        // ignore
      }
      src.disconnect();
      g.disconnect();
    };
    src.onended = () => {
      src.disconnect();
      g.disconnect();
    };
    this.setVoice2({ stop });
    src.start(now, Math.random() * 1.5);
    src.stop(now + 1.55);
  }

  /** $C732: Touchdown Tire Screech — 17-frame (0.34s) SID ring-modulated (`CTRL=$15`) triangle chirp */
  public playTouchdownScreech(): void {
    const ctx = this.getRunningContext();
    if (!ctx || !this.master) return;
    const now = ctx.currentTime;
    const carrier = ctx.createOscillator();
    const mod = ctx.createOscillator();
    const ringGain = ctx.createGain();
    const outGain = ctx.createGain();
    carrier.type = 'triangle';
    mod.type = 'square';
    mod.frequency.setValueAtTime(240, now);
    // Exact C64 17-frame stepping: 2616->2511 Hz / 1473->1368 Hz every 20ms
    for (let i = 0; i < 17; i++) {
      const step = Math.floor(i / 2);
      carrier.frequency.setValueAtTime(i % 2 === 0 ? 2616 - step * 13 : 1473 - step * 13, now + i * 0.02);
    }
    ringGain.gain.setValueAtTime(0, now);
    outGain.gain.setValueAtTime(0.24, now);
    outGain.gain.exponentialRampToValueAtTime(0.001, now + 0.36);
    carrier.connect(ringGain);
    mod.connect(ringGain.gain);
    ringGain.connect(outGain);
    outGain.connect(this.master);

    const stop = () => {
      try { carrier.stop(); } catch { /* ignore */ }
      try { mod.stop(); } catch { /* ignore */ }
      carrier.disconnect();
      mod.disconnect();
      ringGain.disconnect();
      outGain.disconnect();
    };
    carrier.onended = () => {
      carrier.disconnect();
      mod.disconnect();
      ringGain.disconnect();
      outGain.disconnect();
    };
    this.setVoice2({ stop });
    carrier.start(now);
    mod.start(now);
    carrier.stop(now + 0.37);
    mod.stop(now + 0.37);
  }

  // ---- Voice 3: Authentic C64 RWR/SAM Alerts & Soft Triangle Cockpit Pings ----

  /** $7BF9/$7BFD: Soft triangle wave cockpit ping */
  public playBeep(freq = 720, duration = 0.08): void {
    if (this.muted || this.paused) return;
    const ctx = this.ensureContext();
    if (!ctx || !this.master) return;
    const trigger = () => {
      if (this.muted || this.paused || !this.master || ctx.state !== 'running') return;
      const now = ctx.currentTime;
      const osc = ctx.createOscillator();
      const g = ctx.createGain();
      osc.type = 'triangle';
      osc.frequency.setValueAtTime(freq, now);
      g.gain.setValueAtTime(0.15, now);
      g.gain.exponentialRampToValueAtTime(0.001, now + duration);
      osc.connect(g);
      g.connect(this.master);

      const stop = () => {
        try {
          osc.stop();
        } catch {
          // ignore
        }
        osc.disconnect();
        g.disconnect();
      };
      osc.onended = () => {
        osc.disconnect();
        g.disconnect();
      };
      this.setVoice3({ stop });
      osc.start(now);
      osc.stop(now + duration + 0.01);
    };
    if (ctx.state === 'running') {
      trigger();
    } else if (ctx.state === 'suspended') {
      void ctx.resume().then(() => {
        this.applyMasterGain();
        trigger();
      }).catch(() => {});
    }
  }

  /** Web cockpit feedback. Keep mechanical sounds independent of the warning channel. */
  public playCockpitCue(cue: 'gearDown' | 'gearUp' | 'bayOpen' | 'bayClose' | 'chaff' | 'flare' | 'pullUp' | 'search'): void {
    const ctx = this.getRunningContext();
    if (!ctx || !this.master) return;
    const patterns: Record<typeof cue, [OscillatorType, number, number, number, number]> = {
      gearDown: ['sawtooth', 150, 65, .36, 1],
      gearUp: ['sawtooth', 65, 150, .36, 1],
      bayOpen: ['triangle', 220, 460, .09, 2],
      bayClose: ['triangle', 460, 220, .09, 2],
      chaff: ['square', 680, 270, .035, 3],
      flare: ['sawtooth', 1050, 170, .16, 1],
      pullUp: ['square', 620, 1230, .13, 2],
      search: ['triangle', 740, 740, .055, 1],
    };
    const [wave, start, end, duration, count] = patterns[cue];
    const now = ctx.currentTime;
    const osc = ctx.createOscillator(), gain = ctx.createGain();
    osc.type = wave;
    for (let i = 0; i < count; i++) {
      const t = now + i * (duration + .055);
      osc.frequency.setValueAtTime(start, t);
      osc.frequency.exponentialRampToValueAtTime(end, t + duration);
      gain.gain.setValueAtTime(.001, t);
      gain.gain.linearRampToValueAtTime(.12, t + .008);
      gain.gain.exponentialRampToValueAtTime(.001, t + duration);
    }
    osc.connect(gain);
    gain.connect(this.master);
    const stopCue = () => {
      this.activeCues.delete(stopCue);
      try { osc.stop(); } catch { /* ignore */ }
      osc.disconnect();
      gain.disconnect();
    };
    this.activeCues.add(stopCue);
    osc.onended = () => {
      this.activeCues.delete(stopCue);
      osc.disconnect();
      gain.disconnect();
    };
    osc.start(now);
    osc.stop(now + count * (duration + .055));
  }

  /** Authentic C64 Voice 3 two-pitch RWR ping: `$7BF9` 481 Hz (in range) vs `$7BFD` 1,443 Hz (detected). */
  public playRwrPing(detected: boolean): void {
    this.playBeep(detected ? 1443 : 481, 0.095);
  }

  /** Authentic C64 `SFX_SILENCE_VOICE3` (`sb.asm:$C766`): immediately cuts active RWR/SAM Voice 3 alarms on threat clear. */
  public silenceVoice3(): void {
    this.voice3Active?.stop();
    this.voice3Active = null;
  }

  /** $7BCF (urgent: 4x ~2015 Hz sawtooth pulses, 1.96s) / $7BEC (lock: sustained ~827 Hz sawtooth, 1.60s) */
  public playSamAlert(urgent: boolean): void {
    const ctx = this.getRunningContext();
    if (!ctx || !this.master) return;
    const now = ctx.currentTime;
    const osc = ctx.createOscillator();
    const g = ctx.createGain();
    osc.type = 'sawtooth';

    let endTime: number;
    if (urgent) {
      osc.frequency.setValueAtTime(2015, now);
      g.gain.setValueAtTime(0.001, now);
      for (let i = 0; i < 4; i++) {
        const t0 = now + i * 0.49;
        g.gain.setValueAtTime(0.16, t0);
        g.gain.setValueAtTime(0.16, t0 + 0.25);
        g.gain.exponentialRampToValueAtTime(0.001, t0 + 0.28);
      }
      endTime = now + 1.96;
    } else {
      osc.frequency.setValueAtTime(827, now);
      g.gain.setValueAtTime(0.14, now);
      g.gain.setValueAtTime(0.12, now + 1.45);
      g.gain.exponentialRampToValueAtTime(0.001, now + 1.6);
      endTime = now + 1.62;
    }

    osc.connect(g);
    g.connect(this.master);

    const stop = () => {
      try {
        osc.stop();
      } catch {
        // ignore
      }
      osc.disconnect();
      g.disconnect();
    };
    osc.onended = () => {
      osc.disconnect();
      g.disconnect();
    };
    this.setVoice3({ stop });
    osc.start(now);
    osc.stop(endTime);
  }
}
