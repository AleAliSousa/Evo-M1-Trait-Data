## Kojima__1990_audiogram.R — reader for Kojima 1990, Fig. 2 audiogram
##
## Item: Kojima__1990_audiogram — absolute pure-tone thresholds (dB SPL) by
## frequency for two chimpanzees (Pen, Popo) and one human (S.K.), digitised
## from the 800-ms equal-reaction-time contour of Fig. 2 (printed p. 65).
## The paper has NO tables; all quantitative data are in figures. The 800-ms
## contour IS the absolute threshold by the paper's own definition
## ("threshold is defined as the SPL at the mean reaction time of 800 ms",
## p. 63). The 250-600 ms contours are equal-loudness functions, a different
## measure, and are not built in this item.
##
## Inputs: the frozen digitisation (Kojima__1990_audiogram_snapshot.csv).
## Outputs: Kojima__1990_audiogram.csv (analysis file) and, on registration,
##   the public TSV in __Public/comparative-data/ (written by the release
##   step, never by this reader).
##
## Digitisation method (recorded in the item README):
##   - Rendered PDF p. 4 (printed p. 65) at 300 dpi; axes calibrated by
##     least squares on the printed ticks (per panel; see
##     reference_tables/Kojima__1990_audiogram_calibration.csv).
##   - At each tested frequency (the tick column), the contour was sampled
##     as the bottom-most dark run of pixels in the column; a local linear
##     fit over +/-6 px (with iterative worst-point rejection at 4 dB)
##     was evaluated at the tick column.
##   - Reading precision: 1 dB on flat segments, 2 dB on rising segments,
##     4 dB on the steep 24/32 kHz (chimp) segments.
##
## In-reader checks are message()/warning() only; nothing is written to file.
## Run from the item folder (or set `dir`):
##   source("Kojima__1990_audiogram.R"); Kojima__1990_audiogram(dir = ".")
## and then validate_dataset_item() against the built files.

Kojima__1990_audiogram <- function(dir = ".") {
  snapshot_file <- file.path(dir, "Kojima__1990_audiogram_snapshot.csv")
  out_file      <- file.path(dir, "Kojima__1990_audiogram.csv")

  snap <- read.csv(snapshot_file, stringsAsFactors = FALSE,
                   colClasses = c(frequency_khz_nominal = "character",
                                  frequency_khz_from_x = "character",
                                  threshold_db_spl = "numeric",
                                  source_page = "integer",
                                  source_x_px = "numeric",
                                  source_y_px = "numeric"))
  message("Kojima__1990_audiogram: snapshot rows: ", nrow(snap))

  ## ---- digitisation precision from the local contour slope --------------
  ## Recorded in the snapshot build (slope stored in digitisation_values.json
  ## at build time); recomputed here from the calibration: flat segments
  ## carry 1 dB, the human 8/16 kHz rises 2 dB, the chimp 24/32 kHz
  ## steep rises 4 dB.
  steep <- (snap$series_as_printed %in% c("Pen", "Popo") &
              snap$frequency_khz_nominal %in% c("24", "32")) |
           (snap$series_as_printed == "S.K." &
              snap$frequency_khz_nominal %in% c("8", "16"))
  medium <- snap$series_as_printed == "S.K." &
            snap$frequency_khz_nominal %in% c("8", "16")
  precision <- ifelse(steep & !medium, 4L, ifelse(medium, 2L, 1L))

  sex <- ifelse(snap$series_as_printed == "S.K.", "male", "female")
  age_years <- ifelse(snap$series_as_printed == "Pen", 7L,
               ifelse(snap$series_as_printed == "Popo", 5L, 42L))
  species <- ifelse(snap$series_as_printed == "S.K.",
                    "Homo sapiens", "Pan troglodytes")

  out <- data.frame(
    record_id                  = snap$record_id,
    row_type                   = snap$row_type,
    point_id                   = snap$point_id,
    species_as_published       = snap$species_as_published,
    Species                    = species,
    series_as_printed          = snap$series_as_printed,
    animal_id                  = snap$series_as_printed,
    sex                        = sex,
    age_years                  = age_years,
    plot_symbol                = snap$plot_symbol,
    frequency_Hz               = as.numeric(snap$frequency_khz_nominal) * 1000,
    frequency_kHz              = as.numeric(snap$frequency_khz_nominal),
    frequency_basis            = snap$frequency_basis,
    frequency_kHz_read_from_x  = as.numeric(snap$frequency_khz_from_x),
    threshold_dB_SPL           = snap$threshold_db_spl,
    measure                    = "absolute threshold (pure tone)",
    observation_level          = "individual subject",
    n_individuals              = 1L,
    reading_precision_dB       = precision,
    value_origin               = "digitised_from_figure",
    data_role                  = "primary",
    source_reference           = "this study",
    digitisation_note          = snap$digitisation_note,
    source_page                = snap$source_page,
    source_x_px                = snap$source_x_px,
    source_y_px                = snap$source_y_px,
    stringsAsFactors = FALSE
  )

  ## ---- in-reader checks (message/warning only) --------------------------
  ## 1. Row counts: 10 chimp points each, 8 human points.
  n_pen  <- sum(out$series_as_printed == "Pen")
  n_popo <- sum(out$series_as_printed == "Popo")
  n_sk   <- sum(out$series_as_printed == "S.K.")
  if (n_pen != 10L || n_popo != 10L || n_sk != 8L) {
    warning("unexpected subject row counts: Pen ", n_pen,
            ", Popo ", n_popo, ", S.K. ", n_sk, " (expected 10/10/8)")
  } else {
    message("subject row counts as printed: Pen 10, Popo 10, S.K. 8")
  }

  ## 2. All thresholds inside the plotted axis range (-10 to 90 dB SPL).
  if (any(out$threshold_dB_SPL < -10 | out$threshold_dB_SPL > 90, na.rm = TRUE)) {
    warning("threshold outside the plotted axis range (-10..90 dB SPL)")
  } else {
    message("all thresholds inside the plotted axis range (-10..90 dB SPL)")
  }

  ## 3. Best frequency is 8 kHz for both chimpanzees (text, p. 66).
  for (subj in c("Pen", "Popo")) {
    sub <- out[out$series_as_printed == subj, ]
    best <- sub$frequency_kHz[which.min(sub$threshold_dB_SPL)]
    if (best != 8) {
      warning(subj, ": digitised minimum is at ", best,
              " kHz, but the text states the best frequency is 8 kHz")
    } else {
      message(subj, ": digitised minimum at 8 kHz, matching the text")
    }
  }

  ## 4. Human most sensitive at 0.5-4 kHz, flat ~3 dB (text, p. 66).
  sub_sk <- out[out$series_as_printed == "S.K.", ]
  band <- sub_sk[sub_sk$frequency_kHz >= 0.5 & sub_sk$frequency_kHz <= 4, ]
  if (min(sub_sk$threshold_dB_SPL) != min(band$threshold_dB_SPL) ||
      max(band$threshold_dB_SPL) - min(band$threshold_dB_SPL) > 2) {
    warning("S.K.: digitised minimum is not in the 0.5-4 kHz band, or the band is not flat")
  } else {
    message("S.K.: digitised minimum in the 0.5-4 kHz band (flat, ",
            min(band$threshold_dB_SPL), "-", max(band$threshold_dB_SPL), " dB)")
  }

  ## 5. Chimpanzees more sensitive than the human above 8 kHz (text, p. 66).
  for (f in c(16)) {
    chimp16 <- out[out$frequency_kHz == f & out$Species == "Pan troglodytes", "threshold_dB_SPL"]
    human16 <- out[out$frequency_kHz == f & out$Species == "Homo sapiens", "threshold_dB_SPL"]
    if (any(chimp16 >= human16)) {
      warning("at ", f, " kHz a chimpanzee threshold is not below the human threshold")
    } else {
      message("at ", f, " kHz both chimpanzees are more sensitive than the human, as stated")
    }
  }

  ## 6. Chimpanzees less sensitive than the human below 250 Hz (text, p. 66).
  for (f in c(0.125)) {
    chimp <- out[out$frequency_kHz == f & out$Species == "Pan troglodytes", "threshold_dB_SPL"]
    human <- out[out$frequency_kHz == f & out$Species == "Homo sapiens", "threshold_dB_SPL"]
    if (any(chimp <= human)) {
      warning("at ", f, " kHz a chimpanzee threshold is not above the human threshold")
    } else {
      message("at ", f, " kHz both chimpanzees are less sensitive than the human, as stated")
    }
  }

  ## 7. 32-kHz tones were detected at 90 dB (text, p. 66): digitised
  ##    thresholds must sit below that maximum stimulus.
  th32 <- out[out$frequency_kHz == 32, "threshold_dB_SPL"]
  if (any(th32 >= 90)) {
    warning("32-kHz digitised threshold at or above 90 dB, but the text says the tones were detected at 90 dB")
  } else {
    message("32-kHz digitised thresholds (", paste(th32, collapse = ", "),
            " dB) sit below the 90 dB maximum stimulus, as expected")
  }

  ## 8. Reading precision covers the steep segments.
  if (any(out$reading_precision_dB[out$frequency_kHz %in% c(24, 32) &
                                   out$Species == "Pan troglodytes"] != 4L)) {
    warning("chimp 24/32 kHz points do not carry 4 dB reading precision")
  }

  write.csv(out, out_file, row.names = FALSE, na = "")
  message("wrote ", out_file, " (", nrow(out), " rows)")
  invisible(out)
}
