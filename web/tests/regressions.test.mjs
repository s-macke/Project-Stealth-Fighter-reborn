import assert from 'node:assert/strict';
import { createHash } from 'node:crypto';
import { readFile } from 'node:fs/promises';
import { beforeAll, test } from 'vitest';

let PreFlightScreens, evaluateDebriefing, createDefaultPilot, createInitialFlightState, stepFlightPhysics;
let assets;
async function asset(name) {
  return JSON.parse(await readFile(new URL('../public/assets/data/' + name + '.json', import.meta.url)));
}
beforeAll(async () => {
  ({ PreFlightScreens } = await import('../src/screens/PreFlightScreens.ts'));
  ({ evaluateDebriefing } = await import('../src/state/scoring.ts'));
  ({ createDefaultPilot } = await import('../src/state/types.ts'));
  ({ createInitialFlightState } = await import('../src/sim/simState.ts'));
  ({ stepFlightPhysics } = await import('../src/sim/flightPhysics.ts'));
  const models = await asset('world_objects');
  assets = {
    theaters: await asset('theaters'),
    missionConfigs: await asset('mission_configs'),
    enemies: await asset('enemies'),
    missions: await asset('missions'),
    debriefData: await asset('debrief_data'),
    weapons: await asset('weapons'),
    worldObjectByAddr: models.theaters.map(t => new Map(t.objects.map(o => [o.addr, o]))),
  };
});

const mission = {
  config: { region: 0, landingMode: 2, tension: 1, category: 1, enemyQuality: 1 },
  primaryTargetName: 'TEST', landingBaseName: 'BASE', takeoffX: 0, takeoffY: 0,
  takeoffHeading: 0, primaryX: 0, primaryY: 0, landingX: 0, landingY: 0,
  bayWeapons: [-1, -1, -1, -1], minFuelRating: 50,
};

test('both roster save controls show a rejected write, then acknowledge a successful retry', () => {
  const pilot = createDefaultPilot('TEST PILOT');
  let click, writes = 0, reject = true;
  const overlay = {
    classList: { add() {} },
    querySelectorAll: () => [{ dataset: { act: 'save' }, addEventListener: (_, fn) => { click = fn; } }],
  };
  const old = Object.getOwnPropertyDescriptor(globalThis, 'localStorage');
  Object.defineProperty(globalThis, 'localStorage', { configurable: true, value: {
    setItem(_, value) {
      writes++;
      if (reject) throw new Error('Storage quota');
      assert.equal(JSON.parse(value).callsign, pilot.callsign);
    },
  } });
  try {
    const screen = new PreFlightScreens(assets, { playBeep() {} }, overlay, () => pilot);
    screen.mount();
    for (const save of [() => screen.onKeyDown({ key: '2' }), () => click()]) {
      reject = true;
      save();
      assert.match(overlay.innerHTML, /SAVE FAILED/);
      reject = false;
      save();
      assert.match(overlay.innerHTML, /TEST PILOT&quot; SAVED\./);
    }
    assert.equal(writes, 4);
  } finally {
    if (old) Object.defineProperty(globalThis, 'localStorage', old);
    else delete globalThis.localStorage;
  }
});

test('recon credit and primary points require 300 film units, a surviving pilot and a safe return', () => {
  const recon = { ...mission, isRecon: true };
  for (const [film, outcome, status, expected] of [
    [299, 0, 0, false], [300, 0, 0, true], [310, 0, 0, true],
    [300, 1, 0, false], [300, 0, 1, false],
  ]) {
    const report = { returnedReconFilm: film, outcomeCode: outcome, pilotStatus: status,
      primaryDestroyed: !expected, airKills: 0, groundKills: 0, friendlyHits: 0 };
    const result = evaluateDebriefing(createDefaultPilot(), recon, report);
    assert.equal(result.missionSuccess, expected);
    assert.equal(result.missionScore > 0, expected);
  }
});

function airborne(overrides) {
  const state = createInitialFlightState(assets, mission);
  return Object.assign(state, { onGround: false, hasTakenOff: true, gearDown: false,
    heading: Math.PI / 2, pitch: 0, engineState: 24, airspeed: 32 }, overrides);
}

test('releasing the controls at 89 degrees keeps the heading and pitch stable', () => {
  const pitch = 89 * Math.PI / 180;
  const state = airborne({ pitch, z: 1200, airspeed: 60 });
  const heading = state.heading;
  for (let frame = 0; frame < 8; frame++) {
    stepFlightPhysics(assets, state, {}, 1 / 60);
    assert.equal(state.heading, heading);
    assert.equal(state.pitch, pitch);
  }
});

// Libya Training cell (14,8), pass 2, $23BD. Its LOD 0 summit is (-512,-512,192).
const summitX = 14 * 2048 - 512;
const summitY = 8 * 2048 - 512;
function crossRidge(z, landingMode = 2, timeCompression = 1) {
  const state = airborne({ x: summitX - 40, y: summitY, z, timeCompression });
  state.mission = { ...mission, config: { ...mission.config, landingMode } };
  for (let frame = 0; frame < 120 && !state.ended && state.x < summitX + 40; frame++) {
    stepFlightPhysics(assets, state, {}, 1 / 60);
  }
  return state;
}

test('the same level track clears the training ridge at Z=193 and strikes it at Z=191', () => {
  for (const warp of [1, 4]) {
    const high = crossRidge(193, 2, warp);
    assert.equal(high.ended, false);
    assert.ok(high.x >= summitX + 40);
    const low = crossRidge(191, 2, warp);
    assert.equal(low.endReason, 'CRASHED INTO MOUNTAIN');
    assert.equal(low.endPilotStatus, 1);
    assert.ok(low.x > summitX - 40 && low.x < summitX);
    assert.ok(Math.abs(low.z - 191) < 1e-6);
  }
});

test('No Crashes mode lifts the aircraft over the same ridge', () => {
  const state = crossRidge(191, 0);
  assert.equal(state.ended, false);
  assert.ok(state.z > 192);
  assert.ok(state.x >= summitX + 40);
});

test('one frame detects a narrow crest crossing with both endpoints clear', () => {
  const state = airborne({ x: summitX - 2, y: summitY, z: 191.99 });
  stepFlightPhysics(assets, state, {}, 0.05); // roughly 5.5 units east
  assert.ok(state.ended);
  assert.ok(state.x > summitX - 1 && state.x <= summitX);
});

test('a placement across the coordinate seam still uses its owning cell’s alive mask', () => {
  // Relocate the decoded tile to the seam in an otherwise empty test map.
  for (const [mask, expected] of [[0xfe, true], [0x7e, false], [0x00, false]]) {
    const state = airborne({ x: 65536 - 514, y: summitY, z: 191.99 });
    state.theater = { ...state.theater, tilemap: Array.from({ length: 32 }, () => Array(32).fill(5)) };
    state.theater.tilemap[8][0] = 30;
    state.aliveMask[8][0] = mask;
    stepFlightPhysics(assets, state, {}, 0.05);
    assert.equal(state.ended, expected);
  }
});

test('aircraft parked on a runway still use the ground-roll path', () => {
  const state = createInitialFlightState(assets, mission);
  const runway = state.theater.runways.find(r => r.x && r.y);
  Object.assign(state, { x: runway.x, y: runway.y });
  stepFlightPhysics(assets, state, {}, 1 / 60);
  assert.equal(state.z, 6);
  assert.equal(state.onGround, true);
  assert.equal(state.ended, false);
});

test('guided ground release and HUD use the same selected target before changing bay state', async () => {
  const { groundReleaseCue, fireActiveBayWeapon } = await import('../src/sim/combatAndStealth.ts');
  for (const [dx, dy, z, valid] of [
    [500, 0, 100, true], [-500, 0, 100, false], [0, 500, 100, false],
    [7000, 0, 100, false], [6000, 0, 100, false], [500, 0, 10, false],
  ]) {
    const s = airborne({ x: 65400, y: 0, z, lockedTargetKind: 'ground' });
    const target = { ...s.groundTargets[0], alive: true, isHostile: true, x: (s.x + dx + 65536) % 65536, y: dy };
    s.groundTargets = [target];
    s.lockedGroundSlot = target.slot;
    s.bays[0] = { weaponId: 5, ammo: 2 };
    const cue = groundReleaseCue(s, assets.weapons[5]);
    assert.equal(cue.ready, valid);
    fireActiveBayWeapon(assets, s);
    assert.equal(s.projectiles.length, Number(valid));
    assert.equal(s.bays[0].ammo, valid ? 1 : 2);
    assert.equal(s.bayDoorsOpen, valid);
    if (!valid) assert.equal(s.hudMessage, cue.text);
  }
});

test('target cycling filters naval and emitting sites, even with aircraft in the list', async () => {
  const { cycleLockedTarget, groundReleaseCue } = await import('../src/sim/combatAndStealth.ts');
  const s = airborne({ z: 100, x: 0, y: 0, targetMode: 'aa' });
  s.enemies.push({ active: true, id: 1 });
  s.groundTargets = ['SAM RADAR', 'DESTROYER', 'DEPOT'].map((name, slot) => ({
    ...s.groundTargets[0], name, slot, x: 500, y: 0, emitting: slot === 0, alive: true, isHostile: true,
  }));
  for (const [weaponId, slot] of [[2, 0], [3, 1], [4, 1]]) {
    cycleLockedTarget(s, assets.weapons[weaponId]);
    assert.equal(s.lockedGroundSlot, slot);
    assert.equal(groundReleaseCue(s, assets.weapons[weaponId]).ready, true);
  }
  s.groundTargets[0].emitting = false;
  cycleLockedTarget(s, assets.weapons[2]);
  assert.equal(groundReleaseCue(s, assets.weapons[2]).ready, false);
  assert.equal(s.lockedTargetKind, 'waypoint');
});

test('illumination checks the game terrain and the short-range limit for both guided bombs', async () => {
  const { groundReleaseCue } = await import('../src/sim/combatAndStealth.ts');
  const s = airborne({ x: summitX - 400, y: summitY, z: 200, lockedTargetKind: 'ground' });
  const target = { ...s.groundTargets[0], x: summitX + 400, y: summitY, isHostile: true, alive: true };
  s.groundTargets = [target];
  s.lockedGroundSlot = target.slot;
  for (const id of [6, 11]) {
    target.x = summitX + 400;
    assert.equal(groundReleaseCue(s, assets.weapons[id]).text, 'TARGET MASKED');
    s.aliveMask[8][14] = 0;
    assert.equal(groundReleaseCue(s, assets.weapons[id]).ready, true);
    target.x = s.x + 1400;
    assert.equal(groundReleaseCue(s, assets.weapons[id]).text, 'OUT OF LOCK RANGE');
    s.aliveMask[8][14] = 0xfe;
  }
});

test('all 45 theater and difficulty profiles resolve original ground system IDs and speeds', () => {
  for (const [region, profiles] of assets.missions.defense_profiles.entries()) {
    for (const profile of profiles) {
      const state = createInitialFlightState(assets, { ...mission, config: { ...mission.config,
        region, tension: profile.tension, enemyQuality: profile.enemy_quality } });
      const cfg = assets.missionConfigs.theater_configs[region];
      for (const [index, entity] of cfg.sam_site_indices_31bytes.slice(4, cfg.sam_site_indices_31bytes[0] + 1).entries()) {
        const site = state.groundTargets.find(t => t.slot === entity - 4);
        const selector = cfg.ground_site_roles[index] & 7;
        const id = selector ? profile.sam_system_ids[selector - 1] : 0;
        assert.equal(site.samType, id);
        assert.equal(site.samName, assets.missions.sam_names[id]);
        assert.equal(site.samSpeed, assets.enemies.ground_systems_4435[id][2]);
      }
    }
  }
});

test('launched SAM uses its profile, and smoke samples follow its path in world coordinates', async () => {
  const { stepCombatAndStealth } = await import('../src/sim/combatAndStealth.ts');
  const s = airborne({ onGround: false, inFriendlyAirspace: false, globalSamCooldown: 0, z: 700, targetMode: 'aa' });
  const site = s.groundTargets.find(t => t.samType > 0);
  Object.assign(site, { alive: true, isHostile: true, maskZoneIdx: -1, lockLevel: 100 });
  Object.assign(s, { x: site.x + 900, y: site.y, groundTargets: [site] });
  stepCombatAndStealth(assets, s, 0.05, false);
  const missile = s.projectiles.find(p => p.kind === 'enemy_sam');
  assert.equal(missile.weaponName, site.samName);
  assert.equal(missile.speed, site.samSpeed * 3.4);
  for (let frame = 0; frame < 14; frame++) stepCombatAndStealth(assets, s, 0.05, false);
  assert.ok(missile.smoke.length > 1 && missile.smoke.length <= 12);
  assert.ok(missile.smoke.at(-1).x > missile.smoke[0].x);
});

test('a close fighter fires a distinct tracer, consumes its cooldown and can hit the player', async () => {
  const { stepCombatAndStealth } = await import('../src/sim/combatAndStealth.ts');
  const s = airborne({ x: 2000, y: 2000, z: 800, inFriendlyAirspace: false });
  s.mission = { ...mission, config: { ...mission.config, region: 1 } };
  s.groundTargets = [];
  s.enemies = [{ active: true, isFighter: true, x: 2000, y: 1900, z: 800, heading: 0, pitch: 0,
    roll: 0, speed: 30, fireCooldown: 0, lockLevel: 10, radarRangeBucket: 2, aamRangeBucket: 2,
    cornerThrottle: 32, patrolThrottle: 29, burnerThrottle: 38, engineState: 29, name: 'FIGHTER' }];
  stepCombatAndStealth(assets, s, 0.01, false);
  assert.deepEqual(s.projectiles.map(p => p.kind), ['enemy_cannon']);
  assert.ok(s.enemies[0].fireCooldown > 0);
  for (let frame = 0; frame < 6; frame++) stepCombatAndStealth(assets, s, 0.05, false);
  assert.equal(s.hullHp, 94);
});

test('tower body and mast collide independently of one another and of deck markings', () => {
  const x = 25 * 2048, y = 22 * 2048; // $206E, Libya Training tile 12, pass 1
  for (const [offset, z, expected] of [[0, 25, true], [0, 33, false], [48, 23, true], [30, 18, false]]) {
    const s = airborne({ x: x + offset, y: y + (offset === 48 ? -24 : 0), z });
    stepFlightPhysics(assets, s, {}, 0.001);
    assert.equal(s.ended, expected);
    if (expected) assert.equal(s.endReason, 'CRASHED INTO TOWER');
  }
  const destroyed = airborne({ x, y, z: 24 });
  destroyed.aliveMask[22][25] &= 0x7f;
  stepFlightPhysics(assets, destroyed, {}, 0.001);
  assert.equal(destroyed.ended, false);
});

test('original title score plays both selections, continuously across audio buffer boundaries', async () => {
  const score = await asset('ms_sid_frames');
  const { TitleSynth } = await import('../src/audio/titleMusic.ts');
  // Independent VICE trace of all stores to $D400–$D418 while running both selections.
  assert.equal(createHash('sha256').update(Buffer.from(score.frames.flat())).digest('hex'),
    'f6db807d99a481ba13a90e0485d85d012106a4559f62868b8f79fc8b2f72ab83');
  assert.equal(score.transition, 11462);
  assert.equal(score.frames.length, 11760);
  assert.deepEqual(score.frames[0].slice(0, 6), [24, 0, 23, 0, 22, 0]);
  for (const frames of [score.frames, score.frames.slice(score.transition)]) {
    const section = { ...score, frames: frames === score.frames ? frames : [score.frames[0], ...frames] };
    const whole = new Float32Array(24000);
    new TitleSynth(section, 24000).render(whole);
    assert.ok(whole.some(sample => Math.abs(sample) > 0.05));
    const split = new Float32Array(whole.length);
    const synth = new TitleSynth(section, 24000);
    synth.render(split.subarray(0, 1319));
    synth.render(split.subarray(1319));
    assert.deepEqual(split, whole);
  }
});

test('mission planner stores all four map clicks and supplies the same coordinates to flight', () => {
  const planned = {...mission};
  let buttons = [];
  const controls = { replaceChildren() { buttons = []; }, append: b => buttons.push(b) };
  const ctx = new Proxy({}, { get: () => () => {} });
  const canvas = { getContext: () => ctx, getBoundingClientRect: () => ({ left: 10, top: 20, width: 256, height: 256 }) };
  const overlay = { querySelector: s => s === 'canvas' ? canvas : s === '.route-points' ? controls : null };
  const original = globalThis.document;
  try {
    globalThis.document = { createElement: () => ({ setAttribute() {} }) };
    const screen = new PreFlightScreens({...assets, images: {}}, {}, overlay, () => createDefaultPilot('TEST'));
    screen.renderPlanner(planned);
    for (let i = 0; i < 4; i++) {
      buttons[i].onclick();
      canvas.onclick({clientX: 10 + i * 64, clientY: 20 + i * 32});
    }
    const flight = createInitialFlightState(assets, planned);
    flight.waypoints.forEach((point, i) => {
      assert.equal(point.x, (i * 16384 - 1024) & 65535);
      assert.equal(point.y, ((511 - i * 64) * 128 - 1024) & 65535);
    });
    assert.equal(flight.waypointX, flight.waypoints[0].x);
    assert.equal(flight.waypointY, flight.waypoints[0].y);
  } finally {
    if (original === undefined) delete globalThis.document;
    else globalThis.document = original;
  }
});

test('standard gamepad and raw flight stick map proportional axes, dead zone and triggers', async () => {
  const { readPad } = await import('../src/sim/gamepad.ts');
  const buttons = Array.from({length: 8}, (_, i) => ({pressed: i === 1 || i === 7}));
  const axes = [.56, -.1, 1, -1];
  const standard = readPad({mapping: 'standard', axes, buttons});
  assert.ok(Math.abs(standard.roll - .5) < 1e-6);
  assert.deepEqual([standard.pitch, standard.throttle, standard.cannon, standard.bay], [0, 1, true, true]);
  const raw = readPad({mapping: '', axes, buttons});
  assert.deepEqual([raw.throttle, raw.cannon, raw.release, raw.bay], [0, false, true, false]);
});

test('landing classification matches ng for every high-byte coordinate in every theater', async () => {
  const { classifyLandingZone } = await import('../src/sim/flightPhysics.ts');
  const ng = (await readFile(new URL('../../data/extract/ng', import.meta.url))).subarray(2);
  for (let region = 0; region < 5; region++) {
    const grid = new Uint8Array(65536).fill(3);
    const start = ng.readUInt16LE(0x1b07 + region * 2) - 0xa000;
    const rects = [];
    for (let p = start; ng[p]; p += 5) rects.push(ng.subarray(p,p+5));
    for (const [left,right,bottom,top,outcome] of rects.reverse()) {
      for (let y=bottom; y<top; y++) grid.fill(outcome, y*256+left,y*256+right);
    }
    for (let cell=0; cell<65536; cell++) {
      assert.equal(classifyLandingZone(assets,region,(cell & 255)*256+255,(cell >> 8)*256), grid[cell]);
    }
  }
});

test('cockpit visibility meter uses altitude bands, original state penalties and saturation', async () => {
  const { stepCombatAndStealth } = await import('../src/sim/combatAndStealth.ts');
  for (const [flags, expected] of [
    [{},1], [{gearDown:true},4], [{bayDoorsOpen:true},4], [{targetMode:'aa'},7],
    [{speedBrake:true,flapsDown:true},1], [{fuelLeak:1},2], [{ecmActive:true},3],
    [{irJammerActive:true},2], [{z:39},2], [{z:135},3], [{z:256},4],
    [{z:1024},3], [{z:2048},2], [{engineRunning:true,engineState:32},3],
    [{gearDown:true,bayDoorsOpen:true,targetMode:'aa'},10],
  ]) {
    const s = airborne({z:10,engineRunning:false,gearDown:false,bayDoorsOpen:false,targetMode:'ag',...flags});
    stepCombatAndStealth(assets,s,.01,false);
    assert.equal(s.stealthBars,expected,JSON.stringify(flags));
  }
});

test('all four AI profiles retain both 64-entry roll/pitch tables from their original PRGs', async () => {
  const { lookupAiAttitude } = await import('../src/sim/combatAndStealth.ts');
  for (const [index, profile] of assets.enemies.ai_profiles.entries()) {
    const bytes = (await readFile(new URL('../../data/extract/ai'+index, import.meta.url))).subarray(2);
    for (const intercept of [false,true]) for (let enemy=0; enemy<8; enemy++) for (let target=0; target<8; target++) {
      const row = enemy*8+target;
      assert.deepEqual(lookupAiAttitude(profile.bytes,intercept,enemy,target*32,0,0), {
        roll:bytes.readInt8((intercept ? 0 : 161)+row), pitch:bytes.readInt8((intercept ? 64 : 225)+row),
      });
    }
    for (const offset of [0,64,161,225]) {
      assert.deepEqual(profile.bytes.slice(offset,offset+64),Array.from(bytes.subarray(offset,offset+64)));
    }
  }
});

test('solid meshes fill a six-sided box and preserve a separate open marking', async () => {
  const { meshTriangles } = await import('../src/sim/solidScene.ts');
  const mesh = { vertices:[[0,0,0],[1,0,0],[1,1,0],[0,1,0],[0,0,1],[1,0,1],[1,1,1],[0,1,1],[3,3,0],[4,4,0]],
    edges:[[0,1],[1,2],[2,3],[3,0],[4,5],[5,6],[6,7],[7,4],[0,4],[1,5],[2,6],[3,7],[8,9]] };
  const triangles = meshTriangles(mesh);
  assert.equal(triangles.length,12);
  assert.ok(triangles.flat().every(i => i<8));
  assert.equal(meshTriangles(mesh),triangles);
});

test('unguided game bombs retain horizontal velocity while gravity lowers their trajectory', async () => {
  const { stepCombatAndStealth } = await import('../src/sim/combatAndStealth.ts');
  const state = airborne({inFriendlyAirspace:true});
  const bomb = { kind:'player_bomb', x:2000,y:3000,z:1000,vx:80,vy:40,vz:0, ttl:5 };
  state.projectiles = [bomb];
  for (let i=0; i<10; i++) stepCombatAndStealth(assets,state,.05,false);
  assert.equal(bomb.x,2040);
  assert.equal(bomb.y,3020);
  assert.ok(Math.abs(bomb.vz+21)<1e-8);
  assert.ok(bomb.z < 1000 && bomb.z > 990);
});

test('cockpit controls sound only on successful gear and countermeasure actions; GPWS sounds on entry', async () => {
  const { FlightScreen } = await import('../src/screens/FlightScreen.ts');
  const heard = [];
  const screen = new FlightScreen(assets,{ playCockpitCue: c => heard.push(c) },{},mission,()=>{});
  const s = screen.state;
  Object.assign(s,{onGround:false,airspeed:20,gearDown:false,chaffCount:1,flareCount:1});
  for(const key of ['KeyG','KeyG','KeyC','KeyC','KeyV','KeyV']) screen.handleAction(key);
  s.airspeed = 40;
  screen.handleAction('KeyG');
  assert.deepEqual(heard,['gearDown','gearUp','chaff','flare']);
  const flying = airborne({ x:30000,y:30000,z:42,pitch:-.9,heading:0,airspeed:32 });
  let alarms = 0;
  for(let i=0;i<4;i++) stepFlightPhysics(assets,flying,{},.01,{onPullUp:()=>alarms++});
  assert.equal(alarms,1,JSON.stringify([flying.vz,flying.z,flying.hudMessage]));
});

test('flight samples a connected controller once per action and releases held inputs on disconnect', async () => {
  const { FlightScreen } = await import('../src/screens/FlightScreen.ts');
  const screen = new FlightScreen(assets,{}, {},mission,()=>{});
  const pad = {id:'test pad',connected:true,mapping:'standard',axes:[0,0,0,0],
    buttons:Array.from({length:8},() => ({pressed:false}))};
  const originals = ['navigator','document'].map(key => Object.getOwnPropertyDescriptor(globalThis,key));
  const actions = [];
  screen.handleAction = code => actions.push(code);
  try {
    Object.defineProperty(globalThis,'navigator',{configurable:true,value:{getGamepads:()=>[null,pad]}});
    Object.defineProperty(globalThis,'document',{configurable:true,value:{
      hasFocus:()=>true,getElementById:()=>({classList:{contains:()=>true}}),
    }});
    screen.flightInput();
    for (const index of [0,1,6,7]) pad.buttons[index].pressed = true;
    pad.axes = [.56,1,0,-1];
    let input = screen.flightInput();
    assert.deepEqual(actions,['KeyT','KeyN','Space']);
    assert.equal(input.analogThrottle,1);
    assert.equal(input.analogPitch,1);
    assert.ok(input.fireCannon);
    input = screen.flightInput();
    assert.equal(actions.length,3);
    assert.equal(input.analogThrottle,undefined);
    assert.ok(input.fireCannon);
    pad.connected = false;
    input = screen.flightInput();
    assert.equal(input.analogRoll,undefined);
    assert.equal(input.fireCannon,false);
  } finally {
    ['navigator','document'].forEach((key,i) => {
      if (originals[i]) Object.defineProperty(globalThis,key,originals[i]);
      else delete globalThis[key];
    });
  }
});
