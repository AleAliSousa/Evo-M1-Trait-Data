# Kooijmans et al 2020 Figure 4

Kooijmans, R. N., Sierhuis, W., Self, M. W., & Roelfsema, P. R. (2020). A quantitative comparison of inhibitory interneuron size and distribution between mouse and macaque V1, using calcium-binding proteins. *Cerebral Cortex Communications*, 1(1), tgaa068. https://doi.org/10.1093/texcom/tgaa068 (open access, CC BY 4.0)

## Source and observation level

Figure 4, PDF page 6 of `Kooijmans-2020-A Quantitative Comparison of In.pdf`: "Average CBP-IR cell counts per layer in mouse (A) and macaque (B), normalized to the overall cell count. Bars represent standard error of the mean across sections." Bar charts with "Fraction of cells" on the y-axis: subpanel I = PV, CB, CR (0–0.3), subpanel II = the four coexpressing classes (0–0.05); layers I, II/III, IV, V, VI. The text: "normalizing the cell counts to the total number of cells per animal (Fig. 4: values represent the average fraction of cells)".

One analysis row per species × class × layer: **70 rows × 29 columns** (53 bars read, 17 not visible, all in subpanel II). Each value is a species mean across 8 sections (4 per animal × 2 animals, Methods) with both SEM endpoints where visible. *Mus musculus* assigned (C57BL/6), *Macaca mulatta* printed.

## Source to snapshot

Microsoft Copilot (AI assistant) read the figure on 2026-12-05 from the embedded image Im4 (PDF object 162, DCTDecode, 300 dpi, 2000 × 890 px), kept untouched as `reference_tables/Kooijmans_etal_2020_Figure4_source.png`; zero-based native pixels, upper-left origin; crops inspected at full or enlarged resolution.

- **Calibration:** panel A y ticks (centre rows): subpanel I 0 → 396.41, 0.05 → 345.38, … 0.3 → 90.41; subpanel II 0 → 797.43, 0.01 → 736.30, … 0.05 → 491.46. Values use the two labelled end ticks of each subpanel (I: 0 and 0.3; II: 0 and 0.05); the other ticks lie within 0.03 px (I) and 0.14 px (II) of that line. **Panel B has no ticks or labels.** It shares panel A's frame: its x-axis lines are at the same rows (395.79 vs 395.80; 797.42 in both) and its y-axis lines span the same rows within 1 px (A 90–397 and 491–798, B 91–396 and 492–798), so panel A's ticks are used for B. The panel B totals (below) sum to 1.000, which supports this. In subpanel I the x-axis line is centred 0.6 px above the zero tick; the ticks are used (covered by the half-width).
- **Bars** (`reference_tables/..._digitization_points.csv`): bar top = centre of the top outline (1.8 px wide); SEM endpoints = centres of the error-bar caps (4.4 px thick). Where an outline or cap merges with the baseline or with the other cap, the free edge ± half the stroke width is used (noted per row). Lower caps hidden in the baseline are not read. Bar x positions: layer ticks under the x-axis ± fixed offsets (I: ±54.4 px; II: ±20.3 and ±61 px).
- **Reading uncertainty:** ±1 px for bar tops and caps (subpanel I ±0.0010, II ±0.00016); bars shorter than about 1 px (0.00016) are not visible and kept with an empty value and that detection limit, not as zero. Values: 4 decimals (I) and 5 decimals (II), about 0.1 px.
- **Frozen guard** in `Kooijmans_etal_2020_Figure4_snapshot.R` (explicit two-anchor arithmetic, no fit). Review overlay `reference_tables/..._digitization_review.png`: bar tops blue, cap centres red, bars not visible orange crosses, ticks magenta.

## Snapshot to analysis data

`Kooijmans_etal_2020_Figure4.R` reads only the snapshot and writes `Kooijmans_etal_2020_Figure4.csv` and the public TSV: printed panel, subpanel, layer and class labels, Species, normalised cell class, mean fraction, SEM lower/upper endpoints and the two SEM lengths as drawn (`uncertainty_type` = "SEM across sections (caption)", `n_sections` = 8 from the Methods), reading half-width and bounds (extraction precision, kept apart from the SEM), detection limit for bars not visible. Definitions: `reference_tables/..._definitions.csv` (10 columns).

## Table checks

R execution pending; Python mirror 2026-12-05. 55 checks: **43 pass, 0 mismatch, 12 not evaluable.**
- "Normalized to the overall cell count": the 35 bars of a species sum to 1 — mouse 0.9973, macaque 0.9998 (tolerance 0.018 = summed half-widths and detection limits). Both pass.
- SEM bars are symmetric (upper length = lower length) for the 41 bars with both caps read: all pass (agreement within 1.0 px, SD 0.34 px); 12 not evaluable (a cap not read).
- Cross-item: `internal_checks/Kooijmans_etal_2020_Figure4_internal_check.R` compares the class totals with Figure 3 and the layer composition with Figure 5; the text's layer I "<3%" and layer claims are in the ResultsText internal check (see `SUMMARY.md`).

## Build and registry

### Quick figure replot

`Rscript Kooijmans_etal_2020/Kooijmans_etal_2020_Figure4_replot.R` reads only `Kooijmans_etal_2020_Figure4.csv` and writes `Kooijmans_etal_2020_Figure4_replot.png` (four bar panels with SEM endpoints; bars not visible omitted). **Replot not yet run.** A Python replot of the same CSV matched the source's bar heights, order and error bars.

### Data build

**R run 2026-12-05 (outputs byte-identical to the Python mirror).** Snapshot, CSV and public TSV were written by Python mirrors of the snapshot script and the reader (same arithmetic and formatting). Run the snapshot script (expect "Frozen snapshot reproduced identically"), the reader and the replot. Public TSV `10.1093%2Ftexcom%2Ftgaa068_Figure4.tsv` after the registry row is pasted. Human visual check: **pending**.
