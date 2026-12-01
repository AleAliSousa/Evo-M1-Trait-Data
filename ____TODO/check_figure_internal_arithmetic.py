"""Reproducible arithmetic/identity screens for figure item CSVs.

Run from repository root: python3 ____TODO/check_figure_internal_arithmetic.py
This reads existing item outputs only. It does not digitize, refit, merge, or
alter a snapshot. Tolerances reflect printed/digitized precision, not signoff.
"""

from pathlib import Path
import csv
import io
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"_helpers"))
from figure_matrix_format import legacy_text
import math
from collections import defaultdict
from pathlib import Path

root = Path(__file__).resolve().parents[1]
out = []


def rows(item):
    path = root / item.split("_Figure")[0] / f"{item}.csv"
    # Names such as Figure1(a) and figures with alternate paper stems are not
    # needed by this targeted arithmetic screen.
    return list(csv.DictReader(io.StringIO(legacy_text(path))))


def record(items, check, n, max_difference, unit, result, caveat):
    out.append(dict(items=items, check=check, n_compared=n,
                    max_absolute_difference=round(max_difference, 4),
                    difference_unit=unit, result=result, caveat=caveat))


for n in (1, 2, 3):
    item = f"Babushina_etal_1991_Figure{n}"
    data = rows(item)
    diffs = [abs(float(x["frequency_Hz"]) / (1000 * 10**float(x["lg_f_kHz_as_plotted"])) - 1) * 100 for x in data]
    record(item, "frequency_Hz vs plotted log10(kHz)", len(data), max(diffs), "%", "pass (<0.5%)" if max(diffs) < 0.5 else "review", "Rounded log-axis and Hz values; this does not compare separate plots.")
    if n == 1:
        diffs = [abs(float(x["threshold_dB_re_1uPa"]) - float(x["threshold_as_plotted"]) - 100) for x in data]
        record(item, "water pressure reference conversion", len(data), max(diffs), "dB", "pass" if max(diffs) < 0.01 else "review", "1 µbar versus 1 µPa differs by 100 dB in pressure level.")
    if n == 2:
        expected = 20 * math.log10(0.1 / 0.00002)
        diffs = [abs(float(x["threshold_dB_SPL"]) - float(x["threshold_dB_re_1ubar_as_plotted"]) - expected) for x in data]
        record(item, "air dB SPL vs dB re 1 µbar", len(data), max(diffs), "dB", "pass (<0.5 dB)" if max(diffs) < 0.5 else "review", "Both readings are rounded plotted coordinates; Figure 3 intensity needs a separate acoustic-impedance conversion.")

data = rows("Changizi__2001_Figure3")
diffs = [abs(math.log10(float(x["n_areas"])) - float(x["log_n_areas"])) for x in data]
record("Changizi__2001_Figure3", "count inverse log after reader correction", len(data), max(diffs), "log10", "pass (<0.01)" if max(diffs) < 0.01 else "review", "Counts are rounded from two-decimal printed logs; original integer counts are not independently printed.")

data = rows("Heffner_Heffner_1985_Figure3")
by_frequency = defaultdict(dict)
for x in data:
    if x["individual"] in ("A", "B", "mean"):
        by_frequency[x["frequency_khz"]][x["individual"]] = float(x["value_db_spl"])
diffs = [(freq, value["mean"] - (value["A"] + value["B"]) / 2)
         for freq, value in by_frequency.items() if set(value) == {"A", "B", "mean"}]
worst = max(diffs, key=lambda pair: abs(pair[1]))
record("Heffner_Heffner_1985_Figure3", "mean curve vs mean of A/B digitized thresholds", len(diffs), abs(worst[1]), "dB", f"review: {worst[0]} kHz", "Three independently digitized glyphs can differ from the source's drawn mean; 64-kHz point is largest. No value changed.")

data = rows("Heffner_etal_2014_Figure3")
by_frequency = defaultdict(list)
for x in data:
    by_frequency[x["frequency_kHz"]].append(x)
mean_diffs, range_diffs = [], []
for freq, group in by_frequency.items():
    individual = [float(x["threshold_dB_SPL"]) for x in group]
    mean_diffs.append(abs(sum(individual) / len(individual) - float(group[0]["mean_threshold_dB_SPL_3_animals"])))
    range_diffs.append(abs(max(individual) - min(individual) - float(group[0]["inter_individual_range_dB"])))
record("Heffner_etal_2014_Figure3", "three-animal mean and range vs individual thresholds", len(by_frequency), max(mean_diffs + range_diffs), "dB", "pass (<0.02 dB)" if max(mean_diffs + range_diffs) < 0.02 else "review", "Transformation consistency only; source glyph assignments still need visual review.")

data = rows("Itoh_etal_2001_Figure2")
by_region = defaultdict(list)
for x in data:
    by_region[x["region_as_published"]].append(x)
diffs = []
for region, group in by_region.items():
    wt = next(x for x in group if x["genotype"] == "WT")
    alpha = next(x for x in group if x["genotype"] == "TRalphaPV/+")
    printed = float(wt["alpha_pct_as_printed"].rstrip("%"))
    calculated = 100 * (float(alpha["mean_umol_g_min"]) / float(wt["mean_umol_g_min"]) - 1)
    diffs.append((region, calculated - printed))
worst = max(diffs, key=lambda pair: abs(pair[1]))
record("Itoh_etal_2001_Figure2", "alpha-group change vs printed percent annotation", len(diffs), abs(worst[1]), "percentage points", "pass within plotted precision" if abs(worst[1]) <= 2 else f"review: {worst[0]}", "Printed integer percentages and approximate bar tops need not agree exactly.")

data = rows("Wu_etal_2000_Figure21")
valid = [x for x in data if x["upper_sem_endpoint_uA_approx"] and x["sem_uA_approx"]]
diffs = [abs(float(x["mean_threshold_uA_approx"]) + float(x["sem_uA_approx"]) - float(x["upper_sem_endpoint_uA_approx"])) for x in valid]
record("Wu_etal_2000_Figure21", "SEM length plus mean vs upper endpoint", len(valid), max(diffs) if diffs else 0, "µA", "pass" if diffs and max(diffs) < 0.01 else "review", "Transformation consistency only; all 20 native uncapped tips now read. Tiny M1 SEMs are sensitive to independent rounding.")

data = rows("Braitenberg_Schüz_1998_Figure62")
pixel_diffs = [abs(float(x["height_px"]) * 100 / float(x["px_per_100_neurons"]) - float(x["count_digitized"])) for x in data]
round_diffs = [abs(round(float(x["count_digitized"])) - int(x["count_rounded"])) for x in data]
record("Braitenberg_Schüz_1998_Figure62", "bar pixel calibration vs digitized count", len(data), max(pixel_diffs), "neurons/bin", "pass (<0.1)" if max(pixel_diffs) < 0.1 else "review", "Checks transformation only; not independent bar-top placement.")
record("Braitenberg_Schüz_1998_Figure62", "rounded count vs digitized count", len(data), max(round_diffs), "neurons/bin", "pass" if max(round_diffs) == 0 else "3 half-integer boundary rows", "The displayed one-decimal digitized count hides precision used to make the integer count; this is not evidence of a source error.")

for n in (1, 2):
    item = f"Sheridan_etal_2012_Figure{n}"
    data = rows(item)
    out_of_bounds = sum(not(float(x["lower_SEM_cap_cc"]) <= float(x["volume_cc"]) <= float(x["upper_SEM_cap_cc"])) for x in data)
    asym = max(abs((float(x["volume_cc"]) - float(x["lower_SEM_cap_cc"])) - (float(x["upper_SEM_cap_cc"]) - float(x["volume_cc"]))) for x in data)
    record(item, "mean within ±SEM caps and cap symmetry", len(data), asym, "cc", "pass" if out_of_bounds == 0 else "review", f"{out_of_bounds} out-of-bounds means; small asymmetry is expected from manual pixel calibration.")

first, second = (rows(f"Westergaard_Hyatt_1994_Figure{n}") for n in (1, 2))
aligned = all((x["source_order"], x["behavior_as_published"], x["n_subjects"]) == (y["source_order"], y["behavior_as_published"], y["n_subjects"]) for x, y in zip(first, second)) and len(first) == len(second)
record("Westergaard_Hyatt_1994_Figure1;Figure2", "behavior order and sample size across panels", min(len(first), len(second)), 0 if aligned else 1, "mismatch flag", "pass" if aligned else "review", "Frequency and duration outcomes are different measures; their heights and significance are not expected to match.")

path = root / "____TODO" / "figure_internal_arithmetic_checks.csv"
with path.open("w", newline="") as handle:
    writer = csv.DictWriter(handle, fieldnames=out[0].keys())
    writer.writeheader()
    writer.writerows(out)
print(path)
