## Frozen publication snapshot -> analysis CSV -> registry-authoritative public TSV.
##
## Wong, P., Peebles, J. K., Asplund, C. L., Collins, C. E., Herculano-Houzel, S., &
## Kaas, J. H. (2013). Faster scaling of auditory neurons in cortical areas relative
## to subcortical structures in primate brains. Brain, Behavior and Evolution,
## 81(4), 209-218. https://doi.org/10.1159/000350709
##
## TABLE 1 (printed p. 213): "Variation in absolute mass and neuronal composition of
## auditory structures" -- for 7 species, the number of individuals and hemispheres
## and ten single-hemisphere values: 1/2 brain mass (g), 1/2 brain neurons
## (millions), inferior colliculus (IC) mass (g) and neurons (millions), medial
## geniculate nucleus (MGN) mass (g) and neurons (millions), auditory cortex
## (Area A) mass (g) and neurons (millions), cortex gray matter (GM) mass (g) and
## neurons (millions), plus a printed Variation (max/min) row. The six auditory
## columns are group averages with a printed SD beside each; the four reference
## columns print bare species averages with no SD. SOURCE: the Karger publisher
## PDF in this folder ('Wong-2013-Faster scaling of au.pdf'). The snapshot was
## transcribed by hand from the rendered page image (300 dpi) and spot-verified
## against a freshly rendered, rotated page image of p. 213 before this build;
## no OCR/text layer was used as numerical authority.
##
## WHOLE-TABLE RULE (owner, 2026-12-09: "no partial tables"): the snapshot
## transcribes the whole of Table 1 and the analysis CSV builds the whole table --
## all ten value columns for all 7 species. Provenance is at data-point level:
## the six auditory columns were measured for this study by the isotropic
## fractionator and are data_role = "primary" (40 rows; the 2 printed NA cells --
## Eulemur mongoz Area A mass and neurons -- omitted). The four reference columns
## are species averages re-reported from earlier studies, per the table's own
## footnote, and are data_role = "secondary" with the source named on every row
## (23 rows; 5 printed NA cells omitted): Herculano-Houzel et al. (2007, 2008)
## and Gabi et al. (2010), except the Eulemur mongoz 1/2 brain mass, which the
## footnote takes from Stephan et al. (1981). The footnote does not say which of
## the three cited studies each individual reference value comes from, so the
## combined citation is carried. Count each secondary observation once, at its
## primary source (Gabi_etal_2010_Table1 is already a built item). The printed
## Variation row is NOT built as data rows: it is a derived column statistic
## (largest/smallest printed mean), retained in the snapshot and used below as
## an in-reader check. Printed-form quirks kept and documented in the item
## README: the table prints 'Otolemur garnettii' (the text and the accepted
## spelling are 'Otolemur garnetti'); the table prints 'Papio cynocephalus'
## where Methods specifies the subspecies Papio cynocephalus anubis; six
## auditory cells print no SD although the footnote says "average +/- SD";
## thousands are printed with a comma separator (3,190; 5,480; 1,420).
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

## Printed numbers: strip the comma thousands separator; the printed "NA"
## (structure not available) becomes R NA.
num <- function(x) {
  x <- trimws(x)
  x[x == "NA" | x == "–" | x == "-"] <- NA_character_
  x <- gsub(",", "", x, fixed = TRUE)
  as.numeric(x)
}

raw <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), skip = 1L,
                       check.names = FALSE, colClasses = "character", na.strings = "",
                       stringsAsFactors = FALSE)
cols <- c("HalfBrainMass", "HalfBrainNeurons",
          "ICMass", "ICMass_pm", "ICNeurons", "ICNeurons_pm",
          "MGNMass", "MGNMass_pm", "MGNNeurons", "MGNNeurons_pm",
          "AreaAMass", "AreaAMass_pm", "AreaANeurons", "AreaANeurons_pm",
          "CortexGMMass", "CortexGMNeurons")
names(raw) <- c("Species", "IndN", "HemiN", cols)
variation <- raw[raw$Species == "Variation", , drop = FALSE]
raw <- raw[!is.na(suppressWarnings(as.integer(raw$IndN))), , drop = FALSE]  # species rows only
stopifnot(nrow(raw) == 7L, nrow(variation) == 1L)

## Per-species material. Sex and age are not stated in the paper. The table's
## printed binomial is kept in species_as_published; 'Otolemur garnettii' is
## harmonised to the accepted 'Otolemur garnetti' in species.
meta <- list(
  "Tupaia belangeri"    = list(species = "Tupaia belangeri"),
  "Callithrix jacchus"  = list(species = "Callithrix jacchus"),
  "Otolemur garnettii"  = list(species = "Otolemur garnetti"),
  "Eulemur mongoz"      = list(species = "Eulemur mongoz"),
  "Aotus trivirgatus"   = list(species = "Aotus trivirgatus"),
  "Macaca mulatta"      = list(species = "Macaca mulatta"),
  "Papio cynocephalus"  = list(species = "Papio cynocephalus"))

prov_primary <- "measured for this study by the isotropic fractionator (single hemisphere); first published here"
prov_secondary <- "species average from Herculano-Houzel et al. (2007, 2008) and Gabi et al. (2010), per the Table 1 footnote; count once, at the primary source"
prov_stephan <- "species average from Stephan et al. (1981), per the Table 1 footnote (the exception it names); count once, at the primary source"

## Column map: snapshot column -> structure / measure / unit / role.
colspec <- list(
  HalfBrainMass   = list(structure = "Brain (one hemisphere)",        measure = "mass",          unit = "g",                 sd = FALSE, role = "secondary"),
  HalfBrainNeurons = list(structure = "Brain (one hemisphere)",       measure = "neuron number", unit = "millions of neurons", sd = FALSE, role = "secondary"),
  ICMass          = list(structure = "Inferior colliculus",           measure = "mass",          unit = "g",                 sd = TRUE,  role = "primary"),
  ICNeurons       = list(structure = "Inferior colliculus",           measure = "neuron number", unit = "millions of neurons", sd = TRUE,  role = "primary"),
  MGNMass         = list(structure = "Medial geniculate nucleus",     measure = "mass",          unit = "g",                 sd = TRUE,  role = "primary"),
  MGNNeurons      = list(structure = "Medial geniculate nucleus",     measure = "neuron number", unit = "millions of neurons", sd = TRUE,  role = "primary"),
  AreaAMass       = list(structure = "Auditory cortex (Area A)",      measure = "mass",          unit = "g",                 sd = TRUE,  role = "primary"),
  AreaANeurons    = list(structure = "Auditory cortex (Area A)",      measure = "neuron number", unit = "millions of neurons", sd = TRUE,  role = "primary"),
  CortexGMMass    = list(structure = "Cerebral cortex gray matter",   measure = "mass",          unit = "g",                 sd = FALSE, role = "secondary"),
  CortexGMNeurons = list(structure = "Cerebral cortex gray matter",   measure = "neuron number", unit = "millions of neurons", sd = FALSE, role = "secondary"))

rows <- list()
for (i in seq_len(nrow(raw))) {
  sp <- raw$Species[i]; m <- meta[[sp]]
  stopifnot(!is.null(m))
  for (cn in names(colspec)) {
    cs <- colspec[[cn]]
    v <- num(raw[[cn]][i])
    if (is.na(v)) next  # printed NA cells are omitted, not zero (7 across the table)
    prov <- if (cs$role == "primary") prov_primary else
      if (sp == "Eulemur mongoz" && cn == "HalfBrainMass") prov_stephan else prov_secondary
    rows[[length(rows) + 1L]] <- data.frame(
      species_as_published = sp, species = m$species,
      strain = "", sex = "not stated", age_class = "not stated",
      n_specimens = as.integer(raw$IndN[i]),
      n_hemispheres = as.integer(raw$HemiN[i]),
      structure = cs$structure, measure = cs$measure,
      value_mean = v,
      value_sd = if (cs$sd) num(raw[[paste0(cn, "_pm")]][i]) else NA_real_,
      unit = cs$unit, hemisphere_scope = "single hemisphere",
      data_role = cs$role, provenance = prov,
      source = item_name, stringsAsFactors = FALSE)
  }
}
final.dataframe <- do.call(rbind, rows)

## In-memory table checks (never written to a file). Mismatches warn; values stay
## as printed and are explained in the item README.
stopifnot(nrow(final.dataframe) == 63L,
          sum(final.dataframe$data_role == "primary") == 40L,
          sum(final.dataframe$data_role == "secondary") == 23L,
          all(final.dataframe$value_mean > 0),
          all(final.dataframe$value_sd[!is.na(final.dataframe$value_sd)] > 0),
          all(final.dataframe$n_hemispheres >= final.dataframe$n_specimens))
## The printed Variation row must reproduce as max/min of the printed column
## means (rounded to the printed 2 significant figures). It does for 9 of the
## 10 columns; the exception is IC neurons (printed 4.4; printed means give
## 1.63/0.36 = 4.53), presumably computed from unrounded means.
n_var <- 0L
for (cn in names(colspec)) {
  vals <- num(raw[[cn]]); vals <- vals[!is.na(vals)]
  printed <- num(variation[[cn]][1L])
  if (isTRUE(all.equal(signif(max(vals) / min(vals), 2), printed))) {
    n_var <- n_var + 1L
  } else {
    warning(item_name, ": printed Variation for ", cn, " is ", printed,
            " but the printed means give ", signif(max(vals) / min(vals), 2),
            " -- kept as printed; see the item README")
  }
}
message(item_name, ": printed Variation reproduces from the printed means: ", n_var, "/10 columns")
stopifnot(n_var == 9L)
message(item_name, ": table checks done (63 analysis rows: 40 primary + 23 secondary, 7 species)")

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
