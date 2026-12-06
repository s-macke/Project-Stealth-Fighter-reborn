/** Ordered SID writes from the original title player, one array per video frame. */
export interface TitleScore {
  hz: number;
  frames: number[][];
  transition: number;
}

const attackSeconds = [.002,.008,.016,.024,.038,.056,.068,.080,.100,.250,.500,.800,1,3,5,8];
const decaySeconds = [.006,.024,.048,.072,.114,.168,.204,.240,.300,.750,1.5,2.4,3,9,15,24];

/** Digital approximation of the pulse, triangle, ring modulation and noise used by ms. */
export class TitleSynth {
  private regs = new Uint8Array(25);
  private voices = Array.from({length: 3}, () => ({
    phase: 0, level: 0, attacking: false, noise: 0x7ffff8,
  }));
  private frame = 0;
  private untilFrame = 0;

  constructor(private score: TitleScore, private sampleRate: number) {}

  render(output: Float32Array): void {
    for (let i = 0; i < output.length; i++) {
      if (this.untilFrame <= 0) {
        const writes = this.score.frames[this.frame];
        for (let j = 0; j < writes.length; j += 2) {
          const reg = writes[j], value = writes[j + 1];
          if (reg < 21 && reg % 7 === 4 && ((this.regs[reg] ^ value) & 1)) {
            this.voices[Math.floor(reg / 7)].attacking = !!(value & 1);
          }
          this.regs[reg] = value;
        }
        this.frame = (this.frame + 1) % this.score.frames.length;
        this.untilFrame += this.sampleRate;
      }
      this.untilFrame -= this.score.hz;
      let mix = 0;
      for (let v = 0; v < 3; v++) {
        const voice = this.voices[v], r = v * 7;
        const ctl = this.regs[r + 4], ad = this.regs[r + 5], sr = this.regs[r + 6];
        const increment = (this.regs[r] + 256 * this.regs[r + 1]) * 985248 / (16777216 * this.sampleRate);
        const nextPhase = voice.phase + increment;
        // The SID clocks its noise register on each rising edge of oscillator bit 19.
        const clocks = Math.floor(nextPhase * 16 + .5) - Math.floor(voice.phase * 16 + .5);
        for (let c = 0; c < clocks; c++) {
          const bit = ((voice.noise >> 22) ^ (voice.noise >> 17)) & 1;
          voice.noise = ((voice.noise << 1) | bit) & 0x7fffff;
        }
        voice.phase = nextPhase % 1;
        if (voice.attacking) {
          voice.level = Math.min(1, voice.level + 1 / (attackSeconds[ad >> 4] * this.sampleRate));
          if (voice.level === 1) voice.attacking = false;
        } else {
          const sustain = ctl & 1 ? (sr >> 4) / 15 : 0;
          const time = decaySeconds[(ctl & 1 ? ad : sr) & 15];
          if (voice.level > sustain) voice.level = Math.max(sustain, voice.level - 1 / (time * this.sampleRate));
        }
        let wave = 0;
        if (ctl & 128) wave = (voice.noise >>> 15) / 127.5 - 1;
        else if (ctl & 64) wave = voice.phase < (this.regs[r+2] + ((this.regs[r+3] & 15) << 8)) / 4096 ? 1 : -1;
        else if (ctl & 16) {
          wave = 1 - 4 * Math.abs(voice.phase - .5);
          if ((ctl & 4) && this.voices[(v+2)%3].phase >= .5) wave = -wave;
        }
        mix += wave * voice.level;
      }
      output[i] = mix * (this.regs[24] & 15) / 45;
    }
  }
}

export function playTitleScore(ctx: AudioContext, master: GainNode, score: TitleScore): () => void {
  const synth = new TitleSynth(score, ctx.sampleRate);
  const sources = new Set<AudioBufferSourceNode>();
  let next = ctx.currentTime;
  const schedule = () => {
    if (ctx.state !== 'running') return;
    next = Math.max(next, ctx.currentTime);
    while (next < ctx.currentTime + 0.3) {
      const buffer = ctx.createBuffer(1, Math.round(ctx.sampleRate / 5), ctx.sampleRate);
      synth.render(buffer.getChannelData(0));
      const source = ctx.createBufferSource();
      source.buffer = buffer;
      sources.add(source);
      source.connect(master);
      source.onended = () => { source.disconnect(); sources.delete(source); };
      source.start(next);
      next += buffer.duration;
    }
  };
  schedule();
  const timer = window.setInterval(schedule, 100);
  return () => {
    window.clearInterval(timer);
    for (const source of sources) {
      try { source.stop(); } catch { /* ignore already stopped */ }
      source.disconnect();
    }
    sources.clear();
  };
}
