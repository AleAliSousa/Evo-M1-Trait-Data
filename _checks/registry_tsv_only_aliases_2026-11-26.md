# Resolved TSV-only naming audit — 2026-11-26

All 33 rows previously flagged TSV-only by exact path now have their local CSV
at the registry's exact paper/item path. The check reports zero TSV-only rows.
The 22 additional rows with both filenames mismatched were also corrected.
See `registry_file_balance_2026-11-26.md` and
`registry_name_renames_2026-11-26.csv` for the current count and path history.

Recheck with `bash _tools/check_tsv_only_aliases.sh`.

## Live workbook check, 2026-12-02

Sheet1 now gives 24 items a publication prefix different from their paper
folder. Each registry item number identifies exactly one reader, frozen input
and analysis CSV under the local prefix. Each `Item encoded` identifies the
corresponding public TSV.

| Sheet1 rows | Registry prefix | Paper folder and local item prefix | Items checked | Analysis observations |
| --- | --- | --- | ---: | ---: |
| 1122–1125 | `Sønderby__2021` | `Sønderby_etal_2021` | Supplementary Tables 5–8 (4) | 110, 340, 812, 2,510 |
| 1201–1204 | `Sun__2020` | `Sun_etal_2020` | Case-controls and psychosis × cortical surface area and thickness (4) | 68 each |
| 1231–1246 | `Walton__2022` | `Walton_etal_2022` | Four contrasts × two cortical metrics × with/without global adjustment (16) | 68 each |

All 24 citations use the abbreviation `et al.`. The Sheet1 formula for
`other author(s)` (F) tests for an ampersand or an ellipsis and returns an empty
string for these citations. The publication-name formula (H) concatenates that
empty field between two underscores. The item-name formula (J) propagates the
prefix. The DOI-based item code (K) uses the DOI and item number independently.
Each reader gets its local item name from its script filename and uses the DOI
fallback when the exact registry-name match fails. The Sun and Walton readers
read their item-named CSV snapshots. The four Sønderby readers read the
verified publisher workbook inside the paper’s source archive.

All 24 checked-in local CSVs matched the headers, row order and every cell of
their registered public TSVs. A second check ran each R reader in an isolated
copy with the frozen source and the current registry. All 24 used the fallback
and reproduced both tables, covering 5,132 observations and 143,802 data cells.

The four Sun CSVs match the download SHA-256 values. All 16 Walton CSVs match
their download hashes when the published CRLF line endings are restored in
memory. The four Sønderby readers select sheets `Table 5`, `Table 6`, `Table S7`
and `Table S8` from the archived publisher workbook. All 16 workbook,
worksheet, shared-string and style parts compared byte-for-byte match the
publisher workbook. The working XLSX packages have additional or changed Office
metadata and relationships. The exact publisher workbook is preserved inside
[`publisher_workbook_original.zip`](../Sønderby_etal_2021/reference_tables/publisher_workbook_original.zip)
with SHA-256 `3cc97c9bb25c75ff4f2892fbde9565d48c3f25fa88552ccd1bdfdd52c99c707f`.

At the next owner-managed registry update, teach the author formula to recognize
a terminal `et al.` in the author list and recalculate the names. Confirm that
each row resolves to the existing `_etal_` folder and script, retains its
current DOI-based TSV name, and builds through the registry match.

On 2026-12-02 the four Sønderby item readers were switched to the verified
publisher workbook in the archive. Their READMEs now identify the frozen member,
the loose item-named copies and their analytical outputs. With the loose XLSX
copies absent, clean-session builds reproduced all four local CSVs and all four
registered TSVs byte-for-byte.

## Generated file-list refresh test, 2026-12-02

The live file list contains 1,295 of 1,297 public TSV names. The two
missing entries are `10.1002%2Fcne.24985_TABLE3.tsv` (Sheet1 row 502) and
`PMID%3A3693895_Table2.tsv` (row 1173). Both rows have the correct item
code in K and a cached `notfound` in L.

On a temporary copy, `Rscript --vanilla _tools/file_list.R` stopped before
saving at J/K1201–1204 and J/K1231 because their naming formulas differ
from the expected family. The test workbook remained byte-identical,
including the 24 names above. In a second temporary copy, regenerating
only the filename worksheet passed `_tools/check_readme_integrity.py` and
preserved every other workbook part. Both L cells still held `notfound`.
All 1,300 column-L lookup formulas search A1:A1000. In the regenerated order
the missing files occupy A98 and A1245, so Excel can find only the first
within that range. The live workbook was retained for an owner-reviewed
refresh of the naming formulas, lookup range and cached values together.
