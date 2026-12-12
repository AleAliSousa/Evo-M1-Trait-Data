"""Re-read the native Figure 3A strokes. Run with Python 3, Pillow and NumPy."""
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
from pathlib import Path

import numpy as np
from PIL import Image

folder = Path(__file__).resolve().parent
source = evom1_source_file('BallesterosYáñez_etal_2006', 'reference_tables/BallesterosYanez_2006_Figure3_publisher_source.jpg')
if hashlib.sha256(source.read_bytes()).hexdigest() != "ab8d0317986aa48d56cc07ae086bb2e86a1df2ae7a2f953bfe8ecf5596ee8846":
    raise ValueError("Source image differs from the reviewed 969 × 1683 publisher JPEG")
g = np.asarray(Image.open(source).convert("L"))
records = []


def record(series, radius, measure, x, y, evidence):
    value = (419.5 - y) * 30 / (419.5 - 62.5)
    records.append([series, radius, measure, x, f"{y:.2f}", f"{value:.1f}", evidence])


def dark_runs(x, lo, hi):
    pixels = np.flatnonzero(g[lo:hi+1, x] < 140) + lo
    runs = np.split(pixels, np.flatnonzero(np.diff(pixels) > 1) + 1)
    return [np.average(run, weights=255-g[run, x]) for run in runs if len(run)]


def connector_y(points, x):
    # Locate the centreline of a straight *printed stroke* in native pixel space.
    xs, ys = np.asarray(points).T
    slope, intercept = np.polyfit(xs, ys, 1)
    if max(abs(ys - (slope*xs + intercept))) > 1.5:
        raise ValueError("Selected pixels do not follow one printed stroke")
    return slope*x + intercept


# Top to bottom between 50 and 75 µm; trace into the clearly separated 75-µm glyphs.
labels = ("M2_3D", "M2_2D", "S2_3D", "S2_2D", "V2L_TeA_3D", "V2L_TeA_2D")
strokes = [[] for _ in labels]
for x in range(265, 346):
    centres = dark_runs(x, 65, 310)
    if len(centres) == 6:
        for stroke, y in zip(strokes, centres):
            stroke.append((x, y))
for series, stroke in zip(labels, strokes):
    assert len(stroke) >= 70
    record(series, 50, "mean", 251, connector_y(stroke, 251),
           "Native x265-345; six separate straight strokes traced to the six 75-µm shapes")

# Follow the single diagonal entering the filled 50-µm S2 diamond back to 25 µm.
stroke = []
for x in range(176, 237):
    guide = 240.5 + (189.0 - 240.5) * (x - 176) / 60
    centres = [y for y in dark_runs(x, int(guide)-4, int(guide)+5) if abs(y-guide) < 2]
    if len(centres) == 1:
        stroke.append((x, centres[0]))
assert len(stroke) >= 55
record("S2_2D", 25, "mean", 144.5, connector_y(stroke, 144.5),
       "Native x176-236; diagonal to filled 50-µm diamond; the 25-µm centre is overprinted")

# The filled square covers much of the open 125-µm square. Its right side is exposed.
def darkest_row(lo, hi, left, right):
    return lo + np.argmin(g[lo:hi+1, left:right+1].mean(axis=1))


top = darkest_row(395, 397, 577, 578)
bottom = darkest_row(413, 415, 577, 578)
record("V2L_TeA_3D", 125, "mean", 569, (top + bottom)/2,
       f"Open square; centre of upper and lower outlines y{top} and {bottom} at native x577-578")
cap = darkest_row(186, 188, 254, 257)
record("S2_2D", 50, "lower_endpoint", 251, cap,
       "Horizontal right arm x254-257 below the filled diamond; opposite end obscured")

# The two S2 diamonds are offset sideways. Their exposed outer corners distinguish
# their vertical coordinates. At 125 µm the open diamond meets an outgoing line.
def vertex_y(x, lo, hi):
    y = np.arange(lo, hi+1)
    ink = y[g[y, x] < 165]
    assert 0 < len(ink) <= 5
    return round(np.average(ink, weights=255-g[ink, x]))


record("S2_2D", 100, "mean", 457, vertex_y(446, 281, 291),
       "Filled diamond; exposed left tip x445-446")
record("S2_3D", 100, "mean", 462, vertex_y(473, 280, 291),
       "Open diamond; exposed right tip x472-473")
record("S2_2D", 125, "mean", 568, vertex_y(556, 379, 390),
       "Filled diamond; exposed left tip x556-557")
# The lower arm of the open diamond is clearest several pixels below its join.
# Use the upper and lower flanks and their near-unit slopes to locate the vertex.
def edge_x(y, left, right):
    x = np.arange(left, right+1)
    ink = x[g[y, x] < 175]
    assert len(ink) > 0
    return np.average(ink, weights=255-g[y, ink])


upper_rows = np.arange(381, 385)
lower_rows = np.arange(390, 395)
upper_x = [edge_x(y, 580 + (y-381), 581 + (y-381)) for y in upper_rows]
lower_x = [edge_x(y, 579 - (y-390), 581 - (y-390)) for y in lower_rows]
upper_slope, upper_intercept = np.polyfit(upper_rows, upper_x, 1)
lower_slope, lower_intercept = np.polyfit(lower_rows, lower_x, 1)
vertex = (lower_intercept - upper_intercept) / (upper_slope - lower_slope)
record("S2_3D", 125, "mean", 570, vertex,
       "Open diamond; intersect the upper and lower right flanks outside the filled symbol; approximately two pixels")

with (folder / "Figure3A_native_stroke_readings.csv").open("w", newline="") as file:
    writer = csv.writer(file, lineterminator="\n")
    writer.writerow(["series_as_snapshot", "distance_um", "measurement", "marker_x_px",
                     "source_y_px", "intersections_approx", "source_evidence"])
    writer.writerows(records)
