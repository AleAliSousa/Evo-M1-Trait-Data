# Heffner__1983_audiogram

Behavioural audiograms of four individual domestic dogs, digitised from Figure 3 of Heffner (1983), printed p. 314 (PDF p. 5).

## What this is

Figure 3 plots each dog's absolute threshold (dB SPL) for 500-ms tones against frequency (kHz, log2 axis), one letter glyph per tested frequency, the letters joined by lines: **A**, a 2-year-old female Chihuahua; **B**, a 4-year-old male Dachshund; **C**, a 2-year-old male Poodle; **E**, a Saint Bernard (a 2-year-old male in the Subjects text, printed p. 311; Table 1 prints its age as 1 — see `Heffner__1983_Table1`). A fifth dog, D (a 1-year-old male Pointer), was tested only for its high-frequency limit and has no audiogram; it appears in `Heffner__1983_Table1` only. Thresholds were measured with a two-choice procedure in which the dog reported the presence or absence of the tone (printed pp. 311–313).

One row per dog per tested frequency: **46 rows, all primary** — every point is this paper's own measurement on that dog. Frequencies: the axis ticks 0.063–32 kHz for all four dogs, plus the Poodle's lowest point at 0.04 kHz, the Saint Bernard's lowest point at 0.045 kHz, and each dog's highest point (Chihuahua 50, Dachshund 45, Poodle 50, Saint Bernard 50 kHz). Those six points are printed off-tick (no tick of their own); each carries the nearest test frequency as its nominal, flagged in `frequency_basis`, with the frequency read from its axis position preserved in the snapshot.

## Files

- `Heffner__1983_audiogram.R` — reader: builds the analysis CSV from the frozen snapshot; holds the in-memory table checks.
- `Heffner__1983_audiogram.csv` — the built analysis data (46 rows).
- `Heffner__1983_audiogram_snapshot.csv` — the frozen digitisation: one row per glyph, with its nominal and read-back frequencies, threshold, pixel centre and digitisation note. This is the item's frozen source. **Pending human RA.**
- `reference_tables/Heffner__1983_audiogram_calibration.csv` — the axis calibrations of the 600-dpi render of PDF p. 5 (least squares on the detected tick positions; max residuals 0.15 dB and 0.018 octave).
- `reference_tables/Heffner__1983_audiogram_digitisation_check.png` — the printed figure with a circle on every digitised glyph (all 46 circles verified on their glyphs).
- `Heffner__1983_audiogram_replot.R` / `Heffner__1983_audiogram_replot.png` — the built CSV redrawn in the paper's own arrangement for a visual check against the printed figure.
- `internal_checks/Heffner__1983_audiogram_internal_check.R` / `.csv` — the paper checked against its own text (below).
- `reference_tables/Heffner__1983_audiogram_definitions.csv`, `reference_tables/Heffner__1983_audiogram_species_key_proposed.csv`.

## How the figure was read

The glyph centres were located on the 600-dpi render by connected-component analysis; where glyphs touch each other or merge with the curve lines (the "A,E" pair at 0.125 kHz, the "A,B" pair at 0.5 kHz, the three-glyph stack at 1 kHz, the 32 kHz bundle, the four highest points), the centres were fixed by template matching against clean glyphs of the same letter extracted from the same figure (normalised cross-correlation 0.90–0.96). Thresholds are read to 0.1 dB from the y calibration and rounded to the nearest 0.1 dB in the CSV. Reading precision is carried per point (`reading_precision_dB`): 1 dB where the local curve slope is below 0.5 dB per pixel, 2 dB on steeper segments, with a floor of 2 dB for touching glyphs and off-tick points. Values were transcribed from the page image, never from the PDF text layer.

## Checks

Reader checks (all pass on the staged build): point counts per dog (A 11, B 11, C 12, E 12); every threshold inside the plotted axis range (−10 to 80 dB SPL); every dog's minimum in the 4–8 kHz band (text, printed p. 313: best sensitivity at about 8 kHz); and the digitised 60-dB high-frequency crossings against Table 1's printed actual cutoffs — A 45.6 vs 47, B 41.1 vs 41, C 47.9 vs 46, E 46.6 vs 47 kHz, all inside the 3 kHz tolerance (the author read the crossings from the drawn curves).

Internal check (3 of 3 pass): the 60-dB low limit of the mean audiogram is 66.7 Hz against the text's "67 Hz"; the mean of the four individual 60-dB high-frequency crossings is 45.27 kHz against the text's "45 kHz"; the mean audiogram's minimum is at 8 kHz, as the text states.

## Overlap

Species-level dog hearing limits derived from these curves are already held second-hand (`Heffner__1998_Table1`; single points in `Heffner_Heffner_1985_Figure6` and `Koay_etal_1998_a_Figure6`/`Figure7`, each sourced to this paper). Those are summaries, not these per-dog points; no row here duplicates a held value, so all 46 rows are primary with this paper as their provenance.

## Validation

Pre-registration profile expected: csv, readme, definitions and frozen source pass; the public TSV does not exist yet and no registry was passed (registry row SKIP) — see the build report. Registration (adding the rows of `Heffner__1983_registry_rows.csv` to `__ReadMe.xlsx` and releasing the TSV) is a separate step, not done here.
