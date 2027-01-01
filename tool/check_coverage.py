#!/usr/bin/env python3
"""Enforce line-coverage floors for core cycle-calculation modules."""

from pathlib import Path
import sys

LCOV = Path("coverage/lcov.info")
THRESHOLDS = {
    "lib/features/cycle/cycle_prediction.dart": 70.0,
    "lib/features/cycle/cycle_stats.dart": 70.0,
    "lib/shared/models/cycle.dart": 90.0,
    "lib/features/cycle/cycle_entry_validator.dart": 95.0,
    "lib/shared/models/lunora_state.dart": 80.0,
}

if not LCOV.is_file():
    sys.exit("Coverage file not found: coverage/lcov.info")

coverage = {}
current_file = None
found = set()

for line in LCOV.read_text(encoding="utf-8").splitlines():
    if line.startswith("SF:"):
        current_file = line[3:].replace("\\", "/")
        found.add(current_file)
        coverage.setdefault(current_file, [0, 0])
    elif line.startswith("DA:") and current_file:
        _, values = line.split(":", 1)
        _, hits = values.split(",", 1)
        coverage[current_file][1] += 1
        coverage[current_file][0] += int(hits) > 0
    elif line == "end_of_record":
        current_file = None

failed = False
for source, threshold in THRESHOLDS.items():
    counts = coverage.get(source)
    if not counts or counts[1] == 0:
        print(f"FAIL {source}: no executable lines found in coverage data")
        failed = True
        continue

    covered, total = counts
    percent = covered / total * 100
    status = "PASS" if percent >= threshold else "FAIL"
    print(f"{status} {source}: {percent:.1f}% line coverage (minimum {threshold:.0f}%)")
    failed |= percent < threshold

sys.exit(1 if failed else 0)
