## Heffner_Heffner_1990_Figures1-2.R — reader for Heffner & Heffner 1990, Figs. 1-2
##
## Item: Heffner_Heffner_1990_Figures1-2 — absolute pure-tone thresholds
## (dB re 20 uN/m2, i.e. dB SPL re 20 uPa) by frequency for three pigs
## (Fig. 1, printed p. 233) and two goats (Fig. 2, printed p. 234), digitised
## from the letter symbols of the two audiogram figures. The letters are the
## individual animals' thresholds; the drawn line and its dots are the mean
## audiogram and are NOT extracted (Heffner_Masterton_1980 precedent).
##
## One row, pig C at 45 kHz, is parenthesised in print: no response at the
## intensity shown. It is carried with threshold NA (response = "no response");
## the snapshot keeps the digitised letter-centre position (81.7 dB) and the
## text value (no response at 84 dB, p. 233).
##
## Inputs: the frozen digitisation (Heffner_Heffner_1990_Figures1-2_snapshot.csv).
## Outputs: Heffner_Heffner_1990_Figures1-2.csv (analysis file) and, on
##   registration, the public TSV in __Public/comparative-data/ (written by
##   the release step, never by this reader).
##
## Digitisation method (recorded in the item README):
##   - PDF pp. 4-5 rendered at 600 dpi; axes calibrated per figure by least
##     squares on the printed ticks (see
##     reference_tables/Heffner_Heffner_1990_Figures1-2_calibration.csv):
##     Fig. 1: dB = 429.2853 - 0.095311*y (max resid 0.24 dB),
##             log2(Hz) = -14.527027 + 0.00805567*x (max resid 0.026 oct);
##     Fig. 2: dB = 117.3310 - 0.095697*y (max resid 0.13 dB),
##             log2(Hz) = 1.093359 + 0.00808611*x (max resid 0.018 oct).
##   - Letter centres located by template matching on the renders; the scan
##     tilt (~0.53 deg, axes rise to the right) is corrected before the y fit:
##     y_corr = y + tilt*(x - x_axis_x), tilt 0.00929 (Fig. 1) / 0.00917 (Fig. 2).
##   - Reading precision: 2 dB where the template match score is >= 0.87,
##     3 dB below it (overlapped letters); letter height is ~3.8 dB.
##
## In-reader checks are message()/warning() only; nothing is written to file.
## Run from the item folder (or set `dir`):
##   source("Heffner_Heffner_1990_Figures1-2.R"); Heffner_Heffner_1990_Figures1_2(dir = ".")

Heffner_Heffner_1990_Figures1_2 <- function(dir = ".") {
  snapshot_file <- file.path(dir, "Heffner_Heffner_1990_Figures1-2_snapshot.csv")
  out_file      <- file.path(dir, "Heffner_Heffner_1990_Figures1-2.csv")

  snap <- read.csv(snapshot_file, stringsAsFactors = FALSE,
                   colClasses = c(frequency_khz_nominal = "character",
                                  frequency_khz_from_x = "character",
                                  threshold_db_spl = "numeric",
                                  match_score = "numeric",
                                  source_page = "integer",
                                  source_x_px = "numeric",
                                  source_y_px = "numeric"))
  message("Heffner_Heffner_1990_Figures1-2: snapshot rows: ", nrow(snap))

  is_pig <- snap$species_as_published == "pig"
  noresponse <- snap$response == "no response"

  ## Subjects (Methods, pp. 231-232): three four-month-old female pigs —
  ## A Duroc, B Hampshire, C Yorkshire ("respectively") — and two
  ## six-month-old female goats of mixed breed.
  breed <- ifelse(is_pig,
                  ifelse(snap$series_as_printed == "A", "Duroc",
                  ifelse(snap$series_as_printed == "B", "Hampshire", "Yorkshire")),
                  "mixed breed")
  age_months <- ifelse(is_pig, 4L, 6L)

  precision <- ifelse(noresponse, NA_integer_,
                      ifelse(snap$match_score >= 0.87, 2L, 3L))

  out <- data.frame(
    record_id                  = snap$record_id,
    row_type                   = snap$row_type,
    point_id                   = snap$point_id,
    species_as_published       = snap$species_as_published,
    Species                    = ifelse(is_pig, "Sus scrofa", "Capra hircus"),
    series_as_printed          = snap$series_as_printed,
    animal_id                  = paste(snap$species_as_published, snap$series_as_printed),
    sex                        = "female",
    breed                      = breed,
    age_months                 = age_months,
    plot_symbol                = snap$plot_symbol,
    frequency_Hz               = as.numeric(snap$frequency_khz_nominal) * 1000,
    frequency_kHz              = as.numeric(snap$frequency_khz_nominal),
    frequency_basis            = snap$frequency_basis,
    frequency_kHz_read_from_x  = as.numeric(snap$frequency_khz_from_x),
    threshold_dB_SPL           = ifelse(noresponse, NA_real_, snap$threshold_db_spl),
    response                   = snap$response,
    measure                    = "absolute threshold (pure tone)",
    observation_level          = "individual animal",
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
  ## 1. Row counts as printed: 12 per pig (11 frequencies + 45 kHz), 11 per goat
  ##    (no 32 Hz point in Fig. 2); no 64 kHz points anywhere (text, p. 233:
  ##    no pig heard 64 kHz at 74 dB; Fig. 2 likewise ends at 45 kHz).
  cnt <- table(out$animal_id)
  expect <- c("pig A" = 12L, "pig B" = 12L, "pig C" = 12L, "goat A" = 11L, "goat B" = 11L)
  if (!identical(as.integer(cnt[names(expect)]), as.integer(expect))) {
    warning("unexpected per-animal row counts: ",
            paste(names(cnt), cnt, collapse = "; "))
  } else {
    message("per-animal row counts as printed: pigs 12/12/12, goats 11/11 (total 58)")
  }
  if (any(out$frequency_kHz == 64)) {
    warning("a 64 kHz point is present, but neither figure plots one")
  }

  ## 2. All thresholds inside the plotted axis range (-20 to 90 dB).
  if (any(out$threshold_dB_SPL < -20 | out$threshold_dB_SPL > 90, na.rm = TRUE)) {
    warning("threshold outside the plotted axis range (-20..90 dB)")
  } else {
    message("all thresholds inside the plotted axis range (-20..90 dB)")
  }

  ## 3. Exactly one no-response row: pig C at 45 kHz (text, p. 233).
  nr <- out[out$response == "no response", ]
  if (nrow(nr) != 1L || nr$animal_id != "pig C" || nr$frequency_kHz != 45) {
    warning("expected exactly one no-response row (pig C, 45 kHz); found ", nrow(nr))
  } else {
    message("one no-response row: pig C at 45 kHz, threshold NA, as printed (parenthesised)")
  }

  ## 4. Best sensitivity (text, p. 233 and abstract): pigs 9 dB at 8 kHz
  ##    (mean of the three animals); goats -11 dB at 2 kHz (mean of two).
  pig8 <- mean(out$threshold_dB_SPL[out$Species == "Sus scrofa" & out$frequency_kHz == 8])
  if (abs(pig8 - 9) > 2) {
    warning("pig mean at 8 kHz is ", round(pig8, 1), " dB; the text states 9 dB")
  } else {
    message("pig mean at 8 kHz = ", round(pig8, 1), " dB (text: 9 dB)")
  }
  goat2 <- mean(out$threshold_dB_SPL[out$Species == "Capra hircus" & out$frequency_kHz == 2])
  if (abs(goat2 - (-11)) > 2) {
    warning("goat mean at 2 kHz is ", round(goat2, 1), " dB; the text states -11 dB")
  } else {
    message("goat mean at 2 kHz = ", round(goat2, 1), " dB (text: -11 dB)")
  }

  ## 5. Every animal's own minimum sits at the species' stated best frequency
  ##    (8 kHz pigs, 2 kHz goats).
  for (a in names(expect)) {
    sub <- out[out$animal_id == a & out$response == "threshold", ]
    best <- sub$frequency_kHz[which.min(sub$threshold_dB_SPL)]
    want <- if (grepl("pig", a)) 8 else 2
    if (best != want) {
      warning(a, ": digitised minimum is at ", best, " kHz, expected ", want, " kHz")
    }
  }
  message("per-animal minima checked against the stated best frequencies (8 kHz pigs, 2 kHz goats)")

  ## 6. The stated 60 dB limits (Table I; abstract) must be bracketed by the
  ##    digitised means: pigs 42 Hz-40.5 kHz, goats 78 Hz-37 kHz. (The limits
  ##    were computed by the authors from their raw data; the printed letters
  ##    carry legibility offsets, so bracketing, not interpolation, is the
  ##    check the figure supports. Log-interpolation of the low-frequency
  ##    means gives 42.6 Hz and 79.1 Hz — see the internal check.)
  m <- function(sp, khz) mean(out$threshold_dB_SPL[out$Species == sp & out$frequency_kHz == khz],
                              na.rm = TRUE)
  bracket_ok <-
    m("Sus scrofa", 0.032) > 60 && m("Sus scrofa", 0.063) < 60 &&
    m("Sus scrofa", 32) < 60 && m("Sus scrofa", 45) > 60 &&
    m("Capra hircus", 0.063) > 60 && m("Capra hircus", 0.125) < 60 &&
    m("Capra hircus", 32) < 60 && m("Capra hircus", 45) > 60
  if (!bracket_ok) {
    warning("digitised means do not bracket the stated 60 dB limits (42 Hz-40.5 kHz pigs; 78 Hz-37 kHz goats)")
  } else {
    message("digitised means bracket all four stated 60 dB limits (42 Hz / 40.5 kHz pigs; 78 Hz / 37 kHz goats)")
  }

  write.csv(out, out_file, row.names = FALSE, na = "")
  message("wrote ", out_file, " (", nrow(out), " rows)")
  invisible(out)
}
