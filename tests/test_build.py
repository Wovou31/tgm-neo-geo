"""Run from the repository root with python3 -m unittest discover -s tests."""
from copy import deepcopy
from pathlib import Path
import tempfile
import unittest
import zipfile

import build


class CartridgeTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.manifest = build.layout()
        cls.parts = build.build(cls.manifest)

    def test_release_map(self):
        self.assertEqual(len(self.manifest["units"]), 28)
        self.assertEqual(len(self.parts), 30)
        sizes = {k: sum(len(data) for chip, _, _, data in self.parts if chip == k)
                 for k in build.SIZES}
        self.assertEqual(sizes, {"P1": 79332, "M1": 1421})
        files = [path for unit in self.manifest["units"] for path in unit["files"]]
        self.assertEqual(len(files), 52)
        self.assertEqual(len(files), len(set(files)))

    def test_p1_byte_order(self):
        data = bytes.fromhex("4e75 4e71")
        self.assertEqual(build.swap_words(data), bytes.fromhex("754e 714e"))
        self.assertEqual(build.swap_words(build.swap_words(data)), data)
        with self.assertRaises(ValueError):
            build.swap_words(b"\x00")

    def test_bounds(self):
        for kind, start, data in [("P1", -1, b"aa"), ("M1", 0x20000, b"a"),
                                  ("P1", 1, b"aa"), ("P1", 2, b"a"), ("M1", 0, b"")]:
            with self.subTest(kind=kind, start=start):
                with self.assertRaises(ValueError):
                    build.check_bounds(kind, start, data)

    def test_duplicate_mapping(self):
        unit = self.manifest["units"][0]
        with self.assertRaisesRegex(ValueError, "overlap"):
            build.build({"units": [unit, unit]})

    def test_wrong_digest(self):
        unit = deepcopy(self.manifest["units"][0])
        unit["sha256"] = "0" * 64
        with self.assertRaisesRegex(ValueError, "differs"):
            build.assemble(unit)

    def test_emit_once(self):
        with tempfile.TemporaryDirectory() as work:
            folder = Path(work) / "sections"
            build.emit(folder, self.parts)
            self.assertEqual(len(list(folder.glob("*.bin"))), len(self.parts))
            self.assertTrue((folder / "sections.json").is_file())
            with self.assertRaises(FileExistsError):
                build.emit(folder, self.parts)

    def test_reject_other_archive(self):
        with tempfile.TemporaryDirectory() as work:
            path = Path(work) / "other.zip"
            with zipfile.ZipFile(path, "w") as archive:
                archive.writestr("other", b"")
            with self.assertRaisesRegex(ValueError, "six RC2"):
                build.verify_zip(path, self.manifest, self.parts)

    def test_timing_directives(self):
        code, _ = build.compile68("bra end\nnop\nend:\nrts", short_branches=True)
        self.assertEqual(code.hex(), "60024e714e75")
        code, _ = build.compile68("; @timing fixed\nbra end\nnop\nend:\nrts", short_branches=True)
        self.assertEqual(code.hex(), "600000044e714e75")


if __name__ == "__main__":
    unittest.main()
