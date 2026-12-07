#!/usr/bin/env Rscript
# check_label_datasets.R  --  one trait, one dataset (step 30; replaces _checks/check_trait_authority.R)
# -----------------------------------------------------------------------------
#   Rscript _checks/check_label_datasets.R [repo] [folder with compiled_long.csv.gz and datapoints.csv.gz]
#
# _keys/trait_authority.csv named, for every label, the merge folder that held its authoritative value.
# On the one route every label comes from __compiled/item_columns.csv (or __compiled/derived_traits.csv),
# so the question the key answered is now the owner's rule "one trait is served by one dataset"
# (5 December 2026, step 27; "also between two route datasets", 7 December 2026, step 29), and
# "no species-label cell is served by more than one dataset" (step 9, _keys/label_precedence.csv).
#
# Guards
#   1. ONE DATASET PER LABEL   a label served by two or more datasets needs a _keys/label_precedence.csv row
#                              for every yielding dataset (winning_dataset, yielding_dataset).
#   2. ONE DATASET PER CELL    no species and label is served by more than one dataset.
#   3. ONE DATASET PER TRAIT   a data-point trait (datapoints.csv.gz) belongs to one dataset. datapoints.R
#                              stops only where two datasets share a species (l. 650-652); this guard also
#                              reports the trait whose species happen not to overlap.
#   4. DERIVED                 every __compiled/derived_traits.csv label is served by the dataset it names,
#                              and a member_dataset names a dataset that serves the member (a fill-only row
#                              with a misspelt member_dataset would serve nothing, silently).
# Exit non-zero on failure. Run in a UTF-8 locale.
# -----------------------------------------------------------------------------
a <- commandArgs(TRUE)
## default repo: the folder above this script (as _checks/check_trait_authority.R located it, l. 38-53)
.self <- grep("^--file=", commandArgs(FALSE), value = TRUE)
repo <- normalizePath(if (length(a) >= 1) a[1] else if (length(.self)) file.path(dirname(normalizePath(sub("^--file=", "", .self[1]))), "..") else ".")
dir  <- if (length(a) >= 2) a[2] else file.path(repo, "__compiled")
invisible(Sys.setlocale("LC_ALL", "en_US.UTF-8"))
rd <- function(p) { d <- read.csv(p, colClasses = "character", check.names = FALSE, na.strings = character(0), encoding = "UTF-8")
                    names(d) <- sub("^\ufeff", "", names(d)); d }
cmp <- rd(gzfile(file.path(dir, "compiled_long.csv.gz")))
prec <- rd(file.path(repo, "_keys", "label_precedence.csv"))
fails <- character(0); add <- function(...) fails <<- c(fails, paste0(...))
show <- function(x, n = 25) paste0(paste(head(x, n), collapse = "\n    "), if (length(x) > n) paste0("\n    ... and ", length(x) - n, " more") else "")

## 1. ONE DATASET PER LABEL
vd <- unique(cmp[, c("Variable", "Dataset")])
nd <- table(vd$Variable); multi <- names(nd)[nd > 1]
bad1 <- character(0)
for (v in multi) {
  ds <- sort(vd$Dataset[vd$Variable == v]); p <- prec[prec$variable == v, , drop = FALSE]
  win <- unique(p$winning_dataset); ok <- length(win) == 1L && win %in% ds && all(setdiff(ds, win) %in% p$yielding_dataset)
  if (!ok) bad1 <- c(bad1, sprintf("%s: %s", v, paste(ds, collapse = " + ")))
}
if (length(bad1)) add("ONE DATASET PER LABEL: ", length(bad1), " label(s) served by two or more datasets without a label_precedence.csv row:\n    ", show(bad1))

## 2. ONE DATASET PER CELL
cell <- unique(cmp[, c("Variable", "Species", "Dataset")])
k <- paste(cell$Variable, cell$Species, sep = " | "); dup <- unique(k[duplicated(k)])
if (length(dup)) add("ONE DATASET PER CELL: ", length(dup), " species-label cell(s) served by more than one dataset:\n    ", show(dup))

## 3. ONE DATASET PER TRAIT (data points)
dpf <- file.path(dir, "datapoints.csv.gz")
if (file.exists(dpf)) {
  dp <- rd(gzfile(dpf)); td <- unique(dp[, c("trait", "dataset")]); nt <- table(td$trait); two <- names(nt)[nt > 1]
  if (length(two)) add("ONE DATASET PER TRAIT: ", length(two), " data-point trait(s) mapped in two or more datasets:\n    ",
                       show(vapply(two, function(t) paste0(t, ": ", paste(sort(td$dataset[td$trait == t]), collapse = " + ")), "")))
} else cat("note: no datapoints.csv.gz in ", dir, "; guard 3 not run\n", sep = "")

## 4. DERIVED
dtf <- file.path(repo, "__compiled", "derived_traits.csv")
if (file.exists(dtf)) {
  dt <- rd(dtf); if (!"member_dataset" %in% names(dt)) dt$member_dataset <- ""
  served <- paste(vd$Variable, vd$Dataset, sep = "\r")
  lab <- unique(dt[, c("label", "dataset")]); mo <- unique(dt$member[tolower(dt$member_only) == "yes"])
  nolab <- lab$label[!paste(lab$label, lab$dataset, sep = "\r") %in% served & !lab$label %in% mo]
  if (length(nolab)) add("DERIVED: ", length(nolab), " derived label(s) not served by the dataset they name:\n    ", show(nolab))
  m <- dt[nzchar(dt$member_dataset), , drop = FALSE]
  pts <- if (exists("dp")) paste(dp$trait, dp$dataset, sep = "\r") else character(0)
  nomem <- unique(paste0(m$label, " <- ", m$member, " (", m$member_dataset, ")")[!paste(m$member, m$member_dataset, sep = "\r") %in% c(served, pts)])
  if (length(nomem)) add("DERIVED: ", length(nomem), " member(s) not found in the member_dataset named:\n    ", show(nomem))
}

cat(sprintf("compiled: %d rows, %d labels (%d served by two or more datasets), %d label_precedence rows\n",
            nrow(cmp), length(nd), length(multi), nrow(prec)))
if (length(fails)) {
  for (f in fails) cat("FAIL  ", f, "\n\n", sep = "")
  stop("check_label_datasets.R: ", length(fails), " guard(s) failed.", call. = FALSE)
}
cat("PASS: one dataset per label, cell and trait; derived labels served where they say.\n")
