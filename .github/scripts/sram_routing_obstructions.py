#!/usr/bin/env python3
"""Regenerate ROUTING_OBSTRUCTIONS in src/config.json for the DP8TRBlock_128x8 SRAMs.

The router may drop Via3 straight onto the 0.28 um Metal3 signal pins of the SRAM,
which Magic flags as V3.3i/V3.3. Metal4 routing obstructions over those pins stop
that. Unlike Metal4 OBS in the macro LEF, routing obstructions are added after PDN
generation and removed after detailed routing, so they neither cut the core power
straps (Tiny Tapeout precheck requires full-height power pins) nor reach the GDS.

Run from the repository root after changing src/macro_placement.cfg:
    python3 .github/scripts/sram_routing_obstructions.py
"""

import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
LEF = ROOT / "src/DP8TRBlock_128x8.lef"
PLACEMENT = ROOT / "src/macro_placement.cfg"
CONFIG = ROOT / "src/config.json"
MACRO = "DP8TRBlock_128x8"

# Box margins (um): beyond the macro edge, past the pin's inner end, and to each side.
EDGE_OUT, EDGE_IN, SIDE = 0.70, 0.75, 0.42
NARROW = 0.38  # pins narrower than this cannot enclose Via3 well enough for V3.3


def narrow_edge_pin_boxes():
    """One box per narrow Metal3 signal pin stub on any macro edge, covering the
    whole stub plus margins, so Via3 can only be placed after the wire leaves the pin."""
    block = re.search(rf"MACRO {MACRO}\b(.*?)END {MACRO}\b", LEF.read_text(), re.S)[1]
    width, height = map(float, re.search(r"SIZE ([\d.]+) BY ([\d.]+)", block).groups())
    boxes = []
    for _, body in re.findall(r"PIN (\S+)(.*?)END \1\b", block, re.S):
        if "USE SIGNAL" not in body:
            continue
        for layer, rects in re.findall(r"LAYER (\S+) ;(.*?)(?=LAYER|$)", body, re.S):
            if layer != "Metal3":
                continue
            for rect in re.findall(r"RECT ([-\d.]+) ([-\d.]+) ([-\d.]+) ([-\d.]+)", rects):
                x1, y1, x2, y2 = map(float, rect)
                if y2 - y1 < NARROW and x1 < 0.01:  # left edge, horizontal stub
                    boxes.append((x1 - EDGE_OUT, y1 - SIDE, x2 + EDGE_IN, y2 + SIDE))
                elif y2 - y1 < NARROW and x2 > width - 0.01:  # right edge
                    boxes.append((x1 - EDGE_IN, y1 - SIDE, x2 + EDGE_OUT, y2 + SIDE))
                elif x2 - x1 < NARROW and y1 < 0.01:  # bottom edge, vertical stub
                    boxes.append((x1 - SIDE, y1 - EDGE_OUT, x2 + SIDE, y2 + EDGE_IN))
                elif x2 - x1 < NARROW and y2 > height - 0.01:  # top edge
                    boxes.append((x1 - SIDE, y1 - EDGE_IN, x2 + SIDE, y2 + EDGE_OUT))
    return boxes


def main():
    boxes = narrow_edge_pin_boxes()
    obstructions = []
    for line in PLACEMENT.read_text().splitlines():
        if not line.strip():
            continue
        instance, x, y, orient = line.split()
        if orient != "N":
            raise SystemExit(f"{instance}: only N orientation is handled, got {orient}")
        x, y = float(x), float(y)
        obstructions += [
            f"Metal4 {x + x1:.2f} {y + y1:.2f} {x + x2:.2f} {y + y2:.2f}"
            for x1, y1, x2, y2 in boxes
        ]

    raw = CONFIG.read_text()
    config = json.loads(raw)
    existing_non_m4 = [
        o for o in config.get("ROUTING_OBSTRUCTIONS", [])
        if not o.startswith("Metal4 ")
    ]
    config["ROUTING_OBSTRUCTIONS"] = existing_non_m4 + obstructions
    CONFIG.write_text(
        json.dumps(config, indent=2, ensure_ascii=False) + ("\n" if raw.endswith("\n") else "")
    )
    print(f"Wrote {len(obstructions)} routing obstructions to {CONFIG.relative_to(ROOT)}")


if __name__ == "__main__":
    main()
