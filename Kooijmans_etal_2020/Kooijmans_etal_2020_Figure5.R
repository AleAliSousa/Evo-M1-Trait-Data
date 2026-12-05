## Kooijmans_etal_2020_Figure5.R -- frozen Figure 5 snapshot -> analysis CSV + table checks + public TSV
##
## Kooijmans, R. N., Sierhuis, W., Self, M. W., & Roelfsema, P. R. (2020). A quantitative comparison of inhibitory
## interneuron size and distribution between mouse and macaque V1, using calcium-binding proteins. Cerebral Cortex
## Communications, 1(1), tgaa068. https://doi.org/10.1093/texcom/tgaa068 (open access, CC BY 4.0; PMC8152890)
##
## ITEM: Figure 5 (PDF p. 7), 100% stacked bars: class composition of the CBP-IR cells within each layer; species
## stacks (Mouse, Macaque) and specimen stacks (Mouse 1, Mouse 2, Monkey A, Monkey R); layer I hatched ("variable
## across sections"). One analysis row per stack group x layer x class (classes without a visible segment kept empty).
## SNAPSHOT: Kooijmans_etal_2020_Figure5_snapshot.csv (built by Kooijmans_etal_2020_Figure5_snapshot.R from located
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
item_name <- tools::file_path_sans_ext(basename(.sp))   # "Kooijmans_etal_2020_Figure5"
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
  " (run Kooijmans_etal_2020_Figure5_snapshot.R).", call. = FALSE)
suppressPackageStartupMessages(library(readxl))

## 1. FROZEN INPUT ----------------------------------------------------------------
snapshot <- utils::read.csv(snapshot_csv, colClasses = "character", na.strings = character(),
  check.names = FALSE, fileEncoding = "UTF-8")
expected_cols <- c("record_id", "row_type", "panel", "stack_as_printed", "layer_as_printed", "hatched",
  "class_as_printed", "stack_position", "fraction_read", "cumulative_lower_read", "cumulative_upper_read",
  "source_x_px", "lower_boundary_y_px", "upper_boundary_y_px", "reading_halfwidth_fraction",
  "detection_limit_fraction", "note")
if (!identical(names(snapshot), expected_cols)) stop("Snapshot header differs.", call. = FALSE)
d <- snapshot[snapshot$row_type == "data", , drop = FALSE]
if (nrow(d) != 210L) stop("Expected 210 data rows (6 stack groups x 5 layers x 7 classes).", call. = FALSE)
numv <- function(x) suppressWarnings(ifelse(nzchar(x), as.numeric(x), NA_real_))
STACK_ORDER <- c("CB+CR+PV", "CR+PV", "PV", "PV+CB", "CB", "CB+CR", "CR")

## 2. ANALYSIS TABLE ---------------------------------------------------------------
## Mus musculus is assigned (C57BL/6 mice; no binomial printed); Macaca mulatta is printed in the Methods.
value <- numv(d$fraction_read)
hw    <- numv(d$reading_halfwidth_fraction)
is_mouse      <- startsWith(d$stack_as_printed, "Mouse")
species_stack <- d$stack_as_printed %in% c("Mouse", "Macaque")
CELL_CLASS <- c("PV" = "PV only", "CB" = "CB only", "CR" = "CR only", "PV+CB" = "CB+PV", "CB+CR" = "CB+CR",
  "CR+PV" = "CR+PV", "CB+CR+PV" = "CB+CR+PV")
final.dataframe <- data.frame(
  record_id = sprintf("r%04d", seq_len(nrow(d))), snapshot_record = d$record_id, panel = d$panel,
  stack_as_published = d$stack_as_printed, Species = ifelse(is_mouse, "Mus musculus", "Macaca mulatta"),
  species_as_published = ifelse(is_mouse, "Mouse", "Macaque"),
  specimen = ifelse(species_stack, NA_character_, d$stack_as_printed),
  strain = ifelse(is_mouse, "C57BL/6", NA_character_), cortical_area = "V1", layer = d$layer_as_printed,
  hatched = d$hatched == "hatched", class_as_published = d$class_as_printed,
  cell_class = unname(CELL_CLASS[d$class_as_printed]), stack_position = as.integer(d$stack_position),
  measure = "fraction_of_layer_cbp_ir_cells", value = value, unit = "fraction",
  value_status = ifelse(is.na(value), "not visible", "read"),
  cumulative_lower = numv(d$cumulative_lower_read), cumulative_upper = numv(d$cumulative_upper_read),
  reading_halfwidth = hw, reading_low = value - hw, reading_high = value + hw,
  detection_limit = numv(d$detection_limit_fraction),
  observation_level = ifelse(species_stack, "species (2 animals, 4 sections each)", "animal (4 sections)"),
  uncertainty_type = "none plotted", flag = ifelse(nzchar(d$note), d$note, NA_character_),
  extraction = "digitised from the native PDF bitmap (segment boundaries at separator-line centres); approximate",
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
## 3a. the read segments of each stack sum to 1 (segments not visible left out)
for (st in unique(d$stack_as_printed)) for (lay in unique(d$layer_as_printed)) {
  i <- which(d$stack_as_printed == st & d$layer_as_printed == lay & !is.na(value))
  add_check(sprintf("stack_sum_%s_%s", gsub(" ", "", st), gsub("/", "", lay)),
    sprintf("Fig 5 %s layer %s: segments sum to 1", st, lay), sum(value[i]), 1,
    hw[i[1]] + hw[i[length(i)]] + 0.0005 * length(i),
    sprintf(paste("tolerance: half-widths of the lowest and highest segments (stack bottom and top edges) +",
      "rounding of the %d three-decimal segments"), length(i)))
}
## 3b. a species stack pools its two animals: each species segment lies between the two specimen segments
for (sp in c("Mouse", "Macaque")) {
  an <- if (sp == "Mouse") c("Mouse 1", "Mouse 2") else c("Monkey A", "Monkey R")
  for (lay in unique(d$layer_as_printed)) for (cl in STACK_ORDER) {
    g <- function(s) which(d$stack_as_printed == s & d$layer_as_printed == lay & d$class_as_printed == cl)
    ix <- c(g(sp), g(an[1]), g(an[2]))
    id <- sprintf("between_%s_%s_%s", sp, gsub("/", "", lay), cl)
    basis <- sprintf("Fig 5 %s layer %s %s within the %s and %s values (the species stack pools both animals)",
      sp, lay, cl, an[1], an[2])
    if (anyNA(value[ix])) {
      add_check(id, basis, value[ix[1]], NA_real_, NA_real_,
        paste("segment not visible in:", paste(c(sp, an)[is.na(value[ix])], collapse = ", ")), status = "not_evaluable")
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
  warning(sum(table_checks$status == "mismatch"), " Figure 5 table check(s) differ beyond rounding and reading ",
    "half-widths; values kept as read.", call. = FALSE)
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
