## Beecher__1974_audiogram.R — reader for the Beecher 1974 owl-monkey audiogram.
##
## Source: Beecher, M. D. (1974). Hearing in the owl monkey (Aotus
## trivirgatus): I. Auditory sensitivity. Journal of Comparative and
## Physiological Psychology, 86(5), 898-901. https://doi.org/10.1037/h0036416
##
## Digitised from Figure 1 (printed p. 899): the audibility functions of the
## two owl-monkey subjects (one plotted with filled circles, one with open
## circles; the figure prints no legend and the subjects are unnamed).
## Thresholds are in dB SPL re 0.0002 microbar, measured with a tracking
## procedure (3 dB steps; each plotted point is the mean of two estimates
## based on at least 15 reversals each, the two estimates agreeing within
## 3 dB; Methods, printed p. 898).
##
## The frozen snapshot (Beecher__1974_audiogram_snapshot.csv) is the
## digitisation itself: marker centres read from the 300-dpi page render
## (confirmed at 600 dpi) through the axis calibrations in
## reference_tables/Beecher__1974_audiogram_calibration.csv
## (x: px = 116.869 * log2(kHz) + 954.135, max tick residual 2.5 px;
##  y: dB = (2424.8 - y_px) / 5.905, max tick residual 0.19 dB).
## Sampled points are circled in
## reference_tables/Beecher__1974_audiogram_digitisation_check.png.
##
## Figure 2 (printed p. 900, average audibility functions for the owl monkey
## and the squirrel monkey) is NOT built: the owl-monkey curve there is a
## derived average of this item's two subjects, and the squirrel-monkey curve
## is the companion paper's data (Beecher, in press). Figure 2 was digitised
## only as a cross-check (see the item README).
##
## Table checks stay in this reader as message()/warning() only and are never
## written to a file (repo rule); fuller text-fact checks live in
## internal_checks/Beecher__1974_audiogram_internal_check.R.
##
## Run from the paper folder:
##   source("Beecher__1974_audiogram.R")
##   Beecher__1974_audiogram(dir = ".")

Beecher__1974_audiogram <- function(dir = ".") {
  snapshot_file <- file.path(dir, "Beecher__1974_audiogram_snapshot.csv")
  out_file      <- file.path(dir, "Beecher__1974_audiogram.csv")
  snap <- read.csv(snapshot_file, stringsAsFactors = FALSE)
  snap <- snap[snap$row_type == "data", ]

  ## ---- registry lookup (repo convention) -----------------------------------
  registry_row <- NULL
  expected_public_tsv_stem <- "10.1037%2Fh0036416_audiogram"
  repo_root <- normalizePath(file.path(dir, "..", ".."), mustWork = FALSE)
  registry_file <- file.path(repo_root, "__ReadMe.xlsx")
  if (file.exists(registry_file)) {
    if (requireNamespace("openxlsx", quietly = TRUE)) {
      reg <- openxlsx::read.xlsx(registry_file, sheet = 1)
      if (all(c("Citation", "Item name") %in% names(reg))) {
        hit <- which(
          grepl("Beecher", reg[["Citation"]], fixed = TRUE) &
            grepl("1974", reg[["Citation"]], fixed = TRUE) &
            reg[["Item name"]] == "Beecher__1974_audiogram")
        if (length(hit) == 1L) {
          registry_row <- reg[hit, , drop = FALSE]
          message("registry: found Beecher__1974_audiogram")
        } else {
          warning("registry: Beecher__1974_audiogram not found (or ambiguous)")
        }
      }
    } else {
      message("registry: openxlsx not available; skipping registry lookup")
    }
  } else {
    message("registry: __ReadMe.xlsx not found above the item folder; skipping")
  }

  ## ---- build the analysis table ---------------------------------------------
  ## Reading precision: 1 dB for cleanly separated markers on flat segments;
  ## 2 dB where the two subjects' markers overlap (1, 4, 20 kHz), on the steep
  ## 40 kHz rise, and for the drafting-displaced 44/45 kHz pairs.
  precision <- ifelse(snap$frequency_khz_nominal %in% c("1", "4", "20", "40", "44", "45"),
                      2, 1)

  d <- data.frame(
    record_id                  = snap$record_id,
    row_type                   = snap$row_type,
    point_id                   = snap$point_id,
    species_as_published       = snap$species_as_published,
    Species                    = "Aotus trivirgatus",
    series_as_printed          = snap$series_as_printed,
    animal_id                  = snap$series_as_printed,
    sex                        = "male",
    age_years                  = NA_real_,
    plot_symbol                = snap$plot_symbol,
    frequency_Hz               = 1000 * as.numeric(snap$frequency_khz_nominal),
    frequency_kHz              = as.numeric(snap$frequency_khz_nominal),
    frequency_basis            = snap$frequency_basis,
    frequency_kHz_read_from_x  = as.numeric(snap$frequency_khz_from_x),
    threshold_dB_SPL           = as.numeric(snap$threshold_db_spl),
    measure                    = "absolute threshold (pure tone)",
    observation_level          = "individual subject",
    n_individuals              = 1L,
    reading_precision_dB       = precision,
    value_origin               = "digitised_from_figure",
    data_role                  = "primary",
    source_reference           = "this study",
    digitisation_note          = snap$digitisation_note,
    source_page                = snap$source_page,
    source_x_px                = as.numeric(snap$source_x_px),
    source_y_px                = as.numeric(snap$source_y_px),
    stringsAsFactors = FALSE)

  ## ---- in-reader checks (message/warning only; never written to a file) -----
  filled <- d[d$series_as_printed == "filled-circle subject", ]
  open_  <- d[d$series_as_printed == "open-circle subject", ]
  if (nrow(filled) != 14L || nrow(open_) != 14L)
    warning("table check: expected 14 points per subject, got ",
            nrow(filled), " / ", nrow(open_))
  if (any(d$threshold_dB_SPL < -10 | d$threshold_dB_SPL > 90))
    warning("table check: a threshold lies outside the plotted axis range (-10 to 90 dB SPL)")
  m <- merge(filled, open_, by = "frequency_kHz", suffixes = c("_f", "_o"))
  m$diff <- abs(m$threshold_dB_SPL_f - m$threshold_dB_SPL_o)
  d32 <- m$diff[m$frequency_kHz == 32]
  if (length(d32) != 1L || abs(d32 - 5) > 1.5 || d32 < max(m$diff) - 0.01)
    warning("table check: text (p. 899) states the largest inter-subject difference ",
            "is 5 dB at 32 kHz; digitised maximum difference is ",
            round(max(m$diff), 1), " dB, at 32 kHz ", round(d32, 1), " dB")
  for (sub in list(filled, open_)) {
    best <- sub$frequency_kHz[which.min(sub$threshold_dB_SPL)]
    if (!best %in% c(8, 10))
      warning("table check: abstract states best sensitivity at 8-10 kHz; digitised ",
              "minimum for one subject is at ", best, " kHz")
    t2 <- sub$threshold_dB_SPL[sub$frequency_kHz == 2]
    t4 <- sub$threshold_dB_SPL[sub$frequency_kHz == 4]
    t8 <- sub$threshold_dB_SPL[sub$frequency_kHz == 8]
    if (!(t4 > t2 && t4 > t8))
      warning("table check: text (p. 899) describes a notch at 4 kHz; digitised ",
              "2/4/8 kHz values for one subject are ", t2, " / ", t4, " / ", t8, " dB")
  }
  mean1 <- mean(m$threshold_dB_SPL_f[m$frequency_kHz == 1],
                m$threshold_dB_SPL_o[m$frequency_kHz == 1])
  if (abs(mean1 - 6) > 1)
    warning("table check: Table 1 gives the owl-monkey threshold at 1 kHz as 6 dB; ",
            "digitised subject mean is ", round(mean1, 1), " dB")
  mean_curve_min <- min((m$threshold_dB_SPL_f + m$threshold_dB_SPL_o) / 2)
  if (abs(mean_curve_min - (-8)) > 1.5)
    warning("table check: Table 1 gives the owl-monkey lowest threshold as -8 dB; ",
            "digitised mean-curve minimum is ", round(mean_curve_min, 1), " dB")

  write.csv(d, out_file, row.names = FALSE, na = "")
  message("wrote ", out_file, " (", nrow(d), " rows)")

  ## ---- release the public TSV once the registry row exists ------------------
  if (!is.null(registry_row)) {
    pub_dir <- file.path(repo_root, "__Public", "comparative-data")
    if (dir.exists(pub_dir)) {
      tsv_file <- file.path(pub_dir, paste0(expected_public_tsv_stem, ".tsv"))
      write.table(d, tsv_file, sep = "\t", row.names = FALSE, quote = TRUE, na = "")
      message("wrote public TSV ", tsv_file)
    }
  }
  invisible(d)
}
