# Olivares et al. (2001), Table 1 — item README

**Citation.** Olivares, R., Montiel, J., & Aboitiz, F. (2001). Species differences and similarities in the fine structure of the mammalian corpus callosum. *Brain, Behavior and Evolution*, 57(2), 98–105. https://doi.org/10.1159/000047229

**Item.** `Olivares_etal_2001_Table1` — Table 1 (printed p. 100), "Fiber composition of the callosal splenium in different species."

**Source.** The Karger publisher PDF (held in the private source repository: `Olivares_etal_2001/Olivares-2001-Species Differences and Similari.pdf`, 8 pp. = the complete article, printed pp. 98–105), supplied by the owner 2026-12-09. The snapshot was transcribed by hand from the rendered page image (300 dpi); no OCR/text layer was used as numerical authority.

## What was built

The whole of Table 1 (owner rule 2026-12-09: no partial tables). The table has a single data column — the percentage of unmyelinated fibers in the callosal splenium, mean ± SD over the study's six animals per species — for six species named by genus only. The build is **12 analysis rows, all primary**: per species, one `mean` row and one `standard deviation` row.

| Genus (as printed) | Species (Methods, p. 99) | Mean % | SD |
|---|---|---|---|
| Rattus | *Rattus norvegicus* (Sprague-Dawley) | 31.3 | 0.3 |
| Oryctolagus | *Oryctolagus cuniculus* (New Zealand) | 25.1 | 4.1 |
| Felis | *Felis catus* | 28.2 | 4.2 |
| Canis | *Canis familiaris* (mid-size hybrids, 20–30 kg) | 21.3 | 3.2 |
| Equus | *Equus caballus* | 29.5 | 2.1 |
| Bos | *Bos taurus* | 28.2 | 3.6 |

Methods carried on every row: young adults, half males / half females (sex "both sexes pooled (3 males, 3 females)"), n = 6 per species; splenium = posterior fifth of the corpus callosum, sampled at three equidistant points S1–S3 and averaged; counting frame 19 × 16 cm at 33,000×; myelinated vs unmyelinated distinguished; diameters are internal axon diameters (myelin sheath excluded). Brains were perfused (4% glutaraldehyde) except cows and horses, whose brains were extracted and fixed as rapidly as possible after sacrifice.

## Anomalies and decisions

- **The footnote's t statistic does not reproduce.** The table's footnote reads: "The only significant difference in percentage of unmyelinated fibers is between *Canis* and *Rattus* (t = 5.389, n = 6, p < 0.05)." A two-sample t on the printed means and SDs at n = 6 gives ≈ 7.62, not 5.389, so the test was presumably run on unrounded values or on differently structured data (e.g. the three splenial points per animal). The footnote is carried in the snapshot only, not built; the reader recomputes the t and reports the discrepancy by `message()` rather than asserting it. Values stay as printed.
- **Genus-only table.** Species and strains come from the paper's own Materials and Methods (printed p. 99) and are recorded per row; see the species key. Methods prints the rabbit as "*Oryctolagus cuniculi*" [sic] — a misprint for *Oryctolagus cuniculus*; the accepted spelling is used in `species` and the misprint is documented here and in the key, not propagated.
- **Overlap check (2026-12-09).** The compiled dataset holds no Olivares/Aboitiz callosal-fiber data and no "unmyelinated" variable at all; nothing in this table is held second-hand, so all 12 rows are primary with no double-count risk.

## Files

- `Olivares_etal_2001_Table1_snapshot.csv` — frozen manual snapshot of the whole table, including the footnote.
- `Olivares_etal_2001_Table1.R` — reader: snapshot → built CSV, with in-memory table checks (12 rows; all primary; Canis lowest, Rattus highest; SD < mean throughout; the footnote-t recomputation reported, not asserted).
- `Olivares_etal_2001_Table1.csv` — built analysis CSV.
- `reference_tables/Olivares_etal_2001_Table1_definitions.csv`, `reference_tables/Olivares_etal_2001_Table1_species_key_proposed.csv`.

**Status.** Built and reader-verified 2026-12-09 (Buddy). Public TSV withheld pending registration (see `Olivares_etal_2001_registry_rows.csv` in this folder). Human RA snapshot check: pending.
