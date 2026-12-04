/**
 * Authentic 1987 MicroProse C64 8x8 Pixel Bitmap Font Renderer.
 *
 * Renders pixel-exact glyphs extracted directly from `data/extract/f0` (cockpit/HUD
 * condensed font copied to $5800) and `data/extract/am` (full upper+lowercase UI font).
 */

import type { C64CharsetFile } from '../assets';

export type C64FontVariant = 'cockpit' | 'ui';
export type C64TextAlign = 'left' | 'center' | 'right';

/**
 * Draw pixel-crisp C64 bitmap text on Canvas 2D using horizontal run-length fills.
 * `(x, y)` is the top-left origin (or top-center / top-right based on `align`).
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
  const glyphs = variant === 'ui' ? charset.ui : charset.cockpit;
  const advance = (variant === 'ui' ? charset.ui_advance : charset.cockpit_advance) * pixelScaleX;
  const src = variant === 'cockpit' ? text.toUpperCase() : text;

  const totalW = src.length * advance;
  let startX = x;
  if (align === 'center') startX = x - totalW * 0.5;
  else if (align === 'right') startX = x - totalW;

  const pxW = Math.max(1, pixelScaleX);
  const pxH = Math.max(1, pixelScaleY);
  ctx.fillStyle = color;

  for (let i = 0; i < src.length; i++) {
    let ch = src[i];
    // Normalize common Unicode punctuation used in HUD/briefings
    if (ch === '—' || ch === '–') ch = '-';
    else if (ch === '·' || ch === '•') ch = '.';
    const rows = glyphs[ch] ?? glyphs[ch.toUpperCase()];
    if (!rows) continue;

    const gx = startX + i * advance;
    for (let r = 0; r < 8; r++) {
      const bits = rows[r];
      if (!bits) continue;
      const py = y + r * pixelScaleY;
      let col = 0;
      while (col < 8) {
        if (bits & (0x80 >> col)) {
          const runStart = col;
          while (col < 8 && (bits & (0x80 >> col))) col++;
          ctx.fillRect(
            Math.round(gx + runStart * pixelScaleX),
            Math.round(py),
            Math.ceil((col - runStart) * pxW),
            Math.ceil(pxH)
          );
        } else {
          col++;
        }
      }
    }
  }
}
