## Owren_etal_1988_Table1.R -- snapshot -> analysis CSV + public TSV
##
## Owren, M. J., Hopp, S. L., Sinnott, J. M., & Petersen, M. R. (1988).
## Absolute auditory thresholds in three Old World monkey species
## (Cercopithecus aethiops, C. neglectus, Macaca fuscata) and humans (Homo
## sapiens). Journal of Comparative Psychology, 102(2), 99-107.
## doi:10.1037/0735-7036.102.2.99
##
## Source is a born-digital PDF with a clean, directly extractable text
## layer. The snapshot preserves the two printed grids (Table 1, p. 102;
## Table 3, p. 103) with frequency rows and adjacent species blocks.
## This reader expands them into a combined long-format dataset.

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
item_name <- tools::file_path_sans_ext(basename(.sp))   # "Owren_etal_1988_Table1"
base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})
setwd(folder)
snapshot_csv <- file.path(folder, paste0(item_name, "_snapshot.csv"))
final_csv    <- file.path(folder, paste0(item_name, ".csv"))
tsv_dir      <- if (!is.na(base)) file.path(base, "__Public", "comparative-data") else NA

## 1. PACKAGES ------------------------------------------------------
library(tidyverse)
library(readxl)

## 2. LOAD ----------------------------------------------------------
grid <- read.csv(snapshot_csv, header = FALSE, stringsAsFactors = FALSE,
                 check.names = FALSE, colClasses = "character", fill = TRUE,
                 encoding = "UTF-8", na.strings = character())
stopifnot(ncol(grid) == 13L, nrow(grid) == 35L)

## 3. CLEAN -----------------------------------------------------------
common_name_lut <- c(
  "Cercopithecus aethiops"  = "Vervet monkey",
  "Cercopithecus neglectus" = "de Brazza's monkey",
  "Macaca fuscata"          = "Japanese macaque",
  "Homo sapiens"            = "Human"
)

species_order <- names(common_name_lut)
table_markers <- which(grid[[1]] %in% c("Table 1", "Table 3"))
stopifnot(length(table_markers) == 2L)
frequency_rows <- which(grepl("^[0-9]+\\.[0-9]+$", grid[[1]]))
stopifnot(length(frequency_rows) == 25L)

expanded <- list()
for (i in frequency_rows) {
  table_name <- if (i < table_markers[2]) "Table1" else "Table3"
  n_species <- if (table_name == "Table1") 4L else 3L
  for (j in seq_len(n_species)) {
    offset <- if (table_name == "Table1") 1L + (j - 1L) * 3L else 1L + (j - 1L) * 4L
    values <- as.character(unlist(grid[i, (offset + 1L):(offset + 3L)], use.names = FALSE))
    if (all(is.na(values) | !nzchar(values))) next # Table 1, 32 kHz: no human cells printed
    n <- if (table_name == "Table3") {
      as.integer(grid[i, offset + 4L])
    } else if (j < 4L) {
      c(3L, 5L, 5L)[j]
    } else if (grid[i, 1] == "16.000") 2L else if (grid[i, 1] == "22.625") 1L else 4L
    note <- if (table_name == "Table1" && j == 4L && grid[i, 1] == "16.000") {
      "Based on two humans"
    } else if (table_name == "Table1" && j == 4L && grid[i, 1] == "22.625") {
      "Based on one human"
    } else if (table_name == "Table3" && n == 1L) {
      "single subject; no SD/range printed"
    } else if (table_name == "Table3" && n == 0L) {
      "no subjects responded at loudest signal producible (~72 dB SPL); printed as >72"
    } else ""
    expanded[[length(expanded) + 1L]] <- data.frame(
      Table = table_name, `Frequency (kHz)` = grid[i, 1], Species = species_order[j],
      n = n, `M (dB)` = sub("[ab]$", "", values[1]),
      `SD (dB)` = sub("[ab]$", "", values[2]),
      `Range (dB)` = sub("[ab]$", "", values[3]), `Range note` = note,
      check.names = FALSE, stringsAsFactors = FALSE)
  }
}
snap <- dplyr::bind_rows(expanded)
stopifnot(nrow(snap) == 93L)

## Ranges are printed like "57-67" or, for negative bounds, "-6--2" / "-5-8".
## Split on the first "-" that is not the leading sign of the range itself.
split_range <- function(x) {
  lo <- hi <- rep(NA_real_, length(x))
  for (i in seq_along(x)) {
    v <- x[i]
    if (is.na(v) || !nzchar(v)) next
    if (grepl("--", v, fixed = TRUE)) {
      parts <- strsplit(v, "--", fixed = TRUE)[[1]]
      lo[i] <- as.numeric(parts[1])
      hi[i] <- -as.numeric(parts[2])
    } else {
      # find first '-' at position > 1
      chars <- strsplit(v, "")[[1]]
      idx <- which(chars == "-")
      idx <- idx[idx > 1][1]
      if (!is.na(idx)) {
        lo[i] <- as.numeric(substr(v, 1, idx - 1))
        hi[i] <- as.numeric(substr(v, idx + 1, nchar(v)))
      }
    }
  }
  list(lo = lo, hi = hi)
}
rng <- split_range(snap$`Range (dB)`)

final.dataframe <- tibble(
  row_id                 = seq_len(nrow(snap)),
  table_source           = snap$Table,
  frequency_kHz          = as.numeric(snap$`Frequency (kHz)`),
  binomial               = snap$Species,
  common_name            = common_name_lut[snap$Species],
  n                      = as.integer(snap$n),
  mean_threshold_dB_SPL  = snap$`M (dB)`,      # kept as character: 2 rows print ">72"
  sd_dB                  = as.numeric(snap$`SD (dB)`),
  range_dB_as_printed    = snap$`Range (dB)`,
  range_low_dB           = rng$lo,
  range_high_dB          = rng$hi,
  note                   = snap$`Range note`
)

## 4. WRITE CSV + PUBLIC TSV ------------------------------------------
write.csv(final.dataframe, final_csv, row.names = FALSE, na = "")
if (!is.na(tsv_dir) && dir.exists(tsv_dir)) {
  filecodes    <- read_excel(file.path(base, "__ReadMe.xlsx"), sheet = "Sheet1")
  ## The registry row covers the printed Table 1 and Table 3 together; it was listed as
  ## "Owren_etal_1988_Table1+Table3" until the registry renamed it to this file's own item name
  ## (checked 2026-10-31), so the lookup is by item_name again.
  registry_item_name <- item_name
  nfc <- function(x) if (requireNamespace("stringi", quietly = TRUE)) stringi::stri_trans_nfc(x) else x
  item_encoded <- filecodes$`Item encoded`[match(nfc(registry_item_name), nfc(filecodes$`Item name`))]
  if (length(item_encoded) != 1L || is.na(item_encoded) || !nzchar(item_encoded) ||
      grepl("_$", item_encoded))
    stop("No usable 'Item encoded' in __ReadMe.xlsx for ", registry_item_name,
         " -- refusing to write NA.tsv.", call. = FALSE)
  write.table(final.dataframe, file.path(tsv_dir, paste0(item_encoded, ".tsv")),
              sep = "\t", row.names = FALSE, na = "")
} else warning("__Public not mounted; TSV not written -- copy later")
