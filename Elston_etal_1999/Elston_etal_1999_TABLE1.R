## Elston_etal_1999_TABLE1.R -- frozen snapshot -> analysis CSV + public TSV
##
## Source: Elston, G. N., Tweedale, R., & Rosa, M. G. (1999). Cellular heterogeneity in cerebral cortex: a study of the morphology of pyramidal neurones in visual areas of the marmoset monkey. The Journal of Comparative Neurology, 415(1), 33–51. https://doi.org/10.1002/(SICI)1096-9861(19991206)415:1<33::AID-CNE3>3.0.CO;2-M
## Locus : TABLE 1, printed page 38 (PDF page 6)
##
## Input : Elston_etal_1999_TABLE1_snapshot.csv
## Output: Elston_etal_1999_TABLE1.csv and __Public/comparative-data/<Item encoded>.tsv
##         (Item encoded looked up in __ReadMe.xlsx Sheet1 by Item name).
##
## Basal dendritic field areas of layer III pyramidal cells by case (animal) and visual
## area, as printed (×10⁴ µm²), converted to µm².

## Built 2026-12-03 by Microsoft Copilot (AI assistant). R NOT RUN in that session: the
## committed CSV/TSV were written by a Python parity of this reader. Run this script
## from a clean R session to confirm it reproduces them.

## 0. PATHS (no setwd) ------------------------------------------------------------
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript, or source from RStudio (save the file first).", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))
base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})

## 1. FROZEN INPUT ------------------------------------------------------------------
snapshot <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), header = FALSE,
  colClasses = "character", na.strings = character(), check.names = FALSE, fileEncoding = "UTF-8")

## 2. PARSE -------------------------------------------------------------------------
## Rows 3.. are the printed body: a "Case <label>" heading row, then one row per visual
## area with n, mean, SD, SEM, minimum and maximum as printed; the last row is the footnote.
body <- snapshot[3:(nrow(snapshot) - 1L), , drop = FALSE]
if (!identical(unname(unlist(snapshot[2, 1:2])), c("Visual area", "n"))) stop("Snapshot header differs.", call. = FALSE)
is_case <- startsWith(body[[1]], "Case ")
case_label <- sub("^Case ", "", body[[1]][is_case])[cumsum(is_case)]
data <- body[!is_case, , drop = FALSE]; case_label <- case_label[!is_case]
if (nrow(data) != 17L) stop("Expected 17 area rows.", call. = FALSE)
names(data) <- c("visual_area", "n", "mean", "sd", "sem", "minimum", "maximum")

## 3. ANALYSIS TABLE ------------------------------------------------------------------
## Printed in units of 10^4 (heading '(×10⁴)'; µm² per the Results text, e.g. V1 '30.6 × 10³ µm²') -> x 10000 = µm².
multiplier <- 10000
final.dataframe <- data.frame(
  Reference = item_name, source_doi = "10.1002/(SICI)1096-9861(19991206)415:1<33::AID-CNE3>3.0.CO;2-M", source_locus = "TABLE 1", source_page = 38L,
  row_order = seq_len(nrow(data)), species_as_published = "marmoset monkey", case_label = case_label,
  visual_area = data$visual_area, layer = "III",
  observation_level = "visual-area summary of analysed cells within one case (animal)",
  n_cells = as.integer(data$n), mean_as_printed = data$mean, sd_as_printed = data$sd, sem_as_printed = data$sem,
  minimum_as_printed = data$minimum, maximum_as_printed = data$maximum, scale_multiplier = multiplier,
  stringsAsFactors = FALSE, row.names = NULL)
for (stat in c("mean", "sd", "sem", "minimum", "maximum"))
  final.dataframe[[paste0("basal_dendritic_field_area_", stat, "_um2")]] <- as.numeric(data[[stat]]) * multiplier

## Table checks (build HOWTO §7a). The table prints n, SD and SEM, so SEM = SD / sqrt(n)
## can be recomputed per row; tolerance = half a unit of the SEM's last printed decimal
## plus half a unit of the SD's last decimal / sqrt(n). Also minimum <= mean <= maximum.
## Values are never changed: a mismatch is warned and kept as printed.
dec <- function(x) ifelse(grepl(".", x, fixed = TRUE), nchar(sub("^[^.]*\\.", "", x)), 0)
n <- as.numeric(data$n); sd <- as.numeric(data$sd); sem <- as.numeric(data$sem)
expected <- sd / sqrt(n); tol <- 0.5 * 10^-dec(data$sem) + 0.5 * 10^-dec(data$sd) / sqrt(n)
ok_range <- as.numeric(data$minimum) <= as.numeric(data$mean) & as.numeric(data$mean) <= as.numeric(data$maximum)
id <- paste0(case_label, "_", data$visual_area)
table_checks <- rbind(
  data.frame(check_id = paste0("sem_", id), basis = "printed SEM vs printed SD / sqrt(printed n)",
    observed = expected, printed = sem, difference = expected - sem, tolerance = tol,
    status = ifelse(abs(expected - sem) <= tol + 1e-12, "pass", "mismatch"),
    note = "half a unit of the SEM's last printed decimal plus the SD's rounding / sqrt(n); scaled units as printed",
    stringsAsFactors = FALSE),
  data.frame(check_id = paste0("range_", id), basis = "printed minimum <= mean <= maximum",
    observed = as.numeric(data$mean), printed = as.numeric(data$mean), difference = 0, tolerance = 0,
    status = ifelse(ok_range, "pass", "mismatch"), note = "order check", stringsAsFactors = FALSE))
table_checks <- table_checks[order(match(sub("^(sem|range)_", "", table_checks$check_id), id),
                                   !startsWith(table_checks$check_id, "sem_")), ]

## 4. WRITE: analysis CSV, then the public TSV named by the registry ----------------
utils::write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")),
  row.names = FALSE, na = "", fileEncoding = "UTF-8")
message("Rows: ", nrow(final.dataframe), "  CSV: ", item_name, ".csv")
if (exists("table_checks") && nrow(table_checks)) {
  bad <- table_checks[table_checks$status != "pass", , drop = FALSE]
  message("table_checks: ", sum(table_checks$status == "pass"), " pass, ",
          sum(table_checks$status == "mismatch"), " mismatch, ",
          sum(table_checks$status == "not_evaluable"), " not evaluable")
  if (nrow(bad)) for (k in seq_len(nrow(bad)))
    warning("Table check ", bad$check_id[k], ": printed ", bad$printed[k], ", observed ",
            signif(bad$observed[k], 6), " (", bad$note[k], ")", call. = FALSE)
}
item_encoded <- NA_character_
if (!is.na(base)) {
  filecodes <- readxl::read_excel(file.path(base, "__ReadMe.xlsx"), sheet = "Sheet1")
  item_encoded <- filecodes$`Item encoded`[match(item_name, filecodes$`Item name`)]
}
if (!is.na(item_encoded) && nzchar(item_encoded)) {
  utils::write.table(final.dataframe,
    file.path(base, "__Public", "comparative-data", paste0(item_encoded, ".tsv")),
    sep = "\t", row.names = FALSE, quote = FALSE, na = "", fileEncoding = "UTF-8")
  message("Wrote public file: ", item_encoded, ".tsv")
} else {
  message("No registry row for ", item_name, " yet: analysis CSV only (no encoded name guessed).")
}
