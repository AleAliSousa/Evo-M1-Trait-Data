"""Cross-item check; writes only its comparison CSV, not item data or merges."""
import csv
from pathlib import Path
from statistics import mean

folder = Path(__file__).resolve().parent


def read(name):
    with (folder / name).open(newline="") as stream:
        return list(csv.DictReader(stream))


table1 = read("Barks_etal_2014_TABLE1.csv")
via = read("Barks_etal_2014_unpublishedviaDeCasien.csv")
by_specimen = {int(row["specimen_number"]): row for row in table1}
assert len(via) == 33
whole_brain_differences = []
for row in via:
    table_row = by_specimen[int(row["barks_table1_specimen_number"])]
    whole_brain_differences.append(
        float(row["brain_volume_mm3"]) / 1000 - float(table_row["Brain volume (cm3)"])
    )
assert max(abs(value) for value in whole_brain_differences) <= 0.051

measures = {
    "Cerebellum_mm3": "cerebellum_mm3",
    "Neocortex_GMWM_mm3": "neocortex_GMWM_mm3",
    "Neocortex_GM_mm3": "neocortex_GM_mm3",
    "Striatum_mm3": "striatum_mm3",
    "Hippocampus_mm3": "hippocampus_mm3",
    "Amygdala_mm3": "amygdala_mm3",
    "Insula_mm3": "insula_GM_mm3",
}


def adult_mountain(row):
    age = by_specimen[int(row["barks_table1_specimen_number"])]["Age (years)"]
    if age == "Adult":
        return True
    try:
        return float(age) > 10
    except ValueError:
        return False


out = []
for figure, expected_n in (("4A", {"Gorilla beringei": 15, "Gorilla gorilla": 18}),
                           ("5A", {"Gorilla beringei": 7, "Gorilla gorilla": 18})):
    for item in read(f"Barks_etal_2014_Fig{figure}.csv"):
        species = item["Species"]
        rows = [row for row in via if row["species"] == species or
                (species == "Gorilla gorilla" and row["species"] == "Gorilla gorilla gorilla")]
        if figure == "5A" and species == "Gorilla beringei":
            rows = [row for row in rows if adult_mountain(row)]
        # The paper treats its G. gorilla cohort as adult; retain all recovered
        # western records, including the age-8 specimen, for this comparison.
        for figure_column, via_column in measures.items():
            values = [float(row[via_column]) for row in rows
                      if row[via_column] not in ("", "NA")]
            via_mean = mean(values)
            figure_value = float(item[figure_column])
            out.append({
                "figure": figure, "species": species, "measure": figure_column,
                "figure_mean_mm3": round(figure_value, 1),
                "viaDeCasien_mean_mm3": round(via_mean, 1),
                "viaDeCasien_n": len(values), "paper_figure_n": expected_n[species],
                "figure_minus_via_pct": round(100 * (figure_value / via_mean - 1), 2),
            })

output = folder / "Barks_etal_2014_internal_check.csv"
with output.open("w", newline="") as stream:
    writer = csv.DictWriter(stream, fieldnames=list(out[0]))
    writer.writeheader()
    writer.writerows(out)
print(f"Table 1 whole-brain identity: 33 specimens; max absolute difference "
      f"{max(abs(value) for value in whole_brain_differences):.3f} cm3")
print(f"Wrote {len(out)} figure-versus-later-supplement comparisons to {output}")
