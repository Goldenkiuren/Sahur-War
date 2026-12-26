# Sahur War

*[Leia em português](README.pt-BR.md)*

[![GML](https://img.shields.io/badge/language-GML-71B417)](scripts/scAttack/scAttack.gml)
[![GameMaker](https://img.shields.io/badge/engine-GameMaker-000000?logo=gamemaker&logoColor=white)](https://gamemaker.io/)
[![Windows | Linux](https://img.shields.io/badge/platform-Windows%20%7C%20Linux-0078D6)](#getting-started)

**Sahur War is a 2D arena platformer starring forty characters from the "Italian brainrot"
meme.** Skeletons, bats and reapers pour out of portals while you hunt for gems. Every gem is a
point and turns you into a different random character with its own attack, from Tung Tung Tung
Sahur's bat to Bombardiro Crocodilo's bombs. Touch an enemy or fall in the lava and the run is
over. The game is in English, and the menu switches it to Portuguese.

Made in GameMaker in 2025 by Augusto Mattei Grohmann and [João Gabriel Pereira](https://github.com/jGp34),
and presented at Portas Abertas 2025.

![Map 7: a missile flies at the skeletons while bats circle and a ghoul walks the top platform](docs/screenshot.png)

## How to play

### Controls

| Key | Action |
|---|---|
| `A` `D` / `←` `→` | Move |
| `Space` / `↑` | Jump |
| Left click / `Z` | Attack |
| `Esc` | Back to the menu |
| `F11` | Fullscreen |
| `Space`, on the game over screen | Play the same map again |

The menu is used with the mouse: click a map to play it, or the language line to switch between
English and Portuguese.

### The arena

| You see | It is |
|---|---|
| Gem | A point. Touch it to change into a random different character, and a new gem appears somewhere else. |
| Skeleton | Walks along the platforms and turns around at walls. |
| Bat | Flies around the map, bouncing off walls. A stunned bat drops to the ground until the stun wears off, and a frozen one stays there. |
| Reaper | A bigger, slower skeleton. |
| Portal | Where enemies come from: green portals send any kind, red ones only walkers, blue ones only bats. They start at one enemy every 4 seconds and speed up to one a second. |
| Lava | Kills you. It also kills enemies that fall in, but each of those comes back *enraged*: red and twice as fast. |

Each character attacks in its own way, with its own cooldown. Most attacks destroy the enemies
they hit, but some stun them, freeze them (a second hit shatters them), poison them, slow them,
make them dance in place or charm them, so they turn on the other enemies. There are bombs,
orbiting orbs, a dash, a beam that runs to the nearest wall and a shot that teleports you to
whatever it hits.

The counter at the top left is this run's gems. *All-Time Best*, at the top right, is shared by
every map and kept between sessions.

### Debug keys

Two testing tools stayed in the game:

| Key | Action |
|---|---|
| `Enter` / `Backspace` | Change to the next or previous character |
| `1` | Gems change your character (the normal game) |
| `2` | Gems give you a fresh copy of the same character |

## How it works

```mermaid
flowchart LR
    A[Menu] -- "click a map" --> B[Map]
    B -- "touch a gem" --> C[New random character]
    C --> B
    B -- "enemy or lava" --> D[Game over]
    D -- "Space" --> B
    B -- "Esc" --> A
```

The game is built from GameMaker objects. Every character is a child of `oPlayer`, which
handles walking, jumping and gravity with the functions in [scPlayer](scripts/scPlayer/scPlayer.gml).
Each child adds its own cooldown and calls its attack from [scAttack](scripts/scAttack/scAttack.gml),
and each attack is an object of its own that moves, collides and cleans up after itself.
Enemies work the same way: `oEnemy` holds the status effects (stun, freeze, poison, charm,
dance, slow), and the skeleton, bat and reaper each fill in their own movement.

Changing character means creating the new character where the old one stood, copying its
facing and pushing it out of any wall it lands in, then destroying the old one. This happens in
`oPlayer`'s collision with the gem. `oGameController` counts the gems and saves a new best
score, and [scSettings](scripts/scSettings/scSettings.gml) keeps the best score and the language in
`settings.ini`, in GameMaker's save folder for the game (on Linux, `~/.config/Sahur_War/`).

**Adding a character** takes three steps: make a child of `oPlayer` whose Step event calls a
new attack function, write that function in `scAttack`, and add the object to
`global.character_list` in `oGameController`'s Create event.

## Getting started

### Requirements

**[GameMaker](https://gamemaker.io/)**, which is free for non-commercial use and runs on
Windows, macOS and Ubuntu. The game was made with GameMaker 2024.13 and also builds with
GameMaker LTS 2026.1. A newer GameMaker upgrades the project files when it opens them.

### Run

Open `Sahur War.yyp` in GameMaker and press **Run** (`F5`). To get a standalone copy of the
game, use **Build → Create Executable**.

Building for Ubuntu needs some extra packages and tools, which GameMaker lists in its
[Ubuntu setup guide](https://github.com/YoYoGames/GameMaker-Bugs/wiki/Ubuntu-GMS2).

## Project layout

```
Sahur War.yyp   the GameMaker project
objects/        the characters and their attacks, the enemies, portals, gem, lava, menu and game controller
scripts/        shared code: movement, attacks, enemies, game over, settings and translation, debug keys
rooms/          the menu, the nine maps and the game over screen
sprites/        characters, attacks, enemies and map art
sounds/         music, character voice lines and sound effects
fonts/          the HUD font
options/        export settings for each platform
docs/           the screenshot above
```

## Limitations

- **The game over picture stays in English.** Its text is painted into the image, so the
  Portuguese option translates everything else.
- **The Portuguese text has no accents.** The game's fonts only include basic Latin letters,
  so accented letters are written plain, as in *Idioma: Portugues*.
- **The maps are slightly stretched.** The camera shows a 1344×832 area in a 1366×768 window.
- **Ten more characters were started but left out.** Zibralini, Brother, Rhino, Esok,
  Graipussi, Lololo, Ganganzeli, Orcalero, Eco and Salamino are in the project but not in the
  list of characters you can become.

## License

The code is released under the [MIT License](LICENSE). Most of the art, music and sound effects
are not ours: they come from other authors and are not covered by it. The characters and their
voice lines come from the "Italian brainrot" internet meme.
