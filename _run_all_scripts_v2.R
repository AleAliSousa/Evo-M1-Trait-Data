## Run every ingest/check script in the repo under Rscript and log the outcome.
##
## Usage
##   Rscript run_all_scripts_v2.R                  # full sweep
##   EVOM1_ONLY='merging_volumes' Rscript run_all_scripts_v2.R   # only matching paths
##
## Statuses written to _checks/script_execution_log.csv
##   NOT_RUN  pre-filled; still NOT_RUN after the run == the sweep was interrupted here
##   RUNNING  in flight at the moment the log was last written
##   SUCCESS  exit status 0
##   FAILED   non-zero exit status; stdout+stderr captured in `error`
##   TIMEOUT  exceeded TIMEOUT_SEC (exit 124)
##   SKIPPED  matched SKIP_PATTERNS -- never executed (see `error` for the reason); or the script stopped with
##            `PRIVATE SOURCE NOT MOUNTED: <paper>/<file>` (a publisher-origin source file that is held in the
##            private source repository, which is not mounted: _helpers/source_files.R, step 42)

## Repo paths/filenames contain non-ASCII characters (e.g. "BarbeitoAndr\u00e9s_etal_2019").
## Under the C locale (the default for a non-interactive Rscript with no LANG/LC_ALL set, as
## under some CI/sandbox runners) system2() cannot translate a shQuote()'d path containing one
## to UTF-8 and the whole sweep halts (not just the one script). Sys.setlocale() alone is not
## enough: each child Rscript this runner spawns via system2() starts its own process and
## inherits locale from the environment, not from this parent session's C-library state -- so
## the UTF-8 locale is set both ways: Sys.setlocale() for this process's own string handling,
## and Sys.setenv(LANG=, LC_ALL=) so every spawned child sees it too. A failure here is
## non-fatal (per-script issues would surface individually downstream).
for (.loc in c("en_US.UTF-8", "en_GB.UTF-8", "C.UTF-8", "UTF-8")) {
  if (isTRUE(tryCatch(Sys.setlocale("LC_CTYPE", .loc), error = function(e) FALSE) == .loc)) {
    Sys.setenv(LANG = .loc, LC_ALL = .loc)
    break
  }
}

## project root = nearest ancestor containing __ReadMe.xlsx (clone-safe; Rscript/source/RStudio)
.script_path <- local({
  argv <- commandArgs(FALSE)
  f <- sub("^--file=", "", argv[grep("^--file=", argv)])
  if (length(f) == 1L && nzchar(f)) return(normalizePath(f))
  sf <- tryCatch(normalizePath(sys.frames()[[1]]$ofile), error = function(e) NULL)
  if (!is.null(sf) && nzchar(sf)) return(sf)
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  normalizePath(getwd())
})
root_dir <- local({
  d <- if (file.exists(.script_path)) dirname(.script_path) else normalizePath(getwd())
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d
  else if (file.exists(.script_path)) dirname(.script_path) else normalizePath(getwd())
})
checks_dir <- file.path(root_dir, "_checks")
dir.create(checks_dir, showWarnings = FALSE, recursive = TRUE)

TIMEOUT_SEC <- 300

## ---- scripts that must never run unattended -------------------------------
## Each entry is a regex matched against the repo-relative path, plus the reason
## recorded in the log so a SKIPPED row is self-explaining.
SKIP_PATTERNS <- c(
  "(^|/)_?run_all_scripts"       = "this runner",
  "(^|/)safely_guard_setwd"     = "sourced helper, not a standalone script",
  "(^|/)(update_shinyapp|__shinyapp_update)\\.R$" = "publishes to shinyapps.io (rsconnect::deployApp)",
  "^__ShinyApp/app\\.R$"        = "ends in shinyApp(); blocks forever under Rscript",
  "(^|/)__edit_all_directories\\.R$" = "mass find/replace + rename utility; run deliberately, not in a sweep",
  ## list.files() below is recursive from the repo root, so a retired script would
  ## keep running -- and keep failing -- for as long as it sat in _archive/.
  "^_archive/"                  = "retired; kept for the record, not for running",
  "^_bk2/"                      = "backup copy; canonical scripts live outside _bk2",
  "(^|/)archive/"               = "retired archive script",
  ## Sourced libraries, not scripts. Running one standalone just defines functions
  ## and exits -- harmless but meaningless, and it made them look like tools.
  "^_helpers/"                  = "sourced helper library, not a standalone script",
  "^_tools/dataset_builder/"    = "sourced builder library; entry point load_dataset_builder.R",
  "(^|/)parity_R_vs_py\\.R$"    = "manual R-vs-Python port check; shells out to Rscript and python3",
  ## Dated one-shot registry editors: applied on their date, and their row guards are DESIGNED
  ## to fail afterwards (Sheet1 re-sorts, columns get renamed). Same class as the 20260815
  ## cortical-layer registration below. (Added to the skip list 2026-08-29.)
  "(^|/)__register_remaining_builds_20260824\\.R$" = "one-shot registry edit, applied 2026-08-24; guard intentionally fails on re-run",
  "(^|/)__update_remaining_builds_20260815\\.R$"   = "one-shot registry edit, applied 2026-08-15; targets a column since renamed",
  ## Frozen author code inside a source folder: it is part of the FROZEN SOURCE MATERIAL
  ## (Heuer 2023 GitHub release) and expects the authors' own repo layout, not ours.
  "(^|/)source_data/"           = "frozen author code shipped with the source release; never run in a sweep",
  ## Optional on-demand tool: joins two PUBLISHED trees the curator supplies by hand as
  ## _keys/phylo_placental.* + _keys/phylo_marsupial.*. Those inputs are deliberately not in the
  ## repo, so an unattended sweep can only ever hit its input guard and log a false FAILED. The
  ## app's tree already exists (_keys/mammal_tree.nwk, built by __trees/), so this runs
  ## only when someone is deliberately rebuilding it. See __ShinyApp/PHYLO_SETUP.md.
  "(^|/)combine_trees\\.R$"     = "optional tool; needs hand-supplied published source trees",
  ## The app's phylogeny (Upham et al. 2019): rebuilt deliberately, never in a sweep -- an unattended
  ## rerun would rebuild _keys/mammal_tree*.nwk. Moved out of the merge folders in step 23
  ## (owner, 26 November 2026); see __trees/README.md.
  "^__trees/"                   = "the app's phylogeny; rebuilt deliberately (see __trees/README.md), not in a sweep",
  ## Web-lookup tool (NCBI/ITIS/GBIF, ~215 species): cannot finish inside TIMEOUT_SEC and
  ## rewrites _keys/species_reference.csv from live services. Run it deliberately.
  ## (Added 2026-09-27 after the 2026-09-26 sweep timed out at 185/215.)
  "^_keys/resolve_taxonomy\\.R$" = "on-demand web lookup (NCBI/ITIS/GBIF); exceeds the sweep timeout",
  "^Herberstein_etal_2022/Herberstein_etal_2022_animaltraits_raw_Mammalia\\.R$" =
    "on-demand GitHub download; source snapshots are already present locally",
  "^ManyPrimates__2022/build_manyprimates_items\\.R$" =
    "bulk rebuild includes items awaiting owner registry paste; run selected items deliberately",
  "^Hardus_etal_2008/Hardus_etal_2008_Table4\\.[1-4]\\.R$" =
    "2009 chapter items are not registered; 2008 chapter rows must not be reused without provenance review",
  "^__merging_volumes/volumes_compiled_select_DeCasien\\.R$" =
    "curation gate requires review of source and species-region cells before publishing",
  "^_checks/find_csv_tsv_creators\\.R$" = "exhaustive source scan; exceeds the sweep timeout",
  ## Curator action tool, not a build. When a proposal exists, running this script without
  ## --dry-run applies accepted canonical-variable decisions and removes them from the proposal;
  ## when no proposal exists it necessarily stops. Either outcome is inappropriate in a sweep.
  "^_keys/apply_variable_canonical_proposed\\.R$" =
    "curator action tool; applies adjudicated proposal rows and must be run deliberately",
  "^_tools/registry_apply\\.R$" = "curator action tool; applying registry edits requires an explicit changes CSV",
  ## Same class: an on-demand QC differ whose reference table is an EXTERNAL hand-assembled CSV
  ## kept outside the repo (path in the script / EVOM1_REFERENCE_CSV). Without it the script
  ## can only hit its input guard, which is what the 2026-09-18 sweep logged as FAILED.
  "^__merging_volumes/compare_to_reference\\.R$" =
    "optional QC differ; needs an external hand-supplied reference CSV (EVOM1_REFERENCE_CSV)",
  ## Contributed Shiny app (VPOD opsin explorer) with its one-time data setup. app.R ends in
  ## shinyApp() like __ShinyApp/app.R; setup_data.R needs Bioconductor ggtree plus rtrees and
  ## piggyback (GitHub-release downloads) and its VPOD input is not in the repo. Both are run
  ## deliberately from their own folder, never in a sweep. (Added 2026-09-18.)
  "^vertebrate_opsin_explorer/" =
    "contributed Shiny app + its data setup; needs ggtree/rtrees/piggyback and runs from its own folder",
  ## DESTRUCTIVE ON RE-RUN. It writes Jacobs/Johnson/Peruffo into __ReadMe.xlsx rows
  ## 299, 300 and 301 by HARD-CODED number, and Sheet1 re-sorts itself -- so on any
  ## sweep after a re-sort it overwrites whatever three sources have landed there.
  ## It also writes only its own field list, so a column it does not name (e.g. C,
  ## "DOI if different") keeps the OVERWRITTEN row's value: that is how the Zilles &
  ## Rehkamper 1988 ISBN ended up stranded on the Johnson et al. 2016 row, and why
  ## rows 302 and 303 are duplicate Johnson and Peruffo entries. Its registration was
  ## done on 2026-08-15; re-running it can only do harm. Retire it, or rewrite it to
  ## locate rows with match() on Item name the way __update_remaining_builds does.
  "(^|/)__register_cortical_layer_builds_20260815\\.R$" =
    "writes hard-coded Sheet1 rows 299-301; Sheet1 re-sorts, so a re-run overwrites other sources",
  ## Added 2026-10-19 after the 2026-10-19 sweep logged these as FAILED/TIMEOUT. None is a build.
  ## Function library with a command-line entry (REPO_ROOT and NEW_PRIVATE_CSV arguments): the
  ## header says "Source this file for the functions, or run: Rscript ... /path/to/repo /new/check.csv".
  "^__merging_volumes/volumes_sample_metadata_Pirlot__1981\\.R$" =
    "function library with a CLI (needs REPO_ROOT and NEW_PRIVATE_CSV arguments); not standalone",
  ## Shiny app (ends in shinyApp()); reads data/ relative to its own folder -- same class as
  ## __ShinyApp/app.R and vertebrate_opsin_explorer/app.R.
  "^__Finder/app\\.R$" =
    "Shiny app; reads data/ relative to its own folder; run deliberately from __Finder/",
  ## Exhaustive scripts x data-files scan. It has hit TIMEOUT_SEC (300 s) in every sweep that
  ## logged it (script unchanged since 2026-08-20); it finishes when run on its own.
  "^_checks/find_orphan_R_scripts\\.R$" =
    "exhaustive scripts x data-files scan; exceeds TIMEOUT_SEC (300 s); run deliberately",
  ## The snapshot-freeze tool is a library + CLI (default command is read-only `status`); this
  ## runner sources it and applies it below.
  "^_tools/snapshot_freeze\\.R$" =
    "snapshot-freeze library/CLI; sourced by this runner; run deliberately (Rscript _tools/snapshot_freeze.R status)"
)

r_scripts <- list.files(root_dir, pattern = "\\.R$", recursive = TRUE, full.names = TRUE)
## list.files(root_dir, full.names = TRUE) always returns root_dir/<rest>, so a
## plain substring is safer here than regex-escaping the root path.

rel_paths <- substring(r_scripts, nchar(root_dir) + 2L)

## ---- run order: producers before consumers ----------------------------------
## list.files() order ran the merges (__merging_*) and checks (_checks/) BEFORE the
## registry tools (_tools/) and the per-paper builds (paper folders sort last), so
## each sweep checked the previous sweep's outputs -- e.g. 2026-09-26: the Jacob 2021
## scripts and check_item_name_resolution.R failed on registry rows that
## restore_registry_rows.R restored later in the same sweep, and brain_mass_compiled.R
## read a source_manifest.csv that build_data.R only refreshed afterwards. Order is
## stable within each stage (list.files order kept).
##   1 registry tools   2 paper builds   3 trait tables   4 app data export
##   5 merges           6 keys + other tools              7 checks (last)
stage_of <- function(p) {
  if (p %in% c("_tools/restore_registry_rows.R", "_tools/file_list.R"))
    return(match(p, c("_tools/restore_registry_rows.R", "_tools/file_list.R")) / 10 + 1)
  if (!startsWith(p, "_")) return(2)
  if (startsWith(p, "____EvoM1_TraitTable/")) return(3)
  if (p == "__ShinyApp/build_data.R") return(4)
  if (startsWith(p, "__merging_")) return(5)
  ## the one table both apps read: after the merges it is built from, before the
  ## keys/tools/checks that read it through __ShinyApp/app.R
  if (p == "__compiled/build_compiled.R") return(5.5)
  if (startsWith(p, "_checks/")) return(7)
  6
}
.ord <- order(vapply(rel_paths, stage_of, numeric(1)), seq_along(rel_paths))
r_scripts <- r_scripts[.ord]
rel_paths <- rel_paths[.ord]

skip_reason <- rep(NA_character_, length(r_scripts))
for (pat in names(SKIP_PATTERNS)) {
  hit <- grepl(pat, rel_paths) & is.na(skip_reason)
  skip_reason[hit] <- SKIP_PATTERNS[[pat]]
}
## Scaffolds/stubs call stop() on purpose (no data yet) -- record as SKIPPED so they
## don't pollute the failure log. Nothing changes length here, and it runs before
## the EVOM1_ONLY filter, so r_scripts / rel_paths / skip_reason stay aligned.
is_scaffold <- vapply(r_scripts, function(f) {
  hdr <- tryCatch(readLines(f, n = 40, warn = FALSE), error = function(e) character())
  any(grepl("SCAFFOLD|\\[STUB\\]", hdr))
}, logical(1), USE.NAMES = FALSE)
skip_reason[is_scaffold & is.na(skip_reason)] <- "scaffold/stub -- no data yet"

## Deprecation tombstones are the same story with a different cause: the whole body is a
## stop() telling you what to use instead (_keys/extend_phylo.R -- imputation, replaced by
## published source trees). They are KEPT deliberately, because several READMEs cite them as
## the record of a policy decision, so they cannot simply be deleted -- but running one can
## only ever "fail". Detected by header, so the next tombstone needs no edit here.
is_tombstone <- vapply(r_scripts, function(f) {
  hdr <- tryCatch(readLines(f, n = 40, warn = FALSE), error = function(e) character())
  any(grepl("DEPRECATED", hdr))
}, logical(1), USE.NAMES = FALSE)
skip_reason[is_tombstone & is.na(skip_reason)] <- "deprecated tombstone -- kept for the record, stops on purpose"

## optional filter: EVOM1_ONLY is a regex; non-matching scripts are dropped entirely
only <- Sys.getenv("EVOM1_ONLY", "")
if (nzchar(only)) {
  keep <- grepl(only, rel_paths)
  cat(sprintf("EVOM1_ONLY='%s' -> %d of %d scripts selected\n",
              only, sum(keep), length(keep)))
  r_scripts  <- r_scripts[keep]
  rel_paths  <- rel_paths[keep]
  skip_reason <- skip_reason[keep]
}

## ---- frozen (human-checked) snapshots -------------------------------------------------------------
## __ReadMe.xlsx column "Human visual check of snapshot" holds DDMMYYYY_initials once a person has
## checked a snapshot. Those snapshots are frozen evidence: this sweep must not rewrite them.
## See _tools/snapshot_freeze.R. Layer 1 (here): skip scripts that, by static scan, write a frozen
## snapshot. Layer 2 (in the run loop): re-hash the frozen files after every script and restore any
## that changed. To redo one on purpose:  EVOM1_UNFREEZE="Item_name" Rscript run_all_scripts_v2.R
## (items are released in _checks/snapshot_freeze/manifest.csv); EVOM1_FREEZE_OFF=1 disables the guard.
freeze_on <- !identical(Sys.getenv("EVOM1_FREEZE_OFF", ""), "1")
freeze_locked_rows <- NULL
if (freeze_on) {
  source(file.path(root_dir, "_tools", "snapshot_freeze.R"))
  freeze_state <- freeze_sync(root_dir)            # stops on an unreadable registry: fail closed
  freeze_locked_rows <- freeze_locked(freeze_state)
  cat(sprintf("\nFrozen snapshots: %d file(s) of %d checked item(s) locked; %d released.\n",
              nrow(freeze_locked_rows), length(unique(freeze_locked_rows$item)),
              sum(freeze_state$status == "released")))
  if (any(freeze_state$state %in% c("DRIFT", "MISSING") & freeze_state$status == "locked")) {
    n_restored <- freeze_restore(root_dir, freeze_check_locked(freeze_locked_rows, root_dir))
    cat("Restored", length(n_restored), "frozen snapshot(s) that differed from the checked bytes:\n")
    for (x in n_restored) cat("  ", x, "\n")
  }
  for (i in which(is.na(skip_reason))) {
    blk <- freeze_blocking_items(r_scripts[i], freeze_locked_rows, root_dir)
    if (length(blk))
      skip_reason[i] <- sprintf("would rewrite the frozen snapshot of checked item(s) %s; to redo on purpose: EVOM1_UNFREEZE=\"%s\"",
                                paste(blk, collapse = ", "), paste(blk, collapse = ","))
  }
}

published_log_file <- file.path(checks_dir, "script_execution_log.csv")
## OneDrive can time out when a large CSV is rewritten for every script.
## Keep the active log on the local filesystem, then publish checkpoints.
log_file <- tempfile("script_execution_log_", tmpdir = tempdir(), fileext = ".csv")
publish_log <- function() {
  for (attempt in seq_len(3L)) {
    if (isTRUE(file.copy(log_file, published_log_file, overwrite = TRUE))) return(invisible(TRUE))
    Sys.sleep(attempt)
  }
  warning("Could not copy run log to ", published_log_file)
  invisible(FALSE)
}

run_log <- data.frame(
  script         = r_scripts,
  status         = ifelse(is.na(skip_reason), "NOT_RUN", "SKIPPED"),
  error          = ifelse(is.na(skip_reason), "", paste("skipped:", skip_reason)),
  start_time     = rep(NA_character_, length(r_scripts)),
  end_time       = rep(NA_character_, length(r_scripts)),
  elapsed_seconds = rep(NA_real_, length(r_scripts)),
  stringsAsFactors = FALSE
)

write.csv(run_log, log_file, row.names = FALSE)
publish_log()

n_skip <- sum(run_log$status == "SKIPPED")
if (n_skip) {
  cat(sprintf("\nSkipping %d script(s):\n", n_skip))
  for (i in which(run_log$status == "SKIPPED"))
    cat(sprintf("  - %s  (%s)\n", rel_paths[i], skip_reason[i]))
}

todo <- which(run_log$status == "NOT_RUN")

for (k in seq_along(todo)) {
  i <- todo[k]
  script <- r_scripts[i]

  cat(sprintf("\n[%d/%d] Running: %s\n", k, length(todo), rel_paths[i]))

  start <- Sys.time()
  run_log$start_time[i] <- as.character(start)
  run_log$status[i] <- "RUNNING"
  write.csv(run_log, log_file, row.names = FALSE)

  result <- system2(
    command = file.path(R.home("bin"), "Rscript"),
    args = shQuote(script),
    stdout = TRUE,
    stderr = TRUE,
    timeout = TIMEOUT_SEC
  )

  exit_status <- attr(result, "status")
  if (is.null(exit_status)) exit_status <- 0

  end <- Sys.time()

  run_log$end_time[i] <- as.character(end)
  run_log$elapsed_seconds[i] <- as.numeric(difftime(end, start, units = "secs"))

  if (exit_status == 0) {
    run_log$status[i] <- "SUCCESS"
    run_log$error[i] <- ""
  } else if (exit_status != 124L && any(grepl("PRIVATE SOURCE NOT MOUNTED: ", result, fixed = TRUE, useBytes = TRUE))) {
    ## step 42: the script needs a publisher-origin source file held in the private source repository
    ## (Evo-M1-Trait-Data-sources), which is not mounted here: SKIPPED, not FAILED.
    run_log$status[i] <- "SKIPPED"
    run_log$error[i] <- paste("skipped: private source not mounted:",
                              grep("PRIVATE SOURCE NOT MOUNTED: ", result, fixed = TRUE, useBytes = TRUE, value = TRUE)[1])
  } else {
    run_log$status[i] <- if (exit_status == 124L) "TIMEOUT" else "FAILED"
    run_log$error[i] <- paste(result, collapse = "\n")
  }

  ## Layer 2: a frozen snapshot that changed during this script is put back, and the script FAILS.
  if (freeze_on && !is.null(freeze_locked_rows) && nrow(freeze_locked_rows)) {
    bad <- freeze_check_locked(freeze_locked_rows, root_dir)
    if (nrow(bad)) {
      back <- freeze_restore(root_dir, bad)
      run_log$status[i] <- "FAILED"
      run_log$error[i] <- paste0("FROZEN SNAPSHOT MODIFIED by this script and restored from _checks/snapshot_freeze/store: ",
                                 paste(back, collapse = "; "),
                                 ". Anything this script built from the rewritten snapshot is suspect. ",
                                 "Release the item on purpose with EVOM1_UNFREEZE. ", run_log$error[i])
    }
  }

  write.csv(run_log, log_file, row.names = FALSE)
  if (k %% 25L == 0L) publish_log()
}

publish_log()
cat("\nFinished. Log saved to:\n", published_log_file, "\n")

## ---- Summarise results ----

if (file.exists(log_file)) {

  log <- read.csv(log_file, stringsAsFactors = FALSE)

  failed     <- subset(log, status %in% c("FAILED", "TIMEOUT"))
  successful <- subset(log, status == "SUCCESS")
  skipped    <- subset(log, status == "SKIPPED")
  not_run    <- subset(log, status %in% c("NOT_RUN", "RUNNING"))

  write.csv(
    failed,
    file.path(checks_dir, "script_failures_only.csv"),
    row.names = FALSE
  )

  cat("\n=====================================\n")
  cat("Finished!\n")
  cat("=====================================\n")
  cat("Total scripts: ", nrow(log), "\n", sep = "")
  cat("Successful:    ", nrow(successful), "\n", sep = "")
  cat("Failed:        ", nrow(failed), "\n", sep = "")
  cat("Skipped:       ", nrow(skipped), "\n", sep = "")
  cat("Not run:       ", nrow(not_run), "\n", sep = "")
  cat("\nFailure log written to:\n")
  cat(file.path(checks_dir, "script_failures_only.csv"), "\n")

  if (nrow(not_run) > 0) {
    cat("\nNOTE: ", nrow(not_run), " script(s) never completed -- the sweep was ",
        "interrupted. Re-run, or use EVOM1_ONLY to finish the remainder.\n", sep = "")
  }

  if (nrow(failed) > 0) {
    cat("\nFailed scripts:\n\n")
    print(failed[, c("script", "status")], row.names = FALSE)
  } else {
    cat("\nAll executed scripts completed successfully.\n")
  }

}

cat("\nFull execution log:\n")
cat(published_log_file, "\n")
if (exists("failed") && nrow(failed)) quit(save = "no", status = 1L)
