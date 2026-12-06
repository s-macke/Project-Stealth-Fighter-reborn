export interface PadInput {
  pitch: number;
  roll: number;
  throttle?: number;
  cannon: boolean;
  release: boolean;
  target: boolean;
  bay: boolean;
}

function stick(value = 0): number {
  const magnitude = Math.abs(value);
  return magnitude <= .12 ? 0 : Math.sign(value) * (magnitude - .12) / .88;
}

export function readPad(pad: Gamepad): PadInput {
  const standard = pad.mapping === 'standard';
  const pressed = (index: number) => pad.buttons[index]?.pressed ?? false;
  const throttleAxis = pad.axes[standard ? 3 : 2];
  return {
    pitch: stick(pad.axes[1]),
    roll: stick(pad.axes[0]),
    throttle: throttleAxis === undefined ? undefined : (1 - throttleAxis) * .5,
    cannon: pressed(standard ? 7 : 0),
    release: pressed(standard ? 6 : 1),
    target: pressed(standard ? 0 : 2),
    bay: pressed(standard ? 1 : 3),
  };
}
