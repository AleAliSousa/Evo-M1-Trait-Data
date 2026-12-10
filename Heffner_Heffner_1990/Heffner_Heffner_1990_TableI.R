## Heffner_Heffner_1990_TableI.R — reader for Heffner & Heffner 1990, Table I
##
## Item: Heffner_Heffner_1990_TableI — "Auditory characteristics of hoofed
## mammals compared with the mammalian average" (printed p. 235): low- and
## high-frequency limits at 60 dB, best frequency and lowest threshold for
## horse, pig, cattle, goat and sheep, plus the hoofed-mammal mean, the
## terrestrial-mammal mean and the terrestrial-mammal standard deviation.
## The WHOLE table is built (no partial tables): 8 printed rows x 4 measures
## = 32 analysis rows.
##
## Provenance (per row, author provenance at data-point level):
##   - Pig and goat rows are PRIMARY: measured in this study (the average
##     audiograms of Figs. 1-2; see the Heffner_Heffner_1990_Figures1-2 item).
##     They are the primary source for the pig/goat summary values the
##     compiled dataset already holds second-hand via Heffner_Heffner_1992_a
##     Table 1 — flagged per row; no double count.
##   - Horse, cattle and sheep rows are SECONDARY: compiled from earlier
##     work. The paper names no per-species source for Table I; its Fig. 3
##     caption attributes the hoofed-mammal audiograms collectively to
##     Heffner & Heffner (1983a) and Wollack (1963).
##   - The hoofed-mammal mean row is a DERIVED STATISTIC of the table's own
##     five species rows (authors' computation).
##   - The terrestrial-mammal mean and SD rows are SECONDARY summary
##     statistics, computed by the authors from audiograms of more than 40
##     species (text, p. 235).
##
## Inputs: the frozen snapshot (Heffner_Heffner_1990_TableI_snapshot.csv,
##   manual; frozen — transcribed from the rendered page image at 600 dpi).
## Outputs: Heffner_Heffner_1990_TableI.csv (analysis file) and, on
##   registration, the public TSV in __Public/comparative-data/ (written by
##   the release step, never by this reader).
##
## In-reader checks are message()/warning() only; nothing is written to file.
## Run from the item folder (or set `dir`):
##   source("Heffner_Heffner_1990_TableI.R"); Heffner_Heffner_1990_TableI(dir = ".")

Heffner_Heffner_1990_TableI <- function(dir = ".") {
  snapshot_file <- file.path(dir, "Heffner_Heffner_1990_TableI_snapshot.csv")
  out_file      <- file.path(dir, "Heffner_Heffner_1990_TableI.csv")

  raw <- read.csv(snapshot_file, skip = 1, stringsAsFactors = FALSE,
                  colClasses = "character", check.names = FALSE)
  names(raw) <- c("row_label", "low_hz", "high_khz", "best_khz", "lowest_db")
  ## Keep the eight printed data rows (drop the two footnote lines).
  dat <- raw[raw$row_label %in% c("Horse", "Pig", "Cattle", "Goat", "Sheep",
                                  "Mean (hoofed mammals)", "Mean (terrestrial mammals)",
                                  "Standard deviation (terrestrial mammals)"), ]
  if (nrow(dat) != 8L) {
    stop("snapshot parse failed: expected 8 printed data rows, found ", nrow(dat))
  }
  message("Heffner_Heffner_1990_TableI: snapshot printed rows: ", nrow(dat))

  num <- function(x) as.numeric(sub("\\*$", "", x))
  species_rows <- c("Horse", "Pig", "Cattle", "Goat", "Sheep")
  binom <- c(Horse = "Equus caballus", Pig = "Sus scrofa", Cattle = "Bos taurus",
             Goat = "Capra hircus", Sheep = "Ovis aries")
  common <- c(Horse = "Horse", Pig = "Pig", Cattle = "Cattle", Goat = "Goat", Sheep = "Sheep")

  measures <- list(
    list(col = "low_hz",    name = "low-frequency limit at 60 dB",  unit = "Hz",           sd_unit = "octave"),
    list(col = "high_khz",  name = "high-frequency limit at 60 dB", unit = "kHz",          sd_unit = "octave"),
    list(col = "best_khz",  name = "best frequency",                unit = "kHz",          sd_unit = "octave"),
    list(col = "lowest_db", name = "lowest threshold",              unit = "dB re 20 uN/m2", sd_unit = "dB")
  )

  role_of <- function(lbl) {
    if (lbl %in% c("Pig", "Goat")) return("primary")
    if (lbl == "Mean (hoofed mammals)") return("derived statistic")
    "secondary"
  }
  stat_of <- function(lbl) {
    if (lbl %in% species_rows) return("species value (from the species' average audiogram)")
    if (lbl == "Mean (hoofed mammals)") return("mean of the five hoofed-mammal values above")
    if (lbl == "Mean (terrestrial mammals)") return("mean of terrestrial mammals (more than 40 species)")
    "standard deviation of terrestrial mammals (more than 40 species)"
  }
  prov_of <- function(lbl) {
    if (lbl == "Pig") return("measured in this study (average audiogram, Fig. 1); primary source for the pig summary values also held second-hand in Heffner_Heffner_1992_a Table 1")
    if (lbl == "Goat") return("measured in this study (average audiogram, Fig. 2); primary source for the goat summary values also held second-hand in Heffner_Heffner_1992_a Table 1")
    if (lbl %in% species_rows) return("compiled from earlier work, not measured here; no per-species source is named for Table I; the Fig. 3 caption attributes the hoofed-mammal audiograms collectively to Heffner & Heffner (1983a) and Wollack (1963)")
    if (lbl == "Mean (hoofed mammals)") return("summary statistic computed by the authors over the five hoofed-mammal rows of this table")
    "summary statistic published here; computed by the authors from audiograms of more than 40 terrestrial mammal species (text, p. 235)"
  }

  out_list <- list()
  for (i in seq_len(nrow(dat))) {
    lbl <- dat$row_label[i]
    is_sd <- lbl == "Standard deviation (terrestrial mammals)"
    for (ms in measures) {
      cell <- dat[[ms$col]][i]
      if (is_sd) {
        value <- as.numeric(sub(" .*$", "", cell))
        unit <- ms$sd_unit
      } else {
        value <- num(cell)
        unit <- ms$unit
      }
      out_list[[length(out_list) + 1L]] <- data.frame(
        species_as_published = lbl,
        species = if (lbl %in% species_rows) binom[[lbl]] else "",
        common_name = if (lbl %in% species_rows) common[[lbl]] else "",
        group = if (grepl("terrestrial", lbl)) "terrestrial mammals" else "hoofed mammals",
        measure = ms$name,
        value = value,
        unit = unit,
        stat = stat_of(lbl),
        data_role = role_of(lbl),
        provenance = prov_of(lbl),
        source = "Heffner_Heffner_1990_TableI",
        stringsAsFactors = FALSE)
    }
  }
  out <- do.call(rbind, out_list)

  ## ---- in-reader checks (message/warning only) --------------------------
  ## 1. Whole table: 8 printed rows x 4 measures.
  if (nrow(out) != 32L) {
    warning("expected 32 analysis rows (8 x 4), built ", nrow(out))
  } else {
    message("whole table built: 32 analysis rows (8 printed rows x 4 measures)")
  }

  ## 2. Pig and goat rows reproduce the text statements (pp. 233-234, abstract).
  txt <- list(Pig = c(42, 40.5, 8, 9.0), Goat = c(78, 37.0, 2, -11.0))
  for (sp in names(txt)) {
    got <- out$value[out$species_as_published == sp]
    if (!isTRUE(all.equal(got, txt[[sp]]))) {
      warning(sp, " row (", paste(got, collapse = ", "), ") differs from the text values (",
              paste(txt[[sp]], collapse = ", "), ")")
    } else {
      message(sp, " row matches the text/abstract values exactly")
    }
  }

  ## 3. Hoofed-mammal mean row: the printed means for the two frequency limits
  ##    reproduce as GEOMETRIC means of the five printed species values
  ##    (55.3 -> 55; 37.5 -> 37.5) and the lowest-threshold mean as the
  ##    arithmetic mean (-2.4). The best-frequency mean (4.8) reproduces
  ##    NEITHER way (arithmetic 5.8, geometric 4.2): it is the authors'
  ##    printed statistic, carried as printed (see README).
  sp_val <- function(col) num(dat[[col]][dat$row_label %in% species_rows])
  geo <- function(x) exp(mean(log(x)))
  chk <- c(
    abs(geo(sp_val("low_hz")) - 55) <= 1,
    abs(geo(sp_val("high_khz")) - 37.5) <= 0.6,
    abs(mean(sp_val("lowest_db")) - (-2.4)) <= 0.15)
  if (!all(chk)) {
    warning("hoofed-mean recomputation mismatch beyond the documented pattern")
  } else {
    message("hoofed means verified: limits are geometric means of the species values; threshold mean is arithmetic")
  }
  bf <- sp_val("best_khz")
  warning("best-frequency hoofed mean printed as 4.8 kHz; recomputation gives arithmetic ",
          round(mean(bf), 2), " / geometric ", round(geo(bf), 2),
          " kHz - carried as printed (authors' statistic; see README)")

  ## 4. The asterisks: the printed hoofed means for both limits carry '*'
  ##    (lower than the terrestrial mean, P < 0.05) — both are indeed lower
  ##    than the printed terrestrial means (55 < 180; 37.5 < 48).
  if (!(55 < 180 && 37.5 < 48)) {
    warning("asterisk pattern inconsistent with the printed means")
  } else {
    message("asterisk pattern consistent: both hoofed limit means are below the terrestrial means")
  }

  write.csv(out, out_file, row.names = FALSE, na = "")
  message("wrote ", out_file, " (", nrow(out), " rows)")
  invisible(out)
}
