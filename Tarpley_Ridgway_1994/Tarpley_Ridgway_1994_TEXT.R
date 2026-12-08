#!/usr/bin/env Rscript
# ============================================================================
# Tarpley_Ridgway_1994_TEXT.R -- item reader for Tarpley_Ridgway_1994_TEXT
#
# Reads ONLY the frozen constructed snapshot
# (Tarpley_Ridgway_1994_TEXT_snapshot.csv, produced by
# Tarpley_Ridgway_1994_TEXT_snapshot.R) and writes the analysis CSV + the
# public TSV. No value is typed in this script.
#
# Running text (journal p. 160): the sex-specific means for Tursiops
# truncatus (5 females, 10 males -- the Table 1 specimens) of the CCA/BM
# ratio, of brain mass and of corpus callosum area, printed only in the
# text. Long format: one row per sex x measure. data_role = primary
# (the authors' own published summaries of their own specimens). The
# printed test result for the ratio comparison (p = 0.7226) is carried
# in the ratio rows' notes. No table checks apply inside this item: its
# snapshot holds statements, not a table; the six means were verified
# against the Table 1 individuals at build time (see the item README).
# ============================================================================

.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  ## sourced by the dataset builder (sys.source): locate via the calling frame
  fr <- sys.frames()
  for (k in rev(seq_along(fr))) {
    of <- tryCatch(fr[[k]]$ofile, error = function(e) NULL)
    if (is.character(of) && length(of) == 1L && file.exists(of)) return(normalizePath(of))
  }
  stop("Run with Rscript file.R, or open in RStudio and click Source (save first).", call. = FALSE)
})
folder <- paper_dir <- dirname(.sp)
item_name <- table_name <- tools::file_path_sans_ext(basename(.sp))
base <- dataset_root <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})
setwd(folder)

snapshot_csv   <- file.path(paper_dir, paste0(table_name, "_snapshot.csv"))
final_csv      <- file.path(paper_dir, paste0(table_name, ".csv"))
readme_xlsx    <- file.path(dataset_root, "__ReadMe.xlsx")
public_tsv_dir <- file.path(dataset_root, "__Public", "comparative-data")

## ---- 1. read the frozen snapshot -------------------------------------------
snap <- utils::read.csv(snapshot_csv, colClasses = "character", check.names = FALSE,
                        na.strings = character(0), encoding = "UTF-8")
names(snap)[1] <- sub("^\ufeff", "", names(snap)[1])
stopifnot(identical(names(snap), c("record_id", "sex", "quantity",
                                   "value_as_printed", "source_wording", "locator")))

num <- function(x) suppressWarnings(as.numeric(gsub(",", "", x, fixed = TRUE)))
value_of <- function(x) num(sub(" (g|mm2)$", "", x))

variable_of <- c(
  "CCA/BM ratio, sex mean"                    = "CorpusCallosum_BrainMassRatio_Mean.mm2_per_g",
  "Brain mass, sex mean"                      = "WholeBrain_Mass_Mean.g",
  "Corpus callosum area (CCA), sex mean"      = "CorpusCallosum_MidsagittalArea_Mean.mm2"
)
unit_of <- c(
  "CCA/BM ratio, sex mean"                    = "mm2/g",
  "Brain mass, sex mean"                      = "g",
  "Corpus callosum area (CCA), sex mean"      = "mm2"
)

rows <- list()
for (i in seq_len(nrow(snap))) {
  q <- snap$quantity[i]
  n_lab <- if (snap$sex[i] == "male") "10 males" else "5 females"
  note <- paste0("sex mean over the Table 1 specimens (", n_lab, "); text only, journal p. 160")
  if (q == "CCA/BM ratio, sex mean")
    note <- paste0(note, "; printed test of the sex difference: p = 0.7226 (not significant)")
  rows[[length(rows) + 1L]] <- data.frame(
    species_as_printed = "Tursiops truncatus",
    species_harmonised = "Tursiops truncatus",
    specimen = "", sex = snap$sex[i],
    variable = unname(variable_of[q]),
    value = value_of(snap$value_as_printed[i]),
    unit = unname(unit_of[q]),
    scope = "species sex mean (text statement)",
    data_role = "primary", note = note,
    stringsAsFactors = FALSE)
}

final.dataframe <- do.call(rbind, rows)
final.dataframe <- final.dataframe[order(final.dataframe$sex, final.dataframe$variable), ]
row.names(final.dataframe) <- NULL

## ---- 2. table checks ---------------------------------------------------------
table_checks <- data.frame(
  check_id = character(0), basis = character(0), observed = numeric(0),
  printed = numeric(0), difference = numeric(0), tolerance = numeric(0),
  status = character(0), note = character(0), stringsAsFactors = FALSE)
message("Table checks: none apply (constructed text snapshot; the six means were ",
        "verified against the Table 1 individuals at build time -- see README).")

## ---- 3. write the analysis CSV and the public TSV ---------------------------
utils::write.csv(final.dataframe, final_csv, row.names = FALSE)
message("Wrote ", final_csv, "  (", nrow(final.dataframe), " rows)")

if (!is.na(dataset_root) && requireNamespace("readxl", quietly = TRUE)) {
  filecodes <- readxl::read_excel(readme_xlsx, sheet = "Sheet1")
  item_encoded <- filecodes[["Item encoded"]][match(table_name, filecodes[["Item name"]])]
  if (length(item_encoded) != 1L || is.na(item_encoded) || !nzchar(item_encoded)) {
    warning("No 'Item encoded' found for '", table_name, "' in __ReadMe.xlsx; TSV copy skipped.")
  } else {
    dir.create(public_tsv_dir, recursive = TRUE, showWarnings = FALSE)
    tsv_path <- file.path(public_tsv_dir, paste0(item_encoded, ".tsv"))
    utils::write.table(final.dataframe, file = tsv_path, sep = "\t", row.names = FALSE)
    message("Wrote ", tsv_path)
  }
} else {
  warning("Repo root / readxl unavailable; public TSV skipped (registry lookup needs __ReadMe.xlsx).")
}
