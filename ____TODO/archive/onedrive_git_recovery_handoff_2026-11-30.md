# Handoff: OneDrive and Git recovery for Evo-M1-Trait-Data

## Uncommitted-change review (2026-11-30)

After the Kochiyama audit clarification was committed, the working tree held
30 changed spreadsheet binaries and eight untracked files. Exact SHA-256
copies of all 30 changed binaries were confirmed in the existing thumb-drive
working copy or live-difference recovery folders. All 28 `.xlsx` files had
identical parsed worksheet cells and formulas to Git HEAD; their ZIP package
differences were Office/SharePoint document properties and related package
metadata. The two `.xls` files had matching sheets, dimensions and parsed
values in R `readxl`; their binary differences remain unexplained, so both
versions were retained outside Git before the worktree was restored to HEAD.

All eight untracked files were copied to
`<external backup drive>/EvoM1_uncommitted_review_2026-11-30` with an exact
SHA-256 manifest before cleanup. The recovery handoff was sanitized and kept
in Git. The other seven were retired from the active tree: two sync-conflict
duplicates, one unrelated paper PDF, one generated Python bytecode file, an
older Terborgh intermediate table, a vocabulary candidate table superseded
by the reviewed mapping, and a registry alias helper whose second input
report is missing and which has not been run on the current workbook.

After the 30 workbooks were restored to HEAD, OneDrive immediately rewrote
package metadata in 27 `.xlsx` files. A second pass found the same sheets,
dimensions, parsed cells, and formulas as HEAD in all 27. Their changed ZIP
parts were Office document properties, content type/relationship declarations,
and `customXml` payloads. The set stayed stable across six status checks.
Exact copies of these post-restore binaries were saved with SHA-256 manifest at
`<external backup drive>/EvoM1_post_restore_metadata_2026-11-30` before their
metadata-only Git commit. The two `.xls` files did not recur.

The historical notes below describe the state before this review. Retain the
external recovery copies until they are no longer needed.

## Recovery outcome (2026-11-30, after download)

The original OneDrive folder is again the **single on-Mac Evo-M1 working
copy**. OneDrive finished the reported download. A scan found **zero
cloud-only files** among 36,517 `.git/objects` entries and zero cloud-only
files among 12,638 tracked worktree files. Four new zero-byte Git loose objects
were restored atomically from hash-validated copies; only Git's normal empty
`maintenance.lock` remained zero bytes. Direct `git status` now exits 0 with
no stderr. The original repo's local Git config was set to
`core.fsmonitor=false` and `core.filemode=false`; its prior config is saved at
`<local temporary backup>/Evo-M1-Trait-Data-original-git-config-2026-11-30.bak`.

GitHub Desktop was connected to the original OneDrive folder and displayed
**40 changes**: 32 modified tracked files and eight untracked files. The
temporary Documents repository entry was removed from GitHub Desktop with
**Also move this repository to Trash unchecked**. GitHub Desktop then showed
one Evo-M1 repository entry, still with 40 changes. No commit, push, pull,
merge or audit extraction was performed for this recovery.

Before retiring Documents, SHA-256 checks found all 23 modifications in that
copy identical to the corresponding live OneDrive files. A full content scan
of 13,400 shared non-Git files (13.09 GiB read) found exactly the nine known
nonempty project-file differences listed below plus the root `.DS_Store`.
Unicode-normalized path comparison found **no Documents-only project files**:
its 80 unique files were Finder `.DS_Store` metadata. Both repos had the same
HEAD, origin and all 46 Git refs. The nine older versions were confirmed to
match the verified detached thumb archive; the Kochiyama README and figure
ledger changes matched the thumb working copy. The 16 GiB temporary
`<temporary Documents copy>` folder was then deleted. The
thumb backups and small live-difference preservation copies remain.

Immediately after deletion, `df` still reported 24 GiB free. Time Machine
listed several local APFS snapshots, including one taken after the Documents
copy existed; they may temporarily retain deleted blocks. This has **not**
been proved as the sole cause of the unchanged free-space figure. Do not
delete external Time Machine backups or other project copies to force space
recovery. Recheck free space later and investigate local snapshot retention
only if space remains a problem.

## Goal and pre-consolidation state (historical)

The intended final working folder was the original
`<OneDrive project root>`.
The user wanted one project working copy, GitHub Desktop connected to it, and
the figure/item audits resumed. The OneDrive and Documents copies did not merge
automatically. Their contents were compared before the temporary copy was
removed.

The user reported that OneDrive was **downloading 20,192 files** on 2026-11-30.
This is consistent with Git metadata hydration but may include other project
files. It was a progress report, not a completion check. Before the download
finished, 26,736 of 36,516 files under the original repo's `.git/objects`
were cloud-only placeholders; the count fluctuated as OneDrive downloaded and
evicted cached files. A 30-second `git status` on the original repo timed out.
The `.git` folder is hidden in Finder; show hidden files with
Command-Shift-Period. Its path is `<original repo>/.git/objects`.

The temporary fully local working copy was
`<temporary Documents copy>`. GitHub Desktop was linked
to that copy before the recovery. It had been copied from a verified detached
archive, not moved out of OneDrive. Both copies had HEAD
`9d3060405ccfd8e2866fcdca78fbbeaaa1e474f5`. The Documents copy had 23
tracked modifications: 21 pre-existing workbook changes plus the Kochiyama
Figure 3 README and figure audit ledger changes. Those 23 matched the live
OneDrive versions by SHA-256 before the Documents copy was removed.

## Locations and preservation

| Location | Purpose | Status |
| --- | --- | --- |
| `<OneDrive project root>` | Final project working folder | Present; Git and GitHub Desktop working at last check |
| `<temporary Documents copy>` | Temporary local working copy | Removed after content and backup verification |
| `<external backup drive>/OneDrive_detached_archives_2026-11-29/OneDrive-AllenInstitute (29-11-2026 19:18)/Species/Evo-M1-Trait-Data` | Verified detached archive backup | Present at last check |
| `<external backup drive>/EvoM1_audit_working_2026-11-30/Evo-M1-Trait-Data` | Temporary thumb-drive working copy | Present at last check |
| `<external backup drive>/EvoM1_live_differences_2026-11-30` | Preservation copy of live-only differences | Present at last check |
| `<local Documents recovery>/EvoM1_OneDrive_differences_2026-11-30` | Second preservation copy of live-only differences | Present at last check |

The detached Allen archive passed a full `rsync -aHnc` checksum comparison:
76,060 files, zero differences. The Documents working copy passed an
`rsync -aHnc` comparison against its thumb source: 52,890 files listed, zero
differences. The dated detached Allen and Bath folders were removed from the
Mac only after thumb backup verification; their external backups remain.
The manifest is
`<external backup drive>/OneDrive_detached_archives_2026-11-29/OneDrive_detached_backup_manifest_2026-11-30.txt`.
The Bath archive comparison found zero itemized mismatches, with five original
empty symlinks and three source JPEG read/hash exceptions recorded in that
manifest. Do not infer Bath is part of the Evo-M1 Git problem.

## What happened and what was repaired

OneDrive's deletion confirmation had been stuck for 2,006 files. After a
standalone OneDrive reset, dated detached archive folders and new sync roots
appeared. Earlier stale file/folder resurrection was investigated separately.
The active original repo's `.git` object files subsequently became cloud-only,
causing Git/GitHub Desktop failures including `fatal: mmap failed: Operation
timed out` and a GitHub Desktop Locate action that briefly flashed then
disappeared. The original repo's `.git` also had 55 zero-byte loose objects.
Those 55 were restored atomically from the verified backup after validating
each Git object hash.

Four tracked `.xls` placeholders were restored atomically from verified backup
versions matching Git HEAD; targeted Git diffs showed no tracked change:

- `DeCasien_etal_2017/41559_2017_BFs415590170112_MOESM250_ESM.xls`
- `deCastro__2025/FieldMR_SciDataPub.xls`
- `Isler_etal_2008/1-s2.0-S0047248408001577-mmc2.xls`
- `Turner_etal_2016/Turner_etal_2016.xls`

A later comparison with the external Git metadata found 21 additional
live-OneDrive tracked-file differences beyond the 23 known modifications.
Twelve were zero-byte files; their backup versions matched HEAD and were
restored. Nine were **nonempty differing files**. Those nine remain untouched
in the live OneDrive worktree, and their live versions were preserved in both
live-differences recovery folders above. Do not silently replace them with the
backup/HEAD versions. Review content and provenance before deciding which
version belongs in the final working tree:

- `Baker_etal_2025/Baker_etal_2025_SupplementaryData1_snapshot.xlsx`
- `Boddy_etal_2012/jeb_2491_sm_tables1.xlsx`
- `Collins_etal_2010/sd01.xls`
- `Grabowski_etal_2023/Grabowski_SB_Data_File_S1.xlsx`
- `Kay_etal_2026/Kay_etal_2026_DataS1_snapshot.xlsx`
- `Lewitus_etal_2012_b/evo_1601_sm_suppmats1.xls`
- `MacLarnon__1996/MacLarnon__1996_Table1_snapshot.xlsx`
- `Preuss_Coleman_2002/Evo_M1_Trait_Data_Preuss_Coleman_2002.xlsx`
- `Sherwood_etal_2004_I/Sherwood_etal_2004_I_Table4_snapshot.xlsx`

Read-only content follow-up after consolidation: all seven `.xlsx` files have
the same sheet names and the same parsed cell values/formulas in the live and
archived versions. Six differ only in `docProps/custom.xml` when comparing
uncompressed ZIP members. Grabowski has the same worksheet content but adds
`docProps/custom.xml` and several `customXml` package parts plus the matching
relationship/content-type declarations. Both `.xls` files have the same sheet
names, dimensions and values as read by R `readxl`; their binary difference
has not been explained at the OLE metadata/formula level. This shows no
changed scientific cell values at the tested scope, but it does **not**
authorize silently reverting the files or assuming all workbook metadata is
dispensable. Both byte versions remain preserved.

The original `.git/config` had `core.filemode=true` and `core.fsmonitor=true`.
OneDrive changed modes on many files, yielding thousands of false modifications
when `core.filemode` is left on. The old fsmonitor socket may also fail. A
read-only status test using **external fully local Git metadata** and the
original OneDrive worktree completed in about 18 seconds with overrides
`-c core.fsmonitor=false -c core.filemode=false`; it initially showed the 23
known modifications plus the 21 live differences described above. This test
did not itself fix the original `.git` hydration. Both settings were later
changed to `false` in the original repo after OneDrive finished downloading.

## Remaining follow-up

1. Retain the exact workbook and loose-file recovery copies while the figure
   audit resumes. The `.xls` byte differences were not fully attributed at the
   OLE metadata/formula level; their parsed values matched, and the variants
   can be retrieved from the backups if later evidence requires them.
2. Recheck that OneDrive keeps `.git` available and that plain `git status`
   still works after normal sync activity. If OneDrive evicts `.git` again, do
   **not** repeatedly reset OneDrive or bulk-replace/delete `.git`: that could
   trigger another large cloud deletion or resurrection. Reassess external
   local Git metadata with the single OneDrive data worktree; this fallback
   has not been implemented or verified in GitHub Desktop.
3. Recheck local free space. Local Time Machine snapshots may retain the old
   Documents blocks; the external Time Machine backup is separate.

## Resume the actual figure audit

Continue from
`____TODO/figure_snapshot_audit_handoff.md` and
`____TODO/figure_replots_handoff.md`. The figure ledger has 125 rows and 63
numeric replot pairs. Assistant source/snapshot checks and internal diagnostics
are separate from human visual signoff; all 125 human signoffs were pending at
the last audit handoff. The Kochiyama Figure 3 README/ledger clarification was
committed before the uncommitted-change review. Avoid re-running extraction or
merges merely to repair OneDrive/Git.
