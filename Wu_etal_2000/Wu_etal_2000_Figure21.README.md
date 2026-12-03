# Wu et al. 2000, Figure 21

## Remaining-eleven source correction pass (2026-11-30)

The source uses uncapped vertical SEM stems. Read all three M1 terminal tips from native1000x684 artwork at rows567/566/562, corresponding to cropped-reference590/589/585. Upper endpoints become13/13/16µA; SEMs from rounded means are approximately2/1/3µA. All20 means and previous SMA corrections retained. Replot now uses uncapped stems, with native-pixel precision explicit.

Assistant endpoint comparison complete at the stated coarse pixel precision; M1 SEMs are especially sensitive to rounding. Human visual signoff pending.

Commands from the repository root: `Rscript --vanilla Wu_etal_2000/Wu_etal_2000_Figure21.R`; `Rscript --vanilla Wu_etal_2000/Wu_etal_2000_Figure21_replot.R`. The replot reads only the item CSV. Output changes: `reference_tables/Wu_etal_2000_Figure21_remaining11_output_diff.csv`; earlier capture: `reference_tables/Wu_etal_2000_Figure21_pre_remaining11_capture.csv`. No merge was run.

The M1 SEM magnitudes are differences between independently rounded approximate means/endpoints; their small size makes quantization material. The existing ±2µA digitization halfwidth is retained. The source has no horizontal caps; the replot now matches its uncapped stems.

Earlier capture/review history follows; this pass supersedes conflicting old counts, copying assumptions and methods.

## Further source search and correction (2026-11-30)

Inspected original native1000x684 300-dpi Figure21 from source PDF34, rather than950x670 saved crop. M1 stems are only a few pixels above thick outlines, without separable caps. Wiley/title searches yielded no better usable source. Prior three SMA corrections retained.

Remaining: Three tiny M1 upper SEM tips remain inseparable from bar outlines in original300-dpi artwork.

Obtain original EPS/TIFF or a numerical mean/SEM table for M1 forelimb/trunk/hindlimb; leave those3 SEMs blank. Human signoff pending.

Earlier capture/review history follows; where it conflicts, the current correction above supersedes it.

Wu, C. W.-H., Bichot, N. P., & Kaas, J. H. (2000). Converging evidence from microstimulation, architecture, and connections for multiple motor areas in the frontal and cingulate cortex of prosimian primates. *The Journal of Comparative Neurology*, 423(1), 140–177. DOI: [10.1002/1096-9861(20000717)423:1<140::AID-CNE12>3.0.CO;2-3](https://doi.org/10.1002/1096-9861(20000717)423:1%3C140::AID-CNE12%3E3.0.CO;2-3).

## Source and extraction

Figure 21 is on printed page 173 / page 34 of the exact EndNote PDF at `/Users/crossmodal/Documents/References.Data/PDF/1504569911/Wu-2000-Converging evidence from microstimulat.pdf`. The source PDF remains in the personal EndNote library. `reference_tables/Wu_etal_2000_Figure21_source.png` is a 300-dpi crop of that page for audit. `reference_tables/Wu_etal_2000_Figure21_pixel_readings.csv` preserves the 20 bar and upper-whisker coordinates, physical left-to-right order, area, movement category and source x position. The two axis ticks used for calibration are in `reference_tables/Wu_etal_2000_Figure21_axis.csv`. The independent digitization reading uncertainty is about ±3 pixels, or ±2 µA; it is not an SEM.

`Wu_etal_2000_Figure21_snapshot.R` reads those frozen coordinate tables, converts the source's linear axis to approximate µA values, and writes `Wu_etal_2000_Figure21_snapshot.csv`; it refuses to replace a differing snapshot. The item reader only reads that snapshot for scientific values. The caption states that the plotted means and error bars are averages and SEM across cases, so the upper-whisker distance is reported as approximate SEM. The three tiny M1 whisker endpoints were not legible in the preserved image; those SEM fields are blank. No lower endpoint or individual-case threshold is invented. The paper prints *Galago garnetti*; the analysis file retains that label and maps it to *Otolemur garnettii* using NCBI taxid 30611 and [MDD's synonym record](https://www.mammaldiversity.org/taxon/1001050/).

## Build and replot

From the repository root, run:

```sh
Rscript --vanilla Wu_etal_2000/Wu_etal_2000_Figure21_snapshot.R
Rscript --vanilla Wu_etal_2000/Wu_etal_2000_Figure21.R
Rscript --vanilla Wu_etal_2000/Wu_etal_2000_Figure21_replot.R
```

The first command reproduced the frozen snapshot identically on 2026-11-23. The second wrote the 20-row local CSV and DOI-coded public TSV. The standalone base-R replot reads only the analysis CSV and writes `Wu_etal_2000_Figure21_replot.png` beside it. Codex inspected the replot against the preserved source crop on 2026-11-23: area order, five movement-category identities, relative bar heights, linear threshold scale and legible upper SEM endpoints match the source shape. The replot simplifies the source hatching and group spacing; it omits the three unreadable M1 SEM whiskers and the neighboring Figure 22. This is an AI visual check, not human signoff, which remains pending.

## Additional assistant check

Internal endpoint screen (2026-11-28): `python3 ____TODO/check_figure_internal_arithmetic.py` confirms mean + SEM = extracted upper endpoint for all 17 available caps. Three tiny M1 source caps remain unread; this arithmetic cannot recover them. Human visual signoff remains pending.

## Source audit continuation (2026-11-30; Wu_etal_2000_Figure21)

Checked20 means/17 visible SEM endpoints against source pixels. Corrected three SMA endpoint rows546→554,533→538,541→548; means unchanged. Source stem-column drift is within the bar width; three tiny M1 whiskers still cannot be read independently.

Still unresolved: Three tiny M1 upper SEM whiskers remain unreadable. Obtain a higher-resolution Figure21 or author SEM table for M1 forelimb/trunk/hindlimb; keep their endpoint fields blank. Human visual signoff pending.

Audit record: `____TODO/figure_source_review_2026-11-30.csv`; read-only geometry diagnostics where applicable: `python3 ____TODO/check_figure_source_geometry.py`. This does not substitute for human review.

### Corrected SMA upper SEM readings (2026-11-30)

The three source SMA whisker tips lie at y=554, 538 and 548, in stem columns398,416 and433. The previous endpoint rows546,533 and541 fell above the visible ink. Corrected the frozen pixel-readings reference and snapshot; approximate upper endpoints change41→36,49→46 and44→40 µA, and corresponding SEM lengths9→4,8→5 and8→4 µA. All20 mean values remain unchanged. The three unreadable M1 SEMs remain blank.

Ran `Rscript --vanilla Wu_etal_2000/Wu_etal_2000_Figure21.R` and `Rscript --vanilla Wu_etal_2000/Wu_etal_2000_Figure21_replot.R`; inspected the new PNG against the original crop. Source hatching is simplified; the three M1 uncertainties and neighboring Figure22 remain omitted. The corrected SMA stems now follow the native source. `Rscript --vanilla Wu_etal_2000/Wu_etal_2000_Figure21_snapshot.R` then verified that the corrected frozen coordinate table reproduces the snapshot byte for byte without replacing it. Full six-cell output diff: `reference_tables/Wu_etal_2000_Figure21_source_audit_output_diff.csv`. Human signoff remains pending.

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

Commands: `Rscript --vanilla Wu_etal_2000/Wu_etal_2000_Figure21.R`; `Rscript --vanilla Wu_etal_2000/Wu_etal_2000_Figure21_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

Capture context formerly above the snapshot header is retained below and in the layout declaration. Legacy counts/descriptions in these notes may refer to earlier audit stages.

```text
"Figure 21","Stimulation thresholds by cortical area and evoked movement category; mean and SEM digitized from 300-dpi source image","","","","","","","",""
```

## Metadata consistency audit (2026-12-01)

Reclassified the trailing snapshot note as context. Source area/series order and uncapped SEM stems remain present; hatching is simplified and neighboring Figure 22 is omitted. Approximate M1 endpoints retain their documented reading limits.

Scientific values, units, source row order and existing identity/quality caveats are unchanged. The metadata index in `_keys/figure_metadata.json` records the analysis row unit and evidence locations; item-field dictionaries describe every analysis column.

Commands from the repository root: `Rscript --vanilla Wu_etal_2000/Wu_etal_2000_Figure21.R`; `Rscript --vanilla Wu_etal_2000/Wu_etal_2000_Figure21_replot.R`. The saved replot PNG is byte-identical to the pre-metadata version. Assistant inspection against the preserved source confirmed the same panels, series, axis scales, relative shape and available uncertainty. This is a metadata/shape check; human scientific/visual signoff remains pending.

## Replot comparison for Figure21 on 2026-12-02

Matched the horizontal anatomical labels, open axes and compact plot proportions. The source’s textured fills remain approximated in greyscale. Run `Rscript --vanilla 'Wu_etal_2000/Wu_etal_2000_Figure21_replot.R'` from the repository root for the adjacent PNG. Source comparison used the preserved native figure image.
