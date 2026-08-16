# Minigame Raid

WarioWare-style collection of 6 fast microgames made in Godot 4.7.

- **MASH!** – press SPACE 20 times
- **WAIT!** – wait for green, then press
- **CATCH!** – catch the falling star with your mouse
- **CLICK!** – click the target
- **PICK!** – which number is bigger (arrow keys)
- **REPEAT!** – repeat the arrow sequence

You have 3 lives. The game speeds up after every 3 wins.

## Play

- Open `project.godot` in Godot 4.7 and press F5.
- Or play the web demo: https://shogun269269-sys.github.io/minigame-raid/

## Controls

SPACE / mouse / arrow keys depending on the microgame.
ENTER = start, ESC = back to menu.

## Structure

- `scripts/` – game manager, menu, HUD, persistence
- `minigames/` – one script per microgame (extend `Minigame`)
- `scenes/` – main, menu, game scenes
- `web/` build lives in `docs/` and is hosted via GitHub Pages.