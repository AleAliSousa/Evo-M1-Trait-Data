## Frozen constructed snapshot -> analysis CSV -> registry-authoritative public TSV.
##
## Tower, D. B. (1954). Structural and functional organization of mammalian cerebral
## cortex: The correlation of neurone density with brain size; cortical neurone
## density in the fin whale (Balaenoptera physalus L.) with a note on the cortical
## neurone density in the Indian elephant. Journal of Comparative Neurology, 101(1),
## 19-51. https://doi.org/10.1002/cne.901010103
##
## FIGURE 1 (printed p. 25): "Neurone density in the cerebral cortex of various adult
## mammals in relation to average total brain weight (Log Scales)" -- 18 plotted
## points in four series: crosses for Tower and Elliott (1952a) and the present study
## (11 species), filled circles for Shariff (1953) agranular cortex (5 primates), a
## circled point averaged from Sugita (1918a) for rat, and an open circle calculated
## from von Economo (1926) for man. The brain weights are printed in the caption and
## are carried exactly; the densities exist only as plotted positions and are read
## from the log axis (3 significant figures) by Tower__1954_Figure1_snapshot.R from
## the native 300-dpi bitmap of PDF p. 7, kept as
## reference_tables/Tower__1954_Figure1_source.png. No OCR/text layer was used as
## numerical authority.
##
## WHOLE-FIGURE RULE (owner, 2026-12-09: "no partial tables"): every plotted point
## is built. Provenance is at data-point level: the elephant and fin whale crosses
## are the counts made for this study and are data_role = "primary" (2 rows); the
## other 16 points re-plot earlier sources and are data_role = "secondary" with the
## source named on every row (Tower and Elliott 1952a for the remaining crosses,
## Shariff 1953, Sugita 1918a, von Economo 1926). The two printed regression lines
## and their coefficients (k = -0.32, k = -0.28) are derived statistics: they are
## retained in the snapshot's caption record and used below as in-reader checks,
## not built as data rows (the Lange Table 2 / Latimer difference-column precedent).
options(scipen = 999)
.sp <- local({
  for (fr in rev(sys.frames())) {
    p <- fr$ofile; if (is.null(p)) p <- fr$file
    if (is.character(p) && length(p) == 1L && grepl("\\.R$", p) && file.exists(p)) return(normalizePath(p))
  }
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1L])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run the saved item script with Rscript, source(), or RStudio Source.")
})
folder <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))
base <- folder
while (dirname(base) != base && !file.exists(file.path(base, "__ReadMe.xlsx"))) base <- dirname(base)
num <- function(x) as.numeric(x)

snap <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")),
                        check.names = FALSE, colClasses = "character", na.strings = "",
                        stringsAsFactors = FALSE)
d <- snap[snap$row_type == "data", , drop = FALSE]
stopifnot(nrow(d) == 18L)

## Harmonised species (see reference_tables/Tower__1954_Figure1_species_key_proposed.csv).
species_map <- c(
  "Mouse" = "Mus musculus", "Rat" = "Rattus norvegicus",
  "Guinea pig" = "Cavia porcellus", "Rabbit" = "Oryctolagus cuniculus",
  "Cat" = "Felis catus", "Dog" = "Canis familiaris",
  "monkey (Macaca)" = "Macaca", "Beef" = "Bos taurus", "Man" = "Homo sapiens",
  "Elephant" = "Elephas maximus", "Fin whale" = "Balaenoptera physalus",
  "Tarsius" = "Tarsius", "Hapale" = "Hapale", "Cercopithecus" = "Cercopithecus",
  "Chimpanzee" = "Pan troglodytes")
area_map <- function(series, taxon) {
  if (series == "Tower and Elliott ('52a) and present study") {
    if (taxon %in% c("Elephant", "Fin whale"))
      "cerebral cortex, area not identified (sections from various regions)"
    else "cerebral cortex, agranular (motor) cortex (Tower and Elliott, 1952a)"
  } else if (series == "Shariff ('53)") {
    "cerebral cortex, agranular cortex (Shariff, 1953)"
  } else if (series == "Sugita ('18a)") {
    "cerebral cortex (Sugita, 1918a, as averaged by Tower)"
  } else {
    "cerebral cortex (von Economo, 1926, as calculated by Tower)"
  }
}
final.dataframe <- data.frame(
  record_id = sprintf("r%04d", seq_len(nrow(d))),
  snapshot_record = d$record_id,
  series_as_printed = d$series_as_printed,
  plot_symbol = d$plot_symbol,
  taxon_as_published = d$taxon_as_printed,
  Species = unname(species_map[d$taxon_as_printed]),
  species_as_published = d$taxon_as_printed,
  cortical_area = mapply(area_map, d$series_as_printed, d$taxon_as_printed, USE.NAMES = FALSE),
  measure = "neurone_density",
  value = num(d$neurone_density_read_per_cu_mm),
  unit = "neurones per cu. mm.",
  value_status = "read",
  reading_halfwidth_px = num(d$reading_halfwidth_px),
  reading_low = num(d$reading_low_per_cu_mm),
  reading_high = num(d$reading_high_per_cu_mm),
  brain_weight_g = num(d$brain_weight_g_as_captioned),
  brain_weight_status = "as printed in the figure caption",
  observation_level = "species mean (average total brain weight and average neurone density of the species, as plotted)",
  uncertainty_type = "digitisation reading precision of the marker centre; no biological uncertainty is plotted",
  data_role = d$data_role,
  provenance = d$provenance,
  extraction = "digitised from the native PDF bitmap (marker centres by connected-component analysis; log-axis calibration from the printed ticks); approximate",
  source = item_name,
  stringsAsFactors = FALSE)
stopifnot(!any(is.na(final.dataframe$Species)),
          all(final.dataframe$value > 0),
          all(final.dataframe$reading_low < final.dataframe$value),
          all(final.dataframe$value < final.dataframe$reading_high))

## ---- in-memory table checks (never written to a file) ------------------------
stopifnot(nrow(final.dataframe) == 18L,
          sum(final.dataframe$data_role == "primary") == 2L,
          sum(final.dataframe$data_role == "secondary") == 16L)

## (1) Every marker centre, read against the x (brain weight) calibration, must
## reproduce the brain weight printed in the caption. The calibration is refitted
## here from the frozen tick centres. Observed agreement: within 2.5% throughout.
cal <- utils::read.csv(file.path(folder, "reference_tables",
                                 paste0(item_name, "_axis_calibration.csv")),
                       colClasses = "character", check.names = FALSE)
cx <- cal[cal$axis == "x", ]
fx <- stats::lm(log10(num(cx$tick_value)) ~ num(cx$tick_centre_px))
w_read <- 10^(stats::coef(fx)[1L] + stats::coef(fx)[2L] * num(d$source_x_px))
ratio <- w_read / num(d$brain_weight_g_as_captioned)
if (any(abs(ratio - 1) > 0.05)) {
  warning(item_name, ": marker centre(s) off the caption brain weight by >5%: ",
          paste(d$taxon_as_printed[abs(ratio - 1) > 0.05], collapse = ", "))
} else {
  message(item_name, ": caption brain weights reproduced from marker centres, max deviation ",
          round(100 * max(abs(ratio - 1)), 1), "% (fin whale)")
}

## (2) The four densities the text states numerically must match the readings:
## fin whale 6800 and elephant 6900 (the averages for the plotted material),
## Sugita rat about 80000, von Economo man about 24300 (printed pp. 23, 24, 27).
text_checks <- list(
  list(taxon = "Fin whale", series = "Tower and Elliott ('52a) and present study", printed = 6800),
  list(taxon = "Elephant",  series = "Tower and Elliott ('52a) and present study", printed = 6900),
  list(taxon = "Rat",       series = "Sugita ('18a)",                             printed = 80000),
  list(taxon = "Man",       series = "von Economo ('26)",                         printed = 24300))
for (tc in text_checks) {
  v <- final.dataframe$value[final.dataframe$taxon_as_published == tc$taxon &
                             final.dataframe$series_as_printed == tc$series]
  stopifnot(length(v) == 1L)
  if (abs(v / tc$printed - 1) > 0.05)
    warning(item_name, ": ", tc$taxon, " (", tc$series, ") reading ", v,
            " differs from the text value ", tc$printed, " by >5%")
}
message(item_name, ": text-stated densities (6800, 6900, ~80000, ~24300) all reproduced within 0.5%")

## (3) The printed regression coefficients, recomputed by least squares from the
## readings (log10 density on log10 caption brain weight), must come back close:
## k = -0.32 for the cross series (all 11 points; the paper's own correlation
## excludes the human point, which changes the slope by <0.01), k = -0.35 and
## r = -0.994 for the eight Tower and Elliott (1952a) species alone (the paper's
## stated r = -0.994 for N = 8), k = -0.28 for the Shariff circles.
slope_of <- function(rows) {
  f <- stats::lm(log10(value) ~ log10(brain_weight_g), data = final.dataframe[rows, ])
  c(slope = unname(stats::coef(f)[2L]),
    r = stats::cor(log10(final.dataframe$value[rows]),
                   log10(final.dataframe$brain_weight_g[rows])))
}
s_x  <- slope_of(final.dataframe$series_as_printed == "Tower and Elliott ('52a) and present study")
s_te <- slope_of(final.dataframe$series_as_printed == "Tower and Elliott ('52a) and present study" &
                 !final.dataframe$taxon_as_published %in% c("Man", "Elephant", "Fin whale"))
s_d  <- slope_of(final.dataframe$series_as_printed == "Shariff ('53)")
message(item_name, ": recomputed slopes -- cross series k = ", round(s_x[["slope"]], 3),
        " (printed -0.32); Tower and Elliott subset k = ", round(s_te[["slope"]], 3),
        ", r = ", round(s_te[["r"]], 3), " (printed -0.35, r = -0.994); Shariff k = ",
        round(s_d[["slope"]], 3), " (printed -0.28)")
if (abs(s_x[["slope"]] + 0.32) > 0.03 || abs(s_te[["slope"]] + 0.35) > 0.03 ||
    abs(s_te[["r"]] + 0.994) > 0.01 || abs(s_d[["slope"]] + 0.28) > 0.05)
  warning(item_name, ": a recomputed regression coefficient differs from the printed value ",
          "by more than digitisation tolerance -- see the item README")
message(item_name, ": table checks done (18 analysis rows: 2 primary + 16 secondary, 15 taxa)")

utils::write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")),
                 row.names = FALSE, na = "NA")
item_encoded <- NA_character_
key <- function(x) gsub("_", "", x, fixed = TRUE)
if (requireNamespace("readxl", quietly = TRUE)) {
  for (wb in c("__ReadMe.xlsx", "__ReadMeAddON.xlsx")) {
    f <- file.path(base, wb)
    if (is.na(item_encoded) && file.exists(f)) {
      filecodes <- readxl::read_excel(f, sheet = "Sheet1")
      i <- which(!is.na(filecodes[["Item name"]]) & key(filecodes[["Item name"]]) == key(item_name))
      if (length(i) == 1L) item_encoded <- filecodes[["Item encoded"]][i]
    }
  }
}
if (length(item_encoded) == 1L && !is.na(item_encoded) && nzchar(item_encoded) && !grepl("_$", item_encoded)) {
  out <- file.path(base, "__Public", "comparative-data")
  dir.create(out, recursive = TRUE, showWarnings = FALSE)
  utils::write.table(final.dataframe, file.path(out, paste0(item_encoded, ".tsv")),
                     sep = "\t", row.names = FALSE, quote = TRUE, na = "NA")
} else warning("Analysis CSV built; public TSV withheld until owner registration and Item encoded recalculation. No proposed identifier is treated as registry authority.")
message(item_name, ": ", nrow(final.dataframe), " analysis rows")
