# Myhrvold et al. 2015 — Amniote_Database_References_Aug_2015.csv (three class items)

## Source
Myhrvold, N. P., Baldridge, E., Chan, B., Sivam, D., Freeman, D. L., & Ernest, S. K. M. (2015).
An amniote life-history database to perform comparative analyses with birds, mammals, and
reptiles. *Ecology*, 96(11), 3109. https://doi.org/10.1890/15-0846R.1 (Ecological Archives E096-269)

## Split by class (3 Dec 2026)
As one item (`Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015.csv`), this table wrote a 33.1 MiB CSV and TSV, over the 25 MiB kept in Git (`AGENTS.md`, "File size and GitHub"). It is now three items, one per class. Each has its own identical script, CSV, TSV and definitions:

| Item | Rows | CSV |
|---|--:|--:|
| `Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015Aves` | 54,348 | 15.2 MiB |
| `Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015Mammalia` | 33,662 | 10.8 MiB |
| `Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015Reptilia` | 25,091 | 7.1 MiB |

- **Same rows.** The build and the writer are unchanged; each script keeps the rows of its class, in the same order, with the same `row_id`. Together the three items are the single item's 113,101 rows, line for line. `_tools/__apply_size_rule_Myhrvold_20261203.R` checks this before it retires the single item.
- **Names.** The new names drop the `.csv` the single item's name carried (the naming flag below is therefore resolved). Each item's TSV is `__Public/comparative-data/10.1890%2F15-0846r.1_AmnioteDatabaseReferencesAug2015<Class>.tsv`.
- **Frozen source.** The class items share the one snapshot, which is unchanged.
- **Retired.** The single item's script, README and definitions move to `archive/`, and its CSV and TSV are deleted. The counts and checks below are for all classes together.

## What this item is
**The per-cell source-tracking layer of the Amniote database.** It has exactly the shape, column
list and row order of `Amniote_Database_Aug_2015.csv`; where that file holds a value, this one
holds the citation string naming the study (or studies, or derivation) behind it. Myhrvold et al.
2015 is a compilation, and this table is what makes it traceable.

- 21,322 species rows × 29 trait columns in the published wide file
- **113,101 rows** in the long analysis table (one row per species × trait with a recorded reference)

## Frozen source — digital-native, bytes untouched
`Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015_snapshot.csv` was **already present** in this
folder (it is an input to the value item's build). It was checked this pass rather than
re-created: md5 `58ce0c047162154dd752cfdd16c1dd26`, **byte-identical** to
`Data_Files/Amniote_Database_References_Aug_2015.csv`. Reused as-is; nothing re-saved or converted.

## Build
`Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015<Class>.R` since 3 Dec 2026; before that `Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015.csv.R` (R, matching the repo house dialect
and the three other `.R` scripts in this folder). It reads only its own snapshot. The
**alignment this item exists to provide** (the References file and the value file share a column list and are
row-for-row, taxon-for-taxon identical in the seven taxonomy columns) is a cross-item check against the sibling
Database snapshot, so it lives in `internal_checks/Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015.csv_internal_check.R`
(build HOWTO 7b; read-only), result in `internal_checks/Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015.csv_internal_check.csv`.
Actual R run (temp copy, 2026-11-12): **3 pass, 0 mismatch** (same columns, 21,322 rows each, 0 differing taxonomy cells of
21,322 x 7). A misalignment is now a warning and a `mismatch` row there; it no longer stops the build.
`row_id` is carried so any reference row can be matched back to its value cell exactly.

## Printed citation forms
The cells are not bare keys — the compilers encoded how a value was derived. `cell_form`
classifies each string; counts across the 113,101 rows:

| `cell_form` | printed shape | rows |
|---|---|---|
| `single` | `Key` | 50,604 |
| `mean_of_two` | `mean of A and B` | 26,684 |
| `median_select` | `K from median of N(pool)` | 25,657 |
| `mean_of_median_select` | `mean of A & B from median of N(pool)` | 10,156 |

## Source tracking — how to reach the primary study
`reference` keeps the printed string verbatim. The full chain is recorded in the `reference` Note
of `reference_tables/Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015.csv_definitions.csv` and runs:

1. value in `Amniote_Database_Aug_2015.csv` at (taxonomy, trait);
2. this item's matching cell → the printed citation string (alignment checked in `internal_checks/`);
3. `Myhrvold_etal_2015_cell_references.R` parses that string with the documented grammar into
   `reference_tables/Myhrvold_etal_2015_cell_references_part001` … `_part007.csv` —
   **322,572 rows**, one per (cell × contributing reference), **0 parse failures** — carrying
   `ref_key` as printed, `ref_key_norm` (the `BC <class> - ` prefix stripped), `cell_form` and
   `derivation_role`;
4. join `ref_key_norm` to `reference_tables/Myhrvold_etal_2015_references.csv` (1,003 distinct
   keys) for `full_citation`, matched against
   `Supplemental_Materials/Supplemental_Table_1_Database_Literature_Cited.pdf`.

**Resolution rate, verified this pass:** 924 of 1,003 keys resolve `matched_unique`; 62
`no_entry_found`, 8 `no_year_in_key`, 9 ambiguous (2–3 candidates, listed in
`Myhrvold_etal_2015_references_citation_candidates.csv`). So a value's key is recoverable in
essentially every case, and a full Chicago-style citation in 92.1% of keys.

For the individual records behind a compiled value, use the sibling items
`Myhrvold_etal_2015_AmnioteSparseTableAug2015<Part>` (see `Myhrvold_etal_2015_AmnioteSparseTableAug2015.README.md`).

## Registry naming note (resolved 3 Dec 2026: the class items' names have no `.csv`)
The registry `Item name` of the single item carried the source file's `.csv` extension, so the analysis CSV is
`…AmnioteDatabaseReferencesAug2015.csv.csv` and the public TSV
`…AmnioteDatabaseReferencesAug2015.csv.tsv` — as for `Jones_etal_2009_PanTHERIA1-0WR05Aug2008.txt`.
The sibling `Myhrvold_etal_2015_AmnioteDatabaseAug2015` is registered without the extension; the
registry is the authority and was followed, but the inconsistency is flagged for the owner.

## Files
- `Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015_snapshot.csv`: frozen source, shared by the three class items (byte copy, re-verified)
- `Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015<Class>.R`: build script, one per class (Aves, Mammalia, Reptilia)
- `Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015<Class>.csv`: analysis CSV, 14 columns
- `reference_tables/Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015<Class>_definitions.csv`
- `__Public/comparative-data/10.1890%2F15-0846r.1_AmnioteDatabaseReferencesAug2015<Class>.tsv`
- `internal_checks/Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015.csv_internal_check.R`: alignment of the two snapshots (unchanged; it checks the shared snapshot)
- retired single item (after `_tools/__apply_size_rule_Myhrvold_20261203.R --apply`): its script, this README's old version and its definitions are in `archive/`
