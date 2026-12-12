# Tarpley_Ridgway_1994_TABLE2

**Citation:** Tarpley, R. J., & Ridgway, S. H. (1994). Corpus callosum size in delphinid cetaceans. *Brain, Behavior and Evolution*, 44(3), 156–165. https://doi.org/10.1159/000113587 (publisher-assigned DOI; none is printed in the article).

**Species:** 18 odontocete species — the 13 delphinids of Table 1 plus Kogia breviceps, Kogia simus [printed; = Kogia sima], Delphinapterus leucas, Physeter macrocephalus and Mesoplodon europaeus.

**Main trait:** corpus callosum size relative to brain mass — species ranges and means of the CCA/BM ratio and species mean brain masses.

## Source

Scanned publisher PDF (filed as `Tarpley-1994-Corpus callosum size in delphinid.pdf`, held in the private source repository: `Tarpley_Ridgway_1994/Tarpley-1994-Corpus callosum size in delphinid.pdf`). Table 2 is on journal p. 161 (PDF p. 6).

## Snapshot

Hand transcription (snapshot HOWTO method 5): the printed table typed verbatim into the snapshot script and frozen as the snapshot CSV with a freeze-guard. Transcribed from the rendered page image at 300 dpi and cross-checked against the PDF's (poor OCR) text layer. Human visual check of snapshot: **Pending human RA**.

- `Tarpley_Ridgway_1994_TABLE2_snapshot.R` — transcription script (writes only the snapshot)
- `Tarpley_Ridgway_1994_TABLE2.R` — item reader (reads the snapshot only; holds no table values)
- `Tarpley_Ridgway_1994_TABLE2_snapshot.csv` — frozen snapshot (18 printed species rows)

## Data readable

- `Tarpley_Ridgway_1994_TABLE2.csv` <-- USE THIS (long format: one row per species × statistic, 82 rows; values in the printed units — mm2/g and g)

The 13 Delphinidae rows are the authors' summaries of the Table 1 specimens. The five other-family rows are the authors' preliminary measurements, reported only in this table (their individual specimens are not listed anywhere in the paper). All rows are data_role primary: summaries and measurements are the paper's own.

## Table checks

The reader checks, in memory, that each printed mean lies inside its printed range (14 species with ranges) and that each single-value species' range value agrees with its printed mean at the range's printed precision (4 species). **Result: 18 pass, 0 mismatch.**

Build-time cross-check (outside the reader): every Delphinidae row was recomputed from the Table 1 snapshot — n, range endpoints, mean ratio and mean brain mass all reconcile for all 13 species.

## Kept as printed (not corrected)

- **"Kogia simus"** — an incorrect subsequent spelling of *Kogia sima*; kept in `species_as_printed`, harmonised in the species key and in `species_harmonised`.
- **"Lissodelphis borealis"** — as in Table 1 (see that README).
- **Two-decimal ranges for the non-delphinid rows** (e.g. Kogia breviceps 0.15–0.23 against a mean printed to three decimals, 0.189) — precisions kept as printed.
- **Physeter macrocephalus n printed "1" with footnote marker a (neonate)** — the row rests on a single neonate specimen; flagged in the row notes.

## Online database / comparative-data

Will be staged as a DOI-coded TSV in `__Public/comparative-data/` on registration:

- `10.1159%2F000113587_TABLE2.tsv` <-- ONLINE COPY (read by the merge pipeline)
- Code to be registered in `__ReadMe.xlsx` (Item name `Tarpley_Ridgway_1994_TABLE2` → Item encoded `10.1159%2F000113587_TABLE2`).
