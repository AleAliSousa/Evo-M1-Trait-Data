# Common figure-matrix fields; retain legacy calculation names internally.
local({
  a <- grep('^--file=',commandArgs(FALSE),value=TRUE)
  p <- if (length(a)) sub('^--file=','',a[1]) else NULL
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { p <- fr$ofile; break }
  if (is.null(p)) stop('Run this saved figure script with Rscript or source().')
  d <- dirname(normalizePath(p))
  while (!file.exists(file.path(d,'_helpers','figure_matrix_format.R')) && dirname(d)!=d) d <- dirname(d)
  source(file.path(d,'_helpers','figure_matrix_format.R'),local=.GlobalEnv)
})
## Feinberg_etal_1990_Figure1(c).R -- constructed snapshot (digitised figure) -> CSV + TSV
##
## Feinberg, I., Thode, H. C., Jr., Chugani, H. T., & March, J. D. (1990). Gamma distribution
## model describes maturational curves for delta wave amplitude, cortical metabolic rate and
## synaptic density. J. theor. Biol. 142, 149-161. doi:10.1016/S0022-5193(05)80218-8
##
## THE ITEM IS A FIGURE (constructed snapshot) AND THE DATA ARE SECONDARY.
## FIG. 1(c) (p. 152) plots the RAW CEREBRAL METABOLIC RATE observations the authors fitted
## their gamma model to. Those observations are not theirs: they are the FRONTAL CORTEX
## lCMRGlc values of Chugani, Phelps & Mazziotta (1987), N = 29 (Table 2 of this paper and
## the 29 patients of Chugani's Table 1). Every row carries data_role = secondary and the
## primary citation is in reference_tables/Feinberg_etal_1990_Figure1(c)_references.csv.
## 0. PATHS --------------------------------------------------------
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and click Source (save first).", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))
base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})
setwd(folder)
snapshot_csv <- file.path(folder, paste0(item_name, "_snapshot.csv"))
final_csv    <- file.path(folder, paste0(item_name, ".csv"))
tsv_dir      <- if (!is.na(base)) file.path(base, "__Public", "comparative-data") else NA
invisible(Sys.setlocale("LC_CTYPE", "en_US.UTF-8"))

## 1. PACKAGES ------------------------------------------------------
suppressPackageStartupMessages({ library(tidyverse); library(readxl) })

## 1b. SPECIES KEY (collection-scoped: _keys/General, source_publication = folder name)
key_file <- file.path(base, "_keys", "General", "species_key.csv")
key <- figure_read_csv(key_file, stringsAsFactors = FALSE, encoding = "UTF-8")
key <- key[trimws(key$source_publication) == basename(folder), , drop = FALSE]
if (nrow(key) == 0L)
  stop("No species_key rows for source_publication == '", basename(folder), "' in ", key_file, call. = FALSE)
resolve <- function(x) {
  out <- key$accepted_name[match(tolower(trimws(x)), tolower(trimws(key$variant_name)))]
  bad <- unique(x[is.na(out) & !is.na(x) & nzchar(x)])
  if (length(bad)) stop("Printed names missing from species key: ", paste(bad, collapse = "; "), call. = FALSE)
  out
}
resolve_basis <- function(x) key$basis[match(tolower(trimws(x)), tolower(trimws(key$variant_name)))]

## 2. LOAD (frozen snapshot) -------------------------------------------
snap <- figure_read_csv(snapshot_csv, comment.char = "#", stringsAsFactors = FALSE, encoding = "UTF-8")
stopifnot(nrow(snap) == 28L)

## 3. CLEAN -------------------------------------------------------------
final.dataframe <- snap %>%
  arrange(px_x) %>%
  transmute(point_id = sprintf("F1c_%02d", seq_len(dplyr::n())),
            species_as_published = "human",
            Species       = resolve("human"),
            species_basis = resolve_basis("human"),
            structure_as_published = "frontal cortex",
            age_years,
            lCMRGlc.umol_min_100g = value_in_figure_units,
            marker_detection = detection,
            value_origin  = "digitised_from_figure",
            value_precision = "+/- 0.5 umol/min/100 g and +/- 0.2 y (digitisation)",
            primary_source_ref_key = "Chugani et al. (1987)",
            data_role = "secondary")

## 4. SOURCE COUNT CHECK -- no unsupported patient assignment by age rank.
# Table2 model N29 does not identify a 29th source glyph. The source age axis is
# approximate and unlabeled by patient; do not force the28 readings into 7/4/11/6 bins.
table_checks <- data.frame(check_id='distinct_visible_rings_vs_model_N',
  observed=nrow(final.dataframe),printed=29,difference=nrow(final.dataframe)-29,
  status='source_count_shortfall',
  note='28 independently visible rings; one model observation remains overprinted or omitted. No age-rank imputation.')

## WRITE CSV + PUBLIC TSV ---------------------------------------------
write.csv(final.dataframe, final_csv, row.names = FALSE, na = "", fileEncoding = "UTF-8")
if (!is.na(tsv_dir) && dir.exists(tsv_dir)) {
  filecodes    <- read_excel(file.path(base, "__ReadMe.xlsx"), sheet = "Sheet1")
  item_encoded <- filecodes$`Item encoded`[match(item_name, filecodes$`Item name`)]
  if (length(item_encoded) != 1L || is.na(item_encoded) || !nzchar(item_encoded) ||
      grepl("_$", item_encoded))
    stop("No usable 'Item encoded' in __ReadMe.xlsx for ", item_name,
         " -- refusing to write NA.tsv.", call. = FALSE)
  write.table(final.dataframe, file.path(tsv_dir, paste0(item_encoded, ".tsv")),
              sep = "\t", row.names = FALSE, na = "", fileEncoding = "UTF-8")
} else warning("__Public not mounted; TSV not written -- copy later")
if (exists("table_checks")) {
  bad <- table_checks[table_checks$status != "pass", , drop = FALSE]
  cat("table_checks:", nrow(table_checks), "checks,", nrow(bad), "not pass\n")
  if (nrow(bad)) print(as.data.frame(bad), row.names = FALSE)
}
cat("Built", item_name, ":", nrow(final.dataframe), "rows x", ncol(final.dataframe), "cols\n")

# Save the common layout after the source-specific calculations.
format_figure_outputs("Feinberg_etal_1990_Figure1(c)")
