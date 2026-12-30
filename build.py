#!/usr/bin/env python3
"""Build the RC2 code sections and optionally verify them against a local ZIP."""

import argparse
import hashlib
import json
from pathlib import Path
import sys
import zipfile

from tools.m68 import compile68
from tools.z80 import assembler

ROOT = Path(__file__).resolve().parent
SIZES = {"P1": 8 * 1024 * 1024, "M1": 128 * 1024}
CODE = {"P1": "tgmmvs-p1.p1", "M1": "tgmmvs-m1.m1"}


def layout():
    return json.loads((ROOT / "src/layout.json").read_text(encoding="utf-8"))


def digest(data):
    return hashlib.sha256(data).hexdigest()


def assemble(unit):
    files = [ROOT / path for path in unit["files"]]
    source = "\n".join(f.read_text(encoding="ascii") for f in files)
    if unit["chip"] == "M1":
        code, _ = assembler(source, unit["externals"])
    else:
        code, _ = compile68(source, unit["origin"], unit["externals"],
                            short_branches=unit["short_branches"])
    if len(code) != unit["size"] or digest(code) != unit["sha256"]:
        raise ValueError(f"{unit['name']}: output differs from RC2")
    return code


def check_bounds(chip, offset, data):
    if not data or offset < 0 or offset + len(data) > SIZES[chip]:
        raise ValueError(f"{chip} section outside chip at {offset:#x}")
    if chip == "P1" and (offset | len(data)) & 1:
        raise ValueError("P1 sections must be word-aligned")


def build(manifest):
    sections = []
    for unit in manifest["units"]:
        code = assemble(unit)
        for start, end, offset in unit["sections"]:
            if not 0 <= start < end <= len(code):
                raise ValueError(f"Bad source range in {unit['name']}")
            data = code[start:end]
            check_bounds(unit["chip"], offset, data)
            sections.append((unit["chip"], offset, unit["name"], data))
    sections.sort(key=lambda t: t[:2])
    for prev, cur in zip(sections, sections[1:]):
        if prev[0] == cur[0] and prev[1] + len(prev[3]) > cur[1]:
            raise ValueError(f"Sections overlap: {prev[2]} and {cur[2]}")
    return sections


def swap_words(data):
    """Convert between the P1 file layout and CPU byte order."""
    if len(data) & 1:
        raise ValueError("P1 must contain whole words")
    raw = bytearray(len(data))
    raw[0::2], raw[1::2] = data[1::2], data[0::2]
    return bytes(raw)


def verify_zip(path, manifest, sections):
    # Read named entries only. Never extract paths or run anything from the ZIP.
    with zipfile.ZipFile(path) as archive:
        names = archive.namelist()
        if len(set(names)) != len(names) or set(names) != set(manifest["chips"]) | {"romset.xml"}:
            raise ValueError("Expected the six RC2 chips and romset.xml")
        for chip in CODE:
            name = CODE[chip]
            if archive.getinfo(name).file_size != SIZES[chip]:
                raise ValueError(f"Unexpected size for {name}")
            raw = archive.read(name)
            image = swap_words(raw) if chip == "P1" else raw
            for kind, offset, unit, data in sections:
                if chip == kind and image[offset:offset+len(data)] != data:
                    raise ValueError(f"{chip} mismatch at {offset:#x} in {unit}")
        for name, expected in manifest["chips"].items():
            if archive.getinfo(name).file_size > 32 * 1024 * 1024:
                raise ValueError(f"Oversize entry: {name}")
            h = hashlib.sha256()
            with archive.open(name) as stream:
                for block in iter(lambda: stream.read(1024 * 1024), b""):
                    h.update(block)
            if h.hexdigest() != expected:
                raise ValueError(f"{name} checksum differs from RC2")


def emit(folder, sections):
    """Write contiguous code sections, without filling holes with dummy data."""
    folder.mkdir(parents=True, exist_ok=False)
    rows = []
    for chip, offset, unit, data in sections:
        name = f"{chip}-{offset:06x}-{unit}.bin"
        (folder / name).write_bytes(data)
        rows.append(dict(file=name, offset=offset, size=len(data), sha256=digest(data)))
    (folder / "sections.json").write_text(json.dumps(rows, indent=2) + "\n", encoding="utf-8")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--zip", type=Path, help="compare with a local RC2 tgmmvs.zip")
    parser.add_argument("--emit", type=Path, help="new directory for sections in CPU byte order")
    args = parser.parse_args()
    manifest = layout()
    sections = build(manifest)
    print(f"RC2: {len(manifest['units'])} units, {len(sections)} sections, "
          f"{sum(len(s[3]) for s in sections):,} mapped bytes verified")
    if args.zip:
        verify_zip(args.zip, manifest, sections)
        print("All program sections match P1 and M1. Six chip hashes verified.")
    if args.emit:
        emit(args.emit, sections)
        print(f"Sections written to {args.emit}")


if __name__ == "__main__":
    try:
        main()
    except (OSError, KeyError, ValueError, zipfile.BadZipFile) as exc:
        sys.exit(f"Build failed: {exc}")
