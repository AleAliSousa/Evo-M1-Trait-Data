# Heffner et al. (1994c) — Figure 7 (digitised), interaural distance vs localization acuity

Heffner, R. S., Heffner, H. E., Kearns, D., Vogel, J., & Koay, G. (1994). *Sound localization in
chinchillas. I: Left/right discriminations.* Hearing Research 80, 247–257.
https://doi.org/10.1016/0378-5955(94)90116-3

**Item:** `Heffner_etal_1994_c_Figure7` · **Item encoded:** `10.1016%2F0378-5955(94)90116-3_Figure7` ·
**Public TSV:** `__Public/comparative-data/10.1016%2F0378-5955(94)90116-3_Figure7.tsv`

**Fig. 7** (p. 254). Two panels. The **left** panel — the only one digitised — plots
sound-localization threshold (deg) against interaural distance (µs) for **29 mammals** on log–log
axes. The **right** panel plots the same relation after partialling out the width of the field of
best vision; those are *residuals*, a derived quantity, and were deliberately not digitised.

## ⚠️ The lowest-confidence item in this folder. Read this before using it.

In this figure **the two-letter species codes are the plotted symbols**: a round dot is drawn only
where a code had to be displaced to avoid a collision, and is then joined to its code by a leader
line. The page is also a **200-ppi bilevel scan**, and its abscissa ticks are not evenly log-spaced.
Both facts limit what can be read out, and both are quantified below.

## Method, precision, and what was resolved

- **Digitisation method:** pixel digitisation of the page scan (1700 × 2200 px, cropped to rows
  1230–1720 / columns 200–1460) by `Heffner_etal_1994_c_Figure7_extract.py` (conda env `python`),
  run 2026-10-31; a second run reports "snapshot unchanged". Dot markers were isolated by binary
  erosion (which removes the 2–3 px letter strokes and leader lines) and matched to the detected
  ink; code positions are the ink centroid inside a hand-read bounding box, so the *coordinate* is
  always machine-measured and only the *region* is human-specified.
- **Estimated error in the figure's own units — two components, both large:**
  1. **Calibration.** A single log fit to the five printed abscissa ticks (50, 100, 300, 1000,
     3000 µs) leaves residuals of **−10.9% to +10.5%**; the ordinate fits to −1.9% to +1.5%.
     Primary values therefore use piecewise log interpolation between adjacent printed ticks, with
     the single-fit values carried as `*_globalfit` and the difference as
     `calibration_spread_pct_x` / `_y`.
  2. **Code displacement.** A displaced code can sit up to about one character from its datum.
     Checked against this paper's own Table 1 (11 species in both), the **six dot-anchored species
     agree to within 2.7%**, while the **five code-anchored species scatter from −40.9% to +11.6%**
     — *Sp* (spiny mouse) reads 11.2° here against the 19.0° Table 1 prints.
- **Points contained vs resolved: the panel contains 29 plotted species.** **13 of them sit on 8
  printed dots** and **16 are located only by their printed code**. Of the 13 dot-anchored species,
  **8 are inferred from a shared marker**: the dots for *Gr/K*, *C/Op*, *Mk/P* and *SI/D* each serve
  two species, which therefore receive identical coordinates (`shares_marker_with`). Every row
  carries its `position_basis`.

## Cross-check against this paper's own Table 1 (actual R run 2026-10-31)

| code | Table 1 species | Table 1 (deg) | digitised (deg) | diff | basis |
|---|---|---|---|---|---|
| Gm | Grasshopper mouse | 19.3 | 18.78 | −2.7% | dot |
| Gr | Gerbil | 27.0 | 27.30 | +1.1% | dot |
| K | Kangaroo rat | 27.0 | 27.30 | +1.1% | dot |
| Mb | Blind mole rat | 180.0 | 180.09 | 0.0% | dot |
| Rd | Norway rat (domestic) | 11.1 | 11.18 | +0.7% | dot |
| Rw | Norway rat (wild) | 12.8 | 12.51 | −2.3% | dot |
| Ch | Chinchilla | 15.6 | 17.41 | +11.6% | code |
| Gh | Groundhog | 27.8 | 26.57 | −4.4% | code |
| N | Naked mole rat | 63.0 | 60.39 | −4.1% | code |
| Wr | Wood rat | 19.0 | 18.23 | −4.1% | code |
| **Sp** | **Spiny mouse** | **19.0** | **11.23** | **−40.9%** | **code** |

`table_checks` records the dot-anchored maximum (2.7%, pass) and the code-anchored maximum
(40.9%, **mismatch by design** — the check exists to quantify label displacement, not to pass).

## Source traceability (secondary data)

`reference_tables/Heffner_etal_1994_c_Figure7_references.csv` resolves each of the 29 codes to a
full bibliography entry, taking the citation key from the Fig. 7 legend where it gives one and
otherwise from the Table 1 Source column (the legend explicitly directs the reader there for
"remaining citations"). **Five codes are unresolved and say so in `note`: D (dog), H (horse),
M (man), Mk (macaque) and W (least weasel)** — neither the legend nor Table 1 keys a source for
them, and they are not guessed. The legend's common names are frozen verbatim (including its own
"domestic Nmway rat") in `reference_tables/Heffner_etal_1994_c_Figure7_legend_codes.csv`.

## Pipeline

| file | role |
|---|---|
| `Heffner_etal_1994_c_Figure7_extract.py` | reproducible bitmap digitisation -> frozen snapshot (Python: pymupdf, numpy, scipy, pandas, pillow) |
| `Heffner_etal_1994_c_Figure7_snapshot.csv` | constructed snapshot (the digitisation as captured, in the figure's own units) |
| `Heffner_etal_1994_c_Figure7.R` | snapshot -> analysis CSV + public TSV; `table_checks` |
| `Heffner_etal_1994_c_Figure7.csv` | analysis data |
| `Heffner_etal_1994_c_Figure7_digitisation_check.png` | overlay check: detected markers and values drawn on the bitmap |
| `reference_tables/Heffner_etal_1994_c_Figure7_legend_codes.csv` | code → common name as printed in the legend |
| `reference_tables/Heffner_etal_1994_c_Figure7_references.csv` | per-code sources, with the five unresolved codes declared |
| `reference_tables/Heffner_etal_1994_c_Figure7_definitions.csv` | data dictionary |
| `Heffner_etal_1994_c_Figure7_registry_row.xlsx` | paste-ready registry update |
| public TSV | `__Public/comparative-data/10.1016%2F0378-5955(94)90116-3_Figure7.tsv` |

## Data role
**secondary** — a Heffner-lab compilation. **Prefer `Heffner_etal_1994_c_Table1` and the other
registered Heffner items wherever they cover the same species**; this item's value is as a roster
of which 29 species the relationship was built on, and as the only source for the *interaural
distance* axis.

<!-- errata:begin -->
## Errata

Generated from `reference_tables/Heffner_etal_1994_c_errata.csv` by `_tools/dataset_builder/render_errata.R` -- edit the CSV, not this block. See `_tools/dataset_builder/ERRATA_CONVENTION.md`.

| id | variable | where printed | printed | repo value before | issue | proposed | status | evidence | note |
|---|---|---|---|---|---|---|---|---|---|
| Heffner_etal_1994_c-E002 | source_ref_key | Fig. 7, p. 254, species code "Wr" (wood rat); the legend directs the reader to the Table 1 Source column for the remaining citations | Heffner and Heffner, 1988a | Heffner and Heffner, 1988a | publication_ambiguity |  | proposed | Table 1 (p. 253) cites "Heffner and Heffner, 1988a" for BOTH the wood rat (19.0 deg) and the grasshopper mouse (19.3 deg). The reference list (p. 256) gives 1988a as "Sound localization in a predatory rodent, the northern grasshopper mouse (Onychomys leucogaster). J. Comp. Psychol. 102, 66-71", a paper whose title names only Onychomys leucogaster. No separate wood-rat source appears anywhere in this paper. | The repo keeps the printed citation key. A wood-rat (Neotoma floridana) localization threshold may be reported within the 1988a paper alongside the grasshopper mouse, or the key may be a typesetting slip for a different Heffner & Heffner 1988 letter; not resolvable from this PDF. Do not treat the 1988a citation as verified provenance for the wood-rat value. Raised on the Table 1 cell as Heffner_etal_1994_c-E001; recorded here because the Figure 7 item joins to the same printed key. |

1 recorded, 1 open (proposed), 0 confirmed, 0 withdrawn.
<!-- errata:end -->

## Figure audit replot (2026-11-28)

Run from the repository root: `Rscript --vanilla Heffner_etal_1994_c/Heffner_etal_1994_c_Figure7_replot.R`. The script reads `Heffner_etal_1994_c_Figure7.csv` directly and writes `Heffner_etal_1994_c_Figure7_replot.png` beside it. Assistant inspection against the original source (PDF page 8): 29 species-code markers reproduce the left-panel log-log pattern; the right residual panel and published regression are outside this item. Review code-centroid positions and source label collisions individually. **Human visual signoff: pending.**

## Source audit continuation (2026-11-30; Heffner_etal_1994_c_Figure7)

Reviewed all 29 code/dot source positions, eight shared dots and the code-centroid versus displaced-dot distinction on native left-panel source overlay. Sp code position is retained as a glyph anchor, not silently moved to the Table1 value.

Assistant source comparison is complete at the extracted precision and recorded omissions. Human source/snapshot signoff remains pending.

Audit record: `____TODO/figure_source_review_2026-11-30.csv`; read-only geometry diagnostics where applicable: `python3 ____TODO/check_figure_source_geometry.py`. This does not substitute for human review.

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

Commands: `Rscript --vanilla Heffner_etal_1994_c/Heffner_etal_1994_c_Figure7.R`; `Rscript --vanilla Heffner_etal_1994_c/Heffner_etal_1994_c_Figure7_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

Capture context formerly above the snapshot header is retained below and in the layout declaration. Legacy counts/descriptions in these notes may refer to earlier audit stages.

```text
# Heffner_etal_1994_c_Figure7 constructed snapshot -- left panel (first-order correlation).
# crop of the 200-ppi page scan: rows 1230-1720, cols 200-1460.
# x ticks [50, 100, 300, 1000, 3000] us at px cols [390.5, 449.8, 514.5, 612.5, 692.5]; single-log-fit residuals (%): [-1.7, 10.5, -10.9, 2.0, 1.4]
# y ticks [200, 50, 10, 5, 2, 1] deg at px rows [186.0, 245.5, 316.0, 344.5, 385.5, 414.0]; single-log-fit residuals (%): [-0.0, 0.7, -1.7, 1.5, -1.9, 1.4]
# 29 species plotted; 13 located on 8 printed dots, 16 by their printed code.
# the right panel (residuals after removing field of best vision) is NOT digitised.
```

## Replot comparison for Figure7 on 2026-12-02

Restored the first-order correlation stroke on the left-panel log axes. The partial-correlation panel is outside the extraction. Run `Rscript --vanilla 'Heffner_etal_1994_c/Heffner_etal_1994_c_Figure7_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 8. [Reference-line readings](reference_tables/Heffner_etal_1994_c_Figure7_reference_lines.csv) give the stroke endpoints and axis ticks in full-page pixels from `pdftoppm -scale-to 1500` with the origin at the upper left. These readings describe the printed line. The item CSV supplies the observations.
