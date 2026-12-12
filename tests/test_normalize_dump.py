import json
from pathlib import Path
import subprocess
import sys

import pytest


ROOT = Path(__file__).resolve().parents[1]
DUMP = (ROOT / "dendai-tiny-basic.dump").read_text()
NORMALIZE = ROOT / "scripts/normalize_dump.py"


@pytest.mark.parametrize("source, error", [
    (DUMP.splitlines()[0], "expected 2128 bytes, found 16"),
    (DUMP.rsplit(maxsplit=1)[0], "expected 2128 bytes, found 2127"),
    (DUMP + " FF", "expected 2128 bytes, found 2129"),
    (DUMP.replace("0110:", "010F:"), "expected 0x0110"),
    (DUMP.replace("0110:", "0111:"), "expected 0x0110"),
    (DUMP.replace("BD 05 4E BD 06 A0", "BD 05 FF BD 06 A0"), "0x062b: expected 0x4e, found 0xff"),
], ids=["first-row", "truncated-tail", "extra-byte", "overlap", "gap", "unexpected-patch-byte"])
def test_invalid_dump_preserves_existing_output(tmp_path, source, error):
    dump = tmp_path / "input.dump"
    dump.write_text(source)
    output = tmp_path / "image.bin"
    output.write_bytes(b"previous build")
    result = subprocess.run(
        [sys.executable, NORMALIZE, dump, output], text=True, capture_output=True,
    )
    assert result.returncode != 0
    assert error in result.stderr
    assert output.read_bytes() == b"previous build"


def test_correction_report_and_binary(tmp_path):
    output = tmp_path / "image.bin"
    report = tmp_path / "report.json"
    subprocess.run(
        [sys.executable, NORMALIZE, ROOT / "dendai-tiny-basic.dump", output, "--report", report],
        check=True,
    )
    raw = bytes.fromhex(" ".join(line.split(":")[1] for line in DUMP.splitlines()))
    image = output.read_bytes()
    assert len(raw) == len(image) == 2128
    assert [i for i, (a, b) in enumerate(zip(raw, image), 0x0100) if a != b] == [0x062B]
    assert image[0x062B - 0x0100] == 0x65
    assert json.loads(report.read_text())["applied_corrections"] == [
        {"address": "0x062b", "old": "0x4e", "new": "0x65"},
    ]
