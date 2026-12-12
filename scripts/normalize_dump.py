#!/usr/bin/env python3
from __future__ import annotations

import argparse
import json
from pathlib import Path
import re


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="Normalize dendai-tiny-basic dump into a raw binary image.")
    parser.add_argument("dump", type=Path, help="Input dump text file")
    parser.add_argument("output", type=Path, help="Output raw binary")
    parser.add_argument(
        "--base",
        default="0x0100",
        help="Load base address used for reporting and correction addresses (default: 0x0100)",
    )
    parser.add_argument(
        "--corrections",
        type=Path,
        help="Optional JSON file mapping absolute addresses to replacement byte values",
    )
    parser.add_argument(
        "--report",
        type=Path,
        help="Optional JSON report path",
    )
    return parser.parse_args()


def parse_u8(value: str) -> int:
    return int(value, 0) & 0xFF


ADDRESS_PREFIX = re.compile(r"^\s*([0-9A-Fa-f]{4}):\s*(.*)$")
DUMP_SIZE = 0x0950 - 0x0100


# The array subscript must leave X at the source cursor. $054E also moves
# X to the expression stack; calling the factor parser at $0565 avoids that.
ARRAY_FIX_ADDRESS = 0x062B


def parse_tokens(text: str, base: int) -> list[int]:
    values: list[int] = []
    for line_no, raw_line in enumerate(text.splitlines(), start=1):
        line = raw_line.strip()
        if not line:
            continue

        match = ADDRESS_PREFIX.match(raw_line)
        if match:
            address = int(match.group(1), 16)
            expected = base + len(values)
            if address != expected:
                raise ValueError(f"line {line_no} starts at {address:#06x}, expected {expected:#06x}")
            line = match.group(2).strip()

        for token in line.split():
            if not re.fullmatch(r"[0-9A-Fa-f]{2}", token):
                raise ValueError(f"line {line_no} has invalid byte: {token!r}")
            values.append(int(token, 16))
    return values


def load_corrections(path: Path | None) -> dict[int, int]:
    if path is None:
        return {}
    raw = json.loads(path.read_text())
    corrections: dict[int, int] = {}
    for key, value in raw.items():
        corrections[int(key, 0)] = parse_u8(str(value))
    return corrections


def apply_correction(
    values: list[int], base: int, address: int, replacement: int, *, expected: int | None = None
) -> dict[str, str]:
    offset = address - base
    if not 0 <= offset < len(values):
        raise ValueError(f"correction address out of range: {address:#06x}")
    old = values[offset]
    if expected is not None and old != expected:
        raise ValueError(f"at {address:#06x}: expected {expected:#04x}, found {old:#04x}")
    values[offset] = replacement
    return {"address": f"{address:#06x}", "old": f"{old:#04x}", "new": f"{replacement:#04x}"}


def main() -> int:
    args = parse_args()
    base = int(args.base, 0)
    try:
        values = parse_tokens(args.dump.read_text(), base)
        if len(values) != DUMP_SIZE:
            raise ValueError(f"expected {DUMP_SIZE} bytes, found {len(values)}")
        applied = [apply_correction(values, base, ARRAY_FIX_ADDRESS, 0x65, expected=0x4E)]
        for address, replacement in sorted(load_corrections(args.corrections).items()):
            applied.append(apply_correction(values, base, address, replacement))
    except ValueError as exc:
        raise SystemExit(f"{args.dump}: {exc}") from exc

    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_bytes(bytes(values))

    if args.report:
        args.report.parent.mkdir(parents=True, exist_ok=True)
        args.report.write_text(
            json.dumps(
                {
                    "dump": str(args.dump),
                    "output": str(args.output),
                    "base": f"{base:#06x}",
                    "size": len(values),
                    "end": f"{base + len(values) - 1:#06x}",
                    "applied_corrections": applied,
                },
                indent=2,
            )
            + "\n"
        )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
