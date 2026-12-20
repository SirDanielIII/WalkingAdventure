import createGame from "./game.mjs";
import names from "./images.js";
import { loadFont } from "./font.js";
import { AudioBank } from "./audio.js";

const canvas = document.querySelector("canvas");
const status = document.querySelector("#status");

async function loadImage(name) {
  const image = new Image();
  image.src = "data/" + name;
  await image.decode();
  return image;
}

async function start() {
  const audio = new AudioBank();
  const ctx = canvas.getContext("2d");
  ctx.imageSmoothingEnabled = false;
  const [game, images, font] = await Promise.all([
    createGame(),
    Promise.all(names.map(loadImage)),
    loadFont("data/Minecraftia-100.vlw"),
  ]);
  game.host = { ctx, images, imageId: name => names.indexOf(name), font, audio };
  game._initGame();
  status.remove();

  let x = -1, y = -1, click = false;
  function point(event) {
    const box = canvas.getBoundingClientRect();
    x = Math.floor((event.clientX - box.left) * canvas.width / box.width);
    y = Math.floor((event.clientY - box.top) * canvas.height / box.height);
  }
  canvas.addEventListener("pointermove", point);
  canvas.addEventListener("pointerdown", event => {
    if (event.button !== 0) return;
    canvas.focus({ preventScroll: true });
    audio.unlock();
    point(event);
    click = true;
  });
  canvas.addEventListener("pointerleave", () => { if (!click) x = y = -1; });

  const controls = { KeyA: 65, KeyD: 68, KeyW: 87, KeyS: 83, KeyP: 80,
    ArrowLeft: 37, ArrowUp: 38, ArrowRight: 39, ArrowDown: 40 };
  const held = new Set();
  const taps = new Set();
  window.addEventListener("keydown", event => {
    const key = controls[event.code];
    if (!key || event.ctrlKey || event.metaKey || event.altKey) return;
    event.preventDefault();
    if (event.repeat) return;
    audio.unlock();
    held.add(key);
    taps.add(key);
    game._inputKey(key, 1);
  });
  window.addEventListener("keyup", event => {
    const key = controls[event.code];
    held.delete(key);
    if (key && !taps.has(key)) game._inputKey(key, 0);
  });
  window.addEventListener("blur", () => {
    for (const key of Object.values(controls)) game._inputKey(key, 0);
    held.clear();
    taps.clear();
    click = false;
  });

  // Fixed simulation steps preserve jump distances and trap timing on fast displays.
  const step = 1000 / 60;
  let last = performance.now(), elapsed = step;
  function tick(now) {
    elapsed += Math.min(100, now - last);
    last = now;
    while (elapsed >= step) {
      game._frame(x, y, click);
      click = false;
      for (const key of taps) if (!held.has(key)) game._inputKey(key, 0);
      taps.clear();
      elapsed -= step;
    }
    requestAnimationFrame(tick);
  }
  tick(last);
}

start().catch(error => {
  status.textContent = "Could not load Walking Adventure. Check the game files and reload.";
  console.error(error);
});
