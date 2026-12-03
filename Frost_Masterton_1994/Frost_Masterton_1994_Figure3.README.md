# Frost & Masterton 1994 — Figure 3

Frost and Masterton (1994), *Hearing Research* 76:67–72, doi:10.1016/0378-5955(94)90088-4. Local source `Frost_Masterton_1994.pdf`, Figure 3 on printed p.70/PDF p.4. The figure compares four averaged audiograms. Only the two **new measurements from this paper** were extracted: `d` = *Monodelphis domestica* and `e` = *Marmosa elegans*. The `v` *Didelphis virginiana* and `r` laboratory rat curves are explicitly credited to Ravizza, Heffner & Masterton 1969 and Kelly & Masterton 1977, and are omitted to avoid secondary duplicate measurements. Source series identity and the frequency order are retained.

The existing `ResultsText` item reports hearing ranges and best thresholds, not the full per-frequency curves. Figure 3 therefore adds distinct primary observations. `Frost_Masterton_1994_Figure3_snapshot.csv` records marker-center positions read from a 250-dpi source-page render, the 0/90 dB axis anchors, source order, and the two primary series. `Rscript --vanilla Frost_Masterton_1994/Frost_Masterton_1994_Figure3.R` writes the 18-row CSV and DOI-coded public TSV. Values are approximate graph readings in dB SPL, not the authors' underlying raw thresholds. The crowded 64–85 kHz points have greater visual uncertainty; the 85 kHz readings agree with the Results text (86 dB for *Monodelphis*, 78 dB for *Marmosa*) within about 0.5 dB. No error bars are printed in Figure 3. The x axis is logarithmic; the caption's frequency unit is Hz, represented here as kHz with an explicit column label.

Run `Rscript --vanilla Frost_Masterton_1994/Frost_Masterton_1994_Figure3_replot.R` to read the extracted CSV and save `Frost_Masterton_1994_Figure3_replot.png`. The replot preserves the two primary series, source frequency order, logarithmic frequency axis, dB SPL axis, and the 60 dB guide. It omits the two cited older-study curves and does not recreate the source's letter glyph markers. The replot was inspected against the source figure on 2026-11-26; human visual signoff remains pending. Keep this curve item separate from the paper-reported summary values in `ResultsText`.

## Source audit continuation (2026-11-30; Frost_Masterton_1994_Figure3)

Read all 18 d/e positions against PDF p.4 Figure3, including 1-kHz high thresholds and 64/75/85-kHz endpoints, log Hz axis represented as kHz, and source letter identities. Secondary rat/Didelphis curves remain deliberately omitted.

Assistant source comparison is complete at the extracted precision and recorded omissions. Human source/snapshot signoff remains pending.

Audit record: `____TODO/figure_source_review_2026-11-30.csv`; read-only geometry diagnostics where applicable: `python3 ____TODO/check_figure_source_geometry.py`. This does not substitute for human review.

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

Commands: `Rscript --vanilla Frost_Masterton_1994/Frost_Masterton_1994_Figure3.R`; `Rscript --vanilla Frost_Masterton_1994/Frost_Masterton_1994_Figure3_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

## Replot comparison for Figure3 on 2026-12-02

Restored the octave frequency scale in Hz and the source’s d/e letter glyphs on solid line segments. The two extracted species retain their key. Run `Rscript --vanilla 'Frost_Masterton_1994/Frost_Masterton_1994_Figure3_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 4.
