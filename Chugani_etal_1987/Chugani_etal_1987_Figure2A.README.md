# Chugani et al. (1987) — Figure 2A (digitised), lCMRGlc vs age

## Original temporal ring recovered on 2026-12-02

The frozen snapshot and analysis CSV/TSV contain **102 source glyphs** (98 child measurements and four adult means). In the original PDF on p. 6, printed p. 492, the two upper temporal rings around 8.6 years touch but enclose separate white centres. The newly recorded right ring is at native pixel (1192, 583), within about one pixel. The printed axes give **8.588 years and 49.76 µmol/min/100 g**. A third temporal ring below this pair was already recorded. All 101 earlier rows retain their identifiers, order, series and measurements.

The new row uses the stable glyph key `A_x1192_y583`. Its Table 1 slot and patient-derived age fields are empty. Its measured age is `age_years_from_abscissa`. The source does not link any of these three marks to a named patient. Of 120 possible cohort cells, 19 have no assigned glyph and one measured glyph has no assigned slot. The difference between the cohort ceiling and the 102 measurements is 18. The two upper/central filled-square candidates and a competing old square/circle assignment remain in the candidate file. The analysis retains the published legend order and the adult SEM.

The original native crop, source coordinates and decisions are in `reference_tables/Chugani_etal_1987_Figure2_native_ring_review_2026-12-02.png` and `reference_tables/Chugani_etal_1987_Figure2_native_candidates_2026-12-02.csv`. The historical automated digitiser supplied the starting capture. `python3 ____TODO/verify_figure_temporal_ring.py` re-extracts the native PDF bitmap, measures the separate connected white components, checks axis conversion and compares both current matrices to their frozen 101-row versions.

From the repository root, run `Rscript --vanilla Chugani_etal_1987/Chugani_etal_1987_Figure2A.R` and `Rscript --vanilla Chugani_etal_1987/Chugani_etal_1987_Figure2A_replot.R`. The rebuilt plot was inspected against panel A. All child x positions come from the printed axis, including the unassigned ring. The source-to-Table 2 group comparison has seven outstanding discrepancies in 20 checks. Human visual and scientific signoff remain pending.

The publisher workbook for Goyal et al. (2014), Table S1, combines published whole-brain or cortical measurements by mean age. Its 12 columns contain no patient or regional-series identifiers. The downloaded workbook and its checksum are under `reference_tables/Goyal_etal_2014_TableS1*`. [Goyal et al. publisher Table S1](https://ars.els-cdn.com/content/image/1-s2.0-S1550413113004919-mmc2.xlsx)

## Supplement and thesis follow-up (2026-12-01; historical)

Inspected locally held primary-author Chugani1998 review DOI10.1006/pmed.1998.0274, including actual Figure4 on PDF3/printed186. Screened local1991 and2001 sources by cohort.

Figure4 is a four-region A regraph with traced vector outlines; connected paths include overprinted glyphs/axes rather than one path per original observation. No independently defensible additional1987 centre or patient ID established. The1991 paper concerns cat ontogeny and2001 concerns Romanian orphans.

Saved reviewed1998 chart and local-source hashes/scope assessments. Original101 A glyphs and all measurements unchanged.

Remaining: 19 A cohort cells and source patient identities remain unresolved.

Next: Seek original regional observations or genuinely distinct A artwork. Do not infer hidden marker multiplicity from traced reprint paths or use different-cohort PET values. Human signoff pending. **All human scientific/visual signoffs remain pending.**

Current case review: `____TODO/figure_supplement_and_thesis_leads_2026-12-01.csv`; HTTP/ZIP evidence: `____TODO/figure_supplement_source_retrievals_2026-12-01.json`. Earlier sections are historical.

## Infant and thesis source follow-up (2026-12-01; prior stage)

Retrieved author reviews Chugani2004 Dana and ChuganiPhelps1991 JNM, plus official Skoyles2008 Nature Precedings PDF. Inspected their actual charts.

Dana PDF3 reproduces the four A region labels but its chart is a370x256 JPEG. No independently separable new infant centre established. JNM1991 Figure1 is an illustrative cortical trajectory; Skoyles Figure4 is a frontal regraph with additional Muzik observations and fits, not the four original series.

No Figure2A measurement changed. Saved retrieved PDFs and chart review pages with bounded scope assessments.

Remaining: 19 A cohort-slot cells remain unrepresented; individual source patient identities unresolved.

Next: Seek original four-region artwork/raw observations. The Dana image is a confirmed four-region reprint but insufficient resolution; the frontal/illustrative trajectories do not replace unresolved original A glyphs. Human signoff pending. **Human scientific/visual signoffs remain pending.**

Evidence: `____TODO/figure_infant_thesis_and_source_leads_2026-12-01.csv`; primary PDFs and reviewed pages in `____TODO/reference_sources/figure_infant_followup_2026-12-01/`, with URL/response/hash manifest in `____TODO/figure_infant_source_retrievals_2026-12-01.json`. Earlier sections retain historical counts and access states.

## B/C and thesis source follow-up (2026-12-01; prior stage)

The B/C source pass found a shared coverage-audit bug: continued Table 1 and column headings were counted as patient ages. Filtered the 29 genuine patient rows and repaired P22–P29 age labels across all 13 regional series (104 cells), including A. The Table 1 snapshot and Figure 2A scientific data are unchanged.

This repairs the search map, not source glyphs or patient identity. Figure 2A still has101 recorded glyphs and 19 unrepresented cohort cells. Later cerebral aggregates/schematic trajectories cannot replace the four source regions.

Corrected A coverage-age labels only. No Figure 2A coordinate, uptake value, item CSV or replot changed.

Remaining: 19 cohort-slot cells unrepresented; exact source multiplicity and patient identities remain unresolved. The SI lead is now inspected and its scope resolved.

Next: Obtain original four-region artwork/raw observations; source-labelled patient identifiers are absent. Do not use schematic trajectories, gene-expression observations or aggregated cerebrum points as replacements. **Human scientific/visual signoffs remain pending.**

Case evidence: `____TODO/figure_BC_thesis_and_source_leads_2026-12-01.csv`. Earlier sections retain historical counts and access states.

## Unmatched-point and source follow-up (2026-12-01; prior stage)

Followed Sterner et al. 2013 (DOI10.1002/ajhb.22394), coauthored by Chugani/Kuzawa. Its Figure1 was inspected directly in the author-uploaded copy: normalized schematic human/macaque curves, no individual PET markers. Dryad10.5061/dryad.fj8dm exposes five files described as gene-expression, association, GO/pathway and phenotype analyses; no PET table is listed. The file inventory was inspected, not the workbook contents. Elsevier TDM XML for Feinberg and Ballesteros returned core metadata only, despite HTTP200.

Neither the Sterner schematic nor the five-file Dryad inventory exposes the missing four-region individual PET values. The2014 cerebrum panel remains an aggregate. Figure2A data are unchanged.

Ruled out another same-team lineage as a direct numeric source at the inspected scope; no values or replot changed.

Remaining: 19 cohort-slot cells unrepresented; exact source multiplicity and patient identities remain unresolved. The SI lead is now inspected and its scope resolved.

Next: Obtain original four-region artwork/raw observations; source-labelled patient identifiers are absent. Do not use schematic trajectories, gene-expression observations or aggregated cerebrum points as replacements. **Human scientific and visual signoffs remain pending.**

See `____TODO/figure_unmatched_and_source_leads_2026-12-01.csv`; this supersedes older counts/access states below.

## PET supplement and source follow-up (2026-11-30; historical)

Retrieved and inspected the official 15-page Kuzawa–Chugani 2014 SI (PMC PDF SHA256 4ba285da20f78ad316d6c88961927641bafe615d585b3bc653daaf821a0a51b9). Figure S1 PDF3 has individual PET circles explicitly attributed to Chugani et al. 1987; SI Tables S1/S2 are predictions and S3 volume weights. Methods describe the 29-child/seven-adult cohort without patient-level data.

Panel a aggregates cerebrum inclusive of gray and white matter; it cannot supply the four separate cortical series in 1987 Figure2A. Panels b/c provide a separate D-panel comparison only.

No Figure2A item values or replot changed. New independent S1b/c reference dataset/replot is outside the registered 125-item audit.

Remaining: 19 cohort-slot cells unrepresented; exact source multiplicity and patient identities remain unresolved. The SI lead is now inspected and its scope resolved.

Next: Obtain original four-region observations or original Figure2A artwork. Do not substitute the aggregate cerebrum panel or model predictions. Human signoff pending. **All human signoffs remain pending.**

Evidence: `____TODO/figure_PET2014_and_source_leads_2026-11-30.csv`. This section supersedes older access states and drawn-point count assumptions below.

## ARO trail and further source leads (2026-11-30; historical)

Located a new primary lineage lead: Kuzawa et al. 2014, DOI 10.1073/pnas.1323099111, coauthored by Chugani. Its methods reuse PET observations from 29 children and seven adults and link supplementary Figure S1. The linked supplement returned download-preparation HTML by HTTP; normal browser navigation encountered a reCAPTCHA access challenge, and publisher retrieval returned 403. The supplementary PDF itself was not inspected.

The local 1987 EndNote paper is byte-identical to the current source. No missing child values or patient associations can be supplied by a duplicate scan. The 2014 article’s cerebrum/brainstem/cerebellum aggregation requires explicit sample/measure reconciliation before it can inform 1987 regional points.

No numerical, age-slot, identity or replot change; retained the measured-abscissa correction from the prior pass.

Remaining: 19 expected glyphs and source-labelled patient identities remain unresolved; the newly found 2014 supplement is an uninspected lead, not recovered data.

Next: Inspect pnas.1323099111.sapp.pdf through an accessible publisher/author/library route and determine whether Figure S1 contains original points or only fitted/aggregated data. Reconcile ages, subjects and region definitions against 1987 before any comparison. Do not copy fitted values or infer patient identities. **Human visual signoff remains pending.**

Six-case results and retrieval log: `____TODO/figure_ARO_and_source_leads_2026-11-30.csv` and `____TODO/figure_ARO_and_source_retrievals_2026-11-30.csv`. Older sections below retain earlier search states; this section supersedes them.

## Six-gap source follow-up (2026-11-30; historical)

Retried Wiley PDF access (403); article/issue metadata and DOI-location searches yielded no better downloadable primary figure or individual data table. The 300-dpi native scan remains the best available source. No corrective dataset was located by the targeted search; this is not a claim that none exists.

Re-inspected native infant clusters and the source panel. Found the replot used synthetic Table 1 slot ages although measured source abscissae were already stored. Updated all 97 child plotting positions to age_years_from_abscissa (maximum change 0.1482 years); four adult categories and caption-linked SEMs remain unchanged. Ran and inspected the new PNG against the source.

Replot and age-field definitions corrected; CSV, snapshot and public TSV numerical values unchanged. Added a row-level abscissa audit. Synthetic slots remain unverified patient associations.

Remaining: 19 expected child glyphs remain unresolved, with unlabelled patient identities and existing group-bin discrepancies.

Next source: Obtain original Figure 2A artwork or the 29-by-region child observation table with patient/age identifiers. Preserve measured plot abscissae; do not use synthetic slots to establish individual identity or impute observations. **Human visual signoff remains pending.**

Commands from the repository root: `Rscript --vanilla Chugani_etal_1987/Chugani_etal_1987_Figure2A_replot.R`. The script reads the item CSV directly and writes the adjacent PNG. All child positions use `age_years_from_abscissa`; inferred `age_years` values remain as bookkeeping fields and provisional bin diagnostics. Adult symbol height still represents caption-linked Table 2 SEM. Hidden glyphs, source annotations and patient identities are omitted. Row-level plotting audit: `reference_tables/Chugani_etal_1987_Figure2A_sixgap_replot_abscissa_audit.csv`. The source-panel crops are in the same folder.

Search log and six-case results: `____TODO/figure_remaining6_source_attempts_2026-11-30.csv` and `____TODO/figure_remaining6_review_2026-11-30.csv`. Earlier notes below are history; this section supersedes the old plotting basis and source-search state.

## Remaining-eleven source correction pass (2026-11-30)

Preserved101 recorded glyphs and all four caption-linked adult means/SEMs. Built a complete source-slot coverage manifest, including19 unresolved expected slots. Qualified every child subject-slot association as inferred from abscissa: the figure does not label patient identity, so synthetic IDs must not be joined across regions as known individuals. No child value was imputed or changed.

Remaining evidence gap: 19 expected glyphs remain unresolved in overlapping clusters. Individual patient identity is not printed, and existing age-bin discrepancies cannot justify assigning or inventing observations.

Use the deposited source-slot coverage manifest to request original regional observations or annotate recoverable glyphs. Keep synthetic-slot identity caveats; human visual signoff pending.

Commands from the repository root: `Rscript --vanilla Chugani_etal_1987/Chugani_etal_1987_Figure2A.R`; `Rscript --vanilla Chugani_etal_1987/Chugani_etal_1987_Figure2A_replot.R`. The replot reads only the item CSV. Output changes: `reference_tables/Chugani_etal_1987_Figure2A_remaining11_output_diff.csv`; earlier capture: `reference_tables/Chugani_etal_1987_Figure2A_pre_remaining11_capture.csv`. No merge was run.

`reference_tables/Chugani_etal_1987_Figure2_source_slot_coverage.csv` records390 expected region/slot cells (327 recorded,63 unresolved) across both items. It is an audit of synthetic slot coverage, not a patient-ID crosswalk. Previously labelled complete bins do not establish correct patient linkage or justify imputing children from their means.

Earlier capture/review history follows; this pass supersedes conflicting old counts, copying assumptions and methods.

## Further source search and correction (2026-11-30)

Figure2 caption explicitly links adult symbol SEM to same-paper Table2. Visually checked Table2 final column and footnote; appended printed adult mean/SEM fields for 4 series while preserving every digitized mean/age. CSV/TSV and replots rebuilt; adult symbol heights equal the printed SEMs, centered on the printed adult means (caption encoding; no separate whiskers). Publisher full/PDF access did not provide a better figure.

Remaining: 19 source markers remain merged/unresolved; multiple captured glyph/subject assignments and complete-bin mean discrepancies need original observations. Adult SEM source is now resolved.

Seek original observation table/artwork for overlapping child glyphs; do not reconstruct missing individuals from group means or ages. Adult uncertainty is caption-linked Table2 SEM; human signoff pending.

Output changes: `reference_tables/Chugani_etal_1987_Figure2A_followup_output_diff.csv`. Commands: `Rscript --vanilla Chugani_etal_1987/Chugani_etal_1987_Figure2A.R`; `Rscript --vanilla Chugani_etal_1987/Chugani_etal_1987_Figure2A_replot.R`. The assistant inspected the new PNG against the source. No merge was run.

Earlier capture/review history follows; where it conflicts, the current correction above supersedes it.

**Replot check (2026-11-28):** Run `Rscript --vanilla Chugani_etal_1987/Chugani_etal_1987_Figure2A_replot.R` from the repository root. It reads the item CSV and saves `Chugani_etal_1987_Figure2A_replot.png`. The assistant compared panel A's four cortical symbol series, 0–72 µmol/min/100 g axis, childhood peak and separate adult category with PDF p. 6 (printed p. 492). The source encodes adult SEM by symbol size; marker sizes were not extracted, so the replot uses uniform symbols. Unresolved/overlapped source markers and human visual signoff remain open.

Chugani, H. T., Phelps, M. E., & Mazziotta, J. C. (1987). *Positron emission tomography study of
human brain functional development.* Annals of Neurology, 22(4), 487-497.
https://doi.org/10.1002/ana.410220408

**Item:** `Chugani_etal_1987_Figure2A` · **Item encoded:** `10.1002%2Fana.410220408_Figure2A` ·
**Public TSV:** `__Public/comparative-data/10.1002%2Fana.410220408_Figure2A.tsv`

**FIG 2, panel A** (p. 492). Absolute lCMRGlc for four regions of cerebral cortex plotted against
age: filled square = **Frontal cortex**, filled circle = **Parietal cortex**, open circle =
**Temporal cortex**, filled triangle = **Occipital cortex**.

Caption (p. 493): in the infants and children each point is **one individual patient** — one of the
29 listed in Table 1; the rightmost point of each series is the **mean of 7 normal adults aged
19–30 years**, plotted with the symbol size equal to its SEM. Each plotted series therefore carries
**30 points**.

## ⚠️ Digitised data

Every value in `Chugani_etal_1987_Figure2A.csv` was read off the plotted figure. The paper prints only
the **group means** (Table 2); the individual patient values appear nowhere else in the paper.

## Method, precision, and what was resolved

- **Digitisation method:** pixel digitisation of the **embedded grey page bitmaps (2400 × 3449 px)**
  at native resolution — never a re-render — by `Chugani_etal_1987_Figure2_extract.py`
  (conda env `python`; pymupdf, numpy, scipy), run 2026‑10‑31; a second run reports
  "snapshot unchanged". The ordinate is calibrated two‑point (the x‑axis row = 0, the top of the
  y‑axis line = 72 µmol/min/100 g, matching the printed 0…72 ladder in steps of 6 with a minor tick
  every 3). The abscissa is a least‑squares fit on the regular 1‑year ticks (≈ 66.8–67.1 px/year by
  panel), with age 0 on the y‑axis column. The plotting glyphs (filled square, filled circle, open
  circle, filled triangle) were matched by normalised cross‑correlation against templates cut from
  clean isolated markers, with background weighted −1.0 so that neighbouring ink is penalised.
- **Slot constraint.** The abscissa of every point is known in advance, because **Table 1 prints the
  age of all 29 patients**. Detection is therefore constrained: each (patient age, glyph) pair is one
  slot and receives at most one detection, with the adult means sharing a wide slot to the right of
  the 16‑year tick. `subject_slot` is provisional bookkeeping and stays empty for the new ring.
  `age_years_from_abscissa` is the age read from the glyph’s x coordinate.
- **Estimated error in the figure's own units: ± 0.3 µmol/min/100 g.** The 13 adult group means
  across all four panels are isolated, uncrowded markers whose true values are printed in Table 2;
  they reproduce it to a mean of +0.03 and a maximum of 0.26 µmol/min/100 g. For this item the
  largest adult deviation is 0.22 µmol/min/100 g.
- **Source coverage.** The snapshot has 102 measured glyphs within the 120-cell cohort ceiling. The source does not establish how many of the unrepresented measurements overlap or were never plotted. Dense clusters include infants and children around 6.7–7.5 years.
- **Overprinting can also mis-assign a resolved point.** Where two glyphs touch, the match can land
  on the wrong series. That is visible in the cross‑check below as bins whose points were *all*
  resolved yet whose mean still departs from Table 2.

## Cross-check against Table 2 of the same paper (actual R run, 2026‑10‑31)

Table 2 prints the mean lCMRGlc of the very same patients, by the same four age bins
(n = 7 / 4 / 12 / 6) plus the adult group, for every series plotted here. `table_checks` recomputes
each bin mean from the resolved points: **20 checks, 13 pass, 7 mismatch.**
Tolerance is 0.3 µmol/min/100 g (the isolated‑marker error) widened in proportion to the fraction of
that bin's points that could *not* be resolved.

Where the figure is legible the agreement is close: over the 3–8 y and 9–15 y bins the mean absolute
difference from Table 2 is **0.34 µmol/min/100 g** (maximum 0.68), and the adult points
agree to ≤ 0.22.

Bins that did not pass:

| series | age bin | points resolved | digitised mean | Table 2 | difference | tolerance |
|---|---|---|---|---|---|---|
| Parietal cortex | 1-2 years | 3 / 4 | 30.69 | 28.76 | 1.93 | 1.05 |
| Temporal cortex | 1-2 years | 4 / 4 | 27.56 | 28.64 | -1.09 | 0.3 |
| Parietal cortex | 3-8 years | 11 / 12 | 54.62 | 53.98 | 0.64 | 0.55 |
| Occipital cortex | 9-15 years | 6 / 6 | 45.12 | 45.66 | -0.53 | 0.3 |
| Occipital cortex | Birth-1 year | 5 / 7 | 21.97 | 20.54 | 1.43 | 1.16 |
| Parietal cortex | Birth-1 year | 4 / 7 | 17.23 | 20.23 | -3.0 | 1.59 |
| Temporal cortex | Birth-1 year | 5 / 7 | 21.48 | 20.0 | 1.48 | 1.16 |

These are **reported, not reconciled**: neither the digitisation nor Table 2 was adjusted. A
disagreement here means the plotted glyphs in that bin could not be separated cleanly, not that the
printed table is wrong.


## Pipeline

| file | role |
|---|---|
| `Chugani_etal_1987_Figure2_extract.py` | reproducible bitmap digitisation → the frozen snapshots of both Figure 2 items (one script, because the four panels share one calibration and one glyph set) |
| `Chugani_etal_1987_Figure2A_snapshot.csv` | constructed snapshot: the digitisation as captured, in the figure's own axis units, with the printed series label |
| `Chugani_etal_1987_Figure2A.R` | snapshot → analysis CSV + public TSV; `table_checks` against Table 2 |
| `Chugani_etal_1987_Figure2A.csv` | analysis data, 102 rows |
| `reference_tables/Chugani_etal_1987_Figure2A_definitions.csv` | data dictionary |
| `reference_tables/Chugani_etal_1987_errata.csv` | errata (Table 2) |
| public TSV | `__Public/comparative-data/10.1002%2Fana.410220408_Figure2A.tsv` |

## Observation level and data role

**primary** — this paper's own PET measurements, but `value_origin = digitised_from_figure` on every
row. One row per **resolved plotted point**: `observation_level` distinguishes the individual
patients from the adult group mean; do not pool them. `species_as_published = "human"` (the figure
prints no species name), resolved to *Homo sapiens* through `_keys/General/species_key.csv`
(`source_publication = Chugani_etal_1987`).

<!-- errata:begin -->
<!-- errata:end -->

## Source audit continuation (2026-11-30; Chugani_etal_1987_Figure2A)

Inspected native-source crops at all 101 frozen coordinates, the four glyph classes, childhood/adult separation and calibration notes. Several symbols physically merge; contact-sheet ink support is not independent resolution of their components or adult symbol-size SEM.

Still unresolved: 19 of120 source markers remain unresolved; multiple captured glyphs merge and adult SEM is encoded by glyph size. Resolve infant/6.7–7.5-year overlaps from a better original or author data; recover adult glyph-size calibration before adding SEM. Human visual signoff pending.

Audit record: `____TODO/figure_source_review_2026-11-30.csv`; read-only geometry diagnostics where applicable: `python3 ____TODO/check_figure_source_geometry.py`. This does not substitute for human review.

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

Commands: `Rscript --vanilla Chugani_etal_1987/Chugani_etal_1987_Figure2A.R`; `Rscript --vanilla Chugani_etal_1987/Chugani_etal_1987_Figure2A_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

Capture context formerly above the snapshot header is retained below and in the layout declaration. Legacy counts/descriptions in these notes may refer to earlier audit stages.

```text
# Chugani_etal_1987 FIG 2 constructed snapshot -- pixel digitisation of the embedded page bitmaps (2400 x 3449 px, 8-bit grey), panel(s) A.
# Each series carries 29 individual patients (Table 1) + 1 adult mean = 30 plotted points; 120 points are plotted in total and 101 were individually resolved.
# Unresolved points are ABSENT (never interpolated): they lie in the birth-to-1-year cluster and the 6.7-7.5 y cluster, where glyphs overprint.
# panel A calibration: y-axis col 618 = age 0; x-axis row 1131 = 0 umol/min/100 g; y-axis top row 338 = 72; 66.841 px/year (fit on 19 1-year ticks); points resolved 101 of 120.
```

## Replot comparison for Figure2A on 2026-12-02

Matched the source panels’ open axes, horizontal y tick labels and letter headings. The distinct adult glyphs retain the extraction’s group position. Run `Rscript --vanilla 'Chugani_etal_1987/Chugani_etal_1987_Figure2A_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 6.
