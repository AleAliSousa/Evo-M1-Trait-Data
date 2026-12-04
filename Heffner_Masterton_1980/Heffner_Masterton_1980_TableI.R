## Heffner_Masterton_1980_TableI.R -- frozen printed table -> analysis CSV + public TSV
##
## Heffner, H., & Masterton, B. (1980). Hearing in Glires: Domestic rabbit, cotton rat,
## feral house mouse, and kangaroo rat. Journal of the Acoustical Society of America,
## 68(6), 1584-1599. https://doi.org/10.1121/1.385213
##
## TABLE I (printed p. 1587, PDF page 4): "Frequency difference thresholds (ΔF/F)."
## Columns = frequency of the standard (kHz); "···" = not tested (printed dots).
## The snapshot Heffner_Masterton_1980_TableI_snapshot.csv was transcribed on 2026-12-03
## from the 300-ppi page scan (the text layer of this scan is unreliable here) and keeps
## the printed layout. It is read as text and never edited here.
## Who was tested (Results text): cotton rat = animal A (p. 1587); feral mouse = "two of
## the mice" (p. 1588), without saying whether the value is a mean or pooled.
## Human visual check of the snapshot pending.

## 0. PATHS --------------------------------------------------------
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
item_name <- tools::file_path_sans_ext(basename(.sp))   # "Heffner_Masterton_1980_TableI"
base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})
snapshot_csv <- file.path(folder, paste0(item_name, "_snapshot.csv"))
final_csv    <- file.path(folder, paste0(item_name, ".csv"))
tsv_dir      <- if (!is.na(base)) file.path(base, "__Public", "comparative-data") else NA
invisible(Sys.setlocale("LC_CTYPE", "en_US.UTF-8"))

## 1. PACKAGES ------------------------------------------------------
library(readxl)

## 2. LOAD ----------------------------------------------------------
snap <- read.csv(snapshot_csv, check.names = FALSE, stringsAsFactors = FALSE,
                 colClasses = "character", encoding = "UTF-8")
stopifnot(identical(names(snap), c("Species", "2", "4", "8", "16", "32", "64")),
          identical(snap$Species, c("Cotton rat", "Feral mouse")))

## 3. CLEAN (long: one row per printed value) -------------------------
binomial <- c("Cotton rat" = "Sigmodon hispidus", "Feral mouse" = "Mus musculus")  # Methods/figure titles of this paper
tested   <- c("Cotton rat" = "cotton rat A", "Feral mouse" = "two mice (animals not named)")
n_ind    <- c("Cotton rat" = 1L, "Feral mouse" = 2L)
out <- list()
for (i in seq_len(nrow(snap))) for (f in names(snap)[-1]) {
  v <- trimws(snap[i, f])
  if (v == "\u00b7\u00b7\u00b7") next                      # printed dots = not tested
  out[[length(out) + 1]] <- data.frame(
    species_as_published = snap$Species[i],
    Species = unname(binomial[snap$Species[i]]),
    animals_tested = unname(tested[snap$Species[i]]),
    n_individuals = unname(n_ind[snap$Species[i]]),
    standard_frequency_kHz = as.numeric(f),
    delta_f_over_f = as.numeric(v),
    delta_f_over_f_as_printed = v,
    measure = "frequency difference threshold (Weber fraction, delta F / F)",
    data_role = "primary",
    source_location = "Table I, printed p. 1587",
    stringsAsFactors = FALSE)
}
final.dataframe <- do.call(rbind, out)
stopifnot(nrow(final.dataframe) == 7L, !anyNA(final.dataframe$delta_f_over_f))
final.dataframe <- cbind(record_id = sprintf("r%04d", seq_len(nrow(final.dataframe))),
                         row_type = "data", final.dataframe, stringsAsFactors = FALSE)

## 4. WRITE CSV + PUBLIC TSV ------------------------------------------
write.csv(final.dataframe, final_csv, row.names = FALSE, na = "", fileEncoding = "UTF-8")
if (!is.na(tsv_dir) && dir.exists(tsv_dir)) {
  filecodes    <- read_excel(file.path(base, "__ReadMe.xlsx"), sheet = "Sheet1")
  item_encoded <- filecodes$`Item encoded`[match(item_name, filecodes$`Item name`)]
  if (length(item_encoded) != 1L || is.na(item_encoded) || !nzchar(item_encoded) ||
      grepl("_$|\\s", item_encoded))
    stop("No usable 'Item encoded' in __ReadMe.xlsx for ", item_name,
         " -- refusing to write NA.tsv.", call. = FALSE)
  write.table(final.dataframe, file.path(tsv_dir, paste0(item_encoded, ".tsv")),
              sep = "\t", row.names = FALSE, na = "", fileEncoding = "UTF-8")
} else warning("__Public not mounted; TSV not written -- copy later")
cat("Built", item_name, ":", nrow(final.dataframe), "rows x", ncol(final.dataframe), "cols\n")
