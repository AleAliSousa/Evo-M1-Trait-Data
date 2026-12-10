## Heffner_Heffner_1993_Figure6.R — reader for Heffner & Heffner 1993, Fig. 6
##
## Item: Heffner_Heffner_1993_Figure6 — sound-localization performance
## (Hits - FA*Hits) as a function of the angle of separation, for a train
## of three 700 ms noise bursts (panel A) and a single 400 ms noise burst
## (panel B), four naked mole rats (Fig. 6, printed p. 424), digitised
## from the letter symbols. The solid line joins the per-angle means and
## the filled dots in panel B are those means; neither is extracted (the
## letters are the data). The dashed line at 0.50 is the threshold
## criterion, not data. All 50 points are primary.
##
## Inputs: the frozen digitisation (Heffner_Heffner_1993_Figure6_snapshot.csv).
## Outputs: Heffner_Heffner_1993_Figure6.csv (analysis file) and, on
##   registration, the public TSV (written by the release step, never here).
##
## Digitisation: PDF p. 7 rendered at 600 dpi. The angle axis is linear
## (least squares on the eight printed ticks: angle = -329.80 + 0.11325*x,
## max resid 0.2 deg); each panel's performance axis is calibrated from
## its own ticks (panel A: (1676.5 - y)/870; panel B: (2826.5 - y)/874;
## see reference_tables/Heffner_Heffner_1993_Figure6_calibration.csv).
## Letter centres are component centroids, split on grid crops where
## letters stack. Where letters are typeset in stacked pairs offset from
## the mean line (panel A at 120 and 180 degrees), centres are read as
## printed and the reading precision is widened to 0.05 (see README).
## Reading precision otherwise 0.02 isolated, 0.03 stacked/merged.
##
## In-reader checks are message()/warning() only.
## Run from the item folder:
##   source("Heffner_Heffner_1993_Figure6.R"); Heffner_Heffner_1993_Figure6(dir = ".")

Heffner_Heffner_1993_Figure6 <- function(dir = ".") {
  snapshot_file <- file.path(dir, "Heffner_Heffner_1993_Figure6_snapshot.csv")
  out_file      <- file.path(dir, "Heffner_Heffner_1993_Figure6.csv")

  snap <- read.csv(snapshot_file, stringsAsFactors = FALSE,
                   colClasses = c(angle_deg_nominal = "integer",
                                  angle_deg_from_x = "numeric",
                                  performance = "numeric",
                                  reading_precision = "numeric",
                                  source_page = "integer",
                                  source_x_px = "numeric",
                                  source_y_px = "numeric"))
  message("Heffner_Heffner_1993_Figure6: snapshot rows: ", nrow(snap))

  out <- data.frame(
    record_id                  = snap$record_id,
    row_type                   = snap$row_type,
    point_id                   = snap$point_id,
    species_as_published       = snap$species_as_published,
    Species                    = "Heterocephalus glaber",
    series_as_printed          = snap$series_as_printed,
    animal_id                  = paste("mole rat", snap$series_animal),
    sex                        = "",          # not stated in the paper
    age_years                  = 1L,          # "approximately 1 year old" (Methods, p. 420)
    plot_symbol                = snap$plot_symbol,
    panel                      = snap$panel,
    stimulus                   = ifelse(snap$panel == "A",
                                        "train of three 700 ms noise bursts",
                                        "single 400 ms noise burst"),
    angle_deg                  = snap$angle_deg_nominal,
    angle_basis                = snap$angle_basis,
    angle_deg_read_from_x      = snap$angle_deg_from_x,
    performance                = snap$performance,
    measure                    = "sound-localization performance (Hits - FA*Hits), noise burst(s)",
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
  ## 1. Row counts as printed: panel A 30 (2 at 6 deg, 4 at each of
  ##    20/30/45/60/90/120/180 deg); panel B 20 (1 at 30 deg, 3 at 45 deg,
  ##    4 at each of 60/80/120/180 deg).
  nA <- sum(out$panel == "A"); nB <- sum(out$panel == "B")
  if (nA != 30L || nB != 20L) {
    warning("panel row counts are A = ", nA, ", B = ", nB,
            "; expected 30 and 20")
  } else {
    message("panel row counts as printed: A 30, B 20 (total 50)")
  }

  ## 2. Thresholds (text, p. 424): the angle at which the per-angle mean
  ##    performance crosses the 0.50 criterion is 28 degrees for the
  ##    burst train and 63 degrees for the single burst. Recomputed here
  ##    by linear interpolation of the digitised per-angle means.
  crossing <- function(panel) {
    sub <- out[out$panel == panel, ]
    mm <- tapply(sub$performance, sub$angle_deg, mean)
    ang <- as.numeric(names(mm))
    i <- which(mm[-length(mm)] < 0.50 & mm[-1] >= 0.50)[1]
    ang[i] + (ang[i + 1] - ang[i]) * (0.50 - mm[i]) / (mm[i + 1] - mm[i])
  }
  cA <- crossing("A"); cB <- crossing("B")
  if (abs(cA - 28) > 3) {
    warning("panel A mean crossing is ", round(cA, 1),
            " deg; the text states 28 deg")
  } else {
    message("panel A mean 0.50 crossing = ", round(cA, 1),
            " deg (text: 28 deg)")
  }
  if (abs(cB - 63) > 3) {
    warning("panel B mean crossing is ", round(cB, 1),
            " deg; the text states 63 deg")
  } else {
    message("panel B mean 0.50 crossing = ", round(cB, 1),
            " deg (text: 63 deg)")
  }

  ## 3. Panel B's printed mean dots (not extracted) digitise at 0.269
  ##    (45 deg) and 0.675 (80 deg). The 80 deg dot matches the mean of
  ##    the four digitised letters (0.680); the 45 deg dot matches the
  ##    mean of the C and B letters alone (0.270), or of all four animals
  ##    with A at 0.0 (no A letter is plotted at 45 deg) - documented in
  ##    the README; the letters as printed are what is built.
  m45 <- mean(out$performance[out$panel == "B" & out$angle_deg == 45])
  m80 <- mean(out$performance[out$panel == "B" & out$angle_deg == 80])
  message("panel B letter means: 45 deg = ", round(m45, 3),
          " (printed dot 0.269; see README), 80 deg = ", round(m80, 3),
          " (printed dot 0.675)")

  write.csv(out, out_file, row.names = FALSE, na = "")
  message("wrote ", out_file, " (", nrow(out), " rows)")
  invisible(out)
}
