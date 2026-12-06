# 8086 Games

Small DOS games written in **8086 assembly**, built while following a step-by-step Pong tutorial.

- **Pong**: finished (`pong.asm`)
- **Galaxian**: in progress

## Tools used

| Tool | Purpose |
|------|---------|
| [Notepad++](https://notepad-plus-plus.org/) | Writing the assembly code |
| [DOSBox 0.74-3](https://www.dosbox.com/) | Running DOS on a modern PC |
| MASM 5.00 + LINK | Assembling and linking |

> MASM and LINK are Microsoft tools and are **not** included in this repo. Place them in the same folder as the `.asm` file.

## How to assemble and run

1. Put `pong.asm`, `MASM.EXE` and `LINK.EXE` in one folder.
2. Open DOSBox and set the emulation speed to **3000 cycles**
   (press `Ctrl+F12` to speed up or `Ctrl+F11` to slow down, or set `cycles=3000` in the DOSBox config file).
3. Type the following, replacing the path with your own folder:

```
mount c C:\path\to\your\folder
c:
masm /a pong.asm;
link pong;
pong
```

`masm` creates `pong.obj`, `link` creates `pong.exe`, and `pong` runs the game.

## Controls

| Where | Key | Action |
|-------|-----|--------|
| Main menu | `S` | Single player (vs AI) |
| Main menu | `M` | Two players |
| Main menu | `E` | Exit to DOS |
| Left paddle | `W` / `S` | Up / down |
| Right paddle | `O` / `L` | Up / down |
| Game over | `R` | Restart |
| Game over | `E` | Back to main menu |

First player to reach 5 points wins.

## What it covers

Video mode and pixels (`INT 10h`), keyboard input (`INT 16h`), DOS services (`INT 21h`), collision detection (AABB), score text, game states (menu, playing, game over) and a simple AI paddle.
