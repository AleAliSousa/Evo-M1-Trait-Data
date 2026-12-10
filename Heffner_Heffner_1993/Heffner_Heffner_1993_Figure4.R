## Heffner_Heffner_1993_Figure4.R — reader for Heffner & Heffner 1993, Fig. 4
##
## Item: Heffner_Heffner_1993_Figure4 — sound-localization performance
## (Hits - FA*Hits) for single noise bursts of 100-1000 ms at 180 degrees
## separation, four naked mole rats (Fig. 4, printed p. 423), digitised
## from the letter symbols. The dashed line is the chance level and is not
## data. All 36 points are primary.
##
## Inputs: the frozen digitisation (Heffner_Heffner_1993_Figure4_snapshot.csv).
## Outputs: Heffner_Heffner_1993_Figure4.csv (analysis file) and, on
##   registration, the public TSV (written by the release step, never here).
##
## Digitisation: PDF p. 6 rendered at 600 dpi; axes calibrated by least
## squares on the printed ticks (performance = 5.4747 - 0.0009854*y, max
## resid 0.004; duration_ms = -783.5 + 0.4878*x, max resid 3 ms; see
## reference_tables/Heffner_Heffner_1993_Figure4_calibration.csv). Letter
## centres are component centroids, split on grid crops where letters
## merge with each other or with the connecting lines.
## Reading precision: 0.02 isolated, 0.03 merged.
##
## In-reader checks are message()/warning() only.
## Run from the item folder:
##   source("Heffner_Heffner_1993_Figure4.R"); Heffner_Heffner_1993_Figure4(dir = ".")

Heffner_Heffner_1993_Figure4 <- function(dir = ".") {
  snapshot_file <- file.path(dir, "Heffner_Heffner_1993_Figure4_snapshot.csv")
  out_file      <- file.path(dir, "Heffner_Heffner_1993_Figure4.csv")

  snap <- read.csv(snapshot_file, stringsAsFactors = FALSE,
                   colClasses = c(duration_ms = "integer",
                                  duration_ms_from_x = "integer",
                                  performance = "numeric",
                                  reading_precision = "numeric",
                                  source_page = "integer",
                                  source_x_px = "numeric",
                                  source_y_px = "numeric"))
  message("Heffner_Heffner_1993_Figure4: snapshot rows: ", nrow(snap))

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
    duration_ms                = snap$duration_ms,
    duration_basis             = snap$duration_basis,
    duration_ms_read_from_x    = snap$duration_ms_from_x,
    angle_of_separation_deg    = 180L,
    performance                = snap$performance,
    measure                    = "sound-localization performance (Hits - FA*Hits), single noise burst, 180 deg separation",
    observation_level          = "individual animal",
    n_individuals              = 1L,
    reading_precision          = snap$reading_precision,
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
  ## 1. Row counts as printed: 9 durations x 4 animals.
  cnt <- table(out$animal_id)
  if (!identical(as.integer(cnt), rep(9L, 4L))) {
    warning("unexpected per-animal row counts: ",
            paste(names(cnt), cnt, collapse = "; "))
  } else {
    message("per-animal row counts as printed: 9/9/9/9 (total 36)")
  }

  ## The dashed chance line digitises at 0.352 on this calibration.
  chance <- 0.352
  at <- function(animal, ms) out$performance[out$animal_id == animal &
                                             out$duration_ms == ms]

  ## 2. Text (p. 423): all animals localize bursts of 700 ms or longer
  ##    with performance exceeding 0.80.
  long <- out$performance[out$duration_ms >= 700]
  if (any(long <= 0.80)) {
    warning("a >=700 ms performance is <= 0.80 (min ",
            round(min(long), 3), "); the text states all exceed 0.80")
  } else {
    message("all 700/800/1000 ms performances exceed 0.80 (min ",
            round(min(long), 3), "), as stated")
  }

  ## 3. Text (p. 423): animals A and C were unable to localize bursts
  ##    shorter than 300 ms (below chance); B and D could localize the
  ##    100 ms burst above chance (D only marginally: 0.373 vs 0.352).
  below <- c(at("mole rat A", 100), at("mole rat A", 200),
             at("mole rat C", 100), at("mole rat C", 200))
  if (any(below >= chance)) {
    warning("an A/C sub-300 ms performance is at or above chance: ",
            paste(round(below, 3), collapse = ", "))
  } else {
    message("A and C at 100/200 ms are all below chance (",
            paste(round(below, 3), collapse = ", "), "), as stated")
  }
  above <- c(at("mole rat B", 100), at("mole rat D", 100))
  if (any(above <= chance)) {
    warning("a B/D 100 ms performance is at or below chance: ",
            paste(round(above, 3), collapse = ", "))
  } else {
    message("B and D at 100 ms are above chance (",
            paste(round(above, 3), collapse = ", "), "), as stated")
  }

  write.csv(out, out_file, row.names = FALSE, na = "")
  message("wrote ", out_file, " (", nrow(out), " rows)")
  invisible(out)
}
