# Tarpley_Ridgway_1994_TABLE3

**Citation:** Tarpley, R. J., & Ridgway, S. H. (1994). Corpus callosum size in delphinid cetaceans. *Brain, Behavior and Evolution*, 44(3), 156–165. https://doi.org/10.1159/000113587 (publisher-assigned DOI; none is printed in the article).

**Species:** nine individual marine mammals outside the delphinid study sample — Balaenoptera acutorostrata (1), Balaenoptera musculus (1), Platanista gangetica (1), Zalophus californianus (4 juveniles), Odobenus rosmarus (1), Trichechus manatus (1). Species headings are printed abbreviated in the table ("B. acutorostrata (1)" etc.); the analysis CSV carries the full binomials spelled out in the paper's text.

**Main trait:** corpus callosum size — brain mass, midsagittal corpus callosum area (CCA) and the CCA/BM ratio per individual.

## Source

Scanned publisher PDF (filed as `Tarpley-1994-Corpus callosum size in delphinid.pdf`, held in the private source repository: `Tarpley_Ridgway_1994/Tarpley-1994-Corpus callosum size in delphinid.pdf`). Table 3 is on journal p. 162 (PDF p. 7).

## Snapshot

Hand transcription (snapshot HOWTO method 5): the printed table typed verbatim into the snapshot script and frozen as the snapshot CSV with a freeze-guard. Transcribed from the rendered page image at 300 dpi and cross-checked against the PDF's (poor OCR) text layer. Human visual check of snapshot: **Pending human RA**.

- `Tarpley_Ridgway_1994_TABLE3_snapshot.R` — transcription script (writes only the snapshot)
- `Tarpley_Ridgway_1994_TABLE3.R` — item reader (reads the snapshot only; holds no table values)
- `Tarpley_Ridgway_1994_TABLE3_snapshot.csv` — frozen snapshot (9 printed specimen rows)

## Data readable

- `Tarpley_Ridgway_1994_TABLE3.csv` <-- USE THIS (long format: one row per specimen × measure, 27 rows; values in the printed units — g, mm2, mm2/g)

## Data role (provenance at the data-point level)

- **Primary** (21 rows): the authors' own specimens — the minke whale, the four California sea lions, the walrus and the manatee.
- **Secondary** (6 rows): the blue whale *B. musculus* (Bm001) was measured from the midsagittal photograph published in Wilson (1933), and the Ganges river dolphin *P. gangetica* (Pg464) from the photograph figured in Pilleri (1974), with brain masses as published by those authors (text, journal p. 161). Every affected row names its source in its note. These rows should not be pooled where Wilson (1933) or Pilleri (1974) are themselves built as primary sources.

## Table checks

The reader recomputes, in memory, the printed CCA/BM ratio from the table's own CC area and brain mass for all nine specimens. **Result: 9 pass, 0 mismatch** (tolerance 0.0006).

## Online database / comparative-data

Will be staged as a DOI-coded TSV in `__Public/comparative-data/` on registration:

- `10.1159%2F000113587_TABLE3.tsv` <-- ONLINE COPY (read by the merge pipeline)
- Code to be registered in `__ReadMe.xlsx` (Item name `Tarpley_Ridgway_1994_TABLE3` → Item encoded `10.1159%2F000113587_TABLE3`).
