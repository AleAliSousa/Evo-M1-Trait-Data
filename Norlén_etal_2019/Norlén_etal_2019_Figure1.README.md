# Figure 1 — chimpanzee sugar concentration response

Norlén et al. 2019, PDF p. 4 / printed p. 32, Figure 1. The five panels show sucrose, fructose, glucose, maltose and lactose preference against water for three Western chimpanzees. Each plotted point is the mean of ten one-minute trials per animal. The paper does not give individual IDs; circle, square and triangle are retained as plotted series labels, without assigning animal identities. The x axis is logarithmic concentration in mM; the y axis is preference percent. Dotted reference levels are 50% chance and 66.7% preference criterion.

`Norlén_etal_2019_Figure1_snapshot.csv` records approximate point centres in a 1,489-pixel-wide rendering of the held source PDF, along with each panel's plotted axis endpoints. `Norlén_etal_2019_Figure1.R` reads that snapshot directly, converts the logarithmic x and linear y coordinates, and writes the item CSV and DOI-coded public TSV. The full concentration curves are distinct from the built Table 1 thresholds and Figures 2–3 categorical comparisons. Do not treat this as additional animals in a merge.

Ran `Rscript --vanilla Norlén_etal_2019/Norlén_etal_2019_Figure1.R` and `Rscript --vanilla Norlén_etal_2019/Norlén_etal_2019_Figure1_replot.R` on 2026-11-26. The separate replot reads the item CSV and preserves panel order, the three printed symbols, log x scale, percent y scale, and criterion lines. The generated PNG was inspected side by side with the source: the main curves, peaks, and thresholds follow the printed shape; some close/overlapping points remain approximate. The caption says mean ± SD, but the source panels show three individual chimpanzee traces without discernible SD whiskers (also checked against the native 600-dpi page image); no numeric SD endpoints are plotted or invented. Replot inspection is an internal shape check, not human visual signoff.

**2026-11-28 source-uncertainty clarification:** PDF p. 4 contains three symbol-coded animal traces per sugar. The caption's mean ± SD wording does not supply per-point SD values, and the figure itself has no separately drawn SD bars. The source/image distinction is recorded in the uncertainty audit ledger; no snapshot or item values changed. Human visual signoff remains pending.

## Source-coordinate audit (2026-11-30)

Compared all 92 former frozen positions with a fresh 1,489-pixel-wide source-page render and individual point crops. The former Maltose/circle/order 4 row (x=1129, y=792) has no source ink within a 16-pixel neighborhood and lies above the rising connecting line. The next recorded circle (x=1163, y=793) already represents the visible high circle. Removed the unsupported row; later circle orders were reduced by one. The snapshot and reader now contain 91 points. Other approximate coordinates were retained; clipped/overlapping symbol centers remain subject to source resolution. The source caption's SD wording still supplies no separately resolvable SD endpoints.

Ran `Rscript --vanilla Norlén_etal_2019/Norlén_etal_2019_Figure1.R` and `Rscript --vanilla Norlén_etal_2019/Norlén_etal_2019_Figure1_replot.R`, and inspected the new PNG against all five source panels. The unsupported approximately 60.3-mM / 78.6% Maltose observation is absent; the other scientific values are unchanged. Subsequent `source_order` and the two circle `point_order` fields shift accordingly. The replot retains all three series and the log concentration/linear preference axes; source SD is not invented. No merge was run. Human signoff remains pending.

Read-only source check: `python3 ____TODO/check_figure_source_geometry.py`. Full output diff: `reference_tables/Norlén_etal_2019_Figure1_source_audit_output_diff.csv`.

## Source audit continuation (2026-11-30; Norlén_etal_2019_Figure1)

Inspected former92 source positions and all five panels. Removed the unsupported Maltose circle at1129,792;91 positions remain. Original log concentration, percent preference, three symbols and source criterion lines retained. Caption SD wording has no separable source SD caps.

Assistant source comparison is complete at the extracted precision and recorded omissions. Human source/snapshot signoff remains pending.

Audit record: `____TODO/figure_source_review_2026-11-30.csv`; read-only geometry diagnostics where applicable: `python3 ____TODO/check_figure_source_geometry.py`. This does not substitute for human review.

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

Commands: `Rscript --vanilla Norlén_etal_2019/Norlén_etal_2019_Figure1.R`; `Rscript --vanilla Norlén_etal_2019/Norlén_etal_2019_Figure1_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

## Replot comparison for Figure1 on 2026-12-02

Restored the 10, 100 and 1000 mM ticks and the two chance and preference reference levels on each panel. Run `Rscript --vanilla 'Norlén_etal_2019/Norlén_etal_2019_Figure1_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 4.
