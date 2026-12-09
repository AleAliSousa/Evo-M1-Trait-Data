## Frozen publication snapshot -> analysis CSV -> registry-authoritative public TSV.
##
## Jacobs, B., Lubs, J., Hannan, M., Anderson, K., Butti, C., Sherwood, C. C.,
## Hof, P. R., & Manger, P. R. (2011). Neuronal morphology in the African
## elephant (Loxodonta africana) neocortex. Brain Structure and Function,
## 215(3-4), 273-298. https://doi.org/10.1007/s00429-010-0288-3
##
## TABLE 2 (printed p. 282): "Summary statistics for elephant neurons in frontal
## and occipital cortex" -- one row per individual neuron for the 41 neurons
## illustrated in Figs. 5, 6 and 7 (table footnote a): 22 under the printed
## Frontal subheading, 19 under Occipital. Columns: cell type; cell label
## (figure panel); Vol. (dendritic volume, um3); TDL (total dendritic length,
## um); MSL (mean segment length, um); DSC (dendritic segment count); DSN
## (dendritic spine number); DSD (dendritic spine density, spines per um);
## soma size (um2); soma depth (um from the pial surface). DSN and DSD print a
## dash for the aspiny neurons (no spines), except bipolar 7F and multipolar
## 7J and 7K, which print small spine counts. SOURCE: the Springer publisher
## PDF in this folder ('Jacobs-2011-Neuronal morphology in the African.pdf').
## The snapshot was transcribed by hand from the rendered page image (300 dpi)
## and cross-checked against a 400 dpi rendering of printed p. 282; no
## OCR/text layer was used as numerical authority.
##
## WHOLE-TABLE RULE (owner, 2026-12-09: "no partial tables"): the snapshot
## transcribes the whole of Table 2 and the analysis CSV builds the whole
## table -- every neuron and every measured column. All values were measured
## for this study (modified rapid Golgi, Neurolucida) and are
## data_role = "primary" throughout; there are no re-reported columns. The
## two derived ratio columns, MSL (= TDL/DSC) and DSD (= DSN/TDL), are NOT
## built as data rows: their inputs are already rows, so they are retained in
## the snapshot and verified below by recomputation (the Lange Table 2 /
## Latimer difference-column precedent). The 9 printed DSN dashes (aspiny
## neurons 7A-7E, 7G-7I, 7L) are omitted from the analysis rows, not zeroed.
## Printed-form quirks kept and documented in the item README: cell 5D's
## printed MSL (104) is irreconcilable with its printed TDL and DSC (which
## give 78); the printed MSL of 5J and 6O and the printed DSD of 6J each sit
## one rounding step from the recomputation; footnote a prints "indentified"
## [sic]; thousands are printed with a comma separator.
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

## Printed numbers: strip the comma thousands separator; the printed dash
## (structure not applicable: no spines) becomes R NA.
num <- function(x) {
  x <- trimws(x)
  x[x == "NA" | x == "–" | x == "-"] <- NA_character_
  x <- gsub(",", "", x, fixed = TRUE)
  as.numeric(x)
}

raw <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), skip = 1L,
                       check.names = FALSE, colClasses = "character", na.strings = "",
                       stringsAsFactors = FALSE, encoding = "UTF-8")
names(raw) <- c("Type", "Cell", "Vol", "TDL", "MSL", "DSC", "DSN", "DSD",
                "SomaSize", "SomaDepth")

## Walk the printed layout: the Frontal / Occipital subheading rows set the
## region; data rows are the ones carrying a cell label. The caption row was
## skipped by read.csv's skip = 1 and the closing footnote row has no label.
region <- character(0); cells <- list()
current <- NA_character_
for (i in seq_len(nrow(raw))) {
  tp <- trimws(raw$Type[i]); cl <- trimws(raw$Cell[i])
  if (!is.na(tp) && tp %in% c("Frontal", "Occipital") && (is.na(cl) || !nzchar(cl))) {
    current <- paste0(tp, " cortex"); next
  }
  if (is.na(cl) || !nzchar(cl)) next  # closing footnote row
  stopifnot(!is.na(current))
  region <- c(region, current)
  cells[[length(cells) + 1L]] <- raw[i, , drop = FALSE]
}
cells <- do.call(rbind, cells)
cells$Region <- region
rownames(cells) <- NULL
stopifnot(nrow(cells) == 41L,
          sum(cells$Region == "Frontal cortex") == 22L,
          sum(cells$Region == "Occipital cortex") == 19L,
          length(unique(cells$Cell)) == 41L,
          sum(grepl("^5", cells$Cell)) == 13L,   # Fig. 5: frontal spiny
          sum(grepl("^6", cells$Cell)) == 16L,   # Fig. 6: occipital spiny
          sum(grepl("^7", cells$Cell)) == 12L)   # Fig. 7: aspiny, both regions

prov_primary <- "measured for this study (modified rapid Golgi; Neurolucida) in two adult male elephants (LA1 and LA3); first published here; Table 2 does not say which elephant each cell came from"

## Column map: snapshot column -> measure / unit. MSL and DSD are deliberately
## absent: derived ratios, checked below, not built.
colspec <- list(
  Vol       = list(measure = "dendritic volume",        unit = "um3"),
  TDL       = list(measure = "total dendritic length",  unit = "um"),
  DSC       = list(measure = "dendritic segment count", unit = "count"),
  DSN       = list(measure = "dendritic spine number",  unit = "count"),
  SomaSize  = list(measure = "soma size",               unit = "um2"),
  SomaDepth = list(measure = "soma depth",              unit = "um"))

rows <- list()
for (i in seq_len(nrow(cells))) {
  for (cn in names(colspec)) {
    v <- num(cells[[cn]][i])
    if (is.na(v)) next  # printed DSN dashes are omitted, not zero (9 cells)
    rows[[length(rows) + 1L]] <- data.frame(
      species_as_published = "Loxodonta africana",
      species = "Loxodonta africana",
      strain = "", sex = "male",
      age_class = "adult (approximate age 20-30 years)",
      n_specimens = 2L,
      structure = cells$Region[i],
      cell_id = cells$Cell[i], cell_type = cells$Type[i],
      measure = colspec[[cn]]$measure, value = v, unit = colspec[[cn]]$unit,
      data_role = "primary", provenance = prov_primary,
      source = item_name, stringsAsFactors = FALSE)
  }
}
final.dataframe <- do.call(rbind, rows)

## In-memory table checks (never written to a file). Mismatches warn; values
## stay as printed and are explained in the item README.
stopifnot(nrow(final.dataframe) == 237L,
          sum(final.dataframe$measure == "dendritic spine number") == 32L,
          all(final.dataframe$value > 0),
          all(final.dataframe$data_role == "primary"))

## The printed MSL must reproduce as round(TDL/DSC) and the printed DSD as
## round(DSN/TDL, 2), up to the printed rounding. They do, with three
## exceptions at the rounding level (MSL 5J and 6O, one step each; DSD 6J,
## 0.01) and one gross exception: cell 5D prints MSL 104 where its printed
## TDL (7,603 um) and DSC (98) give 78 -- one of that row's three printed
## values is internally inconsistent, and all three are kept as printed.
msl_exact <- 0L; msl_off1 <- character(0); msl_gross <- character(0)
for (i in seq_len(nrow(cells))) {
  comp <- round(num(cells$TDL[i]) / num(cells$DSC[i]))
  pr <- num(cells$MSL[i])
  if (pr == comp) msl_exact <- msl_exact + 1L else
    if (abs(pr - comp) == 1) msl_off1 <- c(msl_off1, cells$Cell[i]) else
      msl_gross <- c(msl_gross, cells$Cell[i])
}
if (length(msl_off1)) warning(item_name, ": printed MSL is one rounding step from round(TDL/DSC) for cell(s) ",
                              paste(msl_off1, collapse = ", "), " -- kept as printed; see the item README")
if (length(msl_gross)) warning(item_name, ": printed MSL for cell(s) ", paste(msl_gross, collapse = ", "),
                               " does not recompute from the printed TDL and DSC at all -- kept as printed; see the item README")
message(item_name, ": printed MSL reproduces as round(TDL/DSC): ", msl_exact, "/41 exact, ",
        length(msl_off1), " off by one, ", length(msl_gross), " grossly inconsistent")
stopifnot(msl_exact == 38L, length(msl_off1) == 2L, identical(msl_gross, "5D"))

dsd_cells <- cells[!is.na(num(cells$DSN)), , drop = FALSE]
dsd_exact <- 0L; dsd_off <- character(0)
for (i in seq_len(nrow(dsd_cells))) {
  comp <- round(num(dsd_cells$DSN[i]) / num(dsd_cells$TDL[i]), 2)
  pr <- num(dsd_cells$DSD[i])
  if (isTRUE(all.equal(pr, comp))) dsd_exact <- dsd_exact + 1L else
    dsd_off <- c(dsd_off, dsd_cells$Cell[i])
}
if (length(dsd_off)) warning(item_name, ": printed DSD is 0.01 from round(DSN/TDL, 2) for cell(s) ",
                             paste(dsd_off, collapse = ", "), " -- kept as printed; see the item README")
message(item_name, ": printed DSD reproduces as round(DSN/TDL, 2): ", dsd_exact, "/32 exact")
stopifnot(dsd_exact == 31L, identical(dsd_off, "6J"))
message(item_name, ": table checks done (237 analysis rows: 41 neurons x 6 measures, 9 printed DSN dashes omitted)")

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
