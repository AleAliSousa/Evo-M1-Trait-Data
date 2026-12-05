## Kooijmans_etal_2020_Figure6.R -- frozen Figure 6 snapshot -> analysis CSV + table checks + public TSV
##
## Kooijmans, R. N., Sierhuis, W., Self, M. W., & Roelfsema, P. R. (2020). A quantitative comparison of inhibitory
## interneuron size and distribution between mouse and macaque V1, using calcium-binding proteins. Cerebral Cortex
## Communications, 1(1), tgaa068. https://doi.org/10.1093/texcom/tgaa068 (open access, CC BY 4.0; PMC8152890)
##
## ITEM: Figure 6 (PDF p. 8), depth profiles of the fraction of CBP-IR cells (PV, CB, CR mean lines) along the cortical
## depth: species profiles (Mouse, Macaque) and specimen profiles (Mouse 1, Mouse 2, Monkey A, Monkey R). One analysis
## row per profile x class x vertex (mouse 11 vertices, macaque 21; hidden vertices kept with an empty value).
## Not read: the coexpression lines, the SEM bands and panel C (README).
## SNAPSHOT: Kooijmans_etal_2020_Figure6_snapshot.csv (built by Kooijmans_etal_2020_Figure6_snapshot.R from located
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
item_name <- tools::file_path_sans_ext(basename(.sp))   # "Kooijmans_etal_2020_Figure6"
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
  " (run Kooijmans_etal_2020_Figure6_snapshot.R).", call. = FALSE)
suppressPackageStartupMessages(library(readxl))

## 1. FROZEN INPUT ----------------------------------------------------------------
snapshot <- utils::read.csv(snapshot_csv, colClasses = "character", na.strings = character(),
  check.names = FALSE, fileEncoding = "UTF-8")
expected_cols <- c("record_id", "row_type", "panel", "profile_as_printed", "class_as_printed", "vertex_k",
  "n_intervals", "vertex_position", "layer_position", "fraction_read", "source_x_px", "source_y_px",
  "reading_halfwidth_fraction", "note")
if (!identical(names(snapshot), expected_cols)) stop("Snapshot header differs.", call. = FALSE)
d <- snapshot[snapshot$row_type == "data", , drop = FALSE]
if (nrow(d) != 288L) stop("Expected 288 data rows.", call. = FALSE)
numv <- function(x) suppressWarnings(ifelse(nzchar(x), as.numeric(x), NA_real_))

## 2. ANALYSIS TABLE ---------------------------------------------------------------
## Mus musculus is assigned (C57BL/6 mice; no binomial printed); Macaca mulatta is printed in the Methods.
## PV, CB, CR lines = presumably the single-labelled classes (the coexpressing classes have their own lines).
value <- numv(d$fraction_read)
hw    <- numv(d$reading_halfwidth_fraction)
is_mouse <- startsWith(d$profile_as_printed, "Mouse")
sp_prof  <- d$profile_as_printed %in% c("Mouse", "Macaque")
final.dataframe <- data.frame(
  record_id = sprintf("r%04d", seq_len(nrow(d))), snapshot_record = d$record_id, panel = d$panel,
  profile_as_published = d$profile_as_printed, Species = ifelse(is_mouse, "Mus musculus", "Macaca mulatta"),
  species_as_published = ifelse(is_mouse, "Mouse", "Macaque"),
  specimen = ifelse(sp_prof, NA_character_, d$profile_as_printed),
  strain = ifelse(is_mouse, "C57BL/6", NA_character_), cortical_area = "V1",
  class_as_published = d$class_as_printed, cell_class = paste(d$class_as_printed, "only"),
  vertex_k = as.integer(d$vertex_k), n_intervals = as.integer(d$n_intervals),
  x_position_fraction = as.numeric(d$vertex_position), layer_position = d$layer_position,
  measure = "fraction_of_cbp_ir_cells_at_depth", value = value, unit = "fraction",
  value_status = ifelse(is.na(value), "not read", "read"),
  reading_halfwidth = hw, reading_low = value - hw, reading_high = value + hw,
  uncertainty_type = "SEM (shaded band in the figure; not read)",
  observation_level = ifelse(sp_prof, "species mean (2 animals, 4 sections each)", "animal mean (4 sections)"),
  flag = ifelse(nzchar(d$note), d$note, NA_character_),
  extraction = "digitised from the native PDF bitmap (mean-line centre at the vertex); approximate",
  source = item_name, stringsAsFactors = FALSE, row.names = NULL)

## 3. TABLE CHECKS (in-figure relations; values are never changed; not written to a file) ------------
## Each species profile averages its 2 animals (4 sections each), so at every vertex it should equal the mean of
## the two specimen profiles within the reading half-widths.
tc <- list()
add_check <- function(id, basis, observed, printed, tolerance, note = "", status = NULL) {
  difference <- observed - printed
  if (is.null(status)) status <- if (is.na(difference)) "not_evaluable" else
    if (abs(difference) <= tolerance + 1e-9) "pass" else "mismatch"
  tc[[length(tc) + 1L]] <<- data.frame(check_id = id, basis = basis, observed = observed, printed = printed,
    difference = difference, tolerance = tolerance, status = status, note = note, stringsAsFactors = FALSE)
}
for (sp in c("Mouse", "Macaque")) {
  an <- if (sp == "Mouse") c("Mouse 1", "Mouse 2") else c("Monkey A", "Monkey R")
  for (s in c("PV", "CB", "CR")) for (i in which(d$profile_as_printed == sp & d$class_as_printed == s)) {
    k <- as.integer(d$vertex_k[i])
    ia <- which(d$profile_as_printed == an[1] & d$class_as_printed == s & d$vertex_k == d$vertex_k[i])
    ib <- which(d$profile_as_printed == an[2] & d$class_as_printed == s & d$vertex_k == d$vertex_k[i])
    ix <- c(i, ia, ib)
    id <- sprintf("mean_of_animals_%s_%s_k%02d", sp, s, k)
    basis <- sprintf("Fig 6 %s %s vertex %d vs the mean of %s and %s (4 sections each)", sp, s, k, an[1], an[2])
    if (anyNA(value[ix])) {
      add_check(id, basis, value[i], NA_real_, NA_real_,
        paste("vertex not read in:", paste(c(sp, an)[is.na(value[ix])], collapse = ", ")), status = "not_evaluable")
      next
    }
    add_check(id, basis, value[i], (value[ia] + value[ib]) / 2, hw[i] + (hw[ia] + hw[ib]) / 2,
      "printed = mean of the two animal profiles; tolerance = reading half-widths (species + mean of the animals)")
  }
}
table_checks <- do.call(rbind, tc)
message("Table checks: ", sum(table_checks$status == "pass"), " pass, ", sum(table_checks$status == "mismatch"),
  " mismatch, ", sum(table_checks$status == "not_evaluable"), " not evaluable (of ", nrow(table_checks), ")")
if (any(table_checks$status == "mismatch")) {
  print(table_checks[table_checks$status == "mismatch", ], row.names = FALSE)
  warning(sum(table_checks$status == "mismatch"), " Figure 6 table check(s) differ beyond the reading half-widths ",
    "(macaque CB); values kept as read.", call. = FALSE)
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
