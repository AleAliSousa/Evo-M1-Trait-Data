## Frozen publication snapshot -> analysis CSV -> registry-authoritative public TSV.
##
## Lange, W. (1975). Cell number and cell density in the cerebellar cortex of man
## and some other mammals. Cell and Tissue Research, 157(1), 115-124.
## https://doi.org/10.1007/BF00223234
##
## TABLE 1 (printed p. 119): "Number of cells per 0.001 mm3 in the different layers
## and cell density per 0.001 mm3 in the cerebellar cortex" -- group mean numbers of
## cells per 0.001 mm3 in the molecular layer (M.L.), the Purkinje cell layer
## (P.C.L.), Purkinje cells alone (P.C.), the granular layer (G.L.) and the
## cerebellar cortex as a whole (Total), each followed by its printed +/- value,
## for 20 species, with the number of cerebella (N) from Materials and Methods
## (printed p. 116). SOURCE: the Springer publisher PDF in this folder
## ('Lange-1975-Cell number and cell density in the.pdf'). The snapshot was
## transcribed by hand from the rendered page image (300 dpi); no OCR/text layer
## was used as numerical authority. Printed-form quirks kept in the snapshot and
## parsed here: numbers of 1000 and above are printed with a thin space as the
## thousands separator (e.g. "1 105.62"); the printed +/- values are NOT named as
## a standard deviation or standard error anywhere in the paper, so they are
## carried as printed with dispersion_measure = "not named in the paper"; the
## opossum is printed "Opposum (Didelphys virginiana)" (correct: Didelphis
## virginiana), kept as printed in species_as_published and harmonised in species.
##
## Provenance (author provenance at data-point level): the counts were made for
## this study in the vermal part of lobule IX (uvula) of each species; no earlier
## source is named for any Table 1 value, so every row is data_role = "primary".
## Two cautions are documented in the item README, not resolved here: (1) man,
## rhesus monkey and cat were also studied in Lange (1972), which this paper cites
## for the claim that the mean density across regions is nearly equivalent to the
## uvula density -- whether the 1975 uvula counts re-use 1972 material cannot be
## settled from this paper, and Lange 1972 is not in the repo; (2) the pig (Sus
## domestica, N = 2) is listed in Materials and Methods but has no Table 1 row.
## Table 2 of the same paper (Purkinje:granule ratios, computed from these counts
## and the layer volumes of Lange 1970, partly re-reporting Lange 1972) was NOT
## built. Density, not total number: the sheet's check -- these densities are kept
## as their own measure and are never multiplied up into totals.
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

## Printed numbers: strip the thin-space thousands separator (stored plain in the
## snapshot) and any comma separator; "+/-" values are stored plain alongside.
num <- function(x) {
  x <- trimws(x)
  x[x == "–" | x == "-"] <- NA_character_
  x <- gsub("[, ]", "", x)
  as.numeric(x)
}

raw <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), skip = 1L,
                       check.names = FALSE, colClasses = "character", na.strings = "",
                       stringsAsFactors = FALSE)
layers <- c("M.L.", "P.C.L.", "P.C.", "G.L.", "Total")
names(raw) <- c("Common_name", "Binomial", "N",
                as.vector(rbind(layers, paste0(layers, "_pm"))))
raw <- raw[!is.na(suppressWarnings(as.integer(raw$N))), , drop = FALSE]  # drop the footnote row
stopifnot(nrow(raw) == 20L)

## Per-species material and provenance. N is carried from the snapshot (it comes
## from Materials and Methods, printed p. 116). Sex and age are not stated in the
## paper. All rows are primary: the counts were made for this study and no earlier
## source is named for any Table 1 value (see the header note on Lange 1972).
meta <- list(
  "Loxodonta africana"         = list(species = "Loxodonta africana", common = "Elephant",
    data_role = "primary", provenance = "counts made for this study (uvula, lobule IX); no earlier source named"),
  "Globicephala macrorhyncha"  = list(species = "Globicephala macrorhyncha", common = "Pilot whale",
    data_role = "primary", provenance = "counts made for this study (uvula, lobule IX); no earlier source named"),
  "Tursiops truncatus"         = list(species = "Tursiops truncatus", common = "Bottle-nose dolphin",
    data_role = "primary", provenance = "counts made for this study (uvula, lobule IX); no earlier source named"),
  "Homo sapiens"               = list(species = "Homo sapiens", common = "Man",
    data_role = "primary", provenance = "counts made for this study (uvula, lobule IX); no earlier source named; see README on Lange 1972"),
  "Phocaena phocaena"          = list(species = "Phocaena phocaena", common = "Common purpoise",
    data_role = "primary", provenance = "counts made for this study (uvula, lobule IX); no earlier source named"),
  "Equus caballus"             = list(species = "Equus caballus", common = "Horse",
    data_role = "primary", provenance = "counts made for this study (uvula, lobule IX); no earlier source named"),
  "Bos taurus"                 = list(species = "Bos taurus", common = "Bull",
    data_role = "primary", provenance = "counts made for this study (uvula, lobule IX); no earlier source named"),
  "Ovis aries"                 = list(species = "Ovis aries", common = "Sheep",
    data_role = "primary", provenance = "counts made for this study (uvula, lobule IX); no earlier source named"),
  "Macaca mulatta"             = list(species = "Macaca mulatta", common = "Rhesus monkey",
    data_role = "primary", provenance = "counts made for this study (uvula, lobule IX); no earlier source named; see README on Lange 1972"),
  "Cercopithecus aethiops"     = list(species = "Cercopithecus aethiops", common = "Vervet monkey",
    data_role = "primary", provenance = "counts made for this study (uvula, lobule IX); no earlier source named"),
  "Vulpes vulpes"              = list(species = "Vulpes vulpes", common = "Fox",
    data_role = "primary", provenance = "counts made for this study (uvula, lobule IX); no earlier source named"),
  "Felis domestica"            = list(species = "Felis domestica", common = "Cat",
    data_role = "primary", provenance = "counts made for this study (uvula, lobule IX); no earlier source named; see README on Lange 1972"),
  "Saimiri sciureus"           = list(species = "Saimiri sciureus", common = "Squirrel monkey",
    data_role = "primary", provenance = "counts made for this study (uvula, lobule IX); no earlier source named"),
  "Oryctolagus cuniculus"      = list(species = "Oryctolagus cuniculus", common = "Rabbit",
    data_role = "primary", provenance = "counts made for this study (uvula, lobule IX); no earlier source named"),
  "Didelphys virginiana"       = list(species = "Didelphis virginiana", common = "Virginia opossum",
    data_role = "primary", provenance = "counts made for this study (uvula, lobule IX); no earlier source named; printed 'Didelphys virginiana'"),
  "Cavia cobaya"               = list(species = "Cavia cobaya", common = "Guinea pig",
    data_role = "primary", provenance = "counts made for this study (uvula, lobule IX); no earlier source named"),
  "Erinaceus europaeus"        = list(species = "Erinaceus europaeus", common = "Hedgehog",
    data_role = "primary", provenance = "counts made for this study (uvula, lobule IX); no earlier source named"),
  "Rattus norvegicus"          = list(species = "Rattus norvegicus", common = "Rat",
    data_role = "primary", provenance = "counts made for this study (uvula, lobule IX); no earlier source named"),
  "Talpa europaea"             = list(species = "Talpa europaea", common = "Mole",
    data_role = "primary", provenance = "counts made for this study (uvula, lobule IX); no earlier source named"),
  "Mus musculus domesticus"    = list(species = "Mus musculus domesticus", common = "Mouse",
    data_role = "primary", provenance = "counts made for this study (uvula, lobule IX); no earlier source named"))
layer_names <- c("M.L." = "Molecular layer", "P.C.L." = "Purkinje cell layer",
                 "P.C." = "Purkinje cells", "G.L." = "Granular layer",
                 "Total" = "Total (cerebellar cortex)")

rows <- list()
for (i in seq_len(nrow(raw))) {
  sp <- raw$Binomial[i]; m <- meta[[sp]]
  stopifnot(!is.null(m))
  for (s in layers) {
    v <- num(raw[[s]][i])
    if (is.na(v)) next  # no printed-dash cells in this table, but kept for safety
    rows[[length(rows) + 1L]] <- data.frame(
      species_as_published = sp, common_name_as_published = raw$Common_name[i],
      species = m$species, common_name = m$common,
      strain = "", sex = "not stated", age_class = "not stated",
      n_specimens = as.integer(raw$N[i]),
      layer = unname(layer_names[s]),
      density_mean_per_0.001mm3 = v,
      density_dispersion_printed = num(raw[[paste0(s, "_pm")]][i]),
      dispersion_measure = "not named in the paper; printed as +/-",
      data_role = m$data_role, provenance = m$provenance,
      source = item_name, stringsAsFactors = FALSE)
  }
}
final.dataframe <- do.call(rbind, rows)

## In-memory table checks (never written to a file). Mismatches warn; values stay
## as printed and are explained in the item README. The Total is a volume-weighted
## mean over the layers, not their sum, so there is no additive identity to check;
## the checks are the two orderings the printed values must satisfy.
stopifnot(nrow(final.dataframe) == 100L,
          all(final.dataframe$density_mean_per_0.001mm3 > 0),
          all(final.dataframe$density_dispersion_printed > 0),
          all(final.dataframe$n_specimens > 0))
getv <- function(sp, l) {
  v <- final.dataframe$density_mean_per_0.001mm3[final.dataframe$species_as_published == sp &
                                                 final.dataframe$layer == l]
  if (length(v)) v else NA_real_
}
n_pc <- n_tot <- n_ord <- 0L
for (sp in raw$Binomial) {
  pc <- getv(sp, "Purkinje cells"); pcl <- getv(sp, "Purkinje cell layer")
  if (!is.na(pc) && !is.na(pcl) && pc < pcl) n_pc <- n_pc + 1L
  tot <- getv(sp, "Total (cerebellar cortex)")
  lo <- min(getv(sp, "Molecular layer"), getv(sp, "Purkinje cell layer"), getv(sp, "Granular layer"))
  hi <- max(getv(sp, "Molecular layer"), getv(sp, "Purkinje cell layer"), getv(sp, "Granular layer"))
  if (!is.na(tot) && tot >= lo && tot <= hi) n_tot <- n_tot + 1L
  if (getv(sp, "Molecular layer") < getv(sp, "Purkinje cell layer") &&
      getv(sp, "Purkinje cell layer") < getv(sp, "Granular layer")) n_ord <- n_ord + 1L
}
message(item_name, ": Purkinje cells < Purkinje cell layer: ", n_pc, "/20")
message(item_name, ": Total within the layer range: ", n_tot, "/20")
message(item_name, ": Molecular < Purkinje layer < Granular ordering: ", n_ord, "/20")
stopifnot(n_pc == 20L, n_tot == 20L)
message(item_name, ": table checks done (100 analysis rows from 20 species)")

utils::write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")),
                 row.names = FALSE, na = "NA")
item_encoded <- NA_character_
key <- function(x) gsub("_", "", x, fixed = TRUE)
## Deviation from the West 1990 readers (documented): this VM has no readxl
## installed, so the registry lookup is attempted only when the package is
## present. The built CSV and the checks above do not depend on it; when the
## item is unregistered the outcome is the same either way (TSV withheld).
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
