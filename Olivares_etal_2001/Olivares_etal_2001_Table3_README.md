# Olivares et al. (2001), Table 3 — item README

**Citation.** Olivares, R., Montiel, J., & Aboitiz, F. (2001). Species differences and similarities in the fine structure of the mammalian corpus callosum. *Brain, Behavior and Evolution*, 57(2), 98–105. https://doi.org/10.1159/000047229

**Item.** `Olivares_etal_2001_Table3` — Table 3 (printed p. 104): antidromic average interhemispheric delays between areas 17/18, estimated interhemispheric distances, and conduction velocities for the mouse, rabbit, cat and monkey, all attributed by the caption to Innocenti et al. [1995].

**Source.** The Karger publisher PDF held in the private source repository: `Olivares_etal_2001/Olivares-2001-Species Differences and Similari.pdf` (8 pp. = the complete article), supplied by the owner 2026-12-09. The snapshot was transcribed by hand from the rendered page image (300 dpi); no OCR/text layer was used as numerical authority.

## What was built

The whole of Table 3 (owner rule 2026-12-09: no partial tables), as **14 analysis rows, all secondary** to Innocenti et al. (1995): per species, the estimated interhemispheric distance (mm, 1 row), the mean antidromic delay (ms, 1 row), and — where printed — the delay range minimum and maximum (2 rows; the mouse row prints no range, so mouse contributes 2 rows and the other three species 4 each).

| Species (as printed) | Proposed species | IH distance (mm) | Delay mean (range) (ms) | Printed velocity |
|---|---|---|---|---|
| Mouse | *Mus musculus* | 10 | 8.3 (—) | 1.2 |
| Rabbit | *Oryctolagus cuniculus* | 14.4 | 17 (2.4–39.8) | 0.85 |
| Cat | *Felis catus* | 30 | 2.5 (1.2–6.8) | 12 |
| Monkey | *Macaca mulatta* (proposed, moderate) | 48 | 7 (2.6–18) | 6.86 |

## The velocity column: snapshot-only, verified by recomputation

The velocity column is the printed distance divided by the printed delay — a derived statistic whose inputs are rows of this same item. Following the Phillips et al. 2015 conduction-time precedent under the whole-table rule, it is **retained in the snapshot and verified by in-reader recomputation, not built as data rows**. The recomputation reproduces all four printed velocities within rounding (10/8.3 = 1.20; 14.4/17 = 0.85; 30/2.5 = 12; 48/7 = 6.86; worst relative difference 0.4%, the mouse). This differs deliberately from the Latimer 1938 treatment, where the derived DIFFERENCE rows were built flagged `derived statistic` on the owner's decision; the open consistency question between the two treatments is the owner's to settle, and this item follows the Phillips precedent because the derived column's inputs are the item's own primary content rows, as there.

## Anomalies

- **Unit misprint.** The velocity column's printed unit is "(ms)"; the values are velocities in m/s (mm/ms). Documented here and in the snapshot; the column is not built, so no built row carries the misprint.
- **"Monkey".** Table 3 names only "monkey". Innocenti et al.'s (1995) areas 17/18 antidromic work — the table's stated source — was macaque work; *Macaca mulatta* is proposed at moderate confidence in the species key and flagged for RA review.
- **Overlap check (2026-12-09).** Innocenti et al. (1995) is not an item in this dataset and the compiled dataset holds none of these delay/distance values; the rows are secondary re-reports whose original is not built anywhere, so nothing is double-counted.

## Files

- `Olivares_etal_2001_Table3_snapshot.csv` — frozen manual snapshot of the whole table, including the velocity column.
- `Olivares_etal_2001_Table3.R` — reader: snapshot → built CSV, with in-memory table checks (14 rows; all secondary; delay ranges bracket their means; velocity recomputation 4/4).
- `Olivares_etal_2001_Table3.csv` — built analysis CSV.
- `reference_tables/Olivares_etal_2001_Table3_definitions.csv`, `reference_tables/Olivares_etal_2001_Table3_species_key_proposed.csv`.

**Status.** Built and reader-verified 2026-12-09 (Buddy). Public TSV withheld pending registration. Human RA snapshot check: pending.
