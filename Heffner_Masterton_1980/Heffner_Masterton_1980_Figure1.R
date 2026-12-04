## Heffner_Masterton_1980_Figure1.R -- frozen figure digitisation -> analysis CSV + public TSV
##
## Heffner, H., & Masterton, B. (1980). Hearing in Glires: Domestic rabbit, cotton rat,
## feral house mouse, and kangaroo rat. Journal of the Acoustical Society of America,
## 68(6), 1584-1599. https://doi.org/10.1121/1.385213
##
## THE ITEM IS A FIGURE (constructed snapshot). Fig. 1 (printed p. 1586): audiograms of two domestic rabbits, letters A and B.
## The snapshot Heffner_Masterton_1980_Figure1_snapshot.csv was digitised on 2026-12-03 from the embedded
## 300-ppi page scan (PDF page 3); each row is one printed letter (one animal's
## threshold at one frequency). Letter centres were measured on the scan; axis
## calibration and residuals are in reference_tables/Heffner_Masterton_1980_Figure1_calibration.csv.
## The snapshot is read as text and never edited here.
## Frequencies: frequency_khz_nominal is the tested frequency (axis tick, or the value
## stated in the caption/text where a point lies between ticks); frequency_khz_from_x is
## the reading from the letter position and is kept as evidence only.
## The drawn line (mean audiogram) and its dots are not extracted.
## value_origin = digitised_from_figure on every row. Human visual signoff pending.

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
item_name <- tools::file_path_sans_ext(basename(.sp))   # "Heffner_Masterton_1980_Figure1"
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
stopifnot(nrow(snap) == 24L, all(snap$row_type == "data"), !anyDuplicated(snap$point_id))

## 3. CLEAN ---------------------------------------------------------
## Species: binomial printed in the figure title (no hand mapping beyond the print).
species_as_published <- snap$species_as_published
species <- sub("^.*\\(([^)]+)\\)\\s*$", "\\1", species_as_published)
stopifnot(all(species == "Oryctolagus cuniculus"))
nominal_kHz <- as.numeric(snap$frequency_khz_nominal)
thr <- as.numeric(snap$threshold_db_spl)
stopifnot(!anyNA(nominal_kHz), !anyNA(thr))
## Webster & Webster comparison letters (W) are the only secondary rows.
is_w <- snap$series_as_printed == "W"
final.dataframe <- data.frame(
  record_id = snap$record_id,
  row_type = snap$row_type,
  point_id = snap$point_id,
  species_as_published = species_as_published,
  Species = species,
  series_as_printed = snap$series_as_printed,
  animal_id = ifelse(is_w, "", paste0("rabbit ", snap$series_as_printed)),
  plot_symbol = snap$plot_symbol,
  frequency_Hz = round(1000 * nominal_kHz, 3),
  frequency_kHz = nominal_kHz,
  frequency_basis = snap$frequency_basis,
  frequency_kHz_read_from_x = as.numeric(snap$frequency_khz_from_x),
  threshold_dB_SPL = thr,
  measure = "absolute threshold (pure tone)",
  observation_level = ifelse(is_w, "published comparison value (Webster and Webster)", "individual animal"),
  n_individuals = ifelse(is_w, NA_integer_, 1L),
  reading_precision_dB = 1,
  value_origin = "digitised_from_figure",
  data_role = ifelse(is_w, "secondary", "primary"),
  source_reference = ifelse(is_w, "Webster and Webster (ref. 16 of the paper), as plotted in Fig. 6", "this study"),
  digitisation_note = snap$digitisation_note,
  source_page = as.integer(snap$source_page),
  source_x_px = as.numeric(snap$source_x_px),
  source_y_px = as.numeric(snap$source_y_px),
  stringsAsFactors = FALSE)

## 4. CHECKS AGAINST THE PAPER'S TEXT (reported, not enforced) -------
mean_curve <- aggregate(threshold_dB_SPL ~ frequency_kHz,
                        data = final.dataframe[final.dataframe$data_role == "primary", ], FUN = mean)
limit60 <- function(mc, side) {
  mc <- mc[order(mc$frequency_kHz), ]
  y <- mc$threshold_dB_SPL; x <- log2(mc$frequency_kHz)
  i <- if (side == "low") which(y[-length(y)] >= 60 & y[-1] < 60)[1] else rev(which(y[-length(y)] < 60 & y[-1] >= 60))[1]
  if (is.na(i)) return(NA_real_)
  2^(x[i] + (60 - y[i]) * (x[i + 1] - x[i]) / (y[i + 1] - y[i]))
}
pick <- function(f, a = NULL) {
  r <- final.dataframe[abs(final.dataframe$frequency_kHz - f) < 1e-9, ]
  if (!is.null(a)) r <- r[r$series_as_printed %in% a, ]
  r$threshold_dB_SPL
}
checks <- data.frame(
  check = c("60-dB low-frequency limit of the mean audiogram (Hz)",
            "60-dB high-frequency limit of the mean audiogram (kHz)",
            "Frequency of the largest A-B difference (Hz)"),
  stated = c(96, 49, 63),
  digitised = c(1000 * limit60(mean_curve, "low"), limit60(mean_curve, "high"),
                local({ r <- tapply(final.dataframe$threshold_dB_SPL, final.dataframe$frequency_kHz, function(v) diff(range(v)))
                        1000 * as.numeric(names(r))[which.max(r)] })),
  tolerance = c(10, 2, 0.05),
  source = c("p. 1586, Results: range at 60 dB SPL extends from 96 Hz", "p. 1586: to about 49 kHz",
             "p. 1586: largest difference occurring at 63 Hz"))
checks$result <- ifelse(is.na(checks$digitised), "not evaluable",
                  ifelse(abs(checks$digitised - checks$stated) <= checks$tolerance, "pass", "differs"))
print(checks, row.names = FALSE)

## 5. WRITE CSV + PUBLIC TSV ------------------------------------------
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
