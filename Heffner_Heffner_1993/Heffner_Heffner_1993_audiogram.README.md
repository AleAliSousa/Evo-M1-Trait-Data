# Heffner_Heffner_1993_audiogram

Heffner, R. S., & Heffner, H. E. (1993). Degenerate hearing and sound localization in naked mole rats (Heterocephalus glaber), with an overview of central auditory structures. Journal of Comparative Neurology, 331(3), 418–433. https://doi.org/10.1002/cne.903310311

## What this item is

The naked mole-rat pure-tone audiogram from **Figure 2** (printed p. 422): absolute thresholds (dB SPL re 20 µPa) for the four individual animals (A, B, C, D) at 13 frequencies from 8 Hz to 16 kHz. The paper prints no table of the audiogram; the figure is the only source. Threshold = the lowest intensity at which the animal's corrected detection rate was 0.50 (Methods, pp. 419–420); tones were pulsed (400 ms on, 100 ms off, five pulses).

**52 rows, all primary** — every value was first published in this paper.

## Sheet condition

The candidates sheet (row L04) asked for this item conditionally: "Obtain the naked-mole-rat article only if the original audiogram or sound-localization measures are needed. Template if a full curve is needed: Heffner_Masterton_1980 (L01)." The condition is treated as met on the same basis as Kojima 1990 and the other Heffner hearing papers (owner's Dec 9, 2026 build-then-register instruction; PDF supplied by the owner Dec 9, 2026). The full curve is built, following the L01 template pattern.

## Digitisation

Values were digitised from the **page image** of Fig. 2 (600-dpi render of printed p. 422), never from the OCR/text layer. Each letter glyph's centre was measured (component centroids for isolated glyphs; grid-crop inspection for merged glyphs) and converted through least-squares axis calibrations fitted to the printed ticks:

- x: log2(Hz) = −21.0339 + 0.007877·x_px (max residual 0.022 octaves)
- y: dB = 194.684 − 0.118905·y_px (max residual 0.17 dB)

Calibration evidence is in `reference_tables/Heffner_Heffner_1993_audiogram_calibration.csv`; the frozen point set is `Heffner_Heffner_1993_audiogram_snapshot.csv`; `reference_tables/Heffner_Heffner_1993_audiogram_digitisation_check.png` overlays the digitised points on the figure — all 52 circles sit on their printed letters. Reading precision is carried per row (1 dB isolated, 2 dB merged, 3 dB for the 11.2 kHz B letter; see Anomalies).

The drawn line and its dots in Fig. 2 are the **mean audiogram** and are not extracted (Heffner_Masterton_1980 precedent); only the letters are data points.

## Compilation check (no double-counting)

The compiled dataset holds the naked mole rat's summary hearing limits **second-hand**: Audible_freq_low_60dB = 0.065 kHz and Audible_freq_high_60dB = 11.484417 kHz via Heffner_Heffner_1992_c Table I (the high limit also via Koay_etal_1998_Figure6), plus a derived Hearing_range of 7.465022 octaves. This item is the **primary source** for the full curve, which is held nowhere else; the summary limits are not re-built here as rows (the item is the per-animal curve, not the summary statistics).

## Anomalies and decisions

1. **Methods vs figure frequency set.** The Methods (p. 420) state tones "in octave steps from 8 Hz to 8,000 Hz with an additional threshold determined at 11,200 Hz" and never mention 16 kHz, but Fig. 2 plots three letter clusters right of 4 kHz and the Results (p. 422) state the animals "responded to frequencies from 8 Hz to 16 kHz". The build follows the figure and Results: 13 frequencies (…, 8000, **11200, 16000** Hz). The 11,200 Hz column has no printed tick; its letters sit at the position the x-axis fit predicts for 11.2 kHz.
2. **The 11.2 kHz B letter.** The 12 glyphs right of 4 kHz group visually 5+3+4. The fourth 11.2 kHz glyph is the "right B" at (4393, 1233) = 48.0 dB, printed down at 8-kHz height. Evidence: the glyph count right of 4 kHz is exactly 12 (4 animals × 3 frequencies); its x-position is +15 px from the fitted 11.2 kHz position vs +78 px from the 8 kHz tick, while the "bottom B" at (4330, 1305) is +14 px from the 8 kHz tick and is the 8 kHz B; and curve smoothness (B: 4 kHz 31.0 → 8 kHz 39.4 → 11.2 kHz 48.0 → 16 kHz 90.4 dB). This row carries reading precision 3 dB.
3. **Stated high-frequency limit (12.8 kHz) not reproduced.** The digitised mean curve crosses 60 dB at ≈ 11.7 kHz; the mean of the individual crossings is ≈ 11.5 kHz. The compiled dataset's second-hand value (11.484417 kHz) is close to the individual-crossing mean, so the authors presumably computed 12.8 kHz from the raw thresholds or from the Fig. 12 averaged curve rather than from the Fig. 2 letters. The reader brackets the limit (58.0 dB at 11.2 kHz, 88.5 dB at 16 kHz) and warns on the interpolation; the internal check records the interpolation as a documented FALSE. Nothing is adjusted.
4. **C is the least sensitive animal in the midrange** and its own minimum sits at 2 kHz, not 4 kHz — as printed; the *mean* minimum is at 4 kHz, as the text states.
5. The four 16 kHz letters straddle the 90 dB tick (centres read 86.7–90.4 dB); carried as read.

## Checks

In-reader checks (message/warning only, nothing written to file): row counts 13/13/13/13; mean at 4 kHz = 35.9 dB vs the text's 35 dB; mean minimum at 4 kHz; interpolated low limit 66.3 Hz vs the text's 65 Hz; high limit bracketed; midrange means 39.4–45.4 dB vs "around 40 dB". One expected warning: the 12.8 kHz interpolation (Anomaly 3).

Internal checks (`internal_checks/Heffner_Heffner_1993_audiogram_internal_check.csv`): 7 checks, 6 pass; the one FALSE is the documented 12.8 kHz interpolation discrepancy (Anomaly 3), recorded openly rather than hidden.

## Validation

`validate_dataset_item()` could **not** be run for this build: a system security notice (Dec 9, 2026) blocks use of the repo clone's `_tools/dataset_builder/load_dataset_builder.R`. Per standing instructions this was not routed around. The reader itself was run directly on the VM and regenerates the built CSV byte-identically from the frozen snapshot. The pre-registration profile seen in comparable builds (FAIL only on the withheld public TSV) is **not** claimed as this build's result; validation must be completed at registration.

## Files

- `Heffner_Heffner_1993_audiogram.R` — reader (snapshot → built CSV; does not emit the public TSV)
- `Heffner_Heffner_1993_audiogram.csv` — built item, 52 rows
- `Heffner_Heffner_1993_audiogram_snapshot.csv` — frozen digitisation, 52 points
- `Heffner_Heffner_1993_audiogram_replot.R` / `.png` — replot of the built CSV
- `reference_tables/` — calibration CSV, definitions CSV, species key, digitisation-check PNG
- `internal_checks/` — internal check R script + results CSV

## Not built from this figure

The mean audiogram line/dots (see Digitisation). Figure 12's compilation audiograms and Figure 13's cross-species plot are compilations of other work and are not built anywhere in this folder.
