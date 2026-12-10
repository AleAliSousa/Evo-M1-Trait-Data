## Heffner_Heffner_1985_b_audiogram.R — reader for Heffner & Heffner 1985,
## Fig. 2 audiogram (domestic cat).
##
## Item: Heffner_Heffner_1985_b_audiogram — behavioural pure-tone thresholds
## (dB SPL) by frequency for two domestic cats (A and B), their mean, the
## Neff & Hind (1955) average cat audiogram re-plotted in the same figure
## (series 'N', secondary), and the measured background-noise levels (small
## dots, per the figure caption), digitised from Fig. 2 (printed p. 87).
## The paper has NO tables; all quantitative data are in figures. The item
## name carries the suffix _b because the registry's Heffner_Heffner_1985
## (rows 492-494) is the authors' least-weasel paper of the same year.
##
## Inputs: the frozen digitisation
##   (Heffner_Heffner_1985_b_audiogram_snapshot.csv).
## Outputs: Heffner_Heffner_1985_b_audiogram.csv (analysis file) and, on
##   registration, the public TSV in __Public/comparative-data/ (written by
##   the release step, never by this reader).
##
## Digitisation method (recorded in the item README):
##   - PDF p. 3 (printed p. 87) rendered at 600 dpi; axes calibrated by
##     least squares on the printed ticks (see
##     reference_tables/Heffner_Heffner_1985_b_audiogram_calibration.csv):
##     dB = -0.070696 * y_px + 121.285 (max residual 0.12 dB);
##     log2(kHz) = 0.007129 * x_px - 8.8060 (max residual 0.016 octaves).
##   - Point positions are connected-component centroids of the letter
##     glyphs (A, B, N), the filled mean dots and the small noise dots,
##     with narrow column profiles and template matching for glyphs merged
##     with their connecting lines. Where the A and B glyphs are stacked on
##     the mean line (0.125, 4, 16 kHz) no dot is printed and the mean is
##     the line vertex.
##   - Reading precision: 1 dB for clean glyphs/dots, 2 dB for glyphs
##     merged with their connecting line, the line-merged 91 kHz mean dot
##     and the axis-edge first noise dot.
##
## In-reader checks are message()/warning() only; nothing is written to file.
## Run from the item folder (or set `dir`):
##   source("Heffner_Heffner_1985_b_audiogram.R");
##   Heffner_Heffner_1985_b_audiogram(dir = ".")
## and then validate_dataset_item() against the built files.

Heffner_Heffner_1985_b_audiogram <- function(dir = ".") {
  snapshot_file <- file.path(dir, "Heffner_Heffner_1985_b_audiogram_snapshot.csv")
  out_file      <- file.path(dir, "Heffner_Heffner_1985_b_audiogram.csv")

  snap <- read.csv(snapshot_file, stringsAsFactors = FALSE,
                   colClasses = c(frequency_khz_nominal = "character",
                                  frequency_khz_from_x = "character",
                                  value_db_spl = "numeric",
                                  source_page = "integer",
                                  source_x_px = "numeric",
                                  source_y_px = "numeric"))
  message("Heffner_Heffner_1985_b_audiogram: snapshot rows: ", nrow(snap))

  series <- snap$series_as_printed
  is_n   <- series == "N"
  is_noise <- series == "noise"

  precision <- ifelse(grepl("reading precision 2 dB", snap$digitisation_note) |
                      snap$point_id %in% c("P39", "P53"), 2L, 1L)

  out <- data.frame(
    record_id                  = snap$record_id,
    row_type                   = snap$row_type,
    point_id                   = snap$point_id,
    species_as_published       = snap$species_as_published,
    Species                    = "Felis catus",
    series_as_printed          = series,
    animal_id                  = ifelse(series %in% c("A", "B"), series,
                                 ifelse(series == "mean", "mean",
                                 ifelse(is_n, "Neff & Hind average", ""))),
    sex                        = "",
    age_years                  = "",
    plot_symbol                = snap$plot_symbol,
    frequency_Hz               = as.numeric(snap$frequency_khz_nominal) * 1000,
    frequency_kHz              = as.numeric(snap$frequency_khz_nominal),
    frequency_basis            = snap$frequency_basis,
    frequency_kHz_read_from_x  = as.numeric(snap$frequency_khz_from_x),
    value_dB_SPL               = snap$value_db_spl,
    measure                    = ifelse(is_noise, "background noise level",
                                        "absolute threshold (pure tone)"),
    observation_level          = ifelse(series %in% c("A", "B"), "individual subject",
                                 ifelse(series == "mean", "mean of 2 individuals",
                                 ifelse(is_n, "mean of 3 individuals (Neff & Hind 1955)",
                                        "chamber measurement"))),
    n_individuals              = ifelse(series %in% c("A", "B"), 1L,
                                 ifelse(series == "mean", 2L,
                                 ifelse(is_n, 3L, NA_integer_))),
    reading_precision_dB       = precision,
    value_origin               = "digitised_from_figure",
    data_role                  = ifelse(is_n, "secondary", "primary"),
    source_reference           = ifelse(is_n, "Neff & Hind (1955)", "this study"),
    digitisation_note          = snap$digitisation_note,
    source_page                = snap$source_page,
    source_x_px                = snap$source_x_px,
    source_y_px                = snap$source_y_px,
    stringsAsFactors = FALSE
  )

  ## ---- in-reader checks (message/warning only) --------------------------
  ## 1. Row counts per series as printed: A 13, B 13, mean 13, N 13, noise 14.
  cnt <- table(out$series_as_printed)
  expected <- c(A = 13L, B = 13L, mean = 13L, N = 13L, noise = 14L)
  got <- as.integer(cnt[names(expected)])
  if (any(is.na(got)) || any(got != expected)) {
    warning("unexpected series row counts: ",
            paste(names(expected), got, collapse = ", "),
            " (expected A 13, B 13, mean 13, N 13, noise 14)")
  } else {
    message("series row counts as printed: A 13, B 13, mean 13, N 13, noise 14")
  }

  ## 2. All values inside the drawn axis extent (-20 to 90 dB SPL).
  if (any(out$value_dB_SPL < -20 | out$value_dB_SPL > 90, na.rm = TRUE)) {
    warning("value outside the drawn axis extent (-20..90 dB SPL)")
  } else {
    message("all values inside the drawn axis extent (-20..90 dB SPL)")
  }

  ## 3. The mean dots/vertices equal the mean of the A and B glyphs
  ##    (figure convention; tolerance 1 dB for glyph/dot reading error).
  A <- out[out$series_as_printed == "A", ]
  B <- out[out$series_as_printed == "B", ]
  M <- out[out$series_as_printed == "mean", ]
  mrg <- merge(A[, c("frequency_kHz", "value_dB_SPL")],
               B[, c("frequency_kHz", "value_dB_SPL")],
               by = "frequency_kHz", suffixes = c("_A", "_B"))
  mrg <- merge(mrg, M[, c("frequency_kHz", "value_dB_SPL")],
               by = "frequency_kHz")
  dev <- abs(mrg$value_dB_SPL - (mrg$value_dB_SPL_A + mrg$value_dB_SPL_B) / 2)
  if (nrow(mrg) != 13L || any(dev > 1.0)) {
    warning("mean series deviates from the A/B glyph mean by > 1 dB at ",
            sum(dev > 1.0), " frequencies (max ", round(max(dev), 2), " dB)")
  } else {
    message("mean dots/vertices match the A/B glyph means (max deviation ",
            round(max(dev), 2), " dB over 13 frequencies)")
  }

  ## 4. Text-stated values (p. 86): average 45 Hz threshold 75 dB SPL;
  ##    cat A's 45 Hz threshold 76 dB (Fig. 1 caption); average 91 kHz
  ##    threshold 80 dB SPL.
  mean45 <- M$value_dB_SPL[M$frequency_kHz == 0.045]
  a45    <- A$value_dB_SPL[A$frequency_kHz == 0.045]
  mean91 <- M$value_dB_SPL[M$frequency_kHz == 91]
  if (abs(mean45 - 75) > 1.5 || abs(a45 - 76) > 1.0 || abs(mean91 - 80) > 1.5) {
    warning("text-stated values not matched: mean(45 Hz) ", mean45,
            " (text 75), A(45 Hz) ", a45, " (caption 76), mean(91 kHz) ",
            mean91, " (text 80)")
  } else {
    message("text-stated values matched: mean(45 Hz) ", mean45,
            " dB (text 75), A(45 Hz) ", a45, " dB (caption 76), mean(91 kHz) ",
            mean91, " dB (text 80)")
  }

  ## 5. Provenance split: only the Neff & Hind series is secondary.
  if (any(out$data_role[out$series_as_printed == "N"] != "secondary") ||
      any(out$data_role[out$series_as_printed != "N"] != "primary")) {
    warning("data_role split is not N = secondary, all other series primary")
  } else {
    message("data_role split as expected: 53 primary, 13 secondary (Neff & Hind)")
  }

  write.csv(out, out_file, row.names = FALSE, na = "")
  message("wrote ", out_file, " (", nrow(out), " rows)")
  invisible(out)
}
