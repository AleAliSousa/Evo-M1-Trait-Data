# Author workbook comparison, 2026-11-28

The newly added `evo_1601_sm_suppmats1.xls` has SHA-256 `74909a5529f848c753299b6a9524d6d80b6b0680006afc7aa95b3e6a3538266b`. The original filename and hash recorded in the existing source manifest differ from the three frozen snapshot file hashes. This is a binary-file difference, not a source-cell difference.

Read with `readxl::excel_sheets()` and `readxl::read_excel(..., col_names=FALSE, col_types='text')` without skipping rows. The newly added workbook and all three frozen XLS snapshots have the same six sheets in the same order: `1`, `2ab`, `3`, `S1`, `S2`, `S3`. Their grids and every populated or blank cell compare equal in each sheet. Sheet dimensions and populated-cell counts are respectively: 41×6 (77), 73×9 (430), 14×14 (140), 14×2 (16), 78×10 (507), and 16×8 (89). Thus the source's spatial cell layout is preserved in all three snapshots, although binary identity to the manifest's earlier author copy remains unproven.

The original workbook is retained separately; the R readers select the relevant sheet and create analysis tables. No snapshot cells were changed in this check.
