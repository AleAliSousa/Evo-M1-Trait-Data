"""Internal consistency screen for the three printed Titova forest plots.

Run from the repository root: python3 Titova_etal_2013/reference_tables/check_forest_plot_internal.py
This reads item CSVs and writes only the adjacent diagnostic CSV. It does not
recalculate the published meta-analysis or alter any extracted data.
"""

import csv
from pathlib import Path


folder = Path(__file__).resolve().parents[1]
outputs = []
study_orders = []
for number in (1, 2, 3):
    path = folder / f"Titova_etal_2013_Figure{number}.csv"
    with path.open(newline="") as handle:
        rows = list(csv.DictReader(handle))
    studies = [row for row in rows if row["series_role"] == "study"]
    pooled = [row for row in rows if row["series_role"] == "pooled"]
    study_orders.append([row["source_study"] for row in studies])
    weight_sum = sum(float(row["Study_weight_pct"]) for row in studies)
    weighted_effect = sum(
        float(row["CohenD"]) * float(row["Study_weight_pct"]) for row in studies
    ) / weight_sum
    interval_failures = sum(
        not (
            float(row["CI_lower"])
            <= float(row["CohenD"])
            <= float(row["CI_upper"])
        )
        for row in rows
    )
    pooled_effect = float(pooled[0]["CohenD"]) if len(pooled) == 1 else float("nan")
    outputs.append(
        {
            "figure": number,
            "study_rows": len(studies),
            "pooled_rows": len(pooled),
            "study_order_matches_figure1": "",  # filled after all panels are read
            "study_weight_sum_pct": f"{weight_sum:.2f}",
            "weight_sum_within_printed_rounding": abs(weight_sum - 100) <= 0.04,
            "effects_outside_printed_CI": interval_failures,
            "weighted_mean_of_printed_study_effects": f"{weighted_effect:.4f}",
            "printed_pooled_effect": f"{pooled_effect:.2f}",
            "weighted_minus_printed": f"{weighted_effect - pooled_effect:+.4f}",
        }
    )

for entry, order in zip(outputs, study_orders):
    entry["study_order_matches_figure1"] = order == study_orders[0]

out = folder / "reference_tables" / "Titova_etal_2013_forest_plot_internal_check.csv"
with out.open("w", newline="") as handle:
    writer = csv.DictWriter(handle, fieldnames=outputs[0].keys())
    writer.writeheader()
    writer.writerows(outputs)
print(out)
