# Broken, unreadable or "modified" Excel workbooks

Different problems look alike from the outside. Start from what you see:

| What you see | Usually | Section |
|---|---|---|
| Excel: "We found a problem with some content in '<file>'. Do you want us to try to recover as much as we can?" | the file breaks one of Excel's structural rules | [1](#1-excels-recovery-warning) |
| Excel for the web will not open the workbook | the same; on 31 Oct 2026, undeclared namespace prefixes | [1](#1-excels-recovery-warning) |
| R `openxlsx` fails on a workbook that Excel opens | XML in a form that openxlsx 4.2.8 cannot read | [2](#2-r-openxlsx-cannot-read-a-workbook-that-excel-opens) |
| Git lists workbooks as modified that nobody edited | OneDrive or SharePoint rewrote the package metadata | [3](#3-git-lists-workbooks-as-modified-that-nobody-edited) |
| A workbook is 0 bytes, or "not a valid file" | a cloud-only placeholder or an interrupted download | [4](#4-zero-byte-or-unreadable-workbooks-after-a-onedrive-incident) |
| Two copies of an `.xls` differ in bytes but not in values | not yet explained | [5](#5-xls-files-that-differ-in-bytes-but-not-in-values) |
| A workbook stays "syncing", or opens read-only or "locked for editing" | not a broken file: Excel holds it open | [6](#6-not-broken-excel-is-holding-the-file) |

## The two scripts

Both are read-only and need only Python 3. Run them from the repository root.

    python3 _troubleshooting/check_xlsx_structure.py "<workbook>"          one or more workbooks
    python3 _troubleshooting/check_xlsx_structure.py --quiet .             every workbook; problems only
    python3 _troubleshooting/compare_xlsx_content.py "<older>" "<newer>"   two versions of a workbook
    python3 _troubleshooting/compare_xlsx_content.py --git-modified        every workbook Git calls modified

**`check_xlsx_structure.py`** looks inside each `.xlsx`/`.xlsm` for every defect
that has broken a workbook here, and for the other usual causes of Excel's recovery
warning: damaged ZIP data, XML that is not well formed, undeclared namespace
prefixes, links to parts that are missing, parts with no content type, cells out of
column order or repeated, rows out of order, shared-string and cell-format indexes
that point nowhere, and calculation-chain entries for cells without a formula. It
reports each finding as ERROR (Excel is likely to warn or to refuse the file), WARN
or INFO, and exits with status 1 when there is an ERROR. A clean result means none
of these defects is present, not that Excel will open the file: reopening it in
desktop Excel is the final test. It skips binary `.xls` files. Checking a whole
folder reads every workbook in it, so OneDrive first downloads any that are
cloud-only.

**`compare_xlsx_content.py`** answers "did anything real change?": which package
parts differ, whether the sheet names and order match, and then every cell's value
and formula, and the merged cells. Numbers are compared as numbers, and an empty
text cell counts as empty. Use it before restoring, committing or deleting one of
two versions. `--head "<workbook>"` compares a working file with its version at Git
HEAD; `--git-modified` does that for every `.xlsx`/`.xlsm` that Git lists as
modified.

## Before any repair

The rules in [`../__ReadMe_Excel_recovery.md`](../__ReadMe_Excel_recovery.md) apply
to every workbook:

1. Back up the current file first: a timestamped copy, outside the public
   repository. If Excel has already recovered a copy, save it separately with its
   recovery log. Never overwrite the only unrecovered original.
2. Close the workbook in Excel, and make sure no script or second session is
   writing to it.
3. Repair the specific defect found and change nothing else. Do not rebuild the
   workbook with `openpyxl` or LibreOffice to silence a warning; never save a
   workbook loaded with `data_only=True` over the original; never re-serialise
   workbook XML with Python's `xml.etree.ElementTree` (use `lxml`, or targeted text
   edits).
4. Run `check_xlsx_structure.py` on the repaired copy and `compare_xlsx_content.py`
   between the backup and the repaired copy. Check that the original has not
   changed meanwhile, then put the repaired copy in place and reopen it in desktop
   Excel.

Snapshots (`*_snapshot.*`) with a dated human check are frozen
(`_tools/snapshot_freeze.R`): repairing one is a deliberate decision, recorded in
its README.

## 1. Excel's recovery warning

> We found a problem with some content in '<file>'. Do you want us to try to recover
> as much as we can? If you trust the source of this workbook, click Yes.

This is about the file's contents, not a lock or a permissions problem. Different
defects give the same message, so diagnose each time:

    python3 _troubleshooting/check_xlsx_structure.py "<file>.xlsx"

| The check reports (ERROR) | Seen here | Fix |
|---|---|---|
| cells out of column order within a row | `__ReadMe.xlsx`, 25 Oct 2026: a script appended column O after AH in rows 780, 781, 783 and 784 | reorder the existing `<c>` elements of those rows into A, B, ..., Z, AA, ... order; change nothing else |
| namespace prefixes listed as ignorable/required but never declared | `__ReadMe.xlsx`, 31 Oct 2026: a script re-saved `sheet1.xml` and `styles.xml` with ElementTree, which renamed `mc`, `xr`, `x14ac` and `r` to `ns1`–`ns4` and dropped declarations; Excel for the web refused the file | restore the original prefixes and declarations in the damaged parts only, e.g. copied from the last good copy |
| relationships point to drawing or vmlDrawing parts that are not in the file | snapshots and registry-row workbooks written by R openxlsx 4.2.8 (15 found on 1 Dec 2026) | `../_helpers/repair_empty_drawing_rels.R` |
| damaged ZIP member (CRC check fails) | `Frahm_etal_1982/frahm_stephan_1982.xlsx`, found 1 Dec 2026 | replace the file from a good copy (an earlier download, Git history, the source) |
| `calcChain.xml` lists a cell with no formula | — | delete `xl/calcChain.xml` with its entries in `xl/_rels/workbook.xml.rels` and `[Content_Types].xml`; Excel rebuilds it |
| a shared-string or cell-format index that does not exist, a repeated cell, rows out of order, a part with no content type, XML that is not well formed | — | repair that one defect |

`__ReadMe_Excel_recovery.md` gives both registry incidents step by step, with the
checks used then.

## 2. R openxlsx cannot read a workbook that Excel opens

openxlsx 4.2.8 cannot read two forms that Microsoft's services write: a prefixed
main namespace in `xl/workbook.xml` (`<x:workbook>`; INFO in the check) and a
legacy cell note expanded into newer AlternateContent markup. Read such workbooks
through `openxlsx_compatible_copy()` in
[`../_helpers/openxlsx_compat.R`](../_helpers/openxlsx_compat.R): it returns a
normalised temporary copy and never edits the source.

When openxlsx 4.2.8 writes a workbook it also adds links to drawings that do not
exist (section 1) and records the sheet's size as `A1` (INFO in the check: readers
that trust the recorded size, such as openpyxl in read-only mode, see too little).
[`../_helpers/repair_empty_drawing_rels.R`](../_helpers/repair_empty_drawing_rels.R)
removes the links and can set the size.

## 3. Git lists workbooks as modified that nobody edited

OneDrive and SharePoint rewrite package metadata in the workbooks they hold:
`docProps/custom.xml`, `customXml/` parts, and the matching content-type and
relationship entries. Git compares bytes, so the workbook shows as modified
although no cell changed. On 30 Nov 2026 OneDrive rewrote 27 `.xlsx` files
immediately after they had been restored to Git HEAD; every sheet, cell and
formula was unchanged.

    python3 _troubleshooting/compare_xlsx_content.py --git-modified

`SAME CONTENT` means only package parts differ. Then either commit the rewritten
bytes as a metadata-only change (as on 30 Nov 2026), or `git restore` the file,
knowing that OneDrive may rewrite it again. Equal cells do not prove that every
piece of metadata can be discarded: when in doubt, keep both byte versions outside
the repository.

Most workbooks here carry `fullCalcOnLoad` (INFO in the check), which Python's
openpyxl writes by default. Desktop Excel then recalculates on opening and may ask
to save although nothing was edited; saving uploads a new version.

## 4. Zero-byte or unreadable workbooks after a OneDrive incident

After a OneDrive reset a workbook can be left as a 0-byte file, or as a placeholder
that never downloads (29–30 Nov 2026: four `.xls` placeholders and twelve
zero-byte tracked files, restored from verified backups). The check reports both
as ERROR.

The version Git expects is the one whose hash matches: `git hash-object "<path>"`
should print the same as `git rev-parse HEAD:"<path>"`. If it does not, restore
from a backup whose hash matches, or with `git restore "<path>"` when the working
copy holds nothing newer.

## 5. `.xls` files that differ in bytes but not in values

The scripts here do not read binary `.xls` workbooks. Copies of three have differed
in bytes while R `readxl` read the same sheets, dimensions and values:
`Collins_etal_2010/sd01.xls` and `Lewitus_etal_2012_b/evo_1601_sm_suppmats1.xls`
(30 Nov 2026), and a specimen workbook in the restricted repository. The cause has
not been found. Keep both byte versions, compare them with `readxl`, and do not
overwrite one with the other on the strength of the values alone.

## 6. Not broken: Excel is holding the file

A workbook that stays "syncing" in OneDrive, or opens read-only or "locked for
editing", is usually held open by Excel, on this Mac or elsewhere. A lock file
`~$<name>.xlsx` beside the workbook means Excel has it open. Quit Excel (check the
Dock), let OneDrive finish, then reopen.

## History

- **25 Oct 2026** — `__ReadMe.xlsx`: recovery warning; cells out of column order.
  Repaired; see `../__ReadMe_Excel_recovery.md`.
- **26 Oct 2026** — `__ReadMe.xlsx`: shared-string count repair. The pre-repair
  copy (restricted repository, `restricted_checks/Nick_Fran_build_2026-10-25/`)
  says 9,408 shared-string cells where its sheets have 8,686, and links to three
  `customXml` parts that are not in the file.
- **31 Oct 2026** — `__ReadMe.xlsx`: recovery warning, and Excel for the web would
  not open it; undeclared namespace prefixes after an ElementTree rewrite.
  Repaired; see `../__ReadMe_Excel_recovery.md`.
- **29–30 Nov 2026** — OneDrive reset: zero-byte and placeholder workbooks
  restored; 27 `.xlsx` files rewritten by OneDrive, metadata only; two `.xls` with
  unexplained byte differences retained. See
  `../____TODO/archive/onedrive_git_recovery_handoff_2026-11-30.md`.
- **1 Dec 2026** — `check_xlsx_structure.py` and `compare_xlsx_content.py` added.
  Tests: on the saved pre-repair registry copy the check reports the 25 Oct defect
  at exactly rows 780, 781, 783 and 784; on a copy of the current registry re-saved
  with ElementTree it reports the 31 Oct signature (`x14ac xr xr2 xr3` undeclared in
  the sheet, `x14ac x16r2 xr` in the styles); the current `__ReadMe.xlsx` passes.
  First check of all 670 `.xlsx` workbooks in the repository, as stored online that
  day: 16 with an ERROR, 17 with a WARN only, 637 clean.
  - ERROR, damaged embedded image (1): `Frahm_etal_1982/frahm_stephan_1982.xlsx`
    (`xl/media/image30.png`, shown by drawing 29).
  - ERROR, openxlsx drawing links (15): `Bortoff_Strick_1993` (Table1 snapshot),
    `Hevner_WongRiley_1990` (Table1 and Text registry rows), `Jones_etal_2009` (two
    PanTHERIA registry rows), `Jung_etal_2022` (TableS1 and TableS2 registry rows),
    `Karlsen_Pakkenberg_2011` (reported-values snapshot), `Nudo_etal_1995` (TABLE1
    to TABLE5 snapshots), `Pontzer_etal_2014` (TableS1 registry row),
    `Upham_etal_2019` (Completed100 registry row).
  - WARN, links to `customXml` parts that are not in the file (14 snapshots):
    `Karlsen_etal_2014` (Table1, Table2), `McLaughlin_etal_2014` (Table1, Table4),
    `Mink_etal_1981` (TABLE1), `Salvesen_etal_2015` (Table1, Table4),
    `Seymour_etal_2017` (TableS1), `Varnäs_etal_2020` (Table1), `deSousa__2008`
    (Suppl.Table5.2, Table4.1, Table5.1, Table5.6), `deSousa_etal_2009` (Table1).
  - WARN, a content-type entry for a drawing that is not in the file (2):
    `Jacobs_etal_2018` (Table3 and Table5 snapshots).
  - WARN, parts re-saved by a generic XML library (1):
    `Püschel_etal_2026_sources_to_get (updated 2026-11-24).xlsx`.
  - Notes: 405 workbooks carry `fullCalcOnLoad`, 68 record their size as `A1`, 33
    have a shared-string count that disagrees with their sheets, 7 use the
    `<x:workbook>` prefix.
