/**
 * Authentic 1987 MicroProse C64 8x8 Pixel Bitmap Font Renderer.
 *
 * Renders pixel-exact glyphs extracted directly from `data/extract/f0` (cockpit/HUD
 * condensed font copied to $5800) and `data/extract/am` (full upper+lowercase UI font).
 */

import type { C64CharsetFile } from '../assets';

export type C64FontVariant = 'cockpit' | 'ui';
export type C64TextAlign = 'left' | 'center' | 'right';

function snapPixelScale(s: number): number {
  if (s >= 0.92 && s <= 1.15) return 1;
  if (s >= 1.92 && s <= 2.08) return 2;
  return s;
}

/**
 * Draw pixel-crisp C64 bitmap text on Canvas 2D using horizontal run-length fills.
 * `(x, y)` is the top-left origin (or top-center / top-right based on `align`).
 *
 * Uses exact non-overlapping cell-edge spans (`round((i+len)*s) - round(i*s)`)
 * relative to an integer glyph origin so fractional scales never overdraw into
 * 1-pixel glyph holes (e.g. the upper loop of '8') or shimmer while scrolling.
 */
export function drawC64Text(
  ctx: CanvasRenderingContext2D,
  charset: C64CharsetFile,
  text: string,
  x: number,
  y: number,
  color: string,
  pixelScaleX: number,
  pixelScaleY: number = pixelScaleX,
  align: C64TextAlign = 'left',
  variant: C64FontVariant = 'cockpit'
): void {
  if (!text) return;
  const effX = snapPixelScale(pixelScaleX);
  const effY = snapPixelScale(pixelScaleY);
  const glyphs = variant === 'ui' ? charset.ui : charset.cockpit;
  const advance = (variant === 'ui' ? charset.ui_advance : charset.cockpit_advance) * effX;
  const src = variant === 'cockpit' ? text.toUpperCase() : text;

  const totalW = src.length * advance;
  let startX = x;
  if (align === 'center') startX = x - totalW * 0.5;
  else if (align === 'right') startX = x - totalW;

  const baseY = Math.round(y);
  ctx.fillStyle = color;

  for (let i = 0; i < src.length; i++) {
    let ch = src[i];
    // Normalize common Unicode punctuation used in HUD/briefings
    if (ch === '—' || ch === '–') ch = '-';
    else if (ch === '·' || ch === '•') ch = '.';
    const rows = glyphs[ch] ?? glyphs[ch.toUpperCase()];
    if (!rows) continue;

    const baseX = Math.round(startX + i * advance);
    for (let r = 0; r < 8; r++) {
      const bits = rows[r];
      if (!bits) continue;
      const py0 = baseY + Math.round(r * effY);
      const py1 = baseY + Math.round((r + 1) * effY);
      const h = effY >= 1 ? py1 - py0 : Math.max(1, py1 - py0);
      if (h <= 0) continue;

      let col = 0;
      while (col < 8) {
        if (bits & (0x80 >> col)) {
          const runStart = col;
          while (col < 8 && (bits & (0x80 >> col))) col++;
          const px0 = baseX + Math.round(runStart * effX);
          const px1 = baseX + Math.round(col * effX);
          const w = effX >= 1 ? px1 - px0 : Math.max(1, px1 - px0);
          if (w > 0) {
            ctx.fillRect(px0, py0, w, h);
          }
        } else {
          col++;
        }
      }
    }
  }
}
