# Heffner_Heffner_1985_b_audiogram

**Heffner, R. S., & Heffner, H. E. (1985). Hearing range of the domestic cat. *Hearing Research*, 19(1), 85–88. https://doi.org/10.1016/0378-5955(85)90100-5**

One item, 66 rows: 53 primary (cats A and B, their mean, and the background-noise series) and 13 secondary (the re-plotted Neff & Hind 1955 average audiogram).

## What this item is

Behavioural pure-tone thresholds (dB SPL) by frequency for two domestic cats (A and B), their mean, and the Neff & Hind (1955) average cat audiogram, all digitised from **Fig. 2** (printed p. 87), plus the measured background-noise levels plotted as small dots in the same figure. The paper has **no tables**; all quantitative data are in figures.

The five series in Fig. 2:

| Series | Rows | Role | Content |
|--------|------|------|---------|
| A | 13 | primary | Cat A's thresholds; the letter glyph centre is the value |
| B | 13 | primary | Cat B's thresholds; the letter glyph centre is the value |
| mean | 13 | primary | The two cats' average: filled dots on the connecting line; at 0.125, 4 and 16 kHz no dot is printed (the glyphs are stacked on the line) and the value is the line vertex |
| N | 13 | secondary | Neff & Hind's (1955) average audiogram (3 cats), re-plotted by Heffner & Heffner; letter glyphs 'N' |
| noise | 14 | primary | Background-noise intensity in the test chamber (caption: "Dots indicate measurable background noise intensity"), measured at one-sixth-octave intervals (p. 86) |

The item name carries the suffix **_b** because the registry's `Heffner_Heffner_1985` (rows 492–494) is the same authors' least-weasel paper of 1985; this is the domestic-cat paper.

## Source PDF identity — verified

The supplied PDF (`Heffner-1985-Hearing range of the domestic cat.pdf`) **is** the domestic-cat article: title page "Hearing range of the domestic cat", Rickye S. Heffner & Henry E. Heffner, *Hearing Research* 19 (1985) 85–88, Elsevier; 4 pp.; the PDF's internal PII (0378-5955(85)90100-5) matches the DOI 10.1016/0378-5955(85)90100-5. It is **not** the least-weasel PDF the candidates sheet warned against using.

## Sheet condition (candidate L03) — met

The candidates sheet marks L03 a conditional source request: "Obtain the domestic-cat article for its audiogram only if the curve is needed; do not use the EndNote Heffner 1985 least-weasel PDF. Template if a full curve is needed: Heffner_Masterton_1980 (L01)." The owner's Dec 9, 2026 instruction to run the build-then-register cycle for the remaining in-hand candidates, together with the owner supplying the correct cat PDF, treats the condition as met; the full curve is the item, built on the Heffner_Masterton_1980 template (calibration CSV, digitisation-check image, replot script + PNG, internal-check script against text-stated values).

## Digitisation method

- PDF p. 3 (printed p. 87) rendered at 600 dpi (4500 × 6000); axes calibrated by least squares on the printed ticks (see `reference_tables/Heffner_Heffner_1985_b_audiogram_calibration.csv`):
  - dB = −0.070696·y_px + 121.285 (11 ticks, −20 to 80 dB; max residual 0.12 dB)
  - log2(kHz) = 0.007129·x_px − 8.8060 (10 ticks; max residual 0.016 octaves)
- Point positions are connected-component centroids of the letter glyphs, mean dots and noise dots, with narrow column profiles and template matching for glyphs merged with their connecting lines. The figure's convention was verified against the text before use: the filled dot on the cats' line equals the mean of the A and B glyphs at every frequency (max deviation 0.55 dB over the 13 frequencies), and the glyph readings reproduce the text-stated values (see Checks).
- Reading precision: 1 dB for clean glyph/dot centroids; 2 dB for the Neff & Hind glyphs merged with their connecting line (0.0625, 1, 8 kHz), the line-merged 91 kHz mean dot, and the first noise dot (centred on the y-axis edge).
- The digitisation-check image (`reference_tables/Heffner_Heffner_1985_b_audiogram_digitisation_check.png`) circles all 66 digitised points on Fig. 2. The replot (`Heffner_Heffner_1985_b_audiogram_replot.png`) reproduces all five series and matches the printed figure's shapes.

## Values (dB SPL)

| kHz | A | B | mean | N (Neff & Hind) |
|-----|-----|-----|------|------|
| 0.045 | 76.5 | 72.5 | 74.3 | — |
| 0.063 | 50.0 | 54.7 | 52.4 | 47.5 (at 0.0625) |
| 0.125 | 34.8 | 37.7 | 36.2 | 31.9 |
| 0.25 | 14.7 | 28.5 | 22.0 | 10.1 |
| 0.5 | 2.7 | 11.7 | 7.2 | 7.2 |
| 1 | −5.9 | 11.6 | 3.3 | −3.4 |
| 2 | −1.7 | 2.8 | 0.7 | −9.4 |
| 4 | 1.7 | −0.7 | 0.4 | −13.2 |
| 8 | 2.3 | −10.5 | −4.0 | −17.3 |
| 16 | −2.1 | −4.3 | −3.3 | −10.6 |
| 32 | 4.5 | 0.0 | 2.7 | — |
| 64 | 25.2 | 35.3 | 30.2 | — |
| 91 | 76.3 | 81.4 | 79.4 | — |

Neff & Hind points off the present study's frequency grid: 25.9 kHz → −2.9 dB; 34.9 kHz → −4.6 dB; 48.1 kHz → 14.5 dB; 60 kHz → 32.6 dB.

Background noise (dB SPL, frequency in kHz read from x): 0.029 → 26.8; 0.031 → 23.9; 0.036 → 22.9; 0.040 → 22.1; 0.044 → 18.8; 0.049 → 18.9; 0.055 → 18.0; 0.063 → 16.9; 0.071 → 18.0; 0.080 → 14.7; 0.091 → 14.0; 0.102 → 12.9; 0.114 → 12.6; 0.127 → 10.9. The spacing (≈1/9 to 1/6 octave) matches the paper's statement that ambient noise was measured at one-sixth-octave intervals.

## Compilation / overlap check

The compiled sensory dataset holds exactly **one** Felis catus hearing value traceable to this paper: `Audible_freq_high_60dB.kHz` = 79.579 kHz, carried second-hand via `Koay_etal_1998_Figure6` (secondary, digitised from that figure; study key "heffner1985b"). That is a summary limit derived from this paper's curve — the text states the 60 dB high-frequency limit as 78 kHz (p. 87), and the digitised mean curve crosses 60 dB at 79.2 kHz. No per-frequency thresholds and no full curve for the cat are held anywhere, and no `Heffner_Heffner_1985_b` item exists in the registry. Following the L01/L06 precedent, the summary limit stays with the compilation and the full original curve is built here: A, B, mean and noise rows are `primary`; the N rows are `secondary` with per-row provenance "Neff & Hind (1955)", so the earlier study is not double-counted as this paper's data.

## Anomalies and decisions

- **Neff & Hind glyphs at 25.9, 34.9 and 48.1 kHz** do not sit on round frequencies or on this figure's ticks; the 34.9 kHz glyph centre sits ~0.1 octave right of the 32 kHz tick. Neff & Hind's nominal test frequencies are not stated in this paper, so the frequencies are recorded as printed (read from the glyph centres through the calibration, basis "digitised (no printed tick)") and flagged here for the human RA.
- **Neff & Hind at 0.5 kHz** is plotted at exactly the present study's mean dot (the two audiograms cross there); one ink component serves both series, and both rows carry the same position and value (7.2 dB).
- **Mean at 91 kHz:** the dot is merged with the steep line segment; the dot reads 79.4 dB, the A/B glyph mean is 78.9 dB, and the text states the average was 80 dB — consistent within reading precision.
- **Cat B at 64 kHz:** the Fig. 2 glyph reads 35.3 dB; Fig. 1's caption gives cat B's two example-session thresholds at 64 kHz as 36 and 39 dB. Fig. 2 plots the final thresholds (sessions combined, per the Methods), so the glyph is the built value; the caption values are used as an internal check.
- **Cat A at 45 Hz:** the glyph reads 76.5 dB against the Fig. 1 caption's 76 dB (both sessions) — within the 1 dB reading precision.
- **Text differences at 4/8 kHz:** the paper states the two audiograms differ by 14 dB at 4 kHz and 13 dB at 8 kHz; the digitised glyphs give 13.6 and 13.3 dB — within reading precision (internal check tolerance ±1.5 dB).
- **Present-study threshold at 60 kHz:** the text's interpolated value is 29 dB; interpolating the digitised mean curve gives 27.6 dB (the text's interpolation was presumably read off the drawn curve). Within the ±2 dB internal-check tolerance; the digitised curve is the built data.
- No numeric bounds invented; no misprints found in Fig. 2.

## Checks

- In-reader checks (message/warning only): series row counts 13/13/13/13/14; all values inside the drawn axis extent (−20 to 90 dB SPL); mean dots/vertices match the A/B glyph means (max deviation 0.55 dB); text-stated values matched (mean at 45 Hz 74.3 vs 75 stated; cat A at 45 Hz 76.5 vs 76; mean at 91 kHz 79.4 vs 80); data_role split 53 primary / 13 secondary. All pass, no warnings.
- Internal check (`internal_checks/Heffner_Heffner_1985_b_audiogram_internal_check.R` + `.csv`): 12 checks against the abstract, text (pp. 86–87) and Fig. 1 caption — hearing range at 70 dB SPL (digitised 48.1 Hz–85.1 kHz vs stated 48 Hz–85 kHz), range at 60 dB SPL (56.1 Hz–79.2 kHz, 10.46 octaves, vs stated 55 Hz–78 kHz, 10.5 octaves), 62.5 Hz agreement (4.9 dB, stated within 5), differences at 4/8 kHz, Neff & Hind at 60 kHz (32.6 vs 33), present study at 60 kHz interpolated (27.6 vs 29), good-hearing band 500 Hz–32 kHz (mean thresholds −4.0 to 7.2 dB), cat B at 64 kHz. **12 pass, 0 fail.**

## Files

- `Heffner_Heffner_1985_b_audiogram.R` — reader (snapshot → analysis CSV)
- `Heffner_Heffner_1985_b_audiogram.csv` — analysis file (66 rows; built by the reader)
- `Heffner_Heffner_1985_b_audiogram_snapshot.csv` — frozen digitisation (manual; frozen)
- `Heffner_Heffner_1985_b_audiogram_replot.R` / `.png` — replot of the five digitised series
- `reference_tables/Heffner_Heffner_1985_b_audiogram_definitions.csv` — variable definitions
- `reference_tables/Heffner_Heffner_1985_b_audiogram_species_key_proposed.csv` — species key
- `reference_tables/Heffner_Heffner_1985_b_audiogram_calibration.csv` — axis calibrations
- `reference_tables/Heffner_Heffner_1985_b_audiogram_digitisation_check.png` — all 66 points circled on Fig. 2
- `internal_checks/Heffner_Heffner_1985_b_audiogram_internal_check.R` / `.csv` — text-stated value checks

## Not built

- Fig. 1 (psychophysical functions — hit and false-alarm rates — for cat A at 45 Hz and cat B at 64 kHz, two sessions each): the underlying response data for two of Fig. 2's thresholds, a different measure; the thresholds themselves are in Fig. 2, and the caption's stated threshold values are used as internal checks.
- Nothing else quantitative: the paper has no tables and no other data figures.

## Validation

Expected: PASS everywhere except the pre-registration pair (`registry_row` FAIL, `tsv` FAIL) and the `errata` SKIP (no errata file).
