## Kooijmans_etal_2020_Figure4.R -- frozen Figure 4 snapshot -> analysis CSV + table checks + public TSV
##
## Kooijmans, R. N., Sierhuis, W., Self, M. W., & Roelfsema, P. R. (2020). A quantitative comparison of inhibitory
## interneuron size and distribution between mouse and macaque V1, using calcium-binding proteins. Cerebral Cortex
## Communications, 1(1), tgaa068. https://doi.org/10.1093/texcom/tgaa068 (open access, CC BY 4.0; PMC8152890)
##
## ITEM: Figure 4 (PDF p. 6), bar charts: cells of each class per layer as a fraction of all counted CBP-IR cells
## (normalized to the overall cell count), mean +/- SEM across sections; A mouse, B macaque; subpanel I = PV, CB, CR,
## subpanel II = the 4 coexpressing classes; layers I, II/III, IV, V, VI. One analysis row per species x class x layer.
## SNAPSHOT: Kooijmans_etal_2020_Figure4_snapshot.csv (built by Kooijmans_etal_2020_Figure4_snapshot.R from located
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
item_name <- tools::file_path_sans_ext(basename(.sp))   # "Kooijmans_etal_2020_Figure4"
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
  " (run Kooijmans_etal_2020_Figure4_snapshot.R).", call. = FALSE)
suppressPackageStartupMessages(library(readxl))

## 1. FROZEN INPUT ----------------------------------------------------------------
snapshot <- utils::read.csv(snapshot_csv, colClasses = "character", na.strings = character(),
  check.names = FALSE, fileEncoding = "UTF-8")
expected_cols <- c("record_id", "row_type", "panel", "species_as_printed", "subpanel", "layer_as_printed",
  "class_as_printed", "fraction_read", "sem_lower_endpoint_read", "sem_upper_endpoint_read", "source_x_px",
  "bar_top_y_px", "sem_upper_cap_y_px", "sem_lower_cap_y_px", "reading_halfwidth_fraction",
  "detection_limit_fraction", "note")
if (!identical(names(snapshot), expected_cols)) stop("Snapshot header differs.", call. = FALSE)
d <- snapshot[snapshot$row_type == "data", , drop = FALSE]
if (nrow(d) != 70L) stop("Expected 70 data rows (2 species x 7 classes x 5 layers).", call. = FALSE)
numv <- function(x) suppressWarnings(ifelse(nzchar(x), as.numeric(x), NA_real_))

## 2. ANALYSIS TABLE ---------------------------------------------------------------
## Mus musculus is assigned (C57BL/6 mice; no binomial printed); Macaca mulatta is printed in the Methods.
## n_sections = 4 sections per animal x 2 animals (Methods; not printed in the figure).
value <- numv(d$fraction_read)
lo    <- numv(d$sem_lower_endpoint_read)
up    <- numv(d$sem_upper_endpoint_read)
hw    <- numv(d$reading_halfwidth_fraction)
is_mouse <- d$species_as_printed == "Mouse"
CELL_CLASS <- c("PV" = "PV only", "CB" = "CB only", "CR" = "CR only", "PV+CB" = "CB+PV", "CB+CR" = "CB+CR",
  "CR+PV" = "CR+PV", "CB+CR+PV" = "CB+CR+PV")
final.dataframe <- data.frame(
  record_id = sprintf("r%04d", seq_len(nrow(d))), snapshot_record = d$record_id, panel = d$panel,
  subpanel = d$subpanel, Species = ifelse(is_mouse, "Mus musculus", "Macaca mulatta"),
  species_as_published = d$species_as_printed, strain = ifelse(is_mouse, "C57BL/6", NA_character_),
  cortical_area = "V1", layer = d$layer_as_printed, class_as_published = d$class_as_printed,
  cell_class = unname(CELL_CLASS[d$class_as_printed]), measure = "fraction_of_cbp_ir_cells",
  value = value, unit = "fraction", value_status = ifelse(is.na(value), "not visible", "read"),
  sem_lower_endpoint = lo, sem_upper_endpoint = up, sem_length_lower = value - lo, sem_length_upper = up - value,
  uncertainty_type = "SEM across sections (caption)", n_sections = 8L,
  reading_halfwidth = hw, reading_low = value - hw, reading_high = value + hw,
  detection_limit = numv(d$detection_limit_fraction),
  observation_level = "species mean across sections (4 sections per animal x 2 animals)",
  flag = ifelse(nzchar(d$note), d$note, NA_character_),
  extraction = "digitised from the native PDF bitmap (bar-top outline and error-bar cap centres); approximate",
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
## 3a. normalized to the overall cell count: the 35 bars of a species sum to 1 (bars not visible left out)
for (sp in c("Mouse", "Macaque")) {
  k <- d$species_as_printed == sp
  vis <- k & !is.na(value)
  add_check(paste0("total_", sp),
    sprintf("Fig 4 %s: all 35 bars (subpanels I and II) sum to 1 (normalized to the overall cell count)", sp),
    sum(value[vis]), 1, sum(hw[vis]) + sum(numv(d$detection_limit_fraction)[k & !vis]),
    sprintf("tolerance: sum of the reading half-widths + detection limits of the %d bars not visible", sum(k & !vis)))
}
## 3b. SEM bars are drawn symmetrically: upper length = lower length where both caps were read
for (i in which(!is.na(value))) {
  id <- sprintf("sem_symmetry_%s_%s_%s", d$species_as_printed[i], gsub("/", "", d$layer_as_printed[i]),
    d$class_as_printed[i])
  basis <- sprintf("Fig 4 %s layer %s %s: upper and lower SEM lengths equal", d$species_as_printed[i],
    d$layer_as_printed[i], d$class_as_printed[i])
  if (is.na(lo[i]) || is.na(up[i])) {
    add_check(id, basis, NA_real_, NA_real_, NA_real_, "an error-bar cap was not read", status = "not_evaluable")
    next
  }
  add_check(id, basis, up[i] - value[i], value[i] - lo[i], 4 * hw[i],
    "observed = upper length, printed = lower length; tolerance = propagated half-widths of 4 readings")
}
table_checks <- do.call(rbind, tc)
message("Table checks: ", sum(table_checks$status == "pass"), " pass, ", sum(table_checks$status == "mismatch"),
  " mismatch, ", sum(table_checks$status == "not_evaluable"), " not evaluable (of ", nrow(table_checks), ")")
if (any(table_checks$status == "mismatch")) {
  print(table_checks[table_checks$status == "mismatch", ], row.names = FALSE)
  warning(sum(table_checks$status == "mismatch"), " Figure 4 table check(s) differ beyond the reading half-widths; ",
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
