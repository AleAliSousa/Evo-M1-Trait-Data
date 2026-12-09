## Frozen publication snapshot -> analysis CSV -> registry-authoritative public TSV.
##
## Phillips, K. A., Stimpson, C. D., Smaers, J. B., Raghanti, M. A., Jacobs, B.,
## Popratiloff, A., Hof, P. R., & Sherwood, C. C. (2015). The corpus callosum in
## primates: Processing speed of axons and the evolution of hemispheric asymmetry.
## Proceedings of the Royal Society B: Biological Sciences, 282(1818), 20151535.
## https://doi.org/10.1098/rspb.2015.1535
##
## TABLE 1 (printed p. 2): "List of individuals, axon diameter (median and the
## largest diameter axons) and estimated cross-brain conduction times of fibres
## of the corpus callosum" -- one row per individual (15 individuals, 14
## species; Homo sapiens twice): sex, age (years), brain mass (g), median and
## 95th percentile myelinated axon diameter (um, averaged over all corpus
## callosum regions sampled), and the authors' estimated cross-brain conduction
## times (ms) for the median and 95th percentile diameters. SOURCE: the Royal
## Society publisher PDF in this folder ('Phillips-2015-The corpus callosum.pdf',
## 9 pp. = the complete article). The snapshot was transcribed by hand from the
## rendered page image (300 dpi); no OCR/text layer was used as numerical
## authority.
##
## WHOLE-TABLE RULE (owner, 2026-12-09: "no partial tables"): the snapshot
## transcribes the whole of Table 1. The analysis CSV builds the measured
## columns -- brain mass and the two axon diameter statistics -- for all 15
## individuals (45 rows, all primary: the masses and diameters were measured
## for this study and are first published here). The two conduction-time
## columns are NOT built as data rows: they are derived estimates whose inputs
## (the same rows' brain mass and axon diameter) are already in the table,
## computed by the authors as brain diameter / v with v = 5.7 x D and brain
## diameter the diameter of the sphere of the reported brain mass (printed
## p. 4). Per the Lange Table 2 / Latimer difference-column precedent they are
## retained in the snapshot and verified below by in-reader recomputation
## instead. Printed-form quirks kept and documented in the item README: the
## table prints 'Macaca nemestrina' where the Methods, Figure 1, Figure 3
## caption and Figure 5 all name the macaque Macaca maura; the caption's
## postmortem interval maximum (15 h) against the Methods' 14 h for non-human
## brains; the printed conduction-time formula's multiplication asterisk where
## division is meant; and the text's rounded 3-9 ms range for the 95th
## percentile conduction times against the tabled 2.74 ms minimum.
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

num <- function(x) {
  x <- trimws(x)
  x[x == "NA" | x == "–" | x == "-"] <- NA_character_
  as.numeric(x)
}

raw <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), skip = 1L,
                       check.names = FALSE, colClasses = "character", na.strings = "",
                       stringsAsFactors = FALSE, fileEncoding = "UTF-8")
names(raw) <- c("Species", "Sex", "AgeYears", "BrainMass",
                "DiamMedian", "Diam95", "CondMedian", "Cond95")
raw <- raw[!is.na(suppressWarnings(as.integer(raw$AgeYears))), , drop = FALSE]  # individual rows only
stopifnot(nrow(raw) == 15L)

## Per-individual material. The printed binomial is kept in
## species_as_published and carried unchanged into species: every name in the
## table is an accepted binomial except the macaque's, where the table's
## 'Macaca nemestrina' conflicts with 'Macaca maura' everywhere else in the
## paper (see the item README); the table's name stands.
sex_long <- c(F = "female", M = "male")

prov_mass <- "brain mass measured for this study (non-human brains weighed immediately after perfusion or on receipt from the donating institution; human brains weighed at autopsy); first published here"
prov_diam <- "myelinated axon diameter measured for this study by transmission electron microscopy (average of all corpus callosum regions sampled; mean 397 axons counted and measured per region per specimen); first published here"

colspec <- list(
  BrainMass  = list(structure = "Brain",          measure = "mass",          statistic = "individual value", unit = "g",  prov = prov_mass),
  DiamMedian = list(structure = "Corpus callosum", measure = "axon diameter", statistic = "median",           unit = "µm", prov = prov_diam),
  Diam95     = list(structure = "Corpus callosum", measure = "axon diameter", statistic = "95th percentile",  unit = "µm", prov = prov_diam))

rows <- list()
for (i in seq_len(nrow(raw))) {
  sp <- raw$Species[i]
  for (cn in names(colspec)) {
    cs <- colspec[[cn]]
    v <- num(raw[[cn]][i])
    if (is.na(v)) next
    rows[[length(rows) + 1L]] <- data.frame(
      species_as_published = sp, species = sp,
      sex = unname(sex_long[raw$Sex[i]]), age_years = as.integer(raw$AgeYears[i]),
      structure = cs$structure, measure = cs$measure, statistic = cs$statistic,
      value = v, unit = cs$unit,
      data_role = "primary", provenance = cs$prov,
      source = item_name, stringsAsFactors = FALSE)
  }
}
final.dataframe <- do.call(rbind, rows)

## In-memory table checks (never written to a file). Mismatches warn; values stay
## as printed and are explained in the item README.
stopifnot(nrow(final.dataframe) == 45L,
          all(final.dataframe$data_role == "primary"),
          all(final.dataframe$value > 0),
          length(unique(raw$Species)) == 14L,
          sum(raw$Sex == "F") == 8L, sum(raw$Sex == "M") == 7L,
          all(num(raw$Diam95) > num(raw$DiamMedian)),
          all(num(raw$Cond95) < num(raw$CondMedian)))
## The printed conduction times must reproduce from the printed brain masses
## and diameters: brain diameter = diameter (cm) of the sphere of the reported
## brain mass (density 1 g/cm^3), v = 5.7 x D (m/s), time (ms) = diameter / v.
## The authors used unrounded diameters, so agreement is expected only to
## within the rounding of the printed diameters (worst printed case 1.6%).
sphere_d_cm <- (6 * num(raw$BrainMass) / pi)^(1 / 3)
recomp <- function(D) sphere_d_cm * 10 / (5.7 * D)
rel_med <- abs(recomp(num(raw$DiamMedian)) - num(raw$CondMedian)) / num(raw$CondMedian)
rel_95  <- abs(recomp(num(raw$Diam95)) - num(raw$Cond95)) / num(raw$Cond95)
n_cond <- sum(rel_med <= 0.02) + sum(rel_95 <= 0.02)
if (n_cond < 30L)
  warning(item_name, ": only ", n_cond, "/30 printed conduction times reproduce ",
          "within 2% from the printed masses and diameters -- see the item README")
message(item_name, ": printed conduction times reproducing within 2%: ", n_cond, "/30",
        " (worst relative difference ", sprintf("%.2f%%", 100 * max(rel_med, rel_95)), ")")
stopifnot(n_cond == 30L)
message(item_name, ": table checks done (45 analysis rows, all primary; 15 individuals, 14 species)")

utils::write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")),
                 row.names = FALSE, na = "NA")
item_encoded <- NA_character_
key <- function(x) gsub("_", "", x, fixed = TRUE)
## Deviation from the West 1990 readers (documented, shared with the Wong 2013
## and Latimer 1938 readers): this VM has no readxl installed, so the registry
## lookup is attempted only when the package is present. The built CSV and the
## checks above do not depend on it; when the item is unregistered the outcome
## is the same either way (TSV withheld).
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
