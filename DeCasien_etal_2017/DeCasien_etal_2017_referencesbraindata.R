# DeCasien_etal_2017_referencesbraindata.R
#
# The frozen reference key links the two workbook codes to the Methods and
# bibliography entries. The analysis labels use four-digit years and ASCII page ranges.

suppressPackageStartupMessages({
  library(readxl); library(readr)
})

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
folder <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))
setwd(folder)

dataset_root <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})

evidence <- read_csv(paste0(item_name, "_snapshot.csv"),
                     col_types = cols(.default = col_character(),
                                      workbook_reference = col_integer(),
                                      article_reference = col_integer()))
citations <- evidence$citation_as_printed
year_pattern <- ".*\\(([0-9]{4})[a-z]?\\)\\.$"
stopifnot(nrow(evidence) == 2L, !anyNA(evidence), !anyDuplicated(evidence$workbook_reference),
          !anyDuplicated(evidence$article_reference), all(grepl(year_pattern, citations)))
year <- sub(year_pattern, "\\1", citations)
citation <- sub("\\(([0-9]{4})[a-z]\\)\\.$", "(\\1).", citations)
final.dataframe <- data.frame(
  ref_number = evidence$workbook_reference,
  article_ref_number = evidence$article_reference,
  source_label = paste(sub(",.*$", "", citations), "et al.", year),
  citation = chartr("–", "-", citation),
  stringsAsFactors = FALSE
)
write_csv(final.dataframe, paste0(item_name, ".csv"), na = "")

if (is.na(dataset_root)) {
  warning("Repository root containing __ReadMe.xlsx was not found; public TSV skipped.")
} else {
  registry <- read_excel(file.path(dataset_root, "__ReadMe.xlsx"), sheet = "Sheet1")
  item_encoded <- registry[["Item encoded"]][match(item_name, registry[["Item name"]])]
  if (length(item_encoded) != 1L || is.na(item_encoded) || !nzchar(item_encoded)) {
    stop("No 'Item encoded' for ", item_name, " in __ReadMe.xlsx; fix the registry row first.", call. = FALSE)
  }
  public_tsv_dir <- file.path(dataset_root, "__Public", "comparative-data")
  dir.create(public_tsv_dir, recursive = TRUE, showWarnings = FALSE)
  tsv_file <- file.path(public_tsv_dir, paste0(item_encoded, ".tsv"))
  write_tsv(final.dataframe, tsv_file, na = "")
  message("Wrote ", tsv_file)
}
message("Wrote ", item_name, ".csv (", nrow(final.dataframe), " references)")
