## Frozen publication snapshot -> analysis CSV -> registry-authoritative public TSV.
##
## Olivares, R., Montiel, J., & Aboitiz, F. (2001). Species differences and
## similarities in the fine structure of the mammalian corpus callosum.
## Brain, Behavior and Evolution, 57(2), 98-105.
## https://doi.org/10.1159/000047229
##
## TABLE 1 (printed p. 100): "Fiber composition of the callosal splenium in
## different species" -- the percentage of unmyelinated fibers in the callosal
## splenium (posterior fifth of the corpus callosum), mean +/- SD over the
## study's six animals per species (young adults, half males, half females),
## for six domestic species named in the table by genus only: Rattus,
## Oryctolagus, Felis, Canis, Equus, Bos. The species and strains are named in
## Materials and Methods (printed p. 99). SOURCE: the Karger publisher PDF in
## this folder ('Olivares-2001-Species Differences and Similari.pdf', 8 pp. =
## the complete article, printed pp. 98-105). The snapshot was transcribed by
## hand from the rendered page image (300 dpi); no OCR/text layer was used as
## numerical authority.
##
## All six values were measured for this study and are first published here:
## 12 analysis rows (per species the mean and the SD of the same measure),
## all primary. The table's footnote reports a t test between Canis and
## Rattus (t = 5.389, n = 6, p < 0.05); that statistic does not reproduce from
## the tabled means and SDs (see the item README) and is carried in the
## snapshot only, not built.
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

raw <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), skip = 1L,
                       check.names = FALSE, colClasses = "character", na.strings = "",
                       stringsAsFactors = FALSE, fileEncoding = "UTF-8")
names(raw) <- c("Genus", "PctMeanSD")
raw <- raw[raw$Genus %in% c("Rattus", "Oryctolagus", "Felis", "Canis", "Equus", "Bos"), , drop = FALSE]
stopifnot(nrow(raw) == 6L)

## Species and strains as named in Materials and Methods (printed p. 99).
## Methods prints the rabbit as 'Oryctolagus cuniculi' [sic] for
## Oryctolagus cuniculus; the accepted spelling is carried in species and the
## misprint is documented in the item README and species key.
sp_map <- data.frame(
  Genus = c("Rattus", "Oryctolagus", "Felis", "Canis", "Equus", "Bos"),
  species = c("Rattus norvegicus", "Oryctolagus cuniculus", "Felis catus",
              "Canis familiaris", "Equus caballus", "Bos taurus"),
  strain = c("Sprague-Dawley strain", "New Zealand strain", "",
             "mid-size hybrids (20-30 kg)", "", ""),
  stringsAsFactors = FALSE)
raw <- merge(raw, sp_map, by = "Genus", sort = FALSE)
raw <- raw[match(sp_map$Genus, raw$Genus), , drop = FALSE]  # printed order

parts <- strsplit(raw$PctMeanSD, "±", fixed = TRUE)
mean_v <- as.numeric(trimws(vapply(parts, `[`, "", 1L)))
sd_v <- as.numeric(trimws(vapply(parts, `[`, "", 2L)))
stopifnot(!any(is.na(mean_v)), !any(is.na(sd_v)))

prov <- "percentage of unmyelinated fibers counted for this study by electron microscopy of the callosal splenium (posterior fifth; counting frame at 33,000x at three equidistant points S1-S3, results averaged over the three points; myelinated and unmyelinated axons distinguished and internal axon diameter measured, myelin sheath excluded); first published here"

rows <- list()
for (i in seq_len(nrow(raw))) {
  for (st in c("mean", "standard deviation")) {
    rows[[length(rows) + 1L]] <- data.frame(
      species_as_published = raw$Genus[i], species = raw$species[i],
      strain = raw$strain[i], sex = "both sexes pooled (3 males, 3 females)",
      age_class = "young adult", n_specimens = 6L,
      structure = "Corpus callosum (splenium)",
      measure = "unmyelinated fibers", statistic = st,
      value = if (st == "mean") mean_v[i] else sd_v[i], unit = "%",
      data_role = "primary", provenance = prov,
      source = item_name, stringsAsFactors = FALSE)
  }
}
final.dataframe <- do.call(rbind, rows)

## In-memory table checks (never written to a file). Mismatches warn; values
## stay as printed and are explained in the item README.
stopifnot(nrow(final.dataframe) == 12L,
          all(final.dataframe$data_role == "primary"),
          all(final.dataframe$value > 0),
          all(mean_v > 20 & mean_v < 35),
          all(sd_v < mean_v),
          raw$Genus[which.min(mean_v)] == "Canis",
          raw$Genus[which.max(mean_v)] == "Rattus")
## The text (printed p. 100) describes the proportion as 'relatively constant
## across species at about 30%': all six means lie within 21.3-31.3.
## The printed footnote's t statistic (5.389) is checked for reproducibility
## and documented, not asserted: a two-sample t on the printed means and SDs
## at n = 6 gives about 7.6, so the printed test was run on other data.
t_recomp <- (mean_v[raw$Genus == "Rattus"] - mean_v[raw$Genus == "Canis"]) /
  sqrt(sd_v[raw$Genus == "Rattus"]^2 / 6 + sd_v[raw$Genus == "Canis"]^2 / 6)
message(item_name, ": footnote t recomputed from the printed summaries = ",
        sprintf("%.2f", t_recomp), " vs printed 5.389 (does not reproduce; ",
        "kept as printed and documented in the item README)")
message(item_name, ": table checks done (12 analysis rows, all primary; 6 species)")

utils::write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")),
                 row.names = FALSE, na = "NA")
item_encoded <- NA_character_
key <- function(x) gsub("_", "", x, fixed = TRUE)
## Deviation from the West 1990 readers (documented, shared with the Wong 2013,
## Latimer 1938 and Phillips 2015 readers): this VM has no readxl guaranteed,
## so the registry lookup is attempted only when the package is present. The
## built CSV and the checks above do not depend on it; when the item is
## unregistered the outcome is the same either way (TSV withheld).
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
