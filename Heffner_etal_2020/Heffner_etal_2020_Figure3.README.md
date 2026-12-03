# Heffner, Koay & Heffner (2020), Figure 3

## Further source search and correction (2026-11-30)

Publisher Figure3 (1431x1166) and 600-dpi original vector crop resolve Alpaca=m069, Pig=m068, Reindeer=m070. Split merged PigReindeer label; m067/c067 are unlabeled overlapping source circles. All77 source glyphs retained. Reader and replot rerun/inspected.

Retain source-only assignments, anonymous glyphs and comparative provenance caveats; human signoff pending.

Output changes: `reference_tables/Heffner_etal_2020_Figure3_followup_output_diff.csv`. Commands: `Rscript --vanilla Heffner_etal_2020/Heffner_etal_2020_Figure3.R`; `Rscript --vanilla Heffner_etal_2020/Heffner_etal_2020_Figure3_replot.R`. The assistant inspected the new PNG against the source. No merge was run.

Earlier capture/review history follows; where it conflicts, the current correction above supersedes it.

Source: *Hearing and sound localization in Cottontail rabbits, Sylvilagus floridanus*, J Comp Physiol A 206:543–552, DOI 10.1007/s00359-020-01424-8. Original PDF p. 6 / printed p. 548. Both axes are logarithmic: functional interaural distance in microseconds and the high-frequency hearing limit at 60 dB SPL in kHz.

## Source audit correction, 2026-11-30

The old 79-row snapshot was a list of size-filtered vector paths, not 79 complete plotted markers. It omitted all 11 square markers because those are PDF rectangles, represented the three open diamonds with separate edge paths, retained several arrowheads/white masking paths, and merged two closely overlapping circles. The corrected snapshot has **77 complete source glyphs: 55 circles, 11 squares, six triangles, three diamonds and two stars**. This agrees with the caption's 74 regression observations plus three excluded subterranean species; matching this count alone does not establish biological independence or identify unlabeled marks.

`reference_tables/Heffner_etal_2020_Figure3_source_marker_audit.csv` preserves the source PDF SHA-256, zero-based `pdfplumber` object indices, assembled source bounding boxes, directly reviewed shape/fill and stable marker IDs. Existing `m` IDs are retained when their glyph survives; `s` IDs identify recovered square objects, and `c067` is the separately drawn circle next to `m067`. Fourteen prior path rows were removed and twelve complete glyph rows added. The three retained diamond representatives and one circle formerly centered on a masking path were recalibrated. Other existing coordinates were retained where they agree with the complete source glyph within 0.05 PDF points; this is a rounding/geometry tolerance, not biological uncertainty. Source tick fits retain the earlier approximately 0.57% x / 0.54% y calibration spread.

Source-visible label/leader corrections include all six named bats, the two prairie-dog species, domestic mouse, grasshopper mouse, gerbil, kangaroo rat, chipmunk, groundhog and wood rat. The printed “Prairie dogs” block is a group heading. `prior_marker_id` and `prior_…` Koay diagnostics preserve the former assignments without presenting their old percentage differences as comparisons of the corrected coordinates. They were not used to select source marks. The legacy automatic assignment script now preserves the curated source-audit table.

Two overlapping source circles near the alpaca label (`m067` and `c067`) and the adjacent Pig/Reindeer label block remain unresolved. Other crowded source assignments retain their explicit confidence flags. An unassigned glyph is labeled `no_resolved_label_assignment`; that does not assert the source has no label. Human source/snapshot visual signoff remains pending.

## Build and verification

From the repository root:

```sh
Rscript --vanilla Heffner_etal_2020/Heffner_etal_2020_Figure3.R
Rscript --vanilla Heffner_etal_2020/Heffner_etal_2020_Figure3_replot.R
python3 ____TODO/check_figure_source_geometry.py
```

The item reader reads the frozen snapshot and assignment sidecar and writes the 77-row item CSV and `__Public/comparative-data/10.1007%2Fs00359-020-01424-8_Figure3.tsv`. It checks the observed glyph counts and derives caption groups from the **source shape**, independently of uncertain species names. The standalone base-R replot reads only the item CSV and retains actual shapes, black/grey/white interiors, both log axes and source units. The PNG was run and inspected against the original PDF on 2026-11-30, including every square and the three assembled diamonds. Source labels and the regression line are omitted; stars use base R's star glyph. No fit or merge is run.

The revised `Figure3_extract.py` uses the reviewed source-object map and validates an existing frozen snapshot without writing it. Running it on 2026-11-30 verified all 77 glyphs, source hash, source object membership, shape/fill and calibrated values; the snapshot remained unchanged. This was a validation run, not a fresh digitization. If the snapshot is absent it can construct a new table from the reviewed original PDF objects. It never overwrites an existing snapshot.

The full cell-level before/after output diff is `reference_tables/Heffner_etal_2020_Figure3_source_audit_output_diff.csv`. Changes include removed non-glyph rows, recovered squares/overlapping circle, three diamond centers and the masking-path circle, label/confidence metadata, visible fills, and the two new source-shape/fill columns. No merge was rerun.

## Data role and independent primary values

This figure compiles earlier literature and supplies **no per-point reference key**. Its comparative coordinates are provenance/comparison material and must not enter a merge. Species identity remains separate from source geometry; agreement with an older compilation is not independent biological replication.

The paper's own cottontail measurements are quoted in `reference_tables/Heffner_etal_2020_cottontail_values_from_text.csv`: use those text values for primary data. The abstract prints a conflicting 32-kHz high limit, while Results/Discussion print 56 kHz. The reported 7.5-octave range from 300 Hz supports 56 kHz; the original curator correspondence is recorded in the restricted compilation. The source star independently reads approximately 56.17 kHz. This publication discrepancy is preserved rather than replacing either printed statement. The cottontail text values and their merge treatment were unchanged by this audit.

## Source audit continuation (2026-11-30; Heffner_etal_2020_Figure3)

Whole-glyph PDF object audit corrected 79 path candidates to77 source glyphs, recovered11 squares and an overlapping circle, assembled3 diamonds, removed14 non-glyph/edge candidates and corrected source-visible label assignments. Source shape/fill now drives caption classes. Alpaca overlapping circles and Pig/Reindeer remain unresolved.

Still unresolved: m067/c067 overlap at the alpaca label; Pig/Reindeer is a merged label block. Anonymous source glyphs are resolved but these individual species assignments are not. Resolve those label-to-glyph relationships from an author source or independent source annotation; retain77 glyphs and explicit assignment uncertainty. Human visual signoff pending.

Audit record: `____TODO/figure_source_review_2026-11-30.csv`; read-only geometry diagnostics where applicable: `python3 ____TODO/check_figure_source_geometry.py`. This does not substitute for human review.

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

Commands: `Rscript --vanilla Heffner_etal_2020/Heffner_etal_2020_Figure3.R`; `Rscript --vanilla Heffner_etal_2020/Heffner_etal_2020_Figure3_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

## Replot comparison for Figure3 on 2026-12-02

Restored the published log10 regression, log10(y) = 2.67 − 0.412 log10(x), for the authors’ 74 included observations. All extracted marker classes remain visible. Run `Rscript --vanilla 'Heffner_etal_2020/Heffner_etal_2020_Figure3_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 6.
