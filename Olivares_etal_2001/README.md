# Olivares, Montiel & Aboitiz (2001) — folder README

**Citation.** Olivares, R., Montiel, J., & Aboitiz, F. (2001). Species differences and similarities in the fine structure of the mammalian corpus callosum. *Brain, Behavior and Evolution*, 57(2), 98–105. https://doi.org/10.1159/000047229

**Article PDF.** `Olivares-2001-Species Differences and Similari.pdf`, held in the private source repository: `Olivares_etal_2001/Olivares-2001-Species Differences and Similari.pdf` — the Karger publisher PDF, 8 pp. = the complete article (printed pp. 98–105), supplied by the owner 2026-12-09. Identity verified from the title page image against the candidates sheet (candidate O01).

## Items in this folder

| Item | Content | Rows | Role |
|---|---|---|---|
| `Olivares_etal_2001_Table1` | Table 1 (p. 100): % unmyelinated fibers in the callosal splenium, mean ± SD, 6 species × 2 statistics | 12 | all primary |
| `Olivares_etal_2001_Table2` | Table 2 (p. 103): the authors' summary of callosal fiber composition in 15 previous studies | 79 | all secondary |
| `Olivares_etal_2001_Table3` | Table 3 (p. 104): Innocenti et al. (1995) interhemispheric distances and antidromic delays, 4 species | 14 | all secondary |

Each item has its own reader (.R), frozen whole-table snapshot, built CSV, item README, and definitions + proposed species key under `reference_tables/`. All snapshots were transcribed from rendered page images (300 dpi), never from the PDF text layer, and every snapshot stays "Pending human RA".

## Deviation from the candidates sheet — flagged

The sheet (candidate O01) proposed a **single** item, `Olivares_etal_2001_callosalfibres`, for "electron-microscopic callosal fibre number, density and diameter". This build instead follows the established per-table precedent (West 1990; Beecher 1974) with **one item per table**, because the three tables differ fundamentally in provenance: Table 1 is this study's own primary data, Table 2 is a 15-study secondary summary, and Table 3 is a single secondary source (Innocenti et al. 1995). A single merged item would blur exactly the primary/secondary boundary the dataset keeps at data-point level. If the owner prefers the sheet's single item, the three built CSVs merge mechanically (shared columns are compatible); the registry rows are staged per table in `Olivares_etal_2001_registry_rows.csv`.

## What the sheet asked for that the tables do not contain

- **Fiber number and density.** The sheet's target mentions callosal fibre *number, density and diameter*. This study's own fiber-number and diameter results are **not tabled**: they appear only as plotted points and fitted regressions in Figures 3–5 (Fig. 3: total splenial fiber number vs brain weight, r = 0.99, b = 0.64; Fig. 5: diameter of the largest 0.2% of fibers, r = 0.92, b = 0.42; Fig. 4: diameter histograms), and the brain/body weights appear only in those log plots. Per the sheet's table target, the figures were **not digitised**; this is documented here so the gap is a decision, not an oversight. The abstract's median diameter range (0.11–0.2 µm across species) is likewise text-only and not built.
- **Diameter for this study's species** exists in print only inside Table 2's secondary summary (other studies' values) and the figure regressions.

## Cross-item notes

- Table 1's footnote t statistic does not reproduce from the printed means/SDs (recomputed ≈ 7.62 vs printed 5.389) — see the Table 1 item README.
- Table 2 prints "Pressl" for Preissl and one descending range ("10.9–5.5") — see the Table 2 item README.
- Table 3's velocity column carries a unit misprint ("(ms)" for m/s) and is snapshot-only, verified by recomputation (4/4) — see the Table 3 item README.
- Overlap: the compiled dataset and the registry hold no Olivares, Aboitiz or Innocenti items and no callosal-fiber composition variables; nothing built here duplicates held data (checked 2026-12-09).

**Status.** All three items built and reader-verified 2026-12-09 (Buddy); 105 analysis rows in total (12 primary, 93 secondary). Public TSVs withheld pending registration. The companion paper Olivares, Michalland & Aboitiz (2000, callosal area) is a separate candidate-sheet matter and is not part of this build.
