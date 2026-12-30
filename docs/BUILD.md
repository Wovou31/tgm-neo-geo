# Building and verifying the program sections

[Project home](../README.md) · [Cartridge layout](HARDWARE.md) · [Tests](TESTING.md)

## Requirements

Use Python 3.9 or later. All imports are from the standard library or the two assemblers in [tools](../tools). Run the commands from the repository root. No BIOS, cross-compiler, game data or network access is needed for the default build.

```sh
python3 -B build.py
```

Expected output

```text
RC2: 28 units, 30 sections, 80,753 mapped bytes verified
```

The script reads [the layout](../src/layout.json) and assembles each unit using its origin, source order and external symbols. The 68000 assembler can shorten branches within a segment. A `; @timing fixed` directive disables shortening until `; @timing relax`. Preserve these comments when editing the source.

## Save the assembled sections

```sh
python3 -B build.py --emit build/rc2
```

Choose a new directory each time. The command writes 30 contiguous binary sections and a `sections.json` index with chip offsets, lengths and digests. The files are in CPU byte order. The output directory is ignored by Git.

## Check the RC2 cartridge

```sh
python3 -B build.py --zip /path/to/tgmmvs.zip
```

This optional check opens a local ZIP read-only and compares all section bytes against P1 and M1. It also checks the six chip digests against the layout. The outer ZIP has its own [published digest](SHA256SUMS.txt). It can differ after recompression even if all six chip files match.

## What the manifest describes

Each entry in `units` represents one assembler invocation. `origin` is the CPU address used to encode branches and absolute references. `externals` maps imported symbols to their RC2 addresses. Each `sections` triple contains a start offset within the assembled unit, an exclusive end offset and a destination offset in the corresponding chip.

The core has three ranges separated by large gaps. Other units and cartridge data occupy space between them. The assembler's padding is excluded from the emitted sections. The program and sound driver use tables and data at fixed locations, so an address or size change also requires a matching layout update. The build intentionally fails whenever a unit differs from the RC2 reference.

## Scope of the source release

The public tree contains the game program, video routines, sound driver and supporting assemblers. The verification step covers 79,332 P1 bytes and 1,421 M1 bytes. It does not construct an entire playable ZIP or NEO image. In particular, the assets, sample banks, attract-mode audio cue list, driver data tables and cartridge packaging inputs are omitted.

The [tests](../tests/test_build.py) also check branch encoding, chip byte order, bounds, overlaps, rejected archives and accidental overwrites.
