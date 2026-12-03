# Heffner et al. (2014) — Figure 9 (digitised), mammalian sound-localization thresholds

Heffner, R. S., Koay, G., & Heffner, H. E. (2014). *Hearing in alpacas (Vicugna pacos):
Audiogram, localization acuity, and use of binaural locus cues.* J. Acoust. Soc. Am.
135, 778–788. https://doi.org/10.1121/1.4861344

**Item:** `Heffner_etal_2014_Figure9` · **Item encoded:** `10.1121%2F1.4861344_Figure9` ·
**Public TSV:** `__Public/comparative-data/10.1121%2F1.4861344_Figure9.tsv`

**FIG. 9** (p. 785). Behaviourally determined sound-localization thresholds for mammals on a
one-dimensional logarithmic scale from 1° to 180°; each printed common name is joined to the scale
by a leader line whose meeting point with the bar is the datum. Rodents, bats and other species are
listed on the left, hoofed mammals, carnivores and primates on the right.

## ⚠️ Digitised data, not printed values

No value in this figure is printed as a number anywhere in the paper.

## Method, precision, and what was resolved

- **Digitisation method:** pixel digitisation of the **embedded 1535 × 754 px bitmap** at native
  resolution by `Heffner_etal_2014_Figure9_snapshot.R` (R port of the former `_snapshot.py`, now
  `_snapshot.py.retired`; conda env `evom1-r`: magick + poppler `pdfimages`), first run 2026-10-31 in Python; the R port
  regenerates the frozen snapshot **byte-identically** (run in a temporary directory, never in place). The grey value bar was located by its two black border
  columns; the scale ticks are the dark runs projecting inward from each border, and the seven
  printed labels (180, 100, 50, 20, 10, 5, 1°) were matched to them. A species leader line is a
  connected component touching a border from outside and wider than 30 px; the row where it meets
  the bar is the value, the row of its far end identifies which printed label it serves.
- **Estimated error in the figure's own units: ±0.5% in degrees.** A single least-squares log fit to
  the seven printed ticks leaves residuals of −0.31% to +0.44%, and the largest difference between
  the piecewise and single-fit calibrations over the 34 points (`calibration_spread_pct`) is 0.41%.
  Add roughly 0.2% per pixel of leader-line placement. The independent check is the alpaca point:
  22.98° against the 23° this paper's own Results state.
- **Points contained vs resolved: the figure contains 34 plotted ticks, carrying 38 species, and all
  34 were individually resolved** (19 on the left, 15 on the right; the component count was asserted
  against the printed label count in the extract script). **No point was inferred.**
- **Shared markers:** four printed labels name two species each — "blind mole rat, gopher",
  "kangaroo rat, gerbil", "hedgehog, hamster", "big brown bat, fox squirrel". Those species are
  split to separate rows but necessarily receive the *same* value and are flagged
  `shares_tick_with`; their individual thresholds are not separable in this figure.

## Cross-checks (actual R run 2026-10-31)

| check | observed | expected | status |
|---|---|---|---|
| alpaca threshold | 22.98° | 23° (Results III.B) | pass |
| blind mole rat / gopher | 180.0° | top of the printed scale | pass |
| species resolved from 34 leader lines | 38 | 38 | pass |
| largest calibration spread | 0.41% | ≤ 1% | pass |

## Source traceability (secondary data)

The caption says only *"For specific citations, see Heffner and Heffner, 2003, and Heffner et al.,
2007."* **The figure keys no per-species source**, so an individual plotted species cannot be traced
to its primary study from this figure alone; both collective reviews are recorded in
`reference_tables/Heffner_etal_2014_Figure9_references.csv` with that statement in `note`.

## Pipeline

| file | role |
|---|---|
| `Heffner_etal_2014_Figure9_snapshot.R` | reproducible bitmap digitisation -> frozen snapshot (R: magick, poppler `pdfimages`); the earlier Python version is kept as `Heffner_etal_2014_Figure9_snapshot.py.retired` |
| `Heffner_etal_2014_Figure9_snapshot.csv` | constructed snapshot (the digitisation as captured, in the figure's own units) |
| `Heffner_etal_2014_Figure9.R` | snapshot -> analysis CSV + public TSV; `table_checks` |
| `Heffner_etal_2014_Figure9.csv` | analysis data |
| `reference_tables/Heffner_etal_2014_Figure9_references.csv` | the two collective sources the caption names |
| `reference_tables/Heffner_etal_2014_Figure9_definitions.csv` | data dictionary |
| `Heffner_etal_2014_Figure9_registry_row.xlsx` | paste-ready registry update |
| public TSV | `__Public/comparative-data/10.1121%2F1.4861344_Figure9.tsv` |

## Data role
**secondary** — a Heffner-lab compilation replotted here. Prefer any printed table or text value for
the same species.

<!-- errata:begin -->
<!-- errata:end -->

## Figure audit replot (2026-11-28)

Run from the repository root: `Rscript --vanilla Heffner_etal_2014/Heffner_etal_2014_Figure9_replot.R`. The script reads `Heffner_etal_2014_Figure9.csv` directly and writes `Heffner_etal_2014_Figure9_replot.png` beside it. Assistant inspection against the original source (PDF page 9): The vertical log scale, side assignments and 38 species labels are retained. Some closely spaced labels overlap in this simplified replot. Reconcile scale tick/leader positions and overlapping source labels. **Human visual signoff: pending.**

**2026-11-28 cross-item check:** Run `python3 Heffner_etal_2014/reference_tables/Heffner_etal_2014_Figures9_10_crosscheck.py` from the repository root. The repeated localization threshold agrees across 21 exact shared species labels to a median absolute 0.42% and maximum absolute 4.08% (least weasel), consistent with independent leader-line digitizations. The figures include additional nonshared species. No values were averaged or replaced; human visual signoff remains pending.

## Source audit continuation (2026-11-30; Heffner_etal_2014_Figure9)

Read all 34 source leader-label groups (38 species after splitting) and both sides of the original PDF p.9 log scale, including the crowded bat names, four paired labels, top180° and bottom1° anchors. Shared-label/source precision retained.

Assistant source comparison is complete at the extracted precision and recorded omissions. Human source/snapshot signoff remains pending.

Audit record: `____TODO/figure_source_review_2026-11-30.csv`; read-only geometry diagnostics where applicable: `python3 ____TODO/check_figure_source_geometry.py`. This does not substitute for human review.

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

Commands: `Rscript --vanilla Heffner_etal_2014/Heffner_etal_2014_Figure9.R`; `Rscript --vanilla Heffner_etal_2014/Heffner_etal_2014_Figure9_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

Capture context formerly above the snapshot header is retained below and in the layout declaration. Legacy counts/descriptions in these notes may refer to earlier audit stages.

```text
# Heffner_etal_2014_Figure9 constructed snapshot -- digitised leader-line scale positions.
# printed ticks [180, 100, 50, 20, 10, 5, 1] deg at px rows [171.5, 321.5, 501.0, 735.0, 914.5, 1093.5, 1506.5]; global log fit residuals (%): [-0.21, 0.26, -0.22, 0.44, -0.03, -0.31, 0.07]
# detected scale ticks (left/right inner): [31.0, 146.0, 171.5, 321.5, 350.5, 379.5, 414.5, 453.5, 501.0, 558.5, 632.5, 735.0, 763.5, 792.5, 827.5, 866.0, 914.5, 940.0, 972.0, 1007.5, 1045.5, 1093.5, 1151.0, 1225.0, 1327.5, 1506.5, 1532.5] / [20.0, 29.0, 146.0, 171.5, 321.5, 350.5, 379.5, 415.0, 453.5, 501.0, 558.5, 632.5, 735.0, 763.5, 792.5, 827.5, 866.0, 914.5, 940.0, 972.0, 1007.5, 1045.5, 1093.5, 1151.0, 1225.0, 1327.5, 1507.0, 1532.5]
```

## Replot comparison for Figure9 on 2026-12-02

Restored the grey vertical degree scale, grouped printed labels and original leader offsets from the frozen label rows. Run `Rscript --vanilla 'Heffner_etal_2014/Heffner_etal_2014_Figure9_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 9.
