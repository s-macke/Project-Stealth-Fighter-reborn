/**
 * Authentic Colodore C64 16-color palette (verified against tools/render_vic.py)
 * and verified C64 theater Day/Night 3D palettes from `data/extract/in` ($3FB4-$4004).
 */

import type { TheaterPaletteEntry } from './assets';

export const C64_PALETTE: readonly string[] = [
  '#000000', // 0  Black
  '#FFFFFF', // 1  White
  '#813338', // 2  Red
  '#75CEC8', // 3  Cyan
  '#8E3C97', // 4  Purple
  '#56AC4D', // 5  Green
  '#2E2C9B', // 6  Blue
  '#EDF171', // 7  Yellow
  '#8E5029', // 8  Orange
  '#553800', // 9  Brown
  '#C46C71', // 10 Light Red
  '#4A4A4A', // 11 Dark Grey
  '#7B7B7B', // 12 Medium Grey
  '#A9FF9F', // 13 Light Green
  '#706DEB', // 14 Light Blue
  '#B2B2B2', // 15 Light Grey
] as const;

export interface ResolvedTheaterPalette {
  sky: string;
  ground: string;
  water: string;
  /** C64 3D draw_color indices 0..3 mapped to Colodore RGB hex */
  draw: [string, string, string, string];
  hudColor: string;
}

export function resolveTheaterPalette(
  entry: TheaterPaletteEntry | undefined,
  region: number,
  isNight: boolean
): ResolvedTheaterPalette {
  if (entry) {
    const mode = isNight ? entry.night : entry.day;
    return {
      sky: C64_PALETTE[mode.sky & 15],
      ground: C64_PALETTE[mode.ground & 15],
      water: C64_PALETTE[mode.water & 15],
      draw: [
        C64_PALETTE[mode.draw_colors[0] & 15],
        C64_PALETTE[mode.draw_colors[1] & 15],
        C64_PALETTE[mode.draw_colors[2] & 15],
        C64_PALETTE[mode.draw_colors[3] & 15],
      ],
      hudColor: C64_PALETTE[mode.hud_color & 15],
    };
  }
  // Exact fallback matching `in.asm` $3FB4-$4004
  if (isNight) {
    return {
      sky: C64_PALETTE[11],
      ground: C64_PALETTE[0],
      water: C64_PALETTE[0],
      draw: [C64_PALETTE[15], C64_PALETTE[0], C64_PALETTE[12], C64_PALETTE[11]],
      hudColor: C64_PALETTE[3],
    };
  }
  const groundIdx = region === 3 ? 15 : 5;
  return {
    sky: C64_PALETTE[14],
    ground: C64_PALETTE[groundIdx],
    water: C64_PALETTE[6],
    draw: [C64_PALETTE[1], C64_PALETTE[groundIdx], C64_PALETTE[0], C64_PALETTE[14]],
    hudColor: C64_PALETTE[2],
  };
}
