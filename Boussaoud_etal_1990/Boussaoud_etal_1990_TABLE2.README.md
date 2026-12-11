# Boussaoud et al. 1990 · Table 2 — Laminar distribution of label (macaque cortical tracer connections)

Boussaoud D, Ungerleider LG, Desimone R. Pathways for motion analysis: cortical connections of the medial superior temporal and fundus of the superior temporal visual areas in the macaque. *Journal of Comparative Neurology* 296, 462–495 (1990). [Original paper](https://doi.org/10.1002/cne.902960311)

Registry (`__ReadMe.xlsx`): Item name **`Boussaoud_etal_1990_TABLE2`**, encoded `10.1002%2Fcne.902960311_TABLE2`.

## Source and frozen evidence

Table 2 on p. 465 (PDF p. 4) gives the laminar distribution of label for the same 14 tracer rows and 26 cortical areas as Table 1. The grid preserves the caption, column groups, case order, codes, blanks and footnote. The original PDF used for comparison has SHA-256 `e57e47cc39a2cbe64bb07113c0713adb836a61a52bbc59ce34b54ef66dc64c22`. [Table 2 snapshot](Boussaoud_etal_1990_TABLE2_snapshot.csv) · [Table 1 item](Boussaoud_etal_1990_TABLE1.README.md)

Until 2026-12-10 this folder held one combined item (`Boussaoud_etal_1990_Connectivity`) joining Tables 1 and 2 into a single CSV; the two tables are now separate items with parallel structure and identical record keys, so a Table 1 strength record and its Table 2 laminar record share `observation_id`, `source_record`, `snapshot_row` and `snapshot_column`. The split was verified lossless against the combined item's 367 records (every laminar value here, every strength value in Table 1).

Two located passages belong to this table, both from case 8: fast blue in LIP labelled FST cells in both upper and lower layers, and diamidino yellow on the exposed inferior parietal gyrus labelled mainly the MSTc territory, with the authors' qualification about the outer MSTp margin. [Additional source passages](reference_tables/Boussaoud_etal_1990_additional_results.csv)

## Observations and counting

The analysis has 364 table records and two text records. For retrograde tracers the codes describe the laminar position of labelled cells: **i** predominantly deep (infragranular), **s** predominantly or exclusively superficial (supragranular), **=** equal in the two sets of layers, **IVB** for the V1 cells. For anterograde tracers they describe terminal distribution: **B** avoids layer IV, **F** heavier or exclusive in IV, **I** distributed through all layers including IV; combinations appear with a slash. A dash denotes intrinsic labelling, * an indeterminate result following white-matter infarct, and a blank no reported label. `state` is derived from this table's own code.

The authors studied eight cynomolgus macaques (*Macaca fascicularis*). Cases 1–7 contributed the 14 table rows; case 8 received multiple parietal tracer placements and contributes the two text records. The `animal_id` identifies the animal across sites and tracers, and each `observation_id` identifies a single original record. [Field and code definitions](reference_tables/Boussaoud_etal_1990_TABLE2_definitions.csv)

## Build and verification

From the repository root run `Rscript --vanilla Boussaoud_etal_1990/Boussaoud_etal_1990_TABLE2.R`. The reader validates the laminar codes against the tracer direction (retrograde and anterograde code sets differ), writes the local analysis CSV and uses the registry to locate the public TSV. Two independent transcriptions agreed across all 728 printed positions in the paired tables. Independent human visual signoff is pending. [Reader](Boussaoud_etal_1990_TABLE2.R) · [Analysis CSV](Boussaoud_etal_1990_TABLE2.csv) · [Registered public TSV](../__Public/comparative-data/10.1002%252Fcne.902960311_TABLE2.tsv)
