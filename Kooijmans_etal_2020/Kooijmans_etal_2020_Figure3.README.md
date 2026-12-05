# Kooijmans et al 2020 Figure 3

Kooijmans, R. N., Sierhuis, W., Self, M. W., & Roelfsema, P. R. (2020). A quantitative comparison of inhibitory interneuron size and distribution between mouse and macaque V1, using calcium-binding proteins. *Cerebral Cortex Communications*, 1(1), tgaa068. https://doi.org/10.1093/texcom/tgaa068 (open access, CC BY 4.0)

## Source and observation level

Figure 3, PDF page 6 (printed page 6) of `Kooijmans-2020-A Quantitative Comparison of In.pdf`: "Overall CBP prevalence in mouse (A) and monkey (B). Percentage of somata in each species (upper panels) and specimen (lower panels)." Six donut charts: Mouse and Macaque (cells of both animals pooled) and Mouse 1, Mouse 2, Monkey A, Monkey R (cells of the 4 sections of one animal). Seven classes (legend: PV, CB, CR = single-labelled; PV+CB, CB+CR, CR+PV, CB+CR+PV = coexpressing). White percentage labels are printed on the PV, CB and CR slices; they are kept as printed beside the slice readings.

One analysis row per donut × class: **42 rows × 26 columns** (38 slices read, 4 not visible). 2 adult male C57BL/6 mice (*Mus musculus* assigned; no binomial printed) and 2 adult male rhesus macaques (*Macaca mulatta*, printed), V1, 4 sections per animal (Methods). Cells counted (text, not this figure): mouse 770 (388 + 382), macaque 3227 (1526 + 1701).

## Source to snapshot

Microsoft Copilot (AI assistant) read the figure on 2026-12-05. The embedded image Im3 (PDF object 161, DCTDecode, 300 dpi, 1750 × 1430 px) was decoded untouched with pypdfium2 and kept as `reference_tables/Kooijmans_etal_2020_Figure3_source.png` (sha256 in the provenance file). All coordinates are zero-based native pixels from the upper-left corner; every crop was inspected at full or enlarged resolution.

- **Calibration** (`reference_tables/..._axis_calibration.csv`): the centre of each donut is the midpoint of the outer outline's left/right extremes (one row) and top/bottom extremes (one column); outline extremes are line-centre positions. Horizontal and vertical outer diameters agree within 0.1% (inner within 0.3%), and the inner ring's centre lies within 0.5 px of the outer one. Angle 0 = 12 o'clock, increasing clockwise: `atan2(x - cx, cy - y)`. The derived centre, outer and inner radii and the reading radius are listed in the same file for reference (the snapshot script recomputes the centre from the extremes).
- **Slices** (`reference_tables/..._digitization_points.csv`): each boundary is the centre of the black separator, found along a reading circle 14 px (large donuts) or 10 px (small) inside the outer outline. The drawing starts at 12 o'clock with CR+PV (first boundaries 0.02–0.08° before 12) and runs clockwise CR+PV, CB+CR+PV, PV, PV+CB, CB, CB+CR, CR; classes follow this order and were checked against the fill colour. Two 3-px slivers were checked by hue: Mouse 2 CR+PV (cyan-tinted) and Monkey R PV+CB (yellow-tinted). Slice % = angle span / 360 × 100 (`Kooijmans_etal_2020_Figure3_snapshot.R`; no fit).
- **Reading uncertainty:** ±0.5 px of arc per boundary, ±1 px where two separators nearly touch or a separator is wide; slices ±0.044–0.067% (large donuts) and ±0.09–0.18% (small donuts). A slice narrower than about 2 px of arc (0.09% large, 0.18% small) would hide in its separator; such classes are kept with an empty value and that detection limit, never as zero.
- **Not visible:** CB+CR+PV in Mouse 1, Macaque, Monkey A and Monkey R (the text's single macaque triple-labelled cell, 0.03%, is below the 0.09% limit). The Macaque PV start separator is 2.5 px wide and may hide it.
- **Frozen guard:** the snapshot script stops if an existing snapshot differs. The review overlay `reference_tables/..._digitization_review.png` marks the outline extremes and centres (magenta), the slice boundaries (red) and the label centres (orange).

## Snapshot to analysis data

`Kooijmans_etal_2020_Figure3.R` reads only the snapshot and writes `Kooijmans_etal_2020_Figure3.csv` and the public TSV (Item encoded looked up by Item name in `__ReadMe.xlsx`): printed donut and class labels, Species binomial, specimen, normalised cell class (as in the text item: PV only, CB only, CR only, CB+PV, CB+CR, CR+PV, CB+CR+PV), slice percentage, reading half-width and bounds (`reading_low`/`reading_high`, not confidence limits), detection limit for slices not visible, printed label, observation level. Figure 3 plots no uncertainty. Definitions: `reference_tables/..._definitions.csv` (10-column schema, with `Method:observation_level` and `Method:digitisation`).

## Table checks

R execution pending; results from the Python mirror (2026-12-05). 38 checks: **35 pass, 1 mismatch, 2 not evaluable.**
- Read slices sum to 100% in every donut (6 pass; by construction, guards formatting and class assignment).
- Printed white labels vs read slices, tolerance 0.5 (label rounding) + reading half-width (18): 17 pass. **Mismatch: Monkey A PV**, label 47% vs 46.34% read (difference −0.66, tolerance 0.59). The two PV boundaries were re-measured at five radii (spread < 0.3°); 46.5% would need about 2.4° (7 px) more. Monkey A CR (label 20%, read 19.50%) passes at the edge.
- Each species slice lies between its two specimen slices (the species donut pools both animals; 14): 12 pass; 2 not evaluable (CB+CR+PV not visible in Mouse 1, and in Macaque, Monkey A, Monkey R).
- Cross-item checks in `internal_checks/` (text vs figures; Figure 4 class sums vs these slices): see `SUMMARY.md`.

No value was changed to make a check pass.

## Build and registry

### Quick figure replot

`Rscript Kooijmans_etal_2020/Kooijmans_etal_2020_Figure3_replot.R` (base R) reads only `Kooijmans_etal_2020_Figure3.csv` and writes `Kooijmans_etal_2020_Figure3_replot.png`: the six donuts from the read slice angles in drawing order, with the printed labels. **Replot not yet run** (no R in the build session). For our own check, a Python replot of the same CSV was compared with the source: slice order, sizes and the thin slices agree; slices not visible are omitted.

### Data build

**R run 2026-12-05 (outputs byte-identical to the Python mirror).** The snapshot, CSV and public TSV were written by Python mirrors of `Kooijmans_etal_2020_Figure3_snapshot.R` and `Kooijmans_etal_2020_Figure3.R` (same arithmetic and formatting, LF, UTF-8). Run the snapshot script (it must report "Frozen snapshot reproduced identically"), then the reader, then the replot. Public TSV: `__Public/comparative-data/10.1093%2Ftexcom%2Ftgaa068_Figure3.tsv` once the registry row is pasted. Human visual check of the snapshot against the source: **pending** (the AI review is not a human signature).
