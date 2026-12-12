# Dunn_Smaers_2018_TableS1

## Snapshot layout audit (2026-11-27)

Compared `Dunn_Smaers_2018_TableS1_snapshot.csv` with `source_files/Data_Sheet_1.pdf` (held in the private source repository: `Dunn_Smaers_2018/source_files/Data_Sheet_1.pdf`) using `pdftotext -layout`. Its 16 columns and 47 species rows follow the printed Table S1 grid and source order, including blank measurement cells and line-wrapped headings. No layout edit was needed. This check is separate from human source verification.

Dunn, J. C., & Smaers, J. B. (2018). Neural correlates of vocal repertoire in primates. Frontiers in neuroscience, 12, 534. https://doi.org/10.3389/fnins.2018.00534

Source: held in the private source repository: Dunn_Smaers_2018/source_files/Data_Sheet_1.pdf. Locus: Data_Sheet_1.pdf p.1. Source table snapshot: `Dunn_Smaers_2018_TableS1_snapshot.csv` and `Dunn_Smaers_2018_TableS1_snapshot_notes.txt`. Caption/footnotes, original table order, labels and empty cells are retained. Extraction and machine visual check: Codex, 2026-10-21; this is not an owner/RA check. Owner visual check remains pending for transcribed sources. 47 snapshot rows; grain: species.

All underlying traits are compiled. Retain brain-volume sources and overlapping vocal/group data; no independent replication implied. Volumes mm3 and body mass g.

Table S1. Raw data on vocal repertoire, group size, body size (g) and brain region volumes (mm3) for all species. MS, population and foraging group sizes are distinct published variables. All brain volumes retained as printed, without unit inference from their magnitude. Source hyphens/newlines in names are normalized only into a separate Species field. These compiled values reuse anatomical and behavioural sources; no claim of independent new brain specimens.

Reader: `Dunn_Smaers_2018_TableS1.R`. Numeric fields are derived explicitly; raw source cells remain available. Source_row links the analysis back to the snapshot. Published contextual information, if needed, is kept separately in reference_tables/Dunn_Smaers_2018_TableS1_context.csv and joined by Source_row. No taxa are inferred from genus-only examples. Source-specific records must not be pooled as independent observations with reused compilations.

Build uses Item name and Item encoded from the registry. During owner registration use DATASET_REGISTRY=ManyPrimates__2022/ManyPrimates_all_items_build_registry.xlsx. Routine registry insertion remains the owner's step. Public TSV is written only under __Public/comparative-data.
