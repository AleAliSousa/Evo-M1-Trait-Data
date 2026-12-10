# Heffner_Heffner_1990_Figures1-2

**Heffner, R. S., & Heffner, H. E. (1990). Hearing in domestic pigs (*Sus scrofa*) and goats (*Capra hircus*). *Hearing Research*, 48(3), 231–240. https://doi.org/10.1016/0378-5955(90)90063-U**

One item, 58 rows, all primary (57 thresholds + 1 no-response row).

## What this item is

Absolute pure-tone thresholds (dB re 20 µN/m², i.e. dB SPL re 20 µPa) by frequency — the audiograms — for three pigs (Fig. 1, printed p. 233) and two goats (Fig. 2, printed p. 234), digitised from the **letter symbols** of the two figures. The letters are the individual animals; the drawn line and its dots are the mean audiogram and are **not** extracted (Heffner_Masterton_1980 precedent: "The drawn line (mean audiogram) and its dots are not extracted").

Subjects (Methods, pp. 231–232): pigs A, B, C — four-month-old females, breeds Duroc, Hampshire and Yorkshire respectively; goats A, B — six-month-old females, mixed breed. Threshold = the lowest intensity giving a corrected hit rate of 0.50, with intensities stepped in 5 dB (Methods, p. 232). Test frequencies: octave steps 32 Hz–64 kHz plus 45 kHz as an additional frequency.

Pigs were tested at 12 frequencies (32 Hz–45 kHz; no pig responded at 64 kHz and Fig. 1 plots no 64 kHz letters). Goats at 11 (63 Hz–45 kHz; Fig. 2 has no 32 Hz point).

## Sheet condition (candidate L02) — met

The candidates sheet marks L02 conditional: "Extract Figures 1–2 only if pig/goat frequency-response curves are needed; existing compilations hold summary limits. Template if a full curve is needed: Heffner_Masterton_1980 (L01)"; "Check before building: Same compilation-dependency rule as L01". The owner's Dec 9, 2026 instruction to carry on building the list of papers treats the condition as met, and the full curves are the item: the compiled dataset holds the pig/goat summary limits only second-hand (pig high-frequency limit 40.906 kHz, goat 37.30 kHz, via Heffner_Heffner_1992_a Table 1), while the full curves exist nowhere in the compiled dataset. The build follows the Heffner_Masterton_1980 / Kojima_1990 template: calibration CSV, digitisation-check image, replot script + PNG, internal-check script against text-stated values.

## Digitisation method

- PDF pp. 4–5 rendered at 600 dpi; axes calibrated per figure by least squares on the printed ticks (see `reference_tables/Heffner_Heffner_1990_Figures1-2_calibration.csv`):
  - Fig. 1 (pig): dB = 429.2853 − 0.095311·y (max residual 0.24 dB); log2(Hz) = −14.527027 + 0.00805567·x (max residual 0.026 octaves).
  - Fig. 2 (goat): dB = 117.3310 − 0.095697·y (max residual 0.13 dB); log2(Hz) = 1.093359 + 0.00808611·x (max residual 0.018 octaves).
  - The −20 dB major tick coincides with the x-axis line in both figures (label-anchored); 45 kHz carries a minor tick in both figures.
- Letter centres were located by template matching on the renders (templates taken from clean isolated letters in the same figure). The scans tilt ≈ 0.53° (axes rise to the right), so each letter's y was corrected before calibration: y_corr = y + tilt·(x − x_axis_x), tilt 0.00929 (Fig. 1) / 0.00917 (Fig. 2).
- The dots of the printed mean line do **not** coincide with the means of the letter centres (the letters carry small legibility offsets in print), which is why the letters, not the line, are the data.
- Reading precision: 2 dB where the template-match score is ≥ 0.87, 3 dB below it (letters overlapped by a neighbouring series). Letter height on the render is ~40 px ≈ 3.8 dB.
- The digitisation-check image (`reference_tables/Heffner_Heffner_1990_Figures1-2_digitisation_check.png`) circles all 58 letter centres on the two figures; every circle sits on its printed letter. The replot (`Heffner_Heffner_1990_Figures1-2_replot.png`) reproduces the two audiograms from the analysis CSV.

## Values (dB re 20 µN/m²)

Pigs (Fig. 1):

| Hz | A (Duroc) | B (Hampshire) | C (Yorkshire) |
|-----|-----|-----|-----|
| 32 | 76.5 | 64.0 | 73.0 |
| 63 | 48.8 | 37.9 | 45.5 |
| 125 | 33.4 | 29.1 | 35.8 |
| 250 | 22.3 | 12.7 | 18.8 |
| 500 | 20.2 | 5.7 | 20.7 |
| 1000 | 12.3 | 12.9 | 18.7 |
| 2000 | 17.9 | 19.6 | 18.5 |
| 4000 | 17.4 | 5.7 | 19.6 |
| 8000 | 10.8 | 4.6 | 11.0 |
| 16000 | 11.8 | 6.6 | 18.6 |
| 32000 | 22.7 | 20.4 | 29.5 |
| 45000 | 65.9 | 72.5 | no response |

Goats (Fig. 2):

| Hz | A | B |
|-----|-----|-----|
| 63 | 65.4 | 65.8 |
| 125 | 52.2 | 45.0 |
| 250 | 25.4 | 21.6 |
| 500 | 14.1 | 9.9 |
| 1000 | −0.5 | −4.4 |
| 2000 | −6.6 | −14.0 |
| 4000 | −4.9 | −11.1 |
| 8000 | 3.3 | −1.0 |
| 16000 | 7.1 | 9.0 |
| 32000 | 40.2 | 42.0 |
| 45000 | 83.3 | 75.9 |

(Values as built by the reader; 1 decimal.)

## Compilation check

The compiled dataset holds the pig and goat **summary** hearing limits second-hand via Heffner_Heffner_1992_a Table 1 (pig high-frequency limit 40.906 kHz; goat 37.30 kHz — the 1992 compilation's own interpolations of these same data). This item is the primary source for those values and carries the full curves, which are held nowhere else. All 58 rows are `primary`; nothing is double-counted, because the 1992 rows stay secondary there and no curve points are held elsewhere. The Table I item in this folder carries the paper's own summary values (pig 40.5 kHz, goat 37.0 kHz).

## Anomalies and decisions

- **Pig C at 45 kHz is a no-response marker, not a threshold.** The letter is parenthesised in print (Fig. 1 caption: "parentheses indicate no response at that intensity") and the text (p. 233) states pig C was unable to hear 45 kHz at 84 dB. The analysis row carries threshold NA with `response = "no response"`; the snapshot keeps the digitised letter-centre position (81.7 dB) — 2.3 dB below the text's 84 dB, within one letter height (~3.8 dB), the expected placement tolerance for a nominal marker.
- **The stated high-frequency limits (40.5 kHz pig, 37 kHz goat) cannot be reproduced by interpolating the printed letters.** The authors computed the limits from their raw thresholds; the printed letters carry legibility offsets (the mean-line dots likewise do not sit at the letter means). The low-frequency limits *do* reproduce by log-interpolation of the letter means (42.6 vs 42 Hz; 79.2 vs 78 Hz), and all four stated limits are correctly bracketed by the digitised means. The internal check therefore tests bracketing for the high-frequency limits rather than interpolation. This is a property of the printed figure, not a digitisation error: the calibrations are tight (≤ 0.24 dB) and the best-sensitivity means reproduce the text to 0.2–0.7 dB.
- **45 kHz frequency read-back:** the letters at 45 kHz sit slightly left of the minor tick (their `frequency_kHz_read_from_x` ≈ 43.5), a print offset; the nominal 45 kHz (Methods) governs.
- **Pig B is markedly more sensitive than A and C at several frequencies** (e.g. 5.7 dB at 500 Hz against 20.2/20.7, and 5.7 dB at 4 kHz against 17.4/19.6) — as printed; the letters are cleanly separated there in the figure and the matches score ≥ 0.88.

## Checks

- In-reader checks (message/warning only): per-animal row counts 12/12/12 and 11/11; all thresholds inside the plotted axis range (−20 to 90 dB); exactly one no-response row (pig C, 45 kHz); pig mean at 8 kHz and goat mean at 2 kHz against the text (9 / −11 dB, ±2 dB); every animal's minimum at the species' stated best frequency; the four stated 60 dB limits bracketed by the digitised means. All pass.
- Internal check (`internal_checks/Heffner_Heffner_1990_Figures1-2_internal_check.R` + `.csv`): nine text-stated facts — **9 of 9 pass**.

## Files

- `Heffner_Heffner_1990_Figures1-2.R` — reader (snapshot → analysis CSV)
- `Heffner_Heffner_1990_Figures1-2.csv` — analysis file (58 rows; built by the reader)
- `Heffner_Heffner_1990_Figures1-2_snapshot.csv` — frozen digitisation (manual; frozen)
- `Heffner_Heffner_1990_Figures1-2_replot.R` / `.png` — replot of the two audiograms
- `reference_tables/Heffner_Heffner_1990_Figures1-2_definitions.csv` — variable definitions
- `reference_tables/Heffner_Heffner_1990_Figures1-2_species_key_proposed.csv` — species key
- `reference_tables/Heffner_Heffner_1990_Figures1-2_calibration.csv` — axis calibrations
- `reference_tables/Heffner_Heffner_1990_Figures1-2_digitisation_check.png` — letter centres circled on Figs. 1–2
- `internal_checks/Heffner_Heffner_1990_Figures1-2_internal_check.R` / `.csv` — text-stated value checks

## Not built

- Fig. 3 (average audiograms of the five hoofed mammals) — a compilation plot of the Table I species; its pig/goat curves are the means of this item's data and its horse/cattle/sheep curves belong to the earlier sources. Table I is built as the TableI item instead.
- Fig. 4 (interaural distance vs high-frequency limit, 52 species) — a cross-species compilation figure, outside the sheet's Figs. 1–2 scope.
- The drawn mean lines and dots of Figs. 1–2 (see above).

## Validation

Run on the VM against the staged files (no registry passed): **4 PASS** (csv, readme, definitions, frozen_source), **1 FAIL** (tsv — the public TSV is released only at registration), **4 SKIP** (registry_row — no registry passed pre-registration; tsv_name_match; no_trailing_underscore; errata_file_valid — no errata file). This is the expected pre-registration profile.
