# Carlo_Stevens_2013_Figure2

## Remaining-eleven source correction pass (2026-11-30)

Independent native arc/vertex readings show the overlapping circle and diamond have offset centres. Corrected copied A for mouse7 (135.3→136.8 thousand), B for monkey6 (94.0→92.1), and C for monkey6 (42.2→42.9). Confirmed both regression-line-covered B diamonds from their visible vertices. Preserved24 rows and original thickness estimates; no forced A=B+C adjustment. Removed diagnostic regression refits from normal build.

Assistant comparison complete at approximate0.5-thousand/0.005mm reading precision. Species are source marker identities; specimen/area identities are not supplied. Human signoff pending.

Commands from the repository root: `Rscript --vanilla Carlo_Stevens_2013/Carlo_Stevens_2013_Figure2.R`; `Rscript --vanilla Carlo_Stevens_2013/Carlo_Stevens_2013_Figure2_replot.R`. The replot reads only the item CSV. Output changes: `reference_tables/Carlo_Stevens_2013_Figure2_remaining11_output_diff.csv`; earlier capture: `reference_tables/Carlo_Stevens_2013_Figure2_pre_remaining11_capture.csv`. No merge was run.

The existing local supplement `pnas.201221398si.pdf` was also inspected: its one page provides histology and specimen metadata, with no raw point table. The current A minus B minus C residual is at most 0.6 thousand; this is a check, not a forced adjustment.

Earlier capture/review history follows; this pass supersedes conflicting old counts, copying assumptions and methods.

## Further source search and correction (2026-11-30)

PMC Figure2 retrieved at756x1582, lower than native2043x4275. EndNote PDF is byte-identical to local. PMC/PNAS supplement attempts returned HTML/error rather than a usable PDF. Concentric/line-covered points remain source occlusions; no substituted count.

Remaining: Concentric mouse/monkey near1.12mm and two panelB monkey glyphs under regression lines remain inseparable in available source.

Obtain original figure artwork or source count/thickness table with explicit species/area mapping. Do not use a lower-resolution PMC rendition or cross-paper substitution. Human signoff pending.

Earlier capture/review history follows; where it conflicts, the current correction above supersedes it.

## Source
Carlo, C. N., & Stevens, C. F. (2013). Structural uniformity of neocortex, revisited.
*PNAS*, 110(4), 1488–1493. https://doi.org/10.1073/pnas.1221398110 — Fig. 2 (p. 1489): number of
cells (A), neurons (B) and glia (C) under 1 mm² of cortical surface vs cortical thickness, for
mouse, rat, cat and monkey (M1, S1, parietal, temporal).

## Constructed snapshot (figure digitization)
No values are printed; the figure is an embedded 1-bit raster (2043 × 4275 px). The snapshot
`Carlo_Stevens_2013_Figure2_snapshot.csv` is produced by
`Carlo_Stevens_2013_Figure2_extract_snapshot.py` (AI assistant, 2026-10-28):
- **Calibration:** tick marks detected per panel (y 0–200 thousand, x 0–3 mm), linear fit;
  ~0.2 thousand cells and ~0.002 mm per pixel.
- **Markers:** normalised cross-correlation with the legend markers (circle = mouse, square = rat,
  triangle = cat, diamond = monkey); panels linked by identical abscissa.
- **Occlusions (flagged in `occluded_in`):** at 1.12 mm a mouse circle and a monkey diamond are
  concentric in all panels — the hidden marker takes the visible one's coordinates; two panel-B
  monkey markers on the regression lines (1.75, 1.78 mm) were found by a local template search.
- The script re-derives every value from the PDF; it refuses to overwrite a differing snapshot.

Validation (actual R run 2026-10-28, `table_checks`): 24 points = 8 mouse + 4 rat + 4 cat +
8 monkey, matching Table S1 (non-frontal specimen × area entries); max |A − (B + C)| = 0.9
thousand (A = neurons + glia, tolerance 1.5); regression slope/intercept A 18.3 / 120.8 (printed
18.8 / 121), C 21.1 / 22.8 (printed 21.1 / 23), B slope −3.0 (printed −2.7); mean ± SD neurons
93.8 ± 10.7 thousand (Results text: 94.0 ± 10.7). One mismatch: **panel B intercept** 98.2 vs
printed 94 — the printed intercept equals the printed mean, whereas a −2.7 slope through these
data implies ~98; panel B also shows both a solid and a dashed line. Reported, not corrected.

## Pipeline
| file | role |
|---|---|
| `Carlo_Stevens_2013_Figure2_extract_snapshot.py` | digitizer (Python: pymupdf, numpy, scipy) |
| `Carlo_Stevens_2013_Figure2_snapshot.csv` | constructed snapshot (per point: marker, thickness, A, B, C, A−(B+C), NCC scores, occlusion) |
| `Carlo_Stevens_2013_Figure2.R` | snapshot → CSV + public TSV; `table_checks` |
| `Carlo_Stevens_2013_Figure2.csv` | 24 rows, counts per mm² (thousands × 1000) |
| `reference_tables/Carlo_Stevens_2013_Figure2_definitions.csv` | data dictionary |
| `Carlo_Stevens_2013_Figure2_registry_row.xlsx` | registry row |
| public TSV | `__Public/comparative-data/10.1073%2Fpnas.1221398110_Figure2.tsv` |

## Data role
primary — but values are **digitized approximations** (`value_type`), not printed numbers. The
figure does not say which cortical area or specimen a point is; only species is known.

## Species
Legend labels kept (`species_as_published` = mouse/rat/cat/monkey); binomials from Table S1 via
`_keys/General/species_key.csv` (Mus sp., Rattus sp., Felis catus, Macaca mulatta).

## Replot check (2026-11-28)

Run `Rscript --vanilla Carlo_Stevens_2013/Carlo_Stevens_2013_Figure2_replot.R` from the repository root. It reads the 24-row item CSV directly and writes `Carlo_Stevens_2013_Figure2_replot.png`. The assistant compared the three panels, four marker identities, linear 0–3 mm and 0–200-thousand axes, and the shared x positions with PDF p. 2. The point clouds follow the source. Published regression lines are omitted, and overlapping/occluded symbols remain approximate. Independent source-to-snapshot point reconciliation and human visual signoff remain pending.

## Source audit continuation (2026-11-30; Carlo_Stevens_2013_Figure2)

Rechecked all three source panels, four glyph identities, shared cortical-thickness axis and A/B/C roles. The concentric mouse/monkey near 1.12 mm and two regression-line-obscured B monkeys remain source-limited; no separation invented.

Still unresolved: Concentric mouse/monkey near1.12mm and two panelB monkey glyphs under regression lines cannot be independently separated in this raster. Obtain author coordinates/higher-resolution source or explicitly reviewed separate glyph-center readings for these occluded observations. Human visual signoff pending.

Audit record: `____TODO/figure_source_review_2026-11-30.csv`; read-only geometry diagnostics where applicable: `python3 ____TODO/check_figure_source_geometry.py`. This does not substitute for human review.

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

Commands: `Rscript --vanilla Carlo_Stevens_2013/Carlo_Stevens_2013_Figure2.R`; `Rscript --vanilla Carlo_Stevens_2013/Carlo_Stevens_2013_Figure2_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

## Replot comparison for Figure2 on 2026-12-02

The three caption equations use intercepts 121, 94 and 23 and slopes 18.8, −2.7 and 21.1 in plotted thousands. B also has a horizontal reference at the published mean of 94. The caption-based B regression sits slightly below the drawn dashed stroke. Run `Rscript --vanilla 'Carlo_Stevens_2013/Carlo_Stevens_2013_Figure2_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 2.
