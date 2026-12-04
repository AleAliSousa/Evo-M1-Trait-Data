## Butti_etal_2015_Table1.R -- PDF table -> frozen snapshot -> analysis CSV + public TSV
##
## Butti, C., Janeway, C. M., Townshend, C., Wicinski, B. A., Reidenberg, J. S., Ridgway, S. H.,
## Sherwood, C. C., Hof, P. R., & Jacobs, B. (2015). The neocortex of cetartiodactyls: I. A comparative
## Golgi analysis of neuronal morphology in the bottlenose dolphin (Tursiops truncatus), the minke
## whale (Balaenoptera acutorostrata), and the humpback whale (Megaptera novaeangliae). Brain
## Structure and Function, 220(6), 3339-3368. https://doi.org/10.1007/s00429-014-0860-3
##
## TABLE 1 (printed pp. 3348-3349, PDF pp. 10-11): "Summary statistics for cetacean neurons" --
## per species x cortical region x neuron type: n traced, dendritic volume (Vol, um3), total dendritic
## length (TDL, um), mean segment length (MSL, um), dendritic segment count (DSC), dendritic spine
## number (DSN), dendritic spine density (DSD, spines/um), soma size (um2) and soma depth (um).
## One brain per species (Methods p. 3341): bottlenose dolphin 39-y male, 1,385 g brain; minke whale
## young female, 1,810 g; humpback whale ~2-y male, 3,603 g. Rapid Golgi, Neurolucida tracings.
## Values print as "mean +/- dispersion"; the table does not say SD or SEM (figures use SEM).
##
## SNAPSHOT: written by this script from the PDF text layer (pdftools) and then FROZEN: it is only
## rewritten when refresh_snapshot <- TRUE. It keeps the printed rows in order (class, species and
## region label rows, the page-break 'Table 1 continued' header, footnotes) and the printed cell text.

refresh_snapshot <- FALSE

## 0. PATHS --------------------------------------------------------
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or source() the saved file.", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))   # "Butti_etal_2015_Table1"
base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})
snapshot_csv <- file.path(folder, paste0(item_name, "_snapshot.csv"))
final_csv    <- file.path(folder, paste0(item_name, ".csv"))
checks_csv   <- file.path(folder, "reference_tables", paste0(item_name, "_checks.csv"))
tsv_dir      <- if (!is.na(base)) file.path(base, "__Public", "comparative-data") else NA
invisible(Sys.setlocale("LC_CTYPE", "en_US.UTF-8"))

hdr   <- c("Type", "na", "Vol.b", "TDLc", "MSLc", "DSCd", "DSNe", "DSDf", "SoSizeg", "SoDepthh")
num_re <- "[0-9][0-9,]*(?:\\.[0-9]+)?"
val_re <- paste0(num_re, "(?:\\s*\u00b1\\s*", num_re, ")?")
row_re <- paste0("^([A-Za-z][A-Za-z ]*?)\\s+([0-9]+)", paste(rep(paste0("\\s+(", val_re, ")"), 8), collapse = ""), "\\s*$")

## 0b. SNAPSHOT (written from the text layer, then frozen) ---------------
if (!file.exists(snapshot_csv) || refresh_snapshot) {
  pdfs <- list.files(folder, pattern = "[.]pdf$", full.names = TRUE)
  if (length(pdfs) != 1L) stop("Need exactly one source PDF in ", folder, call. = FALSE)
  pg <- pdftools::pdf_text(pdfs)
  ln <- function(i) { x <- trimws(gsub("[ \t]+", " ", strsplit(pg[i], "\n")[[1]])); x[nzchar(x)] }
  l10 <- ln(10); l11 <- ln(11)
  l10 <- l10[which(startsWith(l10, "Table 1 Summary")):(grep("^[0-9]+ Brain Struct Funct", l10)[1] - 1)]
  l11 <- l11[which(startsWith(l11, "Table 1 continued")):which(startsWith(l11, "h Soma depth"))]
  to_row <- function(x) {
    if (grepl(row_re, x, perl = TRUE)) {
      m <- regmatches(x, regexec(row_re, x, perl = TRUE))[[1]]
      c(trimws(m[2]), m[3], trimws(m[4:11]))
    } else if (startsWith(x, "Type ")) hdr else c(x, rep("", 9))
  }
  snap_new <- do.call(rbind, lapply(c(l10, l11), to_row))
  write.table(snap_new, snapshot_csv, sep = ",", row.names = FALSE, col.names = FALSE,
              qmethod = "double", fileEncoding = "UTF-8")
}

## 1. PACKAGES ------------------------------------------------------
library(readxl)

## 2. LOAD ----------------------------------------------------------
snap <- read.csv(snapshot_csv, header = FALSE, check.names = FALSE, stringsAsFactors = FALSE,
                 colClasses = "character", encoding = "UTF-8", na.strings = character(0))
stopifnot(ncol(snap) == 10L, startsWith(snap[1, 1], "Table 1 Summary statistics"),
          identical(unname(unlist(snap[2, ])), hdr), sum(snap[, 1] == "Table 1 continued") == 1L)

## 3. CLEAN (one row per printed data row x measure) ----------------------
species_lab <- c("Bottlenose dolphin" = "Tursiops truncatus", "Minke whale" = "Balaenoptera acutorostrata",
                 "Humpback whale" = "Megaptera novaeangliae")
specimen <- c("Bottlenose dolphin" = "39-year-old male; brain mass 1,385 g; autolysis time < 2 h",
              "Minke whale" = "young female; brain mass 1,810 g; autolysis time ~20 h",
              "Humpback whale" = "~2-year-old male; brain mass 3,603 g; autolysis time 8 h")
region_lab <- c("Anterior temporal" = "anterior temporal cortex", "Visual" = "primary visual cortex (V1)",
                "Motor" = "primary motor cortex (M1)", "Frontal" = "frontal cortex",
                "Posterior temporal" = "posterior temporal cortex")
meas <- data.frame(col = 3:10, code = c("Vol", "TDL", "MSL", "DSC", "DSN", "DSD", "SoSize", "SoDepth"),
  name = c("dendritic volume", "total dendritic length", "mean segment length", "dendritic segment count",
           "dendritic spine number", "dendritic spine density", "soma size (cross-sectional area)",
           "soma depth from pial surface"),
  unit = c("um3", "um", "um", "segments per neuron", "spines per neuron", "spines per um", "um2", "um"))
cls <- sp <- rg <- NA_character_; out <- list(); drow <- 0L
for (i in 3:nrow(snap)) {
  lab <- snap[i, 1]; is_data <- grepl("^[0-9]+$", snap[i, 2])
  if (!is_data) {
    if (lab %in% c("Spiny neurons", "Aspiny neurons")) cls <- tolower(sub(" neurons", "", lab))
    else if (lab %in% names(species_lab)) sp <- lab
    else if (lab %in% names(region_lab)) rg <- lab
    next
  }
  drow <- drow + 1L
  for (k in seq_len(nrow(meas))) {
    v <- snap[i, meas$col[k]]; parts <- trimws(strsplit(v, "\u00b1", fixed = TRUE)[[1]])
    out[[length(out) + 1]] <- data.frame(
      snapshot_row = i, data_row = drow, neuron_class = cls, species_as_published = sp,
      Species = unname(species_lab[sp]), specimen = unname(specimen[sp]),
      region_as_published = rg, region = unname(region_lab[rg]), neuron_type_as_published = lab,
      n_neurons = as.integer(snap[i, 2]), measure_code = meas$code[k], measure = meas$name[k], unit = meas$unit[k],
      mean = as.numeric(gsub(",", "", parts[1])),
      dispersion = if (length(parts) == 2) as.numeric(gsub(",", "", parts[2])) else NA_real_,
      dispersion_type = "not stated in Table 1 (the paper's figures use SEM)",
      value_as_printed = v, data_role = "primary",
      source_location = if (i < which(snap[, 1] == "Table 1 continued")) "Table 1, printed p. 3348" else "Table 1, printed p. 3349",
      stringsAsFactors = FALSE)
  }
}
final.dataframe <- do.call(rbind, out)
stopifnot(!anyNA(final.dataframe$mean), !anyNA(final.dataframe$species_as_published), !anyNA(final.dataframe$region))
final.dataframe <- cbind(record_id = sprintf("r%04d", seq_len(nrow(final.dataframe))),
                         row_type = "data", final.dataframe, stringsAsFactors = FALSE)

## 4. CHECKS (keep printed values; flag, never balance) --------------------
ck <- list()
add <- function(id, basis, obs, exp, tol) ck[[length(ck) + 1]] <<- data.frame(
  check_id = id, basis = basis, observed = obs, expected = exp, difference = round(obs - exp, 6),
  tolerance = tol, status = ifelse(abs(obs - exp) <= tol + 1e-9, "pass", "mismatch"), stringsAsFactors = FALSE)
rows <- final.dataframe[final.dataframe$measure_code == "Vol", ]
methods_n <- data.frame(sp = c("Bottlenose dolphin", "Bottlenose dolphin", "Minke whale", "Minke whale",
  "Humpback whale", "Humpback whale", "Humpback whale", "Humpback whale"),
  rg = c("Visual", "Anterior temporal", "Visual", "Motor", "Visual", "Frontal", "Anterior temporal", "Posterior temporal"),
  n = c(35, 18, 39, 21, 28, 27, 26, 16))
for (k in seq_len(nrow(methods_n))) add(paste("n", methods_n$sp[k], methods_n$rg[k]),
  "sum of Table 1 n (spiny + aspiny) vs neurons traced per region (Methods p. 3342)",
  sum(rows$n_neurons[rows$species_as_published == methods_n$sp[k] & rows$region_as_published == methods_n$rg[k]]), methods_n$n[k], 0)
spn <- c("Bottlenose dolphin" = 53, "Minke whale" = 60, "Humpback whale" = 97)
for (s in names(spn)) add(paste("n", s), "sum of Table 1 n vs neurons traced per species (Methods)",
                          sum(rows$n_neurons[rows$species_as_published == s]), spn[[s]], 0)
add("n_total", "sum of Table 1 n vs 210 neurons (Abstract, Methods)", sum(rows$n_neurons), 210, 0)
## single-neuron rows: printed values must agree with each other
w <- reshape(final.dataframe[, c("data_row", "n_neurons", "measure_code", "mean")], idvar = c("data_row", "n_neurons"),
             timevar = "measure_code", direction = "wide")
one <- w[w$n_neurons == 1L, ]
for (k in seq_len(nrow(one))) {
  add(paste("MSL=TDL/DSC row", one$data_row[k]), "n = 1 row: TDL / DSC vs printed MSL", round(one$mean.TDL[k] / one$mean.DSC[k], 1), one$mean.MSL[k], 1)
  add(paste("DSD=DSN/TDL row", one$data_row[k]), "n = 1 row: DSN / TDL vs printed DSD", round(one$mean.DSN[k] / one$mean.TDL[k], 3), one$mean.DSD[k], 0.006)
}
## identical printed rows (all eight values) in different places of the table
key <- vapply(split(final.dataframe$value_as_printed, final.dataframe$data_row), paste, character(1), collapse = "|")
dup <- names(key)[duplicated(key) | duplicated(key, fromLast = TRUE)]
add("duplicate_rows", "number of data rows whose eight printed values repeat another row exactly", length(dup), 0, 0)
## dispersion larger than the mean (informational plausibility flag)
big <- final.dataframe[!is.na(final.dataframe$dispersion) & final.dataframe$dispersion > final.dataframe$mean, ]
add("dispersion_gt_mean", "cells where the printed +/- exceeds the mean (possible typesetting slips)", nrow(big), 0, 0)
checks <- do.call(rbind, ck)
if (any(checks$status != "pass")) warning(sum(checks$status != "pass"), " checks flag printed inconsistencies; printed values kept.")
cat("Checks:", sum(checks$status == "pass"), "pass /", nrow(checks), "\n")

## 5. WRITE CSV + CHECKS + PUBLIC TSV ----------------------------------
write.csv(final.dataframe, final_csv, row.names = FALSE, na = "", fileEncoding = "UTF-8")
dir.create(dirname(checks_csv), showWarnings = FALSE)
write.csv(checks, checks_csv, row.names = FALSE, na = "", fileEncoding = "UTF-8")
if (!is.na(tsv_dir) && dir.exists(tsv_dir)) {
  filecodes    <- read_excel(file.path(base, "__ReadMe.xlsx"), sheet = "Sheet1")
  item_encoded <- filecodes$`Item encoded`[match(item_name, filecodes$`Item name`)]
  if (length(item_encoded) != 1L || is.na(item_encoded) || !nzchar(item_encoded) ||
      grepl("_$|\\s", item_encoded))
    stop("No usable 'Item encoded' in __ReadMe.xlsx for ", item_name,
         " -- refusing to write NA.tsv.", call. = FALSE)
  write.table(final.dataframe, file.path(tsv_dir, paste0(item_encoded, ".tsv")),
              sep = "\t", row.names = FALSE, na = "", fileEncoding = "UTF-8")
} else warning("__Public not mounted; TSV not written -- copy later")
cat("Built", item_name, ":", nrow(final.dataframe), "rows x", ncol(final.dataframe), "cols\n")
