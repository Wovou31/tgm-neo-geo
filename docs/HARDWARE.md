# Cartridge and runtime

[Project home](../README.md) · [Build guide](BUILD.md) · [Frame measurements](frame-budget.csv)

## Processors and storage

| Chip | Size in RC2 | Role | Public source |
| --- | ---: | --- | --- |
| P1 | 8 MiB | 68000 program, fixed and banked regions, game tables | [Core](../src/m68k/core) and [modules](../src/m68k/modules) |
| M1 | 128 KiB | Z80 driver and sound descriptors | [Driver](../src/z80/driver.z80) |
| S1 | 128 KiB | Fixed layer | External data |
| C1 and C2 | 32 MiB each | Sprites and backgrounds | External data |
| V1 | 16 MiB | Sample banks | External data |

The P1 file stores each 68000 word with its bytes reversed relative to the CPU view. The build tool converts those words before comparing executable ranges. The Z80 byte stream is compared directly.

## Finding a routine

Start in [game.s](../src/m68k/core/game.s). The `begin` label initializes the cartridge. The game loop reads the panels, updates players and dispatches rendering. `vblank` handles vertical blanking. `logic`, `irs` and `gravity_local` are entry points for the piece state machine, initial rotation and gravity.

The program maps different parts of P1 into the same CPU window. A CPU address alone is insufficient to identify the bytes in the file. For example, the grade animation starts at CPU address `0x2dc000` and P1 offset `0x3dc000`. The exchange item handler starts at CPU address `0x2df424` and P1 offset `0x5df424`. The [manifest](../src/layout.json) records both numbers.

| Feature | Start reading here |
| --- | --- |
| Player challenge and field state | [versus.s](../src/m68k/core/versus.s) and [round.s](../src/m68k/modules/round.s) |
| Item dispatch | [effects.s](../src/m68k/core/effects.s) and [charges.s](../src/m68k/modules/charges.s) |
| SPIN and PRESS | [projection.s](../src/m68k/core/projection.s) and [projection_end.s](../src/m68k/core/projection_end.s) |
| X-RAY | [xray.s](../src/m68k/core/xray.s) and [xray_rows.s](../src/m68k/modules/xray_rows.s) |
| Grade and all-clear effects | [grade.s](../src/m68k/modules/grade.s) and [bravo.s](../src/m68k/modules/bravo.s) |
| Title, demo and ending | [attract.s](../src/m68k/modules/attract.s) and [ending.s](../src/m68k/modules/ending.s) |
| BIOS and operator settings | [cabinet.s](../src/m68k/core/cabinet.s), [system.s](../src/m68k/core/system.s) and [options.s](../src/m68k/core/options.s) |
| AES menu and pause | [console.s](../src/m68k/core/console.s) and [driver.z80](../src/z80/driver.z80) |

## What changes on Neo Geo?

The original capture is 320 × 240 pixels. The Neo Geo output is 320 × 224 pixels. Compare field positions inside the wells when inspecting a frame. The viewer can align the two pictures and display them side by side or behind a movable divider.

MVS play relies on the cabinet BIOS for coin handling. The input-driven smoke test reads the BIOS balance at `0xd00034` and the cartridge player mask at `0x100129`. A mask of 1 means P1 is playing, while 3 means both players are active. AES mode has its own menu and pause state.

The 68000 sends sound commands through [sound.s](../src/m68k/modules/sound.s). The Z80 queues them, drives the YM2610 and assigns ADPCM-A channels 0 and 1 to stereo playback. The other four A channels handle effects. On AES, `pause_aes` and `resume_aes` manage playback state. Sound descriptors and samples remain outside this tree.

## Reading the load figures

A frame has a budget of 202,752 emulated 68000 cycles. The [CSV](frame-budget.csv) provides separate MV-1 and MV-6F peaks and the number of frames in each test. The percentage uses the higher of the two peaks divided by that budget. These measurements describe the emulated processor. Host CPU use depends on the emulator, operating system and machine.
