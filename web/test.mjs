// Exercise the compiled game with deterministic input and inspect its draw calls.
// Run with Node after building. No browser or development server required.
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import createGame from "./dist/game.mjs";
import names from "./dist/images.js";

const wasm = new WebAssembly.Module(readFileSync(new URL("./dist/game.wasm", import.meta.url)));
const images = names.map(name => {
  const png = readFileSync(new URL("./dist/data/" + name, import.meta.url));
  return { name, naturalWidth: png.readUInt32BE(16), naturalHeight: png.readUInt32BE(20) };
});

async function run(lives) {
  const game = await createGame({
    instantiateWasm(imports, done) { done(new WebAssembly.Instance(wasm, imports), wasm); },
  });
  let sprites, labels;
  let transform;
  const silent = { pause() {}, rewind() {}, play() {} };
  game.host = {
    images, imageId: name => names.indexOf(name),
    audio: { sounds: [silent], add: () => 0 },
    font: { draw: (_, text) => labels.push(text) },
    ctx: {
      clearRect() {}, strokeRect() {}, fillRect() {}, save() {}, restore() {},
      translate(e, f) { transform = { e, f }; },
      rotate(angle) {
        const a = Math.cos(angle), b = Math.sin(angle);
        Object.assign(transform, { a, b, c: -b, d: a });
      },
      getTransform() { return transform; },
      drawImage: img => sprites.push(img.name),
    },
  };
  game._initGame();
  function frame(x = -1, y = -1) {
    labels = [];
    sprites = [];
    game._frame(x, y, x >= 0);
  }
  function advance(count, ...keys) {
    for (const key of keys) game._inputKey(key, 1);
    for (let i = 0; i < count; i++) frame();
    for (const key of keys) game._inputKey(key, 0);
  }
  frame();
  assert(labels.includes("Play Game"));
  frame(1380, 380);
  frame();
  assert(!labels.includes("Play Game"));
  advance(115, 65); // walk left on the title
  advance(190);
  assert(sprites.includes("Level 0.png"));
  frame(lives === 1 ? 1300 : 900, 200);
  advance(130);
  assert.equal(sprites.filter(n => n === "Life.png").length, lives);
  advance(165, 68);
  assert(sprites.includes("Level 1.png"));
  advance(1, 80);
  assert(labels.includes("Paused"));
  assert(!labels.some(label => /quit/i.test(label)));
  frame(800, 600); // former Quit hitbox
  frame();
  assert(labels.includes("Paused"));
  frame(800, 500);
  frame();
  assert(sprites.includes("SettingsA.png"));
  assert(labels.includes("VERSION 1.01 FULL RELEASE"));
  frame(775, 440);
  frame();
  assert(sprites.includes("SettingsB.png"));
  frame(50, 50);
  frame(800, 400);
  frame();
  assert(!labels.includes("Paused"));
  advance(80, 39); // walk into the first pit
  advance(90);
  if (lives === 1) {
    assert(labels.includes("You Died HA"));
    frame(800, 725);
    frame();
    assert(labels.includes("Play Game"));
  } else {
    assert.equal(sprites.filter(n => n === "Life.png").length, lives - 1);
    // Replay a successful run from the first checkpoint, in 60 Hz frames.
    const right = 39, jump = 38, crouch = 40;
    advance(42, right);
    for (const [moving, still] of [[29, 5], [14, 21], [29, 5], [38, 36]]) {
      advance(moving, right, jump);
      advance(still);
    }
    assert(sprites.includes("Level 2.png"));
    advance(24, right);
    advance(32, right, jump);
    advance(2);
    advance(20, right, jump);
    advance(48); // wait for the block to rotate
    advance(14, right);
    advance(40, right, jump);
    advance(57);
    advance(34, jump);
    advance(28, right);
    advance(10);
    assert(sprites.includes("Level 3.png"));
    advance(72, right);
    advance(115, crouch);
    advance(65, right);
    advance(96, crouch);
    advance(30, right, jump);
    advance(5);
    assert(labels.includes("GGs You Won!"));
    assert(labels.includes("Lives Remaining = 19"));
  }
  console.log("Passed with " + lives + " starting lives");
}
await run(20);
await run(1);
