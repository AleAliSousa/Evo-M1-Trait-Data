# Heffner et al. (2007) — Figure 4 (digitised), retinal isodensity contours

## Remaining-eleven source correction pass (2026-11-30)

Reviewed complete native-pixel zone masks, including both Ph75% components, label-hole filling and explicit optic-disc exclusions. Deposited indexed masks, editable SVG, every pixel-edge vertex, source overlays, construction record and read-only trace/mask checks. Corrected all dependent areas, percentages and extents; new ≥75% areas are Ph0.439/Cp0.289mm2, with2/1 components. Added a contour replot reading geometry carried in the item CSV.

Assistant comparison complete at native-pixel mask precision; retain boundary sensitivity and exclusion conventions. Human visual signoff pending.

Commands from the repository root: `Rscript --vanilla Heffner_etal_2007/Heffner_etal_2007_Figure4.R`; `Rscript --vanilla Heffner_etal_2007/Heffner_etal_2007_Figure4_replot.R`. The replot reads only the item CSV. Output changes: `reference_tables/Heffner_etal_2007_Figure4_remaining11_output_diff.csv`; earlier capture: `reference_tables/Heffner_etal_2007_Figure4_pre_remaining11_capture.csv`. No merge was run.

Mask conventions: the outer retinal envelope retains the optic-disc footprint in its denominator; the disc interior plus one native-pixel rim is excluded from the density zones. Both maps are shaded at least25% elsewhere. Text holes take the surrounding zone; the source black outline is allocated to its neighbouring shade. Native edge pixels are retained without contour smoothing. Thus the new areas repair the omitted patch, lettering holes and boundary losses together. The old threshold totals and unsupported blanket ±3% claim below are superseded.

Editable sources are `reference_tables/Heffner_etal_2007_Figure4_editable_contours.svg`, `_zone_mask.png` (labels0 outside/2 ≥25-only/3 ≥50-only/4 ≥75/5 optic disc), and `_contour_vertices.csv` (every pixel-edge vertex). The snapshot and item CSV carry the same contour geometry. The construction record writes candidates only to a caller-selected directory. Read-only check: `python3 Heffner_etal_2007/reference_tables/Heffner_etal_2007_Figure4_mask_review.py` (numpy, Pillow, scikit-image). `_mask_metric_audit.csv` contains one-pixel erosion/dilation sensitivity; these ranges are not statistical uncertainty. Source percentages, cardinal text and texture are omitted from the shape replot; the source shading, orientation, two components and separate1mm scales are retained. Human review must inspect masks as well as the PNG.

Earlier capture/review history follows; this pass supersedes conflicting old counts, copying assumptions and methods.

## Further source search and correction (2026-11-30)

Compared native906x444 source with PMC800x401 manuscript image. Native seeded-component audit independently finds Ph main1941 black pixels and separate inferior75pct patch260px; old1940px/one-component count omits that patch. Cp main4125 agrees. Preserved annotated source and component evidence. No area totals patched before complete zone-mask review.

Remaining: Confirmed omitted inferior black75pct patch (260px), plus whole-zone masks/label/optic-disc treatment still need review before area summaries can be trusted.

Create editable complete contour masks with explicit boundary, label-hole and optic-disc rules; include both Ph75pct components and compare every area/extent with frozen counts. Human signoff pending.

Earlier capture/review history follows; where it conflicts, the current correction above supersedes it.

Heffner, R. S., Koay, G., & Heffner, H. E. (2007). *Sound-localization acuity and its relation to
vision in large and small fruit-eating bats: I. Echolocating species, Phyllostomus hastatus and
Carollia perspicillata.* Hearing Research 234, 1–9. https://doi.org/10.1016/j.heares.2007.06.001

**Item:** `Heffner_etal_2007_Figure4` · **Item encoded:** `10.1016%2Fj.heares.2007.06.001_Figure4` ·
**Public TSV:** `__Public/comparative-data/10.1016%2Fj.heares.2007.06.001_Figure4.tsv`

**Fig. 4** (p. 6). Retinal ganglion-cell isodensity contours for *P. hastatus* (left panel) and
*C. perspicillata* (right panel), shaded at ≥25%, ≥50% and ≥75% of maximum density, each with a
1 mm scale bar and the optic disc marked.

## What "digitising" means for a figure with no axes

This figure plots no variable against another: it is a map. Its quantitative content is **areal**,
and it is the only place the sizes of these two retinae and of their density zones appear. The
item is therefore a **scale-bar planimetry** — retinal outline area, the area of each isodensity
zone, and the nasotemporal / superoinferior extents, all in mm. The *angular* width of the field of
best vision (51° and 110°) is **not** measured here: the paper states it in §3.2 and the sibling
item `Heffner_etal_2007_Figure6` is the source of record for those two numbers; they enter this
item only as the constants that convert the digitised ≥75% extent into degrees per mm.

## Method, precision, and what was resolved

- **Digitisation method:** planimetry of the **embedded 444 × 906 px bitmap** at native resolution
  by `Heffner_etal_2007_Figure4_extract.py` (conda env `python`), run 2026-10-31; a second run
  reports "snapshot unchanged". The two printed 1 mm scale bars measure **75 px** (left panel) and
  **124 px** (right panel) — the panels are at different magnifications, which is why each is
  calibrated separately. The retina is the largest non-white connected component of the panel with
  its interior filled; grey levels partition it into the three zones; the ≥75% field is the black
  component lying strictly inside the retina (erosion by 7 px removes the outline stroke) and larger
  than 300 px, which also excludes the black "25%"/"50%"/"OD" lettering.
- **Estimated error in the figure's own units: about ±3% on areas** (one pixel of contour edge taken
  around the outline) and **±0.027 mm (*P. hastatus*) / ±0.016 mm (*C. perspicillata*)** on linear
  extents (two pixels).
- **Points contained vs resolved: the figure contains two panels — two retinal outlines each with
  three nested contours — and all of them were fully resolved** (one ≥75% component per panel).
  **Nothing was inferred.**

## Cross-checks against this paper's own printed numbers (actual R run 2026-10-31)

| check | observed | printed | status |
|---|---|---|---|
| *P. hastatus* nasotemporal extent | 4.573 mm | "was 4.6 mm in diameter" (§3.2) | pass |
| *C. perspicillata* nasotemporal extent | 2.702 mm | "approximately 2.6 mm in diameter" (§3.2) | pass |
| *P. hastatus* deg/mm from 51° over the ≥75% extent | 42.97 | 39.1 (180° of arc over 4.6 mm, §3.2) | pass |
| deg/mm ratio (Cp / Ph) vs inverse ratio of retinal extents | 1.707 | 1.692 | pass |

The last row is the internal consistency test: the two retinae differ ~1.7-fold in linear size, and
the degrees-per-mm implied independently by their printed fields of best vision differ by the same
factor to **0.8%** — so the digitised ≥75% extents are proportionate to the paper's own angular
statements.

## Pipeline

| file | role |
|---|---|
| `Heffner_etal_2007_Figure4_extract.py` | reproducible bitmap digitisation -> frozen snapshot (Python: pymupdf, numpy, scipy, pandas, pillow) |
| `Heffner_etal_2007_Figure4_snapshot.csv` | constructed snapshot (the digitisation as captured, in the figure's own units) |
| `Heffner_etal_2007_Figure4.R` | snapshot -> analysis CSV + public TSV; `table_checks` |
| `Heffner_etal_2007_Figure4.csv` | analysis data |
| `reference_tables/Heffner_etal_2007_Figure4_definitions.csv` | data dictionary |
| `Heffner_etal_2007_Figure4_registry_row.xlsx` | paste-ready registry update |
| public TSV | `__Public/comparative-data/10.1016%2Fj.heares.2007.06.001_Figure4.tsv` |

## Data role
**primary** — this paper's own retinal material, but `value_origin = digitised_from_figure
(scale-bar planimetry)` on both rows.

<!-- errata:begin -->
<!-- errata:end -->

## Source audit continuation (2026-11-30; Heffner_etal_2007_Figure4)

Rechecked the two original retinal outlines, 25/50/75% zones, optic discs and separate 1-mm scale bars. Numeric area summaries depend on a raster segmentation whose reviewed masks were not deposited; source-shape review cannot validate every allocated boundary pixel.

Still unresolved: Pixel allocation to contour zones depends on undocumented reviewed segmentation masks; source labels/scale bars alone do not verify planimetric boundaries. Preserve editable independently reviewed zone masks/tracings, including outline/optic-disc/text exclusions, then compare their pixel areas and75/124px calibrations with the frozen counts. Human visual signoff pending.

Audit record: `____TODO/figure_source_review_2026-11-30.csv`; read-only geometry diagnostics where applicable: `python3 ____TODO/check_figure_source_geometry.py`. This does not substitute for human review.

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

Commands: `Rscript --vanilla Heffner_etal_2007/Heffner_etal_2007_Figure4.R`; `Rscript --vanilla Heffner_etal_2007/Heffner_etal_2007_Figure4_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

Capture context formerly above the snapshot header is retained below and in the layout declaration. Legacy counts/descriptions in these notes may refer to earlier audit stages.

```text
# Reviewed native906x444 contour-mask planimetry; source and editable traces in reference_tables; human signoff pending.
```

## Replot comparison for Figure4 on 2026-12-02

Restored the common and scientific names, four retinal orientations and direct density-zone labels on the two contour maps. Run `Rscript --vanilla 'Heffner_etal_2007/Heffner_etal_2007_Figure4_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 6.
