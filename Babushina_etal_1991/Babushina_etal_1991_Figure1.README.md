# Babushina_etal_1991_Figure1

## Source
Babushina, Ye. S., Zaslavskii, G. L., & Yurkevich, L. I. (1991). Air and
underwater hearing characteristics of the northern fur seal: audiograms,
frequency and differential thresholds. *Biophysics*, 36(5), 909-913
(translated from *Biofizika* 36(5), 904-907). No DOI; registry alternate
identifier `Biophysics:36:909-913`.

Registry Item **Figure 1**, printed p. 911 (PDF page 4). Caption as printed:
"Fig. 1. Underwater audiograms of: *1*, the northern fur seal; *2*, the common
seal [5]; *3*, the Californian sea lion [10]." Axes as printed: "P, dB (rel. 1
µbar)" (labelled -40 to 40) and "lg f [kHz]" (labelled 0, 1, 2). Public copy:
`Babushina_etal_1991/Babushina1991.pdf` (library scan with an OCR text layer).

## Why this item exists
The text (item `Babushina_etal_1991_Text`) gives only the underwater range
studied, "0·5–40 kHz", and the best region, "5–17 kHz (−41 . . −45 dB relative
to 1 µbar)". This figure holds the full underwater audiogram. Companion items:
`Babushina_etal_1991_Figure2` (air) and `Babushina_etal_1991_Figure3` (both
media in intensity units, which replots these points).

## What was digitised
Curve *1* only (northern fur seal; filled circles): 12 points, P01-P12, in
`Babushina_etal_1991_Figure1_snapshot.csv`. Not digitised: curves *2* and *3* (common seal [5],
Californian sea lion [10]: cited data from other papers) and the smooth line drawn
through curve *1* (a drawn fit; several points lie off it). Fig. 3 shows one more
water point, at about 30 kHz, with no circle here (see Cross-check).

## Digitisation method
- **Image:** the embedded 300-ppi page scan of PDF page 4, extracted without
  resampling (2269 x 3196 px). Pixel coordinates in the snapshot are on that image.
- **Markers:** dark markers were found automatically and classified by eye on
  zoomed crops (circle = curve 1, triangle = curve 2, square = curve 3). Filled circles were centred with a disc template
  (8.3 px radius). Every point was checked by eye on zoomed crops.
- **Tool:** Python (NumPy, Pillow), run by Microsoft Copilot (AI assistant) for
  A. de Sousa on 26 Oct 2026. WebPlotDigitizer was not used.
- **Check image:** `Babushina_etal_1991_Figure1_digitisation_check.png` shows every digitised point and
  the ticks used for calibration on the scan.

## Calibration
Axes are linear in the plotted units (lg f is the log10 of frequency in kHz).
Lines were fitted by least squares to the printed ticks.

Level, dB re 1 µbar: 6.272 px per dB. The drawn tick spacing is
uneven (60 to 68 px per 10 dB), hence the larger residuals than in Figure 2.

| dB | tick y (px) | residual (px) |
|---|---|---|
| 50 | 363.8 | +2.1 |
| 40 | 426.5 | +2.0 |
| 30 | 488.0 | +0.8 |
| 20 | 547.9 | -2.0 |
| 10 | 611.5 | -1.1 |
| 0 | 671.5 | -3.8 |
| -10 | 736.4 | -1.7 |
| -20 | 800.0 | -0.8 |
| -30 | 863.0 | -0.5 |
| -40 | 931.4 | +5.2 |

Frequency, lg f [kHz]: 506.3 px per decade.

| lg f | tick x (px) | residual (px) |
|---|---|---|
| 0 | 730.6 | -1.5 |
| 1 | 1241.3 | +3.0 |
| 2 | 1743.2 | -1.5 |

## Precision
Calibration residuals reach 5.2 px (about 0.8 dB) and 3.0 px (about 0.006
decade). With marker size and drafting, treat values as about ±1 dB and ±0.01
decade (about ±2% in frequency); the first point reads 469 Hz against the 0·5 kHz
start of the range studied (0.03 decade low). Values are kept as read, not snapped.

## Checks against the text
- Range: the first point is at 469 Hz and the last at
  38.7 kHz, against "the range of frequencies studied,
  0·5–40 kHz" (Results, p. 910).
- Best region: the points between about 5 and 17 kHz read
  P06 4.9 kHz = -45.7 dB; P07 10.0 kHz = -41.4 dB; P08 14.3 kHz = -35.0 dB; P09 17.0 kHz = -42.3 dB. Three are within about 1 dB of
  "5–17 kHz (−41 . . −45 dB relative to 1 µbar)"; P08 (14.3 kHz, -35.0 dB) is
  6 dB above that range. Fig. 3 shows the same point at an equivalent level, so it
  is not a reading error.

## Cross-check with Figure 3
Fig. 3 replots these points as intensity. Converted with I = p²/(ρc) and
ρc = 1.54 x 10⁶ Pa·s/m for sea water (offset -61.9 dB; ρc is not stated
in the paper), 12 points pair with Fig. 3. Fig. 3 minus converted Fig. 1: median
+0.3 dB, range -1.3 to +3.3 dB; 11 of 12 within 2 dB. The exception is the
top point (P12 vs W13, about 40 kHz, +3.3 dB), on the steepest part of the curve.

Fig. 3's point W11 (about 30 kHz, -74.8 dB re 1 µW/cm², i.e. about
-12.9 dB re 1 µbar) has no circle here. At that spot Fig. 1 shows the sea lion's
filled square (about -15 dB re 1 µbar) with the fur seal's line passing behind it,
so the circle may be hidden under the square, or was left out. Files:
`Babushina_etal_1991_Figures1-3_crosscheck.csv` / `.png` / `.R`.

## Derived values (for the build; not in the snapshot)
- Lowest threshold: -45.7 dB re 1 µbar at about 4.9 kHz (P06).
- For dB re 1 µPa (the modern underwater reference), add 100 dB (1 µbar = 0.1 Pa).
- No 60 dB SPL limit applies: that measure is defined for airborne sound.

## Data role
Primary: this study's own measurements on one animal.

## Observation level
One northern fur seal (*Callorhinus ursinus*), "adult 8–9-year-old male"
(p. 910), tested "in the horizontal (under the water near the surface)" with the
emitter "at a depth of 1 m and a distance of 2·6 m" (Methods, p. 910). Thresholds
at "the 75% level of positive reactions" to tonal pulses of 100 msec at 5
pulse/sec, presented for 1 sec.

## Units
Levels in dB re 1 µbar as plotted. Frequency as plotted, lg f with f in kHz; the
build converts it to Hz (f = 1000 x 10^lg f).

## Status
| file | status |
|---|---|
| `Babushina_etal_1991_Figure1_snapshot.csv` | done: digitised points, as read |
| `Babushina_etal_1991_Figure1_digitisation_check.png` | done: visual check aid |
| `Babushina_etal_1991_Figures1-3_crosscheck.R` / `.csv` / `.png` | done: cross-figure check (R NOT RUN; the CSV and PNG come from a line-for-line Python port) |
| `Babushina_etal_1991_Figure1.R`, `Babushina_etal_1991_Figure1.csv`, public TSV, `reference_tables/Babushina_etal_1991_Figure1_definitions.csv` | built 2026-10-30 (see Build) |

Human visual check of the snapshot: pending. The digitisation was done and
checked by an AI assistant only; record the person and date in `__ReadMe.xlsx`
when checked.

## Build (2026-10-30)
`Babushina_etal_1991_Figure1.R` reads the frozen snapshot (as text, never edited) and writes the
tidy analysis CSV `Babushina_etal_1991_Figure1.csv` (one row per digitised point) and the public TSV
`__Public/comparative-data/Biophysics%3A36%3A909-913_Figure1.tsv`. It keeps the printed curve legend as
`species_as_published`, harmonises it through `_keys/General/species_key.csv`
(rows with `source_publication = Babushina_etal_1991`; the script stops if none),
converts lg f to Hz and keeps the level in the plotted unit
(plus dB re 1 µPa = plotted + 100).
Run clean with `LANG=en_US.UTF-8 LC_ALL=en_US.UTF-8 Rscript --vanilla Babushina_etal_1991/Babushina_etal_1991_Figure1.R`
(R 4.5.3) on 2026-10-30 by an AI assistant (Claude) for A. de Sousa.
Cited curves of other species are listed (roadmap only, not digitised) in `reference_tables/Babushina_etal_1991_Figure1_references.csv`.
Data dictionary: `reference_tables/Babushina_etal_1991_Figure1_definitions.csv`. Registry update
proposal: `Babushina_etal_1991_Figure1_registry_row.xlsx`.

## Quick figure replot (pilot, 2026-11-20)

From the repository root:

```sh
Rscript --vanilla Babushina_etal_1991/Babushina_etal_1991_Figure1_replot.R
```

This standalone base-R script reads `Babushina_etal_1991_Figure1.csv` and saves
`Babushina_etal_1991_Figure1_replot.png` beside it. It plots all 12 extracted
curve-1 points directly from `lg_f_kHz_as_plotted` and `threshold_as_plotted`.
The x column is already log10 frequency in kHz and is not logged again; the y
axis retains dB relative to 1 microbar. The source's other species and smooth
curve were not digitised and are explicitly omitted. No fitted or connecting
curve, invented error bars, or values from companion figures are added.

Codex ran the script in clean R sessions with `Rscript --vanilla` and `source()`
and visually compared its PNG with Figure 1 on printed p.911 / PDF p.4. The
12-point trough, local variation around 10–20 kHz and steep high-frequency rise
are represented; no new discrepancy was identified in this shape check. The
existing precision limitations and missing ~30-kHz point noted above remain.
This is AI review, not human visual signoff.

## Additional assistant check

Internal arithmetic screen (2026-11-28): `python3 ____TODO/check_figure_internal_arithmetic.py` checks the 12 log-frequency/Hz pairs (maximum 0.24% difference) and the water pressure reference conversion (exact +100 dB). This checks the reader transformations, not source marker centers. Human visual signoff remains pending.

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

Commands: `Rscript --vanilla Babushina_etal_1991/Babushina_etal_1991_Figure1.R`; `Rscript --vanilla Babushina_etal_1991/Babushina_etal_1991_Figure1_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

## Replot comparison for Figure1 on 2026-12-02

Left and bottom axes and a wide plotting field follow the scanned audiogram. Only the extracted series are drawn. Run `Rscript --vanilla 'Babushina_etal_1991/Babushina_etal_1991_Figure1_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 4.
