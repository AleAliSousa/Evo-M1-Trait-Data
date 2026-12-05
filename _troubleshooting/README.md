# `_troubleshooting/` — problems with the tools around the data

Filed here: problems with OneDrive, Excel workbooks, Git and the Mac that get in
the way of the data work, and how each one was fixed. Problems with the *data*
(a wrong value, a missing species, a figure to re-extract) belong in the paper or
merge folder, or in `____TODO/`.

Each problem gets one note, written so that the next person (or assistant) can go
straight from the symptom to the fix:

1. **What you see** — the exact message or symptom, quoted.
2. **Why it happens** — the cause, and how sure we are of it.
3. **Check** — a read-only way to confirm it.
4. **Fix** — step by step, starting with a backup.
5. **Don't** — the tempting fixes that make things worse.
6. **History** — dated occurrences, oldest first, with counts and outcomes.

Scripts for a problem sit beside its note.

## Rules for this folder

- **Run by hand, never in the sweep.** Keep scripts here in Python or shell.
  `_run_all_scripts_v2.R` runs every `.R` file in the repository that does not
  match its `SKIP_PATTERNS`, so an R script added here would run on every sweep:
  add `"^_troubleshooting/"` to `SKIP_PATTERNS` first. (`_run_all_scripts_v3.py`
  runs only its allow-listed Python checks.) Nothing here is `source()`d by a build.
- **Checks only look.** `check_*` and `compare_*` scripts never change a file in the
  repository. A script that deletes or changes files says so at the top, lists what
  it will do, and waits for you to type `y`.
- **This repository is public** (`_REPO_BOUNDARY.md`). Write device names, user
  names, personal paths and backup locations as placeholders — `<device>`,
  `<OneDrive project root>`, `<external backup drive>` — as the 30 Nov 2026 handoff
  does. Damaged copies, logs with real paths and other evidence go to the restricted
  repository, under `restricted_checks/`.

## Filed problems

| Problem | Note | Scripts | Last seen |
|---|---|---|---|
| OneDrive conflict copies, `<name>-<device>.<ext>`, beside the original | [onedrive_conflict_copies.md](onedrive_conflict_copies.md) | `remove_onedrive_conflict_copies.sh` | 1 Dec 2026 |
| OneDrive asks "Remove files from all locations?" | [onedrive_mass_delete_prompt.md](onedrive_mass_delete_prompt.md) | — | 1 Dec 2026 |
| Excel's recovery warning, workbooks R cannot read, workbooks Git calls modified | [broken_xlsx_files.md](broken_xlsx_files.md) | `check_xlsx_structure.py`, `compare_xlsx_content.py` | 1 Dec 2026 |
| `__ReadMe.xlsx` column L says `notfound` although the TSV exists | [registry_public_tsv_notfound.md](registry_public_tsv_notfound.md) | `check_public_tsv_matches.py` | 4 Dec 2026 |
| Pasted registry rows show `‚Äì` or `¬±` instead of `–` or `±`; snapshot dates become numbers | [registry_rows_csv_garbled_characters.md](registry_rows_csv_garbled_characters.md) | `check_registry_text_encoding.py` | 4 Dec 2026 |

## Related records elsewhere

These stay where they are; this table points to them.

| Record | Covers |
|---|---|
| [`../__ReadMe_Excel_recovery.md`](../__ReadMe_Excel_recovery.md) | The `__ReadMe.xlsx` recovery warnings of 25 and 31 Oct 2026, step by step. Kept beside the registry on purpose, so that a search for "ReadMe" finds it. |
| [`../____TODO/archive/onedrive_git_recovery_handoff_2026-11-30.md`](../____TODO/archive/onedrive_git_recovery_handoff_2026-11-30.md) | The 29–30 Nov 2026 OneDrive reset: cloud-only and zero-byte `.git` objects, `core.filemode` and `core.fsmonitor`, workbook metadata rewrites, where the backups are. |
| [`../____TODO/onedrive_resurrection_audit_2026-11-29.md`](../____TODO/onedrive_resurrection_audit_2026-11-29.md) | Deleted files that OneDrive brought back on 29 Nov 2026, with the loose-file ledger. |
| [`../_helpers/openxlsx_compat.R`](../_helpers/openxlsx_compat.R), [`../_helpers/repair_empty_drawing_rels.R`](../_helpers/repair_empty_drawing_rels.R) | Workbook fixes that builds `source()`. |

## Filing a new problem

Name the note after the problem, not the date: lowercase with underscores, for
example `git_mmap_timeout.md`. When a filed problem comes back, add a dated line to
its History instead of starting a new note. Add a row to "Filed problems".

```markdown
# <The problem in a few words>

## What you see
> The exact message, or the symptom in one sentence.

## Why it happens
The cause, and how certain it is (confirmed / likely / unknown).

## Check (read-only)

## Fix
1. Back up first: a timestamped copy, outside the public repository.
2. ...

## Don't

## History
- **YYYY-MM-DD** — what happened, counts, what was done, outcome.
  Evidence: `restricted_checks/<folder>/` in the restricted repository.
```
