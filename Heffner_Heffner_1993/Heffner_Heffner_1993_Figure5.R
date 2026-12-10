## Heffner_Heffner_1993_Figure5.R — reader for Heffner & Heffner 1993, Fig. 5
##
## Item: Heffner_Heffner_1993_Figure5 — sound-localization performance
## (Hits - FA*Hits) at 180 degrees separation as a function of hearing
## level (dB above the animal's own threshold for that duration), for
## 1.0 s (filled dots) and 0.1 s (open dots) noise bursts, one panel per
## mole rat (Fig. 5, printed p. 424). All 16 points are primary.
##
## Design (text, pp. 423-424 and Fig. 5 caption): each animal was tested
## at the two hearing levels its two durations originally had (e.g. mole
## rat A: 1.0 s at 28 dB HL, 0.1 s at 18 dB HL), then retested with the
## levels swapped, so every panel shows both durations at both levels.
## The dashed line is the .01 level of chance, which varies between
## individuals with their false-alarm rates (caption); it is not data.
##
## Inputs: the frozen digitisation (Heffner_Heffner_1993_Figure5_snapshot.csv).
## Outputs: Heffner_Heffner_1993_Figure5.csv (analysis file) and, on
##   registration, the public TSV (written by the release step, never here).
##
## Digitisation: PDF p. 7 rendered at 600 dpi; each panel calibrated from
## its own printed ticks (performance = (zero_row - y)/scale; see
## reference_tables/Heffner_Heffner_1993_Figure5_calibration.csv; max tick
## residual 0.008). Dot centres are component centroids, or ring centres
## read on panel grid crops where a dot merges with its connecting line
## or sits on the chance dashes. Reading precision 0.02 (0.03 on the
## chance line / overlapping dashes).
##
## In-reader checks are message()/warning() only.
## Run from the item folder:
##   source("Heffner_Heffner_1993_Figure5.R"); Heffner_Heffner_1993_Figure5(dir = ".")

Heffner_Heffner_1993_Figure5 <- function(dir = ".") {
  snapshot_file <- file.path(dir, "Heffner_Heffner_1993_Figure5_snapshot.csv")
  out_file      <- file.path(dir, "Heffner_Heffner_1993_Figure5.csv")

  snap <- read.csv(snapshot_file, stringsAsFactors = FALSE,
                   colClasses = c(duration_s = "numeric",
                                  hearing_level_db = "integer",
                                  performance = "numeric",
                                  reading_precision = "numeric",
                                  source_page = "integer",
                                  source_x_px = "numeric",
                                  source_y_px = "numeric"))
  message("Heffner_Heffner_1993_Figure5: snapshot rows: ", nrow(snap))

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
    panel                      = snap$panel,
    duration_s                 = snap$duration_s,
    hearing_level_dB           = snap$hearing_level_db,
    hearing_level_basis        = snap$hearing_level_basis,
    angle_of_separation_deg    = 180L,
    performance                = snap$performance,
    measure                    = "sound-localization performance (Hits - FA*Hits), noise burst, 180 deg separation",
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
  ## 1. Row counts as printed: 2 durations x 2 hearing levels per animal.
  cnt <- table(out$animal_id)
  if (!identical(as.integer(cnt), rep(4L, 4L))) {
    warning("unexpected per-animal row counts: ",
            paste(names(cnt), cnt, collapse = "; "))
  } else {
    message("per-animal row counts as printed: 4/4/4/4 (total 16)")
  }

  ## Panel chance levels (.01 level, caption) digitised from each panel's
  ## dashed line on the same calibration.
  chance <- c("mole rat A" = 0.406, "mole rat B" = 0.399,
              "mole rat C" = 0.416, "mole rat D" = 0.408)

  ## 2. Caption/text: the animals could not localize the 0.1 s burst above
  ##    chance regardless of intensity — every 0.1 s point must sit at or
  ##    below its panel's chance line (two sit within reading precision
  ##    of it: C at 25 dB HL, 0.405 vs 0.416; D at 30 dB HL, 0.400 vs 0.408).
  short <- out[out$duration_s == 0.1, ]
  over <- short$performance - chance[short$animal_id]
  if (any(over > 0.005)) {
    warning("a 0.1 s performance exceeds its panel chance level by ",
            round(max(over), 3), "; the caption states none could")
  } else {
    message("all eight 0.1 s performances are at or below their panel ",
            "chance levels, as the caption states")
  }

  ## 3. Caption/text: the 1.0 s burst was localized well above chance at
  ##    both intensities — every 1.0 s point must exceed its panel's
  ##    chance level by at least 0.25.
  long <- out[out$duration_s == 1.0, ]
  margin <- long$performance - chance[long$animal_id]
  if (any(margin < 0.25)) {
    warning("a 1.0 s performance is only ", round(min(margin), 3),
            " above chance; the text states well above at both intensities")
  } else {
    message("all eight 1.0 s performances are well above chance ",
            "(min margin ", round(min(margin), 3), "), as stated")
  }

  write.csv(out, out_file, row.names = FALSE, na = "")
  message("wrote ", out_file, " (", nrow(out), " rows)")
  invisible(out)
}
