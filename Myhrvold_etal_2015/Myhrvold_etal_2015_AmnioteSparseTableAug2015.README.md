# Myhrvold et al. 2015 — Amniote_Sparse_Table_Aug_2015.csv (four items)

## Source
Myhrvold, N. P., Baldridge, E., Chan, B., Sivam, D., Freeman, D. L., & Ernest, S. K. M. (2015).
An amniote life-history database to perform comparative analyses with birds, mammals, and
reptiles. *Ecology*, 96(11), 3109. https://doi.org/10.1890/15-0846R.1 (Ecological Archives E096-269)

## Split into four items (3 Dec 2026)
As one item (`Myhrvold_etal_2015_AmnioteSparseTableAug2015.csv`), this table wrote a 72.9 MiB CSV and TSV, and its frozen source and the download in `Data_Files/` were 32.8 MiB each. All were over the 25 MiB kept in Git (`AGENTS.md`, "File size and GitHub"). It is now four items: one per class, with birds split again, because all birds together would still be 33.7 MiB. Perching birds (Passeriformes, more than half of all bird species) are one item, and all other bird orders are another.

| Item | Records in its snapshot | Rows | CSV |
|---|--:|--:|--:|
| `Myhrvold_etal_2015_AmnioteSparseTableAug2015AvesNonPasseriformes` | 31,517 | 71,358 | 18.1 MiB |
| `Myhrvold_etal_2015_AmnioteSparseTableAug2015AvesPasseriformes` | 28,153 | 61,073 | 15.6 MiB |
| `Myhrvold_etal_2015_AmnioteSparseTableAug2015Mammalia` | 38,454 | 88,227 | 23.7 MiB |
| `Myhrvold_etal_2015_AmnioteSparseTableAug2015Reptilia` | 41,703 | 58,801 | 15.5 MiB |

- **Frozen sources.** Each item's frozen source is `<Item name>_snapshot.csv`: the published file's header line plus that item's records, cut byte for byte (CRLF kept).
  - `Myhrvold_etal_2015_AmnioteSparseTableAug2015_slices.csv` gives each part's rows in the published file, its size and its SHA-256. It also gives the whole file's SHA-256 (md5 `03253b795e400f629b823e730cd7f75a`, as before).
  - The header plus the parts' records in row order rebuild the published file exactly. This was checked when the parts were cut, and the apply tool checks it again.
  - The whole download is kept in the OneDrive large-file folder, at `Evo-M1-Trait-Data-large/Evo-M1-Trait-Data/Myhrvold_etal_2015/Data_Files/Amniote_Sparse_Table_Aug_2015.csv`, with a note in `Data_Files/`.
  - The single item's snapshot (another copy of the same file) is deleted.
- **Same rows.** The build and the writer are unchanged. `row_id` is still the row in the whole published file, taken from the slice map. Together the four items are the single item's 279,459 rows, line for line. `_tools/__apply_size_rule_Myhrvold_20261203.R` checks this before it retires the single item.
- **Names.** The new names drop the `.csv` the single item's name carried (the naming note below is resolved). Each item's TSV is `__Public/comparative-data/10.1890%2F15-0846r.1_AmnioteSparseTableAug2015<Part>.tsv`.
- **Other readers.** `Myhrvold_etal_2015_references.R` counts records per reference key from the four parts. The counts are unchanged.
- **Retired.** The single item's script, README and definitions move to `archive/`, and its CSV and TSV are deleted. The counts below are for the whole table.

## What this item is
**The underlying literature records.** Where `Amniote_Database_Aug_2015.csv` publishes one
compiled value per species × trait, this file publishes the individual records those values were
selected or averaged from — one published row per record, with the `dataset` column naming the
study it came from. It is the shortest path in the whole database from a trait value to the study
it was measured in.

- 139,827 published record rows × 28 trait columns + `dataset`
- **279,459 rows** in the long analysis table (one row per record × trait carrying a value)
- 21,322 binomials; 1,028 distinct source strings; 20 records with no source string

## Frozen source — digital-native, bytes untouched (until 3 Dec 2026; now four parts, see above)
`Myhrvold_etal_2015_AmnioteSparseTableAug2015_snapshot.csv` was a copy-rename of
`Data_Files/Amniote_Sparse_Table_Aug_2015.csv` with the bytes unchanged — not opened, not
re-saved, not converted. Verified: md5 `03253b795e400f629b823e730cd7f75a` on both.

## Build
`Myhrvold_etal_2015_AmnioteSparseTableAug2015<Part>.R` since 3 Dec 2026; before that `Myhrvold_etal_2015_AmnioteSparseTableAug2015.csv.R` (R, matching the repo house dialect and the
three other `.R` scripts in this folder). It pivots the 28 trait columns to long, drops the −999
missing sentinel, attaches units from the paper's own
`Supplemental_Table_9_Dataset_Field_Information.csv`, and carries `row_id` so any record traces
back to its line in the frozen source. The build stops if any retained value is non-numeric.

One naming difference from the database: this file writes `litters_or_clutches_n_or_y` where the
database writes `litters_or_clutches_per_y`; the build declares that single alias and asserts
every other trait maps 1:1 onto a Supplemental Table 9 field. The database trait `longevity_y`
has no column here.

## Source tracking — resolution rate, verified this pass
`reference` is the published `dataset` string. Strip the leading `BC <class> - ` prefix
(`BC Birds` / `BC mammals` / `BC Reptiles`) and join on `ref_key_norm` in
`reference_tables/Myhrvold_etal_2015_references.csv`:

| | keys | records | % of records |
|---|---|---|---|
| resolve to a reference-key row | 1,026 of 1,028 | 273,937 | **98.0%** |
| …and carry a full citation from Supplemental Table 1 | 947 | 238,567 | **85.4%** |

The two strings that do not resolve are `BC Reptiles -` (the compilers' blank record — an empty
key) and `Greer, A.E, 1997`. The remaining gap between the two rows of the table is keys that
exist but have no entry found in
`Supplemental_Materials/Supplemental_Table_1_Database_Literature_Cited.pdf`.

This join is recorded in the `reference` Note of
`reference_tables/Myhrvold_etal_2015_AmnioteSparseTableAug2015.csv_definitions.csv`.

## Data role
`data_role = secondary` throughout — Myhrvold et al. 2015 compiled every one of these records from
another study. The `reference` column names that study.

## Species
No species resolution is performed — the printed binomials are the paper's own accepted names;
name transformations and synonyms are published in `Supplemental_Materials/Supplemental_Table_3` …
`_8`. This matches the established pattern for this paper's already-built value item.

## Registry naming note (resolved 3 Dec 2026: the four items' names have no `.csv`)
The registry `Item name` of the single item carried the source file's `.csv` extension, so the analysis CSV is
`…AmnioteSparseTableAug2015.csv.csv` and the public TSV `…AmnioteSparseTableAug2015.csv.tsv` — as
for `Jones_etal_2009_PanTHERIA1-0WR05Aug2008.txt`. The sibling
`Myhrvold_etal_2015_AmnioteDatabaseAug2015` is registered without the extension; the registry is
the authority and was followed, but the inconsistency is flagged for the owner.

## Files
- `Myhrvold_etal_2015_AmnioteSparseTableAug2015<Part>_snapshot.csv`: frozen source, one part of the published file each
- `Myhrvold_etal_2015_AmnioteSparseTableAug2015_slices.csv`: slice map (rows, bytes, SHA-256 of each part and of the whole file)
- `Myhrvold_etal_2015_AmnioteSparseTableAug2015<Part>.R`: build script, one per part (AvesNonPasseriformes, AvesPasseriformes, Mammalia, Reptilia)
- `Myhrvold_etal_2015_AmnioteSparseTableAug2015<Part>.csv`: analysis CSV, 15 columns
- `reference_tables/Myhrvold_etal_2015_AmnioteSparseTableAug2015<Part>_definitions.csv`
- `__Public/comparative-data/10.1890%2F15-0846r.1_AmnioteSparseTableAug2015<Part>.tsv`
- `Data_Files/Amniote_Sparse_Table_Aug_2015.csv.OUTSIDE_REPO.txt`: where the whole download is kept, with its size and SHA-256 (after the apply tool has run)
- retired single item (after `_tools/__apply_size_rule_Myhrvold_20261203.R --apply`): its script, this README's old version and its definitions are in `archive/`
