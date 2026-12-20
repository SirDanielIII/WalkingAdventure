# Walking Adventure

I made this scrappy *Trap Adventure 2* clone for my Grade 10 Introduction to Computer Science final project (ICS2O1-01, 2019–2020). I finished the original Processing game on **February 2, 2020**.

The goal sounds easy enough. Walk to the right, jump across a few blocks, and get through three levels. Even the Play Game button is in on the joke.

When I wrote the proposal, I had six days left and one big question about the traps. How do you give a moving block a hitbox you can actually land on while it swings around another block? The rotating collisions made it into the game. Level 4 didn't.

## Download v1.02

- [Processing project](https://github.com/SirDanielIII/WalkingAdventure/releases/download/1.02/WalkingAdventure-v1.02.zip) — extract the `WalkingAdventure` folder and open `WalkingAdventure.pde` in Processing 3.5.4 with Minim installed.
- [Web embed](https://github.com/SirDanielIII/WalkingAdventure/releases/download/1.02/WalkingAdventure-v1.02-web.zip) — extract the uncompressed files directly into your website's game directory. The archive includes `index.html` at its root.

The [original v1.01 release](https://github.com/SirDanielIII/WalkingAdventure/releases/tag/1.01) is still available. Version 1.02 slows the walking animation, levels the falling spike in Level 2, and fixes the ball's return path and collision checks in Level 3.

## How to play

Use the mouse for menus. Pick **Normal** for 20 lives or **Last Chance** for one. The timer starts when you enter the first level. You can change the music and switch to arrow keys in **Settings**.

| Action | Default | Arrow keys |
| --- | --- | --- |
| Walk left or right | A / D | ← / → |
| Jump | W | ↑ |
| Crouch | S | ↓ |
| Pause | P | P |

<details>
<summary>Stuck on the title screen?</summary>

You're already playing. Walk all the way to the left and let the wall do the rest. Click a mode, then head right.

</details>

## Embed the game on a website

The browser version runs the sketch's game logic in WebAssembly. It keeps the 1600 × 900 playfield and scales it to the iframe. Click inside the game to focus the keyboard and enable sound. The web pause menu has **Return To Game** and **Settings**. You can still return to the title after a win or loss.

Extract the web ZIP into `/games/walking-adventure/` on your site, or copy the contents of `web/dist/` there after building locally. Keep the filenames and the `data/` directory intact. Serve `.wasm` as `application/wasm` and `.mjs` and `.js` as JavaScript.

```html
<iframe
  title="Walking Adventure"
  src="/games/walking-adventure/"
  allow="autoplay"
  style="display:block;width:100%;aspect-ratio:16/9;border:0">
</iframe>
```

### Build and preview

Download and extract the [source code for tag 1.02](https://github.com/SirDanielIII/WalkingAdventure/archive/refs/tags/1.02.zip) to get the web build scripts. Use Python 3 and the activated Emscripten SDK. The builder uses `EMSDK` or defaults to `C:\Tools\emsdk`. From the extracted project folder, run

```powershell
python web/build.py
python -m http.server 8735 --bind 127.0.0.1 --directory web
```

Open the [iframe preview](http://127.0.0.1:8735/preview.html) or [standalone game](http://127.0.0.1:8735/dist/) over HTTP. The build creates a temporary C++ version of the Processing tabs in `web/.build/`, compiles it with `em++`, and copies the original assets unchanged. It produces no compressed bundles or archives.

With Node.js installed, run `node web/test.mjs` after building to replay both modes and check the pause menu, game over, and a complete three-level win.

## Run the Processing game (v1.02)

Use the Processing project ZIP above or the sketch on `master`.

1. Open **Processing 3.5.4** in Java mode.
2. Go to **Sketch → Import Library → Add Library…** and install **Minim** for audio.
3. Keep all the `.pde` tabs and the `data` folder together in a folder named `WalkingAdventure`. Open `WalkingAdventure.pde` and press **Run**.

The game opens in a 1600 × 900 window and uses Processing's P2D renderer.

Programmed by Daniel Zhuo (Sir Daniel III). The soundtrack includes 8 Bit Universe covers of *The Avengers*, *All Star*, *Bitch Lasagna*, and *Mine All Day*.
