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
import { drawC64Text } from '../sim/c64Font';

const CLOUD_LANES = [
  { img: 'title_cloud_0', x0: 40, y: 26, speed: 12 },
  { img: 'title_cloud_1', x0: 115, y: 18, speed: 15 },
  { img: 'title_cloud_2', x0: 195, y: 28, speed: 11 },
  { img: 'title_cloud_3', x0: 270, y: 20, speed: 14 },
  { img: 'title_cloud_4', x0: 335, y: 27, speed: 13 },
] as const;

// Authentic tt.asm:$2375 breathing shimmer waveform (3->2->1->0->1->2)
const SHIMMER_SEQ = [3, 2, 1, 0, 1, 2] as const;

export class TitleScreen {
  private elapsed = 0;
  private scrollX = 0;
  private moonX = 256; // Verified tt.asm:$2B11 ($0118 - 24 = 256)
  private phase: 'boot1' | 'boot2' | 'blueprint' | 'logo' | 'parallax' | 'copyright' = 'boot1';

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
    this.phase = this.assets.c64Texts ? 'boot1' : 'blueprint';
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
      // Play authentic C64 Song B ($0809) jet fly-off & closing fanfare when leaving the title screen!
      if (this.phase === 'parallax' || this.audio.isAudioRunning()) {
        this.audio.playTitleExitStinger(this.assets.titleScore);
      } else {
        this.audio.playBeep(820, 0.06);
      }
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
      if (this.phase === 'parallax' || this.audio.isAudioRunning()) {
        this.audio.playTitleExitStinger(this.assets.titleScore);
      } else {
        this.audio.playBeep(820, 0.06);
      }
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
      const order: TitleScreen['phase'][] = ['boot1', 'boot2', 'blueprint', 'logo', 'parallax', 'copyright'];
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

  private renderTeletypePage(
    ctx: CanvasRenderingContext2D,
    lines: string[],
    w: number,
    h: number,
    charsPerSec: number
  ): void {
    const sx = w / 320;
    const sy = h / 200;
    const totalChars = Math.floor(this.elapsed * charsPerSec);
    let shown = 0;
    const topY = lines.length <= 16 ? 18 : 10;
    const rowStep = 8.2;
    let cursorX = 8;
    let cursorY = topY;
    let typing = false;

    for (let li = 0; li < lines.length; li++) {
      const line = lines[li];
      if (shown >= totalChars) break;
      const take = Math.min(line.length, totalChars - shown);
      const slice = line.slice(0, take);
      shown += line.length + 1;
      const isClassified = line.includes('CLASSIFIED');
      const col = isClassified ? C64_PALETTE[2] : li === 0 ? C64_PALETTE[7] : C64_PALETTE[1];
      if (slice.length > 0) {
        drawC64Text(ctx, this.assets.c64Charset, slice, 8 * sx, (topY + li * rowStep) * sy, col, sx * 0.95, sy * 0.95, 'left', 'ui');
      }
      if (take < line.length) {
        typing = true;
        cursorX = 8 + take * 7.6;
        cursorY = topY + li * rowStep;
        break;
      }
      cursorX = 8 + take * 7.6;
      cursorY = topY + li * rowStep;
    }
    // Flashing C64 block cursor (`$A0`)
    if (typing || Math.floor(this.elapsed * 4) % 2 === 0) {
      ctx.fillStyle = C64_PALETTE[1];
      ctx.fillRect(cursorX * sx, cursorY * sy, 7 * sx, 7.5 * sy);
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
    // Authentic tt.asm:$2B27 slow crescent moon drift (~1 px/sec)
    this.moonX -= 1.0 * dt;
    if (this.moonX < -28) this.moonX = 330;

    // Authentic C64 boot sequence: Tech Order (4.2s) -> F-19 Specs (6.8s) -> Blueprint (6.5s) -> Logo (2.8s) -> Parallax (14s) -> Credits (4.5s)
    if (this.phase === 'boot1' && this.elapsed > 4.2) {
      this.phase = 'boot2';
      this.elapsed = 0;
      this.audio.playBootChime(this.assets.titleScore);
    } else if (this.phase === 'boot2' && this.elapsed > 6.8) {
      this.phase = 'blueprint';
      this.elapsed = 0;
      this.audio.playBootChime(this.assets.titleScore);
    } else if (this.phase === 'blueprint' && this.elapsed > 6.5) {
      this.phase = 'logo';
      this.elapsed = 0;
    } else if (this.phase === 'logo' && this.elapsed > 2.8) {
      this.phase = 'parallax';
      this.elapsed = 0;
      if (this.audio.isAudioRunning()) this.playMusic();
    } else if (this.phase === 'parallax' && this.elapsed > 14.0) {
      this.phase = 'copyright';
      this.elapsed = 0;
    } else if (this.phase === 'copyright' && this.elapsed > 4.5) {
      this.phase = this.assets.c64Texts ? 'boot1' : 'blueprint';
      this.elapsed = 0;
      this.audio.playBootChime(this.assets.titleScore);
    }

    ctx.imageSmoothingEnabled = false;
    ctx.fillStyle = '#000';
    ctx.fillRect(0, 0, w, h);

    if (this.phase === 'boot1' && this.assets.c64Texts) {
      this.renderTeletypePage(ctx, this.assets.c64Texts.boot_page1, w, h, 85);
    } else if (this.phase === 'boot2' && this.assets.c64Texts) {
      this.renderTeletypePage(ctx, this.assets.c64Texts.boot_page2, w, h, 140);
    } else if (this.phase === 'blueprint') {
      this.renderD3Blueprint(ctx, this.assets.d3Blueprint, w, h);
    } else if (this.phase === 'logo') {
      const img = this.assets.images['lg'];
      if (img) ctx.drawImage(img, 0, 0, w, h);
    } else if (this.phase === 'parallax') {
      const sx = w / 320;
      const sy = h / 200;
      const shimmer = SHIMMER_SEQ[Math.floor(this.elapsed * 8) % SHIMMER_SEQ.length];
      const skyRevealed = this.elapsed >= 3.2 && this.elapsed < 12.6;
      const skyImg = this.assets.images[skyRevealed ? 'title_sky_project' : 'title_sky_hidden'];
      const jetImg = this.assets.images[`title_jet_${shimmer}`];
      const topImg = this.assets.images[`title_top_${shimmer}`];
      const terrainImg = this.assets.images['title_terrain'];
      const stealthImg = this.assets.images['title_logo_stealth'];
      const fighterImg = this.assets.images['title_logo_fighter'];
      const logoImg = this.assets.images['title_logo_overlay'];
      const moonImg = this.assets.images['title_moon'];

      const topH = Math.round(120 * sy);
      const botH = h - topH;

      // Sky background (`#352879` C64 Blue 6)
      ctx.fillStyle = C64_PALETTE[6];
      ctx.fillRect(0, 0, w, topH);
      if (skyImg) {
        ctx.drawImage(skyImg, 0, 0, w, Math.round(48 * sy));
      } else if (topImg) {
        ctx.drawImage(topImg, 0, 0, w, topH);
      }

      // Moon & clouds (behind F-19 jet once "PROJECT" reveals per tt.asm:$2D7C)
      if (moonImg) ctx.drawImage(moonImg, this.moonX * sx, 27 * sy, 24 * sx, 21 * sy);
      for (const c of CLOUD_LANES) {
        const cImg = this.assets.images[c.img];
        if (!cImg) continue;
        const cx = ((((c.x0 - this.elapsed * c.speed) % 380) + 380) % 380) - 48;
        ctx.drawImage(cImg, cx * sx, c.y * sy, 48 * sx, 21 * sy);
      }

      // Authentic tt.asm:$2142 jet fly-in from left (0..2.4s), hold center (x=40), fly-out right (12.6..14s)
      if (jetImg) {
        let jetX = 40;
        if (this.elapsed < 2.4) {
          const u = this.elapsed / 2.4;
          const easeOut = 1 - (1 - u) * (1 - u);
          jetX = -240 + 280 * easeOut;
        } else if (this.elapsed > 12.6) {
          const u = (this.elapsed - 12.6) / 1.4;
          jetX = 40 + 320 * u * u;
        }
        ctx.drawImage(jetImg, jetX * sx, 48 * sy, 240 * sx, 72 * sy);
      }

      if (terrainImg) {
        const offset = Math.floor(this.scrollX);
        const first = Math.min(320, terrainImg.width - offset);
        ctx.drawImage(terrainImg, offset, 0, first, 80, 0, topH, first * sx, botH);
        if (first < 320) {
          ctx.drawImage(terrainImg, 0, 0, 320 - first, 80, first * sx, topH, w - first * sx, botH);
        }
      }

      // Authentic tt.asm:$26F5-$2AE8 "STEALTH" & "FIGHTER(TM)" sprite fly-in from right -> fly-out left!
      if (stealthImg && fighterImg) {
        const slideX = (tStart: number, tEnd: number, targetX: number): number => {
          if (this.elapsed < tStart) return 340;
          if (this.elapsed < tStart + 0.65) {
            const u = (this.elapsed - tStart) / 0.65;
            return 340 + (targetX - 340) * (1 - (1 - u) * (1 - u));
          }
          if (this.elapsed > tEnd) {
            const u = Math.min(1, (this.elapsed - tEnd) / 0.7);
            return targetX - 340 * u * u;
          }
          return targetX;
        };
        const sxPos = slideX(3.8, 12.7, 16);
        const fxPos = slideX(4.4, 12.9, 27);
        ctx.drawImage(stealthImg, sxPos * sx, 124 * sy, 288 * sx, 42 * sy);
        ctx.drawImage(fighterImg, fxPos * sx, 166 * sy, 288 * sx, 42 * sy);
      } else if (logoImg) {
        ctx.drawImage(logoImg, 0, topH, w, botH);
      }
    } else {
      // Authentic `cr` Copyright & Developer Credits (`boot_loader_c000.asm:$C14A-$C1BF`, `$C694-$C7AD`)
      const img = this.assets.images['cr'];
      if (img) ctx.drawImage(img, 0, 0, w, h);
      const crLines = this.assets.c64Texts?.cr_credits;
      if (crLines) {
        const sx = w / 320;
        const sy = h / 200;
        for (let i = 0; i < crLines.length; i++) {
          const line = crLines[i];
          if (!line.trim()) continue;
          const isHeading = line === 'DESIGN' || line === 'PROGRAMMING' || line === 'GRAPHICS' || line === 'SOUND';
          const yPx = (6 + i * 7.8) * sy;
          drawC64Text(ctx, this.assets.c64Charset, line, w * 0.5 + sx, yPx + sy, '#000000', sx * 0.85, sy * 0.85, 'center', 'ui');
          drawC64Text(
            ctx,
            this.assets.c64Charset,
            line,
            w * 0.5,
            yPx,
            isHeading ? C64_PALETTE[7] : C64_PALETTE[1],
            sx * 0.85,
            sy * 0.85,
            'center',
            'ui'
          );
        }
      }
    }
  }
}
