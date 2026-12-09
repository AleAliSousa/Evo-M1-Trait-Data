# Kojima__1990_audiogram

**Kojima, S. (1990). Comparison of auditory functions in the chimpanzee and human. *Folia Primatologica*, 55(2), 62–72. https://doi.org/10.1159/000156501**

One item, 28 rows, all primary.

## What this item is

Absolute pure-tone thresholds (dB SPL) by frequency — the audiogram — for two chimpanzees (Pen, female, 7 years; Popo, female, 5 years) and one human (S.K., male, 42 years), digitised from the 800-ms equal-reaction-time contour of **Fig. 2** (printed p. 65). 10 tested frequencies per chimpanzee (0.125–32 kHz, octave steps plus 24 kHz), 8 per human (0.125–16 kHz).

The paper has **no tables**; all quantitative data are in figures. The 800-ms contour IS the absolute threshold by the paper's own definition: "threshold is defined as the SPL at the mean reaction time of 800 ms" (p. 63). The other contours in Fig. 2 (250, 300, 400, 500, 600 ms) are equal-loudness functions — a different measure — and are not built in this item.

## Sheet condition (candidate L06) — met

The candidates sheet marks L06 conditional: "Extract the chimpanzee/human auditory thresholds only if full curves or task detail are needed. Template if a full curve is needed: Heffner_Masterton_1980 (L01)"; "Check before building: Same compilation-dependency rule as L01". The owner's Dec 9, 2026 instruction to run the build-then-register cycle for the remaining in-hand candidates treats the condition as met, and the full curve is the item: the chimpanzee audiogram is new primary data (see "Compilation check" below). The build follows the Heffner_Masterton_1980 template: calibration CSV, digitisation-check image, replot script + PNG, internal-check script against text-stated values.

## Digitisation method

- PDF p. 4 (printed p. 65) rendered at 300 dpi; axes calibrated per panel by least squares on the printed ticks (see `reference_tables/Kojima__1990_audiogram_calibration.csv`):
  - Pen: dB = −0.15064·y + 162.419 (max residual 0.25 dB); log2(kHz) = 0.015154·x − 8.9101 (max residual 0.030 octaves).
  - Popo: dB = −0.15146·y + 163.263 (max residual 0.21 dB); log2(kHz) = 0.015329·x − 21.9966 (max residual 0.034 octaves).
  - S.K.: dB = −0.15256·y + 325.903 (max residual 0.18 dB); log2(kHz) = 0.015619·x − 22.6859 (max residual 0.080 octaves).
- At each tested frequency (the tick column), the contour was sampled as the bottom-most dark run of pixels in the column, with a local linear fit over ±6 px (iterative worst-point rejection at 4 dB) evaluated at the tick column. The bottom-most run is the 800-ms contour, which is the lowest contour in each panel.
- The 24 kHz point has no printed tick (the "24" label sits on a second line between the 16 and 32 kHz ticks); its x comes from the log2 fit. `frequency_kHz_read_from_x` equals the nominal frequency by construction (the sampling column is the tick column).
- Reading precision: 1 dB on flat segments, 2 dB on the human 8/16 kHz rises, 4 dB on the steep chimp 24/32 kHz rises (local slope > 1 dB/px).
- The digitisation-check image (`reference_tables/Kojima__1990_audiogram_digitisation_check.png`) circles all 28 sampled points on the figure; each circle sits on the 800-ms contour. The replot (`Kojima__1990_audiogram_replot.png`) reproduces the three 800-ms contours and matches the printed figure's shapes (W-shaped chimp curves with minima at 8 kHz; U-shaped human curve flat at ~3 dB from 0.5–4 kHz).

## Values (dB SPL)

| kHz | Pen | Popo | S.K. |
|-----|-----|------|------|
| 0.125 | 44.5 | 54.5 | 34.0 |
| 0.25 | 25.3 | 35.8 | 14.5 |
| 0.5 | 12.7 | 16.1 | 3.3 |
| 1 | 13.6 | 5.2 | 3.2 |
| 2 | 21.9 | 12.4 | 3.2 |
| 4 | 22.9 | 22.1 | 3.9 |
| 8 | 4.6 | −3.1 | 23.0 |
| 16 | 11.0 | 14.5 | 72.9 |
| 24 | 35.8 | 31.1 | — |
| 32 | 83.3 | 80.3 | — |

## Compilation check

The compiled dataset (2026-12-04 build, 185,211 rows) holds **zero Kojima rows** and **no Pan troglodytes Hearing_range row** — no value in this item is already carried. Summary hearing limits for the chimpanzee are held through compilations (as in L01, where the summary limits were already held through Koay et al. 1998 Fig. 7 and the Heffner & Heffner reviews while the full original curves were built anyway), but the full original curves are new primary data, exactly as in L01. All 28 rows are `primary`.

## Anomalies and decisions

- **Pen 0.125 kHz (44.5 dB):** the contour label "800" overlaps the contour's left end at this column; two sampled columns read the label glyph (68/84 dB). The outlier rule rejected both; the value is the local fit over the 8 clean columns. Documented in the snapshot's `digitisation_note`.
- **"Detect 32-kHz tones at 90 dB" (text, p. 66):** this is a suprathreshold statement — 90 dB was the maximum stimulus used — not a 90 dB threshold. The digitised thresholds (83.3 / 80.3 dB) sit below 90 dB, as expected. Not a discrepancy.
- **2–4 kHz loss "10- to 20-dB" (text, p. 66):** the digitised elevations above the 1-kHz threshold are 8.3/9.3 dB (Pen) and 7.2/16.9 dB (Popo); above the 8-kHz minimum they are 17.3/18.3 dB (Pen) and 15.5/25.2 dB (Popo). The text's range is a rounded summary; the internal check uses the 1-kHz reference with a ±5 dB tolerance and passes.
- **Fig. 2's x-axis "24" label:** printed on a second line between 16 and 32; its x is interpolated from the log2 fit, not a printed tick position.
- **A third chimpanzee, Pan (female, 4 years, naive),** appears only in experiment 3 (frequency discrimination) and has no audiogram in Fig. 2.
- No numeric bounds invented; misprints kept as printed (none found in Fig. 2).

## Checks

- In-reader checks (message/warning only): subject row counts 10/10/8; all thresholds inside the plotted axis range (−10 to 90 dB SPL); digitised minimum at 8 kHz for both chimpanzees; human minimum in the 0.5–4 kHz band and flat; chimpanzees more sensitive than the human at 16 kHz and less sensitive at 0.125 kHz; 32-kHz thresholds below 90 dB.
- Internal check (`internal_checks/Kojima__1990_audiogram_internal_check.R` + `.csv`): digitised values against the five text-stated facts (best frequency 8 kHz; 32-kHz detection at 90 dB; 2–4 kHz loss 10–20 dB; human most sensitive 0.5–4 kHz; chimpanzees more sensitive above 8 kHz, less below 250 Hz) — all pass.

## Files

- `Kojima__1990_audiogram.R` — reader (snapshot → analysis CSV)
- `Kojima__1990_audiogram.csv` — analysis file (28 rows; built by the reader)
- `Kojima__1990_audiogram_snapshot.csv` — frozen digitisation (manual; frozen)
- `Kojima__1990_audiogram_replot.R` / `.png` — replot of the three 800-ms contours
- `reference_tables/Kojima__1990_audiogram_definitions.csv` — variable definitions
- `reference_tables/Kojima__1990_audiogram_species_key_proposed.csv` — species key
- `reference_tables/Kojima__1990_audiogram_calibration.csv` — axis calibrations
- `reference_tables/Kojima__1990_audiogram_digitisation_check.png` — sampled points circled on Fig. 2
- `internal_checks/Kojima__1990_audiogram_internal_check.R` / `.csv` — text-stated value checks

## Not built

- Fig. 1 (example intensity–reaction-time functions for one subject at 1 kHz; the underlying data of Fig. 2's contours, not a threshold table).
- Fig. 3 (ear-canal resonance traces).
- Figs. 4–7 (frequency- and intensity-difference thresholds; Fig. 5 ΔF and Fig. 7 ΔI plot per-subject thresholds as points — possible future items).
- The 250–600 ms equal-loudness contours of Fig. 2 (different measure from the audiogram).

## Validation

Expected: PASS everywhere except the pre-registration pair (`registry_row` FAIL, `tsv` FAIL) and the `errata` SKIP (no errata file).
