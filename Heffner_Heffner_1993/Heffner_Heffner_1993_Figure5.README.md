# Heffner_Heffner_1993_Figure5

Heffner, R. S., & Heffner, H. E. (1993). Degenerate hearing and sound localization in naked mole rats (Heterocephalus glaber), with an overview of central auditory structures. Journal of Comparative Neurology, 331(3), 418–433. https://doi.org/10.1002/cne.903310311

## What this item is

The duration × hearing-level retest from **Figure 5** (printed p. 424): sound-localization performance (Hits − FA·Hits) at 180° separation for each of the four naked mole rats, at two burst durations (1.0 s, filled dots; 0.1 s, open dots) and two hearing levels. Each animal was tested at both durations at both levels — the levels are the ones the two durations originally had, swapped between durations (text, pp. 423–424), so they differ per animal: A 18/28 dB, B 19/30 dB, C 19/25 dB, D 23/30 dB (printed under each panel; carried in `hearing_level_dB` with `hearing_level_basis`).

**16 rows, all primary.**

## Sheet condition

Built under the same L04 condition as the audiogram item (see the folder README): the sheet's primary-data field names sound localisation among the paper's measures. Modular; can be dropped at registration.

## Digitisation

From the **page image** of Fig. 5 (printed p. 424), never the OCR layer. Each of the four panels was calibrated from its own printed ticks (performance = (zero_row − y)/scale; max tick residual 0.008). The dashed line in each panel is the .01 level of chance, which varies between individuals with their false-alarm rates (Fig. 5 caption); the digitised panel chance levels (A 0.406, B 0.399, C 0.416, D 0.408) are recorded in the calibration file and used by the checks, but are not data rows. Calibration evidence: `reference_tables/Heffner_Heffner_1993_Figure5_calibration.csv`; frozen points: `Heffner_Heffner_1993_Figure5_snapshot.csv`; overlay check: `reference_tables/Heffner_Heffner_1993_Figure5_digitisation_check.png`. Reading precision 0.02, or 0.03 where a dot overlaps the chance dashes or its connecting line.

## Anomalies and decisions

None beyond reading precision. Two 0.1 s points sit essentially on their panel's chance line (C at 25 dB: 0.405 vs chance 0.416; D at 30 dB: 0.400 vs 0.408) — both read at or below chance within precision, matching the caption's statement that the animals could not localize the 0.1 s burst above chance regardless of intensity. All eight 1.0 s points are ≥ 0.25 above chance.

## Checks

In-reader checks all pass with no warnings. Internal checks (`internal_checks/Heffner_Heffner_1993_Figure5_internal_check.csv`): 4 checks, all pass, including the per-animal hearing-level labels read from the panels.

## Validation

`validate_dataset_item()` could **not** be run: a system security notice (Dec 9, 2026) blocks use of the repo clone's `_tools/dataset_builder/load_dataset_builder.R`, and this was not routed around. The reader was run directly on the VM and regenerates the built CSV byte-identically from the frozen snapshot. Validation must be completed at registration; no pre-registration profile is claimed for this build.

## Files

- `Heffner_Heffner_1993_Figure5.R` — reader (does not emit the public TSV)
- `Heffner_Heffner_1993_Figure5.csv` — built item, 16 rows
- `Heffner_Heffner_1993_Figure5_snapshot.csv` — frozen digitisation, 16 points
- `Heffner_Heffner_1993_Figure5_replot.R` / `.png` (2×2 panels)
- `reference_tables/` — calibration CSV, definitions CSV, species key, digitisation-check PNG
- `internal_checks/` — internal check R script + results CSV
