# Barks et al. 2014 — structure volumes digitized from the figures

Barks et al. 2014 (AJPA 156:252–262) reports mean brain-structure volumes only in **bar charts**,
not tables (Table 1 = per-subject brain volume; Table 2 = stereological sampling/CE). These two
files capture those bar values so they can be compared to the DeCasien-compiled `viaDeCasien` data.

## Files
- `Barks_etal_2014_Fig4A.csv` — **Fig 4A**, all subjects.
- `Barks_etal_2014_Fig5A.csv` — **Fig 5A**, adults only.

Each has one row per species (*Gorilla beringei*, *Gorilla gorilla*) with:
- the 26 raw bars in cm³ (`<Region>_<Hemisphere>_cm3`), exactly as plotted; plus
- 26 matched upper +1 SD cap coordinates (`*_plus1SD_upper_cm3`), extracted in
  the follow-up source-image pass; plus
- whole-structure aggregates in mm³ (cm³ × 1000) matching the DeCasien/`viaDeCasien` columns:
  `Cerebellum` = CerebellumHem_L + _R + Vermis; `Neocortex_GMWM` = Σ(Frontal/Temporal/ParOcc GM+WM,
  L+R); `Neocortex_GM` = Σ(those GM only, L+R); `Striatum`/`Hippocampus`/`Amygdala`/`Insula` = L+R;
  `Thalamus` (single/bilateral bar). (Neocortex aggregates exclude Insula and Claustrum, as DeCasien.)

## ⚠ Precision — these are EYE-DIGITIZED estimates
Values were read by eye off the bar charts against the 0–45 cm³ axis (gridlines every 5). Expect
roughly **±1 cm³** on the large bars and proportionally more on the small ones (amygdala/insula
~1 cm³). They are approximations, not measured data. For publication-grade numbers, re-extract with a
plot digitizer (e.g. WebPlotDigitizer) on the high-resolution figure and replace these.

## Cross-item validation (updated 2026-11-28)

Run `python3 Barks_etal_2014/Barks_etal_2014_internal_check.py` from the repository root.
The 28 structure comparisons are in `Barks_etal_2014_internal_check.csv`.
All 33 `viaDeCasien` individual whole-brain volumes match the corresponding Barks
Table 1 specimen within 0.05 cm³ after mm³-to-cm³ conversion. This checks the
specimen crosswalk, not the regional-figure digitization. The later DeCasien &
Higham 2019 supplement contains 14 mountain and 16 western individual regional
records, versus 15 and 18 in Barks Figure 4A. Figure 5A includes seven mountain
adults and the 18 western gorillas; seven of the 14 recovered mountain records
meet the paper's adult criterion. Therefore the supplement's means are a useful
internal comparison, not an exact equality constraint on either figure.

The old ±1.8%-for-every-structure claim was incorrect. After the current source
corrections, Figure 4A aggregate differences from available `viaDeCasien` means
range from −1.3% to +1.0% for mountain gorillas and −5.2% to +5.4% for western
gorillas; Figure 5A ranges from −1.3% to +15.5% and −7.7% to +13.9%, respectively.
The largest percentages involve small amygdala/insula volumes, where a single
source-image pixel or an omitted specimen matters relatively more. No figure
value was adjusted to match the later supplement.

## Wired into the merge (2026-06-30)
**Fig 4A is now the merge source for Barks's regional volumes**, replacing `Barks_etal_2014_viaDeCasien`.
Its aggregates were written to `__Public/comparative-data/Barks_etal_2014_Fig4A.tsv` (item
`Barks_etal_2014_Fig4A`, term map `standardized_term_by_reference/Barks_etal_2014_Fig4A_standardized_terms.csv`)
and the `Barks_etal_2014_viaDeCasien` row was swapped to `Barks_etal_2014_Fig4A` in both
`volumes_compiled.R` and `volumes_compiled_DeCasien.R`. The Barks primary (`Barks_etal_2014_TABLE1`)
still supplies whole-brain volume; Fig 4A supplies cerebellum/neocortex(GM+WM, GM)/striatum/
hippocampus/amygdala/insula. `viaDeCasien` files remain on disk (archival, unused). **Fig 5A
(adults only) stays comparison-only.** Because these are eye-digitized, the merge now carries Barks
regional volumes at figure-reading precision (±~1 cm³ large bars) — fine for the DeCasien comparison;
re-digitize for publication-grade values.

## Quick Figure 4A replot (pilot, 2026-11-20)

From the repository root:

```sh
Rscript --vanilla Barks_etal_2014/Barks_etal_2014_Fig4A_replot.R
```

The standalone base-R script reads `Barks_etal_2014_Fig4A.csv` and writes
`Barks_etal_2014_Fig4A_replot.png` beside it. It selects the 26 raw `_cm3`
columns in table/source order and plots all 52 species-by-region means, with
G. beringei grey and G. gorilla black. It retains the linear 0–45 cm³ axis and
all-subject cohort; derived `_mm3` aggregates are excluded. Column labels are
lightly reformatted, and `Claustrum` is displayed as `Claustrum area` to match
the source's anatomical wording without changing the table.

Panel B proportional volumes and significance marks are omitted. This pilot
originally omitted +1 SD endpoints; the follow-up below adds them to both
Figure 4A and Figure 5A. Figure 5A (adults only) was outside the pilot.

Codex ran the script in clean R sessions with `Rscript --vanilla` and `source()`
and visually compared its PNG with Figure 4A on PDF p.7. All categories and the
broad regional pattern are present, with readable labels. This is AI review,
not human visual signoff or a validation of exact digitised values.

## Figure snapshot audit (2026-11-28; assistant check)

Figure 4A on printed/PDF p. 7 was independently checked at 300 dpi against the
caption and the four frontal-GM bar tops. The caption identifies the light bars
as *G. beringei* and the dark bars as *G. gorilla*; categories are left then
right hemisphere. Reading the tops against the linear 0–45 cm³ axis confirms
left: light about 30.5, dark about 31; right: light about 31, dark about 30.
The frozen snapshot had these four species/hemisphere assignments reversed.
The values remain approximate eye readings at the existing 0.5 cm³ precision.

The four raw cells were corrected in `Barks_etal_2014_Fig4A_snapshot.csv`.
The matching neocortex GM and GM+WM sums were updated by ±500 mm³ so each
still equals the sum of its raw bars. No other snapshot values changed. Ran:

```sh
Rscript --vanilla Barks_etal_2014/Barks_etal_2014_Fig4A.R
Rscript --vanilla Barks_etal_2014/Barks_etal_2014_Fig4A_replot.R
```

Compared with saved pre-edit outputs, the regenerated item CSV and DOI-coded
public TSV differ only in `Frontal_GM_L_cm3`, `Frontal_GM_R_cm3`,
`Neocortex_GM_mm3`, and `Neocortex_GMWM_mm3` for each species. *G. beringei*
neocortex GM and GM+WM increased 500 mm³ each; *G. gorilla* decreased 500 mm³
each. The PNG now shows the same pairwise direction as the source. Figure 4B,
significance marks, and +1 SD endpoints remain outside the extraction/replot.
The follow-up below checks all 52 bar positions from the source image. This
targeted correction was not human visual signoff.

### Figure 5A adult-cohort replot

Ran `Rscript --vanilla Barks_etal_2014/Barks_etal_2014_Fig5A_replot.R`.
The standalone base-R script reads `Barks_etal_2014_Fig5A.csv` and saves
`Barks_etal_2014_Fig5A_replot.png`. Assistant comparison with Figure 5A on
printed/PDF p. 8 found the adult-cohort category order, light/dark species
series, broad bar heights, and linear 0–45 cm³ axis consistent. The replot
omitted Figure 5B proportional volumes, significance marks, and the source's
+1 SD endpoints at that stage. The updated replot below adds the endpoints.
This initial shape review was not human visual signoff.

## Follow-up source bar audit and replots (2026-11-28; assistant check)

The PDF embeds Figures 4 and 5 as 200-ppi grayscale images. The assistant
inspected the original image objects and calibrated the 0–45 cm³ axes, then
recorded all 52 bar tops and 52 upper whisker caps per panel. Evidence with
source bar order, species, pixel positions, prior and applied means, and upper
endpoints is in `reference_tables/Barks_etal_2014_Fig4A_source_barcheck.csv`
and `reference_tables/Barks_etal_2014_Fig5A_source_barcheck.csv`. The caption
defines each upper endpoint as mean +1 SD. Values remain approximate: large
bars/caps are rounded to 0.5 cm³, small bars/caps to 0.1 cm³. The small bars
are especially sensitive to raster pixels and require human review.

Figure 5A's prior replot showed clear misplaced means. The source-image pass
changed 33 of its 52 means, including western frontal WM left 24→21.5,
mountain frontal WM right 21.5→24, and mountain parietal/occipital GM right
33.5→30 cm³. Its eight aggregate columns were recomputed from the raw bars.
Figure 4A retained its prior frontal-GM correction and changed one additional
clear bar, western temporal GM left 15→14 cm³; western neocortex GM and GM+WM
aggregates consequently decreased 1,000 mm³. The snapshots now include a
same-bar `_plus1SD_upper_cm3` column for each raw bar. These are upper cap
coordinates, not an invented symmetric interval or a second dataset.

Ran from the repository root:

```sh
Rscript --vanilla Barks_etal_2014/Barks_etal_2014_Fig4A.R
Rscript --vanilla Barks_etal_2014/Barks_etal_2014_Fig5A.R
Rscript --vanilla Barks_etal_2014/Barks_etal_2014_Fig4A_replot.R
Rscript --vanilla Barks_etal_2014/Barks_etal_2014_Fig5A_replot.R
python3 Barks_etal_2014/Barks_etal_2014_internal_check.py
```

The regenerated item CSVs and public TSVs carry the revised means and upper
caps; the standalone replots read the item CSVs and show only upper +1 SD
whiskers. Their bar order, series direction and error-cap pattern were checked
against PDF pp. 7–8. Proportional panels B and significance symbols remain
omitted. Assistant source checks and internal arithmetic are recorded here;
human visual signoff remains pending.

## Source audit continuation (2026-11-30; Barks_etal_2014_Fig4A)

Native PDF p.7 source overlay reviewed all 52 bar tops and 52 upper SD endpoints; source_barcheck records were linked back to each species/raw snapshot cell. Tiny bars retain original rounding.

Assistant source comparison is complete at the extracted precision and recorded omissions. Human source/snapshot signoff remains pending.

Audit record: `____TODO/figure_source_review_2026-11-30.csv`; read-only geometry diagnostics where applicable: `python3 ____TODO/check_figure_source_geometry.py`. This does not substitute for human review.

## Source audit continuation (2026-11-30; Barks_etal_2014_Fig5A)

Native PDF p.8 source overlay reviewed all 52 adult bar tops and 52 upper SD endpoints; source_barcheck records were linked back to each species/raw snapshot cell. Tiny bars retain original rounding.

Assistant source comparison is complete at the extracted precision and recorded omissions. Human source/snapshot signoff remains pending.

Audit record: `____TODO/figure_source_review_2026-11-30.csv`; read-only geometry diagnostics where applicable: `python3 ____TODO/check_figure_source_geometry.py`. This does not substitute for human review.

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

Commands: `Rscript --vanilla Barks_etal_2014/Barks_etal_2014_Fig4A.R`; `Rscript --vanilla Barks_etal_2014/Barks_etal_2014_Fig4A_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

The same layout check also covers Figure 5A: `Rscript --vanilla Barks_etal_2014/Barks_etal_2014_Fig5A.R`; `Rscript --vanilla Barks_etal_2014/Barks_etal_2014_Fig5A_replot.R`. Both ran, and Figure 5A replot pixels also remain identical to the pre-format version.

## Replot comparison for Fig4A on 2026-12-02

Matched the printed panel heading for all subjects and the wide proportions of the original. Run `Rscript --vanilla 'Barks_etal_2014/Barks_etal_2014_Fig4A_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 7.

## Replot comparison for Fig5A on 2026-12-02

Matched the printed adult-only heading and the wide proportions of the original. Run `Rscript --vanilla 'Barks_etal_2014/Barks_etal_2014_Fig5A_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 8.
