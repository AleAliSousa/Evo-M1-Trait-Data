# Kooijmans et al 2020 Figure 7

Kooijmans, R. N., Sierhuis, W., Self, M. W., & Roelfsema, P. R. (2020). A quantitative comparison of inhibitory interneuron size and distribution between mouse and macaque V1, using calcium-binding proteins. *Cerebral Cortex Communications*, 1(1), tgaa068. https://doi.org/10.1093/texcom/tgaa068 (open access, CC BY 4.0)

## Source and observation level

Figure 7, PDF page 10 of `Kooijmans-2020-A Quantitative Comparison of In.pdf`: "Cell size distribution for CBP-IR populations. A. Violin plots … for cells expressing PV:green, CB:red, CR:blue. B. … for mouse (unsaturated colors) and macaque (saturated colors). C. … per layer. … The horizontal lines indicate averages." y-axis "Size (µm)": soma diameter (diameter of a circle with the cell-body area, Methods); 3824 cells in the size analysis (text), which equals the single-labelled cells, so PV-IR, CB-IR and CR-IR are presumably PV only, CB only and CR only (inferred in the text item).

One analysis row per violin: **39 rows × 25 columns** — panel A 3 (species pooled), B 6 (CBP × species), C 30 (CBP × species × layer). Each row has the mean (horizontal line) and the drawn extents of the violin (upper and lower tips): plot extents, not data minima or maxima. *Mus musculus* assigned (C57BL/6), *Macaca mulatta* printed; panel A has no species.

## Source to snapshot

Microsoft Copilot (AI assistant) read the figure on 2026-12-05 from the embedded image Im7 (PDF object 280, DCTDecode, 300 dpi, 1500 × 2037 px), kept untouched as `reference_tables/Kooijmans_etal_2020_Figure7_source.png`; zero-based native pixels; crops inspected enlarged.

- **Calibration:** the 10 and 30 µm ticks of each of the five y-axes (A, B, C-PV, C-CB, C-CR); the minor 15 and 25 µm ticks lie within 0.25 px of that line and the x-axis line sits at 5 µm. Arithmetic in `Kooijmans_etal_2020_Figure7_snapshot.R` (two anchors, no fit).
- **Means:** centre row of the black horizontal bar (about 8 px thick), read over the bar's full width. Reading half-width ±1 px (0.06 µm in A–B, 0.07 µm in C).
- **Extents:** the outermost row of the violin outline along the violin's axis, corrected inward by half the outline stroke (4.33 px, measured on the light-filled violins) to the tip of the outline's centre line. Half-width ±2 px (0.12–0.14 µm). The outlines are kernel-smoothed shapes, so the tips are plot extents only.
- **Not read:** the upper tip of the panel C CB mouse layer VI violin — a separate dark spindle sits above it (rows 1151–1192, about 22.2–25.0 µm, 13 white rows above the outline) and may be the violin's upper tail; its lower tip and mean are read. Violin widths (population fractions) were not read.
- Species in B by colour saturation (caption), in C by the legend (Mouse light, Macaque dark). Review overlay `reference_tables/..._digitization_review.png`: mean-bar rows cyan, tips red, y ticks magenta, "?" at the tip not read.

## Snapshot to analysis data

`Kooijmans_etal_2020_Figure7.R` reads only the snapshot and writes `Kooijmans_etal_2020_Figure7.csv` and the public TSV: printed panel, CBP, species and layer labels, Species, mean diameter (µm) with reading half-width and bounds, plot extents (top, bottom) with their half-width, observation level. No uncertainty is plotted. Definitions: `reference_tables/..._definitions.csv` (10 columns).

## Table checks

R execution pending; Python mirror 2026-12-05. 48 checks: **47 pass, 0 mismatch, 1 not evaluable.**
- A pooled mean lies between the two species means of panel B (3 pass): PV 15.19 (14.50, 15.34), CB 13.53 (15.32, 13.19), CR 12.84 (12.13, 13.04).
- A species mean of panel B lies within the range of its five layer means in panel C (6 pass).
- Each mean lies between its violin's tips (38 pass; 1 not evaluable: the tip not read).
- Cross-item: the text's soma averages (15.2, 13.5, 12.8; 15.3/14.5 PV; 15.3/13.1 CB µm) and "particularly small size in layer IV" (macaque CB 11.03 µm) are checked in the ResultsText internal check (all pass; see `SUMMARY.md`).

## Build and registry

### Quick figure replot

`Rscript Kooijmans_etal_2020/Kooijmans_etal_2020_Figure7_replot.R` reads only `Kooijmans_etal_2020_Figure7.csv` and writes `Kooijmans_etal_2020_Figure7_replot.png` (each violin as a bar from its lower to its upper tip, black line at the mean; light colours for mouse). **Replot not yet run.** A Python replot of the same CSV matched the source's means and extents panel by panel.

### Data build

**R run 2026-12-05 (outputs byte-identical to the Python mirror).** Snapshot, CSV and public TSV were written by Python mirrors of the snapshot script and the reader. Run the snapshot script (expect "Frozen snapshot reproduced identically"), the reader and the replot. Public TSV `10.1093%2Ftexcom%2Ftgaa068_Figure7.tsv` after the registry row is pasted. Human visual check: **pending**.
