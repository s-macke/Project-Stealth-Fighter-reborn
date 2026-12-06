/**
 * Stage 1: Authentic C64 Boot & Animated Title Sequence (`docs/GAME_FLOW.md` §1)
 *
 * Follows the real C64 boot order:
 *   1. `d3` + `wd`  — Live 60 FPS animated F-19 Stealth Fighter CAD vector blueprint
 *                     (symmetric top + front elevations, then side profile in C64 Light Blue)
 *   2. `lg`         — Red-on-Black MicroProse splash logo
 *   3. `mm` + `tn`  — 60 FPS Parallax Animated Title (shimmering F-19, scrolling moon `$3B`,
 *                     5 scrolling black clouds, scrolling mountains, red 2x "STEALTH FIGHTER")
 *   4. `cr`         — Copyright bitmap (loops back to `d3` blueprint)
 */

import type { D3BlueprintFile, GameAssets } from '../assets';
import type { SidAudioEngine } from '../audio/sidAudio';
import { C64_PALETTE } from '../palette';

const CLOUD_LANES = [
  { img: 'title_cloud_0', x0: 40, y: 26, speed: 12 },
  { img: 'title_cloud_1', x0: 115, y: 18, speed: 15 },
  { img: 'title_cloud_2', x0: 195, y: 28, speed: 11 },
  { img: 'title_cloud_3', x0: 270, y: 20, speed: 14 },
  { img: 'title_cloud_4', x0: 335, y: 27, speed: 13 },
] as const;

export class TitleScreen {
  private elapsed = 0;
  private scrollX = 0;
  private moonX = 256; // Verified tt.asm:$2B11 ($0118 - 24 = 256)
  private phase: 'blueprint' | 'logo' | 'parallax' | 'copyright' = 'blueprint';

  constructor(
    private assets: GameAssets,
    private audio: SidAudioEngine,
    private overlay: HTMLElement,
    private onContinue: () => void,
    private onQuickFlight: () => void
  ) {}

  public mount(): void {
    this.elapsed = 0;
    this.scrollX = 0;
    this.moonX = 256;
    this.phase = 'blueprint';
    this.overlay.classList.add('interactive');
    this.overlay.innerHTML = `
      <div class="c64-hint" style="cursor:pointer" id="title-start-hint">
        [SPACE / ENTER] START CAREER &nbsp;|&nbsp; [F] QUICK FLIGHT &nbsp;|&nbsp; [TAB] NEXT INTRO SCREEN &nbsp;|&nbsp; <button id="title-music">[L] PLAY MUSIC</button>
      </div>
    `;
    this.overlay.querySelector('#title-music')?.addEventListener('click', (event) => {
      event.stopPropagation();
      this.playMusic();
    });
    const go = () => {
      this.audio.unlock();
      this.audio.playBeep(820, 0.06);
      this.onContinue();
    };
    const hint = this.overlay.querySelector('#title-start-hint');
    hint?.addEventListener('click', (e) => {
      e.stopPropagation();
      go();
    });
    this.overlay.onclick = go;
  }

  private playMusic(): void {
    this.audio.startTitleMusic(this.assets.titleScore);
    const button = this.overlay.querySelector<HTMLButtonElement>('#title-music');
    if (button) button.hidden = true;
  }

  public unmount(): void {
    this.audio.stopTitleMusic();
    this.overlay.onclick = null;
    this.overlay.innerHTML = '';
    this.overlay.classList.remove('interactive');
  }

  public onKeyDown(e: KeyboardEvent): void {
    if ((e.key === 'Enter' || e.key === ' ') && (e.target as HTMLElement)?.id === 'title-music') return;
    if (e.key === 'Enter' || e.key === ' ') {
      e.preventDefault();
      this.audio.unlock();
      this.audio.playBeep(820, 0.06);
      this.onContinue();
    } else if (e.key.toLowerCase() === 'f') {
      e.preventDefault();
      this.audio.unlock();
      this.onQuickFlight();
    } else if (e.key.toLowerCase() === 'l') {
      this.playMusic();
    } else if (e.key === 'Tab') {
      this.playMusic();
      e.preventDefault();
      const order: TitleScreen['phase'][] = ['blueprint', 'logo', 'parallax', 'copyright'];
      this.phase = order[(order.indexOf(this.phase) + 1) % order.length];
      this.elapsed = 0;
    }
  }

  private renderD3Blueprint(
    ctx: CanvasRenderingContext2D,
    bp: D3BlueprintFile,
    w: number,
    h: number
  ): void {
    const sx = w / 320;
    const sy = h / 200;

    // 1. Background `wd` bitmap ("PROJECT: STEALTH FIGHTER" + "CLASSIFIED" in Light Blue)
    const wdImg = this.assets.images['wd'];
    if (wdImg) {
      ctx.drawImage(wdImg, 0, 0, w, h);
    }

    const fgColor = C64_PALETTE[bp.fg_c64_color & 15] ?? C64_PALETTE[14];
    const bgColor = C64_PALETTE[0];
    ctx.lineWidth = Math.max(1, sx * 0.95);
    ctx.lineCap = 'square';

    const drawCmd = (
      cmd: ['P', number, number, number] | ['L', number, number, number, number, number],
      frac = 1
    ): { x: number; y: number } => {
      if (cmd[0] === 'P') {
        const [, x, y, c] = cmd;
        ctx.fillStyle = c ? fgColor : bgColor;
        ctx.fillRect(x * sx, y * sy, sx, sy);
        return { x: x * sx, y: y * sy };
      }
      const [, x0, y0, x1, y1, c] = cmd;
      const ex = x0 + (x1 - x0) * frac;
      const ey = y0 + (y1 - y0) * frac;
      ctx.strokeStyle = c ? fgColor : bgColor;
      ctx.beginPath();
      ctx.moveTo(x0 * sx, y0 * sy);
      ctx.lineTo(ex * sx, ey * sy);
      ctx.stroke();
      return { x: ex * sx, y: ey * sy };
    };

    // 2. Border & divider streams ($8548, $859D) drawn immediately like C64 before VIC display enable
    for (const cmd of bp.border) {
      drawCmd(cmd);
    }

    // 3. Animate the 570 CAD vector plotter commands smoothly over ~4.8 seconds at 60 FPS!
    const total = bp.strokes.length;
    const progress = Math.min(total, this.elapsed * (total / 4.8));
    const whole = Math.floor(progress);
    const partial = progress - whole;

    let penPos: { x: number; y: number } | null = null;
    for (let i = 0; i < whole; i++) {
      penPos = drawCmd(bp.strokes[i], 1);
    }
    if (whole < total && partial > 0) {
      penPos = drawCmd(bp.strokes[whole], partial);
    }

    // Subtle glowing white CAD pen-plotter cursor while actively drawing
    if (whole < total && penPos) {
      ctx.fillStyle = C64_PALETTE[1];
      ctx.fillRect(penPos.x - 1.5 * sx, penPos.y - 1.5 * sy, 3 * sx, 3 * sy);
    }
  }

  public updateAndRender(
    ctx: CanvasRenderingContext2D,
    w: number,
    h: number,
    dt: number
  ): void {
    this.elapsed += dt;
    this.scrollX = (this.scrollX + 38 * dt) % 640;
    this.moonX -= 5 * dt;
    if (this.moonX < -28) this.moonX = 330;

    // Authentic C64 boot sequence timing: Blueprint (7s) -> Logo (2.8s) -> Parallax (12s) -> Copyright (3.2s)
    if (this.phase === 'blueprint' && this.elapsed > 7.0) {
      this.phase = 'logo';
      this.elapsed = 0;
    } else if (this.phase === 'logo' && this.elapsed > 2.8) {
      this.phase = 'parallax';
      this.elapsed = 0;
    } else if (this.phase === 'parallax' && this.elapsed > 12.0) {
      this.phase = 'copyright';
      this.elapsed = 0;
    } else if (this.phase === 'copyright' && this.elapsed > 3.2) {
      this.phase = 'blueprint';
      this.elapsed = 0;
    }

    ctx.imageSmoothingEnabled = false;
    ctx.fillStyle = '#000';
    ctx.fillRect(0, 0, w, h);

    if (this.phase === 'blueprint') {
      this.renderD3Blueprint(ctx, this.assets.d3Blueprint, w, h);
    } else if (this.phase === 'logo') {
      const img = this.assets.images['lg'];
      if (img) ctx.drawImage(img, 0, 0, w, h);
    } else if (this.phase === 'parallax') {
      const sx = w / 320;
      const sy = h / 200;
      const shimmer = Math.floor(this.elapsed * 6) & 3;
      const topImg = this.assets.images[`title_top_${shimmer}`];
      const terrainImg = this.assets.images['title_terrain'];
      const logoImg = this.assets.images['title_logo_overlay'];
      const moonImg = this.assets.images['title_moon'];

      const topH = Math.round(120 * sy);
      const botH = h - topH;

      if (topImg) ctx.drawImage(topImg, 0, 0, w, topH);
      if (moonImg) ctx.drawImage(moonImg, this.moonX * sx, 27 * sy, 24 * sx, 21 * sy);
      for (const c of CLOUD_LANES) {
        const cImg = this.assets.images[c.img];
        if (!cImg) continue;
        const cx = ((((c.x0 - this.elapsed * c.speed) % 380) + 380) % 380) - 48;
        ctx.drawImage(cImg, cx * sx, c.y * sy, 48 * sx, 21 * sy);
      }
      if (terrainImg) {
        const offset = Math.floor(this.scrollX);
        const first = Math.min(320, terrainImg.width - offset);
        ctx.drawImage(terrainImg, offset, 0, first, 80, 0, topH, first * sx, botH);
        if (first < 320) {
          ctx.drawImage(terrainImg, 0, 0, 320 - first, 80, first * sx, topH, w - first * sx, botH);
        }
      }
      if (logoImg) ctx.drawImage(logoImg, 0, topH, w, botH);
    } else {
      const img = this.assets.images['cr'];
      if (img) ctx.drawImage(img, 0, 0, w, h);
    }
  }
}
