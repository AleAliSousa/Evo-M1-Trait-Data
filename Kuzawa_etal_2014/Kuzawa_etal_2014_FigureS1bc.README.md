# Kuzawa et al. (2014), Figure S1b/c: independent source comparison

Kuzawa et al., *Metabolic costs and evolutionary implications of human brain development*, PNAS, DOI [10.1073/pnas.1323099111](https://doi.org/10.1073/pnas.1323099111). Official supporting information: [PMC PDF](https://pmc.ncbi.nlm.nih.gov/articles/instance/4246958/bin/pnas.1323099111.sapp.pdf), retrieved 2026-11-30. Original bytes and SHA256 are preserved in `Kuzawa_etal_2014_source.json`.

This is an **unregistered comparison dataset**, separate from the 125-item audit and its 64 registered replots. It does not enter a merge or replace the 1987 item observations. Figure S1 (PDF p. 3) attributes its PET observations to Chugani, Phelps & Mazziotta (1987), reference 2 on PDF p. 14. The SI methods describe the 29-child clinical cohort and seven adults, but provide no patient-level numerical table or identifiers.

`Kuzawa_etal_2014_FigureS1bc.csv` records **28 visible cerebellum circles and 19 visible brainstem circles**. These are visible-glyph counts, not independently established regional sample sizes. The later paper says cerebellum; the 1987 D-panel label is cerebellar cortex. Regional correspondence is supported by the point pattern and citation, but does not establish subject identities. The absent 15.1-year glyph in both later panels and the different regional counts mean that the cohort total cannot simply be equated with the number of distinct markers in each region. Earlier audit counts of 270 expected B–D cells remain a *cohort-slot ceiling*, not a verified count of drawn points.

Measurements use native 1061-pixel-wide embedded JPEGs (`S1-001.png`, `S1-002.png`), extracted using `pdfimages -f 3 -l 3 -png pnas.1323099111.sapp.pdf S1`. `python3 Kuzawa_etal_2014/Kuzawa_etal_2014_FigureS1bc_extract.py` reproduces the 47-point table from these frozen images and requires byte equality with an existing table (ran successfully). Adult lines remain separately recorded manual readings. Marker centres are centroids of enclosed white holes after selecting neutral dark ink (RGB spread <45, maximum channel <180), one-pixel binary closing, and retaining 3–70-pixel interiors inside the plotting region. All 47 circles were checked visually against the native panels. Rows are ordered by panel, x coordinate, then y coordinate; no temporal connection is implied. Pixel calibration: age 0 at x=153, 55.94 px/year; uptake zero at y=654 (b), 625 (c), 11.3 px per umol/100 g/min. Rounded coordinates do not imply patient-level precision: about 0.03 year and 0.2 uptake unit for isolated marks; infant overlaps need greater caution. A tiny negative digitized age reflects centre/calibration precision, not a negative patient age.

The companion `_adult_lines.csv` measures the red adult mean and upper/lower **95% CI** lines from each panel. Their CI identity comes from the S1 caption; these are not the 1987 symbol-size SEMs. Line y coordinates were read from the raster; no CI was calculated from an assumed multiplier. No individual error bars appear.

Run from the repository root:

```sh
Rscript --vanilla Kuzawa_etal_2014/Kuzawa_etal_2014_FigureS1bc_replot.R
```

The script reads the two extracted tables directly and saves the adjacent `_replot.png`. Ran and inspected against both native panels on 2026-11-30. It preserves the linear axes, units, open-circle series and extracted adult reference lines. **Omissions:** panel a aggregates cerebrum gray and white matter and cannot supply separate 1987 cortical regions; the published blue fitted curves are omitted; no curve is refitted or sampled. SI Tables S1/S2 contain model predictions and S3 contains volume weights, not missing regional PET observations. Human scientific and visual signoffs remain **pending**.

See `../Chugani_etal_1987/reference_tables/Chugani_etal_1987_Figure2D_PET2014_assignment_changes.csv` for four corrected 1987 assignment rows, independently confirmed against original native glyph geometry; the original measured x/y and uptake values are preserved. The former circle-template NCC score for the reassigned square is cleared. The cross-source proximity audit is geometric evidence only, not a patient-ID crosswalk or a source of imputed 1987 values.

## 2026-12-01 correspondence update

The1987 D-panel reinspection recovered six native glyphs and corrected the flagged infant square; all47 later circles now have distinct nearby1987 captures. Reference measurements in this folder are unchanged. Native readings, partial-arc limitations, synthetic slot corrections and the provenance-preserving output diff are in the Chugani reference folder. Earlier40/7 proximity counts describe the previous capture. Human signoff remains pending.

## Common figure-matrix layout (2026-12-01)

The independent reference CSV uses the same `record_id`, `row_type` and column-block conventions as the registered figure tables. All 47 original point records, metadata, human-signoff values and row positions reconstruct exactly. Adult reference lines are unchanged. The frozen extraction writer applies layout before its refuse-overwrite comparison; it reproduced the same frozen data. The standalone replot ran and its pixels are identical to the pre-format PNG. See `_keys/README_figure_matrix_format.md` and `python3 ____TODO/verify_figure_matrix_format.py`. No 1987 measurement or human signoff changed.

## Metadata consistency audit (2026-12-01)

Aligned native center names to source_x_px/source_y_px. Only the reference replot ran; extraction was not rerun. Both source panels and adult reference lines remain present; the source fitted curves are omitted and patient identities remain unresolved.

Scientific values, units, source row order and existing identity/quality caveats are unchanged. The metadata index in `_keys/figure_metadata.json` records the analysis row unit and evidence locations; item-field dictionaries describe every analysis column.

Commands from the repository root: `Rscript --vanilla Kuzawa_etal_2014/Kuzawa_etal_2014_FigureS1bc_replot.R`. The saved replot PNG is byte-identical to the pre-metadata version. Assistant inspection against the preserved source confirmed the same panels, series, axis scales, relative shape and available uncertainty. This is a metadata/shape check; human scientific/visual signoff remains pending.

## Replot comparison for FigureS1bc on 2026-12-02

Matched the supporting figure’s labelled age ticks, open frame, small open circles and red adult reference lines. Run `Rscript --vanilla 'Kuzawa_etal_2014/Kuzawa_etal_2014_FigureS1bc_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 3.
