# 8086 Games

Small DOS games written in **8086 assembly**. Galaxian is a variant of Pong: it keeps the continuous movement, the bouncing at the edges and the collision detection, but turns them into a space shooter.

| File | Description |
|------|-------------|
| `galaxian.asm` | **Final project**: Galaxian, built from `pong.asm` |
| `pong.asm` | The Pong game it is based on |

![Gameplay](screenshots/gameplay.png)

## Tools used

| Tool | Purpose |
|------|---------|
| [Notepad++](https://notepad-plus-plus.org/) | Writing the assembly code |
| [DOSBox 0.74-3](https://www.dosbox.com/) | Running DOS on a modern PC |
| MASM 5.00 + LINK | Assembling and linking |

> MASM and LINK are Microsoft tools and are **not** included in this repo. Place them in the same folder as the `.asm` files.

## How to assemble and run

1. Put `galaxian.asm`, `MASM.EXE` and `LINK.EXE` in one folder.
2. Open DOSBox and type the following, replacing the path with your own folder:

```
mount c C:\path\to\your\folder
c:
mixer spkr 500
masm /a galaxian.asm;
link galaxian;
galaxian
```

To run the Pong, replace `galaxian` with `pong`.

**Emulator settings**

- **CPU speed:** 3000 cycles (`Ctrl+F11` slower, `Ctrl+F12` faster, or `cycles=3000` in the DOSBox config file).
- **Sound volume:** `mixer spkr 500` raises the PC Speaker volume, which is very low by default in DOSBox. The program can only turn the speaker on and off; the volume is set by DOSBox.

## Controls

| Where | Key | Action |
|-------|-----|--------|
| Main menu | `S` | Start game |
| Main menu | `E` | Exit to DOS |
| Game | `A` / `D` or arrows | Move left / right |
| Game | `Space` | Fire |
| Game | `P` | Pause |
| Pause | `P` / `E` | Continue / back to main menu |
| Game over | `R` | Play again |
| Game over | `E` | Back to main menu |

## Modifications implemented (from Pong)

- **CGA graphics:** video mode `04h` (320×200, 4 colors, palette 1: cyan, magenta, white) instead of mode `13h`.
- **Player ship** at the bottom that moves left/right (the left paddle turned sideways) and **fires upward** (the ball turned into a bullet).
- **Two rows of 6 enemies** that move laterally, **bounce at the edges** (like the ball, with `NEG`) and move down 8 pixels on each bounce.
- **Collision detection** (AABB, 4 comparisons) between the bullet and each enemy, and between the enemy bullet and the ship.
- **Enemy fire:** one alive enemy at a time shoots a bullet downward.
- **Score:** shown as a 4-digit counter (`SCORE: 0000`).
- **Waves:** when all enemies are destroyed they come back faster (`WAVE: n`).
- **Game over** when an enemy reaches the bottom or the player runs out of lives.
- **PC Speaker sound effects:** shoot, enemy destroyed, formation bounce, life lost, wave cleared and game over.
- **Title/menu screen** and **game over screen with the final score**.

### Extra features

- **Pause menu:** `P` pauses the game; `P` continues and `E` goes back to the main menu.
- **Points by row:** top row enemies (magenta) are worth 20 points, bottom row (cyan) 10 points.
- **Bounce sound** when the enemy formation hits an edge.
- **Last enemies move faster:** the formation speeds up when only 3 enemies are left, and again with 1 left.
- **Enemy bullet speeds up** on every new wave.
- **3 lives:** when hit, the ship returns to the center and **blinks for about 2 seconds**, during which it can't be hit (`LIVES: n` on screen).
- **Session high score:** shown in the main menu and on the game over screen, with a `NEW HIGH SCORE!` message when beaten. It is kept in memory and resets when the program exits.

| Main menu | Game over |
|-----------|-----------|
| ![Main menu](screenshots/main_menu.png) | ![Game over](screenshots/game_over.png) |

### Reused from Pong

Pixel drawing (`INT 10h`, `0Ch`), keyboard input (`INT 16h`), timing with the system clock (`INT 21h`, `2Ch`), AABB collisions, text display (`INT 21h`, `09h`), number to ASCII (`+30h`), and game states (main menu, playing, game over).

## Pong (`pong.asm`)

Two paddles, single player vs AI (`S`) or two players (`M`). Left paddle `W`/`S`, right paddle `O`/`L`. First to 5 points wins.

| Main menu | Gameplay |
|-----------|----------|
| ![Pong main menu](screenshots/pong_menu.png) | ![Pong gameplay](screenshots/pong_gameplay.png) |
