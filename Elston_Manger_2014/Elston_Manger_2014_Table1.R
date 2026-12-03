## Elston_Manger_2014_Table1.R -- frozen snapshot -> analysis CSV + public TSV
##
## Source: Elston, G. N., & Manger, P. (2014). Pyramidal cells in V1 of African rodents are bigger, more branched and more spiny than those in primates. Frontiers in Neuroanatomy, 8, 4. https://doi.org/10.3389/fnana.2014.00004
## Locus : Table 1, printed page 5 (PDF page 5)
##
## Input : Elston_Manger_2014_Table1_snapshot.csv, reference_tables/Elston_Manger_2014_Table1_context.csv
## Output: Elston_Manger_2014_Table1.csv and __Public/comparative-data/<Item encoded>.tsv
##         (Item encoded looked up in __ReadMe.xlsx Sheet1 by Item name).
##
## Table 1 prints 11 species rows: 3 rodents from this study (footnote a = primary)
## and 8 species compiled from earlier papers (footnotes b-j = secondary). Each
## value keeps its printed footnote letter in a *_ref_key column; the citations are
## in reference_tables/Elston_Manger_2014_Table1_references.csv (join on ref_key).
## Binomials printed in the Methods come from reference_tables/<Item>_context.csv.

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
## Printed cells carry footnote letters as Unicode superscripts (ᵃ ... ʲ, see the
## snapshot reader); each value is split into its number and its reference key.
SUPKEY <- c("\u1d43" = "a", "\u1d47" = "b", "\u1d9c" = "c", "\u1d48" = "d", "\u1d49" = "e",
            "\u1da0" = "f", "\u1d4d" = "g", "\u02b0" = "h", "\u2071" = "i", "\u02b2" = "j")
split_cell <- function(x) {
  num <- sub("^([0-9]+(\\.[0-9]+)?).*$", "\\1", x)
  if (!grepl("^[0-9]+(\\.[0-9]+)?$", num)) stop("Unparsed printed cell: ", x, call. = FALSE)
  mark <- substring(x, nchar(num) + 1L)
  ch <- if (nzchar(mark)) strsplit(mark, "")[[1]] else character()
  if (!all(ch %in% names(SUPKEY))) stop("Unknown footnote marker in: ", x, call. = FALSE)
  c(value = num, key = if (length(ch)) paste(SUPKEY[ch], collapse = "") else NA_character_)
}
labels <- c("Striped mouse", "Highveld gerbil", "Cane rat", "Cutia", "Tree shrew", "Galago", "Marmoset",
            "Owl monkey", "Macaque monkey", "Vervet monkey", "Chacma baboon")
data <- snapshot[3:13, , drop = FALSE]
if (snapshot[2, 1] != "Species" || !identical(data[[1]], labels)) stop("Snapshot layout differs from Table 1.", call. = FALSE)
context <- utils::read.csv(file.path(folder, "reference_tables", paste0(item_name, "_context.csv")),
  colClasses = "character", na.strings = character(), check.names = FALSE, fileEncoding = "UTF-8")
if (!setequal(context$species_as_published, labels)) stop("Context rows differ from Table 1 rows.", call. = FALSE)

cells <- lapply(2:8, function(j) t(vapply(data[[j]], split_cell, character(2))))
val <- function(j) cells[[j]][, "value"]
key <- function(j) unname(cells[[j]][, "key"])
keys <- sapply(1:7, key)                               # 11 x 7 matrix of reference keys
binomial <- context$species_binomial_as_published[match(data[[1]], context$species_as_published)]
binomial[binomial == ""] <- NA_character_
data_role <- ifelse(apply(keys, 1, function(k) all(!is.na(k) & k == "a")), "primary", "secondary")
value_names <- c("brain_mass_mg", "v1_area_mm2", "n_cells", "basal_dendritic_tree_area_um2",
                 "peak_branching_complexity", "peak_spine_density_per_10um", "total_spines_basal_tree")
unattributed <- apply(keys, 1, function(k) if (any(is.na(k))) paste(value_names[is.na(k)], collapse = "; ") else NA_character_)

## 3. ANALYSIS TABLE ------------------------------------------------------------------
## Units: brain mass g x 1000 = mg (project unit). Basal dendritic tree area is printed
## under a "(µm²)" heading but in thousands of µm² (Results p.3: cane rat
## "123.15 ± 24.90 × 10³"; marmoset 30.6 = Elston et al. 1999 "30.6 × 10³ µm²"), so
## x 1000 = µm². The printed value is kept in basal_dendritic_tree_area_as_printed.
final.dataframe <- data.frame(
  Reference = item_name, source_doi = "10.3389/fnana.2014.00004", source_locus = "Table 1", source_page = 5L,
  row_order = seq_len(nrow(data)), species_as_published = data[[1]], species_binomial_as_published = binomial,
  cortical_area = "V1", layer = "III",
  observation_level = ifelse(data_role == "primary",
    "species summary: layer III pyramidal cells in V1 pooled across animals (present study)",
    "species summary compiled from the cited source (footnote key per value)"),
  data_role = data_role,
  brain_mass_g_as_printed = val(1), brain_mass_mg = as.numeric(val(1)) * 1000, brain_mass_ref_key = key(1),
  v1_area_mm2 = as.numeric(val(2)), v1_area_ref_key = key(2),
  n_cells = as.integer(val(3)), n_cells_ref_key = key(3),
  basal_dendritic_tree_area_as_printed = val(4), basal_dendritic_tree_area_um2 = as.numeric(val(4)) * 1000,
  basal_dendritic_tree_area_ref_key = key(4),
  peak_branching_complexity = as.numeric(val(5)), peak_branching_complexity_ref_key = key(5),
  peak_spine_density_per_10um = as.numeric(val(6)), peak_spine_density_ref_key = key(6),
  total_spines_basal_tree = as.numeric(val(7)), total_spines_ref_key = key(7),
  unattributed_cells = unattributed,
  stringsAsFactors = FALSE, row.names = NULL)

## No printed totals or other in-table relation to check (build HOWTO §7a): the table
## has no table_checks.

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
