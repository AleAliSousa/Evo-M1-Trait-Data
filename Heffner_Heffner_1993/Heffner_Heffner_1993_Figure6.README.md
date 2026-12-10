# Heffner_Heffner_1993_Figure6

Heffner, R. S., & Heffner, H. E. (1993). Degenerate hearing and sound localization in naked mole rats (Heterocephalus glaber), with an overview of central auditory structures. Journal of Comparative Neurology, 331(3), 418–433. https://doi.org/10.1002/cne.903310311

## What this item is

Sound localization as a function of the angle of separation from **Figure 6** (printed p. 424): performance (Hits − FA·Hits) for the four naked mole rats (A–D) at each tested angle, in two panels — panel A, a train of three 700 ms noise bursts (30 points at 6–180°); panel B, a single 400 ms noise burst (20 points at 30–180°). Not every animal is plotted at every angle.

**50 rows, all primary.**

## Sheet condition

Built under the same L04 condition as the audiogram item (see the folder README): the sheet's primary-data field names sound localisation among the paper's measures. Modular; can be dropped at registration.

## Compilation check

The compiled dataset holds a naked mole rat Sound_localization_threshold of 63° **second-hand** via Heffner_etal_1994_c Table 1. It matches this paper's stated average for the single 400 ms burst (63°, text p. 424); this item is its primary source. The threshold itself is a text statement, not a figure row, and is not re-built as a row.

## Digitisation

From the **page image** of Fig. 6 (printed p. 424), never the OCR layer. The x axis is **linear** in angle (least squares on the eight printed ticks: angle = −329.80 + 0.11325·x_px, max residual 0.2°); each panel has its own y calibration (A: performance = (1676.5 − y)/870; B: (2826.5 − y)/874). The solid lines join the per-angle means and the filled dots in panel B are those means — neither is extracted; the letters are the data. Calibration evidence: `reference_tables/Heffner_Heffner_1993_Figure6_calibration.csv`; frozen points: `Heffner_Heffner_1993_Figure6_snapshot.csv`; overlay check: `reference_tables/Heffner_Heffner_1993_Figure6_digitisation_check.png`. Reading precision 0.02 isolated, 0.03 stacked/merged, 0.05 for the panel A letters at 120°/180° (Anomaly 2).

## Anomalies and decisions

1. **Smallest panel A angle.** The leftmost cluster's centre reads 6.1° on the calibrated axis; the text does not state this angle. It is carried as the nominal 6° with the basis flagged in the snapshot and definitions ("angle cluster at the printed tick series").
2. **Panel A letters at 120°/180°** are typeset in stacked pairs offset above/below the mean line; the A/D centres read ≈ 1.00 (at/above the axis top). Carried as printed with precision 0.05; each pair's mean sits at the line's height, and the recomputed panel A threshold (28.1° vs the text's 28°) validates the panel as a whole.
3. **Panel B mean dot at 45°.** The printed dot (digitised at 0.269, not extracted) does not equal the mean of the three plotted letters (0.361). It equals the mean of the C and B letters alone (0.271), or of all four animals with A at 0.0 — no A letter is plotted at 45° in panel B. The 80° dot (0.675) does match the four-letter mean (0.680). Recorded in the internal checks; the letters govern.
4. **C at 20° in panel A reads 0.077** — a genuine outlier as printed (C is at chance at 20° while the other animals are ≥ 0.53); it is required for the recomputed 28° threshold to come out right, which corroborates the reading.

## Checks

In-reader checks all pass with no warnings: recomputed mean-curve 0.50 crossings are 28.1° (panel A; text 28°) and 63.5° (panel B; text 63°) — these validate the whole digitisation, including Anomaly 4. Internal checks (`internal_checks/Heffner_Heffner_1993_Figure6_internal_check.csv`): 5 checks, all pass (the 45° dot check is recorded as "documented" — see Anomaly 3).

## Validation

`validate_dataset_item()` could **not** be run: a system security notice (Dec 9, 2026) blocks use of the repo clone's `_tools/dataset_builder/load_dataset_builder.R`, and this was not routed around. The reader was run directly on the VM and regenerates the built CSV byte-identically from the frozen snapshot. Validation must be completed at registration; no pre-registration profile is claimed for this build.

## Files

- `Heffner_Heffner_1993_Figure6.R` — reader (does not emit the public TSV)
- `Heffner_Heffner_1993_Figure6.csv` — built item, 50 rows
- `Heffner_Heffner_1993_Figure6_snapshot.csv` — frozen digitisation, 50 points
- `Heffner_Heffner_1993_Figure6_replot.R` / `.png` (two panels, with mean lines)
- `reference_tables/` — calibration CSV, definitions CSV, species key, digitisation-check PNG
- `internal_checks/` — internal check R script + results CSV
