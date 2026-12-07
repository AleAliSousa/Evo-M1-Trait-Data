#!/usr/bin/env Rscript
# check_trait_authority.R
# -----------------------------------------------------------------------------
# Does _keys/trait_authority.csv still describe the data?
#
# The registry names, for every app-facing label, WHICH REPO FOLDER holds the
# authoritative value. It exists because authority used to be implicit: app.R's
# label_for() picks whichever spelling happens to exist among the loaded labels,
# so which merge won was a side effect of how that merge spelled its output.
#
# This script is the reason the registry will not rot. Two earlier mechanisms
# did, and both failed the same way -- quietly:
#   * variable_domain.csv drifted 38 labels behind the data; the only signal was
#     an "Unclassified" bucket in the app, which reads as a data property rather
#     than a build problem.
#   * variable_canonical.csv's `superseded_by` column reads like a declaration of
#     authority but no code consults it, so it can name a folder that does not
#     produce the label and nothing notices.
#
# Guards
#   1. COMPLETENESS  every label the app serves has a row, and every row
#                    corresponds to a label the app serves.
#   2. VALIDITY      every `authority` is a real repo folder AND is among that
#                    label's actual producers. This is the guard `superseded_by`
#                    lacks: a pointer nothing validates is a pointer that drifts.
#   3. DECIDED       no row is left at basis = NEEDS_DECISION or blank authority.
#
# Exit non-zero on failure. Run after _keys/build_trait_authority.R, under a
# UTF-8 locale (LANG=en_US.UTF-8): in the C locale four labels with non-ASCII
# characters (Hand–eye, ...µm, ...mmˆ2) compare unequal to their registry rows
# and the COMPLETENESS guard reports them as both missing and orphaned.
# -----------------------------------------------------------------------------

## Locate this script: Rscript (--file=), source() (the ofile of the innermost
## source() frame), or RStudio. getwd() was the only fallback before, so
## source()-ing from the console looked for the repo relative to the working
## directory ("Cannot find __ShinyApp/app.R at /Users/__ShinyApp/app.R").
.self_dir <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(dirname(normalizePath(sub("^--file=", "", a[1]))))
  for (fr in rev(sys.frames())) {
    of <- tryCatch(fr$ofile, error = function(e) NULL)
    if (is.character(of) && length(of) == 1L && nzchar(of) && file.exists(of))
      return(dirname(normalizePath(of)))
  }
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(dirname(normalizePath(p)))
  }
  normalizePath(getwd())
})
checks_dir <- .self_dir
repo <- normalizePath(file.path(checks_dir, ".."))
reg_path <- file.path(repo, "_keys", "trait_authority.csv")
if (!file.exists(reg_path))
  stop("FAIL: _keys/trait_authority.csv is missing. Run _keys/build_trait_authority.R.")

reg <- read.csv(reg_path, stringsAsFactors = FALSE, check.names = FALSE,
                colClasses = "character", encoding = "UTF-8")
# build_trait_authority.R writes the registry with a UTF-8 BOM, which read.csv
# keeps as part of the first column name ("\ufefflabel"). Without this strip
# reg$label is NULL and the validity loop below dies with "missing value where
# TRUE/FALSE needed" instead of checking anything (seen 2026-10-20).
names(reg) <- sub("^\ufeff", "", names(reg))

# Rebuild the label -> producer map from the app's own loader, so the check can
# never pass against a stale idea of what the app serves.
app_file <- file.path(repo, "__ShinyApp", "app.R")
src <- readLines(app_file, warn = FALSE)
cut <- grep("^shinyApp\\(", src)
if (length(cut) != 1) stop("FAIL: expected one top-level shinyApp( call in app.R.")
suppressPackageStartupMessages({library(shiny); library(bslib); library(DT); library(ggplot2)})
app_env <- new.env(parent = globalenv())
owd <- setwd(file.path(repo, "__ShinyApp")); on.exit(setwd(owd), add = TRUE)
if (!nzchar(Sys.getenv("EVOM1_SOURCE"))) Sys.setenv(EVOM1_SOURCE = "local")
eval(parse(text = paste(src[seq_len(cut - 1)], collapse = "\n")), envir = app_env)
setwd(owd)
compiled <- get("compiled", envir = app_env)

DS <- c("Brain-structure volumes"="__compiled/item_columns.csv","Cell counts"="__compiled/item_columns.csv",  # data points since step 29
        "Cell counts (histology)"="__compiled/item_columns.csv",
        "EvoM1 traits"="____EvoM1_TraitTable (melted)","Body & ecology"="__merging_body_ecology",
        "Body"="__compiled/item_columns.csv",  # data points since step 26
        "Ecology"="__compiled/item_columns.csv",  # data points since step 19
        "Brain mass"="__compiled/item_columns.csv",  # data points since step 28
        "Combined brain size"="__compiled/derived_traits.csv",  # a derived trait since step 28
        "Behaviour"="__compiled/item_columns.csv",  # data points since step 24
       
        "Brain-part weights"="__compiled/item_columns.csv","Endocranial volume"="__compiled/item_columns.csv",  # data points since step 25
        "Cerebellar folding"="__compiled/item_columns.csv",  # data points since step 16
        "Postcranial & limb function"="__compiled/item_columns.csv",  # data points since step 23
        "Cerebral metabolic rate"="__compiled/item_columns.csv","Grey-level index"="__compiled/item_columns.csv",
        "Cortical areas & surfaces"="__compiled/item_columns.csv",  # data points since step 25
        "Cortical layer thickness"="__compiled/item_columns.csv",
        "Fossil brain glucose"="__compiled/item_columns.csv",  # data points since step 25
        "Gyrification (GI)"="__compiled/item_columns.csv",
        "Sensory performance"="__compiled/item_columns.csv",  # data points since step 25
        "Cell type, size & morphology"="__compiled/item_columns.csv",  # data points since step 23
        "Life history"="__compiled/item_columns.csv",  # data points since step 27 (the map lacked the dataset)
        "Supplementary sources"="__compiled/item_columns.csv",
        "Additional published datasets"="__compiled/item_columns.csv",  # data points since step 27
        "Sleep & torpor"="__compiled/item_columns.csv","Cerebral surface & folding (MRI)"="__compiled/item_columns.csv",  # added 2026-11-23
        "Taste performance"="__compiled/item_columns.csv",  # data points since step 24
        "Social composition, mirror tests & play"="__compiled/item_columns.csv",  # data points since step 24
        "Claustrum & cerebellar anatomy"="__compiled/item_columns.csv")
pairs <- unique(compiled[, c("Variable", "Dataset")])
pairs$folder <- unname(DS[pairs$Dataset])
producers <- split(pairs$folder, pairs$Variable)
app_labels <- names(producers)

fails <- character(0)
add <- function(...) fails <<- c(fails, paste0(...))

## 1. COMPLETENESS
missing <- setdiff(app_labels, reg$label)
if (length(missing))
  add("COMPLETENESS: ", length(missing), " label(s) the app serves have no authority row:\n    ",
      paste(head(missing, 20), collapse = "\n    "),
      if (length(missing) > 20) paste0("\n    ... and ", length(missing) - 20, " more") else "")
orphan <- setdiff(reg$label, app_labels)
if (length(orphan))
  add("COMPLETENESS: ", length(orphan), " registry row(s) name a label the app no longer serves:\n    ",
      paste(head(orphan, 20), collapse = "\n    "),
      "\n  (a vetoed or renamed label -- regenerate, or remove the row deliberately)")

## 2. VALIDITY
known_folders <- c(unname(DS))
bad_folder <- reg[nzchar(reg$authority) & !(reg$authority %in% known_folders), ]
if (nrow(bad_folder))
  add("VALIDITY: ", nrow(bad_folder), " row(s) name an authority that is not a known producer folder:\n    ",
      paste(unique(paste0(bad_folder$label, " -> ", bad_folder$authority)), collapse = "\n    "))
not_producer <- character(0)
for (i in seq_len(nrow(reg))) {
  lab <- reg$label[i]; auth <- reg$authority[i]
  if (!nzchar(auth) || !(lab %in% app_labels)) next
  if (!(auth %in% producers[[lab]]))
    not_producer <- c(not_producer, paste0(lab, " -> ", auth,
                      "  (actual producers: ", paste(sort(unique(producers[[lab]])), collapse = ", "), ")"))
}
if (length(not_producer))
  add("VALIDITY: ", length(not_producer), " row(s) name an authority that does not produce that label:\n    ",
      paste(not_producer, collapse = "\n    "))

## 3. DECIDED
undecided <- reg[!nzchar(reg$authority) | reg$basis == "NEEDS_DECISION", ]
if (nrow(undecided))
  add("DECIDED: ", nrow(undecided), " row(s) still need a decision:\n    ",
      paste(undecided$label, collapse = "\n    "))
bad_basis <- setdiff(unique(reg$basis),
                     c("auto_single_producer", "adopted_from_variable_canonical",
                       "adjudicated", "NEEDS_DECISION"))
if (length(bad_basis))
  add("DECIDED: unknown basis value(s): ", paste(bad_basis, collapse = ", "))

cat("trait_authority.csv: ", nrow(reg), " rows | app labels: ", length(app_labels), "\n", sep = "")
print(table(reg$basis))
if (length(fails)) {
  cat("\n", strrep("-", 70), "\n", sep = "")
  for (f in fails) cat("FAIL  ", f, "\n\n", sep = "")
  stop("check_trait_authority.R: ", length(fails), " guard(s) failed.")
}
cat("\nPASS: every app label has a valid, decided authority.\n")
