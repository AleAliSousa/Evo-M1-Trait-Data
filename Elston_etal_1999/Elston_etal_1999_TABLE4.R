## Elston_etal_1999_TABLE4.R -- frozen snapshot -> analysis CSV + public TSV
##
## Source: Elston, G. N., Tweedale, R., & Rosa, M. G. (1999). Cellular heterogeneity in cerebral cortex: a study of the morphology of pyramidal neurones in visual areas of the marmoset monkey. The Journal of Comparative Neurology, 415(1), 33–51. https://doi.org/10.1002/(SICI)1096-9861(19991206)415:1<33::AID-CNE3>3.0.CO;2-M
## Locus : TABLE 4, printed page 40 (PDF page 8)
##
## Input : Elston_etal_1999_TABLE4_snapshot.csv
## Output: Elston_etal_1999_TABLE4.csv and __Public/comparative-data/<Item encoded>.tsv
##         (Item encoded looked up in __ReadMe.xlsx Sheet1 by Item name).
##
## Total number of basal dendritic branches relative to other areas (ratios of the
## areas under the Sholl curves, averaged across cases), printed as a lower triangle;
## written long: one row per printed cell.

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
## Row 2 holds the printed column areas (V1 ... ITc); rows 3-9 the lower triangle
## ("V2 vs." 1 cell ... "ITr vs." 7 cells), filled from the V1 column rightwards.
cols <- unlist(snapshot[2, -1]); cols <- cols[nzchar(cols)]
if (!identical(unname(cols), c("V1", "V2", "DM", "MT", "DA", "PP", "ITc"))) stop("Snapshot header differs.", call. = FALSE)
body <- snapshot[3:9, , drop = FALSE]
long <- do.call(rbind, lapply(seq_len(nrow(body)), function(i) {
  cells <- unlist(body[i, -1]); cells <- cells[nzchar(cells)]
  if (length(cells) != i) stop("Row ", body[i, 1], " has ", length(cells), " cells.", call. = FALSE)
  data.frame(visual_area = sub(" vs\\.$", "", body[i, 1]), relative_to_area = cols[seq_len(i)],
             ratio_as_printed = unname(cells), stringsAsFactors = FALSE)
}))

## 3. ANALYSIS TABLE ------------------------------------------------------------------
## Footnote 1: ratios of the areas under the Sholl curves, averaged across cases.
final.dataframe <- data.frame(
  Reference = item_name, source_doi = "10.1002/(SICI)1096-9861(19991206)415:1<33::AID-CNE3>3.0.CO;2-M", source_locus = "TABLE 4", source_page = 40L,
  row_order = seq_len(nrow(long)), species_as_published = "marmoset monkey",
  visual_area = long$visual_area, relative_to_area = long$relative_to_area,
  ratio_as_printed = long$ratio_as_printed, branch_number_ratio = as.numeric(long$ratio_as_printed),
  observation_level = "visual-area ratio, averaged across cases", stringsAsFactors = FALSE, row.names = NULL)

## Table checks (build HOWTO §7a): every ratio not relative to V1 can be recomputed as
## (X vs. V1) / (Y vs. V1). Tolerance = half a unit of the printed cell (0.005) plus the
## rounding of the two V1 ratios carried through the division.
to_v1 <- c(V1 = 1, setNames(final.dataframe$branch_number_ratio[final.dataframe$relative_to_area == "V1"],
                            final.dataframe$visual_area[final.dataframe$relative_to_area == "V1"]))
sel <- final.dataframe$relative_to_area != "V1"
a <- to_v1[final.dataframe$visual_area[sel]]; b <- to_v1[final.dataframe$relative_to_area[sel]]
expected <- unname(a / b); printed <- final.dataframe$branch_number_ratio[sel]
tol <- unname(0.005 + 0.005 / b + a * 0.005 / b^2)
table_checks <- data.frame(
  check_id = paste0("ratio_", final.dataframe$visual_area[sel], "_vs_", final.dataframe$relative_to_area[sel]),
  basis = paste0("printed ", final.dataframe$visual_area[sel], " vs. ", final.dataframe$relative_to_area[sel],
                 " against (", final.dataframe$visual_area[sel], " vs. V1) / (", final.dataframe$relative_to_area[sel], " vs. V1)"),
  observed = expected, printed = printed, difference = expected - printed, tolerance = tol,
  status = ifelse(abs(expected - printed) <= tol + 1e-12, "pass", "mismatch"),
  note = "tolerance = half a unit of the printed cell plus the rounding of the two V1 ratios", stringsAsFactors = FALSE)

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
