#!/usr/bin/env Rscript
## ============================================================================
## Muchlinski__2010_internal_checks.R
##
## Internal consistency checks for the two Muchlinski (2010) items built in
## this folder (candidate M02):
##   * Muchlinski__2010_Table1 — IOF area and cranial GM, 523 printed species
##     rows, adult osteological museum specimens (printed pp. 450-459).
##   * Muchlinski__2010_Table2 — macro- and micro-vibrissa counts, 237 printed
##     species rows, fluid-preserved cadavers (printed pp. 460-464).
##
## The script reads ONLY the two frozen snapshots and the two built CSVs. It
## never modifies them (or the readers). Its one output file is
## Muchlinski__2010_internal_checks_report.md, written next to this script;
## the same report is printed to the console.
##
## ---------------------------------------------------------------------------
## STEPS FOR DETERMINING THE BEST DATA (applied in this order, per table)
##
## Step 1 — Structural integrity. The snapshot's species-row count and the
##   sum of the printed specimen counts (n) are compared with the counts the
##   paper itself claims in its caption / Materials and methods, and the
##   deltas are reported. The built CSV is then reconciled against the
##   snapshot cell by cell (every non-blank printed statistic must appear
##   exactly once in the built CSV, with the same value), so the built data
##   are known to be a faithful reshaping of the printed tables.
##
## Step 2 — Value-level consistency. Every species x measure block (the four
##   printed statistics mean / min / max / SD at the printed n) is tested:
##     (a) the mean lies inside [min, max];
##     (b) the SD does not exceed the largest sample SD mathematically
##         possible for the printed n and range,
##             SD_max = (max - min) / 2 * sqrt(n / (n - 1))   (n >= 2);
##         an SD printed for n = 1 is impossible by definition;
##     (c) for n = 3, the implied middle value 3*mean - min - max lies
##         inside [min, max];
##     (d) min <= max;
##     (e) n is present, an integer, and >= 1.
##   All comparisons allow a rounding tolerance of half a unit in the last
##   printed decimal place of each printed value involved, so a block is
##   only failed when no rounding of the printed values could rescue it.
##
##   Table 2 advisory (Step 2b): the paper's Materials and methods state
##   that species MEDIAN counts were calculated, while Table 2's column is
##   headed "Mean". For every Table 2 block that fails check (c) at n = 3,
##   this script additionally tests the median reading — whether the sample
##   {min, printed centre, max} reproduces the printed SD — and reports how
##   many of the (c) failures are fully consistent as medians. The
##   classification does not change (as a mean, the value is impossible as
##   printed); the advisory exists because it changes how the block should
##   be treated downstream, and it is flagged for the owner's attention.
##
## Step 3 — Duplication / identity. A species printed twice in one table
##   (Cricetomys emini in Table 1, under Muridae and under Nesomyidae) is
##   reported as two distinct samples, NOT as an error and NOT merged.
##   Species-name spellings that differ between the printed name and the
##   harmonised `species` column of the built CSVs (per the proposed
##   species keys) are listed.
##
## Step 4 — Classification. Every checked block lands in exactly one class:
##     CLEAN               — passes every Step 2 check;
##     FLAGGED-IMPOSSIBLE  — fails at least one Step 2 mathematical check:
##                           as printed, the statistics cannot all describe
##                           the same sample;
##     FLAGGED-DOCUMENTARY — mathematically consistent, but documentary
##                           facts attach to it (a duplicate printing), or,
##                           at table level, the caption / Methods counts do
##                           not match the table as printed.
##   (Precedence: IMPOSSIBLE > DOCUMENTARY > CLEAN. Blocks that are blank
##   or dashed in print carry no statistics and are counted as absent, not
##   classified.)
##
## Step 5 — Best-data determination. Values are NEVER altered by this script
##   or by the items: the printed values stand. The classification IS the
##   determination:
##     * CLEAN blocks are the best data, usable at face value as printed.
##     * FLAGGED-IMPOSSIBLE blocks are retained in the items (they are what
##       the paper prints) but are NOT usable at face value; they should
##       only be used after comparison with another source, and the failed
##       check named here says why.
##     * FLAGGED-DOCUMENTARY items are usable with the documentary caveat
##       attached (e.g. keep the two Cricetomys emini printings as separate
##       samples; do not "correct" the caption counts).
##   The summary this script prints / writes is the artefact a downstream
##   user consults before using any block from these two items.
##
## Run with:  Rscript Muchlinski__2010_internal_checks.R
## (from anywhere; the script locates its own folder).
## ============================================================================

options(stringsAsFactors = FALSE)

## ---- locate this script's folder -------------------------------------------
args_all  <- commandArgs(trailingOnly = FALSE)
file_arg  <- grep("^--file=", args_all, value = TRUE)
script_dir <- if (length(file_arg) > 0) {
  dirname(normalizePath(sub("^--file=", "", file_arg[1])))
} else {
  getwd()
}

## ---- report plumbing --------------------------------------------------------
report_lines <- character(0)
say <- function(...) {
  txt <- paste0(...)
  cat(txt, "\n", sep = "")
  report_lines <<- c(report_lines, txt)
}
say_md <- function(...) {  # console gets it too; md gets the same line
  say(...)
}

## ---- helpers ----------------------------------------------------------------
# Half a unit in the last printed decimal place of a printed value string.
half_ulp <- function(x_str) {
  x_str <- trimws(x_str)
  if (!grepl("\\.", x_str)) return(0.5)
  dec <- nchar(sub("^[^.]*\\.", "", x_str))
  0.5 * 10^(-dec)
}

# A printed cell is missing if blank or a dash (hyphen / en dash / em dash).
is_missing_cell <- function(x) {
  x <- trimws(x)
  x == "" | x %in% c("-", "\u2013", "\u2014") | is.na(x)
}

## ---- snapshot parsing -------------------------------------------------------
# Snapshot layout: line 1 = quoted caption, line 2 = column header, then
# group-heading rows (n blank) and species rows (n printed) in printed order.
read_snapshot <- function(path) {
  raw <- readLines(path, warn = FALSE, encoding = "UTF-8")
  stopifnot(length(raw) > 2)
  tbl <- read.csv(text = paste(raw[-1], collapse = "\n"),
                  colClasses = "character", check.names = FALSE,
                  na.strings = character(0), encoding = "UTF-8")
  tbl
}

# Split a snapshot into species rows, tracking the most recent family-level
# heading (a heading ending in "idae") printed above each species row.
split_snapshot <- function(tbl) {
  sp_col <- names(tbl)[1]
  n_col  <- "n"
  species_rows <- list()
  current_family <- NA_character_
  for (i in seq_len(nrow(tbl))) {
    nm <- trimws(tbl[[sp_col]][i])
    if (nm == "") next
    if (is_missing_cell(tbl[[n_col]][i])) {
      if (grepl("idae$", nm)) current_family <- nm
    } else {
      species_rows[[length(species_rows) + 1]] <- list(
        name = nm, family = current_family, row = tbl[i, , drop = FALSE])
    }
  }
  species_rows
}

## ---- per-table check driver --------------------------------------------------
# measures: named list, measure label -> c(mean=, min=, max=, sd=) snapshot
# column names. claims: list(species=, specimens=) as the paper claims them.
# built_measure_map: snapshot column name -> `measure` string in built CSV.
check_table <- function(table_label, snapshot_file, built_file, measures,
                        claims, built_measure_map, median_advisory = FALSE) {
  say("")
  say("================================================================")
  say("## ", table_label)
  say("================================================================")

  tbl   <- read_snapshot(file.path(script_dir, snapshot_file))
  srows <- split_snapshot(tbl)
  built <- read.csv(file.path(script_dir, built_file),
                    colClasses = "character", check.names = FALSE,
                    encoding = "UTF-8")
  built$value <- suppressWarnings(as.numeric(built$value))

  ## ---------- Step 1: structural integrity ----------
  say("")
  say("### Step 1 — structural integrity")
  n_species_printed <- length(srows)
  n_vals <- vapply(srows, function(r) {
    v <- trimws(r$row[["n"]]); if (is_missing_cell(v)) NA_real_ else suppressWarnings(as.numeric(v))
  }, numeric(1))
  n_sum <- sum(n_vals, na.rm = TRUE)
  say(sprintf("Printed species rows in snapshot: %d (paper claims %d; delta %+d)",
              n_species_printed, claims$species, n_species_printed - claims$species))
  say(sprintf("Sum of printed n: %d (paper claims %d specimens; delta %+d)",
              n_sum, claims$specimens, n_sum - claims$specimens))
  structural_doc <- character(0)
  if (n_species_printed != claims$species)
    structural_doc <- c(structural_doc, sprintf(
      "caption/Methods species count %d does not match the %d species rows printed",
      claims$species, n_species_printed))
  if (n_sum != claims$specimens)
    structural_doc <- c(structural_doc, sprintf(
      "caption/Methods specimen count %d does not match the printed n sum %d",
      claims$specimens, n_sum))

  # Reconcile the built CSV against the snapshot, cell by cell: group both
  # sides by (species as published, built measure string) and compare the
  # sorted value vectors.
  stat_cols <- unique(unlist(lapply(measures, function(m) unname(m))))
  expected <- do.call(rbind, lapply(srows, function(r) {
    do.call(rbind, lapply(stat_cols, function(cl) {
      v <- r$row[[cl]]
      if (is_missing_cell(v)) return(NULL)
      data.frame(species_as_published = r$name,
                 measure = built_measure_map[[cl]],
                 value = suppressWarnings(as.numeric(v)),
                 stringsAsFactors = FALSE)
    }))
  }))
  key_e <- paste(expected$species_as_published, expected$measure, sep = " || ")
  key_b <- paste(built$species_as_published, built$measure, sep = " || ")
  all_keys <- union(unique(key_e), unique(key_b))
  mismatches <- 0L; mismatch_notes <- character(0)
  for (k in all_keys) {
    ev <- sort(expected$value[key_e == k])
    bv <- sort(built$value[key_b == k])
    if (length(ev) != length(bv)) {
      mismatches <- mismatches + abs(length(ev) - length(bv))
      mismatch_notes <- c(mismatch_notes, sprintf(
        "%s: %d snapshot value(s) vs %d built row(s)", k, length(ev), length(bv)))
    } else if (length(ev) > 0 && any(abs(ev - bv) > 1e-6)) {
      mismatches <- mismatches + sum(abs(ev - bv) > 1e-6)
      mismatch_notes <- c(mismatch_notes, sprintf("%s: value(s) differ", k))
    }
  }
  say(sprintf("Non-blank printed statistic cells in snapshot: %d; built CSV rows: %d",
              nrow(expected), nrow(built)))
  say(sprintf("Snapshot <-> built reconciliation mismatches: %d", mismatches))
  if (length(mismatch_notes)) for (mn in mismatch_notes) say("  - ", mn)

  ## ---------- Steps 2-4: value checks, identity, classification ----------
  say("")
  say("### Steps 2-4 — value-level checks and classification")
  dup_names <- unique(vapply(srows, function(r) r$name, character(1))[
    duplicated(vapply(srows, function(r) r$name, character(1)))])
  blocks <- list()
  absent_blocks <- 0L
  for (r in srows) {
    n_str <- trimws(r$row[["n"]])
    n_ok  <- grepl("^[0-9]+$", n_str) && as.integer(n_str) >= 1
    n_val <- if (grepl("^[0-9]+$", n_str)) as.integer(n_str) else NA_integer_
    for (mlab in names(measures)) {
      cols <- measures[[mlab]]
      cells <- lapply(cols, function(cl) trimws(r$row[[cl]]))
      present <- !vapply(cells, is_missing_cell, logical(1))
      if (!any(present)) { absent_blocks <- absent_blocks + 1L; next }
      num <- lapply(cells, function(v) suppressWarnings(as.numeric(v)))
      fails <- character(0)
      ## (e) n present, integer, >= 1
      if (!n_ok) fails <- c(fails, sprintf("(e) printed n '%s' is not an integer >= 1", n_str))
      ## (d) min <= max
      if (present[["min"]] && present[["max"]] &&
          num$min > num$max + half_ulp(cells$min) + half_ulp(cells$max))
        fails <- c(fails, sprintf("(d) min %.4g exceeds max %.4g", num$min, num$max))
      ## (a) mean within [min, max]
      if (present[["mean"]] && (present[["min"]] || present[["max"]])) {
        tol <- half_ulp(cells$mean)
        if (present[["min"]] && num$mean < num$min - (tol + half_ulp(cells$min)))
          fails <- c(fails, sprintf("(a) mean %.4g below min %.4g", num$mean, num$min))
        if (present[["max"]] && num$mean > num$max + (tol + half_ulp(cells$max)))
          fails <- c(fails, sprintf("(a) mean %.4g above max %.4g", num$mean, num$max))
      }
      ## (b) SD bound
      if (present[["sd"]]) {
        if (!is.na(n_val) && n_val == 1) {
          fails <- c(fails, "(b) an SD is printed for n = 1, where an SD is undefined")
        } else if (present[["min"]] && present[["max"]] && !is.na(n_val) && n_val >= 2) {
          r_hi <- (num$max + half_ulp(cells$max)) - (num$min - half_ulp(cells$min))
          sd_max <- (r_hi / 2) * sqrt(n_val / (n_val - 1))
          if (num$sd > sd_max + half_ulp(cells$sd))
            fails <- c(fails, sprintf(
              "(b) SD %.4g exceeds the maximum possible SD %.4g for n = %d over [%.4g, %.4g]",
              num$sd, sd_max, n_val, num$min, num$max))
        }
      }
      ## (c) implied middle value for n = 3
      if (!is.na(n_val) && n_val == 3 && present[["mean"]] && present[["min"]] && present[["max"]]) {
        mid <- 3 * num$mean - num$min - num$max
        tol <- 3 * half_ulp(cells$mean) + half_ulp(cells$min) + half_ulp(cells$max)
        if (mid < num$min - tol || mid > num$max + tol)
          fails <- c(fails, sprintf(
            "(c) implied middle value %.4g lies outside [%.4g, %.4g] for n = 3",
            mid, num$min, num$max))
      }
      ## Step 2b advisory (Table 2 only): is a block that fails (c) at n = 3
      ## fully consistent if the printed centre is the MEDIAN the Methods
      ## describe — i.e. does the sample {min, centre, max} reproduce the
      ## printed SD within rounding?
      median_consistent <- NA
      if (median_advisory && !is.na(n_val) && n_val == 3 &&
          present[["mean"]] && present[["min"]] && present[["max"]] && present[["sd"]] &&
          any(grepl("^\\(c\\)", fails))) {
        s_med <- sd(c(num$min, num$mean, num$max))
        median_consistent <- abs(s_med - num$sd) <= half_ulp(cells$sd) + 0.011
      }
      cls <- if (length(fails) > 0) {
        "FLAGGED-IMPOSSIBLE"
      } else if (r$name %in% dup_names) {
        "FLAGGED-DOCUMENTARY"
      } else {
        "CLEAN"
      }
      blocks[[length(blocks) + 1]] <- list(
        species = r$name, family = r$family, measure = mlab, n = n_str,
        mean = cells$mean, min = cells$min, max = cells$max, sd = cells$sd,
        class = cls, fails = fails, median_consistent = median_consistent)
    }
  }
  blk <- do.call(rbind, lapply(blocks, function(b) data.frame(
    species = b$species, measure = b$measure, class = b$class,
    stringsAsFactors = FALSE)))
  cnt <- table(factor(blk$class,
                      levels = c("CLEAN", "FLAGGED-IMPOSSIBLE", "FLAGGED-DOCUMENTARY")))
  say(sprintf("Blocks checked: %d (blocks blank/dashed in print, not classified: %d)",
              nrow(blk), absent_blocks))
  say(sprintf("  CLEAN:               %d", cnt[["CLEAN"]]))
  say(sprintf("  FLAGGED-IMPOSSIBLE:  %d", cnt[["FLAGGED-IMPOSSIBLE"]]))
  say(sprintf("  FLAGGED-DOCUMENTARY: %d", cnt[["FLAGGED-DOCUMENTARY"]]))

  say("")
  say("FLAGGED-IMPOSSIBLE blocks (printed values kept; not usable at face value):")
  imp <- Filter(function(b) b$class == "FLAGGED-IMPOSSIBLE", blocks)
  if (length(imp) == 0) say("  (none)")
  for (b in imp) say(sprintf(
    "  - %s [%s] (printed under %s): n=%s, mean=%s, min=%s, max=%s, SD=%s — FAILED: %s",
    b$species, b$measure, ifelse(is.na(b$family), "?", b$family), b$n,
    b$mean, b$min, b$max, b$sd, paste(b$fails, collapse = "; ")))
  if (median_advisory) {
    mc <- Filter(function(b) isTRUE(b$median_consistent), blocks)
    cfails <- Filter(function(b) any(grepl("^\\(c\\)", b$fails)), blocks)
    say("")
    say("Step 2b advisory — the Table 2 median question:")
    say(sprintf(paste0("  %d blocks fail check (c) when the printed centre is read as a ",
                       "mean. Of those, %d are FULLY consistent if the centre is the ",
                       "median the Materials and methods say was calculated (the sample ",
                       "{min, centre, max} reproduces the printed SD within rounding). ",
                       "Those blocks' statistics cohere as medians; the column is ",
                       "nevertheless headed 'Mean', so the blocks stay FLAGGED-IMPOSSIBLE ",
                       "as printed and the question is the owner's to settle."),
                length(cfails), length(mc)))
  }

  say("")
  say("### Step 3 — duplication / identity")
  doc_items <- structural_doc
  if (length(dup_names)) {
    for (dn in dup_names) {
      occ <- Filter(function(r) r$name == dn, srows)
      fams <- vapply(occ, function(r) ifelse(is.na(r$family), "?", r$family), character(1))
      ns   <- vapply(occ, function(r) trimws(r$row[["n"]]), character(1))
      say(sprintf(paste0("  - %s is printed %d times (under %s; n = %s) with ",
                         "different values: distinct samples, kept separate, not merged."),
                  dn, length(occ), paste(fams, collapse = " and "), paste(ns, collapse = " and ")))
      doc_items <- c(doc_items, sprintf(
        "%s printed %d times (under %s) as distinct samples", dn, length(occ),
        paste(fams, collapse = " / ")))
    }
  } else {
    say("  - No species is printed more than once in this table.")
  }
  harm <- unique(built[built$species_as_published != built$species,
                       c("species_as_published", "species")])
  if (nrow(harm)) {
    say("  - Printed spellings harmonised in the species key:")
    for (i in seq_len(nrow(harm)))
      say(sprintf("      '%s' (as printed) -> '%s'", harm$species_as_published[i], harm$species[i]))
  }
  say("")
  say("Table-level FLAGGED-DOCUMENTARY items:")
  if (length(doc_items)) for (d in doc_items) say("  - ", d) else say("  (none)")

  invisible(list(counts = cnt, blocks = blk, n_species = n_species_printed,
                 n_sum = n_sum, mismatches = mismatches,
                 impossible = imp, doc_items = doc_items))
}

## ---- run both tables ---------------------------------------------------------
say("# Muchlinski (2010) — internal checks report")
say("")
say("Items: Muchlinski__2010_Table1 and Muchlinski__2010_Table2 (candidate M02).")
say("Values are never altered by these checks; the classification is the")
say("best-data determination (see the header of Muchlinski__2010_internal_checks.R).")

res1 <- check_table(
  table_label = "Table 1 — IOF area and cranial GM (printed pp. 450-459)",
  snapshot_file = "Muchlinski__2010_Table1_snapshot.csv",
  built_file    = "Muchlinski__2010_Table1.csv",
  measures = list(
    "IOF area" = c(mean = "IOF Mean", min = "IOF Min", max = "IOF Max", sd = "IOF SD"),
    "GM"       = c(mean = "GM Mean",  min = "GM Min",  max = "GM Max",  sd = "GM SD")),
  claims = list(species = 527, specimens = 3488),
  built_measure_map = c(
    "IOF Mean" = "infraorbital foramen area (IOF area), mean",
    "IOF Min"  = "infraorbital foramen area (IOF area), minimum",
    "IOF Max"  = "infraorbital foramen area (IOF area), maximum",
    "IOF SD"   = "infraorbital foramen area (IOF area), SD",
    "GM Mean"  = "cranial length-width geometric mean (GM), mean",
    "GM Min"   = "cranial length-width geometric mean (GM), minimum",
    "GM Max"   = "cranial length-width geometric mean (GM), maximum",
    "GM SD"    = "cranial length-width geometric mean (GM), SD"))

res2 <- check_table(
  table_label = "Table 2 — macro- and micro-vibrissa counts (printed pp. 460-464)",
  snapshot_file = "Muchlinski__2010_Table2_snapshot.csv",
  built_file    = "Muchlinski__2010_Table2.csv",
  measures = list(
    "macro-vibrissa count" = c(mean = "Macro Mean", min = "Macro Min",
                               max = "Macro Max", sd = "Macro SD"),
    "micro-vibrissa count" = c(mean = "Micro Mean", min = "Micro Min",
                               max = "Micro Max", sd = "Micro SD")),
  claims = list(species = 238, specimens = 634),
  built_measure_map = c(
    "Macro Mean" = "macro-vibrissa count, mean",
    "Macro Min"  = "macro-vibrissa count, minimum",
    "Macro Max"  = "macro-vibrissa count, maximum",
    "Macro SD"   = "macro-vibrissa count, SD",
    "Micro Mean" = "micro-vibrissa count, mean",
    "Micro Min"  = "micro-vibrissa count, minimum",
    "Micro Max"  = "micro-vibrissa count, maximum",
    "Micro SD"   = "micro-vibrissa count, SD"),
  median_advisory = TRUE)

## ---- Step 5: best-data summary ------------------------------------------------
say("")
say("================================================================")
say("## Step 5 — best-data determination (summary)")
say("================================================================")
say("Printed values stand everywhere; nothing was altered. Per table:")
for (nm in c("Table 1", "Table 2")) {
  r <- if (nm == "Table 1") res1 else res2
  say(sprintf(paste0("  %s: %d blocks checked — %d CLEAN (best data, usable at ",
                     "face value), %d FLAGGED-IMPOSSIBLE (retained as printed; ",
                     "do not use at face value — compare against another source ",
                     "first), %d FLAGGED-DOCUMENTARY (usable with the caveat ",
                     "named above)."),
              nm, sum(r$counts), r$counts[["CLEAN"]],
              r$counts[["FLAGGED-IMPOSSIBLE"]], r$counts[["FLAGGED-DOCUMENTARY"]]))
}
say("Consult the FLAGGED-IMPOSSIBLE lists above before using any block; the")
say("failed check named for each block states exactly why it cannot all be")
say("true as printed.")

report_path <- file.path(script_dir, "Muchlinski__2010_internal_checks_report.md")
writeLines(report_lines, report_path, useBytes = TRUE)
message("Internal checks complete. Report written to: ", report_path)
