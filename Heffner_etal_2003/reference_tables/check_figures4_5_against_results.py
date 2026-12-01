"""Compare repeated Artibeus values across Figures 4/5 and Results text.

Run from the repository root: python3 Heffner_etal_2003/reference_tables/check_figures4_5_against_results.py
Piecewise interpolation follows adjacent Figure 4 vertices on its log-frequency
axis; it does not refit the audiogram or edit extracted data.
"""

import csv
import math
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[2]/"_helpers"))
from figure_matrix_format import dict_reader as figure_dict_reader


folder = Path(__file__).resolve().parents[1]
with (folder / "Heffner_etal_2003_Figure4.csv").open(newline="") as handle:
    curve = [
        row for row in figure_dict_reader(handle)
        if row["Species"] == "Artibeus jamaicensis"
    ]
curve.sort(key=lambda row: int(row["vertex_index"]))
with (folder / "Heffner_etal_2003_Figure5.csv").open(newline="") as handle:
    markers = [
        row for row in figure_dict_reader(handle)
        if row["Species"] == "Artibeus jamaicensis"
    ]
if len(markers) != 1:
    raise ValueError("Expected one Artibeus marker in Figure 5")
with (folder / "Heffner_etal_2003_ResultsText.csv").open(newline="") as handle:
    printed = next(figure_dict_reader(handle))

crossings = []
for first, second in zip(curve, curve[1:]):
    y1, y2 = float(first["threshold_dB_SPL"]), float(second["threshold_dB_SPL"])
    if (y1 - 60) * (y2 - 60) > 0:
        continue
    x1, x2 = float(first["frequency_kHz"]), float(second["frequency_kHz"])
    crossings.append(math.exp(math.log(x1) + (60 - y1) / (y2 - y1) * (math.log(x2) - math.log(x1))))
if len(crossings) != 2:
    raise ValueError(f"Expected two 60-dB crossings, found {len(crossings)}")

marker = markers[0]
records = [
    ("low_60dB_khz", crossings[0], float(printed["hearing_range_low_60dBSPL_kHz"]), "Figure 4 curve", "Results text"),
    ("high_60dB_khz", crossings[1], float(printed["hearing_range_high_60dBSPL_kHz"]), "Figure 4 curve", "Results text"),
    ("high_60dB_khz", float(marker["highest_audible_frequency_60dB_kHz"]), float(printed["hearing_range_high_60dBSPL_kHz"]), "Figure 5 marker", "Results text"),
    ("functional_interaural_distance_us", float(marker["functional_interaural_distance_us"]), float(printed["interaural_distance_functional_us"]), "Figure 5 marker", "Results text"),
    ("functional_interaural_distance_us", float(curve[0]["functional_interaural_distance_us"]), float(printed["interaural_distance_functional_us"]), "Figure 4 label", "Results text"),
]
rows = []
for measure, observed, reference, source, comparison in records:
    rows.append({
        "species": "Artibeus jamaicensis", "measure": measure,
        "source": source, "comparison": comparison,
        "observed": round(observed, 3), "reference": reference,
        "observed_minus_reference": round(observed - reference, 3),
        "difference_pct_of_reference": round(100 * (observed - reference) / reference, 2),
        "interpretation": "approximate digitised coordinate vs printed result" if "marker" in source or "curve" in source else "printed label agreement",
    })
out = folder / "reference_tables" / "Heffner_etal_2003_Figures4_5_results_crosscheck.csv"
with out.open("w", newline="") as handle:
    writer = csv.DictWriter(handle, fieldnames=rows[0].keys())
    writer.writeheader()
    writer.writerows(rows)
print(out)
