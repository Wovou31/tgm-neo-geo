# Validation and reproduction

[Project home](../README.md) · [Installation](INSTALL.md) · [Build](BUILD.md)

## Repeatable checks in this repository

Run from the root with Python 3.9 or later.

```sh
python3 -B -m unittest discover -s tests -v
python3 -B build.py
```

These checks run entirely from source. Add `--zip /path/to/tgmmvs.zip` to the build command to compare the results with the RC2 cartridge.

### MAME test

Prepare the [dedicated directory](INSTALL.md) using the release ZIP, software list, input profile and your own Euro BIOS. Use a fresh directory without previous settings or backup RAM. From that directory, replace the path to the [Lua script](../tests/smoke.lua) in the command below.

```sh
mame ng_mv1 -cart tgmmvs -noreadconfig -nowriteconfig -noplugins -bios euro -rompath roms -hashpath hash -ctrlrpath ctrlr -ctrlr tgm -skip_gameinfo -frameskip 0 -noautoframeskip -nothrottle -sound none -autoboot_delay 0 -autoboot_script /path/to/tests/smoke.lua -seconds_to_run 100
```

For the MV-6F, replace `ng_mv1 -cart` with `neogeo -cart1`. In a headless setup, add `-video none` if your MAME build supports it. The script drives emulated controls and reads game state without editing memory. It waits for the title signature before it starts counting frames. A successful run prints **TGM SMOKE PASS** with zero failures. A timeout, any `FAIL` line or a missing pass marker is a failure, even if MAME exits normally.

| Frame after synchronization | Expected observation |
| ---: | --- |
| 90 | Both start buttons have been tried. No credit, no player. |
| 199 | The BIOS reports one credit. |
| 263 | P1 starts and the credit is consumed. |
| 415 | The solo piece is active. |
| 447 | P2 cannot join for free. |
| 472 | The game reads the P1 left input. |
| 664 | A second credit remains available after P1 presses Start. |
| 817 | P2 joins and the BIOS spends the credit. |
| 1,090 | Both wells have an active piece. |

This test passed with the downloadable ZIP and configuration on both MV-1 and MV-6F in MAME 0.289. It runs with audio output disabled and does not check sound quality or AES pause timing.

## Recorded RC2 audit

The original audit was run separately. The public smoke test covers a small, repeatable part of it.

| Route | States per board | Final score | Lines |
| --- | ---: | ---: | ---: |
| Solo P1, standard gravity | 40,746 | 139,863 | 321 |
| Solo P2, 20G | 34,884 | 161,087 | 291 |

The eight versus routes cover a further 13,826 states per board. The operator checks include 43 MVS settings tests per board and 15 runs with the Japanese AES BIOS. The [Neo-Arcadia comparison viewer](https://www.neo-arcadia.com/jeux/tetris-the-grand-master-neo-geo/comparateur/) contains 1,034 selected pairs of frames across six sequences. A separate [versus guide](https://www.neo-arcadia.com/jeux/tetris-the-grand-master-neo-geo/versus/) covers seven points for each of the 18 items.

The [41 load tests](frame-budget.csv) cover 21,798 frames per board. The largest observed peak was 181,540 cycles in double PRESS, leaving 21,212 cycles. The double X-RAY peak was 180,618 cycles. Fixture names and variant numbers in the CSV identify individual test cases. The chart groups variants by effect.

These measurements describe the recorded paths. They cannot establish every possible game state or confirm the behavior of a physical board. The Neo Geo and ZN-2 images differ in resolution, palette and rendering hardware. For an issue involving an animation, include the sequence and frame number from the viewer.

## Reporting hardware results

Please include the hardware or emulator version, BIOS region, display mode, input devices, game settings, format, checksum and steps to reproduce. Describe whether the issue persists after a cold start. Keep a backup of any existing scores before testing changes to persistent settings. [Open a report](https://github.com/Wovou31/tgm-neo-geo/issues/new/choose) without attaching game files or BIOS images.
