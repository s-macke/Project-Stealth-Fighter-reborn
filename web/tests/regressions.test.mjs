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
  const { models: aircraft } = await asset('aircraft');
  const c64Charset = await asset('c64_charset');
  const lhSprites = await asset('lh_sprites');
  const cockpitSprites = await asset('cockpit_sprites');
  const c64Texts = await asset('c64_texts');
  const palettes = await asset('palettes');
  assets = {
    theaters: await asset('theaters'),
    missionConfigs: await asset('mission_configs'),
    enemies: await asset('enemies'),
    missions: await asset('missions'),
    debriefData: await asset('debrief_data'),
    weapons: await asset('weapons'),
    aircraft,
    aircraftById: new Map(aircraft.map(a => [a.aircraft_id, a])),
    c64Charset,
    lhSprites,
    lhCentroids: lhSprites.sprites.map(() => [12, 10.5]),
    cockpitSprites,
    c64Texts,
    palettes,
    worldLodThresholds: (await asset('math_tables')).world_lod_thresholds,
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
  assert.equal(missile.speed, site.samSpeed * 7);
  assert.ok(Math.abs(missile.ttl - site.samFlightTicks / 7) < 0.1);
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
  assert.deepEqual([standard.pitch, standard.throttle, standard.throttleDelta, standard.cannon, standard.bay], [0, undefined, 1, true, true]);
  // Centered/jittering standard right stick stays inside deadzone and never fights keyboard throttle.
  const jitter = readPad({mapping: 'standard', axes: [1.5, -1.5, 0, 0.08], buttons});
  assert.deepEqual([jitter.roll, jitter.pitch, jitter.throttleDelta], [1, -1, 0]);
  const raw = readPad({mapping: '', axes, buttons});
  assert.deepEqual([raw.throttle, raw.throttleDelta, raw.cannon, raw.release, raw.bay], [0, undefined, false, true, false]);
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
    assert.equal(input.analogThrottle,undefined);
    assert.equal(input.analogThrottleDelta,1);
    assert.equal(input.analogPitch,1);
    assert.ok(input.fireCannon);
    input = screen.flightInput();
    assert.equal(actions.length,3);
    assert.equal(input.analogThrottle,undefined);
    assert.equal(input.analogThrottleDelta,1);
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

test('hostile runways never emit radar while OTH Radar emits and accepts HARM lock (Mission #138)', async () => {
  const { stepCombatAndStealth, groundReleaseCue, cycleLockedTarget } = await import('../src/sim/combatAndStealth.ts');
  const ceMission = { ...mission, config: { ...mission.config, region: 4, tension: 2, enemyQuality: 2 } };
  const s = createInitialFlightState(assets, ceMission);
  const runways = s.groundTargets.filter(t => t.name === 'RUNWAY');
  assert.ok(runways.length > 0);
  for (const rw of runways) assert.equal(rw.isSamSite, false);
  const oth = s.groundTargets.find(t => t.slot === 2);
  assert.equal(oth.name, 'OTH RADAR');
  assert.equal(oth.isSamSite, true);
  Object.assign(s, {
    onGround: false, inFriendlyAirspace: false,
    x: (oth.x - 1200 + 65536) % 65536, y: oth.y, z: 300, heading: Math.PI / 2, pitch: 0, roll: 0,
  });
  stepCombatAndStealth(assets, s, 0.05, false);
  assert.equal(oth.emitting, true);
  for (const rw of runways) assert.equal(rw.emitting, false);
  s.lockedTargetKind = 'ground';
  s.lockedGroundSlot = oth.slot;
  assert.equal(groundReleaseCue(s, assets.weapons[2]).ready, true);
  // Harpoon excludes OIL TERMINAL (armorClass !== 1) and accepts ships (armorClass === 1).
  s.groundTargets = [
    { ...oth, slot: 10, name: 'OIL TERMINAL', armorClass: 6, alive: true, isHostile: true, x: s.x + 500, y: s.y },
    { ...oth, slot: 11, name: 'DESTROYER', armorClass: 1, alive: true, isHostile: true, x: s.x + 600, y: s.y },
  ];
  cycleLockedTarget(s, assets.weapons[4]);
  assert.equal(s.lockedGroundSlot, 11);
});

test('every SAM system outpaces F-19 afterburner and covers its own launch range', () => {
  for (let id = 1; id < assets.enemies.ground_systems_4435.length; id++) {
    const rec = assets.enemies.ground_systems_4435[id];
    const speedUnitsPerSec = rec[2] * 7;
    const ttlSec = rec[4] / 7;
    const samMaxRange = rec[1] * 1024;
    assert.ok(speedUnitsPerSec > 184, `SAM #${id} speed ${speedUnitsPerSec} <= 184`);
    assert.ok(speedUnitsPerSec * ttlSec >= samMaxRange, `SAM #${id} range ${speedUnitsPerSec * ttlSec} < ${samMaxRange}`);
  }
});

test('AAM release cue rejects rear-hemisphere bandits and cycles multiple air targets in A/G mode', async () => {
  const { airReleaseCue, fireActiveBayWeapon, cycleLockedTarget } = await import('../src/sim/combatAndStealth.ts');
  const s = airborne({ x: 4000, y: 4000, z: 400, heading: 0, pitch: 0, targetMode: 'ag' });
  s.bays[0] = { weaponId: 0, ammo: 2 }; // AIM-9M Sidewinder
  s.enemies = [
    { active: true, id: 10, name: 'MiG-23', x: 4000, y: 3200, z: 400 }, // directly behind
    { active: true, id: 11, name: 'MiG-29', x: 4000, y: 5200, z: 400 }, // dead ahead within 5.1 NM
  ];
  cycleLockedTarget(s, assets.weapons[0]);
  assert.equal(s.lockedEnemyId, 10);
  assert.equal(airReleaseCue(s, assets.weapons[0]).ready, false);
  fireActiveBayWeapon(assets, s);
  assert.equal(s.bays[0].ammo, 2); // blocked rear shot
  cycleLockedTarget(s, assets.weapons[0]);
  assert.equal(s.lockedEnemyId, 11);
  assert.equal(airReleaseCue(s, assets.weapons[0]).ready, true);
  fireActiveBayWeapon(assets, s);
  assert.equal(s.bays[0].ammo, 1);
  assert.equal(s.projectiles[0].targetEnemyId, 11);
});

test('Persian Gulf $22A7 mountain covers NW and SE flanks and all mountains/models triangulate in Solid 3D', async () => {
  const { mountainContact } = await import('../src/sim/mountainTerrain.ts');
  const { meshTriangles, mountainFanTriangles } = await import('../src/sim/solidScene.ts');
  const pg = assets.worldObjectByAddr[2].get('$22A7');
  assert.equal(pg.mountain_faces.length, 11);
  const pgState = createInitialFlightState(assets, { ...mission, config: { ...mission.config, region: 2 } });
  // Place a single tile with $22A7 at col=10, row=10 and verify both previously-hollow flanks collide.
  const tileId = assets.theaters[2].tiles.findIndex(t =>
    [...t.pass1_objects, ...t.pass2_objects].some(p => p.model_addr === '$22A7'));
  const placement = [...assets.theaters[2].tiles[tileId].pass1_objects, ...assets.theaters[2].tiles[tileId].pass2_objects]
    .find(p => p.model_addr === '$22A7');
  pgState.theater = { ...pgState.theater, tilemap: Array.from({ length: 32 }, () => Array(32).fill(0)) };
  pgState.theater.tilemap[10][10] = tileId;
  pgState.aliveMask[10][10] = 0xfe;
  const ox = 10 * 2048 + placement.offset_xyz[0];
  const oy = 10 * 2048 + placement.offset_xyz[1];
  for (const [rx, ry] of [[300, 600], [-300, -600]]) {
    Object.assign(pgState, { x: ox + rx, y: oy + ry, z: 80 });
    assert.ok(mountainContact(pgState, 0, 0, -50, 6), `Expected slope contact at (${rx},${ry})`);
  }
  // Every mountain model across all 5 theaters produces solid triangles across all LODs.
  for (const [reg, objMap] of assets.worldObjectByAddr.entries()) {
    for (const obj of objMap.values()) {
      if (!obj.mountain_faces) continue;
      assert.ok(obj.mountain_faces.length >= 5);
      for (const lod of obj.lods) {
        assert.ok(mountainFanTriangles(lod).length >= 1, `R${reg} ${obj.addr} LOD empty`);
      }
    }
  }
  // Previously failing models (MiG-29 LOD 1, Su-27 LOD 1, CE $1F61/$208A/$20CD/$2117) produce faces.
  for (const name of ['MiG-29 Fulcrum', 'Su-27 Flanker']) {
    const ac = assets.aircraft.find(a => a.name === name);
    assert.ok(meshTriangles(ac.lods[1]).length > 0, `${name} LOD 1 triangles`);
  }
  for (const addr of ['$1F61', '$208A', '$20CD', '$2117']) {
    const obj = assets.worldObjectByAddr[4].get(addr);
    assert.ok(meshTriangles(obj.lods[0]).length > 0, `CE ${addr} triangles`);
  }
});

test('mid-air pause abort in friendly airspace does not award safe base landing multiplier', async () => {
  const { FlightScreen } = await import('../src/screens/FlightScreen.ts');
  const screen = new FlightScreen(assets, { setPaused() {}, playBeep() {} }, {}, mission, () => {});
  Object.assign(screen.state, { onGround: false, inFriendlyAirspace: true, paused: true });
  screen.onKeyDown({ code: 'KeyA', key: 'a', repeat: false, preventDefault() {} });
  assert.equal(screen.state.ended, true);
  assert.equal(screen.state.endOutcomeCode, 1);
  const grounded = new FlightScreen(assets, { setPaused() {}, playBeep() {} }, {}, mission, () => {});
  const baseRw = assets.theaters[0].runways[2]; // Ragusa land runway
  Object.assign(grounded.state, { onGround: true, inFriendlyAirspace: true, x: baseRw.x, y: baseRw.y, paused: true });
  grounded.onKeyDown({ code: 'KeyA', key: 'a', repeat: false, preventDefault() {} });
  assert.equal(grounded.state.endOutcomeCode, 0);
  // Pausing on an off-runway friendly rough field must NOT upgrade to safe base landing (0)
  const rough = new FlightScreen(assets, { setPaused() {}, playBeep() {} }, {}, mission, () => {});
  Object.assign(rough.state, { onGround: true, inFriendlyAirspace: true, x: baseRw.x + 800, y: baseRw.y, paused: true });
  rough.onKeyDown({ code: 'KeyA', key: 'a', repeat: false, preventDefault() {} });
  assert.ok(rough.state.endOutcomeCode === 1 || rough.state.endOutcomeCode === 2);
});

test('route planner skips North Cape (0,0) dummy runway entries', () => {
  const realBases = assets.theaters[3].runways.filter(r => !(r.x === 0 && r.y === 0));
  const dummyBases = assets.theaters[3].runways.filter(r => r.x === 0 && r.y === 0);
  assert.ok(dummyBases.length > 0 && realBases.length > 0);
  const blueRects = [];
  const ctx = {
    drawImage() {}, beginPath() {}, arc() {}, stroke() {}, moveTo() {}, lineTo() {},
    save() {}, restore() {}, setLineDash() {}, strokeText() {}, fillText() {},
    fillStyle: '',
    fillRect(x, y, w, h) { if (this.fillStyle === '#75ceff') blueRects.push([x, y, w, h]); },
  };
  const canvas = { getContext: () => ctx, getBoundingClientRect: () => ({ left: 0, top: 0, width: 512, height: 512 }) };
  const controls = { replaceChildren() {}, append() {} };
  const overlay = {
    querySelector: sel => sel === 'canvas' ? canvas : sel === '.route-points' ? controls : null,
  };
  const originalDoc = globalThis.document;
  globalThis.document = { createElement: () => ({ setAttribute() {} }) };
  try {
    const ncMission = { ...mission, config: { ...mission.config, region: 3 } };
    const screen = new PreFlightScreens({ ...assets, images: {} }, { playBeep() {} }, overlay, () => createDefaultPilot('TEST'), () => {}, () => ncMission, () => {}, () => {});
    screen.renderPlanner(ncMission);
    assert.equal(blueRects.length, realBases.length);
  } finally {
    if (originalDoc === undefined) delete globalThis.document;
    else globalThis.document = originalDoc;
  }
});

test('raw flight stick smooth throttle sweep updates across small per-frame steps', async () => {
  const { FlightScreen } = await import('../src/screens/FlightScreen.ts');
  const screen = new FlightScreen(assets, {}, {}, mission, () => {});
  const stick = { id: 'hotas', connected: true, mapping: '', axes: [0, 0, 1, 0],
    buttons: Array.from({ length: 4 }, () => ({ pressed: false })) };
  const originals = ['navigator', 'document'].map(k => Object.getOwnPropertyDescriptor(globalThis, k));
  try {
    Object.defineProperty(globalThis, 'navigator', { configurable: true, value: { getGamepads: () => [stick] } });
    Object.defineProperty(globalThis, 'document', { configurable: true, value: {
      hasFocus: () => true, getElementById: () => ({ classList: { contains: () => true } }),
    } });
    screen.flightInput(); // initial anchor at throttle 0.0 (axis = +1)
    let updates = 0;
    let lastThrottle = 0;
    // Sweep smoothly from axis +1 -> -1 in 200 tiny steps (0.005 throttle/frame < 0.015 threshold)
    for (let i = 1; i <= 200; i++) {
      stick.axes[2] = 1 - (2 * i) / 200;
      const inp = screen.flightInput();
      if (inp.analogThrottle !== undefined) {
        updates++;
        lastThrottle = inp.analogThrottle;
      }
    }
    assert.ok(updates >= 50, `Expected smooth sweep to trigger updates, got ${updates}`);
    assert.ok(lastThrottle > 0.98, `Expected final throttle near 1.0, got ${lastThrottle}`);
  } finally {
    ['navigator', 'document'].forEach((k, i) => {
      if (originals[i]) Object.defineProperty(globalThis, k, originals[i]);
      else delete globalThis[k];
    });
  }
});

test('route planner click mapping compensates for letterboxed non-square canvas rect', () => {
  const ctx = {
    drawImage() {}, beginPath() {}, arc() {}, stroke() {}, moveTo() {}, lineTo() {},
    save() {}, restore() {}, setLineDash() {}, strokeText() {}, fillText() {}, fillRect() {},
    fillStyle: '', strokeStyle: '', lineWidth: 1, font: '',
  };
  // 600x400 container with object-fit: contain renders a 400x400 square centered at x=[100..500]
  const canvas = {
    getContext: () => ctx,
    getBoundingClientRect: () => ({ left: 0, top: 0, width: 600, height: 400 }),
  };
  const controls = { replaceChildren() {}, append() {} };
  const overlay = {
    querySelector: sel => sel === 'canvas' ? canvas : sel === '.route-points' ? controls : null,
  };
  const originalDoc = globalThis.document;
  globalThis.document = { createElement: () => ({ setAttribute() {} }) };
  try {
    const m = { ...mission, config: { ...mission.config, region: 0 } };
    const screen = new PreFlightScreens({ ...assets, images: {} }, { playBeep() {} }, overlay, () => createDefaultPilot('TEST'), () => {}, () => m, () => {}, () => {});
    screen.renderPlanner(m);
    // Click exact left edge of rendered square (x=100) and center of rendered square (x=300, y=200)
    canvas.onclick({ clientX: 100, clientY: 0 });
    assert.equal(m.plannedWaypoints[0].x, (0 * 128 - 1024) & 65535);
    assert.equal(m.plannedWaypoints[0].y, (511 * 128 - 1024) & 65535);
    canvas.onclick({ clientX: 300, clientY: 200 });
    assert.equal(m.plannedWaypoints[0].x, (256 * 128 - 1024) & 65535);
    assert.equal(m.plannedWaypoints[0].y, ((511 - 256) * 128 - 1024) & 65535);
  } finally {
    if (originalDoc === undefined) delete globalThis.document;
    else globalThis.document = originalDoc;
  }
});

test('high-altitude level HARM release locks, dives steeply, and destroys emitting radar before TTL expiry', async () => {
  const { groundReleaseCue, fireActiveBayWeapon, stepCombatAndStealth } = await import('../src/sim/combatAndStealth.ts');
  const s = airborne({ x: 10000, y: 10000, z: 3000, heading: 0, pitch: 0, roll: 0, lockedTargetKind: 'ground', inFriendlyAirspace: false });
  const radar = { ...s.groundTargets[0], slot: 9, name: 'SAM RADAR', armorClass: 5, alive: true, isHostile: true, isSamSite: true, emitting: true, x: 10000, y: 12000 };
  s.groundTargets = [radar];
  s.lockedGroundSlot = 9;
  s.bays[0] = { weaponId: 2, ammo: 1 }; // AGM-88A HARM
  assert.equal(groundReleaseCue(s, assets.weapons[2]).ready, true);
  fireActiveBayWeapon(assets, s);
  assert.equal(s.projectiles.length, 1);
  // Step flight to impact (max 15s)
  for (let i = 0; i < 300 && radar.alive && s.projectiles.length > 0; i++) {
    stepCombatAndStealth(assets, s, 0.05, false);
  }
  assert.equal(radar.alive, false, 'High-altitude HARM should impact and destroy the radar before TTL expiry');
});

test('airReleaseCue auto-acquires forward bandit when lockedEnemyId is null and hostile-ground abort text is accurate', async () => {
  const { airReleaseCue } = await import('../src/sim/combatAndStealth.ts');
  const { FlightScreen } = await import('../src/screens/FlightScreen.ts');
  const s = airborne({ x: 4000, y: 4000, z: 400, heading: 0, pitch: 0, lockedTargetKind: 'ground', lockedEnemyId: null });
  s.enemies = [{ active: true, id: 42, name: 'MiG-29', x: 4000, y: 5000, z: 400 }];
  const cue = airReleaseCue(s, assets.weapons[0]);
  assert.equal(cue.ready, true);
  assert.equal(cue.targetId, 42);
  const hostileGround = new FlightScreen(assets, { setPaused() {}, playBeep() {} }, {}, mission, () => {});
  Object.assign(hostileGround.state, { onGround: true, inFriendlyAirspace: false, paused: true });
  hostileGround.onKeyDown({ code: 'KeyA', key: 'a', repeat: false, preventDefault() {} });
  assert.equal(hostileGround.state.endOutcomeCode, 3);
  assert.equal(hostileGround.state.endReason, 'MISSION ABORTED ON HOSTILE GROUND — CAPTURED');
});

test('C64 HUD selects lh[2/3/5/6] reticles, clamps off-axis targets, flashes WEAPON RELEASED, and announces photo area', async () => {
  const { selectHudReticleSprite, projectHudTargetClamped, render3DViewport } = await import('../src/sim/renderer3d.ts');
  const { fireActiveBayWeapon, stepCombatAndStealth } = await import('../src/sim/combatAndStealth.ts');
  const s = airborne({ x: 4000, y: 4000, z: 600, heading: 0, pitch: 0, roll: 0, airspeed: 35 });

  // Weapon-specific lh reticle sprite mapping ($EB85)
  s.selectedWeaponType = 'gun';
  assert.equal(selectHudReticleSprite(s, assets), 6);
  s.selectedWeaponType = 'missile';
  s.bays[0] = { weaponId: 0, ammo: 2 }; // AIM-9M
  s.enemies = [{ active: true, id: 7, aircraftId: 6, name: 'MiG-29', x: 4000, y: 5200, z: 600, heading: 0, pitch: 0, roll: 0, speed: 30 }];
  assert.equal(selectHudReticleSprite(s, assets), 3); // locked & in range -> lh[3]
  s.enemies[0].y = 12000; // out of range -> acquisition circle lh[2]
  assert.equal(selectHudReticleSprite(s, assets), 2);
  s.bays[0] = { weaponId: 5, ammo: 2 }; // AGM-65 Maverick -> A/G box lh[5]
  assert.equal(selectHudReticleSprite(s, assets), 5);
  const camId = assets.weapons.find(w => w.category === 'camera').id;
  s.bays[0] = { weaponId: camId, ammo: 1 }; // Camera -> framing brackets (4)
  assert.equal(selectHudReticleSprite(s, assets), 4);

  // Off-axis and behind-aircraft target clamping ($9774)
  const cam = {
    pos: { x: 4000, y: 4000, z: 600 },
    right: { x: 1, y: 0, z: 0 },
    forward: { x: 0, y: 1, z: 0 },
    up: { x: 0, y: 0, z: 1 },
    vw: 320, vh: 104, cx: 160, cy: 52, focal: 160,
  };
  const front = projectHudTargetClamped(cam, 4000, 5000, 600, 1);
  assert.equal(front.clamped, false);
  assert.ok(Math.abs(front.sx - 160) < 1 && Math.abs(front.sy - 52) < 1);
  const leftRear = projectHudTargetClamped(cam, 3000, 3500, 600, 1);
  assert.equal(leftRear.clamped, true);
  assert.equal(leftRear.sx, 43); // clamped to left HUD margin

  // WEAPON RELEASED flash & photo area entry/exit notices (hd strings)
  s.bays[0] = { weaponId: 0, ammo: 2 };
  s.enemies[0].y = 5000;
  fireActiveBayWeapon(assets, s);
  assert.ok(s.weaponReleasedTimer > 1.0);
  s.mission = { ...mission, isRecon: true, areaBox: { x_hi_min: 20, x_hi_max: 24, y_hi_min: 20, y_hi_max: 24 } };
  s.x = 21 * 256; s.y = 21 * 256;
  stepCombatAndStealth(assets, s, 0.05, false);
  assert.equal(s.hudMessage, 'NOW OVER PHOTO AREA');
  s.x = 30 * 256;
  stepCombatAndStealth(assets, s, 0.05, false);
  assert.equal(s.hudMessage, 'LEAVING PHOTO AREA');

  // Full render3DViewport smoke pass across front HUD (tapes, reticles, PITCH/ROLL/RNG/FILM/TARG)
  let fillRects = 0;
  const ctx = new Proxy({ fillStyle: '', strokeStyle: '', lineWidth: 1, globalAlpha: 1 }, {
    get(target, prop) {
      if (prop in target) return target[prop];
      if (prop === 'fillRect') return () => { fillRects++; };
      return () => {};
    },
  });
  s.bays[0] = { weaponId: camId, ammo: 1 }; // Camera HUD path
  render3DViewport(ctx, assets, s, 640, 400, 'c64');
  s.selectedWeaponType = 'gun';
  s.lockedTargetKind = 'air';
  s.lockedEnemyId = 7;
  render3DViewport(ctx, assets, s, 640, 400, 'c64');
  assert.ok(fillRects > 200, `Expected HUD glyphs and sprites to render, got ${fillRects} fillRects`);
});

test('linked SAM radar and launchers disable each other per sb.asm:$8EE6-$8F02', async () => {
  const { stepCombatAndStealth } = await import('../src/sim/combatAndStealth.ts');
  const libyaMission = { ...mission, config: { ...mission.config, region: 1, tension: 2, enemyQuality: 2 } };
  const s = createInitialFlightState(assets, libyaMission);
  // Libya slot 9 is SAM RADAR (status 0xCC -> 3 linked launchers at slots 10, 11, 12)
  const radar = s.groundTargets.find(t => t.slot === 9);
  const launchers = [10, 11, 12].map(sl => s.groundTargets.find(t => t.slot === sl));
  assert.equal(radar.linkedLaunchers, 3);
  assert.ok(launchers.every(l => l.isLinkedLauncher));
  // Drop bombs directly onto all 3 launchers
  s.onGround = false; s.inFriendlyAirspace = false;
  for (const l of launchers) {
    s.projectiles.push({
      id: s.nextEntityId++, kind: 'player_bomb', weaponName: 'MK82', weaponId: 9,
      x: l.x, y: l.y, z: 7, vx: 0, vy: 0, vz: -40, heading: 0, speed: 40, ttl: 2,
      targetEnemyId: null, targetGroundSlot: l.slot, isGuided: false,
      armorHitMask: 0xff, minReleaseAlt: 0, maxReleaseAlt: 4096, releaseAlt: 500, homingType: 'none',
    });
    stepCombatAndStealth(assets, s, 0.05, false);
    assert.equal(l.alive, false);
  }
  assert.equal(radar.linkedLaunchers, 0);
  // Silenced battery must NOT launch SAMs even at full lock
  radar.lockLevel = 100;
  s.x = radar.x + 600; s.y = radar.y; s.z = 500; s.globalSamCooldown = 0;
  stepCombatAndStealth(assets, s, 0.05, false);
  assert.equal(s.projectiles.filter(p => p.kind === 'enemy_sam').length, 0);

  // Destroying a SAM RADAR marks adjacent linked launchers as radarDisabled
  const s2 = createInitialFlightState(assets, libyaMission);
  const r2 = s2.groundTargets.find(t => t.slot === 9);
  s2.onGround = false;
  s2.projectiles.push({
    id: s2.nextEntityId++, kind: 'player_bomb', weaponName: 'HARM', weaponId: 2,
    x: r2.x, y: r2.y, z: 7, vx: 0, vy: 0, vz: -40, heading: 0, speed: 40, ttl: 2,
    targetEnemyId: null, targetGroundSlot: r2.slot, isGuided: false,
    armorHitMask: 0xff, minReleaseAlt: 0, maxReleaseAlt: 4096, releaseAlt: 500, homingType: 'none',
  });
  stepCombatAndStealth(assets, s2, 0.05, false);
  assert.equal(r2.alive, false);
  assert.equal(s2.groundTargets.find(t => t.slot === 10).radarDisabled, true);
});

test('secondary target, Cold War ROE scoring, ordnance weight physics, and low-alt AAA work end-to-end', async () => {
  const { generateMission } = await import('../src/state/missionGen.ts');
  const { computeAircraftWeightFactor } = await import('../src/sim/flightPhysics.ts');
  const { stepCombatAndStealth } = await import('../src/sim/combatAndStealth.ts');
  const m = generateMission(assets, { region: 1, tension: 0, category: 1, enemyQuality: 1, landingMode: 1 });
  assert.ok(m.secondaryTargetName && m.secondaryTargetName !== 'OPPORTUNITY TARGET');
  assert.ok(m.briefingLines.some(l => l.includes('SECONDARY OPPORTUNITY')));
  assert.ok(m.briefingLines.some(l => l.includes('COLD WAR ROE')));

  // Scoring bonus for secondary target & penalty for Cold War ROE violations
  const pilot = createDefaultPilot('ACE');
  const base = evaluateDebriefing(pilot, m, {
    outcomeCode: 0, pilotStatus: 0, endReason: '', primaryDestroyed: true, secondaryDestroyed: false,
    returnedReconFilm: 300, groundKills: 0, airKills: 0, friendlyHits: 0, roeViolations: 0,
    stealthPercent: 100, flightTimeSec: 120, finalX: 0, finalY: 0, finalAltFt: 0,
  });
  const withSec = evaluateDebriefing(pilot, m, {
    outcomeCode: 0, pilotStatus: 0, endReason: '', primaryDestroyed: true, secondaryDestroyed: true,
    returnedReconFilm: 300, groundKills: 0, airKills: 0, friendlyHits: 0, roeViolations: 0,
    stealthPercent: 100, flightTimeSec: 120, finalX: 0, finalY: 0, finalAltFt: 0,
  });
  const withRoe = evaluateDebriefing(pilot, m, {
    outcomeCode: 0, pilotStatus: 0, endReason: '', primaryDestroyed: true, secondaryDestroyed: false,
    returnedReconFilm: 300, groundKills: 0, airKills: 0, friendlyHits: 0, roeViolations: 3,
    stealthPercent: 100, flightTimeSec: 120, finalX: 0, finalY: 0, finalAltFt: 0,
  });
  assert.ok(withSec.missionScore > base.missionScore);
  assert.ok(withRoe.missionScore < base.missionScore);
  assert.ok(withSec.scoreBreakdown.some(r => r.label === 'Secondary Objective'));
  assert.ok(withRoe.scoreBreakdown.some(r => r.label.includes('Cold War ROE Violations')));

  // Secondary target names resolve across all 5 theaters without falling back
  for (let reg = 0; reg < 5; reg++) {
    const rm = generateMission(assets, { region: reg, tension: 1, category: 1, enemyQuality: 1, landingMode: 1 });
    assert.ok(rm.secondaryTargetName && rm.secondaryTargetName !== 'OPPORTUNITY TARGET', `region ${reg} fell back`);
  }

  // Ordnance & fuel weight factor increases drag/weight on heavy strike loadout vs clean low-fuel jet
  const heavy = createInitialFlightState(assets, m);
  heavy.bays = [{ weaponId: 6, ammo: 2 }, { weaponId: 6, ammo: 2 }, { weaponId: 17, ammo: 1 }, { weaponId: 6, ammo: 2 }];
  heavy.fuel = heavy.maxFuel;
  const light = createInitialFlightState(assets, m);
  light.bays = [{ weaponId: -1, ammo: 0 }, { weaponId: -1, ammo: 0 }, { weaponId: -1, ammo: 0 }, { weaponId: -1, ammo: 0 }];
  light.fuel = 4000;
  const wfHeavy = computeAircraftWeightFactor(assets, heavy);
  const wfLight = computeAircraftWeightFactor(assets, light);
  assert.ok(wfHeavy.weightFactor > wfLight.weightFactor + 0.15);
  assert.ok(wfHeavy.ordnanceDrag > wfLight.ordnanceDrag);

  // Low-altitude AAA flak fires near hostile runway
  const aaaState = createInitialFlightState(assets, m);
  const rwSite = aaaState.groundTargets.find(t => t.alive && t.isHostile && t.armorClass === 2);
  Object.assign(aaaState, { onGround: false, inFriendlyAirspace: false, x: rwSite.x + 200, y: rwSite.y, z: 90, aaaCooldown: 0 });
  stepCombatAndStealth(assets, aaaState, 0.05, false);
  assert.ok(aaaState.effects.some(fx => fx.kind === 'flak'));
});

test('enemy fighters avoid mountains, dispense defensive chaff, carrier bolter works, and F5-F7 cameras render', async () => {
  const { stepCombatAndStealth } = await import('../src/sim/combatAndStealth.ts');
  const { render3DViewport } = await import('../src/sim/renderer3d.ts');
  const s = airborne({ x: summitX - 2000, y: summitY, z: 1000, inFriendlyAirspace: false });
  s.enemies = [{
    active: true, id: 55, aircraftId: 6, name: 'MiG-29', isFighter: true, hp: 3,
    x: summitX - 200, y: summitY, z: 110, heading: Math.PI / 2, pitch: 0, roll: 0, speed: 35,
    fireCooldown: 10, lockLevel: 0, interceptMode: false, radarRangeBucket: 4, aamRangeBucket: 4,
    patrolThrottle: 28, cornerThrottle: 30, burnerThrottle: 35, irSplitBucket: 2, engineState: 28,
    lastOctEnemy: 0, hasTargetSnapshot: false, targetX: 0, targetY: 0, targetZ: 0,
    targetHeading: 0, targetPitch: 0, targetRoll: 0, cmCooldown: 0,
  }];
  s.projectiles.push({
    id: 99, kind: 'player_missile', weaponName: 'AIM-9M', weaponId: 0,
    x: summitX - 600, y: summitY, z: 110, vx: 300, vy: 0, vz: 0, heading: Math.PI / 2, speed: 300, ttl: 8,
    targetEnemyId: 55, targetGroundSlot: null, isGuided: true, armorHitMask: 0,
    minReleaseAlt: 0, maxReleaseAlt: 4096, releaseAlt: 500, homingType: 'ir',
  });
  for (let i = 0; i < 12; i++) stepCombatAndStealth(assets, s, 0.05, false);
  assert.ok(s.enemies[0].pitch > 0.3, `Expected enemy fighter to pitch up over ridge, got pitch=${s.enemies[0].pitch}`);
  assert.ok(s.enemies[0].z > 125, `Expected enemy fighter to smoothly climb over ridge, got z=${s.enemies[0].z}`);
  assert.ok(s.effects.some(fx => fx.kind === 'flare'), 'Expected bandit to dispense defensive flares against IR missile');

  // Carrier bolter when landing long past arresting wires with power on
  const cvMission = { ...mission, config: { ...mission.config, region: 1, landingMode: 2 } };
  const cvState = createInitialFlightState(assets, cvMission);
  const cv = cvState.theater.runways.find(r => r.is_carrier);
  Object.assign(cvState, {
    onGround: false, gearDown: true, engineRunning: true, engineState: 23,
    x: cv.x, y: (cv.y + Math.round(cv.half_y * 0.6)) & 65535, z: 6.1,
    heading: 0, pitch: 0, roll: 0, airspeed: 16, vz: -12,
  });
  stepFlightPhysics(assets, cvState, {}, 0.05);
  assert.equal(cvState.onGround, false);
  assert.ok(cvState.hudMessage.includes('BOLTER'), `Expected BOLTER, got: ${cvState.hudMessage}`);

  // F5 Chase, F6 Target, F7 Ordnance cameras all render cleanly without errors
  const ctx = new Proxy({ fillStyle: '', strokeStyle: '', lineWidth: 1, globalAlpha: 1 }, {
    get(target, prop) { return prop in target ? target[prop] : () => {}; },
  });
  for (const view of ['chase', 'target', 'weapon']) {
    s.cameraView = view;
    render3DViewport(ctx, assets, s, 320, 200, 'c64');
  }
});

test('multi-pilot roster Hall of Fame, JSON export/import, and UserSettings invertPitch work cleanly', async () => {
  const {
    upsertPilotInRoster, loadPilotRoster, deletePilotFromRoster,
    exportRosterJson, importRosterJson, saveUserSettings, loadUserSettings,
  } = await import('../src/state/types.ts');
  const store = new Map();
  const old = Object.getOwnPropertyDescriptor(globalThis, 'localStorage');
  Object.defineProperty(globalThis, 'localStorage', { configurable: true, value: {
    getItem: k => store.get(k) ?? null,
    setItem: (k, v) => store.set(k, String(v)),
    removeItem: k => store.delete(k),
  } });
  try {
    const { savePilotToStorage, loadPilotFromStorage } = await import('../src/state/types.ts');
    const manualSlot = { ...createDefaultPilot('MANUAL'), totalScore: 99, missionsCompleted: 2 };
    savePilotToStorage(manualSlot);
    const p1 = { ...createDefaultPilot('ALPHA'), totalScore: 120, missionsCompleted: 3 };
    const p2 = { ...createDefaultPilot('BRAVO'), totalScore: 480, missionsCompleted: 8 };
    upsertPilotInRoster(p1);
    upsertPilotInRoster(p2);
    const roster = loadPilotRoster();
    assert.deepEqual(roster.map(p => p.callsign), ['BRAVO', 'ALPHA', 'MANUAL']); // sorted by totalScore desc
    const exported = exportRosterJson();
    // Deleting a pilot that matches MANUAL_SAVE_KEY permanently removes it (no resurrection)
    deletePilotFromRoster('MANUAL');
    assert.equal(loadPilotFromStorage(), null);
    assert.equal(loadPilotRoster().some(p => p.callsign === 'MANUAL'), false);
    // Importing a roster backup must NOT overwrite MANUAL_SAVE_KEY and must clamp invalid fields
    savePilotToStorage(manualSlot);
    deletePilotFromRoster('BRAVO');
    assert.equal(importRosterJson('not-json').ok, false);
    const reimp = importRosterJson(exported);
    assert.equal(reimp.ok, true);
    assert.equal(loadPilotFromStorage()?.callsign, 'MANUAL');
    const clamped = importRosterJson(JSON.stringify([{ callsign: '  clamped  ', rank: 99, status: 9, totalScore: -5 }]));
    assert.equal(clamped.ok, true);
    const cp = clamped.pilots.find(p => p.callsign === 'CLAMPED');
    assert.ok(cp && cp.rank === 6 && cp.status === 2 && cp.totalScore === 0);

    saveUserSettings({ musicVolume: 0.4, sfxVolume: 0.9, invertPitch: true, stickSensitivity: 1.4, touchControls: true });
    const loadedSet = loadUserSettings();
    assert.equal(loadedSet.invertPitch, true);
    assert.equal(loadedSet.stickSensitivity, 1.4);
    assert.equal(loadedSet.touchControls, true);

    // Verify invertPitch flips pitch response in flight physics
    const st = airborne({ pitch: 0, roll: 0, z: 500 });
    stepFlightPhysics(assets, st, { pitchUp: true, invertPitch: true, stickSensitivity: 1.0 }, 0.1);
    assert.ok(st.pitch < 0, 'invertPitch should pitch nose down on pitchUp');
  } finally {
    if (old) Object.defineProperty(globalThis, 'localStorage', old);
    else delete globalThis.localStorage;
  }
});

test('center radar scope rotates blips counter-clockwise when turning right (heading-up)', async () => {
  const { projectToHeadingUp } = await import('../src/sim/cockpit.ts');
  // Target due East (dx=+1000, dy=0) while plane faces East (heading=+PI/2) -> dead ahead (rx=0, ry=+1000)
  const aheadEast = projectToHeadingUp(1000, 0, 0, 0, Math.PI / 2);
  assert.ok(Math.abs(aheadEast.rx) < 1e-6);
  assert.ok(Math.abs(aheadEast.ry - 1000) < 1e-6);
  // Target due North (dx=0, dy=+1000) while plane turns right to heading=+45 deg -> ahead-left (rx<0, ry>0)
  const leftAfterRightTurn = projectToHeadingUp(0, 1000, 0, 0, Math.PI / 4);
  assert.ok(leftAfterRightTurn.rx < -700, `Expected port (-X), got rx=${leftAfterRightTurn.rx}`);
  assert.ok(leftAfterRightTurn.ry > 700, `Expected ahead (+Y), got ry=${leftAfterRightTurn.ry}`);
});

test('C64 bitmap font preserves 1-pixel upper hole of digit 8 at fractional scales', async () => {
  const { drawC64Text } = await import('../src/sim/c64Font.ts');
  for (const scale of [1.0, 1.08, 1.12, 1.2, 1.24, 1.28]) {
    const W = 24, H = 24;
    const grid = Array.from({ length: H }, () => Array(W).fill(0));
    const ctx = {
      fillStyle: '',
      fillRect(x, y, w, h) {
        for (let yy = y; yy < y + h; yy++) {
          for (let xx = x; xx < x + w; xx++) {
            if (yy >= 0 && yy < H && xx >= 0 && xx < W) grid[yy][xx] = 1;
          }
        }
      },
    };
    drawC64Text(ctx, assets.c64Charset, '8', 0, 0, '#ffffff', scale, scale, 'left', 'cockpit');
    // Count distinct horizontal rows that contain an interior empty gap (two lit segments separated by 0)
    let holeBands = 0;
    let inHole = false;
    for (let y = 0; y < H; y++) {
      const row = grid[y].join('');
      const hasHole = /1+0+1+/.test(row);
      if (hasHole && !inHole) holeBands += 1;
      inHole = hasHole;
    }
    assert.equal(holeBands, 2, `Expected 2 separate holes (upper & lower) in '8' at scale=${scale}, got ${holeBands}`);
  }
});

test('linked SAM destruction never crosses into unrelated batteries and LOD 1 mountain has no ridge crossings', async () => {
  const { stepCombatAndStealth } = await import('../src/sim/combatAndStealth.ts');
  const { mountainFanTriangles } = await import('../src/sim/solidScene.ts');
  // Theater 0 (Libya Training): slot 14 has linkedLaunchers=0, slot 15 is launcher; slot 9 has linkedLaunchers=1
  const m0 = { ...mission, config: { ...mission.config, region: 0 } };
  const s0 = createInitialFlightState(assets, m0);
  const slot9Before = s0.groundTargets.find(t => t.slot === 9).linkedLaunchers;
  const slot15 = s0.groundTargets.find(t => t.slot === 15);
  s0.projectiles.push({
    id: 501, kind: 'player_bomb', weaponName: 'MK-82', weaponId: 6,
    x: slot15.x, y: slot15.y, z: 6.2, vx: 0, vy: 0, vz: -30, heading: 0, speed: 30, ttl: 2,
    targetEnemyId: null, targetGroundSlot: 15, isGuided: false, armorHitMask: 0xff,
    minReleaseAlt: 0, maxReleaseAlt: 4096, releaseAlt: 500,
  });
  stepCombatAndStealth(assets, s0, 0.05, false);
  assert.equal(slot15.alive, false);
  assert.equal(s0.groundTargets.find(t => t.slot === 9).linkedLaunchers, slot9Before);

  // Libya $2359 LOD 1 triangulation in solidScene must emit zero crossing triangles
  const m2359 = assets.worldObjectByAddr[1].get('$2359');
  const lod1 = m2359.lods[1];
  const tris = mountainFanTriangles(lod1);
  assert.ok(tris.length >= 6);
  const segCross = (a, b, c, d) => {
    const cross2 = (p, q, r) => (q[0] - p[0]) * (r[1] - p[1]) - (q[1] - p[1]) * (r[0] - p[0]);
    return cross2(a, b, c) * cross2(a, b, d) < 0 && cross2(c, d, a) * cross2(c, d, b) < 0;
  };
  const edgesOf = (t) => [[t[0], t[1]], [t[1], t[2]], [t[2], t[0]]];
  for (let i = 0; i < tris.length; i++) {
    for (let j = i + 1; j < tris.length; j++) {
      for (const [a, b] of edgesOf(tris[i])) {
        for (const [c, d] of edgesOf(tris[j])) {
          if (a === c || a === d || b === c || b === d) continue;
          assert.equal(segCross(lod1.vertices[a], lod1.vertices[b], lod1.vertices[c], lod1.vertices[d]), false);
        }
      }
    }
  }
});

test('Phase 1 C64 parity: crippled bailout plunge, SAM lock-break guidance loss, 2-tier bay/fire damage, glide bombs & is sprites', async () => {
  const { stepCombatAndStealth, fireActiveBayWeapon } = await import('../src/sim/combatAndStealth.ts');
  const { renderCockpit } = await import('../src/sim/cockpit.ts');
  const { triggerEjection } = await import('../src/sim/flightPhysics.ts');
  assert.equal(assets.cockpitSprites.throttle_knob.length, 21);
  assert.equal(assets.cockpitSprites.f19_map_icons.length, 8);
  assert.equal(assets.cockpitSprites.radar_dir_icons.length, 8);

  // 1. Fatal SAM hit at altitude triggers crippledPlunge bailout window instead of instant death
  const s = airborne({ x: 8000, y: 8000, z: 400, hullHp: 10, hitsRemaining: 1, inFriendlyAirspace: false });
  s.projectiles.push({
    id: 701, kind: 'enemy_sam', weaponName: 'SA-6', weaponId: -1,
    x: 8010, y: 8000, z: 400, vx: -100, vy: 0, vz: 0, heading: 0, speed: 100, ttl: 5,
    targetEnemyId: null, targetGroundSlot: null, isGuided: true, armorHitMask: 0xff,
    minReleaseAlt: 0, maxReleaseAlt: 9999, releaseAlt: 6, homingType: 'radar',
  });
  stepCombatAndStealth(assets, s, 0.05, false);
  assert.equal(s.ended, false, 'Fatal hit at altitude should open live bailout window');
  assert.equal(s.crippledPlunge, true);
  assert.equal(s.engineRunning, false);
  assert.ok(s.screenShakeTimer > 0 && s.borderFlashTimer > 0);
  // Pilot can eject during crippled plunge
  triggerEjection(assets, s);
  assert.equal(s.ended, true);

  // 2. Radar SAM immediately loses guidance when launching radar site dies
  const libyaMission = { ...mission, config: { ...mission.config, region: 1, tension: 2, enemyQuality: 2 } };
  const s2 = createInitialFlightState(assets, libyaMission);
  const samSite = s2.groundTargets.find(t => t.slot === 9);
  Object.assign(s2, { onGround: false, hasTakenOff: true, x: samSite.x + 1200, y: samSite.y, z: 400, inFriendlyAirspace: false });
  samSite.alive = false;
  s2.projectiles.push({
    id: 702, kind: 'enemy_sam', weaponName: 'SA-2', weaponId: -1,
    x: samSite.x + 600, y: samSite.y, z: 200, vx: 100, vy: 0, vz: 0, heading: Math.PI / 2, speed: 300, ttl: 10,
    targetEnemyId: null, targetGroundSlot: null, isGuided: true, armorHitMask: 0xff,
    minReleaseAlt: 0, maxReleaseAlt: 9999, releaseAlt: 6, homingType: 'radar', sourceGroundSlot: samSite.slot,
  });
  stepCombatAndStealth(assets, s2, 0.05, false);
  assert.equal(s2.projectiles[0].isGuided, false, 'Radar SAM must go ballistic when launching radar dies');

  // 3. Two-tier BAY DOORS vs FIRE CNTL damage + GBU-12 Paveway glide bomb fires 'bomb' SFX
  const s3 = airborne({
    x: 4000, y: 4000, z: 140, bayDoorsOpen: true, damageBayDoors: true, damageFireCtrl: false,
    lockedTargetKind: 'ground',
  });
  const tgt3 = s3.groundTargets[0];
  tgt3.alive = true;
  tgt3.isHostile = true;
  tgt3.x = 4900;
  tgt3.y = 4000;
  s3.lockedGroundSlot = tgt3.slot;
  s3.bays[0] = { weaponId: 6, ammo: 2 }; // GBU-12 Paveway (guidance bit $02 glide bomb)
  s3.activeBay = 0;
  const firedKinds = [];
  fireActiveBayWeapon(assets, s3, { onWeaponFire: k => firedKinds.push(k) });
  assert.deepEqual(firedKinds, ['bomb'], 'GBU-12 Paveway should fire bomb SFX even with doors jammed OPEN');
  assert.equal(s3.projectiles[0].isGlideBomb, true);
  // Tier 2 FIRE CNTL OUT blocks firing even with bay doors open
  s3.damageFireCtrl = true;
  fireActiveBayWeapon(assets, s3, { onWeaponFire: k => firedKinds.push(k) });
  assert.equal(firedKinds.length, 1, 'FIRE CNTL OUT must block bay firing');

  // Render cockpit with authentic is sprites cleanly
  const ctx = new Proxy({ fillStyle: '', strokeStyle: '', lineWidth: 1, globalAlpha: 1, imageSmoothingEnabled: false }, {
    get(target, prop) { return prop in target ? target[prop] : () => {}; },
  });
  renderCockpit(ctx, { ...assets, images: {} }, { ...s2, rightMfdMode: 'S' }, 640, 400);
});

test('Phase 2 C64 parity: c64_texts, doppler/pulse intel, bestScore reload, Officers Club 5/10 split & press prose', async () => {
  const { generateMission } = await import('../src/state/missionGen.ts');
  const { savePilotToStorage, loadPilotFromStorage } = await import('../src/state/types.ts');
  const { DebriefScreen } = await import('../src/screens/DebriefScreen.ts');

  // 1. Authentic c64_texts.json extracted directly from stealth fighter + st
  assert.ok(assets.c64Texts.boot_page1.some(l => l.includes('TECHNICAL ORDER NO. 135P08')));
  assert.ok(assets.c64Texts.boot_page2.some(l => l.includes('Skunk Works')));
  assert.ok(assets.c64Texts.cr_credits.some(l => l.includes('Jim Synoski')));
  assert.equal(assets.c64Texts.weapon_descriptions.length, 18);
  assert.ok(assets.c64Texts.weapon_descriptions[2].includes('radars'));
  assert.equal(assets.c64Texts.risk_labels.length, 5);
  assert.equal(assets.weapons[17].full_name, '1500 lbs Fuel Tank');

  // 2. North Cape & Central Europe intelligence briefing reports "doppler radars", never "does not have an integrated radar network"
  const nc = generateMission(assets, { region: 3, tension: 2, category: 1, enemyQuality: 2, landingMode: 2 });
  assert.ok(nc.intelSummary.some(l => l.includes('doppler radars')), `Unexpected intel: ${nc.intelSummary.join(' | ')}`);
  assert.ok(!nc.intelSummary.some(l => l.includes('does not have')));

  // 3. Officers' Club exact 5 celebration / 10 routine entries & $CF93 missilesFiredAtPlayer split
  assert.equal(assets.debriefData.officers_club.celebration.length, 5);
  assert.equal(assets.debriefData.officers_club.routine.length, 10);

  // 4. Press debrief includes Rank Abbr, Training REAL mission prefix, and Limited/Conventional War additional ground praise
  const pilot = { ...createDefaultPilot('VIPER'), rank: 2, bestScore: 777 };
  const warMission = generateMission(assets, { region: 1, tension: 2, category: 1, enemyQuality: 1, landingMode: 1 });
  const warEval = evaluateDebriefing(pilot, warMission, {
    outcomeCode: 0, pilotStatus: 0, endReason: '', primaryDestroyed: true, secondaryDestroyed: false,
    returnedReconFilm: 0, groundKills: 2, airKills: 0, friendlyHits: 0, missilesFiredAtPlayer: 3,
    stealthPercent: 95, flightTimeSec: 180, finalX: 0, finalY: 0, finalAltFt: 0,
  });
  const ds = new DebriefScreen(assets, { playBeep() {} }, {}, pilot, warMission, warEval, false, () => {});
  const prose = ds.buildPressNarrative();
  assert.ok(prose.includes('Capt. VIPER'), `Missing rank prefix: ${prose}`);
  assert.ok(prose.includes('USAF command appreciated'), `Missing war additional ground praise: ${prose}`);

  // 5. bestScore survives save/load round-trip in normalizePilot
  const store = new Map();
  const old = Object.getOwnPropertyDescriptor(globalThis, 'localStorage');
  Object.defineProperty(globalThis, 'localStorage', { configurable: true, value: {
    getItem: k => store.get(k) ?? null,
    setItem: (k, v) => store.set(k, String(v)),
    removeItem: k => store.delete(k),
  } });
  try {
    savePilotToStorage(pilot);
    const reloaded = loadPilotFromStorage();
    assert.equal(reloaded?.bestScore, 777);
  } finally {
    if (old) Object.defineProperty(globalThis, 'localStorage', old);
    else delete globalThis.localStorage;
  }
});

test('Phase 3 SID audio parity: $080C boot chime, Song B exit stinger, and 2-pitch RWR + Voice 3 silence callbacks', async () => {
  const { TitleSynth } = await import('../src/audio/titleMusic.ts');
  const { stepCombatAndStealth } = await import('../src/sim/combatAndStealth.ts');
  const score = await asset('ms_sid_frames');

  // 1. Hidden 3rd ms track ($080C boot chime) is captured and produces real SID waveform output
  assert.ok(Array.isArray(score.boot_chime) && score.boot_chime.length >= 77);
  const nonEmptyChime = score.boot_chime.filter(f => f.length > 0).length;
  assert.ok(nonEmptyChime >= 40, `Expected active $080C SID writes, got ${nonEmptyChime}`);
  const chimeBuf = new Float32Array(22050);
  new TitleSynth({ hz: score.hz, frames: score.boot_chime, transition: 0 }, 22050).render(chimeBuf);
  const chimePeak = chimeBuf.reduce((m, v) => Math.max(m, Math.abs(v)), 0);
  assert.ok(chimePeak > 0.05, `Expected audible $080C chime output, peak=${chimePeak}`);

  // 2. Standalone Song B ($0809) capture exists and renders audible fly-off + fanfare
  const songB = score.song_b;
  assert.ok(Array.isArray(songB) && songB.length >= 250);
  const stingerBuf = new Float32Array(22050);
  new TitleSynth({ hz: score.hz, frames: songB, transition: 0 }, 22050).render(stingerBuf);
  const stingerPeak = stingerBuf.reduce((m, v) => Math.max(m, Math.abs(v)), 0);
  assert.ok(stingerPeak > 0.05, `Expected audible Song B stinger, peak=${stingerPeak}`);

  // 3. Two-pitch RWR callbacks (onRadarInRange -> onRadarClear) fire cleanly on entering/leaving radar range
  const libyaMission = { ...mission, config: { ...mission.config, region: 1, tension: 1, enemyQuality: 0 } };
  const s = createInitialFlightState(assets, libyaMission);
  const radar = s.groundTargets.find(t => t.alive && t.isHostile && t.isSamSite && !t.samIsIr);
  Object.assign(s, {
    onGround: false, hasTakenOff: true, inFriendlyAirspace: false,
    x: (radar.x + 5000) & 65535, y: radar.y, z: 60, gearDown: false, bayDoorsOpen: false, targetMode: 'ag',
    rwrToneCooldown: 0,
  });
  const events = [];
  stepCombatAndStealth(assets, s, 0.05, false, {
    onRadarInRange: () => events.push('in_range'),
    onRadarSearch: () => events.push('detected'),
    onRadarClear: () => events.push('clear'),
  });
  assert.ok(events.includes('in_range') || events.includes('detected'), `Expected RWR ping, got ${JSON.stringify(events)}`);
  // Move back to friendly airspace -> triggers onRadarClear (SFX_SILENCE_VOICE3)
  s.inFriendlyAirspace = true;
  stepCombatAndStealth(assets, s, 0.05, false, {
    onRadarClear: () => events.push('clear'),
  });
  assert.ok(events.includes('clear'), `Expected onRadarClear callback, got ${JSON.stringify(events)}`);
});

test('starting airfields & CV America retain near-plane rails and Central Europe w4 runway decodes with exact n_shift=37', async () => {
  const { render3DViewport } = await import('../src/sim/renderer3d.ts');

  // 1. Central Europe (w4) $1FCE RUNWAY & tile 23 offset must match exact in ($4013) n_shift=37 counts
  const t4 = assets.theaters[4];
  const rw4 = assets.worldObjectByAddr[4].get('$1FCE');
  assert.ok(rw4 && rw4.lods[0], 'Central Europe $1FCE RUNWAY missing');
  assert.deepEqual(rw4.lods[0].vertices[1], [0, 256, 0]);
  assert.deepEqual(rw4.lods[0].vertices[6], [0, -256, 0]);
  assert.deepEqual(t4.tiles[23].pass1_objects[1].offset_xyz, [0, -256, 0]);

  // Helper: capture 2D wireframe segments that extend into the lower windshield (y > 180 on 640x264)
  // with non-horizontal slope (the longitudinal catapult / runway rails that cross the near plane).
  const countNearClippedRails = (region, baseId) => {
    const ab = assets.missions.airbases.find(b => b.id === baseId);
    assert.ok(ab, `Airbase ${baseId} not found`);
    const m = {
      ...mission,
      config: { ...mission.config, region },
      takeoffX: ab.x,
      takeoffY: ab.y,
      takeoffHeading: (ab.heading_byte * 2 * Math.PI) / 256,
      takeoffIsCarrier: ab.is_carrier,
    };
    const st = createInitialFlightState(assets, m);
    let lastX = 0, lastY = 0;
    let moved = false;
    let nearRails = 0;
    const ctx = new Proxy({ fillStyle: '', strokeStyle: '', lineWidth: 1, globalAlpha: 1, imageSmoothingEnabled: false }, {
      get(target, prop) {
        if (prop === 'beginPath') return () => { moved = false; };
        if (prop === 'moveTo') return (x, y) => { lastX = x; lastY = y; moved = true; };
        if (prop === 'lineTo') return (x, y) => {
          // Near-plane clipped longitudinal deck/runway rails extend past the bottom of the 264px viewport (y > 240)
          if (moved && Math.max(lastY, y) > 240 && Math.abs(y - lastY) > 40) {
            nearRails++;
          }
          lastX = x;
          lastY = y;
        };
        return prop in target ? target[prop] : () => {};
      },
    });
    render3DViewport(ctx, assets, { ...st, cameraView: 'front' }, 640, 264, 'c64');
    return nearRails;
  };

  // Before the near-plane fix, CV America dropped all 4 forward catapult/deck rails (leaving 0 near-clipped rails)
  // and Gutersloh dropped all 3 longitudinal runway rails (and had 0 runway lines due to w4 n_shift=60 vs 37).
  const cvRails = countNearClippedRails(1, 1);   // CV America (Libya)
  const gutRails = countNearClippedRails(4, 20); // Gutersloh (Central Europe)
  assert.ok(cvRails >= 4, `Expected >=4 near-clipped CV America catapult/deck rails, got ${cvRails}`);
  assert.ok(gutRails >= 3, `Expected >=3 near-clipped Gutersloh runway rails, got ${gutRails}`);
});

test('CV America bow catapult activates, arresting wire stops plane at high throttle, and bay doors jammed open stay open', async () => {
  const { stepFlightPhysics } = await import('../src/sim/flightPhysics.ts');
  const ab = assets.missions.airbases.find(b => b.id === 1); // CV America (x=34832, y=41030 on runways[1] bow deck)
  const cvMission = {
    ...mission,
    config: { ...mission.config, region: 1, landingMode: 2 },
    takeoffX: ab.x,
    takeoffY: ab.y,
    takeoffHeading: 0,
    takeoffIsCarrier: true,
    takeoffRunwayIndex: 1,
  };
  const s = createInitialFlightState(assets, cvMission);
  s.engineRunning = true;
  s.engineState = 35;
  s.damageBayDoors = true;
  s.bayDoorsOpen = true;
  s.bayDoorTimer = 0.2;
  // Advance 0.5s at full afterburner on CV America bow catapult without pulling back on stick
  for (let i = 0; i < 20; i++) {
    stepFlightPhysics(assets, s, { pitchUp: false, pitchDown: false, rollLeft: false, rollRight: false, throttleUp: false, throttleDown: false, fireCannon: false }, 0.05);
  }
  assert.equal(s.hasTakenOff, true, 'CV America bow catapult should auto-launch without driving into ocean');
  assert.equal(s.ended, false, 'CV America catapult launch must not crash');
  assert.equal(s.bayDoorsOpen, true, 'Bay doors jammed OPEN must stay open past bayDoorTimer expiry');

  // Arresting wire must decelerate the jet to a complete stop even if throttle is left at military power
  const sLand = createInitialFlightState(assets, cvMission);
  Object.assign(sLand, {
    hasTakenOff: true,
    onGround: true,
    arrestedOnCarrier: true,
    engineRunning: true,
    engineState: 28,
    airspeed: 5,
    x: 34808,
    y: 40904,
    z: 6,
  });
  for (let i = 0; i < 20 && !sLand.ended; i++) {
    stepFlightPhysics(assets, sLand, { pitchUp: false, pitchDown: false, rollLeft: false, rollRight: false, throttleUp: false, throttleDown: false, fireCannon: false }, 0.05);
  }
  assert.equal(sLand.ended, true, 'Arrested carrier landing must come to a stop and complete sortie');
  assert.equal(sLand.endOutcomeCode, 0);
  assert.match(sLand.endReason, /CARRIER ARRESTED/);
});

test('terrain masking polarity, Durandal/Paveway impact priority, glide bomb & HARM slant range, recon destruction & North Cape mi>=5', async () => {
  const { stepCombatAndStealth, fireActiveBayWeapon } = await import('../src/sim/combatAndStealth.ts');
  const { pointMountainContact } = await import('../src/sim/mountainTerrain.ts');
  const { generateMission } = await import('../src/state/missionGen.ts');

  // 1. Terrain masking (m.asm:$3C5B-$3C80): Libya site slot 14 uses zone 0 (xHi 140..168, yHi 92..148, maxZHi 1)
  const libyaM = { ...mission, config: { ...mission.config, region: 1, tension: 2, enemyQuality: 2 } };
  const sMask = createInitialFlightState(assets, libyaM);
  const site14 = sMask.groundTargets.find(t => t.slot === 14);
  assert.equal(site14.maskZoneIdx, 0, 'Libya slot 14 should read stagingBlock[20+3]=0');
  // Inside zone 0 (xHi = 166 in [140..168), yHi = 124 in [92..148)) at low altitude (z=60 -> zHi=0 < 1) must NOT be terrain-masked!
  Object.assign(sMask, { onGround: false, hasTakenOff: true, inFriendlyAirspace: false, x: 166 * 256, y: site14.y, z: 60 });
  stepCombatAndStealth(assets, sMask, 0.05, false);
  assert.equal(site14.emitting, true, 'Flying directly inside visibility basin must NOT be terrain-masked');
  // Outside zone 0 (xHi = 135 < 140) at zHi=0 < 1 MUST be terrain-masked
  site14.emitting = false;
  Object.assign(sMask, { x: 135 * 256, y: site14.y, z: 60 });
  stepCombatAndStealth(assets, sMask, 0.05, false);
  assert.equal(site14.emitting, false, 'Flying low outside visibility basin must be terrain-masked');

  // 2. Durandal on runway next to earlier-slot TOWER hits RUNWAY instead of aborting on TOWER
  const sRw = createInitialFlightState(assets, libyaM);
  const rwTarget = sRw.groundTargets.find(t => t.alive && t.isHostile && t.name === 'RUNWAY');
  assert.ok(rwTarget, 'Libya should have a hostile RUNWAY target');
  const durandal = assets.weapons[8]; // Durandal
  sRw.projectiles.push({
    id: 901, kind: 'player_bomb', weaponName: durandal.hud_name, weaponId: durandal.id,
    x: rwTarget.x, y: rwTarget.y, z: 6.2, vx: 0, vy: 0, vz: -30, heading: 0, speed: 30, ttl: 2,
    targetEnemyId: null, targetGroundSlot: rwTarget.slot, isGuided: false,
    armorHitMask: durandal.armor_hit_mask_CF6D,
    minReleaseAlt: durandal.min_release_alt_CF5C, maxReleaseAlt: durandal.max_release_alt_CF64, releaseAlt: 60,
  });
  stepCombatAndStealth(assets, sRw, 0.05, false);
  assert.equal(rwTarget.alive, false, 'Durandal must destroy runway instead of being swallowed by earlier-slot tower');

  // 3. Paveway low-alt glide bomb released inside SHOOT! envelope (z=48, dist=950) hits target instead of falling short
  const sGl = airborne({ x: rwTarget.x, y: (rwTarget.y - 950 + 65536) & 65535, z: 48, heading: 0, pitch: 0, inFriendlyAirspace: false });
  const hq = sGl.groundTargets.find(t => t.alive && t.isHostile && (assets.weapons[6].armor_hit_mask_CF6D & (1 << (t.armorClass & 7))) !== 0);
  sGl.x = hq.x;
  sGl.y = (hq.y - 950 + 65536) & 65535;
  sGl.lockedTargetKind = 'ground';
  sGl.lockedGroundSlot = hq.slot;
  sGl.bays[0] = { weaponId: 6, ammo: 2 };
  sGl.activeBay = 0;
  fireActiveBayWeapon(assets, sGl);
  assert.equal(sGl.projectiles.length, 1, 'Paveway should release at z=48, range=950');
  for (let i = 0; i < 200 && hq.alive; i++) stepCombatAndStealth(assets, sGl, 0.05, false);
  assert.equal(hq.alive, false, 'Paveway glide bomb must reach target at 950u from z=48');

  // 4. HARM released at high altitude (z=3800, horizDist=3000) gets sufficient slant-range TTL and destroys emitting radar
  const sHarm = createInitialFlightState(assets, libyaM);
  const rad = sHarm.groundTargets.find(t => t.alive && t.isHostile && t.isSamSite && !t.samIsIr);
  rad.emitting = true;
  Object.assign(sHarm, {
    onGround: false, hasTakenOff: true, inFriendlyAirspace: false,
    x: rad.x, y: (rad.y - 3000 + 65536) & 65535, z: 3800, heading: 0, pitch: 0,
    lockedTargetKind: 'ground', lockedGroundSlot: rad.slot, activeBay: 0,
  });
  sHarm.bays[0] = { weaponId: 2, ammo: 2 };
  fireActiveBayWeapon(assets, sHarm);
  assert.equal(sHarm.projectiles.length, 1, 'HARM should fire at z=3800, horizDist=3000');
  for (let i = 0; i < 400 && rad.alive; i++) {
    rad.emitting = true;
    stepCombatAndStealth(assets, sHarm, 0.05, false);
  }
  assert.equal(rad.alive, false, 'High-altitude HARM must reach emitting radar without TTL expiring mid-air');

  // 5. Recon mission: destroying primaryTargetSlot must NOT set primaryDestroyed=true
  const reconM = { ...libyaM, isRecon: true, primaryTargetSlot: rad.slot };
  const sRec = createInitialFlightState(assets, reconM);
  const recTgt = sRec.groundTargets.find(t => t.slot === reconM.primaryTargetSlot);
  assert.ok(recTgt);
  sRec.projectiles.push({
    id: 902, kind: 'player_bomb', weaponName: 'MK-82', weaponId: 5,
    x: recTgt.x, y: recTgt.y, z: 6.2, vx: 0, vy: 0, vz: -30, heading: 0, speed: 30, ttl: 2,
    targetEnemyId: null, targetGroundSlot: recTgt.slot, isGuided: false, armorHitMask: 0xff,
    minReleaseAlt: 0, maxReleaseAlt: 4096, releaseAlt: 80,
  });
  stepCombatAndStealth(assets, sRec, 0.05, false);
  assert.equal(sRec.primaryDestroyed, false, 'Destroying reconned site on recon mission must not set primaryDestroyed');

  // 6. North Cape mask_bit_index >= 5 must NOT clear bit 7 (TOWER) and must disable destroyed SAM roof
  const ncM = { ...mission, config: { ...mission.config, region: 3 } };
  const sNc = createInitialFlightState(assets, ncM);
  const ncSam = sNc.groundTargets.find(t => t.maskBitIndex >= 5);
  assert.ok(ncSam, 'North Cape should have target with maskBitIndex >= 5');
  const beforeMask = sNc.aliveMask[ncSam.worldRow][ncSam.worldCol];
  sNc.projectiles.push({
    id: 903, kind: 'player_bomb', weaponName: 'MK-82', weaponId: 5,
    x: ncSam.x, y: ncSam.y, z: 6.2, vx: 0, vy: 0, vz: -30, heading: 0, speed: 30, ttl: 2,
    targetEnemyId: null, targetGroundSlot: ncSam.slot, isGuided: false, armorHitMask: 0xff,
    minReleaseAlt: 0, maxReleaseAlt: 4096, releaseAlt: 80,
  });
  stepCombatAndStealth(assets, sNc, 0.05, false);
  assert.equal(sNc.aliveMask[ncSam.worldRow][ncSam.worldCol], beforeMask, 'mi>=5 must not corrupt bit 7 TOWER aliveMask');
  assert.ok(sNc.destroyedExtraPlacements.has(`${ncSam.worldRow},${ncSam.worldCol},${ncSam.maskBitIndex}`));
  // Destroyed roof at ncSam's position should no longer register structure collision
  assert.equal(pointMountainContact(sNc, ncSam.x, ncSam.y, 10, 0, 0, -5, 6, true), null);
});

test('minimap 20x28 projection, mission target names, debriefing spacing/rank & extracted metadata', async () => {
  const { worldToMinimapFrac, minimapFracToWorld } = await import('../src/sim/cockpit.ts');
  const { generateMission } = await import('../src/state/missionGen.ts');
  const { DebriefScreen } = await import('../src/screens/DebriefScreen.ts');
  const { createDefaultPilot } = await import('../src/state/types.ts');

  // 1. Strategic minimap maps col 11, row 25 (Ragusa) to exact 20x28 pixel center (22/80, 9/56) & round-trips
  const { fx, fy } = worldToMinimapFrac(11 * 2048, 25 * 2048);
  assert.ok(Math.abs(fx - 22 / 80) < 1e-6, `Expected fx=22/80, got ${fx}`);
  assert.ok(Math.abs(fy - 9 / 56) < 1e-6, `Expected fy=9/56, got ${fy}`);
  const rt = minimapFracToWorld(fx, fy);
  assert.equal(rt.x, 11 * 2048);
  assert.equal(rt.y, 25 * 2048);

  // 2. Training Mission #3 (region=0, category=2 -> id=3) resolves HQ BUNKER (not TOWER)
  const tr3 = generateMission(assets, { region: 0, category: 2, tension: 1, enemyQuality: 1, landingMode: 1 });
  assert.equal(tr3.missionId, 3);
  assert.equal(tr3.primaryTargetName, 'HQ BUNKER');

  // 3. Debriefing prose spacing & pre-promotion rank
  const overlay = { innerHTML: '', classList: { add() {}, remove() {} }, querySelector: () => null, querySelectorAll: () => [] };
  const promotedPilot = { ...createDefaultPilot('MAVERICK'), rank: 1 }; // already mutated to 1st Lt.
  const warMission = generateMission(assets, { region: 1, tension: 2, enemyQuality: 1, landingMode: 1 }, 19);
  const evalPromo = {
    missionSuccess: true, missionScore: 150, awardedMedal: -1, promoted: true, newRank: 1,
    outcomeScreen: null, pressScreen: 'gd', clubVariant: 1, scoreBreakdown: [],
    report: {
      outcomeCode: 0, pilotStatus: 0, reason: 'SAFE', primaryDestroyed: true, secondaryDestroyed: false,
      airKills: 0, groundKills: 2, friendlyHits: 0, stealthPercent: 95, returnedReconFilm: 0,
      damageTaken: 0, roeViolations: 0, missilesFiredAtPlayer: 0, elapsedSec: 120,
    },
  };
  const ds = new DebriefScreen(assets, { playBeep() {} }, overlay, promotedPilot, warMission, evalPromo, false, () => {});
  const prose = ds.buildPressNarrative();
  assert.ok(prose.startsWith('2nd Lt. MAVERICK '), `Expected pre-promotion rank in narrative, got: ${prose}`);
  assert.ok(prose.includes('hit the 2 additional ground targets.'), `Expected clean spaces in war prose, got: ${prose}`);

  // 4. Extracted theaters.json target_types names & enemies.json aircraft labels are populated and accurate
  assert.equal(assets.theaters[1].target_types[3].name, 'RUNWAY');
  assert.equal(assets.theaters[1].target_types[5].name, 'TOWER');
  assert.equal(assets.theaters[1].target_types[12].name, 'HQ BUNKER');
  assert.equal(assets.enemies.aircraft_stats_4392[11].label_hint, 'Su-27 Flanker');
  assert.equal(assets.enemies.aircraft_stats_4392[13].label_hint, 'F-4E Phantom II');
});

test('RWR threat strobe ignores passive IR SAMs, persists during lock decay, prioritizes locked radars & tracks inbound missiles', async () => {
  const { stepCombatAndStealth } = await import('../src/sim/combatAndStealth.ts');
  const libyaM = { ...mission, config: { ...mission.config, region: 1, tension: 2, enemyQuality: 2 } };
  const s = createInitialFlightState(assets, libyaM);
  // Isolate two synthetic ground sites: a closer passive IR SAM (East) and a locked radar SAM (North)
  for (const gt of s.groundTargets) gt.alive = false;
  const irSite = s.groundTargets[0];
  const radSite = s.groundTargets[1];
  Object.assign(irSite, {
    alive: true, isHostile: true, isSamSite: true, samIsIr: true, samType: 1, maskZoneIdx: -1,
    x: 11000, y: 10000, radarMaxRange: 6000, samMaxRange: 4000, samMaxAlt: 2000, lockLevel: 70, radarGain: 10,
  });
  Object.assign(radSite, {
    alive: true, isHostile: true, isSamSite: true, samIsIr: false, samType: 2, maskZoneIdx: -1,
    x: 10000, y: 12500, radarMaxRange: 6000, samMaxRange: 4000, samMaxAlt: 2000, lockLevel: 70, radarGain: 10,
  });
  Object.assign(s, {
    onGround: false, hasTakenOff: true, inFriendlyAirspace: false,
    x: 10000, y: 10000, z: 200, heading: 0, stealthBars: 1,
  });

  // Even if signal < threshold (lock decaying from 70), RWR must stay locked on radSite (North, bearing ~0), NOT irSite (East)!
  stepCombatAndStealth(assets, s, 0.05, false);
  assert.equal(s.rwrAlertLevel, 2, 'Active decaying radar lock must not flicker RWR alert to 0');
  assert.ok(s.rwrThreatBearing !== null && (s.rwrThreatBearing < 0.05 || s.rwrThreatBearing > Math.PI * 2 - 0.05),
    `Expected RWR strobe North (0 rad) toward radar site, got ${s.rwrThreatBearing}`);

  // When only passive IR SAM is alive, RWR must NOT trigger a yellow radar strobe
  radSite.alive = false;
  stepCombatAndStealth(assets, s, 0.05, false);
  assert.equal(s.rwrAlertLevel, 0, 'Passive IR SAM must not raise RWR alert without launch');
  assert.equal(s.rwrThreatBearing, null);

  // Inbound enemy SAM directly West (-X) must keep red RWR strobe pointing West (3*PI/2) even with no ground radar tracking
  s.projectiles.push({
    id: 950, kind: 'enemy_sam', weaponName: 'SA-6', weaponId: -1,
    x: 9200, y: 10000, z: 200, vx: 100, vy: 0, vz: 0, heading: Math.PI / 2, speed: 100, ttl: 5,
    targetEnemyId: null, targetGroundSlot: null, isGuided: true, armorHitMask: 0xff,
    minReleaseAlt: 0, maxReleaseAlt: 9999, releaseAlt: 6, homingType: 'radar',
  });
  stepCombatAndStealth(assets, s, 0.05, false);
  assert.equal(s.rwrAlertLevel, 3);
  assert.ok(s.rwrThreatBearing !== null && Math.abs(s.rwrThreatBearing - Math.PI * 1.5) < 0.05,
    `Expected red RWR strobe West (4.71 rad) toward inbound SAM, got ${s.rwrThreatBearing}`);
});
