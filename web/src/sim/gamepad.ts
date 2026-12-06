export interface PadInput {
  pitch: number;
  roll: number;
  /** Absolute 0..1 lever position for non-standard flight sticks with a physical throttle slider. */
  throttle?: number;
  /** Relative -1..+1 throttle rate for spring-centered standard gamepad right-stick Y. */
  throttleDelta?: number;
  cannon: boolean;
  release: boolean;
  target: boolean;
  bay: boolean;
}

function stick(value = 0): number {
  const clamped = Math.max(-1, Math.min(1, value));
  const magnitude = Math.abs(clamped);
  return magnitude <= 0.12 ? 0 : Math.sign(clamped) * (magnitude - 0.12) / 0.88;
}

export function readPad(pad: Gamepad): PadInput {
  const standard = pad.mapping === 'standard';
  const pressed = (index: number) => pad.buttons[index]?.pressed ?? false;
  const throttleAxis = pad.axes[standard ? 3 : 2];
  const rawThrottle =
    !standard && throttleAxis !== undefined
      ? Math.max(0, Math.min(1, (1 - throttleAxis) * 0.5))
      : undefined;
  const rawDelta =
    standard && throttleAxis !== undefined ? -stick(throttleAxis) : undefined;
  const throttleDelta = rawDelta === 0 ? 0 : rawDelta;
  return {
    pitch: stick(pad.axes[1]),
    roll: stick(pad.axes[0]),
    throttle: rawThrottle,
    throttleDelta,
    cannon: pressed(standard ? 7 : 0),
    release: pressed(standard ? 6 : 1),
    target: pressed(standard ? 0 : 2),
    bay: pressed(standard ? 1 : 3),
  };
}
