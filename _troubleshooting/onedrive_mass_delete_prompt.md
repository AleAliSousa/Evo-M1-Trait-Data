# OneDrive asks "Remove files from all locations?"

## What you see

OneDrive's menu-bar icon reports a sync issue:

> **Remove files from all locations?**
> You recently deleted 2207 files or moved those files out of your OneDrive folder
> on this device. Do you want to remove them from OneDrive and all shared libraries?

with two buttons, **Remove** and **Restore Files**.

## Why it happens

OneDrive holds back a large deletion until you confirm it. Microsoft's
documentation for the Mac sync app (setting `LocalMassDeleteFileDeleteThreshold`)
gives the trigger as more than 200 files deleted within a short time. Until you
choose, the files are still online.

- **Restore Files** puts them back on this Mac. Nothing is lost.
- **Remove** deletes them online, for everyone, in every shared library they belong
  to, including the SharePoint library that holds this repository. They then sit in
  the recycle bin for 93 days.

The prompt does not say which files. The count can come from real deletions, from
folders moved out of OneDrive, or from OneDrive losing track of files after a reset
or relink, when files it can no longer match look deleted.

## Check

- Did anyone just delete, or move out of OneDrive, that many files on purpose?
- OneDrive's menu-bar icon lists recent activity, including deletions.
- Online, the recycle bin of the OneDrive or of the SharePoint site shows what was
  deleted and when.

## Fix

Unless you know that you deleted those files on purpose, click **Restore Files**.
If files you did want gone come back, delete those few by hand afterwards.

If **Remove** was clicked by mistake: restore from the recycle bin, or use
"Restore your OneDrive" (for a SharePoint library, "Restore this library") to roll
back to a time before the deletion.

## Don't

- Don't click **Remove** just to make the warning go away.
- Don't reset OneDrive to clear it. The reset on 29 Nov 2026 was followed by
  conflict copies ([onedrive_conflict_copies.md](onedrive_conflict_copies.md)),
  resurrected files and cloud-only `.git` objects
  (`../____TODO/archive/onedrive_git_recovery_handoff_2026-11-30.md`).

## History

- **29 Nov 2026** — a deletion confirmation for 2,006 files was stuck; OneDrive was
  then reset (see the handoff above).
- **1 Dec 2026** — prompt for 2,207 files. Recommended: **Restore Files**. The
  clean-up of conflict copies that day was ruled out as the cause: its 310
  deletions had already gone through online. Cause not confirmed; most likely
  OneDrive re-matching files after the 29 Nov reset. Outcome: not yet recorded.
