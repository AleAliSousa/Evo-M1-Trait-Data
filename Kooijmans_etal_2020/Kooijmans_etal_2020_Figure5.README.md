# Kooijmans et al 2020 Figure 5

Kooijmans, R. N., Sierhuis, W., Self, M. W., & Roelfsema, P. R. (2020). A quantitative comparison of inhibitory interneuron size and distribution between mouse and macaque V1, using calcium-binding proteins. *Cerebral Cortex Communications*, 1(1), tgaa068. https://doi.org/10.1093/texcom/tgaa068 (open access, CC BY 4.0)

## Source and observation level

Figure 5, PDF page 7 of `Kooijmans-2020-A Quantitative Comparison of In.pdf`: "CBP-IR fraction within the cortical layers of mouse (A) and macaque (B) V1. … Hatched bars: data for layer 1 was variable across sections." 100% stacked bars ("Fraction of cells", 0–1): species stacks (Mouse, Macaque) and specimen stacks (Mouse 1, Mouse 2, Monkey A, Monkey R), layers I–VI; layer I stacks are hatched. The text adds that layer I cells were few and that no proportional conclusions are drawn from layer I.

One analysis row per stack group × layer × class: **210 rows × 29 columns** (140 segments read; 70 class-layer combinations without a visible segment, kept with an empty value). Composition of the cells counted in each layer (species stacks: both animals). *Mus musculus* assigned (C57BL/6), *Macaca mulatta* printed.

## Source to snapshot

Microsoft Copilot (AI assistant) read the figure on 2026-12-05 from the embedded image Im5 (PDF object 191, DCTDecode, 300 dpi, 2000 × 1407 px), kept untouched as `reference_tables/Kooijmans_etal_2020_Figure5_source.png`; zero-based native pixels; crops inspected enlarged.

- **Calibration:** panel A ticks 1 → 90.00, 0.5 → 446.00, 0 → 801.83 (the x-axis line is on the 0 tick); Mouse 1/2 axis 1 → 946.00, 0.5 → 1112.80, 0 → 1279.65. Fractions use the 0 and 1 ticks (the 0.5 ticks lie on that line). Macaque, Monkey A and Monkey R have no ticks: their own x-axis lines (803.00; 1279.65; 1279.67) are zero and the tick spacing of panel A (upper stacks) or of the Mouse 1/2 axis (lower stacks) gives the scale; their stack tops lie 0.3–0.7 px below the level of 1, as in the panels with ticks (0.4–0.6 px).
- **Segments** (`reference_tables/..._digitization_points.csv`): every boundary is the centre of the dark separator line (stack bottom and top = centre of the bar outline), read on the column profile across the inner part of the bar; the class of each segment follows the stack order (bottom to top CB+CR+PV, CR+PV, PV, PV+CB, CB, CB+CR, CR) and the fill colour. fraction = (lower − upper boundary row) × scale; cumulative bounds from the stack's own x-axis line (`Kooijmans_etal_2020_Figure5_snapshot.R`, no fit).
- **Reading uncertainty:** ±0.5 px per boundary, so ±0.0014 per segment in the upper stacks and ±0.003 in the lower stacks; ±1 px at two separators that are wider than usual (Monkey A layer IV CB|CR, 3.1 px; Monkey R layer II/III PV|CB, 3.4 px). A segment thinner than about 2 px (0.0028 upper, 0.0060 lower) would hide in a separator; such classes are kept empty with that detection limit — at the two wide separators no purple (CB+CR) or yellow (PV+CB) tint was seen.
- Values: 3 decimals; half-widths 4 decimals. Review overlay `reference_tables/..._digitization_review.png`: boundaries cyan (orange at the wide separators), stack bottoms/tops, ticks and baselines magenta.

## Snapshot to analysis data

`Kooijmans_etal_2020_Figure5.R` reads only the snapshot and writes `Kooijmans_etal_2020_Figure5.csv` and the public TSV: printed stack, layer and class labels, hatched (layer I), Species, specimen, normalised class, stack position, fraction, cumulative bounds, reading half-width and bounds, detection limit. Figure 5 plots no uncertainty. Definitions: `reference_tables/..._definitions.csv` (10 columns).

## Table checks

R execution pending; Python mirror 2026-12-05. 100 checks: **69 pass, 0 mismatch, 31 not evaluable.**
- The read segments of every stack sum to 1 (30 stacks): all pass, sums 0.995–1.000 (tolerance = half-widths of the lowest and highest segments + rounding).
- A species stack pools its two animals, so each species segment lies between the two specimen segments (70): 39 pass; 31 not evaluable (the class is not visible in at least one of the three stacks).
- Cross-item: Figure 5 vs Figure 4 layer composition in `internal_checks/Kooijmans_etal_2020_Figure4_internal_check.R`; the text's Figure 5 claims in the ResultsText internal check (see `SUMMARY.md`).

## Build and registry

### Quick figure replot

`Rscript Kooijmans_etal_2020/Kooijmans_etal_2020_Figure5_replot.R` reads only `Kooijmans_etal_2020_Figure5.csv` and writes `Kooijmans_etal_2020_Figure5_replot.png` (six stack groups, segments between their read cumulative bounds, layer I hatched). **Replot not yet run.** A Python replot of the same CSV matched the source's stacks segment by segment.

### Data build

**R run 2026-12-05 (outputs byte-identical to the Python mirror).** Snapshot, CSV and public TSV were written by Python mirrors of the snapshot script and the reader. Run the snapshot script (expect "Frozen snapshot reproduced identically"), the reader and the replot. Public TSV `10.1093%2Ftexcom%2Ftgaa068_Figure5.tsv` after the registry row is pasted. Human visual check: **pending**.
