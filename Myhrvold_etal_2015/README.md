# Myhrvold et al. 2015 — Amniote life-history database

Myhrvold, N. P., Baldridge, E., Chan, B., Sivam, D., Freeman, D. L., & Ernest, S. K. M. (2015). An amniote life-history database to perform comparative analyses with birds, mammals, and reptiles. *Ecology* 96(11), 3109. https://doi.org/10.1890/15-0846R.1 (Ecological Archives E096-269)

## Items
Since 3 Dec 2026, three of the database's tables are built as one item per class. As single items their files were 32–73 MiB, over the 25 MiB kept in Git (`AGENTS.md`, "File size and GitHub"). Class is how the paper itself groups the data (its supplementary tables are per class). In the sparse table, birds are split again, into perching birds (Passeriformes) and all other bird orders, because all birds together would still be 33.7 MiB. Each new item holds exactly the single item's rows for its part, in the same order.

| Table | Items | Frozen source | README |
|---|---|---|---|
| values, each with its reference (`Amniote_Database_Aug_2015.csv` + `Amniote_Database_References_Aug_2015.csv`) | `Myhrvold_etal_2015_AmnioteDatabaseAug2015Aves`, `…Mammalia`, `…Reptilia` | the two snapshots below, shared | `Myhrvold_etal_2015_AmnioteDatabaseAug2015.README.md` |
| per-cell references (`Amniote_Database_References_Aug_2015.csv`) | `Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015Aves`, `…Mammalia`, `…Reptilia` | `Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015_snapshot.csv`, shared | `Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015.README.md` |
| literature records (`Amniote_Sparse_Table_Aug_2015.csv`) | `Myhrvold_etal_2015_AmnioteSparseTableAug2015AvesNonPasseriformes`, `…AvesPasseriformes`, `…Mammalia`, `…Reptilia` | `<Item name>_snapshot.csv`: four parts of the published file | `Myhrvold_etal_2015_AmnioteSparseTableAug2015.README.md` |
| record counts and ranges (`Amniote_Range_Count_Aug_2015.csv`) | `Myhrvold_etal_2015_AmnioteRangeCountAug2015.csv` (unchanged; 19.3 MiB) | its snapshot | its README |

The value snapshots are `Myhrvold_etal_2015_AmnioteDatabaseAug2015_snapshot.csv` and `Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015_snapshot.csv` (4.5 and 14.1 MiB). Each class item reads the rows of its class.

Who reads which item:
- `__merging_life_history` and `__merging_supplementary` read the value item for mammals, `Myhrvold_etal_2015_AmnioteDatabaseAug2015Mammalia`.
- `_keys/build_species_taxonomy.py` reads all three value items.
- `_keys/same_data.R` reads the cell-reference parts in `reference_tables/` (unchanged).

## Size of each item
Rows and size of each analysis CSV, counted from the single items' files on 3 Dec 2026. Each public TSV is the same size as its CSV or up to 0.11 MiB smaller.

| Item | Rows | MiB |
|---|--:|--:|
| `Myhrvold_etal_2015_AmnioteDatabaseAug2015Aves` | 54,348 | 14.8 |
| `Myhrvold_etal_2015_AmnioteDatabaseAug2015Mammalia` | 33,662 | 10.6 |
| `Myhrvold_etal_2015_AmnioteDatabaseAug2015Reptilia` | 25,095 | 7.0 |
| `Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015Aves` | 54,348 | 15.2 |
| `Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015Mammalia` | 33,662 | 10.8 |
| `Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015Reptilia` | 25,091 | 7.1 |
| `Myhrvold_etal_2015_AmnioteSparseTableAug2015AvesNonPasseriformes` | 71,358 | 18.1 |
| `Myhrvold_etal_2015_AmnioteSparseTableAug2015AvesPasseriformes` | 61,073 | 15.6 |
| `Myhrvold_etal_2015_AmnioteSparseTableAug2015Mammalia` | 88,227 | 23.7 |
| `Myhrvold_etal_2015_AmnioteSparseTableAug2015Reptilia` | 58,801 | 15.5 |

The largest, the mammal records (23.7 MiB), is close to the limit; each script stops if a file it writes is over 25 MiB.

## Files kept outside Git
`Data_Files/Amniote_Sparse_Table_Aug_2015.csv` (the published download, 32.8 MiB) is kept whole in the OneDrive large-file folder, at `Evo-M1-Trait-Data-large/Evo-M1-Trait-Data/Myhrvold_etal_2015/Data_Files/`. Its note, `Data_Files/Amniote_Sparse_Table_Aug_2015.csv.OUTSIDE_REPO.txt`, gives its size and SHA-256. The four parts in this folder rebuild it byte for byte. `Myhrvold_etal_2015_AmnioteSparseTableAug2015_slices.csv` lists each part's rows, size and SHA-256, and the whole file's.

## Status on 3 Dec 2026: ready to apply on the Mac
The scripts, parts, definitions and registry rows are in place. **R NOT RUN.** From the repo root:
1. `Rscript _tools/__apply_size_rule_Myhrvold_20261203.R` is a dry run. It checks the parts and the registry.
2. `Rscript _tools/__apply_size_rule_Myhrvold_20261203.R --apply` builds the ten items and compares them with the single items' CSVs and TSVs. Only if they hold the same rows does it retire the single items: their scripts, READMEs and definitions go to `archive/`, and their CSVs, TSVs and the whole sparse snapshot are deleted. Last, it moves the whole download to the large-file folder.
3. Then run `Rscript _tools/file_list.R`, the two merges, `python3 _keys/build_species_taxonomy.py` and `python3 _checks/check_file_sizes.py`, and commit.

## Other files
For the reference tables (the cell references in seven parts, the reference keys and the PanTHERIA crosswalks), see "Reference tables" in `Myhrvold_etal_2015_AmnioteDatabaseAug2015.README.md`.
