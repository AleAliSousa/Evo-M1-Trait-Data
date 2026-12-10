# Heffner_Heffner_1993_Figure4

Heffner, R. S., & Heffner, H. E. (1993). Degenerate hearing and sound localization in naked mole rats (Heterocephalus glaber), with an overview of central auditory structures. Journal of Comparative Neurology, 331(3), 418–433. https://doi.org/10.1002/cne.903310311

## What this item is

Sound localization as a function of burst duration from **Figure 4** (printed p. 423): performance (Hits − FA·Hits) for a single noise burst with the loudspeakers separated by 180°, at nine durations (100–1000 ms; no 900 ms point is plotted), for the four naked mole rats (A–D).

**36 rows, all primary.**

## Sheet condition

Built under the same L04 condition as the audiogram item (see the folder README): the sheet's primary-data field names sound localisation among the paper's measures. Modular; can be dropped at registration.

## Digitisation

From the **page image** of Fig. 4 (printed p. 423), never the OCR layer. Calibrations from the printed ticks: performance = 5.4747 − 0.0009854·y_px (max residual 0.004); duration = −783.5 + 0.4878·x_px (max residual 3 ms). The dashed chance line digitises at 0.352 on the same calibration and is not data. Calibration evidence: `reference_tables/Heffner_Heffner_1993_Figure4_calibration.csv`; frozen points: `Heffner_Heffner_1993_Figure4_snapshot.csv`; overlay check: `reference_tables/Heffner_Heffner_1993_Figure4_digitisation_check.png`. Reading precision 0.02 isolated, 0.03 where letters merge with each other or the connecting lines.

## Anomalies and decisions

None beyond reading precision. All text statements check out: every performance at ≥ 700 ms exceeds 0.80 (min 0.824); A and C are below chance at 100/200 ms; B (0.529) and D (0.375, marginal against the 0.352 chance line, within reading precision) are above chance at 100 ms — matching the text and caption.

## Checks

In-reader checks all pass with no warnings. Internal checks (`internal_checks/Heffner_Heffner_1993_Figure4_internal_check.csv`): 4 checks, all pass.

## Validation

`validate_dataset_item()` could **not** be run: a system security notice (Dec 9, 2026) blocks use of the repo clone's `_tools/dataset_builder/load_dataset_builder.R`, and this was not routed around. The reader was run directly on the VM and regenerates the built CSV byte-identically from the frozen snapshot. Validation must be completed at registration; no pre-registration profile is claimed for this build.

## Files

- `Heffner_Heffner_1993_Figure4.R` — reader (does not emit the public TSV)
- `Heffner_Heffner_1993_Figure4.csv` — built item, 36 rows
- `Heffner_Heffner_1993_Figure4_snapshot.csv` — frozen digitisation, 36 points
- `Heffner_Heffner_1993_Figure4_replot.R` / `.png`
- `reference_tables/` — calibration CSV, definitions CSV, species key, digitisation-check PNG
- `internal_checks/` — internal check R script + results CSV
