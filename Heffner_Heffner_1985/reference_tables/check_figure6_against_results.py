"""Compare the Figure 6 least-weasel marker with this paper's Results text.

Run from the repository root: python3 Heffner_Heffner_1985/reference_tables/check_figure6_against_results.py
"""

import csv
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[2]/"_helpers"))
from figure_matrix_format import dict_reader as figure_dict_reader


folder = Path(__file__).resolve().parents[1]
with (folder / "Heffner_Heffner_1985_Figure6.csv").open(newline="") as handle:
    figure = list(figure_dict_reader(handle))
with (folder / "Heffner_Heffner_1985_ResultsText.csv").open(newline="") as handle:
    text = next(figure_dict_reader(handle))

comparisons = (
    ("audible_freq_low_60dB_khz", "audible_freq_low_60dBSPL_khz"),
    ("audible_freq_high_60dB_khz", "audible_freq_high_60dBSPL_khz"),
)
rows = []
for figure_measure, text_field in comparisons:
    matches = [
        row for row in figure
        if row["species"] == "Mustela nivalis"
        and row["measure"] == figure_measure
        and row["label_as_printed"] == "silhouette"
    ]
    if len(matches) != 1:
        raise ValueError(f"Expected one least-weasel silhouette row: {figure_measure}")
    plotted = float(matches[0]["value_khz"])
    printed = float(text[text_field])
    rows.append({
        "species": "Mustela nivalis",
        "measure": figure_measure,
        "figure6_digitised_khz": plotted,
        "results_text_khz": printed,
        "figure_minus_text_khz": round(plotted - printed, 5),
        "difference_pct_of_text": round(100 * (plotted - printed) / printed, 2),
        "interpretation": "approximate plot marker vs printed result; no exact-equality requirement",
    })
out = folder / "reference_tables" / "Heffner_Heffner_1985_Figure6_results_crosscheck.csv"
with out.open("w", newline="") as handle:
    writer = csv.DictWriter(handle, fieldnames=rows[0].keys())
    writer.writeheader()
    writer.writerows(rows)
print(out)
