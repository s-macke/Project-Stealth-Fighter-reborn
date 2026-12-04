/**
 * Stage 1: Authentic C64 Boot & Animated Parallax Title Sequence (`docs/GAME_FLOW.md` §1)
 *
 * Renders the 60 FPS parallax title (`mm` + `tn` + scrolling crescent moon `$3B` +
 * 5 scrolling black clouds `$39/$3A/$1E/$1F/$38` + shimmering F-19 + red 2x logo),
 * cycling attract-mode through `wd` (Blueprint), `lg` (Red MicroProse Logo), and `cr` (Copyright).
 */

import type { GameAssets } from '../assets';
import type { SidAudioEngine } from '../audio/sidAudio';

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
  private phase: 'parallax' | 'blueprint' | 'logo' | 'copyright' = 'parallax';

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
    this.phase = 'parallax';
    this.overlay.classList.add('interactive');
    this.overlay.innerHTML = `
      <div class="c64-hint" style="cursor:pointer" id="title-start-hint">
        PRESS [SPACE / ENTER] OR CLICK TO START CAREER &nbsp;|&nbsp; [F] QUICK FLIGHT
      </div>
    `;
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

  public unmount(): void {
    this.overlay.onclick = null;
    this.overlay.innerHTML = '';
    this.overlay.classList.remove('interactive');
  }

  public onKeyDown(e: KeyboardEvent): void {
    if (e.key === 'Enter' || e.key === ' ') {
      e.preventDefault();
      this.audio.unlock();
      this.audio.playBeep(820, 0.06);
      this.onContinue();
    } else if (e.key.toLowerCase() === 'f') {
      e.preventDefault();
      this.audio.unlock();
      this.onQuickFlight();
    } else if (e.key === 'Tab') {
      e.preventDefault();
      const order: TitleScreen['phase'][] = ['parallax', 'blueprint', 'logo', 'copyright'];
      this.phase = order[(order.indexOf(this.phase) + 1) % order.length];
      this.elapsed = 0;
    }
  }

  public updateAndRender(
    ctx: CanvasRenderingContext2D,
    w: number,
    h: number,
    dt: number
  ): void {
    this.elapsed += dt;
    this.scrollX = (this.scrollX + 38 * dt) % 320;
    this.moonX -= 5 * dt;
    if (this.moonX < -28) this.moonX = 330;

    if (this.phase === 'parallax' && this.elapsed > 11) {
      this.phase = 'blueprint';
      this.elapsed = 0;
    } else if (this.phase === 'blueprint' && this.elapsed > 4.5) {
      this.phase = 'logo';
      this.elapsed = 0;
    } else if (this.phase === 'logo' && this.elapsed > 3.5) {
      this.phase = 'copyright';
      this.elapsed = 0;
    } else if (this.phase === 'copyright' && this.elapsed > 3.5) {
      this.phase = 'parallax';
      this.elapsed = 0;
    }

    ctx.imageSmoothingEnabled = false;
    ctx.fillStyle = '#000';
    ctx.fillRect(0, 0, w, h);

    if (this.phase === 'parallax') {
      const sx = w / 320;
      const sy = h / 200;
      const shimmer = Math.floor(this.elapsed * 6) & 3;
      const topImg = this.assets.images[`title_top_${shimmer}`];
      const terrainImg = this.assets.images['title_terrain'];
      const logoImg = this.assets.images['title_logo_overlay'];
      const moonImg = this.assets.images['title_moon'];

      const topH = Math.round(120 * sy);
      const botH = h - topH;

      if (topImg) {
        ctx.drawImage(topImg, 0, 0, w, topH);
      }
      // Scrolling crescent moon ($3B, Y=27 per tt.asm:$2D57)
      if (moonImg) {
        ctx.drawImage(moonImg, this.moonX * sx, 27 * sy, 24 * sx, 21 * sy);
      }
      // 5 scrolling X-expanded black cloud sprites ($39,$3A,$1E,$1F,$38 per tt.asm:$2FBD-$301E)
      for (const c of CLOUD_LANES) {
        const cImg = this.assets.images[c.img];
        if (!cImg) continue;
        const cx = ((((c.x0 - this.elapsed * c.speed) % 380) + 380) % 380) - 48;
        ctx.drawImage(cImg, cx * sx, c.y * sy, 48 * sx, 21 * sy);
      }
      if (terrainImg) {
        ctx.drawImage(terrainImg, this.scrollX, 0, 320, 80, 0, topH, w, botH);
      }
      if (logoImg) {
        ctx.drawImage(logoImg, 0, topH, w, botH);
      }
    } else if (this.phase === 'blueprint') {
      const img = this.assets.images['wd'];
      if (img) ctx.drawImage(img, 0, 0, w, h);
    } else if (this.phase === 'logo') {
      const img = this.assets.images['lg'];
      if (img) ctx.drawImage(img, 0, 0, w, h);
    } else {
      const img = this.assets.images['cr'];
      if (img) ctx.drawImage(img, 0, 0, w, h);
    }
  }
}
