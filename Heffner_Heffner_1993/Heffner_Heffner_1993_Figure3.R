## Heffner_Heffner_1993_Figure3.R — reader for Heffner & Heffner 1993, Fig. 3
##
## Item: Heffner_Heffner_1993_Figure3 — temporal summation: detection
## thresholds (dB SPL) for broadband noise bursts of 100-1000 ms in four
## naked mole rats and two chinchillas (Fig. 3, printed p. 423), digitised
## from the letter symbols. All 20 points are this study's own measurements
## (the chinchillas are comparison subjects tested here, Methods p. 420).
##
## Inputs: the frozen digitisation (Heffner_Heffner_1993_Figure3_snapshot.csv).
## Outputs: Heffner_Heffner_1993_Figure3.csv (analysis file) and, on
##   registration, the public TSV (written by the release step, never here).
##
## Digitisation: PDF p. 6 rendered at 600 dpi; y axis calibrated by least
## squares on the printed ticks (dB = 96.42 - 0.03990*y, max resid 0.09 dB;
## see reference_tables/Heffner_Heffner_1993_Figure3_calibration.csv). The
## x axis is categorical (printed duration columns). Letter centres are
## component centroids, split on grid crops where letters merge.
## Reading precision: 1 dB isolated, 2 dB merged pairs.
##
## In-reader checks are message()/warning() only.
## Run from the item folder:
##   source("Heffner_Heffner_1993_Figure3.R"); Heffner_Heffner_1993_Figure3(dir = ".")

Heffner_Heffner_1993_Figure3 <- function(dir = ".") {
  snapshot_file <- file.path(dir, "Heffner_Heffner_1993_Figure3_snapshot.csv")
  out_file      <- file.path(dir, "Heffner_Heffner_1993_Figure3.csv")

  snap <- read.csv(snapshot_file, stringsAsFactors = FALSE,
                   colClasses = c(duration_ms = "integer",
                                  value_db_spl = "numeric",
                                  reading_precision_db = "integer",
                                  source_page = "integer",
                                  source_x_px = "numeric",
                                  source_y_px = "numeric"))
  message("Heffner_Heffner_1993_Figure3: snapshot rows: ", nrow(snap))

  is_mr <- snap$species_as_published == "mole rat"
  out <- data.frame(
    record_id                  = snap$record_id,
    row_type                   = snap$row_type,
    point_id                   = snap$point_id,
    species_as_published       = snap$species_as_published,
    Species                    = ifelse(is_mr, "Heterocephalus glaber",
                                        "Chinchilla laniger"),
    series_as_printed          = snap$series_as_printed,
    animal_id                  = paste(snap$species_as_published,
                                       snap$series_as_printed),
    sex                        = "",          # not stated in the paper
    age_years                  = ifelse(is_mr, 1L, NA_integer_),  # mole rats "approximately 1 year old" (p. 420); chinchilla age not stated
    plot_symbol                = snap$plot_symbol,
    duration_ms                = snap$duration_ms,
    duration_basis             = snap$duration_basis,
    threshold_dB_SPL           = snap$value_db_spl,
    measure                    = "detection threshold (broadband noise burst)",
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

  ## ---- in-reader checks -------------------------------------------------
  ## 1. Row counts as printed: mole rats 4 durations x 4 animals = 16;
  ##    chinchillas 2 durations x 2 animals = 4.
  cnt <- table(out$animal_id)
  expect <- c("mole rat A" = 4L, "mole rat B" = 4L, "mole rat C" = 4L,
              "mole rat D" = 4L, "chinchilla A" = 2L, "chinchilla B" = 2L)
  if (!identical(as.integer(cnt[names(expect)]), as.integer(expect))) {
    warning("unexpected per-animal row counts: ",
            paste(names(cnt), cnt, collapse = "; "))
  } else {
    message("per-animal row counts as printed: mole rats 4/4/4/4, chinchillas 2/2 (total 20)")
  }

  mm <- function(sp, ms) mean(out$threshold_dB_SPL[out$species_as_published == sp &
                                                   out$duration_ms == ms])

  ## 2. Temporal integration in the mole rats (text, p. 422): the
  ##    1000 ms threshold averages 8.5 dB lower than the 100 ms threshold.
  imp <- mm("mole rat", 100) - mm("mole rat", 1000)
  if (abs(imp - 8.5) > 1) {
    warning("mole-rat improvement 100->1000 ms is ", round(imp, 1),
            " dB; the text states 8.5 dB")
  } else {
    message("mole-rat improvement 100->1000 ms = ", round(imp, 1),
            " dB (text: 8.5 dB)")
  }

  ## 3. Chinchillas improved only 2 dB (text, p. 423).
  impc <- mm("chinchilla", 100) - mm("chinchilla", 1000)
  if (abs(impc - 2) > 1) {
    warning("chinchilla improvement is ", round(impc, 1),
            " dB; the text states 2 dB")
  } else {
    message("chinchilla improvement 100->1000 ms = ", round(impc, 1),
            " dB (text: 2 dB)")
  }

  ## 4. Sensitivity gap (text, p. 423): chinchillas were 35-40 dB more
  ##    sensitive than mole rats "at all durations". The digitised gap is
  ##    35.0 dB at 1000 ms (inside the stated range) but 41.9 dB at
  ##    100 ms (about 2 dB outside it) - a soft discrepancy between the
  ##    text's rounded range and the printed letters, documented in the
  ##    README; the 1000 ms check must pass, the 100 ms one warns.
  gap1000 <- mm("mole rat", 1000) - mm("chinchilla", 1000)
  if (gap1000 < 34 || gap1000 > 41) {
    warning("gap at 1000 ms is ", round(gap1000, 1),
            " dB; the text states 35-40 dB")
  } else {
    message("sensitivity gap at 1000 ms = ", round(gap1000, 1),
            " dB (text: 35-40 dB)")
  }
  gap100 <- mm("mole rat", 100) - mm("chinchilla", 100)
  if (gap100 < 35 || gap100 > 40) {
    warning("sensitivity gap at 100 ms is ", round(gap100, 1),
            " dB, outside the text's rounded 35-40 dB range ",
            "(documented in the README)")
  }

  write.csv(out, out_file, row.names = FALSE, na = "")
  message("wrote ", out_file, " (", nrow(out), " rows)")
  invisible(out)
}
