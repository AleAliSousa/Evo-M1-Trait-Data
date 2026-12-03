## Elston_etal_1999_TABLE6.R -- frozen snapshot -> analysis CSV + public TSV
##
## Source: Elston, G. N., Tweedale, R., & Rosa, M. G. (1999). Cellular heterogeneity in cerebral cortex: a study of the morphology of pyramidal neurones in visual areas of the marmoset monkey. The Journal of Comparative Neurology, 415(1), 33–51. https://doi.org/10.1002/(SICI)1096-9861(19991206)415:1<33::AID-CNE3>3.0.CO;2-M
## Locus : TABLE 6, printed page 48 (PDF page 16)
##
## Input : Elston_etal_1999_TABLE6_snapshot.csv
## Output: Elston_etal_1999_TABLE6.csv and __Public/comparative-data/<Item encoded>.tsv
##         (Item encoded looked up in __ReadMe.xlsx Sheet1 by Item name).
##
## Surface area of five visual areas, average dendritic field area and the share of the
## area sampled by one neurone, with receptive-field areas. Surface and receptive-field
## areas are cited from other studies (footnotes 2-5) and kept with their footnote keys.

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
## Rows 3-7: one row per visual area. Surface area and receptive-field area carry the
## printed footnote number as a Unicode superscript (² ... ⁵ = cited source).
SUPKEY <- c("\u00b9" = "1", "\u00b2" = "2", "\u00b3" = "3", "\u2074" = "4", "\u2075" = "5", "\u2076" = "6")
split_cell <- function(x) {
  num <- sub("^([0-9]+(\\.[0-9]+)?).*$", "\\1", x)
  if (!grepl("^[0-9]+(\\.[0-9]+)?$", num)) stop("Unparsed printed cell: ", x, call. = FALSE)
  mark <- substring(x, nchar(num) + 1L)
  ch <- if (nzchar(mark)) strsplit(mark, "")[[1]] else character()
  if (!all(ch %in% names(SUPKEY))) stop("Unknown footnote marker in: ", x, call. = FALSE)
  c(value = num, key = if (length(ch)) paste(SUPKEY[ch], collapse = "") else NA_character_)
}
data <- snapshot[3:7, , drop = FALSE]
if (!identical(data[[1]], c("V1", "V2", "MT", "DM", "DA"))) stop("Snapshot rows differ.", call. = FALSE)
surface <- t(vapply(data[[2]], split_cell, character(2)))
rf <- t(vapply(data[[6]], split_cell, character(2)))

## 3. ANALYSIS TABLE ------------------------------------------------------------------
## Dendritic field area printed in 10³ µm² -> x 1000 = µm². The 'percentage sampled'
## column is kept as printed (x 10^-4); its table check shows the printed numbers are the
## sampled fraction x 10^4, not a percentage (see README). Footnote 6: receptive-field
## areas are at 2.5° eccentricity.
final.dataframe <- data.frame(
  Reference = item_name, source_doi = "10.1002/(SICI)1096-9861(19991206)415:1<33::AID-CNE3>3.0.CO;2-M", source_locus = "TABLE 6", source_page = 48L,
  row_order = seq_len(nrow(data)), species_as_published = "marmoset monkey", visual_area = data[[1]],
  surface_area_mm2 = as.numeric(surface[, "value"]), surface_area_ref_key = unname(surface[, "key"]),
  avg_dendritic_field_area_as_printed = data[[3]], avg_dendritic_field_area_um2 = as.numeric(data[[3]]) * 1000,
  `area_sampled_x1e-4_as_printed` = as.numeric(data[[4]]),
  sampling_ratio_rel_V1 = as.numeric(data[[5]]),
  avg_receptive_field_area_deg2 = as.numeric(rf[, "value"]), receptive_field_ref_key = unname(rf[, "key"]),
  receptive_field_eccentricity_deg = 2.5,
  receptive_field_area_rel_V1 = as.numeric(data[[7]]),
  observation_level = "visual-area summary (cells pooled across cases); surface and receptive-field areas from cited studies",
  stringsAsFactors = FALSE, row.names = NULL, check.names = FALSE)

## Table checks (build HOWTO §7a): three relations printed in the table.
dec <- function(x) ifelse(grepl(".", x, fixed = TRUE), nchar(sub("^[^.]*\\.", "", x)), 0)
half <- function(x) 0.5 * 10^-dec(x)
D <- as.numeric(data[[3]]); S <- as.numeric(surface[, "value"]); P <- as.numeric(data[[4]])
R <- as.numeric(data[[5]]); RF <- as.numeric(rf[, "value"]); RR <- as.numeric(data[[7]])
e1 <- D * 1e3 / 1e6 / S * 1e4; t1 <- 0.05 + e1 * (half(data[[3]]) / D + half(surface[, "value"]) / S)
e2 <- P / P[1]; t2 <- 0.05 + 0.05 / P[1] + P * 0.05 / P[1]^2
e3 <- RF / RF[1]; t3 <- 0.05 + half(rf[, "value"]) / RF[1] + RF * half(rf[1, "value"]) / RF[1]^2
mk <- function(id, basis, obs, pr, tol, note) data.frame(check_id = paste0(id, "_", data[[1]]), basis = basis,
  observed = obs, printed = pr, difference = obs - pr, tolerance = unname(tol),
  status = ifelse(abs(obs - pr) <= tol + 1e-12, "pass", "mismatch"), note = note, stringsAsFactors = FALSE)
table_checks <- rbind(
  mk("sampled", "printed 'percentage sampled' vs dendritic field area (mm\u00b2) / surface area x 10^4", e1, P, t1,
     "the printed values equal the sampled FRACTION x 10^4; as a percentage they would be 100 times larger (heading says %)"),
  mk("sampling_ratio", "printed sampling ratio vs sampled value / V1 sampled value", e2, R, t2,
     "half a unit of the printed ratio plus the rounding of both sampled values"),
  mk("rf_ratio", "printed RF area relative to V1 vs RF area / V1 RF area", e3, RR, t3,
     "half a unit of the printed ratio plus the rounding of both RF areas"))
table_checks <- table_checks[order(match(sub("^(sampled|sampling_ratio|rf_ratio)_", "", table_checks$check_id), data[[1]])), ]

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
