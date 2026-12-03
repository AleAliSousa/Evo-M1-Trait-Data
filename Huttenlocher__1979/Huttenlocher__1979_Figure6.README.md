# Huttenlocher (1979) — Figure 6, brain weights (digitised)

Huttenlocher, P. R. (1979). *Synaptic density in human frontal cortex: developmental changes and
effects of aging.* Brain Research, 163(2), 195–205. https://doi.org/10.1016/0006-8993(79)90349-4

**Item:** `Huttenlocher__1979_Figure6` · **Item encoded:** `10.1016%2F0006-8993(79)90349-4_Figure6` ·
**Public TSV:** `__Public/comparative-data/10.1016%2F0006-8993(79)90349-4_Figure6.tsv`

**Fig. 6** (p. 203). Total weights of the brains the study's data were obtained from, against age, as
open circles with ± 1 S.D. confidence limits.

## ⚠️ Digitised data — the paper publishes no table

This paper contains **no data table at all**: every value it reports lives in a figure. Everything in
`Huttenlocher__1979_Figure6.csv` was read off the plotted figure.

## Method, precision, and what was resolved

- **Digitisation method:** pixel digitisation of the **embedded grey page bitmap (1950 × 3000 px)** at
  native resolution — never a re-render — by `Huttenlocher__1979_Figure6_snapshot.R` (R port, pdfimages + `png`; run 2026‑11‑12 in a temp dir, the regenerated snapshot is byte-identical to the frozen one; the Python original is retired as `Huttenlocher__1979_Figure6_snapshot.py.retired`); a second run reports "snapshot unchanged". Each figure has its own script; the four share the same calibration and marker-detection code, repeated in each. Open markers are found as the white region each outline encloses;
  filled markers by eroding the dark mask with a disk, which removes the fitted curve and the error
  bars and leaves one blob per marker.
- **The abscissa is broken and piecewise linear.** Figures 4, 5 and 6 print `NB 0.5 1 2 // 5 10 // Adult Aged(74-90)`.
  Age is interpolated **within** the printed segment a marker falls in (`abscissa_segment` names it).
  A marker lying inside an axis-break gap has its age **extrapolated from the nearer segment** and is
  flagged `age_in_axis_break = yes`; such an age is not an exact reading. `Adult` and `Aged (74-90)` are **categorical columns, not numeric ages**: `age_years` is NA for them.

- **Points contained vs resolved: the figure contains 10 plotted points and 10 were
  individually resolved.** None was inferred and none was interpolated. The paper prints no point
  count for any figure, so 10 is what the detectors find, not a published total.
- **Estimated error in the figure's own units: ± 10 g** (ordinate fitted on all seven printed ticks).
- **Unit conversion:** the figure prints grams; the analysis CSV carries the project unit for brain
  mass, **mg** (g × 1000), done in the R script.

## Table checks (actual R run, 2026‑10‑31)

| check | observed | printed | status |
|---|---|---|---|
| open circles resolved | 10 | — (no printed count) | pass |
| adult as % above the 2‑year value | 7.2% | "about 20% between ages 2 years and maturity" (p. 202) | **mismatch** (−12.8) |
| adult brain weight | 1233 g | range check only (1350 ± 250 g) | pass |
| newborn brain weight | 332 g | range check only (375 ± 125 g) | pass |

The paper prints **no brain-weight value anywhere**, so there is nothing in the text to check an
individual weight against; the last two rows are range checks, not comparisons with a printed number.
The 20% statement does not reproduce from the plotted points — reported, not reconciled.

Mismatches are **reported, not reconciled**: no value was adjusted on either side.

## Pipeline

| file | role |
|---|---|
| `Huttenlocher__1979_Figure6_snapshot.R` | reproducible bitmap digitisation (R) → the frozen snapshot of this item (one script per item) |
| `Huttenlocher__1979_Figure6_snapshot.csv` | constructed snapshot: the digitisation as captured, in the figure's own axis units |
| `Huttenlocher__1979_Figure6.R` | snapshot → analysis CSV + public TSV; `table_checks` |
| `Huttenlocher__1979_Figure6.csv` | analysis data, 10 rows |
| `reference_tables/Huttenlocher__1979_Figure6_definitions.csv` | data dictionary |
| `reference_tables/Huttenlocher__1979_errata.csv` | errata |
| public TSV | `__Public/comparative-data/10.1016%2F0006-8993(79)90349-4_Figure6.tsv` |

## Observation level and data role

**primary** — the weights of this study's own specimens. One row per **brain** for the eight
age-resolved circles; the `Adult` and `Aged (74-90)` circles are **group means**.

`species_as_published = "human"` on every row (the figure prints no species name; the title and
Methods state human), resolved to *Homo sapiens* through `_keys/General/species_key.csv`
(`source_publication = Huttenlocher__1979`).

<!-- errata:begin -->
<!-- errata:end -->

## Figure audit replot (2026-11-28)

Run from the repository root: `Rscript --vanilla Huttenlocher__1979/Huttenlocher__1979_Figure6_replot.R`. The script reads `Huttenlocher__1979_Figure6.csv` directly and writes `Huttenlocher__1979_Figure6_replot.png` beside it. Assistant inspection against source Figure 6 (PDF page 9): 10 open circles on the source broken age axis, early rise and adult plateau agree in shape. The published fitted curve is omitted. Both adult and aged ±1 S.D. cap pairs are now preserved as source pixel rows and item endpoints and drawn in the replot. The axis segments are drawn at separate display positions, preserving source order and within-segment scale; distances across breaks are presentation-only. Exact point/endpoint reconciliation remains pending. **Human visual signoff: pending.**

**2026-11-28 uncertainty follow-up:** Source was the native embedded 1950 × 3000 page bitmap (PDF p. 9); cap pixel rows were read at the two grouped points and calibrated with the printed ordinate ticks. Rebuilt with `Rscript --vanilla Huttenlocher__1979/Huttenlocher__1979_Figure6.R` and reran the replot command above. Source caps were visually compared to the new PNG. No other marker coordinates or fitted curves were changed. Reader cross-check results remain as previously documented. Assistant review only; human source signoff remains pending.

## Source audit continuation (2026-11-30; Huttenlocher__1979_Figure6)

Inspected all10 native-source open-circle crops and both grouped SD cap pairs; source scale is grams and broken age positions are retained. Adult-change prose discrepancy is preserved.

Assistant source comparison is complete at the extracted precision and recorded omissions. Human source/snapshot signoff remains pending.

Audit record: `____TODO/figure_source_review_2026-11-30.csv`; read-only geometry diagnostics where applicable: `python3 ____TODO/check_figure_source_geometry.py`. This does not substitute for human review.

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

Commands: `Rscript --vanilla Huttenlocher__1979/Huttenlocher__1979_Figure6.R`; `Rscript --vanilla Huttenlocher__1979/Huttenlocher__1979_Figure6_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

Capture context formerly above the snapshot header is retained below and in the layout declaration. Legacy counts/descriptions in these notes may refer to earlier audit stages.

```text
# Huttenlocher__1979 Figure6 constructed snapshot -- pixel digitisation of the embedded page bitmap (1950 x 3000 px, 8-bit grey), PDF p. 9.
# ordinate: ticks at rows [1825.0, 1913.0, 2001.5, 2091.0, 2179.0, 2268.0, 2355.5] -> [1400, 1200, 1000, 800, 600, 400, 200] grams (linear fit, max residual 1.291).
# abscissa (BROKEN, piecewise linear): NB=394.0 px; 0.5=484.0 px; 1=570.0 px; 2=744.0 px; 5=879.0 px; 10=1098.0 px; Adult=1229.0 px; Aged (74-90)=1318.0 px
# 10 markers resolved: {'open_circle': np.int64(10)}
```

## Replot comparison for Figure6 on 2026-12-02

Replaced the full-height dotted dividers with small break marks on the age axis and matched the open frame. The source’s drawn developmental curve remains omitted. Run `Rscript --vanilla 'Huttenlocher__1979/Huttenlocher__1979_Figure6_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 9.
