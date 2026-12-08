#!/usr/bin/env Rscript
# ============================================================================
# Ridgway_etal_2019_TABLE2.R -- item reader for Ridgway_etal_2019_TABLE2
#
# Reads ONLY the frozen snapshot (Ridgway_etal_2019_TABLE2_snapshot.csv,
# produced by Ridgway_etal_2019_TABLE2_snapshot.R) and writes the analysis
# CSV + the public TSV. No table value is typed in this script.
#
# Table 2 (journal p. 6): average neuron density (cells/mm3) by cortical
# layer (I, II, IIIA, IIIB, V, VI) in the anterior paralimbic lobule (APL)
# and supralimbic lobule (SLL) of four species. The snapshot's "Layer Mean"
# rows and "Area Mean" column are the table's own printed means: the layer
# cells and the two area means are emitted as data; the printed Layer Mean
# rows are NOT emitted as data (they are means over the two areas, derived
# by the paper) but are recomputed from the snapshot in `table_checks`.
# The Area Mean column likewise is the table's own mean over the six layers
# and is checked, not emitted.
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
layers <- c(L_I = "I", L_II = "II", L_IIIA = "IIIA", L_IIIB = "IIIB", L_V = "V", L_VI = "VI")

## specimen key: heading -> species / specimen / sex / brain mass.
## The four specimens are the paper's own adults; the Results text states
## the Tt, Oo and Zc compared specimens are all females (sex unstated for Dd).
specimens <- list(
  "Delphinus delphis (Brain: 783g)"      = c("Delphinus delphis",   "Dd adult", "adult", "",     783),
  "Tursiops truncatus (Brain:1,559g)"    = c("Tursiops truncatus",  "Tt adult", "adult", "female", 1559),
  "Ziphius cavirostris (Brain: 2,004g)"  = c("Ziphius cavirostris", "Zc adult", "adult", "female", 2004),
  "Orcinus orca (Brain: 6,215g)"         = c("Orcinus orca",        "Oo adult", "adult", "female", 6215)
)
stopifnot(all(snap$species_heading %in% names(specimens)))

rows <- list()
add <- function(heading, layer_label, variable, value, scope, note = "") {
  sp <- specimens[[heading]]
  rows[[length(rows) + 1L]] <<- data.frame(
    species_as_printed = sp[1], species_harmonised = sp[1], specimen = sp[2],
    life_stage = sp[3], sex = sp[4], cortical_layer = layer_label,
    variable = variable, value = value, unit = "cells/mm3", scope = scope,
    data_role = "primary", note = note, stringsAsFactors = FALSE)
}
for (i in seq_len(nrow(snap))) {
  h <- snap$species_heading[i]; area <- snap$brain_area[i]
  if (area == "Layer Mean") next  # the paper's printed means: checked below, not data
  scope <- if (area == "APL") "anterior paralimbic lobule (APL)" else "supralimbic lobule (SLL)"
  for (lc in names(layers))
    add(h, layers[[lc]], "NeuronDensity.cells_per_mm3", num(snap[[lc]][i]), scope)
  add(h, "area mean (all layers)", "NeuronDensity.cells_per_mm3", num(snap$area_mean[i]),
      scope, "the table's own printed Area Mean for this area")
}
out <- do.call(rbind, rows)
out <- out[order(out$species_as_printed, out$scope, out$cortical_layer), ]
rownames(out) <- NULL

csv_out <- file.path(folder, paste0(base, ".csv"))
utils::write.csv(out, csv_out, row.names = FALSE, quote = TRUE, fileEncoding = "UTF-8")
message("Wrote ", csv_out, "  (", nrow(out), " rows)")

## ---- table checks (in memory only; reported via message/warning) ---------
## Recompute (a) each printed Layer Mean cell as the mean of the APL and SLL
## cells above it, and (b) each printed Area Mean as the mean of its row's
## six layer cells (the Layer Mean rows' area_mean against the mean of the
## six printed layer means). Tolerance 1.5 covers integer rounding of the
## printed means. Mismatches are reported, never repaired.
chk <- list()
mk <- function(id, observed, printed, note = "") {
  d <- observed - printed
  chk[[length(chk) + 1L]] <<- data.frame(
    check_id = id, basis = "recomputed from the table's own cells",
    observed = observed, printed = printed, difference = d, tolerance = 1.5,
    status = if (abs(d) <= 1.5) "pass" else "mismatch", note = note,
    stringsAsFactors = FALSE)
}
for (h in names(specimens)) {
  sub <- snap[snap$species_heading == h, ]
  apl <- sub[sub$brain_area == "APL", ]; sll <- sub[sub$brain_area == "SLL", ]
  lm  <- sub[sub$brain_area == "Layer Mean", ]
  tag <- specimens[[h]][2]
  for (lc in names(layers))
    mk(paste0(tag, "_layermean_", layers[[lc]]),
       mean(c(num(apl[[lc]]), num(sll[[lc]]))), num(lm[[lc]]))
  for (r in list(apl, sll))
    mk(paste0(tag, "_areamean_", r$brain_area),
       mean(num(unlist(r[names(layers)]))), num(r$area_mean))
  mk(paste0(tag, "_layermean_areamean"),
     mean(num(unlist(lm[names(layers)]))), num(lm$area_mean))
}
table_checks <- do.call(rbind, chk)
for (i in which(table_checks$status != "pass"))
  warning(sprintf("Table check %s: recomputed %.2f vs printed %.0f -- kept as printed.",
                  table_checks$check_id[i], table_checks$observed[i], table_checks$printed[i]))
message(sprintf("Table checks: %d pass, %d mismatch of %d.",
                sum(table_checks$status == "pass"), sum(table_checks$status != "pass"),
                nrow(table_checks)))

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
