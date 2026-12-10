# Heffner_Heffner_1993_Figure3

Heffner, R. S., & Heffner, H. E. (1993). Degenerate hearing and sound localization in naked mole rats (Heterocephalus glaber), with an overview of central auditory structures. Journal of Comparative Neurology, 331(3), 418–433. https://doi.org/10.1002/cne.903310311

## What this item is

Temporal summation (temporal integration) from **Figure 3** (printed p. 423): detection thresholds (dB SPL) for broadband noise bursts (bandpass 200 Hz–12 kHz) of 100, 400, 600 and 1000 ms duration, for the four naked mole rats (A–D) and two chinchillas (*Chinchilla laniger*, A and B) tested as comparison subjects in this study. Chinchillas were tested at 100 and 1000 ms only.

**20 rows, all primary** — both species were measured for this study (Methods, p. 420); the chinchilla points are not a re-plot of earlier work.

## Sheet condition

Built under the same L04 condition as the audiogram item (see the folder README): the sheet's primary-data field names temporal integration among the paper's measures, and the owner supplied the PDF under the Dec 9, 2026 build-then-register instruction. The item is modular and can be dropped at registration without affecting the audiogram item.

## Digitisation

From the **page image** of Fig. 3 (printed p. 423), never the OCR layer. Letter centres measured as for the audiogram; calibration from the printed y ticks: dB = 96.42 − 0.03990·y_px (max residual 0.09 dB). The x axis is categorical (four printed duration columns, unevenly spaced in print), so durations are the printed column labels. Calibration evidence: `reference_tables/Heffner_Heffner_1993_Figure3_calibration.csv`; frozen points: `Heffner_Heffner_1993_Figure3_snapshot.csv`; overlay check: `reference_tables/Heffner_Heffner_1993_Figure3_digitisation_check.png`. Reading precision 1 dB isolated, 2 dB where two letters merge (mole rats B/D at 400 ms, A/C at 600 ms).

## Anomalies and decisions

1. **100 ms sensitivity gap.** The text (p. 423) says the chinchillas were "35–40 dB more sensitive at all durations". The digitised gap at 1000 ms is 34.97 dB (at the rounded edge of the range), but at 100 ms it is 41.9 dB — about 2 dB wider than the text's rounded range. Kept as digitised; the reader warns and the internal check records this row as a documented FALSE. The text's range is a rounded summary, not a per-duration table.
2. Mole-rat improvement 100→1000 ms digitises at 8.8 dB vs the text's 8.5 dB; chinchilla improvement 1.8 dB vs the text's 2 dB — both within reading precision.

## Checks

In-reader checks: row counts (mole rats 4/4/4/4, chinchillas 2/2); the two improvement values and the 1000 ms gap pass; one expected warning (the 100 ms gap, Anomaly 1).

Internal checks (`internal_checks/Heffner_Heffner_1993_Figure3_internal_check.csv`): 5 checks, 4 pass; the one FALSE is the documented 100 ms gap discrepancy.

## Validation

`validate_dataset_item()` could **not** be run: a system security notice (Dec 9, 2026) blocks use of the repo clone's `_tools/dataset_builder/load_dataset_builder.R`, and this was not routed around. The reader was run directly on the VM and regenerates the built CSV byte-identically from the frozen snapshot. Validation must be completed at registration; no pre-registration profile is claimed for this build.

## Files

- `Heffner_Heffner_1993_Figure3.R` — reader (does not emit the public TSV)
- `Heffner_Heffner_1993_Figure3.csv` — built item, 20 rows
- `Heffner_Heffner_1993_Figure3_snapshot.csv` — frozen digitisation, 20 points
- `Heffner_Heffner_1993_Figure3_replot.R` / `.png`
- `reference_tables/` — calibration CSV, definitions CSV, species key (both species), digitisation-check PNG
- `internal_checks/` — internal check R script + results CSV
