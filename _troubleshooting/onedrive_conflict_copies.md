# OneDrive conflict copies: `<name>-<device>.<ext>`

## What you see

A second file beside the original, with the computer's name added before the
extension:

    Ruf_Geiser_2015_Table1.README.md
    Ruf_Geiser_2015_Table1.ReadMe-<device>.md

Inside `.git` they look like `HEAD-<device>`. They show up in `git status` as
untracked files. On this project's Mac the device part is a 10-character name;
copy it from any one copy's name.

## Why it happens

OneDrive makes one when it cannot reconcile the Mac's copy of a file with the
online copy, and keeps both. Microsoft's support note
[Duplicate files in OneDrive](https://support.microsoft.com/en-us/onedrive/duplicate-files-in-onedrive)
ties copies named this way to stale sign-in credentials; its fix for a Mac is to
delete "OneDrive Cached Credential" in Keychain Access and restart OneDrive.

Here they have appeared:

- **in bulk, after OneDrive was reset** (29 Nov 2026: 313 copies within twelve
  minutes, almost all byte-identical to their originals);
- **one at a time** (23 Nov 2026, below), typically when the Mac's and the online
  version of a file diverge, for example when it is changed again before OneDrive
  has finished uploading the last change. The cause of single copies here was not
  recorded.

Both copies sync, so a copy made on one Mac appears everywhere the folder is synced,
for everyone who shares it.

## Check (read-only)

From the repository root, run the clean-up script and answer anything but `y`
when it asks; it then deletes nothing:

    bash _troubleshooting/remove_onedrive_conflict_copies.sh -<device>

It sorts every copy into one of four groups:

| Shown as | Meaning |
|---|---|
| `IDENTICAL` | byte-for-byte the same as the original beside it; safe to delete |
| `KEEP (differs from original)` | compare it before deciding (Fix, step 3) |
| `KEEP (no original next to it)` | the original was moved, renamed or deleted; the copy may be the only version left |
| `KEEP (could not be read)` | usually a file OneDrive could not download at that moment; try again later |

The same list is saved to your Desktop as `conflict_copies-<device>_<date-time>.txt`.
To check a folder outside this repository, give it as a second argument:
`... -<device> "<OneDrive project root>"`.

## Fix

1. Wait until OneDrive is up to date (no "Syncing" or "Processing changes" in its
   menu-bar icon) and quit Excel.
2. Run the script and type `y`. It deletes only the `IDENTICAL` copies, and
   re-checks each one just before deleting it.
3. Compare each `KEEP (differs from original)` copy with its original:
   - text files: `diff -u "<original>" "<copy>"`;
   - workbooks: `python3 _troubleshooting/compare_xlsx_content.py "<original>" "<copy>"`;
   - Git's own logs (`.git/logs/.../HEAD-<device>`): these are older, shorter
     versions of an append-only log. Git ignores them; delete them once
     `git status` works.

   If the copy holds anything the original lacks, add that to the original; then
   delete the copy by hand.
4. For each `KEEP (no original next to it)` copy, find out where the original went
   (Git history, the OneDrive or SharePoint recycle bin) before deleting anything.
   If the copy is the only version left, rename it back to the original name.

Deletions sync: the files disappear online too, for everyone who shares the
folder. They stay in the OneDrive or SharePoint recycle bin for 93 days.

## Don't

- Don't delete by pattern (`rm *-<device>*`): some copies differ from their
  originals, and some have no original left.
- Don't reset or relink OneDrive to make them go away. A reset produced most of
  them, and can also bring a mass-delete prompt
  ([onedrive_mass_delete_prompt.md](onedrive_mass_delete_prompt.md)) or bring back
  deleted files (`../____TODO/onedrive_resurrection_audit_2026-11-29.md`).
- Don't commit them.

## History

- **23 Nov 2026** — `Ruf_Geiser_2015/Ruf_Geiser_2015_Table1.ReadMe-<device>.md`
  created in this repository. Compared on 1 Dec: it is an earlier version of
  `Ruf_Geiser_2015_Table1.README.md` (5,249 against 5,585 bytes). It lacks the
  "Source layout audit (2026-11-28)" section. Its one line not in the original is
  the file-table row naming the README itself: the copy says `.README.md`, the
  original still says `.ReadMe.md` although the file is now called `.README.md`.
  Correct that row in the original, then delete the copy.
- **29 Nov 2026, 21:33–21:45 PST** — on the evening of the OneDrive reset, OneDrive
  made 313 copies across nine project folders of the personal OneDrive, 94 of them
  in the restricted repository (recorded there in `RECOVERY_AUDIT_2026-11-30.md`).
- **30 Nov 2026** — two untracked conflict copies in this repository were backed up
  and retired during the Git recovery
  (`../____TODO/archive/onedrive_git_recovery_handoff_2026-11-30.md`).
- **1 Dec 2026** — the clean-up script (then a one-off with the device name written
  in) was run on the whole OneDrive folder. Checked online the same day: 310 of the
  313 copies were gone and every original was still in place. The 3 kept all
  differ from their originals, and each turned out to be an older version with
  nothing the original lacks: a 2024 meeting workbook, and two `HEAD-<device>` Git
  logs in another project, each an exact beginning of its current log. The script
  was then generalised into this folder.
