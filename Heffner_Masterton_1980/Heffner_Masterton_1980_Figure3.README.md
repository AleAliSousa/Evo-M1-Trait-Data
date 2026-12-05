# Heffner_Masterton_1980_Figure3

Heffner, H., & Masterton, B. (1980). Hearing in Glires: Domestic rabbit, cotton rat, feral house mouse, and kangaroo rat. *Journal of the Acoustical Society of America*, 68(6), 1584–1599. https://doi.org/10.1121/1.385213

**Item full original title:** FIG. 3 Audiograms of three feral house mice (Mus musculus). Query indicates incomplete estimation of threshold for mouse C at 2 kHz. Mouse C was also tested at 3.3 kHz.

## What this item is
Fig. 3, printed p. 1588 (PDF p. 5): one row per printed letter, i.e. one animal's absolute pure-tone threshold at one tested frequency (mice A, B and C; 20 letters, 2–91 kHz). Built 2026-12-03 for primary-data candidate L01 (original audiogram curves); the summary limits were already held through compilations (e.g. Koay et al. 1998 Fig. 7, Heffner & Heffner reviews).

## Files
| File | Role |
|---|---|
| `Heffner_Masterton_1980.pdf` | Source (author-hosted scan; provenance in the paper README) |
| `Heffner_Masterton_1980_Figure3_snapshot.csv` | Frozen digitisation (constructed snapshot; canonical figure-matrix columns) |
| `Heffner_Masterton_1980_Figure3.R` | Reader: snapshot → `Heffner_Masterton_1980_Figure3.csv` + public TSV `10.1121%2F1.385213_Figure3.tsv` |
| `internal_checks/Heffner_Masterton_1980_Figure3_internal_check.R` | Cross-item check: digitised letters vs values stated in the text |
| `internal_checks/Heffner_Masterton_1980_Figure3_internal_check.csv` | Its result, one row per check |
| `Heffner_Masterton_1980_Figure3_replot.R` / `_replot.png` | Visual check: letters replotted from the analysis CSV (no extraction, no fitting) |
| `reference_tables/Heffner_Masterton_1980_Figure3_calibration.csv` | Axis ticks used for calibration, fitted lines and residuals |
| `reference_tables/Heffner_Masterton_1980_Figure3_digitisation_check.png` | Source crop with every extracted centre circled and labelled |
| `reference_tables/Heffner_Masterton_1980_Figure3_definitions.csv` | Column definitions |

## Method
- Embedded 300-ppi scan of the PDF page (no resampling). Axes calibrated by least squares on the printed ticks: y linear in dB, x linear in log2(kHz).
- Each letter's centre (centre of mass of the glyph) is the threshold. Where a letter touches the drawn line or another letter, its centre was placed by eye (noted in `digitisation_note`).
- `frequency_kHz` is the tested frequency: the nearest axis tick, or the value the caption or text gives for points between ticks (rabbit 45/50 kHz; mouse C 3.3 kHz; 76 and 91 kHz; kangaroo rat 50 Hz and 62 kHz). Letters printed side by side at one frequency are offset on purpose, so `frequency_kHz_read_from_x` is kept only as evidence.
- Not extracted: the drawn mean line and its dots.
- Reading precision is about ±1 dB. This is extraction precision, not biological uncertainty.

## Table checks
**In the reader:** none. The figure has no printed total or other relation that its own letters can check, so the reader has no `table_checks`.

**Cross-item check in `internal_checks/Heffner_Masterton_1980_Figure3_internal_check.R` (writes `Heffner_Masterton_1980_Figure3_internal_check.csv`):** 5 checks, 5 pass, 0 mismatch. It compares the digitised letters with values stated in the text (p. 1588); observed = digitised, printed = stated. The checks are reported and do not stop the script.

| Check | Stated | Digitised | Tolerance | Result |
|---|---|---|---|---|
| 16 kHz lowest | -11 | -10.6 | 1 | **pass** |
| 16 kHz highest | -7 | -7.0 | 1 | **pass** |
| 91 kHz A | 58 | 56.2 | 2 | **pass** |
| 91 kHz B | 58 | 56.2 | 2 | **pass** |
| 2 kHz C | 70 | 71.5 | 2 | **pass** |

R run 2026-12-05 (outputs byte-identical to the Python mirror).

## Status
- **R run 2026-12-05.** The CSV, public TSV and replot PNG come from a Python parity of `Heffner_Masterton_1980_Figure3.R` / `_replot.R` (Cowork has no R). Run `Rscript Heffner_Masterton_1980/Heffner_Masterton_1980_Figure3.R` and `Rscript Heffner_Masterton_1980/Heffner_Masterton_1980_Figure3_replot.R`, then `_tools/file_list.R`.
- The reader calls neither `format_figure_outputs()` nor the layout registry. It writes canonical column names directly. Add the item to `figure_matrix_layout.json` if the format check should cover it.
- Species: the binomial is read from the figure title. Proposed `_keys/General/species_key.csv` rows are in `reference_tables/Heffner_Masterton_1980_species_key_proposed.csv`.
- **Human visual check of the snapshot: pending.** Compare `reference_tables/Heffner_Masterton_1980_Figure3_digitisation_check.png` with the PDF page.
