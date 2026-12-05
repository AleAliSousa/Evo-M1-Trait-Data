# Kooijmans et al 2020 Figure 6

Kooijmans, R. N., Sierhuis, W., Self, M. W., & Roelfsema, P. R. (2020). A quantitative comparison of inhibitory interneuron size and distribution between mouse and macaque V1, using calcium-binding proteins. *Cerebral Cortex Communications*, 1(1), tgaa068. https://doi.org/10.1093/texcom/tgaa068 (open access, CC BY 4.0)

## Source and observation level

Figure 6, PDF page 8 of `Kooijmans-2020-A Quantitative Comparison of In.pdf`: "CBP laminar profile in mouse (A) and macaque (B) as function of cortical depth. C. Detail of CB-IR and PV-IR sublaminar profiles for layers II/III and IV … Lines represent averages, shaded areas—standard error of the mean. The compared layer compartments (I, I/III, IV, V, and VI) …" ("I/III" as printed). y-axis "Fraction CBP-IR"; x-axis "Layer" with layer-boundary ticks. Methods: 10 (mouse) and 20 (macaque) depth bins of about 100 µm; per-bin counts normalized to the total CBP-IR cells per animal.

One analysis row per profile × class × vertex: **288 rows × 27 columns** — Mouse, Mouse 1, Mouse 2 (11 vertices each) and Macaque, Monkey A, Monkey R (21 vertices each) × PV, CB, CR. 236 vertices read, 52 not read (51 hidden behind other lines or bands, 1 rejected). *Mus musculus* assigned (C57BL/6), *Macaca mulatta* printed.

## Source to snapshot

Microsoft Copilot (AI assistant) read the figure on 2026-12-05 from the embedded image Im6 (PDF object 202, DCTDecode, 300 dpi, 2000 × 1952 px), kept untouched as `reference_tables/Kooijmans_etal_2020_Figure6_source.png`; zero-based native pixels; crops and overlays inspected enlarged.

- **Where the bin points sit:** each mean line is a polyline whose vertices lie on an equal grid from the y-axis line (vertex 0) to the tick at the right end of the x-axis (vertex n; n = 10 mouse, 20 macaque), i.e. n + 1 vertices for n bins. Checked by intersecting straight-line fits of adjacent segments at 96 sharp bends: they fall on the grid (median offset 0.04 px). The four layer-boundary ticks fall exactly on vertices 1, 5, 6, 8 (mouse) and 2, 9, 16, 18 (macaque), so II/III + IV spans 5 and 14 intervals — the text's 5 and 14 bins for the correlation. Which bin a vertex represents is not stated, so the snapshot keeps the vertex index k, k / n and the layer position (layer label between the enclosing ticks, or the tick the vertex sits on).
- **Calibration:** two labelled y ticks per panel (Mouse 0 and 0.20; Macaque 0 and 0.10; Mouse 1/2 0 and 0.20; Monkey A/R 0.05 and 0.10, which have no 0 tick); the third tick lies within 0.4 px of that line where present.
- **Reading:** per segment, a robust straight-line fit to the stroke-coloured pixels (PV green, Monkey A PV teal, CB salmon, CR dark blue), evaluated at the vertex; the vertex value is the mean of the two adjacent segment fits where both are visible (their difference: median 0.24 px, 90% below 0.76 px). Half-width = 1 px + half that difference, or 1.5 px from a single fit: about ±0.0005–0.0009 (Mouse), ±0.0003–0.0005 (Macaque), ±0.0012–0.0019 (Mouse 1, 2), ±0.0006–0.0010 (Monkey A, R). Values: 4 decimals.
- **Not read:** vertices where the stroke is hidden on both sides (mostly near zero at the pial end and where lines cross); Monkey A CB vertex 4, where the two segment fits differ by 3.7 px.
- **Omitted (documented):** the coexpression lines (faint, overlapping and near zero; not reliable), the SEM bands (translucent and overlapping), and panel C (an enlarged repeat of layers II/III–IV; not used).
- Review overlay `reference_tables/..._digitization_review.png`: vertex readings as crosses (black PV, magenta CB, yellow CR), y anchors, layer ticks and axis ends in magenta.

## Snapshot to analysis data

`Kooijmans_etal_2020_Figure6.R` reads only the snapshot and writes `Kooijmans_etal_2020_Figure6.csv` and the public TSV: printed panel and profile labels, Species, specimen, class (PV only, CB only, CR only: presumably single-labelled, as the coexpressing classes have their own lines), vertex index, number of intervals, x position k / n, layer position, value, reading half-width and bounds. `uncertainty_type` records that the SEM bands were not read. Definitions: `reference_tables/..._definitions.csv` (10 columns).

## Table checks

R execution pending; Python mirror 2026-12-05. Each species profile averages its two animals (4 sections each), so at every vertex it should equal the mean of the two specimen profiles. 96 vertex comparisons: **57 pass, 7 mismatch, 32 not evaluable** (a vertex hidden in at least one of the three profiles).
- Mouse PV, CB, CR and macaque PV, CR agree within 0.0012 (mouse CB), otherwise within 0.0009 — inside the half-widths.
- **Mismatch: macaque CB at vertices 3, 5, 10, 11, 12, 13 and 17.** The Macaque CB profile differs from the mean of Monkey A and Monkey R by 0.0016–0.0034 (tolerance 0.0010–0.0013); it lies closer to Monkey R, and no single weighting of the two animals fits all vertices. The three CB strokes were re-checked on enlarged crops and colour profiles at vertices 10–14 (clear strokes in all three panels) and kept as read. The figure's macaque CB curves are not mutually consistent at this level; cause unknown.

## Build and registry

### Quick figure replot

`Rscript Kooijmans_etal_2020/Kooijmans_etal_2020_Figure6_replot.R` reads only `Kooijmans_etal_2020_Figure6.csv` and writes `Kooijmans_etal_2020_Figure6_replot.png` (six panels, PV/CB/CR lines through the read vertices, gaps at hidden vertices, layer ticks from `layer_position`). **Replot not yet run.** A Python replot of the same CSV matched the source's line shapes and peaks; gaps fall where the lines are hidden.

### Data build

**R run 2026-12-05 (outputs byte-identical to the Python mirror).** Snapshot, CSV and public TSV were written by Python mirrors of the snapshot script and the reader. Run the snapshot script (expect "Frozen snapshot reproduced identically"), the reader and the replot. Public TSV `10.1093%2Ftexcom%2Ftgaa068_Figure6.tsv` after the registry row is pasted. Human visual check: **pending**.
