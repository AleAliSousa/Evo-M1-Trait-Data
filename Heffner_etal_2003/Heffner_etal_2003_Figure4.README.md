# Heffner et al. (2003) — Figure 4 (digitised), three phyllostomid audiograms

**Replot check (2026-11-28):** Run `Rscript --vanilla Heffner_etal_2003/Heffner_etal_2003_Figure4_replot.R` from the repository root. It reads the item CSV and saves `Heffner_etal_2003_Figure4_replot.png`. The assistant compared all three source line shapes, log frequency axis, 60-dB guide and curve identities with PDF p. 5 (printed p. 117). Printed leader arrows and line weights are simplified; no unextracted points or error bars are invented. Individual vertex reconciliation and human visual signoff remain pending.

Heffner, R. S., Koay, G., & Heffner, H. E. (2003). *Hearing in American leaf-nosed bats. III:
Artibeus jamaicensis.* Hearing Research 184, 113–122.
https://doi.org/10.1016/s0378-5955(03)00233-8

**Item:** `Heffner_etal_2003_Figure4` · **Item encoded:** `10.1016%2Fs0378-5955(03)00233-8_Figure4` ·
**Public TSV:** `__Public/comparative-data/10.1016%2Fs0378-5955(03)00233-8_Figure4.tsv`

**Fig. 4** (p. 117). Audiograms for three species of Phyllostomidae, drawn as three line styles
with the functional interaural distance printed after each species name.

## Curve identity

Fixed by the three printed arrows, which run from the stacked labels to the right-hand end of each
curve: **thick grey = *Carollia perspicillata* (47 µs)**, **thin black = *Artibeus jamaicensis*
(96 µs)**, **dotted = *Phyllostomus hastatus* (108 µs)**. This ordering is corroborated by the
physiology the paper argues for (smallest functional interaural distance → highest high-frequency
limit) and by the independent agreement of the *A. jamaicensis* curve with the Results text below.

## ⚠️ Digitised data, not printed values

The paper prints only the summary values for *A. jamaicensis* (see `Heffner_etal_2003_ResultsText`);
the three full audiograms appear only as plotted curves.

## Method, precision, and what was resolved

- **Digitisation method:** pixel digitisation of the **embedded 617 × 945 px bitmap** at native
  resolution by `Heffner_etal_2003_Figure4_extract.py` (conda env `python`), run 2026-10-31; a
  second run reports "snapshot unchanged". Axis ticks were found by scanning offsets outside the
  axis lines for the band yielding exactly the printed tick count (14 abscissa, 10 ordinate). The
  three curves were separated by grey level and connectivity (grey band 130–175 with components
  > 200 px; the single largest < 110 component; all remaining < 110 components ≤ 120 px, with the
  in-panel italic labels and the 60-dB reference line removed by position). Each curve was traced
  as the centre of the longest dark run per column and simplified to polyline vertices by
  Douglas–Peucker (2.0 px black, 2.5 px grey, 3.0 px dotted), merging vertices closer than 4 px.
- **Estimated error in the figure's own units: ±0.2 dB** for the thin black curve and **±0.45 dB**
  for the thick grey and dotted curves (rms of the fitted polyline against the traced pixels:
  1.07, 2.45 and 2.61 px at 0.178 dB/px); **±0.9% in frequency** (log-fit residuals on the 14
  printed ticks, −0.89% to +0.76%).
- **Points contained vs resolved: the figure contains three curves and all three were resolved end
  to end** (49 vertices: 19 grey, 13 black, 17 dotted). **No vertex was inferred.** But note the
  caveat that matters more than the error bar: **the paper does not mark the tested frequencies**,
  so the vertices are the digitiser's breakpoints, reported as extracted and **not snapped** to a
  nominal test series — a vertex is not guaranteed to be a tested frequency, and a tested frequency
  lying on a straight run may produce no vertex. The dotted curve additionally has ink gaps, so its
  vertex count is the least reliable of the three.

## Cross-checks against this paper's own printed numbers (actual R run 2026-10-31)

| check (*A. jamaicensis*, the curve the paper quantifies) | observed | printed | status |
|---|---|---|---|
| low 60-dB limit | 2.83 kHz | 2.8 kHz | pass |
| high 60-dB limit | 130.8 kHz | 131 kHz | pass |
| lowest threshold | 8.77 dB SPL | 8.5 dB SPL | pass |
| frequency of best hearing | 15.75 kHz | 16 kHz | pass |

For reference, the other two curves imply 60-dB ranges of ≈5.1–150 kHz (*C. perspicillata*) and
≈1.8–106 kHz (*P. hastatus*); this paper prints no numbers to check those against.

## Pipeline

| file | role |
|---|---|
| `Heffner_etal_2003_Figure4_extract.py` | reproducible bitmap digitisation -> frozen snapshot (Python: pymupdf, numpy, scipy, pandas, pillow) |
| `Heffner_etal_2003_Figure4_snapshot.csv` | constructed snapshot (the digitisation as captured, in the figure's own units) |
| `Heffner_etal_2003_Figure4.R` | snapshot -> analysis CSV + public TSV; `table_checks` |
| `Heffner_etal_2003_Figure4.csv` | analysis data |
| `reference_tables/Heffner_etal_2003_Figure4_references.csv` | per-curve source (Koay et al. 2002 / 2003; A. jamaicensis is this paper) |
| `reference_tables/Heffner_etal_2003_Figure4_definitions.csv` | data dictionary |
| `Heffner_etal_2003_Figure4_registry_row.xlsx` | paste-ready registry update |
| public TSV | `__Public/comparative-data/10.1016%2Fs0378-5955(03)00233-8_Figure4.tsv` |

## Data role
**both** — *A. jamaicensis* is this paper's own audiogram (`primary`); the other two curves are
reproduced from Koay et al. (2002, 2003) (`secondary`).

<!-- errata:begin -->
<!-- errata:end -->

The reproducible 2026-11-28 Figure 4 / Figure 5 / Results comparison is in `reference_tables/check_figures4_5_against_results.py` and its same-stem CSV. Figure 4's 60-dB crossings and 96 µs label agree with the printed result; Figure 5's `Aj` marker remains offset as documented in the Figure 5 README. This diagnostic does not replace human visual signoff.

## Source audit continuation (2026-11-30; Heffner_etal_2003_Figure4)

All 49 frozen polyline vertices have native source ink support and were inspected against grey/black/dotted source series, 60-dB guide, printed µs labels and log-frequency ticks. Vertices remain inferred curve vertices rather than invented printed test markers.

Assistant source comparison is complete at the extracted precision and recorded omissions. Human source/snapshot signoff remains pending.

Audit record: `____TODO/figure_source_review_2026-11-30.csv`; read-only geometry diagnostics where applicable: `python3 ____TODO/check_figure_source_geometry.py`. This does not substitute for human review.

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

Commands: `Rscript --vanilla Heffner_etal_2003/Heffner_etal_2003_Figure4.R`; `Rscript --vanilla Heffner_etal_2003/Heffner_etal_2003_Figure4_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

Capture context formerly above the snapshot header is retained below and in the layout declaration. Legacy counts/descriptions in these notes may refer to earlier audit stages.

```text
# Heffner_etal_2003_Figure4 constructed snapshot -- digitised audiogram polylines.
# x ticks [1, 2, 4, 8, 16, 20, 25, 32, 40, 56, 80, 100, 140, 160] kHz at px [125.0, 229.5, 334.0, 436.0, 540.0, 574.5, 608.0, 644.5, 679.0, 729.0, 784.0, 818.0, 868.0, 888.0]; log-fit residuals (%): [0.32, 0.51, 0.71, -0.76, -0.89, -0.26, -0.29, -0.7, -0.07, -0.46, 0.46, 0.76, 0.37, 0.32]
# y ticks [90, 80, 70, 60, 50, 40, 30, 20, 10, 0] dB SPL at px [14.5, 71.0, 125.0, 181.5, 235.0, 289.0, 346.0, 400.0, 453.5, 510.0]; linear-fit residuals (dB): [0.18, -0.11, 0.05, -0.24, 0.02, 0.18, -0.2, -0.03, 0.22, -0.07]
# vertex frequencies are AS EXTRACTED, not snapped to nominal test frequencies.
```

## Replot comparison for Figure4 on 2026-12-02

Restored the frequency ticks and open-axis presentation of the printed audiogram. Run `Rscript --vanilla 'Heffner_etal_2003/Heffner_etal_2003_Figure4_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 5.
