# Zilles_etal_2011_TableS1

## Status — documentation completed, NOT FINISHED

Frozen source, R reader and analysis CSV already exist in this folder; this README was added on 2026-10-13 to complete the 4-file convention. It documents the existing files only — no data, script, snapshot, registry row or public TSV was changed. No registry invariant is claimed passed.

## Source → snapshot

Zilles, K., Amunts, K., & Smaers, J. B. (2011). Three brain collections for comparative neuroanatomy and neuroimaging. Annals of the New York Academy of Sciences, 1225(S1), E94–E104. https://doi.org/10.1111/j.1749-6632.2011.05978.x

Locus: **Supporting Information Table S1. Stephan collection** (listed under "Supporting information" at the end of the article; the article body refers to it under "Short catalogs of the collections", p. E95). Catalogue of the Stephan collection: serially sectioned brains of insectivores, scandentia, bats, primates and miscellaneous mammals (paper text: brains collected and processed c. 1950–1980 by Heinz Stephan and others).

Source format is a digital-native journal supplement workbook, `nyas_5978_sm_table1.xls` (legible; machine-readable cell values, no OCR involved). Legibility is source-format metadata, not a measurement-confidence score. The article PDF `Zilles-2011-Three brain collecti.pdf` is held in the private source repository: `Zilles_etal_2011/Zilles-2011-Three brain collecti.pdf` for context only; the table itself is not printed in the article.

`Zilles_etal_2011_TableS1_snapshot.xlsx` (sheet `TableS1`) is a cell-grid copy of the publisher XLS supplement, rebuilt by `Zilles_etal_2011_TableS1_snapshot.py`. It keeps the source title, header, internal blank rows, cell coordinates and line breaks. The untouched publisher `.xls` remains alongside the snapshot. Independent human source comparison is still separate.

## Snapshot → data readable

Run `Zilles_etal_2011_TableS1.R` in a clean R session. It reads the existing snapshot (it never rebuilds it), names the 9 columns, squishes whitespace (so multi-line cells become single space-separated strings), drops blank rows; taxonomic heading rows (Insectivora, Scandentia, Chiroptera, Primates, Miscellaneous species) are carried down into `collection_group`; keeps rows with a catalogue number, adds `source_row`, and writes `Zilles_etal_2011_TableS1.csv` (1363 records). It then looks up `Item encoded` by exact `Item name` in `__ReadMe.xlsx` Sheet1 and writes the public TSV to `__Public/comparative-data/`, stopping if no registry code exists.

Units: Body weight g and fresh brain weight mg as printed (mg is already the project brain unit); section thickness µm; values kept as printed text, no conversion.

Observation level: **one row per catalogued specimen** (an individual brain/section series), not species means. Pool to species before any species-level use.

Data role: **primary** (specimen catalogue of the authors' own collection). [TO CHECK: registry `Data role` not verified; see the overlap note below.] The table is a collection catalogue (specimen metadata with body and fresh brain weights), not a measurement table of brain structures.

## Known limitations

- Two multi-line continuation rows of the snapshot that carry no catalogue number are removed by the build's `!is.na(catalogue_number)` filter. [TO CHECK: whether these hold extra section series that should be attached to the preceding specimen.]
- Body weight is blank for 104 records and fresh brain weight for 99.
- Stephan-collection body and brain weights may coincide with values already published in earlier Stephan-group papers built elsewhere in this repo. [TO CHECK: cross-publication value match before any merge, to avoid double counting.]
- Multi-value cells (several stainings / distances per specimen) are collapsed into one space-separated string; the pairing between stainings and distances is positional only.

## QA and online database

No public comparison folder exists, and no independent 0-mismatch audit is claimed. [TO CHECK: whether the committed CSV was produced by an R run of `Zilles_etal_2011_TableS1.R`; no execution log is held in the folder.] Definitions: `reference_tables/Zilles_etal_2011_TableS1_definitions.csv` (added 2026-10-13 alongside this README). Expected analysis rows: **1363**.

Pending: owner registry check; clean R audit → dry run → build → validate; human visual curation of the snapshot; collection-scoped species mapping; resolution of the [TO CHECK] items above before any merge.

<!-- errata:begin -->
## Errata

Generated from `reference_tables/Zilles_etal_2011_errata.csv` by `_tools/dataset_builder/render_errata.R` -- edit the CSV, not this block. See `_tools/dataset_builder/ERRATA_CONVENTION.md`.

| id | variable | where printed | printed | repo value before | issue | proposed | status | evidence | note |
|---|---|---|---|---|---|---|---|---|---|
| Zilles_etal_2011-E002 | brain_weight_fresh_mg | Supplementary Table 1 (nyas_5978_sm_table1.xls), Ateles geoffroyi, body_weight_g = 7400 | 1064 | 1064 | publication_ambiguity | exclude from adult species pooling (specimen age not stated; value incompatible with an adult brain) | proposed | Same-table species median 1.06 (only S1 specimen); other teams 80.9-117 g g; this specimen is 1.00x that. Table S1 gives sex and catalogue number but no age or developmental stage. | CSV keeps the printed value. Correction layer: _SOURCE_DISPOSITION/__metadata_curation_brain_mass_value_flags_step30.csv skips the row (non_adult_or_unit_slip_specimen). Ateles geoffroyi 1064 mg with a 7400 g body is most likely 106.4 g printed in the wrong unit. |
| Zilles_etal_2011-E003 | brain_weight_fresh_mg | Supplementary Table 1 (nyas_5978_sm_table1.xls), Lagothrix lagothricha, body_weight_g = 4190 | 1023 | 1023 | publication_ambiguity | exclude from adult species pooling (specimen age not stated; value incompatible with an adult brain) | proposed | Same-table species median 91.3 (3 S1 specimens) g; this specimen is 0.01x that. Table S1 gives sex and catalogue number but no age or developmental stage. | CSV keeps the printed value. Correction layer: _SOURCE_DISPOSITION/__metadata_curation_brain_mass_value_flags_step30.csv skips the row (non_adult_or_unit_slip_specimen). Ateles geoffroyi 1064 mg with a 7400 g body is most likely 106.4 g printed in the wrong unit. |
| Zilles_etal_2011-E004 | brain_weight_fresh_mg | Supplementary Table 1 (nyas_5978_sm_table1.xls), Tarsius bancanus, body_weight_g = (blank; catalogue 1963/13) | 38 | 38 | publication_ambiguity | exclude from adult species pooling (specimen age not stated; value incompatible with an adult brain) | proposed | Same-table species median 2.13 (4 S1 specimens) g; this specimen is 0.02x that. Table S1 gives sex and catalogue number but no age or developmental stage. | CSV keeps the printed value. Correction layer: _SOURCE_DISPOSITION/__metadata_curation_brain_mass_value_flags_step30.csv skips the row (non_adult_or_unit_slip_specimen). Ateles geoffroyi 1064 mg with a 7400 g body is most likely 106.4 g printed in the wrong unit. |
| Zilles_etal_2011-E005 | brain_weight_fresh_mg | Supplementary Table 1 (nyas_5978_sm_table1.xls), Setifer setosus, body_weight_g = 24.7 | 50 | 50 | publication_ambiguity | exclude from adult species pooling (specimen age not stated; value incompatible with an adult brain) | proposed | Same-table species median 1.43 (9 S1 specimens) g; this specimen is 0.03x that. Table S1 gives sex and catalogue number but no age or developmental stage. | CSV keeps the printed value. Correction layer: _SOURCE_DISPOSITION/__metadata_curation_brain_mass_value_flags_step30.csv skips the row (non_adult_or_unit_slip_specimen). Ateles geoffroyi 1064 mg with a 7400 g body is most likely 106.4 g printed in the wrong unit. |
| Zilles_etal_2011-E006 | brain_weight_fresh_mg | Supplementary Table 1 (nyas_5978_sm_table1.xls), Tupaia glis, body_weight_g = 1.14 | 1140 | 1140 | publication_ambiguity | exclude from adult species pooling (specimen age not stated; value incompatible with an adult brain) | proposed | Same-table species median 3.32 (113 S1 specimens) g; this specimen is 0.34x that. Table S1 gives sex and catalogue number but no age or developmental stage. | CSV keeps the printed value. Correction layer: _SOURCE_DISPOSITION/__metadata_curation_brain_mass_value_flags_step30.csv skips the row (non_adult_or_unit_slip_specimen). Ateles geoffroyi 1064 mg with a 7400 g body is most likely 106.4 g printed in the wrong unit. |
| Zilles_etal_2011-E007 | brain_weight_fresh_mg | Supplementary Table 1 (nyas_5978_sm_table1.xls), Callithrix jacchus, body_weight_g = (blank; catalogue 2909) | 2340 | 2340 | publication_ambiguity | exclude from adult species pooling (specimen age not stated; value incompatible with an adult brain) | proposed | Same-table species median 7.51 (9 S1 specimens) g; this specimen is 0.31x that. Table S1 gives sex and catalogue number but no age or developmental stage. | CSV keeps the printed value. Correction layer: _SOURCE_DISPOSITION/__metadata_curation_brain_mass_value_flags_step30.csv skips the row (non_adult_or_unit_slip_specimen). Ateles geoffroyi 1064 mg with a 7400 g body is most likely 106.4 g printed in the wrong unit. |

6 recorded, 6 open (proposed), 0 confirmed, 0 withdrawn.
<!-- errata:end -->


## Snapshot layout recheck (2026-11-27)

Compared the XLS cell grid with the rebuilt XLSX snapshot, including blank rows and heading tiers. Non-numeric text matches at the same coordinates; floating-point representation differences are below 1e-10. Command from the repository root: `python3 Zilles_etal_2011/Zilles_etal_2011_TableS1_snapshot.py`, then `Rscript Zilles_etal_2011/Zilles_etal_2011_TableS1.R`. The rebuilt analysis CSV matches the prior version cell for cell. This is not independent human signoff.
