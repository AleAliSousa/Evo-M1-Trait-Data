# Babushina_etal_1991_Figure3

## Source
Babushina, Ye. S., Zaslavskii, G. L., & Yurkevich, L. I. (1991). Air and
underwater hearing characteristics of the northern fur seal: audiograms,
frequency and differential thresholds. *Biophysics*, 36(5), 909-913
(translated from *Biofizika* 36(5), 904-907). No DOI; registry alternate
identifier `Biophysics:36:909-913`.

Registry Item **Figure 3**, printed p. 912 (PDF page 5). Caption as printed:
"Fig. 3. Sensitivity of hearing of the northern fur seal in water (*1*) and air
(*2*)." Axes as printed: "I, dB (rel. 1 µW/cm²)" (labelled -40 to -100) and
"lg f [kHz]" (labelled -1, 0, 1). Public copy: `Babushina_etal_1991/Babushina1991.pdf`.

## Why this item exists
This is the paper's own like-for-like comparison of the two media: "Figure 3
presents the underwater and air audiograms of the northern fur seal in
intensity–frequency coordinates" (Results, p. 911), from which "the sensitivity of
hearing of the northern fur seal in water is 15–20 dB (in the main frequency range
of auditory perception) better than in air". It replots the thresholds of
Figs 1 (water) and 2 (air), so it also checks both of those digitisations.

## What was digitised
Both curves, both the fur seal: curve *1*, water, 13 filled circles (W01-W13);
curve *2*, air, 11 open circles (A01-A11), in `Babushina_etal_1991_Figure3_snapshot.csv`. The drawn
lines (fits) were not digitised.

## Digitisation method
- **Image:** the embedded 300-ppi page scan of PDF page 5, extracted without
  resampling (2302 x 3237 px). Pixel coordinates in the snapshot are on that image.
- **Markers:** dark markers were found automatically and classified by eye on
  zoomed crops (filled circle = water, open circle = air). Filled circles were centred with a disc template
  (8.5 px radius); open circles were found with a ring template and centred on the open middle of the ring. Every point was checked by eye on zoomed crops.
- **Tool:** Python (NumPy, Pillow), run by Microsoft Copilot (AI assistant) for
  A. de Sousa on 26 Oct 2026. WebPlotDigitizer was not used.
- **Check image:** `Babushina_etal_1991_Figure3_digitisation_check.png` shows every digitised point and
  the ticks used for calibration on the scan.

## Calibration
Axes are linear in the plotted units. Lines were fitted by least squares to the
printed ticks.

Intensity, dB re 1 µW/cm²: 6.100 px per dB.

| dB | tick y (px) | residual (px) |
|---|---|---|
| -30 | 568.0 | -1.4 |
| -40 | 631.0 | +0.6 |
| -50 | 693.4 | +2.0 |
| -60 | 752.9 | +0.6 |
| -70 | 812.0 | -1.3 |
| -80 | 874.9 | +0.6 |
| -90 | 932.7 | -2.7 |
| -100 | 996.7 | +0.4 |
| -110 | 1058.5 | +1.2 |

Frequency, lg f [kHz]: 500.7 px per decade.

| lg f | tick x (px) | residual (px) |
|---|---|---|
| -1 | 590.9 | +1.1 |
| 0 | 1088.3 | -2.2 |
| 1 | 1592.2 | +1.1 |

## Precision
Calibration residuals are at most 2.7 px (about 0.4 dB) and 2.2 px (about 0.004
decade). Treat values as about ±1 dB and ±0.01 decade. Values are kept as read.

## Checks against the text
Where both curves have a point at the same frequency (within 0.02 decade), the
air threshold minus the water threshold (positive = more sensitive in water) is:
0.5 kHz: -8.0 dB; 0.9 kHz: -19.3 dB; 1.9 kHz: +6.2 dB; 4.9 kHz: +17.2 dB; 10.1 kHz: +17.9 dB; 20.3 kHz: +26.7 dB. At 4.9 and 10 kHz the
difference (17-18 dB) matches the text's "15–20 dB (in the main frequency range of
auditory perception)"; below 1 kHz the fur seal is more sensitive in air.

## Cross-check with Figures 1 and 2
Converted with I = p²/(ρc); ρc is not stated in the paper, so standard values
were assumed: 415 Pa·s/m for air (offset -100.2 dB from dB re 0,0002
dyne/cm²) and 1.54 x 10⁶ Pa·s/m for sea water (offset -61.9 dB from dB
re 1 µbar; fresh water would shift it by 0.2 dB).
- **Air (vs Figure 2):** 11 of 11 points agree; Fig. 3 minus converted Fig. 2 has
  median -0.5 dB, range -1.0 to +0.4 dB.
- **Water (vs Figure 1):** 12 pairs, median +0.3 dB, range -1.3 to +3.3 dB;
  11 within 2 dB. W13 (about 40 kHz, +3.3 dB) is flagged; it sits on the
  steepest part of the curve. W11 (about 30 kHz) has no circle in Fig. 1 (see the
  Figure 1 README).
- The agreement in both media supports the readings of all three figures and the
  assumed conversion. Files: `Babushina_etal_1991_Figures1-3_crosscheck.csv` /
  `.png` / `.R`.

## Derived values (for the build; not in the snapshot)
- Lowest threshold in water: -107.0 dB re 1 µW/cm² at about 4.9 kHz (W06).
- Lowest threshold in air: -89.8 dB re 1 µW/cm² at about 4.8 kHz (A07).

## Data role
Primary: this study's own measurements on one animal, replotted from Figs 1 and 2
as intensity (plus the 30-kHz water point not visible in Fig. 1).

## Observation level
One northern fur seal (*Callorhinus ursinus*), "adult 8–9-year-old male"
(p. 910); water and air test set-ups as in Figs 1 and 2 (Methods, p. 910).

## Units
Intensity in dB re 1 µW/cm² as plotted (an intensity scale, not sound pressure).
Frequency as plotted, lg f with f in kHz.

## Status
| file | status |
|---|---|
| `Babushina_etal_1991_Figure3_snapshot.csv` | done: digitised points, as read |
| `Babushina_etal_1991_Figure3_digitisation_check.png` | done: visual check aid |
| `Babushina_etal_1991_Figures1-3_crosscheck.R` / `.csv` / `.png` | done: cross-figure check (R NOT RUN; the CSV and PNG come from a line-for-line Python port) |
| `Babushina_etal_1991_Figure3.R`, `Babushina_etal_1991_Figure3.csv`, public TSV, `reference_tables/Babushina_etal_1991_Figure3_definitions.csv` | built 2026-10-30 (see Build) |

Human visual check of the snapshot: pending. The digitisation was done and
checked by an AI assistant only; record the person and date in `__ReadMe.xlsx`
when checked.

## Build (2026-10-30)
`Babushina_etal_1991_Figure3.R` reads the frozen snapshot (as text, never edited) and writes the
tidy analysis CSV `Babushina_etal_1991_Figure3.csv` (one row per digitised point) and the public TSV
`__Public/comparative-data/Biophysics%3A36%3A909-913_Figure3.tsv`. It keeps the printed curve legend as
`species_as_published`, harmonises it through `_keys/General/species_key.csv`
(rows with `source_publication = Babushina_etal_1991`; the script stops if none),
converts lg f to Hz and keeps the level in the plotted unit
(intensity, dB re 1 µW/cm²; not converted).
Run clean with `LANG=en_US.UTF-8 LC_ALL=en_US.UTF-8 Rscript --vanilla Babushina_etal_1991/Babushina_etal_1991_Figure3.R`
(R 4.5.3) on 2026-10-30 by an AI assistant (Claude) for A. de Sousa.

Data dictionary: `reference_tables/Babushina_etal_1991_Figure3_definitions.csv`. Registry update
proposal: `Babushina_etal_1991_Figure3_registry_row.xlsx`.

## Figure snapshot audit and replot (2026-11-28; assistant check)

Run `Rscript --vanilla Babushina_etal_1991/Babushina_etal_1991_Figure3_replot.R` from the repository root. The base-R script reads `Babushina_etal_1991_Figure3.csv` directly and saves `Babushina_etal_1991_Figure3_replot.png`. It plots 13 filled water markers and 11 open air markers on the printed log10-kHz and dB re 1 µW/cm² axes. The source's drawn curves are omitted; no error bars were printed.

Assistant compared Figure 3 on printed p. 912/PDF p. 5, the existing digitisation overlay, snapshot, and new PNG. Medium/marker assignments, source order, first/middle/last and extreme points, axes and broad trough shapes agree at the documented reading precision. No snapshot or analysis values changed. Human visual signoff remains pending.

## Additional assistant check

Internal arithmetic screen (2026-11-28): `python3 ____TODO/check_figure_internal_arithmetic.py` checks 24 log-frequency/Hz pairs (maximum 0.31%). Figures 1/2 report pressure levels while Figure 3 reports intensity, so their thresholds are not a direct numeric equality. Human visual signoff remains pending.

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

Commands: `Rscript --vanilla Babushina_etal_1991/Babushina_etal_1991_Figure3.R`; `Rscript --vanilla Babushina_etal_1991/Babushina_etal_1991_Figure3_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

## Replot comparison for Figure3 on 2026-12-02

Left and bottom axes and a wide plotting field follow the scanned audiogram. Only the extracted series are drawn. Run `Rscript --vanilla 'Babushina_etal_1991/Babushina_etal_1991_Figure3_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 5.
