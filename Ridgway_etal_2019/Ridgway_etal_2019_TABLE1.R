#!/usr/bin/env Rscript
# ============================================================================
# Ridgway_etal_2019_TABLE1.R -- item reader for Ridgway_etal_2019_TABLE1
#
# Reads ONLY the frozen snapshot (Ridgway_etal_2019_TABLE1_snapshot.csv,
# produced by Ridgway_etal_2019_TABLE1_snapshot.R) and writes the analysis
# CSV + the public TSV. No table value is typed in this script.
#
# Table 1 (journal p. 5): neuron and neuroglia soma area (um2) and diameter
# (um) in the anterior paralimbic lobule (APL) and supralimbic lobule (SLL),
# for five specimens (Delphinus delphis, Tursiops truncatus, Ziphius
# cavirostris, Orcinus orca adult, Orcinus orca neonate). The heading's
# parenthetical is the specimen's brain mass (g), carried as its own
# variable. The neonate's neuroglia cells are printed "--" and emit no rows.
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
folder <- dirname(.sp); setwd(folder)
item_name <- sub("\\.R$", "", basename(.sp))
base  <- item_name
paper <- basename(folder)
locus <- sub(paste0("^", paper, "_"), "", item_name)

snap_file <- file.path(folder, paste0(base, "_snapshot.csv"))
if (!file.exists(snap_file)) stop("Frozen snapshot not found: ", snap_file,
  " -- run ", base, "_snapshot.R first.")
snap <- utils::read.csv(snap_file, colClasses = "character", check.names = FALSE,
                        na.strings = character(0), encoding = "UTF-8")
names(snap)[1] <- sub("^\ufeff", "", names(snap)[1])

num <- function(x) suppressWarnings(as.numeric(gsub(",", "", x, fixed = TRUE)))

## specimen key: heading -> species / specimen / life stage / sex.
## Sex: the Results text states the Tt, Kb, Oo and Zc specimens compared in
## Figs 3-4 are all females; the adult Oo, Zc and Tt of this table are those
## specimens. Sex is not stated for Dd or for the Oo neonate (left blank).
specimens <- list(
  "Delphinus delphis (783)"        = c("Delphinus delphis",   "Dd adult",   "adult",   ""),
  "Tursiops truncatus (1,559)"     = c("Tursiops truncatus",  "Tt adult",   "adult",   "female"),
  "Ziphius cavirostris (2,004)"    = c("Ziphius cavirostris", "Zc adult",   "adult",   "female"),
  "Orcinus orca adult (6,215)"     = c("Orcinus orca",        "Oo adult",   "adult",   "female"),
  "Orcinus orca neonate (3,292)"   = c("Orcinus orca",        "Oo neonate", "neonate", "")
)
brain_mass <- c("Delphinus delphis (783)" = 783, "Tursiops truncatus (1,559)" = 1559,
                "Ziphius cavirostris (2,004)" = 2004, "Orcinus orca adult (6,215)" = 6215,
                "Orcinus orca neonate (3,292)" = 3292)
stopifnot(all(snap$species_heading %in% names(specimens)))

rows <- list()
add <- function(heading, area, variable, value, unit, scope, note = "") {
  sp <- specimens[[heading]]
  rows[[length(rows) + 1L]] <<- data.frame(
    species_as_printed = sp[1], species_harmonised = sp[1], specimen = sp[2],
    life_stage = sp[3], sex = sp[4], brain_area = area, variable = variable,
    value = value, unit = unit, scope = scope, data_role = "primary",
    note = note, stringsAsFactors = FALSE)
}
for (i in seq_len(nrow(snap))) {
  h <- snap$species_heading[i]; area <- snap$brain_area[i]
  scope <- if (area == "Anterior Paralimbic Lobule") "anterior paralimbic lobule (APL)" else "supralimbic lobule (SLL)"
  add(h, area, "WholeBrain_Mass.g", brain_mass[[h]], "g", "whole brain",
      "brain mass printed in the table's species heading")
  add(h, area, "Neuron_SomaArea.um2", num(snap$neuron_area[i]), "um2", scope)
  add(h, area, "Neuron_SomaDiameter.um", num(snap$neuron_diameter[i]), "um", scope)
  if (snap$neuroglia_area[i] != "--") {
    add(h, area, "Neuroglia_SomaArea.um2", num(snap$neuroglia_area[i]), "um2", scope)
    add(h, area, "Neuroglia_SomaDiameter.um", num(snap$neuroglia_diameter[i]), "um", scope)
  }
}
out <- do.call(rbind, rows)
out <- out[order(out$species_as_printed, out$brain_area, out$variable), ]
rownames(out) <- NULL

csv_out <- file.path(folder, paste0(base, ".csv"))
utils::write.csv(out, csv_out, row.names = FALSE, quote = TRUE, fileEncoding = "UTF-8")
message("Wrote ", csv_out, "  (", nrow(out), " rows)")

## ---- table checks (in memory only; reported via message/warning) ---------
## Table 1 supplies no internal arithmetic of its own (no printed means or
## totals), so there is nothing to recompute; the frame records that.
table_checks <- data.frame(
  check_id = "T1_internal_relations", basis = "Table 1 prints no means, totals or derived values",
  observed = NA_real_, printed = NA_real_, difference = NA_real_, tolerance = NA_real_,
  status = "not_evaluable", note = "no internal arithmetic relation exists in Table 1 to recompute",
  stringsAsFactors = FALSE)

## ---- public TSV -------------------------------------------------------------
repo_root <- folder
repeat {
  parent <- dirname(repo_root)
  if (file.exists(file.path(repo_root, "__ReadMe.xlsx")) || parent == repo_root) break
  repo_root <- parent
}
tsv_done <- FALSE
if (file.exists(file.path(repo_root, "__ReadMe.xlsx")) &&
    requireNamespace("readxl", quietly = TRUE)) {
  reg <- tryCatch(readxl::read_excel(file.path(repo_root, "__ReadMe.xlsx"), sheet = "Sheet1"),
                  error = function(e) NULL)
  enc_col <- "Item encoded"; name_col <- "Item name"
  if (!is.null(reg) && all(c(enc_col, name_col) %in% names(reg))) {
    hit <- which(reg[[name_col]] == item_name)
    if (length(hit) == 1L) {
      enc <- reg[[enc_col]][hit]
      tsv_path <- file.path(repo_root, "__Public", "comparative-data", paste0(enc, ".tsv"))
      dir.create(dirname(tsv_path), showWarnings = FALSE, recursive = TRUE)
      utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE, quote = TRUE,
                         fileEncoding = "UTF-8")
      message("Wrote ", tsv_path)
      tsv_done <- TRUE
    }
  }
}
if (!tsv_done) warning("Repo root / readxl unavailable; public TSV skipped (registry lookup needs __ReadMe.xlsx).")
