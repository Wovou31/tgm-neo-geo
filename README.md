# Tetris The Grand Master on Neo Geo

**RC2 · MVS and AES · One or two players**  
An independent Neo Geo port by [Wovou](https://www.neo-arcadia.com/societes/wovou/) for [Neo-Arcadia](https://www.neo-arcadia.com/).

[Install the game](docs/INSTALL.md) · [Build the code](docs/BUILD.md) · [Hardware notes](docs/HARDWARE.md) · [Test results](docs/TESTING.md) · [Report a problem](https://github.com/Wovou31/tgm-neo-geo/issues/new/choose)

The aim is to bring the 1998 arcade game to a Neo Geo cartridge. Solo play begins at level 0 and runs to 999. At level 500, pieces reach the stack in a single frame. Hold a rotation button before the next piece appears to start it in a different orientation. In versus play, a second player can join a solo run, use any of 18 items and change the layout of either well.

On **MVS**, the cabinet BIOS handles coins, credits and operator settings. On **AES**, the same program opens a home menu with training, records and a pause that also suspends the music.

## Play

The [project page on Neo-Arcadia](https://www.neo-arcadia.com/jeux/tetris-the-grand-master-neo-geo/#telechargements) hosts the cartridge downloads once the website update goes live. Choose **ZIP** for MAME or MiSTer, or **NEO** as an alternative for MiSTer. Bring your own BIOS. The [side-by-side viewer](https://www.neo-arcadia.com/jeux/tetris-the-grand-master-neo-geo/comparateur/) compares the Japanese Capcom ZN-2 release with the Neo Geo build. The website is in French.

| Control | Action |
| --- | --- |
| Left / right | Move the active piece |
| Down | Accelerate descent and lock at contact |
| A or C | Rotate counterclockwise |
| B | Rotate clockwise |
| D on the MVS title screen | Toggle 20G |
| Start during AES play | Pause or resume with the same controller |

## Explore the source

The [68000 core](src/m68k/core) handles game rules, the two-player state machine and the BIOS interface. The [rendering modules](src/m68k/modules) draw fields, transitions and effects. The [Z80 driver](src/z80/driver.z80) processes sound commands for the YM2610.

Run the following commands with Python 3.9 or later. They work offline with the standard library.

```sh
python3 -B build.py
python3 -B -m unittest discover -s tests -v
```

The build verifies **80,753 bytes of executable sections and inline constants**. With a local RC2 ZIP, `python3 -B build.py --zip /path/to/tgmmvs.zip` compares those sections with the cartridge and verifies all six chip hashes.

This is a source release of the program sections. A complete cartridge also needs graphics, sound data, other generated tables and packaging inputs which are outside this repository. No game ROM, BIOS, audio samples or extracted artwork is included.

## What has been tested?

![Peak 68000 work in four RC2 scenarios. Double PRESS peaks at 89.54 percent of a frame.](docs/frame-budget.svg)

The RC2 audit used MAME 0.289 with MV-1 and MV-6F emulation. The two solo routes, eight versus routes and 41 load tests are documented in [Testing](docs/TESTING.md). The repository includes an [input-driven MAME test](tests/smoke.lua) for the transition from the title screen to solo play and then versus.

Physical MVS, AES, MiSTer and cabinet operation still need hardware confirmation. Reports should include the system, BIOS, settings and steps to reproduce the issue.

## Credits and scope

- **Neo Geo port** by Wovou for Neo-Arcadia.
- **Original game** by Arika, published by Capcom in 1998.
- **Research reference** from [Retro-Meister's TGM decompilation project](https://github.com/retro-meister/tgm-decomp).
- **Emulation and hardware references** from [MAME](https://github.com/mamedev/mame) and the [MiSTer Neo Geo core](https://github.com/MiSTer-devel/NeoGeo_MiSTer).

This is an unofficial fan project. The respective owners retain their rights to the original game, trademarks, art and audio. No open source license has been selected for this repository. Please keep ROMs, BIOS files and extracted assets out of issues and pull requests.
