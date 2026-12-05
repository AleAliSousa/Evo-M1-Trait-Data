## Kooijmans_etal_2020_Figure7.R -- frozen Figure 7 snapshot -> analysis CSV + table checks + public TSV
##
## Kooijmans, R. N., Sierhuis, W., Self, M. W., & Roelfsema, P. R. (2020). A quantitative comparison of inhibitory
## interneuron size and distribution between mouse and macaque V1, using calcium-binding proteins. Cerebral Cortex
## Communications, 1(1), tgaa068. https://doi.org/10.1093/texcom/tgaa068 (open access, CC BY 4.0; PMC8152890)
##
## ITEM: Figure 7 (PDF p. 10), violin plots of soma diameter (um): A per CBP (species pooled), B per CBP x species,
## C per CBP x species x layer. One analysis row per violin: the mean (horizontal line) and the drawn extents (violin
## tips; plot extents, not data minima or maxima).
## SNAPSHOT: Kooijmans_etal_2020_Figure7_snapshot.csv (built by Kooijmans_etal_2020_Figure7_snapshot.R from located
## pixels in reference_tables/). This reader reads ONLY that snapshot.
## Built 2026-12-05 by Microsoft Copilot (AI assistant). R NOT RUN in that session: the committed CSV and public TSV
## were written by a Python mirror of this reader. Run it from a clean R session to confirm.

## 0. PATHS (no setwd) -----------------------------------------------------------
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or source() the saved file.", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))   # "Kooijmans_etal_2020_Figure7"
base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})
snapshot_csv <- file.path(folder, paste0(item_name, "_snapshot.csv"))
final_csv    <- file.path(folder, paste0(item_name, ".csv"))
tsv_dir      <- if (!is.na(base)) file.path(base, "__Public", "comparative-data") else NA
invisible(Sys.setlocale("LC_CTYPE", "en_US.UTF-8"))
if (!file.exists(snapshot_csv)) stop("Frozen snapshot missing: ", basename(snapshot_csv),
  " (run Kooijmans_etal_2020_Figure7_snapshot.R).", call. = FALSE)
suppressPackageStartupMessages(library(readxl))

## 1. FROZEN INPUT ----------------------------------------------------------------
snapshot <- utils::read.csv(snapshot_csv, colClasses = "character", na.strings = character(),
  check.names = FALSE, fileEncoding = "UTF-8")
expected_cols <- c("record_id", "row_type", "panel", "cbp_as_printed", "species_as_printed", "layer_as_printed",
  "mean_um_read", "top_extent_um_read", "bottom_extent_um_read", "source_x_px", "mean_y_px", "top_tip_y_px",
  "bottom_tip_y_px", "mean_reading_halfwidth_um", "extent_reading_halfwidth_um", "note")
if (!identical(names(snapshot), expected_cols)) stop("Snapshot header differs.", call. = FALSE)
d <- snapshot[snapshot$row_type == "data", , drop = FALSE]
if (nrow(d) != 39L) stop("Expected 39 data rows (3 + 6 + 30 violins).", call. = FALSE)
numv <- function(x) suppressWarnings(ifelse(nzchar(x), as.numeric(x), NA_real_))

## 2. ANALYSIS TABLE ---------------------------------------------------------------
## Mus musculus is assigned (C57BL/6 mice; no binomial printed); Macaca mulatta is printed in the Methods.
## Panel A pools both species (Species empty). The size-analysis N equals the single-labelled cells (text item checks),
## so PV-IR, CB-IR and CR-IR are presumably PV only, CB only and CR only.
value <- numv(d$mean_um_read)
hw    <- numv(d$mean_reading_halfwidth_um)
sp    <- d$species_as_printed
final.dataframe <- data.frame(
  record_id = sprintf("r%04d", seq_len(nrow(d))), snapshot_record = d$record_id, panel = d$panel,
  cbp_as_published = d$cbp_as_printed, cell_class = paste0(d$cbp_as_printed, "-IR"),
  Species = unname(c("Mouse" = "Mus musculus", "Macaque" = "Macaca mulatta")[sp]),
  species_as_published = ifelse(nzchar(sp), sp, NA_character_),
  strain = ifelse(sp == "Mouse", "C57BL/6", NA_character_), cortical_area = "V1",
  layer = ifelse(nzchar(d$layer_as_printed), d$layer_as_printed, NA_character_),
  measure = "soma_diameter", statistic = "mean (horizontal line)", value = value, unit = "um",
  reading_halfwidth = hw, reading_low = value - hw, reading_high = value + hw,
  plot_extent_top = numv(d$top_extent_um_read), plot_extent_bottom = numv(d$bottom_extent_um_read),
  extent_reading_halfwidth = numv(d$extent_reading_halfwidth_um),
  observation_level = ifelse(!nzchar(sp), "cells of both species pooled",
    paste0("cells of the species pooled (2 animals)", ifelse(nzchar(d$layer_as_printed), ", one layer", ""))),
  uncertainty_type = "none plotted (violin = distribution; extents are plot extents, not data minima or maxima)",
  flag = ifelse(nzchar(d$note), d$note, NA_character_),
  extraction = "digitised from the native PDF bitmap (mean-bar centre; violin outline tips); approximate",
  source = item_name, stringsAsFactors = FALSE, row.names = NULL)

## 3. TABLE CHECKS (in-figure relations; values are never changed; not written to a file) ------------
tc <- list()
add_check <- function(id, basis, observed, printed, tolerance, note = "", status = NULL) {
  difference <- observed - printed
  if (is.null(status)) status <- if (is.na(difference)) "not_evaluable" else
    if (abs(difference) <= tolerance + 1e-9) "pass" else "mismatch"
  tc[[length(tc) + 1L]] <<- data.frame(check_id = id, basis = basis, observed = observed, printed = printed,
    difference = difference, tolerance = tolerance, status = status, note = note, stringsAsFactors = FALSE)
}
for (cbp in c("PV", "CB", "CR")) {
  ## 3a. a pooled mean lies between the two species means
  a <- which(d$panel == "A" & d$cbp_as_printed == cbp)
  b <- which(d$panel == "B" & d$cbp_as_printed == cbp)
  add_check(paste0("pooled_between_species_", cbp),
    sprintf("Fig 7 %s: panel A pooled mean within the panel B mouse and macaque means", cbp),
    value[a], (value[b[1]] + value[b[2]]) / 2, abs(value[b[1]] - value[b[2]]) / 2 + hw[a] + max(hw[b]),
    "printed = midpoint of the two species means; tolerance = half their distance + reading half-widths")
  ## 3b. a species mean lies within the range of its layer means
  for (i in b) {
    c5 <- which(d$panel == "C" & d$cbp_as_printed == cbp & sp == sp[i])
    lo <- min(value[c5]); hi <- max(value[c5])
    add_check(sprintf("species_within_layers_%s_%s", cbp, sp[i]),
      sprintf("Fig 7 %s %s: panel B mean within the range of its 5 panel C layer means", cbp, sp[i]),
      value[i], (lo + hi) / 2, (hi - lo) / 2 + hw[i] + max(hw[c5]),
      "printed = midpoint of the lowest and highest layer means; tolerance = half that range + reading half-widths")
  }
}
## 3c. every mean line lies between the tips of its violin
top <- numv(d$top_extent_um_read); bot <- numv(d$bottom_extent_um_read)
for (i in seq_len(nrow(d))) {
  lab <- if (nzchar(sp[i])) sp[i] else "pooled"
  id <- sprintf("mean_within_extent_%s_%s_%s_%s", d$panel[i], d$cbp_as_printed[i], lab, gsub("/", "", d$layer_as_printed[i]))
  basis <- sprintf("Fig 7 %s %s %s %s: mean line between the violin tips", d$panel[i], d$cbp_as_printed[i], lab,
    d$layer_as_printed[i])
  if (is.na(top[i]) || is.na(bot[i])) {
    add_check(id, basis, value[i], NA_real_, NA_real_, "a violin tip was not read", status = "not_evaluable")
    next
  }
  add_check(id, basis, value[i], (top[i] + bot[i]) / 2, (top[i] - bot[i]) / 2 + hw[i],
    "printed = midpoint of the two tips; tolerance = half the extent + reading half-width")
}
table_checks <- do.call(rbind, tc)
message("Table checks: ", sum(table_checks$status == "pass"), " pass, ", sum(table_checks$status == "mismatch"),
  " mismatch, ", sum(table_checks$status == "not_evaluable"), " not evaluable (of ", nrow(table_checks), ")")
if (any(table_checks$status == "mismatch")) {
  print(table_checks[table_checks$status == "mismatch", ], row.names = FALSE)
  warning(sum(table_checks$status == "mismatch"), " Figure 7 table check(s) differ beyond the reading half-widths; ",
    "values kept as read.", call. = FALSE)
}

## 4. WRITE CSV + PUBLIC TSV ----------------------------------------------------------
utils::write.csv(final.dataframe, final_csv, row.names = FALSE, na = "", fileEncoding = "UTF-8")
if (!is.na(tsv_dir) && dir.exists(tsv_dir)) {
  filecodes    <- read_excel(file.path(base, "__ReadMe.xlsx"), sheet = "Sheet1")
  item_encoded <- filecodes$`Item encoded`[match(item_name, filecodes$`Item name`)]
  if (length(item_encoded) != 1L || is.na(item_encoded) || !nzchar(item_encoded) ||
      grepl("_$|\\s", item_encoded))
    stop("No usable 'Item encoded' in __ReadMe.xlsx for ", item_name,
         " -- register it first (Kooijmans_etal_2020_registry_rows.csv).", call. = FALSE)
  utils::write.table(final.dataframe, file.path(tsv_dir, paste0(item_encoded, ".tsv")),
    sep = "\t", row.names = FALSE, na = "", fileEncoding = "UTF-8")
} else warning("__Public not mounted; TSV not written -- copy later")
message("Built ", item_name, ": ", nrow(final.dataframe), " rows x ", ncol(final.dataframe), " cols")
