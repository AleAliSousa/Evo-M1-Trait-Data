# Assaf et al. 2020 (Nature Neuroscience) — Supplementary Table 1 (per-specimen brain, fibre and network measures)

Assaf, Y., Bouznach, A., Zomet, O., Marom, A., & Yovel, Y. (2020). Conservation of brain connectivity and wiring across the mammalian class. *Nature Neuroscience, 23*, 805–808. https://doi.org/10.1038/s41593-020-0641-7

Registry (`__ReadMeAddON.xlsx`): Item name **`Assaf_etal_2020_SupplementaryTable1`**, encoded `10.1038%2Fs41593-020-0641-7_SupplementaryTable1`.

## What the data are

One row per **specimen (225 rows)**: grey- and white-matter volumes, total brain volume, fibre counts (total, corpus callosum, anterior and hippocampal commissures), commissure ratio, mean-shortest-path and network-density measures, and wiring costs, from the MAMI diffusion-MRI data deposit held in this folder under `data/` (added 2026-12-10). The paper's Supplementary Table 1 is the manuscript table behind this deposit file. Replicate specimens of a species carry suffixed deposit labels (`Baboon1`…`Baboon5`, `Dog1`…`Dog7`); `Species` gives the binomial with a lowercased epithet (the deposit's `info.csv` prints it capitalised, preserved in `Species_as_printed`).

Volumes are in cm³ as deposited; the deposit's `log10` columns were computed on mm³ and are carried as printed. `BrainVolume.cm3` (deposit column `BR`) equals GM + WM.

## Completeness (read before citing counts)

The paper reports connectomes of **123 species**. The deposit's `list1.csv` counts **227 specimens over 125 species**; `extra_info.csv` carries **225 specimen rows**. This item builds exactly the 225 deposited rows and does not reconcile the three counts; two `list1` specimens have no `extra_info` row.

## Source → Snapshot → Data readable

Deposit `data/info/extra_info.csv` → **`Assaf_etal_2020_SupplementaryTable1_snapshot.csv`** (byte-identical copy, SHA-256 `eec196ae03d4b9ceda56582c7dd15c1b01d937e6026a377106ad57f418bfd762`) + taxonomy from `data/info/info.csv` → `reference_tables/Assaf_etal_2020_Taxonomy_snapshot.csv` (byte-identical, SHA-256 `660ff0dc5204e6373e9b1951136df357b56ed86a8b5a6b6abfb42273f52656e0`) → `Assaf_etal_2020_SupplementaryTable1.R` → **`Assaf_etal_2020_SupplementaryTable1.csv`** + the public TSV `__Public/comparative-data/10.1038%2Fs41593-020-0641-7_SupplementaryTable1.tsv`. Columns: `reference_tables/Assaf_etal_2020_SupplementaryTable1_definitions.csv`.

## The connectivity matrices (not itemised)

The same deposit holds 902 per-specimen connectivity matrices (`data/connectivity/mami/conn_50/`, `conn_100/`, `conn_150/` and `coords/`, ~225 specimens per scale). They are registered in the AddON as a frozen dataset reference (Item name `Assaf_etal_2020_ConnectivityMatrices`, role **metadata**) rather than built into per-edge items: the deposit is preserved verbatim in this folder and the specimen key (`Specimen_as_printed` / `Filename`) joins this item's rows to the matrix files.

Pipeline: Source → Snapshot ✅ → Data readable ✅ → definitions ✅ → README ✅ → catalog row (AddON) ✅.
