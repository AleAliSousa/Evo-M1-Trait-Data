# Tarpley_Ridgway_1994_TEXT

**Citation:** Tarpley, R. J., & Ridgway, S. H. (1994). Corpus callosum size in delphinid cetaceans. *Brain, Behavior and Evolution*, 44(3), 156–165. https://doi.org/10.1159/000113587 (publisher-assigned DOI; none is printed in the article).

**Species:** *Tursiops truncatus* — the 15 Table 1 specimens (5 females, 10 males).

**Main trait:** sex differences in corpus callosum size relative to brain mass — the sex-specific means printed only in the running text.

## Source

Scanned publisher PDF (filed as `Tarpley-1994-Corpus callosum size in delphinid.pdf`, held in the private source repository: `Tarpley_Ridgway_1994/Tarpley-1994-Corpus callosum size in delphinid.pdf`). The statements are in the Results text on journal p. 160 (PDF p. 5).

## Snapshot

Constructed text snapshot: one row per quantitative statement, in source order, with the verbatim source wording and a precise locator, frozen as the snapshot CSV with a freeze-guard. Transcribed from the rendered page image at 300 dpi and cross-checked against the PDF's (poor OCR) text layer. Human visual check of snapshot: **Pending human RA**.

- `Tarpley_Ridgway_1994_TEXT_snapshot.R` — snapshot script (writes only the snapshot)
- `Tarpley_Ridgway_1994_TEXT.R` — item reader (reads the snapshot only; holds no values)
- `Tarpley_Ridgway_1994_TEXT_snapshot.csv` — frozen snapshot (6 statement records)

## Data readable

- `Tarpley_Ridgway_1994_TEXT.csv` <-- USE THIS (long format: one row per sex × measure, 6 rows; values in the printed units — mm2/g, g, mm2)

The text prints: CCA/BM ratio means 0.17 (males) and 0.18 (females), with the sex-difference test at p = 0.7226 (not significant, carried in the ratio rows' notes); brain mass means 1,542 g (males) and 1,385 g (females); CCA means 262.9 mm2 (males) and 243.4 mm2 (females). None of these means appears in any table.

## Verification

No table checks apply inside this item (its snapshot holds statements, not a table). At build time all six means were recomputed from the Table 1 individuals and reconcile exactly at the printed precision (ratio 0.1705 → 0.17 and 0.176 → 0.18; brain mass 1,541.5 → 1,542 g and 1,384.6 → 1,385 g; CCA 262.85 → 262.9 mm2 and 243.38 → 243.4 mm2).

## Online database / comparative-data

Will be staged as a DOI-coded TSV in `__Public/comparative-data/` on registration:

- `10.1159%2F000113587_TEXT.tsv` <-- ONLINE COPY (read by the merge pipeline)
- Code to be registered in `__ReadMe.xlsx` (Item name `Tarpley_Ridgway_1994_TEXT` → Item encoded `10.1159%2F000113587_TEXT`).
