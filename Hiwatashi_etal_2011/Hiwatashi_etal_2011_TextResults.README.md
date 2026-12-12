# Hiwatashi_etal_2011_TextResults

Hiwatashi, T., Mikami, A., Katsumura, T., Suryobroto, B., Perwitasari-Farajallah, D., Malaivijitnond, S., ... & Kawamura, S. (2011). Gene conversion and purifying selection shape nucleotide variation in gibbon L/M opsin genes. BMC evolutionary biology, 11(1), 1-14.

The frozen CSV transcribes the eight species rows and total from Additional file 1, Table S1, p. 1 (`source_files/12862_2011_1907_MOESM1_ESM.PDF`, held in the private source repository: `Hiwatashi_etal_2011/source_files/12862_2011_1907_MOESM1_ESM.PDF`). The main paper supplies the genotyping result used with those denominators (`Hiwatashi-2011-Gene conversion and purifying s.pdf`, held in the private source repository: `Hiwatashi_etal_2011/Hiwatashi-2011-Gene conversion and purifying s.pdf`, p. 5). The snapshot notes pair the source passages with physical rows in the frozen CSV. [Frozen CSV](Hiwatashi_etal_2011_TextResults_snapshot.csv) · [Snapshot notes](Hiwatashi_etal_2011_TextResults_snapshot_notes.txt)

Table S1 gives genetic sample sizes for the eight species in the 152-individual cohort. The main paper reports standard L and M opsin genes throughout that cohort and gives the scope of the hybrid-gene finding as the three-site composition. Its subsequent sequencing analysis uses 94 individuals. The species names retain the table spelling and abbreviations. The total row is an arithmetic check.

The reader combines the sex counts from Table S1 with the main-text result. It adds numeric male, female and total counts, the counts carrying both standard genes and detected hybrid genes, and a row type identifying the pooled total. `Source_row` points to the physical CSV row, counting the header as row 1. The definitions file describes the analysis fields. [Reader](Hiwatashi_etal_2011_TextResults.R) · [Analysis CSV](Hiwatashi_etal_2011_TextResults.csv) · [Definitions](reference_tables/Hiwatashi_etal_2011_TextResults_definitions.csv)

The reader uses the item name and encoded filename from the root registry and writes the public TSV under `__Public/comparative-data/`. It accepts a staging registry through `DATASET_REGISTRY`. The extraction and machine visual check were recorded on 2026-10-21. Owner visual review is pending.


Table arithmetic audit: 2 checks; 0 printed mismatches retained. Checks do not alter source cells. Full diagnostics are in the restricted ManyPrimates_20261021 QA directory.
