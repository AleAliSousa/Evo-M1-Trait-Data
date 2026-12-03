# Huttenlocher (1979) — Figure 3, synaptic density (digitised)

Huttenlocher, P. R. (1979). *Synaptic density in human frontal cortex: developmental changes and
effects of aging.* Brain Research, 163(2), 195–205. https://doi.org/10.1016/0006-8993(79)90349-4

**Item:** `Huttenlocher__1979_Figure3` · **Item encoded:** `10.1016%2F0006-8993(79)90349-4_Figure3` ·
**Public TSV:** `__Public/comparative-data/10.1016%2F0006-8993(79)90349-4_Figure3.tsv`

**Fig. 3** (p. 199). Synapse counts in layer 3 of the middle frontal gyrus plotted as a function of
age, as filled circles, for 22 postmortem brains from newborn to about 90 years. A hand-drawn trend
line runs through them (dashed where the data are sparse).

## ⚠️ Digitised data — the paper publishes no table

This paper contains **no data table at all**: every value it reports lives in a figure. Everything in
`Huttenlocher__1979_Figure3.csv` was read off the plotted figure.

## Method, precision, and what was resolved

- **Digitisation method:** pixel digitisation of the **embedded grey page bitmap (1950 × 3000 px)** at
  native resolution — never a re-render — by `Huttenlocher__1979_Figure3_snapshot.R` (R port, pdfimages + `png`; run 2026‑11‑12 in a temp dir, the regenerated snapshot is byte-identical to the frozen one; the Python original is retired as `Huttenlocher__1979_Figure3_snapshot.py.retired`); a second run reports "snapshot unchanged". Each figure has its own script; the four share the same calibration and marker-detection code, repeated in each. Open markers are found as the white region each outline encloses;
  filled markers by eroding the dark mask with a disk, which removes the fitted curve and the error
  bars and leaves one blob per marker.
- **The abscissa is broken and piecewise linear.** Figure 3 prints `NB 0.5 1 // 5 10 15 20 // 40 60 80 100` — three linear segments at three
  different scales, separated by two printed break glyphs.
  Age is interpolated **within** the printed segment a marker falls in (`abscissa_segment` names it).
  A marker lying inside an axis-break gap has its age **extrapolated from the nearer segment** and is
  flagged `age_in_axis_break = yes`; such an age is not an exact reading. 

- **Points contained vs resolved: the figure contains 22 plotted points and 22 were
  individually resolved.** None was inferred and none was interpolated. The paper prints no point
  count for any figure, so 22 is what the detectors find, not a published total.
- **Estimated error in the figure's own units: ± 0.2 ×10⁸ synapses/mm³.** Two independent detectors —
  matched filtering with a circle template, and morphological erosion — return the **same 22 markers
  to within 1 px**, and the adult group mean reproduces the paper's printed 11 ×10⁸ exactly (below).
- **Cross-check against a later replot.** Feinberg et al. (1990) Fig. 1(a) replots 12 of these brains
  (those from birth to about 30 years; N = 12 in their Table 2). Built here as
  `Feinberg_etal_1990_Figure1(a)`, the two independent digitisations agree to a **mean of 0.084 and a
  maximum of 0.159 ×10⁸ synapses/mm³**.

## Table checks (actual R run, 2026‑10‑31)

| check | observed | printed | status |
|---|---|---|---|
| markers resolved | 22 | — (no printed count) | pass |
| brains aged 6 months–7 years | 7 | "n = 7" (p. 199) | pass |
| mean synaptic density, that group | 15.57 ×10⁸ | 14.8 ×10⁸ (p. 199) | **mismatch** (+0.77) |
| lowest value in that group | 13.38 ×10⁸ | "range of 13.5" | pass |
| highest value in that group | 17.04 ×10⁸ | "to 16.5 ×10⁸" | **mismatch** (+0.54) |
| **mean, adult 16–72 years** | **11.00 ×10⁸** | **11 ×10⁸ (p. 201)** | **pass (exact)** |
| brains above age 74 years | 4 | "4 brains above age 74 years" (p. 201) | pass |
| 7‑year value as % above the adult mean | 47.0% | "36% above the adult mean" (p. 202) | **mismatch** (+11) |

The adult check is the strong one: the eight brains aged 16–72 years digitise to a mean of **11.00**
against the **11 ×10⁸** the text prints, which fixes the ordinate calibration to better than
0.1 ×10⁸. Against that, the childhood group mean and the 36% statement do not reproduce from the
plotted points.

Mismatches are **reported, not reconciled**: no value was adjusted on either side.

## Pipeline

| file | role |
|---|---|
| `Huttenlocher__1979_Figure3_snapshot.R` | reproducible bitmap digitisation (R) → the frozen snapshot of this item (one script per item) |
| `Huttenlocher__1979_Figure3_snapshot.csv` | constructed snapshot: the digitisation as captured, in the figure's own axis units |
| `Huttenlocher__1979_Figure3.R` | snapshot → analysis CSV + public TSV; `table_checks` |
| `Huttenlocher__1979_Figure3.csv` | analysis data, 22 rows |
| `reference_tables/Huttenlocher__1979_Figure3_definitions.csv` | data dictionary |
| `reference_tables/Huttenlocher__1979_errata.csv` | errata |
| public TSV | `__Public/comparative-data/10.1016%2F0006-8993(79)90349-4_Figure3.tsv` |

## Observation level and data role

**primary** — this paper's own electron-microscope counts, but `value_origin = digitised_from_figure`
on every row. One row per **brain**.

`species_as_published = "human"` on every row (the figure prints no species name; the title and
Methods state human), resolved to *Homo sapiens* through `_keys/General/species_key.csv`
(`source_publication = Huttenlocher__1979`).

<!-- errata:begin -->
<!-- errata:end -->

## Figure audit replot (2026-11-28)

Run from the repository root: `Rscript --vanilla Huttenlocher__1979/Huttenlocher__1979_Figure3_replot.R`. The script reads `Huttenlocher__1979_Figure3.csv` directly and writes `Huttenlocher__1979_Figure3_replot.png` beside it. Assistant inspection against source Figure 3 (PDF page 5): 22 filled circles on the three-segment broken age axis; the childhood peak and older-age decline agree with the source. The source hand-drawn trend is omitted. No numerical uncertainty endpoints were extracted. The axis segments are drawn at separate display positions, preserving source order and within-segment scale; distances across breaks are presentation-only. Exact point/endpoint reconciliation remains pending. **Human visual signoff: pending.**

## Source audit continuation (2026-11-30; Huttenlocher__1979_Figure3)

Inspected all22 native-source filled-circle crops, broken-age segments and original ordinate anchors; source trend line is not a second observation series. Existing text/figure discrepancies remain recorded.

Assistant source comparison is complete at the extracted precision and recorded omissions. Human source/snapshot signoff remains pending.

Audit record: `____TODO/figure_source_review_2026-11-30.csv`; read-only geometry diagnostics where applicable: `python3 ____TODO/check_figure_source_geometry.py`. This does not substitute for human review.

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

Commands: `Rscript --vanilla Huttenlocher__1979/Huttenlocher__1979_Figure3.R`; `Rscript --vanilla Huttenlocher__1979/Huttenlocher__1979_Figure3_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

Capture context formerly above the snapshot header is retained below and in the layout declaration. Legacy counts/descriptions in these notes may refer to earlier audit stages.

```text
# Huttenlocher__1979 Figure3 constructed snapshot -- pixel digitisation of the embedded page bitmap (1950 x 3000 px, 8-bit grey), PDF p. 5.
# ordinate: ticks at rows [1917.5, 2105.0, 2290.5, 2476.0] -> [20, 15, 10, 5] synapses/mm3 x 10^8 (linear fit, max residual 0.022).
# abscissa (BROKEN, piecewise linear): NB=354.0 px; 0.5=428.0 px; 1=503.0 px; 5=577.0 px; 10=652.0 px; 15=726.0 px; 20=800.0 px; 40=875.0 px; 60=949.0 px; 80=1024.0 px; 100=1097.0 px
# 22 markers resolved: {'filled_circle': np.int64(22)}
```

## Replot comparison for Figure3 on 2026-12-02

Replaced the full-height dotted dividers with small break marks on the age axis and matched the open frame. The source’s drawn developmental curve remains omitted. Run `Rscript --vanilla 'Huttenlocher__1979/Huttenlocher__1979_Figure3_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 5.
