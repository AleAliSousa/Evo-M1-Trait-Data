# Feinberg et al. (1990) — Figure 1(a) (digitised), synaptic density

**Replot check (2026-11-28):** Run `Rscript --vanilla 'Feinberg_etal_1990/Feinberg_etal_1990_Figure1(a)_replot.R'` from the repository root. It reads the 12-row item CSV and saves the adjacent `_replot.png`. The assistant compared the printed 0–35-year linear age axis, ×10⁸ synapses/mm³ axis and 12 open-circle positions with PDF p. 4 (printed p. 152). The published fitted curve is omitted. Human visual signoff remains pending.

Feinberg, I., Thode, H. C., Jr., Chugani, H. T., & March, J. D. (1990). *Gamma distribution model
describes maturational curves for delta wave amplitude, cortical metabolic rate and synaptic density.*
Journal of Theoretical Biology, 142, 149–161. https://doi.org/10.1016/S0022-5193(05)80218-8

**Item:** `Feinberg_etal_1990_Figure1(a)` · **Item encoded:** `10.1016%2FS0022-5193(05)80218-8_Figure1(a)` ·
**Public TSV:** `__Public/comparative-data/10.1016%2FS0022-5193(05)80218-8_Figure1(a).tsv`

**FIG. 1(a)** (p. 152). The raw synaptic-density observations the authors fitted their gamma
distribution model to, as open circles, with the fitted curve.

## ⚠️ Secondary data — these are Huttenlocher's measurements

**Feinberg et al. measured nothing in this panel.** The 12 plotted observations are
**Huttenlocher (1979)**, as this paper's own Table 2 states (N = 12 for synaptic density) and its
text says at p. 150. `data_role = secondary` on every row, `primary_source_ref_key` carries the key,
and `reference_tables/Feinberg_etal_1990_Figure1(a)_references.csv` carries the verbatim citation
taken from this paper's bibliography (p. 160).

**For the measurements themselves, use `Huttenlocher__1979_Figure3` — not this item.** What this
panel adds is the **ages**: Feinberg's abscissa is a single linear 0–35 year axis, whereas
Huttenlocher's Fig. 3 abscissa is broken into three linear segments at three different scales, so
where the two disagree on an age this panel is the better reading.

## Method, precision, and what was resolved

- **Digitisation method:** pixel digitisation of the **embedded grey page bitmap (1890 × 2850 px,
  PDF p. 4)** at native resolution — never a re-render — by `Feinberg_etal_1990_Figure1_extract.py`
  (conda env `python`; pymupdf, numpy, scipy), run 2026‑10‑31; a second run reports "snapshot
  unchanged". One script builds both panels' snapshots. **Both axes are single linear axes** (0–35
  years on the abscissa), calibrated on the eight printed 5‑year ticks and on the row centres of the
  printed ordinate labels; the ordinate rule is slightly skewed on this scan, so a fixed-column tick
  scan misses some ticks. Circles are found two ways and merged — the white region each ring
  encloses, and normalised cross-correlation against a ring template cut from an isolated circle,
  which recovers rings the fitted gamma curve has broken. `marker_detection` records which found
  each point. The `(a)` / `(c)` panel-letter box is excluded, because those letters enclose holes too.
- **Estimated error in the figure's own units: ± 0.2 ×10⁸ synapses/mm³ and ± 0.2 y.**
- **Points contained vs resolved: the panel contains 12 plotted points and all 12 were individually
  resolved.** None was inferred.

## Cross-check against the primary source (actual R run, 2026‑10‑31)

`Huttenlocher__1979_Figure3` is built in this repo from Huttenlocher's own figure. It plots 22
brains; Feinberg used "only data from birth to 30 years of age" (p. 152), which is 12 of them — the N
its Table 2 prints. The two sets are paired by sorted value (no common key exists).

| check | observed | expected | tolerance | status |
|---|---|---|---|---|
| points in Fig. 1(a) | 12 | 12 (Table 2, N) | 0 | pass |
| Huttenlocher Fig. 3 brains ≤ 32 y | 12 | 12 | 0 | pass |
| **mean \|value difference\|** | **0.084 ×10⁸** | 0 | 0.2 | **pass** |
| **max \|value difference\|** | **0.159 ×10⁸** | 0 | 0.3 | **pass** |
| max \|age difference\|, source points not in an axis break (n = 10) | 0.85 y | 0 | 1.0 | pass |
| max \|age difference\|, all 12 points | 1.44 y | 0 | 1.0 | **mismatch** |

**The values agree.** Two independent digitisations, of two different figures in two different
papers, reproduce the same 12 synaptic densities to a mean of 0.084 and a worst case of 0.159 ×10⁸
synapses/mm³ — inside the summed digitisation error of the two figures.

**The ages do not fully agree, and the disagreement is explained.** The two largest age differences
(1.44 y and 0.88 y) are exactly the two Huttenlocher points that fall **inside an axis-break gap** of
his Fig. 3, where an age cannot be read between two ticks and has to be extrapolated. A third pair
differs by 0.85 y (Huttenlocher 5.14 y, Feinberg 5.99 y) for a point sitting on his "5" tick. This is
**reported, not reconciled**: neither digitisation was adjusted to the other.

## Pipeline

| file | role |
|---|---|
| `Feinberg_etal_1990_Figure1_extract.py` | reproducible bitmap digitisation → the frozen snapshots of both Figure 1 items |
| `Feinberg_etal_1990_Figure1(a)_snapshot.csv` | constructed snapshot, in the figure's own axis units |
| `Feinberg_etal_1990_Figure1(a).R` | snapshot → analysis CSV + public TSV; `table_checks` against the primary source |
| `Feinberg_etal_1990_Figure1(a).csv` | analysis data, 12 rows |
| `reference_tables/Feinberg_etal_1990_Figure1(a)_references.csv` | the primary citation for every plotted point |
| `reference_tables/Feinberg_etal_1990_Figure1(a)_definitions.csv` | data dictionary |
| public TSV | `__Public/comparative-data/10.1016%2FS0022-5193(05)80218-8_Figure1(a).tsv` |

## Observation level and data role

**secondary** — one row per plotted observation = one postmortem brain measured by Huttenlocher
(1979). **Never merge this item as primary evidence**; it is a provenance record and an age source.
`species_as_published = "human"`, resolved to *Homo sapiens* through `_keys/General/species_key.csv`
(`source_publication = Feinberg_etal_1990`).

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

Commands: `Rscript --vanilla Feinberg_etal_1990/Feinberg_etal_1990_Figure1(a).R`; `Rscript --vanilla Feinberg_etal_1990/Feinberg_etal_1990_Figure1(a)_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

Capture context formerly above the snapshot header is retained below and in the layout declaration. Legacy counts/descriptions in these notes may refer to earlier audit stages.

```text
# Feinberg_etal_1990 FIG. 11(a) constructed snapshot -- pixel digitisation of the embedded page bitmap (1890 x 2850 px, 8-bit grey), PDF p. 4.
# SECONDARY DATA: the plotted observations are Huttenlocher (1979).
# abscissa: ticks at px [322, 402, 482, 562, 642, 722, 802, 882] -> [0, 5, 10, 15, 20, 25, 30, 35] years (linear, max residual 0.000).
# ordinate: label centres at rows [457.8, 610.5, 766.5, 921.5, 1077.5] -> [25, 20, 15, 10, 5] synapses mm^-3 x 10^8 (linear, max residual 0.039).
# the panel plots 12 points (Table 2, N); 12 were individually resolved.
```

## Replot comparison for Figure1(a) on 2026-12-02

Matched the tall boxed panel, exact axis endpoints and top-right panel letter. The extracted open circles are shown without the gamma curve. Run `Rscript --vanilla 'Feinberg_etal_1990/Feinberg_etal_1990_Figure1(a)_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 4.
