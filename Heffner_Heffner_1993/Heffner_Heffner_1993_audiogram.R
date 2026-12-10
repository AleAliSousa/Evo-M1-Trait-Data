## Heffner_Heffner_1993_audiogram.R — reader for Heffner & Heffner 1993, Fig. 2
##
## Item: Heffner_Heffner_1993_audiogram — absolute pure-tone thresholds
## (dB SPL re 20 uPa) by frequency for four naked mole rats (Fig. 2,
## printed p. 422), digitised from the letter symbols of the audiogram
## figure. The letters are the individual animals' thresholds; the drawn
## line and its dots are the mean audiogram and are NOT extracted
## (Heffner_Masterton_1980 precedent).
##
## Inputs: the frozen digitisation (Heffner_Heffner_1993_audiogram_snapshot.csv).
## Outputs: Heffner_Heffner_1993_audiogram.csv (analysis file) and, on
##   registration, the public TSV in __Public/comparative-data/ (written by
##   the release step, never by this reader).
##
## Digitisation method (recorded in the item README):
##   - PDF p. 5 rendered at 600 dpi; axes calibrated by least squares on the
##     printed ticks (see reference_tables/Heffner_Heffner_1993_audiogram_calibration.csv):
##     log2(Hz) = -21.0339 + 0.007877*x (max resid 0.022 octaves),
##     dB = 194.684 - 0.118905*y (max resid 0.17 dB).
##   - Letter centres measured on the render: component centroids for
##     isolated letters, grid-crop inspection for merged/overlapped letters.
##   - 13 test frequencies: octave steps 8 Hz-16 kHz. The Methods (p. 420)
##     state octave steps 8 Hz-8 kHz plus an additional threshold at
##     11,200 Hz and never mention 16 kHz, but Fig. 2 plots three letter
##     clusters right of 4 kHz and the Results (p. 422) state the animals
##     responded to 16 kHz; the figure and Results govern (see README).
##   - Reading precision: 1 dB isolated letters, 2 dB overlapped/merged,
##     3 dB for the 11.2 kHz B letter (assignment judgement, see README).
##
## In-reader checks are message()/warning() only; nothing is written to file.
## Run from the item folder (or set `dir`):
##   source("Heffner_Heffner_1993_audiogram.R"); Heffner_Heffner_1993_audiogram(dir = ".")

Heffner_Heffner_1993_audiogram <- function(dir = ".") {
  snapshot_file <- file.path(dir, "Heffner_Heffner_1993_audiogram_snapshot.csv")
  out_file      <- file.path(dir, "Heffner_Heffner_1993_audiogram.csv")

  snap <- read.csv(snapshot_file, stringsAsFactors = FALSE,
                   colClasses = c(frequency_khz_nominal = "character",
                                  frequency_khz_from_x = "character",
                                  value_db_spl = "numeric",
                                  reading_precision_db = "integer",
                                  source_page = "integer",
                                  source_x_px = "numeric",
                                  source_y_px = "numeric"))
  message("Heffner_Heffner_1993_audiogram: snapshot rows: ", nrow(snap))

  out <- data.frame(
    record_id                  = snap$record_id,
    row_type                   = snap$row_type,
    point_id                   = snap$point_id,
    species_as_published       = snap$species_as_published,
    Species                    = "Heterocephalus glaber",
    series_as_printed          = snap$series_as_printed,
    animal_id                  = paste("mole rat", snap$series_as_printed),
    sex                        = "",          # not stated in the paper
    age_years                  = 1L,          # "approximately 1 year old" (Methods, p. 420)
    plot_symbol                = snap$plot_symbol,
    frequency_Hz               = as.numeric(snap$frequency_khz_nominal) * 1000,
    frequency_kHz              = as.numeric(snap$frequency_khz_nominal),
    frequency_basis            = snap$frequency_basis,
    frequency_kHz_read_from_x  = as.numeric(snap$frequency_khz_from_x),
    threshold_dB_SPL           = snap$value_db_spl,
    measure                    = "absolute threshold (pure tone)",
    observation_level          = "individual animal",
    n_individuals              = 1L,
    reading_precision_dB       = snap$reading_precision_db,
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
  ## 1. Row counts as printed: 13 frequencies x 4 animals.
  cnt <- table(out$animal_id)
  if (!identical(as.integer(cnt), rep(13L, 4L))) {
    warning("unexpected per-animal row counts: ",
            paste(names(cnt), cnt, collapse = "; "))
  } else {
    message("per-animal row counts as printed: 13/13/13/13 (total 52)")
  }

  ## 2. All thresholds inside the plotted axis range (0 to 90 dB), allowing
  ##    each point its reading precision: the four 16 kHz letters straddle
  ##    the 90 dB tick (centres read 86.7-90.4 dB).
  if (any(out$threshold_dB_SPL < 0 - out$reading_precision_dB |
          out$threshold_dB_SPL > 90 + out$reading_precision_dB)) {
    warning("threshold outside the plotted axis range (0..90 dB) ",
            "by more than its reading precision")
  } else {
    message("all thresholds inside the plotted axis range (0..90 dB) ",
            "within reading precision")
  }

  m <- function(khz) mean(out$threshold_dB_SPL[out$frequency_kHz == khz])

  ## 3. Best sensitivity (text, pp. 418 and 422): the average audiogram's
  ##    minimum is 35 dB at 4 kHz.
  if (abs(m(4) - 35) > 2) {
    warning("mean at 4 kHz is ", round(m(4), 1), " dB; the text states 35 dB")
  } else {
    message("mean at 4 kHz = ", round(m(4), 1), " dB (text: 35 dB)")
  }
  means <- tapply(out$threshold_dB_SPL, out$frequency_kHz, mean)
  if (names(which.min(means)) != "4") {
    warning("digitised mean minimum is at ", names(which.min(means)),
            " kHz, expected 4 kHz")
  } else {
    message("digitised mean minimum is at 4 kHz, as stated")
  }

  ## 4. Low-frequency limit at 60 dB (text, p. 422 and abstract): 65 Hz.
  ##    Log-interpolation of the 63/125 Hz means.
  lf <- 63 * 2^((m(0.063) - 60) / (m(0.063) - m(0.125)))
  if (abs(lf - 65) > 4) {
    warning("interpolated low-frequency limit is ", round(lf, 1),
            " Hz; the text states 65 Hz")
  } else {
    message("interpolated low-frequency limit = ", round(lf, 1),
            " Hz (text: 65 Hz)")
  }

  ## 5. High-frequency limit at 60 dB (text: 12.8 kHz). The digitised means
  ##    bracket it (58.0 dB at 11.2 kHz, 88.5 dB at 16 kHz) but log-
  ##    interpolation of the means gives ~11.7 kHz, not 12.8 kHz: the
  ##    authors computed the limit from their raw thresholds (or from the
  ##    averaged curve of Fig. 12), and the printed letters carry legibility
  ##    offsets. Bracketing is the check the figure supports; the
  ##    interpolation gap is documented in the README, not hidden.
  if (!(m(11.2) < 60 && m(16) > 60)) {
    warning("digitised means do not bracket the stated 12.8 kHz limit")
  } else {
    message("digitised means bracket the stated high-frequency limit ",
            "(11.2 kHz mean ", round(m(11.2), 1), " dB; 16 kHz mean ",
            round(m(16), 1), " dB; stated limit 12.8 kHz)")
  }
  hf <- 11.2 * 2^((60 - m(11.2)) / (m(16) - m(11.2)))
  if (abs(hf - 12.8) > 0.5) {
    warning("interpolated high-frequency limit is ", round(hf, 2),
            " kHz vs the stated 12.8 kHz (documented in the README; ",
            "the compiled dataset's second-hand value is 11.48 kHz)")
  }

  ## 6. Midrange (text, p. 422): thresholds from 125 Hz to 2 kHz average
  ##    "around 40 dB" - the five frequency means must sit in 38-47 dB.
  mid <- means[c("0.125", "0.25", "0.5", "1", "2")]
  if (any(mid < 38 | mid > 47)) {
    warning("a midrange mean falls outside 38-47 dB: ",
            paste(names(mid), round(mid, 1), collapse = "; "))
  } else {
    message("midrange means (125 Hz-2 kHz) = ",
            paste(round(mid, 1), collapse = ", "), " dB (text: around 40 dB)")
  }

  write.csv(out, out_file, row.names = FALSE, na = "")
  message("wrote ", out_file, " (", nrow(out), " rows)")
  invisible(out)
}
