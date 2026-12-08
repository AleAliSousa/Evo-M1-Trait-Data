#!/usr/bin/env Rscript
# check_label_renames.R  --  the register of renamed and retired labels agrees with the served table (step 34)
# -----------------------------------------------------------------------------
#   Rscript _checks/check_label_renames.R [repo] [folder with compiled_long.csv.gz (and datapoints.csv.gz)]
#           [--before=FOLDER] [--no-datapoints]
#
# __compiled/label_renames.csv is a hand-kept input (made with __compiled/make_label_renames.py; the build never
# rewrites it). Each row names a label that is no longer served (old_label) and what serves the trait now:
#   kind rename / folded   new_label                      (same data under a new name / pooled into it)
#   kind retired_copy      replaced_by                    (a label of the table, or 'derived: A + B')
# Both apps accept an old name and resolve it through this file, so a row that points at nothing is a broken promise.
#
# Guards (the check fails if one fails)
#   1. FORMAT        the columns, a known kind, an integer step, an ISO date; one row per old label; a rename or
#                    folded row has a new_label, a retired_copy row has a replaced_by and no new_label.
#   2. OLD ABSENT    no old_label is served: not as a Variable (or Variable_raw) of compiled_long.csv.gz, not as a trait of
#                    datapoints.csv.gz (--no-datapoints skips the second).
#   3. NEW PRESENT   every new_label, every replaced_by (and each part of 'derived: A + B') is served, directly or
#                    through the chain of the register (a replaced_by that is itself an old_label is followed).
#   4. COLLISIONS    new_label differs from old_label; no two rename rows give the same new_label (two traits would
#                    be merged by a name); no chain loops; with --before=FOLDER (the table before the step) a
#                    rename's new_label was not already served there (a rename must not merge into a label).
# Exit non-zero on failure. Run in a UTF-8 locale. Reads only; writes nothing.
# -----------------------------------------------------------------------------
a <- commandArgs(TRUE); flags <- a[grepl("^--", a)]; pos <- a[!grepl("^--", a)]
.self <- grep("^--file=", commandArgs(FALSE), value = TRUE)
repo <- normalizePath(if (length(pos) >= 1) pos[1] else if (length(.self)) file.path(dirname(normalizePath(sub("^--file=", "", .self[1]))), "..") else ".")
dir  <- if (length(pos) >= 2) pos[2] else file.path(repo, "__compiled")
before <- sub("^--before=", "", flags[grepl("^--before=", flags)]); before <- if (length(before)) before[1] else ""
use_dp <- !("--no-datapoints" %in% flags)
invisible(Sys.setlocale("LC_ALL", "en_US.UTF-8"))
rd <- function(p) { d <- read.csv(p, colClasses = "character", check.names = FALSE, na.strings = character(0), encoding = "UTF-8")
                    names(d) <- sub("^\ufeff", "", names(d)); d }
col <- function(p, name) {   # one column of a (gz) csv, read without the others
  h <- names(read.csv(p, nrows = 1, check.names = FALSE)); cc <- ifelse(h == name, "character", "NULL")
  x <- read.csv(p, colClasses = cc, check.names = FALSE, na.strings = character(0), encoding = "UTF-8"); x[[1]] }
fails <- character(0); add <- function(...) fails <<- c(fails, paste0(...))
show <- function(x, n = 25) paste0(paste(head(x, n), collapse = "\n    "), if (length(x) > n) paste0("\n    ... and ", length(x) - n, " more") else "")
regf <- file.path(repo, "__compiled", "label_renames.csv")
if (!file.exists(regf)) { cat("FAIL  __compiled/label_renames.csv does not exist\n"); quit(status = 1, save = "no") }
reg <- rd(regf)
COLS <- c("old_label", "new_label", "step", "kind", "reason", "replaced_by", "date")

## 1. FORMAT
if (!identical(names(reg), COLS)) add("FORMAT: columns are ", paste(names(reg), collapse = ","), "; expected ", paste(COLS, collapse = ","))
if (identical(names(reg), COLS)) {
  bad <- character(0)
  bk <- !reg$kind %in% c("rename", "retired_copy", "folded"); if (any(bk)) bad <- c(bad, paste0("unknown kind: ", reg$old_label[bk]))
  bs <- !grepl("^[0-9]+$", reg$step); if (any(bs)) bad <- c(bad, paste0("step is not an integer: ", reg$old_label[bs]))
  bd <- !grepl("^[0-9]{4}-[0-9]{2}-[0-9]{2}$", reg$date); if (any(bd)) bad <- c(bad, paste0("date is not ISO: ", reg$old_label[bd]))
  b0 <- !nzchar(reg$old_label) | !nzchar(reg$reason); if (any(b0)) bad <- c(bad, paste0("empty old_label or reason in row ", which(b0)))
  b1 <- reg$kind %in% c("rename", "folded") & (!nzchar(reg$new_label) | nzchar(reg$replaced_by)); if (any(b1)) bad <- c(bad, paste0("rename/folded needs new_label and no replaced_by: ", reg$old_label[b1]))
  b2 <- reg$kind == "retired_copy" & (nzchar(reg$new_label) | !nzchar(reg$replaced_by)); if (any(b2)) bad <- c(bad, paste0("retired_copy needs replaced_by and no new_label: ", reg$old_label[b2]))
  dup <- unique(reg$old_label[duplicated(reg$old_label)]); if (length(dup)) bad <- c(bad, paste0("old_label twice: ", dup))
  if (length(bad)) add("FORMAT: ", length(bad), " problem(s):\n    ", show(bad))
}
if (length(fails) == 0L) {
  cmp_f <- file.path(dir, "compiled_long.csv.gz")
  served <- unique(col(cmp_f, "Variable"))
  pts <- character(0)
  dpf <- file.path(dir, "datapoints.csv.gz")
  if (use_dp && file.exists(dpf)) pts <- unique(col(dpf, "trait"))
  else if (use_dp) cat("note: no datapoints.csv.gz in ", dir, "; the data-point half of guard 2 not run\n", sep = "")
  ## 2. OLD ABSENT
  s2 <- reg$old_label[reg$old_label %in% served]
  if (length(s2)) add("OLD ABSENT: ", length(s2), " registered old label(s) are still served in compiled_long.csv.gz:\n    ", show(s2))
  hdr <- names(read.csv(cmp_f, nrows = 1, check.names = FALSE))
  if ("Variable_raw" %in% hdr) {
    s2r <- reg$old_label[reg$old_label %in% unique(col(cmp_f, "Variable_raw"))]
    if (length(s2r)) add("OLD ABSENT: ", length(s2r), " registered old label(s) are still in the Variable_raw column of compiled_long.csv.gz:\n    ", show(s2r))
  }
  p2 <- reg$old_label[reg$old_label %in% pts]
  if (length(p2)) add("OLD ABSENT: ", length(p2), " registered old label(s) are still a trait of datapoints.csv.gz:\n    ", show(p2))
  ## 3. NEW PRESENT (through the chain)
  nxt <- as.character(ifelse(nzchar(reg$new_label), reg$new_label, reg$replaced_by)); names(nxt) <- reg$old_label
  end_of <- function(x) { seen <- x; while (x %in% names(nxt)) { x <- nxt[[x]]; if (x %in% seen) return(NA_character_); seen <- c(seen, x) }; x }
  derived <- startsWith(nxt, "derived:")
  parts <- lapply(seq_along(nxt), function(i) if (derived[i]) trimws(strsplit(sub("^derived:\\s*", "", nxt[i]), " \\+ ")[[1]]) else nxt[i])
  miss <- character(0); loops <- character(0)
  for (i in seq_along(parts)) for (p in parts[[i]]) {
    e <- end_of(p)
    if (is.na(e)) loops <- c(loops, paste0(reg$old_label[i], " -> ", p))
    else if (!e %in% served) miss <- c(miss, paste0(reg$old_label[i], " -> ", p, if (!identical(e, p)) paste0(" -> ", e) else "", "  (not served)"))
  }
  if (length(miss)) add("NEW PRESENT: ", length(miss), " registered target(s) are not served:\n    ", show(miss))
  ## 4. COLLISIONS
  same <- reg$old_label[nzchar(reg$new_label) & reg$new_label == reg$old_label]
  if (length(same)) add("COLLISIONS: new_label equals old_label: ", show(same))
  rn <- reg[reg$kind == "rename", , drop = FALSE]; d <- unique(rn$new_label[duplicated(rn$new_label)])
  if (length(d)) add("COLLISIONS: ", length(d), " new_label(s) given to two or more old labels (two traits would merge under one name):\n    ",
                     show(vapply(d, function(x) paste0(x, " <- ", paste(rn$old_label[rn$new_label == x], collapse = " | ")), "")))
  if (length(loops)) add("COLLISIONS: chain loops:\n    ", show(loops))
  if (nzchar(before)) {
    bf <- unique(col(file.path(before, "compiled_long.csv.gz"), "Variable"))
    m <- rn$old_label[rn$new_label %in% bf]
    if (length(m)) add("COLLISIONS: ", length(m), " rename(s) whose new_label was already served before the step (the rename would merge into it):\n    ",
                       show(paste0(m, " -> ", rn$new_label[match(m, rn$old_label)])))
  }
  tb <- table(paste0("step ", reg$step, " ", reg$kind))
  cat(sprintf("register: %d rows (%s); table: %d labels%s\n", nrow(reg), paste(names(tb), as.integer(tb), collapse = "; "),
              length(served), if (length(pts)) sprintf(", %d data-point traits", length(pts)) else ""))
}
if (length(fails)) {
  for (f in fails) cat("FAIL  ", f, "\n\n", sep = "")
  stop("check_label_renames.R: ", length(fails), " guard(s) failed.", call. = FALSE)
}
cat("PASS  check_label_renames.R: every old label is gone, every target is served, no collision.\n")
