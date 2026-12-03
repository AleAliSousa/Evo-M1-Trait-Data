# Huttenlocher (1979) — Figure 5, synapses per neuron (digitised)

Huttenlocher, P. R. (1979). *Synaptic density in human frontal cortex: developmental changes and
effects of aging.* Brain Research, 163(2), 195–205. https://doi.org/10.1016/0006-8993(79)90349-4

**Item:** `Huttenlocher__1979_Figure5` · **Item encoded:** `10.1016%2F0006-8993(79)90349-4_Figure5` ·
**Public TSV:** `__Public/comparative-data/10.1016%2F0006-8993(79)90349-4_Figure5.tsv`

**Fig. 5** (p. 203). Mean number of synapses per neuron in layer 3 of the middle frontal gyrus against
age, as open triangles with ± 1 S.D. confidence limits.

## ⚠️ Digitised data — the paper publishes no table

This paper contains **no data table at all**: every value it reports lives in a figure. Everything in
`Huttenlocher__1979_Figure5.csv` was read off the plotted figure.

## Method, precision, and what was resolved

- **Digitisation method:** pixel digitisation of the **embedded grey page bitmap (1950 × 3000 px)** at
  native resolution — never a re-render — by `Huttenlocher__1979_Figure5_snapshot.R` (R port, pdfimages + `png`; run 2026‑11‑12 in a temp dir, the regenerated snapshot is byte-identical to the frozen one; the Python original is retired as `Huttenlocher__1979_Figure5_snapshot.py.retired`); a second run reports "snapshot unchanged". Each figure has its own script; the four share the same calibration and marker-detection code, repeated in each. Open markers are found as the white region each outline encloses;
  filled markers by eroding the dark mask with a disk, which removes the fitted curve and the error
  bars and leaves one blob per marker.
- **The abscissa is broken and piecewise linear.** Figures 4, 5 and 6 print `NB 0.5 1 2 // 5 10 // Adult Aged(74-90)`.
  Age is interpolated **within** the printed segment a marker falls in (`abscissa_segment` names it).
  A marker lying inside an axis-break gap has its age **extrapolated from the nearer segment** and is
  flagged `age_in_axis_break = yes`; such an age is not an exact reading. `Adult` and `Aged (74-90)` are **categorical columns, not numeric ages**: `age_years` is NA for them.

- **Points contained vs resolved: the figure contains 10 plotted points and 10 were
  individually resolved.** None was inferred and none was interpolated. The paper prints no point
  count for any figure, so 10 is what the detectors find, not a published total.
- **Estimated error in the figure's own units: ± 0.05 ×10⁴ synapses/neuron.**
- ### ⚠️ This figure is derived, not measured

  Its caption reads "Mean number of synapses per neuron, **derived from data of the present study**, as
  a function of age", and p. 202 states that the value was calculated from packing density together
  with synaptic density. **Figure 5 = Figure 3 ÷ Figure 4.** The build verifies the arithmetic (below).
  **Do not treat this item as evidence independent of `Huttenlocher__1979_Figure3` and
  `Huttenlocher__1979_Figure4`** — using all three together double-counts the same measurements. The
  10 triangles correspond one for one to the 10 open circles of Fig. 4.

## Table checks (actual R run, 2026‑10‑31)

| check | observed | printed | status |
|---|---|---|---|
| triangles resolved | 10 | — (no printed count) | pass |
| **max \|Fig5 × Fig4 − nearest Fig3 value\|** | **1.01 ×10⁸** | 0 if Fig. 5 = Fig. 3 / Fig. 4 | pass (tol 1.1) |
| mean \|Fig5 × Fig4 − nearest Fig3 value\| | 0.24 ×10⁸ | 0 | pass (tol 0.4) |
| synapses per neuron at birth | ~7,500 | "about 10,000 at birth" (p. 202) | pass |
| synapses per neuron at age one year | ~97,000 | "to 100,000 at age one year" (p. 202) | pass |

The two derivation rows (max / mean |Fig5 × Fig4 − nearest Fig3 value|) are cross-item checks: they need the Figure 4 and Figure 3 snapshots, so they now run in `internal_checks/Huttenlocher__1979_Figure5_internal_check.R` → `Huttenlocher__1979_Figure5_internal_check.csv` (build HOWTO 7b). **Result (R run 2026‑11‑12): max 1.01 × 10⁸, mean 0.24 × 10⁸, both pass (tolerances 1.1 and 0.4).** `Huttenlocher__1979_Figure5.R` keeps the other three checks and reads only its own snapshot.

The derivation test multiplies each triangle by the neuronal density plotted at the same abscissa in
Fig. 4 and asks whether the product is one of the 22 synaptic densities plotted in Fig. 3. It is, to a
mean of 0.24 ×10⁸. The single large deviation is the `Aged (74-90)` column, where Fig. 5 plots one
mean but Fig. 3 plots four separate brains.

Mismatches are **reported, not reconciled**: no value was adjusted on either side.

## Pipeline

| file | role |
|---|---|
| `Huttenlocher__1979_Figure5_snapshot.R` | reproducible bitmap digitisation (R) → the frozen snapshot of this item (one script per item) |
| `Huttenlocher__1979_Figure5_snapshot.csv` | constructed snapshot: the digitisation as captured, in the figure's own axis units |
| `Huttenlocher__1979_Figure5.R` | snapshot → analysis CSV + public TSV; `table_checks` |
| `Huttenlocher__1979_Figure5.csv` | analysis data, 10 rows |
| `reference_tables/Huttenlocher__1979_Figure5_definitions.csv` | data dictionary |
| `reference_tables/Huttenlocher__1979_errata.csv` | errata |
| public TSV | `__Public/comparative-data/10.1016%2F0006-8993(79)90349-4_Figure5.tsv` |

## Observation level and data role

**primary** in the registry, but the values are **derived from two other items of the same paper** —
see the warning above. One row per **brain** for the eight age-resolved triangles; the `Adult` and
`Aged (74-90)` triangles are **group means**.

`species_as_published = "human"` on every row (the figure prints no species name; the title and
Methods state human), resolved to *Homo sapiens* through `_keys/General/species_key.csv`
(`source_publication = Huttenlocher__1979`).

<!-- errata:begin -->
<!-- errata:end -->

## Figure audit replot (2026-11-28)

Run from the repository root: `Rscript --vanilla Huttenlocher__1979/Huttenlocher__1979_Figure5_replot.R`. The script reads `Huttenlocher__1979_Figure5.csv` directly and writes `Huttenlocher__1979_Figure5_replot.png` beside it. Assistant inspection against source Figure 5 (PDF page 9): 10 open triangles on the source broken age axis, rise to childhood plateau and adult decline agree in shape. The published fitted curve is omitted. Both adult and aged ±1 S.D. cap pairs are now preserved as source pixel rows and item endpoints and drawn in the replot. The axis segments are drawn at separate display positions, preserving source order and within-segment scale; distances across breaks are presentation-only. Exact point/endpoint reconciliation remains pending. **Human visual signoff: pending.**

**2026-11-28 uncertainty follow-up:** Source was the native embedded 1950 × 3000 page bitmap (PDF p. 9); cap pixel rows were read at the two grouped points and calibrated with the printed ordinate ticks. Rebuilt with `Rscript --vanilla Huttenlocher__1979/Huttenlocher__1979_Figure5.R` and reran the replot command above. Source caps were visually compared to the new PNG. No other marker coordinates or fitted curves were changed. Reader cross-check results remain as previously documented. Assistant review only; human source signoff remains pending.

**Cross-item internal check (2026-11-28):** Run `python3 Huttenlocher__1979/reference_tables/Huttenlocher__1979_Figure3_4_5_crosscheck.py`. It compares seven age-matched Figure 5 synapses/neuron values with Figure 3 synapses/mm³ divided by Figure 4 neurons/mm³, using present-study (open-circle) Figure 4 points only. Differences range from −5.6% to +13.1%; the 7-year comparison is +13.1%, so this check supports the broad derived relationship but does not establish pointwise equality. The 2-year point lacks a nearby Figure 3 marker; adult and aged Figure 5 group points are not matched to Figure 3 individual scatter. The CSV is a diagnostic, not a source measurement or merge input.

## Source audit continuation (2026-11-30; Huttenlocher__1979_Figure5)

Inspected all10 native-source triangle crops and both grouped SD cap pairs against the original figure and broken-age scale. No fitted curve is interpreted as observations.

Assistant source comparison is complete at the extracted precision and recorded omissions. Human source/snapshot signoff remains pending.

Audit record: `____TODO/figure_source_review_2026-11-30.csv`; read-only geometry diagnostics where applicable: `python3 ____TODO/check_figure_source_geometry.py`. This does not substitute for human review.

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

Commands: `Rscript --vanilla Huttenlocher__1979/Huttenlocher__1979_Figure5.R`; `Rscript --vanilla Huttenlocher__1979/Huttenlocher__1979_Figure5_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

Capture context formerly above the snapshot header is retained below and in the layout declaration. Legacy counts/descriptions in these notes may refer to earlier audit stages.

```text
# Huttenlocher__1979 Figure5 constructed snapshot -- pixel digitisation of the embedded page bitmap (1950 x 3000 px, 8-bit grey), PDF p. 9.
# ordinate: ticks at rows [317.0, 393.5, 469.5, 545.5, 621.5] -> [10, 8, 6, 4, 2] synapses/neuron x 10^4 (linear fit, max residual 0.005).
# abscissa (BROKEN, piecewise linear): NB=342.0 px; 0.5=418.0 px; 1=493.0 px; 2=646.0 px; 5=758.0 px; 10=947.0 px; Adult=1060.0 px; Aged (74-90)=1136.0 px
# 10 markers resolved: {'open_triangle': np.int64(10)}
```

## Replot comparison for Figure5 on 2026-12-02

Replaced the full-height dotted dividers with small break marks on the age axis and matched the open frame. The source’s drawn developmental curve remains omitted. Run `Rscript --vanilla 'Huttenlocher__1979/Huttenlocher__1979_Figure5_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 9.
