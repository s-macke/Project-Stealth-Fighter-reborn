/**
 * 60 FPS Flight Simulator Screen Controller (`m`, `sb`, `n`, `mr`).
 *
 * Bridges physical-code keyboard input (stuck-key safe on blur/visibility/pause),
 * continuous-time flight physics, stealth/radar/SAM combat, 3D viewport rendering,
 * authentic C64 cockpit instrumentation, and 3-voice SID audio.
 */

import type { GameAssets } from '../assets';
import type { SidAudioEngine } from '../audio/sidAudio';
import { minimapFracToWorld, renderCockpit } from '../sim/cockpit';
import {
  cycleLockedTarget,
  fireActiveBayWeapon,
  stepCombatAndStealth,
} from '../sim/combatAndStealth';
import {
  altitudeFeet,
  C64_TICKS_PER_SEC,
  classifyLandingZone,
  findRunwayUnderPoint,
  stepFlightPhysics,
  triggerEjection,
  wrapWorldCoord,
} from '../sim/flightPhysics';
import { drawC64Text } from '../sim/c64Font';
import { render3DViewport, type DrawDistanceMode } from '../sim/renderer3d';
import {
  createInitialFlightState,
  selectWaypoint,
  type FlightSimState,
  type RightMfdMode,
  type SimInputState,
} from '../sim/simState';
import type { FlightOutcomeReport, GeneratedMission } from '../state/types';

import type { SolidScene } from '../sim/solidScene';
import { readPad, type PadInput } from '../sim/gamepad';

export class FlightScreen {
  private state: FlightSimState;
  private input: SimInputState = {
    pitchUp: false,
    pitchDown: false,
    rollLeft: false,
    rollRight: false,
    throttleUp: false,
    throttleDown: false,
    fireCannon: false,
  };
  private padPrevious?: PadInput;
  private padId?: string;
  private padThrottleAnchor?: number;
  private heardBayOpen = false;
  private endDelay = 0;
  private cameraTriggerHeld = false;
  private cameraRepeatTime = 0;

  constructor(
    private assets: GameAssets,
    private audio: SidAudioEngine,
    private overlay: HTMLElement,
    mission: GeneratedMission,
    private onFlightEnded: (report: FlightOutcomeReport) => void
  ) {
    this.state = createInitialFlightState(assets, mission);
  }

  public mount(): void {
    this.overlay.innerHTML = '';
    this.overlay.classList.remove('interactive');
    this.endDelay = 0;
    this.resetInput();
    // Authentic C64 cold-start runway/deck radio sequence (`i.asm:$4ED9`, `sb.asm:$BBDF`)
    const s = this.state;
    if (s.onGround && !s.hasTakenOff) {
      s.engineRunning = false;
      s.engineState = 0;
      s.rightMfdMode = 'R';
      s.radioLog = [
        `OP ${s.mission.codeName}`,
        'SQUAWK 0810',
        'READY TO START',
        'ENGINES (BKSP/+)',
      ];
      s.hudMessage = 'SQUAWK 0810 — START ENGINES (BACKSPACE OR THROTTLE +/0)';
      s.hudMessageTimer = 6.5;
    }
    this.audio.startEngine();
  }

  private igniteEnginesFromColdStart(): void {
    const s = this.state;
    if (s.engineRunning || s.fuel <= 0 || s.crippledPlunge) return;
    s.engineRunning = true;
    s.engineState = 8;
    this.audio.playEngineSpool(true);
    if (s.onGround && !s.hasTakenOff) {
      s.rightMfdMode = 'R';
      s.radioLog.push('CLEARED FOR');
      s.radioLog.push('TAKEOFF! GOOD LUCK');
      while (s.radioLog.length > 5) s.radioLog.shift();
      s.hudMessage = s.mission.takeoffIsCarrier
        ? 'ENGINES IGNITED — CLEARED FOR CATAPULT LAUNCH!'
        : 'ENGINES IGNITED — CLEARED FOR TAKEOFF! GOOD LUCK!';
      s.hudMessageTimer = 4.0;
    }
  }

  public unmount(): void {
    this.resetInput();
    this.audio.setPaused(false);
    this.audio.stopEngine();
    this.overlay.innerHTML = '';
  }

  public setControlSettings(invertPitch: boolean, stickSensitivity: number): void {
    this.input.invertPitch = invertPitch;
    this.input.stickSensitivity = stickSensitivity;
  }

  public setTouchControl(
    control: 'pitchUp' | 'pitchDown' | 'rollLeft' | 'rollRight' | 'throttleUp' | 'throttleDown' | 'fireCannon',
    active: boolean
  ): void {
    if (this.state.ended || this.state.paused) return;
    this.input[control] = active;
    if (control === 'throttleUp' && active && !this.state.engineRunning && this.state.fuel > 0 && !this.state.crippledPlunge) {
      this.igniteEnginesFromColdStart();
    }
    if (control === 'fireCannon' && active) {
      this.state.selectedWeaponType = 'gun';
    }
  }

  public triggerTouchAction(code: string): void {
    if (this.state.ended) return;
    if (code === 'Escape') {
      this.state.paused = !this.state.paused;
      if (this.state.paused) this.resetInput();
      this.audio.setPaused(this.state.paused);
      return;
    }
    if (!this.state.paused) this.handleAction(code);
  }

  public releaseTouchAction(code: string): void {
    if (code === 'Space') {
      this.cameraTriggerHeld = false;
    }
  }

  /** Clears all held flight control keys (called on window blur, visibilitychange, pause, help modal). */
  public resetInput(): void {
    this.padPrevious = undefined;
    this.padId = undefined;
    this.padThrottleAnchor = undefined;
    this.input.pitchUp = false;
    this.input.pitchDown = false;
    this.input.rollLeft = false;
    this.input.rollRight = false;
    this.input.throttleUp = false;
    this.input.throttleDown = false;
    this.input.fireCannon = false;
    this.cameraTriggerHeld = false;
  }

  public getTelemetrySummary(): string {
    const s = this.state;
    const kts = Math.round(s.airspeed * 10);
    const alt = altitudeFeet(s.z);
    // Fixed wrap so 359.7 rounds to 000/360 cleanly without printing "360°" as 360 alongside 000
    const hdg = Math.round((s.heading * 180) / Math.PI) % 360;
    const hdgDisp = hdg === 0 ? 360 : hdg;
    const kills = s.groundKills + s.airKills + (s.primaryDestroyed ? 1 : 0) + (s.secondaryDestroyed ? 1 : 0);
    return `OP ${s.mission.codeName} | HDG ${String(hdgDisp).padStart(3, '0')}° | ${kts} KTS | ${alt} FT | KILLS ${kills}`;
  }

  private syncSelectedWeaponType(): void {
    const s = this.state;
    const b = s.bays[s.activeBay];
    const w = b && b.weaponId >= 0 ? this.assets.weapons[b.weaponId] : null;
    if (!w || b.ammo <= 0) {
      s.selectedWeaponType = 'gun';
    } else if (w.category === 'air_to_air' || w.category === 'guided_air_to_ground') {
      s.selectedWeaponType = 'missile';
    } else if (w.category === 'bomb_unguided') {
      s.selectedWeaponType = 'bomb';
    } else {
      s.selectedWeaponType = 'special';
    }
  }

  public onKeyDown(e: KeyboardEvent): void {
    const s = this.state;
    const code = e.code;
    const key = e.key.toLowerCase();

    if (['ArrowUp', 'ArrowDown', 'ArrowLeft', 'ArrowRight', 'Space', 'Enter', 'Tab', 'F1', 'F2', 'F3', 'F4', 'F5', 'F6', 'F7'].includes(code)) {
      e.preventDefault();
    }

    // Ignore all flight controls once mission has ended (prevents Shift+E during endDelay!)
    if (s.ended) return;

    // Pause toggle works on Esc or P while paused or unpaused
    if (!e.repeat && (code === 'KeyP' || code === 'Escape')) {
      s.paused = !s.paused;
      if (s.paused) this.resetInput();
      this.audio.setPaused(s.paused);
      if (!s.paused) this.audio.playBeep(500, 0.06);
      return;
    }

    // While paused, only allow 'A' to abort the mission; block all flight controls
    if (s.paused) {
      if (!e.repeat && code === 'KeyA') {
        s.paused = false;
        this.audio.setPaused(false);
        this.resetInput();
        s.ended = true;
        const zoneCode = classifyLandingZone(this.assets, s.mission.config.region, s.x, s.y);
        if (s.crippledPlunge) {
          // Cannot escape KIA by pausing during a fatal un-ejected plunge
          s.endPilotStatus = 1;
          s.endOutcomeCode = 4;
          s.endReason = 'AIRCRAFT LOST DURING CRIPPLED PLUNGE — KIA';
        } else if (s.onGround) {
          s.endPilotStatus = 0;
          const rw = findRunwayUnderPoint(s, s.x, s.y);
          if (rw && (s.inFriendlyAirspace || zoneCode !== 3)) {
            s.endOutcomeCode = 0;
            s.endReason = 'MISSION CONCLUDED AT BASE';
          } else if (s.inFriendlyAirspace || zoneCode !== 3) {
            s.endOutcomeCode = zoneCode === 3 ? 1 : zoneCode;
            s.endReason = 'MISSION ABORTED ON FRIENDLY ROUGH FIELD';
          } else {
            s.endOutcomeCode = 3;
            s.endReason = 'MISSION ABORTED ON HOSTILE GROUND — CAPTURED';
          }
        } else {
          // Mid-air abort classifies by underlying territory (never awards safe base landing 0)
          s.endPilotStatus = 0;
          if (s.inFriendlyAirspace) {
            s.endOutcomeCode = zoneCode === 2 ? 2 : 1;
            s.endReason = 'MISSION ABORTED IN FLIGHT';
          } else {
            s.endOutcomeCode = zoneCode === 0 ? 1 : zoneCode;
            s.endReason =
              zoneCode === 3
                ? 'MISSION ABORTED OVER HOSTILE TERRITORY — CAPTURED'
                : 'MISSION ABORTED IN FLIGHT';
          }
        }
        this.audio.playBeep(420, 0.08);
      }
      return;
    }

    // Physical-code hold controls (stuck-key proof across modifiers & non-QWERTY layouts)
    if (code === 'ArrowDown' || code === 'KeyS') this.input.pitchUp = true;
    if (code === 'ArrowUp' || code === 'KeyW') this.input.pitchDown = true;
    if (code === 'ArrowLeft' || code === 'KeyA') this.input.rollLeft = true;
    if (code === 'ArrowRight' || code === 'KeyD') this.input.rollRight = true;
    if (code === 'Equal' || code === 'NumpadAdd' || code === 'KeyQ') {
      this.input.throttleUp = true;
      if (!s.engineRunning && s.fuel > 0 && !s.crippledPlunge) {
        this.igniteEnginesFromColdStart();
      }
    }
    if (code === 'Minus' || code === 'NumpadSubtract' || code === 'KeyZ') this.input.throttleDown = true;
    if (code === 'KeyX') {
      this.input.fireCannon = true;
      s.weaponsSafe = false;
      s.selectedWeaponType = 'gun';
    }

    if (e.repeat) return;

    // Numeric throttle presets 1..9 (10%..90%) & 0 (100% / Afterburner)
    if (key >= '1' && key <= '9') {
      if (!s.engineRunning) this.igniteEnginesFromColdStart();
      if (s.engineRunning) s.engineState = Math.max(6, Math.round((Number(key) / 10) * 32));
      this.audio.playBeep(640, 0.04);
      return;
    }
    if (key === '0') {
      if (!s.engineRunning) this.igniteEnginesFromColdStart();
      if (s.engineRunning) {
        s.engineState = s.engineState >= 32 ? 35 : 32;
        s.hudMessage = s.engineState >= 33 ? 'FULL AFTERBURNER ENGAGED!' : 'MILITARY POWER 100%';
        s.hudMessageTimer = 2.0;
      }
      this.audio.playBeep(880, 0.06);
      return;
    }

    this.handleAction(code, e.shiftKey);
  }

  private handleAction(code: string, shiftKey = false): void {
    const s = this.state;
    if (code === 'Space' || code === 'Enter') {
      this.cameraTriggerHeld = this.assets.weapons[s.bays[s.activeBay].weaponId]?.category === 'camera';
      this.cameraRepeatTime = 0;
      fireActiveBayWeapon(this.assets, s, {
        onWeaponFire: (kind) => {
          if (kind === 'cannon') this.audio.playCannonBurst();
          else if (kind === 'bomb') this.audio.playBombDrop();
          else if (kind === 'missile') this.audio.playMissileLaunch();
          else this.audio.playBeep(920, 0.08);
        },
      });
      this.syncSelectedWeaponType();
    } else if (code === 'Tab' || code === 'KeyN') {
      this.cameraTriggerHeld = false;
      s.weaponsSafe = false;
      s.activeBay = (s.activeBay + 1) % 4;
      this.syncSelectedWeaponType();
      const b = s.bays[s.activeBay];
      const wn = b.weaponId >= 0 ? this.assets.weapons[b.weaponId]?.full_name : 'EMPTY';
      s.hudMessage = `BAY ${s.activeBay + 1} SELECTED: ${wn} (${b.ammo})`;
      s.hudMessageTimer = 2.2;
      this.audio.playBeep(760, 0.05);
    } else if (code === 'Backquote') {
      // Authentic C64 Weapons-Safe / Deselect (`m.asm:$2983`: closes bay doors, clears weapon lamps, enables 4x warp)
      this.cameraTriggerHeld = false;
      s.weaponsSafe = !s.weaponsSafe;
      if (s.weaponsSafe && !s.damageBayDoors) {
        s.bayDoorsOpen = false;
        s.bayDoorTimer = 0;
      }
      s.hudMessage = s.weaponsSafe ? 'WEAPONS SAFE (BAY DOORS CLOSED)' : 'WEAPONS ARMED';
      s.hudMessageTimer = 2.0;
      this.audio.playBeep(620, 0.05);
    } else if (code === 'KeyO') {
      if (s.damageBayDoors) {
        s.hudMessage = 'BAY DOORS JAMMED BY BATTLE DAMAGE!';
      } else {
        s.bayDoorsOpen = !s.bayDoorsOpen;
        s.bayDoorTimer = s.bayDoorsOpen ? 999 : 0;
        s.hudMessage = s.bayDoorsOpen ? 'WEAPONS BAY OPEN' : 'WEAPONS BAY CLOSED';
      }
      s.hudMessageTimer = 2.0;

    } else if (code === 'KeyG') {
      if (!s.onGround) {
        if (!s.gearDown && s.airspeed >= 28) {
          s.hudMessage = 'TOO FAST TO EXTEND GEAR (< 280 KTS)';
        } else {
          s.gearDown = !s.gearDown;
          this.audio.playCockpitCue(s.gearDown ? 'gearDown' : 'gearUp');
          s.hudMessage = s.gearDown ? 'LANDING GEAR EXTENDED' : 'LANDING GEAR RETRACTED';
        }
        s.hudMessageTimer = 2.0;

      }
    } else if (code === 'KeyF') {
      s.flapsDown = !s.flapsDown;
      s.hudMessage = s.flapsDown ? 'FLAPS DEPLOYED' : 'FLAPS RETRACTED';
      s.hudMessageTimer = 2.0;
      this.audio.playBeep(540, 0.06);
    } else if (code === 'KeyB') {
      s.speedBrake = !s.speedBrake;
      s.hudMessage = s.speedBrake ? 'SPEED / WHEEL BRAKE ON' : 'SPEED / WHEEL BRAKE OFF';
      s.hudMessageTimer = 2.0;
      this.audio.playBeep(500, 0.06);
    } else if (code === 'KeyU') {
      if (!s.onGround) {
        s.autopilot = !s.autopilot;
        s.hudMessage = s.autopilot ? `AUTOPILOT ENGAGED -> ${s.waypointLabel}` : 'AUTOPILOT DISENGAGED';
        s.hudMessageTimer = 2.5;
        this.audio.playBeep(820, 0.06);
      }
    } else if (code === 'Backspace') {
      // C64 KEY_TOGGLE_ENGINES ($29C6)
      if (s.fuel > 0 && !s.crippledPlunge) {
        if (!s.engineRunning) {
          this.igniteEnginesFromColdStart();
        } else {
          s.engineRunning = false;
          s.engineState = 0;
          s.hudMessage = 'ENGINES SHUT DOWN';
          s.hudMessageTimer = 2.5;
          this.audio.playEngineSpool(false);
        }
      }
    } else if (code === 'KeyE' && shiftKey) {
      triggerEjection(this.assets, s);
      this.audio.playExplosion();
    } else if (code === 'KeyE') {
      if (s.damageJammers) {
        s.hudMessage = 'ECM JAMMER DAMAGED / INOP!';
      } else if (s.ecmCooling) {
        s.hudMessage = 'ECM COOLING DOWN — STANDBY';
      } else {
        s.ecmActive = !s.ecmActive;
        // Authentic C64 m.asm:$2A43: turning ECM off early enters proportional cooling state
        if (!s.ecmActive && s.ecmHeat > 4) s.ecmCooling = true;
        s.hudMessage = s.ecmActive ? 'ECM RADAR JAMMER ON (+2 RCS)' : s.ecmCooling ? 'ECM OFF — COOLING DOWN' : 'ECM RADAR JAMMER OFF';
      }
      s.hudMessageTimer = 2.0;
      this.audio.playBeep(700, 0.05);
    } else if (code === 'KeyI') {
      if (s.damageJammers) {
        s.hudMessage = 'IR JAMMER DAMAGED / INOP!';
      } else if (s.irjCooling) {
        s.hudMessage = 'IR JAMMER COOLING DOWN — STANDBY';
      } else {
        s.irJammerActive = !s.irJammerActive;
        if (!s.irJammerActive && s.irjHeat > 4) s.irjCooling = true;
        s.hudMessage = s.irJammerActive ? 'IR JAMMER ON (+1 RCS)' : s.irjCooling ? 'IR JAMMER OFF — COOLING DOWN' : 'IR JAMMER OFF';
      }
      s.hudMessageTimer = 2.0;
      this.audio.playBeep(700, 0.05);
    } else if (code === 'KeyC') {
      if (s.chaffCount > 0) {
        s.chaffCount -= 1;
        s.chaffTimer = 3.0;
        s.effects.push({ x: s.x, y: s.y, z: s.z, age: 0, duration: 1.8, kind: 'chaff' });
        s.hudMessage = `CHAFF DISPENSED (${s.chaffCount} LEFT)`;
        s.hudMessageTimer = 2.0;
        this.audio.playCockpitCue('chaff');
      }
    } else if (code === 'KeyV') {
      if (s.flareCount > 0) {
        s.flareCount -= 1;
        s.flareTimer = 3.0;
        s.effects.push({ x: s.x, y: s.y, z: s.z, age: 0, duration: 1.8, kind: 'flare' });
        s.hudMessage = `FLARE DISPENSED (${s.flareCount} LEFT)`;
        s.hudMessageTimer = 2.0;
        this.audio.playCockpitCue('flare');
      }
    } else if (code === 'KeyY') {
      if (s.damageDecoys) {
        s.hudMessage = 'TOWED DECOYS DAMAGED / INOP!';
        s.hudMessageTimer = 2.2;
      } else if (s.decoyCount > 0 && !s.decoyActive) {
        s.decoyCount -= 1;
        s.decoyActive = true;
        s.decoyTimer = 3.0; // Expires after ~20 C64 ticks (mr.asm:$F4A8)
        s.hudMessage = `TOWED DECOY DEPLOYED (${s.decoyCount} LEFT, 3s)`;
        s.hudMessageTimer = 2.5;
        this.audio.playBeep(860, 0.07);
      }
    } else if (code === 'KeyR') {
      const order: FlightSimState['leftMfdMode'][] = ['map_near', 'map_far', 'minimap'];
      s.leftMfdMode = order[(order.indexOf(s.leftMfdMode) + 1) % order.length];
      this.audio.playBeep(660, 0.05);
    } else if (code === 'KeyJ') {
      // Cycle Right MFD 5 C64 modes (`E`, `W`, `S`, `R`, `I`)
      const order: RightMfdMode[] = ['W', 'E', 'S', 'R', 'I'];
      s.rightMfdMode = order[(order.indexOf(s.rightMfdMode) + 1) % order.length];
      this.audio.playBeep(720, 0.04);
    } else if (code === 'KeyL') {
      // Cycle Center Radar/RWR Scope range (`100` / `25` / `12` nm, KEY_CYCLE_MFD $2868)
      const ranges: (100 | 25 | 12)[] = [100, 25, 12];
      s.rwrRangeNm = ranges[(ranges.indexOf(s.rwrRangeNm) + 1) % ranges.length];
      s.hudMessage = `RADAR / RWR SCOPE RANGE: ${s.rwrRangeNm} NM`;
      s.hudMessageTimer = 1.8;
      this.audio.playBeep(680, 0.04);
    } else if (code === 'Semicolon') {
      // Toggle Air-to-Air vs Air-to-Ground targeting mode (`T` lamp blue/green, $28D7)
      s.targetMode = s.targetMode === 'aa' ? 'ag' : 'aa';
      s.hudMessage = s.targetMode === 'aa' ? 'TARGET MODE: AIR-TO-AIR' : 'TARGET MODE: AIR-TO-GROUND';
      s.hudMessageTimer = 2.0;
      this.audio.playBeep(760, 0.05);
    } else if (code === 'BracketLeft' && shiftKey) {
      // Drop / reposition active INS Waypoint #1..#4 at current aircraft position
      const wp = s.waypoints[s.waypointIdx];
      wp.x = Math.round(wrapWorldCoord(s.x));
      wp.y = Math.round(wrapWorldCoord(s.y));
      wp.label = `CUSTOM WP #${s.waypointIdx + 1}`;
      selectWaypoint(s, s.waypointIdx);
      s.hudMessage = `INS WP #${s.waypointIdx + 1} SET TO CURRENT POSITION`;
      s.hudMessageTimer = 2.4;
      this.audio.playBeep(860, 0.06);
    } else if (code === 'BracketLeft') {
      // Cycle all 4 INS Waypoints (WP1 Primary, WP2 Home Base, WP3 Stealth Ingress, WP4 Stealth Egress)
      const nextIdx = ((s.waypointIdx + 1) % 4) as 0 | 1 | 2 | 3;
      selectWaypoint(s, nextIdx);
      s.hudMessage = `INS WP #${nextIdx + 1}: ${s.waypointLabel} (CLICK LEFT MFD TO MOVE)`;
      s.hudMessageTimer = 2.4;
      this.audio.playBeep(740, 0.05);
    } else if (code === 'KeyT') {
      cycleLockedTarget(s, this.assets.weapons[s.bays[s.activeBay].weaponId]);
      this.audio.playBeep(780, 0.05);
    } else if (code === 'KeyK') {
      if (s.onGround || s.gearDown || s.rwrAlertLevel >= 2) {
        s.hudMessage = '4X TIME COMPRESSION UNAVAILABLE (GEAR/GROUND/THREAT)';
        s.hudMessageTimer = 2.0;
      } else {
        s.timeCompression = s.timeCompression === 1 ? 4 : 1;
        s.hudMessage = s.timeCompression === 4 ? 'TIME COMPRESSION 4X ON' : 'TIME COMPRESSION 1X (REALTIME)';
        s.hudMessageTimer = 2.0;
      }
      this.audio.playBeep(740, 0.05);
    } else if (code === 'F1') {
      s.cameraView = 'front';
    } else if (code === 'F2') {
      s.cameraView = 'left';
    } else if (code === 'F3') {
      s.cameraView = 'right';
    } else if (code === 'F4') {
      s.cameraView = 'rear';
    } else if (code === 'F5') {
      s.cameraView = 'chase';
    } else if (code === 'F6') {
      s.cameraView = 'target';
    } else if (code === 'F7') {
      s.cameraView = 'weapon';
    }
  }

  /** Click inside Left MFD (32..111, 136..191 in 320x200 space) to plot active INS waypoint! */
  public onCanvasClick(normX: number, normY: number): void {
    const s = this.state;
    if (s.ended || s.paused) return;
    const cx = normX * 320;
    const cy = normY * 200;
    if (cx < 32 || cx > 112 || cy < 136 || cy > 192) return;

    let newX = s.waypointX;
    let newY = s.waypointY;
    if (s.leftMfdMode === 'minimap') {
      const pt = minimapFracToWorld((cx - 32) / 80, (cy - 136) / 56);
      newX = pt.x;
      newY = pt.y;
    } else {
      const zoom = s.leftMfdMode === 'map_near' ? 1.0 : 0.45;
      const dxPx = cx - (32 + 40);
      const dyPx = (136 + 28) - cy;
      const worldPerPx = 65536 / (512 * zoom);
      newX = wrapWorldCoord(s.x + dxPx * worldPerPx);
      newY = wrapWorldCoord(s.y + dyPx * worldPerPx);
    }

    const wp = s.waypoints[s.waypointIdx];
    wp.x = Math.round(newX);
    wp.y = Math.round(newY);
    if (wp.kind === 'custom') {
      wp.label = s.waypointIdx === 2 ? 'STEALTH INGRESS' : 'STEALTH EGRESS';
    } else {
      wp.label = `EDITED WP #${s.waypointIdx + 1}`;
    }
    selectWaypoint(s, s.waypointIdx);
    s.hudMessage = `INS WP #${s.waypointIdx + 1} REPOSITIONED ON MAP`;
    s.hudMessageTimer = 2.4;
    this.audio.playBeep(880, 0.05);
  }

  public onKeyUp(e: KeyboardEvent): void {
    const code = e.code;
    if (code === 'ArrowDown' || code === 'KeyS') this.input.pitchUp = false;
    if (code === 'ArrowUp' || code === 'KeyW') this.input.pitchDown = false;
    if (code === 'ArrowLeft' || code === 'KeyA') this.input.rollLeft = false;
    if (code === 'ArrowRight' || code === 'KeyD') this.input.rollRight = false;
    if (code === 'Equal' || code === 'NumpadAdd' || code === 'KeyQ') this.input.throttleUp = false;
    if (code === 'Minus' || code === 'NumpadSubtract' || code === 'KeyZ') this.input.throttleDown = false;
    if (code === 'KeyX') this.input.fireCannon = false;
    if (code === 'Space' || code === 'Enter') this.cameraTriggerHeld = false;
  }

  private flightInput(): SimInputState {
    let pad: Gamepad | null | undefined;
    if (!this.state.paused && document.hasFocus() &&
        document.getElementById('help-modal')?.classList.contains('hidden') &&
        (document.getElementById('settings-modal')?.classList.contains('hidden') ?? true)) {
      try {
        pad = Array.from(navigator.getGamepads?.() ?? []).find(p => p?.connected);
      } catch {
        // Embedded browsers can disable gamepads with a Permissions Policy.
      }
    }
    const previous = this.padPrevious;
    if (!pad) {
      if (previous?.release) this.cameraTriggerHeld = false;
      this.padPrevious = undefined;
      this.padId = undefined;
      this.padThrottleAnchor = undefined;
      return this.input;
    }
    const current = readPad(pad);
    const sameDevice = this.padId === pad.id && previous !== undefined;
    if (sameDevice) {
      if (current.target && !previous.target) this.handleAction('KeyT');
      if (current.bay && !previous.bay) this.handleAction('KeyN');
      if (current.release && !previous.release) this.handleAction('Space');
      if (!current.release && previous.release) this.cameraTriggerHeld = false;
    } else {
      this.padThrottleAnchor = current.throttle;
    }
    this.padPrevious = current;
    this.padId = pad.id;
    let analogThrottle: number | undefined;
    if (sameDevice && current.throttle !== undefined) {
      if (this.padThrottleAnchor === undefined) {
        this.padThrottleAnchor = current.throttle;
      } else if (Math.abs(current.throttle - this.padThrottleAnchor) >= 0.015) {
        this.padThrottleAnchor = current.throttle;
        analogThrottle = current.throttle;
      }
    }
    if (
      !this.state.engineRunning &&
      this.state.fuel > 0 &&
      !this.state.crippledPlunge &&
      ((analogThrottle !== undefined && analogThrottle > 0.15) ||
        (current.throttleDelta !== undefined && current.throttleDelta > 0.15))
    ) {
      this.igniteEnginesFromColdStart();
    }
    return {
      ...this.input,
      analogRoll: current.roll,
      analogPitch: current.pitch,
      analogThrottle,
      analogThrottleDelta: current.throttleDelta,
      fireCannon: this.input.fireCannon || current.cannon,
    };
  }

  public updateAndRender(
    ctx: CanvasRenderingContext2D,
    w: number,
    h: number,
    dt: number,
    drawDistance: DrawDistanceMode = 'extended',
    solid?: SolidScene
  ): void {
    const s = this.state;

    if (!s.ended) {
      const wasEngineRunning = s.engineRunning;
      const controls = this.flightInput();
      stepFlightPhysics(this.assets, s, controls, dt, {
        onExplosion: () => this.audio.playExplosion(),
        onAlert: () => this.audio.playBeep(520, .15),
        onPullUp: () => this.audio.playCockpitCue('pullUp'),
        onTouchdown: () => this.audio.playTouchdownScreech(),
      });
      if (wasEngineRunning && !s.engineRunning) {
        // Trigger authentic C64 spin-down sound on mid-air fuel flameout or crippled-hit engine loss
        this.audio.playEngineSpool(false);
      }
      if (this.cameraTriggerHeld && !s.paused && s.cameraFilm > 0) {
        this.cameraRepeatTime += dt * s.timeCompression;
        while (this.cameraRepeatTime >= 1 / C64_TICKS_PER_SEC) {
          this.cameraRepeatTime -= 1 / C64_TICKS_PER_SEC;
          fireActiveBayWeapon(this.assets, s, {
            onWeaponFire: () => this.audio.playBeep(920, 0.05),
          });
        }
      }
      stepCombatAndStealth(this.assets, s, dt, controls.fireCannon, {
        onWeaponFire: (kind) => {
          if (kind === 'cannon') this.audio.playCannonBurst();
          else if (kind === 'bomb') this.audio.playBombDrop();
          else if (kind === 'missile') this.audio.playMissileLaunch();
          else this.audio.playBeep(920, 0.08);
        },
        onExplosion: () => this.audio.playExplosion(),
        onSamAlert: (urgent) => this.audio.playSamAlert(urgent),
        onRadarInRange: () => this.audio.playRwrPing(false),
        onRadarSearch: () => this.audio.playRwrPing(true),
        onRadarClear: () => this.audio.silenceVoice3(),
        onHitPlayer: () => this.audio.playExplosion(),
      });
      if (this.heardBayOpen !== s.bayDoorsOpen) {
        this.heardBayOpen = s.bayDoorsOpen;
        this.audio.playCockpitCue(s.bayDoorsOpen ? 'bayOpen' : 'bayClose');
      }
      // Authentic C64 m.asm:$2722-$2738: steep bank >= 90 deg snaps Left/Right views back to Front cockpit
      if ((s.cameraView === 'left' || s.cameraView === 'right') && Math.abs(s.roll) >= Math.PI * 0.5) {
        s.cameraView = 'front';
      }
      this.audio.updateEngine(s.engineRunning ? s.engineState : 0, s.airspeed, s.paused);
    } else {
      this.audio.updateEngine(0, 0, true);
      this.endDelay += dt;
      if (this.endDelay >= 2.0) {
        const stealthPercent =
          s.radarChecksInRange > 0.1
            ? Math.max(0, Math.min(100, Math.round((1 - s.radarChecksDetected / s.radarChecksInRange) * 100)))
            : 100;
        this.onFlightEnded({
          outcomeCode: s.endOutcomeCode,
          pilotStatus: s.endPilotStatus,
          endReason: s.endReason,
          primaryDestroyed: s.primaryDestroyed,
          secondaryDestroyed: s.secondaryDestroyed,
          returnedReconFilm: s.onGround ? s.reconTargetFilm : 0,
          groundKills: s.groundKills,
          airKills: s.airKills,
          friendlyHits: s.friendlyHits,
          roeViolations: s.roeViolations,
          missilesFiredAtPlayer: s.missilesFiredAtPlayer,
          stealthPercent,
          flightTimeSec: Math.round(s.elapsedSec),
          finalX: Math.round(s.x),
          finalY: Math.round(s.y),
          finalAltFt: altitudeFeet(s.z),
        });
        return;
      }
    }

    render3DViewport(ctx, this.assets, s, w, h, drawDistance, solid);
    renderCockpit(ctx, this.assets, s, w, h);

    if (s.ended) {
      const scale = w / 320;
      ctx.fillStyle = 'rgba(0,0,0,0.72)';
      ctx.fillRect(0, h * 0.17, w, h * 0.23);
      drawC64Text(
        ctx,
        this.assets.c64Charset,
        s.endReason,
        w * 0.5,
        h * 0.22,
        s.endPilotStatus !== 0 ? '#c46c71' : '#edf171',
        scale * 1.1,
        scale * 1.1,
        'center',
        'cockpit'
      );
      drawC64Text(
        ctx,
        this.assets.c64Charset,
        'TRANSITIONING TO POST-MISSION DEBRIEFING...',
        w * 0.5,
        h * 0.31,
        '#75cec8',
        scale * 0.78,
        scale * 0.78,
        'center',
        'cockpit'
      );
    }
  }
}
