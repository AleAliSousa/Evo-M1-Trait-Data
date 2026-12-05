## Kooijmans_etal_2020_Figure3.R -- frozen Figure 3 snapshot -> analysis CSV + table checks + public TSV
##
## Kooijmans, R. N., Sierhuis, W., Self, M. W., & Roelfsema, P. R. (2020). A quantitative comparison of inhibitory
## interneuron size and distribution between mouse and macaque V1, using calcium-binding proteins. Cerebral Cortex
## Communications, 1(1), tgaa068. https://doi.org/10.1093/texcom/tgaa068 (open access, CC BY 4.0; PMC8152890)
##
## ITEM: Figure 3 (PDF p. 6), donut charts of the composition of all counted CBP-IR cells: species donuts (Mouse,
## Macaque; cells of both animals pooled) and specimen donuts (Mouse 1, Mouse 2, Monkey A, Monkey R). One analysis row
## per donut x class (7 classes; classes without a visible slice are kept with an empty value).
## SNAPSHOT: Kooijmans_etal_2020_Figure3_snapshot.csv, built by Kooijmans_etal_2020_Figure3_snapshot.R from located
## pixels (reference_tables/). This reader reads ONLY that snapshot.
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
item_name <- tools::file_path_sans_ext(basename(.sp))   # "Kooijmans_etal_2020_Figure3"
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
  " (run Kooijmans_etal_2020_Figure3_snapshot.R).", call. = FALSE)
suppressPackageStartupMessages(library(readxl))

## 1. FROZEN INPUT ----------------------------------------------------------------
snapshot <- utils::read.csv(snapshot_csv, colClasses = "character", na.strings = character(),
  check.names = FALSE, fileEncoding = "UTF-8")
expected_cols <- c("record_id", "row_type", "panel", "donut_as_printed", "class_as_printed", "clockwise_order",
  "percent_label_as_printed", "slice_percent_read", "start_angle_deg", "end_angle_deg",
  "start_boundary_x_px", "start_boundary_y_px", "end_boundary_x_px", "end_boundary_y_px",
  "label_x_px", "label_y_px", "reading_halfwidth_percent", "detection_limit_percent", "note")
if (!identical(names(snapshot), expected_cols)) stop("Snapshot header differs.", call. = FALSE)
d <- snapshot[snapshot$row_type == "data", , drop = FALSE]
if (nrow(d) != 42L) stop("Expected 42 data rows (6 donuts x 7 classes).", call. = FALSE)
numv <- function(x) suppressWarnings(ifelse(nzchar(x), as.numeric(x), NA_real_))
ORDER <- c("CR+PV", "CB+CR+PV", "PV", "PV+CB", "CB", "CB+CR", "CR")   # clockwise drawing order

## 2. ANALYSIS TABLE ---------------------------------------------------------------
## Mus musculus is assigned (the mice are C57BL/6, a laboratory strain of the house mouse; no binomial printed);
## Macaca mulatta is printed in the Methods. Legend labels are kept as printed; cell_class uses the text item's names.
value <- numv(d$slice_percent_read)
hw    <- numv(d$reading_halfwidth_percent)
is_mouse      <- startsWith(d$donut_as_printed, "Mouse")
species_donut <- d$donut_as_printed %in% c("Mouse", "Macaque")
CELL_CLASS <- c("PV" = "PV only", "CB" = "CB only", "CR" = "CR only", "PV+CB" = "CB+PV", "CB+CR" = "CB+CR",
  "CR+PV" = "CR+PV", "CB+CR+PV" = "CB+CR+PV")
final.dataframe <- data.frame(
  record_id = sprintf("r%04d", seq_len(nrow(d))), snapshot_record = d$record_id, panel = d$panel,
  donut_as_published = d$donut_as_printed,
  Species = ifelse(is_mouse, "Mus musculus", "Macaca mulatta"),
  species_as_published = ifelse(is_mouse, "Mouse", "Macaque"),
  specimen = ifelse(species_donut, NA_character_, d$donut_as_printed),
  strain = ifelse(is_mouse, "C57BL/6", NA_character_),
  cortical_area = "V1", class_as_published = d$class_as_printed,
  cell_class = unname(CELL_CLASS[d$class_as_printed]), clockwise_order = as.integer(d$clockwise_order),
  measure = "percent_of_cbp_ir_cells", value = value, unit = "percent",
  value_status = ifelse(is.na(value), "not visible", "read"),
  reading_halfwidth = hw, reading_low = value - hw, reading_high = value + hw,
  detection_limit = numv(d$detection_limit_percent),
  percent_label_as_published = ifelse(nzchar(d$percent_label_as_printed), d$percent_label_as_printed, NA_character_),
  observation_level = ifelse(species_donut, "species (cells of 2 animals pooled; 4 sections per animal)",
    "animal (cells of 4 sections pooled)"),
  uncertainty_type = "none plotted",
  flag = ifelse(nzchar(d$note), d$note, NA_character_),
  extraction = "digitised from the native PDF bitmap (slice angle between separator centres); approximate",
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
## 3a. the read slices of each donut sum to 100%
for (dn in unique(d$donut_as_printed)) {
  v <- value[d$donut_as_printed == dn & !is.na(value)]
  add_check(paste0("slice_sum_", gsub(" ", "", dn)), sprintf("Fig 3 %s: read slices sum to 100%%", dn), sum(v), 100,
    0.005 * length(v), sprintf("tolerance: rounding of the %d two-decimal slices; slices not visible left out", length(v)))
}
## 3b. printed white % labels vs the read slices (label rounding 0.5 + reading half-width)
for (i in which(nzchar(d$percent_label_as_printed))) {
  p <- as.numeric(sub("%", "", d$percent_label_as_printed[i], fixed = TRUE))
  add_check(sprintf("label_%s_%s", gsub(" ", "", d$donut_as_printed[i]), d$class_as_printed[i]),
    sprintf("Fig 3 %s %s: read slice vs the printed white label", d$donut_as_printed[i], d$class_as_printed[i]),
    value[i], p, 0.5 + hw[i], "tolerance: label rounding (0.5) + reading half-width")
}
## 3c. a species donut pools its two animals, so each species slice lies between the two specimen slices
for (sp in c("Mouse", "Macaque")) {
  an <- if (sp == "Mouse") c("Mouse 1", "Mouse 2") else c("Monkey A", "Monkey R")
  for (cl in ORDER) {
    g <- function(dn) which(d$donut_as_printed == dn & d$class_as_printed == cl)
    ix <- c(g(sp), g(an[1]), g(an[2]))
    id <- sprintf("between_%s_%s", sp, cl)
    basis <- sprintf("Fig 3 %s %s slice within the %s and %s slices (the species donut pools both animals)",
      sp, cl, an[1], an[2])
    if (anyNA(value[ix])) {
      add_check(id, basis, value[ix[1]], NA_real_, NA_real_,
        paste("slice not visible in:", paste(c(sp, an)[is.na(value[ix])], collapse = ", ")), status = "not_evaluable")
      next
    }
    add_check(id, basis, value[ix[1]], (value[ix[2]] + value[ix[3]]) / 2,
      abs(value[ix[2]] - value[ix[3]]) / 2 + hw[ix[1]] + max(hw[ix[2]], hw[ix[3]]),
      "printed = midpoint of the two animals; tolerance = half their distance + reading half-widths")
  }
}
table_checks <- do.call(rbind, tc)
message("Table checks: ", sum(table_checks$status == "pass"), " pass, ", sum(table_checks$status == "mismatch"),
  " mismatch, ", sum(table_checks$status == "not_evaluable"), " not evaluable (of ", nrow(table_checks), ")")
if (any(table_checks$status == "mismatch")) {
  print(table_checks[table_checks$status == "mismatch", ], row.names = FALSE)
  warning(sum(table_checks$status == "mismatch"), " Figure 3 table check(s) differ beyond rounding and reading ",
    "half-width; values kept as read.", call. = FALSE)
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
