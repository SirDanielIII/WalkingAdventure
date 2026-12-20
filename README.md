# Walking Adventure

I made this scrappy *Trap Adventure 2* clone for my Grade 10 Introduction to Computer Science final project (ICS2O1-01, 2019–2020). The goal sounds easy enough. Walk to the right, jump across a few blocks, and get through three levels. Even the Play Game button is in on the joke.

When I wrote the proposal, I had six days left and one big question about the traps. How do you give a moving block a hitbox you can actually land on while it swings around another block? The rotating collisions made it into the game. Level 4 didn't.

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

## Run the original game (v1.01)

1. Open **Processing 3.5.4** in Java mode.
2. Go to **Sketch → Import Library → Add Library…** and install **Minim** for audio.
3. Keep all the `.pde` tabs and the `data` folder together in a folder named `WalkingAdventure`. Open `WalkingAdventure.pde` and press **Run**.

The game opens in a 1600 × 900 window and uses Processing's P2D renderer.

Programmed by Daniel Zhuo (Sir Daniel III). The soundtrack includes 8 Bit Universe covers of *The Avengers*, *All Star*, *Bitch Lasagna*, and *Mine All Day*.
