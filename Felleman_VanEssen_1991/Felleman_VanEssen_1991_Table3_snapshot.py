"""Reproduce the printed page-10 matrix. Requires pdftoppm, NumPy and Pillow."""
# step 42: publisher sources are read through ONE helper (_helpers/sources_root.py); see _REPO_BOUNDARY.md
import sys as _sys42
from pathlib import Path as _Path42
for _d42 in _Path42(__file__).resolve().parents:
    if (_d42 / "_helpers" / "sources_root.py").is_file():
        _sys42.path.insert(0, str(_d42 / "_helpers"))
        break
try:
    from sources_root import evom1_source_file
except ImportError:   # a lone folder without the repository: the file must sit beside this script
    def evom1_source_file(paper, name, *more, must_exist=True):
        p = _Path42(__file__).resolve().parent.joinpath(name, *more)
        if p.exists() or not must_exist:
            return p
        raise SystemExit("PRIVATE SOURCE NOT MOUNTED: %s/%s" % (paper, name))
import csv
import hashlib
import subprocess
import tempfile
from collections import Counter
from pathlib import Path

import numpy as np
from PIL import Image

PAPER = Path(__file__).resolve().parent
PDF = evom1_source_file('Felleman_VanEssen_1991', 'Felleman-1991-Distributed hierarchical process.pdf')
SNAPSHOT = PAPER / "Felleman_VanEssen_1991_Table3_snapshot.csv"
# Both axes have this order. PIT, CIT and STP are on the higher target-header line.
AREAS = ("V1 V2 V3 VP V3A V4 VOT V4t MT FST PITd PIT PITv CITd CIT CITv "
         "AITd AITv STPp STP STPa TF TH MSTd MSTl PO PIP LIP VIP MIP MDP DP 7a FEF 46").split()


def runs(mask):
    edges = np.flatnonzero(np.diff(np.r_[False, mask, False]))
    return [(left + right - 1) // 2 for left, right in edges.reshape(-1, 2)]


def line_center(projection, start):
    # A rule is continuous across at least 90% of this short slice.
    hits = np.flatnonzero(projection >= 0.9)
    if not len(hits):
        raise ValueError(f"No local rule near pixel {start}")
    return start + int(np.rint(np.median(hits)))


def cell_image(ink, top_grid_x, row, col):
    # Approximate page coordinates at 300 dpi. The row rules bend slightly
    # and the column rules drift left as the table descends. Refine each rule
    # against its local image before taking a cell interior.
    def horizontal(boundary):
        y = round(494 + 49.85 * boundary)
        x = round((top_grid_x[col] + top_grid_x[col + 1]) / 2 - .009 * (y - 500))
        return line_center(ink[y-12:y+13, x-20:x+20].mean(axis=1), y-12)

    top, bottom = horizontal(row), horizontal(row + 1)
    middle = (top + bottom) // 2

    def vertical(boundary):
        x = round(top_grid_x[boundary] - .009 * (middle - 500))
        return line_center(ink[top+6:bottom-6, x-10:x+11].mean(axis=0), x-10)

    left, right = vertical(col), vertical(col + 1)
    # Exclude the printed grid lines. Keep the full width of the NR? token.
    return ink[top+4:bottom-3, left+4:right-3]


def read_mark(cell, diagonal):
    count = cell.sum()
    if diagonal:
        # The author uses a field of stippled dots for intrinsic circuitry.
        if not 0 < count < 220:
            raise ValueError("Unexpected diagonal fill")
        return "(shaded)"
    if count == 0:
        return ""
    if 10 <= count <= 40:
        return "."
    _, x = np.nonzero(cell)
    width = int(x.max() - x.min() + 1)
    if 9 <= width <= 15 and 85 <= count <= 148:
        return "?"
    if 17 <= width <= 21 and 148 <= count <= 190:
        return "+ (small)"
    if 21 <= width <= 28 and 210 <= count <= 315 and cell.sum(axis=0).max() >= 20:
        return "+ (large)"
    if 25 <= width <= 30 and 255 <= count <= 315 and cell.sum(axis=0).max() <= 18:
        return "NR"
    if 36 <= width <= 44 and 320 <= count <= 410:
        return "NR?"
    raise ValueError(f"Unrecognized mark with {count} ink pixels and width {width}")


def capture():
    if hashlib.sha256(PDF.read_bytes()).hexdigest() != "d390101b688e70a8ab86db75980f544270f9cdd4476296d5352afcc3a7ec2ebe":
        raise ValueError("Review calibration against this PDF before capturing")
    with tempfile.TemporaryDirectory() as temp:
        prefix = str(Path(temp) / "page")
        subprocess.run(["pdftoppm", "-r", "300", "-f", "10", "-l", "10",
                        "-gray", "-singlefile", str(PDF), prefix], check=True)
        with Image.open(prefix + ".pgm") as page:
            ink = np.asarray(page) < 128
    boundaries = [600 + x for x in runs(ink[500:510, 600:2450].mean(axis=0) > 0.9)]
    if len(boundaries) != len(AREAS) + 1:
        raise ValueError("Expected 36 vertical rules")
    matrix = []
    for row, origin in enumerate(AREAS):
        marks = []
        for col, target in enumerate(AREAS):
            try:
                marks.append(read_mark(cell_image(ink, boundaries, row, col), row == col))
            except ValueError as exc:
                raise ValueError(f"{origin} to {target}: {exc}") from exc
        matrix.append([origin, *marks])
    return matrix


if __name__ == "__main__":
    records = capture()
    with SNAPSHOT.open("w", encoding="utf-8", newline="") as handle:
        writer = csv.writer(handle, lineterminator="\n")
        writer.writerow(["From", *AREAS])
        writer.writerows(records)
    print(Counter(mark for row in records for mark in row[1:]))
