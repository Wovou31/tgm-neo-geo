# Installation and controls

[Project home](../README.md) · [Test results](TESTING.md) · [Report an issue](https://github.com/Wovou31/tgm-neo-geo/issues/new/choose)

## Choose one cartridge format

Use the [downloads section on Neo-Arcadia](https://www.neo-arcadia.com/jeux/tetris-the-grand-master-neo-geo/#telechargements) when the site update is available. The project site and GitHub are deployed separately. The following file names refer to RC2.

| File | Purpose |
| --- | --- |
| `tgmmvs.zip` | MAME and MiSTer. Keep the archive closed. |
| `tgmmvs.neo` | Alternate MiSTer image. Use only one format at a time. |
| `neogeo.xml` | Dedicated MAME software list |
| `tgm.cfg` | MAME input profile for two players |
| `Guide-installation.pdf` | Printable French guide |
| `SHA256SUMS.txt` | Checksums for the five files above |

The BIOS must be supplied separately. To check a single download, compare its SHA-256 with [the pinned release hashes](SHA256SUMS.txt). For a complete set, run `shasum -a 256 -c SHA256SUMS.txt` in the download directory on macOS, or `sha256sum -c SHA256SUMS.txt` on Linux.

## MAME

Use a dedicated working directory so the game's software list cannot replace the one in your existing MAME installation. The tested version is 0.289. Use the ZIP and a compatible MVS BIOS with the European variant available.

```text
tgm-play/
  roms/
    tgmmvs.zip
    neogeo.zip
  hash/
    neogeo.xml
  ctrlr/
    tgm.cfg
```

From `tgm-play`, run one of these commands. Replace `mame` with the full executable path if needed.

**MV-1**

```sh
mame ng_mv1 -cart tgmmvs -noreadconfig -bios euro -rompath roms -hashpath hash -ctrlrpath ctrlr -ctrlr tgm
```

**MV-6F, first slot**

```sh
mame neogeo -cart1 tgmmvs -noreadconfig -bios euro -rompath roms -hashpath hash -ctrlrpath ctrlr -ctrlr tgm
```

| Player | Directions | A / B / C / D | Coin | Start |
| --- | --- | --- | --- | --- |
| P1 | Arrow keys | S / D / F / G | 5 | 1 |
| P2 | I / J / K / L | V / B / N / H | 6 | 2 |

Press **5**, then **1** to start solo. With the default challenge setting, insert a second credit and press **2** to join. On the European BIOS, two credits followed by P2 Start at the title screen start a direct duel. If MAME cannot find the game, check your working directory, the software list and any extra file extension added by the browser.

## MiSTer

These are setup instructions for a hardware test. Only the files and their memory layout have been checked so far.

1. Prepare the [Neo Geo core and its BIOS files](https://github.com/MiSTer-devel/NeoGeo_MiSTer#installation). For a single SDRAM module, use 128 MB.
2. Place `tgmmvs.zip` under `games/NeoGeo/`. The archive has its own `romset.xml`. Keep your existing `romsets.xml` intact.
3. If the ZIP is absent from the game list, move it out of that directory and try `tgmmvs.neo` alone. The MAME XML and controller profile are unnecessary on MiSTer.
4. Start with Arcade (MVS), Original BIOS, NTSC and 320 pixels. Check the sides of each well and both credit digits on the display.
5. Check both panels, sound, coin input and the P2 challenge. Enable Autosave, save a setting, open the MiSTer menu after returning to the game, wait for the write to finish, then reload and check persistence.

## MVS and AES

**MVS** uses DIP 7 for Free Play. The credit display setting can hide both the counter and the Free Play indicator. To open the extra menu, select `TGM MVS - WOVOU` in the BIOS Soft DIP settings and enable `EXTRA MENU`. Exit the BIOS, hold the **P1 A button** during the title or demo and press **P1 Start**. On the supplied keyboard profile, P1 A is the S key.

**AES** selects console mode automatically. Start opens the console menu. During play, the player who paused the game must press Start again to resume. D during pause returns to the menu. The music follows the pause state.
