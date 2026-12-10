## Frozen publication snapshot -> analysis CSV -> registry-authoritative public TSV.
##
## Olivares, R., Montiel, J., & Aboitiz, F. (2001). Species differences and
## similarities in the fine structure of the mammalian corpus callosum.
## Brain, Behavior and Evolution, 57(2), 98-105.
## https://doi.org/10.1159/000047229
##
## TABLE 3 (printed p. 104): "Antidromic average interhemispheric delays
## between areas 17/18 in both hemispheres [Innocenti et al., 1995],
## estimated interhemispheric distances (measured as straight distance
## between both hemispheres) and conduction velocities for the mouse,
## rabbit, cat and monkey" -- the estimated interhemispheric (IH) distance
## (mm), the mean antidromic delay (ms, with its range in parentheses; the
## mouse row prints no range) and the estimated conduction velocity, for
## four species named by common name. SOURCE: the Karger publisher PDF in
## this folder ('Olivares-2001-Species Differences and Similari.pdf', 8 pp.
## = the complete article, printed pp. 98-105). The snapshot was transcribed
## by hand from the rendered page image (300 dpi); no OCR/text layer was
## used as numerical authority.
##
## The whole table is Innocenti et al.'s [1995] data as summarised here:
## 14 analysis rows (per species the distance, the mean delay and, where
## printed, the delay range minimum and maximum), ALL SECONDARY. The
## velocity column is NOT built: it is the printed distance divided by the
## printed delay, a derived statistic whose inputs are rows of this same
## item, so -- following the Phillips et al. 2015 conduction-time precedent
## under the owner's whole-table rule -- it is retained in the snapshot and
## verified below by in-reader recomputation instead (4/4 reproduce within
## rounding). Its printed unit, '(ms)', is a misprint for m/s (see the item
## README).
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
names(raw) <- c("Species", "Distance", "Delay", "Velocity")
raw <- raw[raw$Species %in% c("Mouse", "Rabbit", "Cat", "Monkey"), , drop = FALSE]
stopifnot(nrow(raw) == 4L)

sp_map <- data.frame(
  Species = c("Mouse", "Rabbit", "Cat", "Monkey"),
  species = c("Mus musculus", "Oryctolagus cuniculus", "Felis catus", "Macaca mulatta"),
  stringsAsFactors = FALSE)
raw <- merge(raw, sp_map, by = "Species", sort = FALSE)
raw <- raw[match(sp_map$Species, raw$Species), , drop = FALSE]  # printed order

dist_v <- as.numeric(raw$Distance)
vel_v <- as.numeric(raw$Velocity)
parse_delay <- function(x) {
  m <- regmatches(x, regexec("^\\s*([0-9.]+)\\s*(\\(([0-9.]+)–([0-9.]+)\\))?\\s*$", x))[[1L]]
  stopifnot(length(m) == 5L)
  c(mean = as.numeric(m[2L]),
    min = if (nzchar(m[3L])) as.numeric(m[4L]) else NA_real_,
    max = if (nzchar(m[3L])) as.numeric(m[5L]) else NA_real_)
}
delay <- t(vapply(raw$Delay, parse_delay, numeric(3L)))

prov_dist <- "estimated interhemispheric distance (straight distance between both hemispheres) from Innocenti et al. (1995), as summarised in Olivares et al. (2001), Table 3; not measured for the present study -- count at the original source"
prov_delay <- "antidromic average interhemispheric delay between areas 17/18 of the two hemispheres, from Innocenti et al. (1995), as summarised in Olivares et al. (2001), Table 3; not measured for the present study -- count at the original source"

rows <- list()
for (i in seq_len(nrow(raw))) {
  rows[[length(rows) + 1L]] <- data.frame(
    species_as_published = raw$Species[i], species = raw$species[i],
    structure = "Corpus callosum (fibers connecting areas 17/18)",
    measure = "interhemispheric distance", statistic = "estimated value",
    value = dist_v[i], unit = "mm", data_role = "secondary",
    provenance = prov_dist, source = item_name, stringsAsFactors = FALSE)
  rows[[length(rows) + 1L]] <- data.frame(
    species_as_published = raw$Species[i], species = raw$species[i],
    structure = "Corpus callosum (fibers connecting areas 17/18)",
    measure = "antidromic interhemispheric delay", statistic = "mean",
    value = delay[i, "mean"], unit = "ms", data_role = "secondary",
    provenance = prov_delay, source = item_name, stringsAsFactors = FALSE)
  if (!is.na(delay[i, "min"])) {
    for (j in 1:2) {
      st_label <- c("range minimum", "range maximum")[j]
      st_col <- c("min", "max")[j]
      rows[[length(rows) + 1L]] <- data.frame(
        species_as_published = raw$Species[i], species = raw$species[i],
        structure = "Corpus callosum (fibers connecting areas 17/18)",
        measure = "antidromic interhemispheric delay", statistic = st_label,
        value = delay[i, st_col], unit = "ms", data_role = "secondary",
        provenance = prov_delay, source = item_name, stringsAsFactors = FALSE)
    }
  }
}
final.dataframe <- do.call(rbind, rows)

## In-memory table checks (never written to a file). Mismatches warn; values
## stay as printed and are explained in the item README.
stopifnot(nrow(final.dataframe) == 14L,
          all(final.dataframe$data_role == "secondary"),
          all(final.dataframe$value > 0),
          all(delay[, "min"] < delay[, "mean"] | is.na(delay[, "min"])),
          all(delay[, "max"] > delay[, "mean"] | is.na(delay[, "max"])))
## The printed velocities must reproduce as distance / delay: all four do,
## within the rounding of the printed values (worst 0.4%, the mouse).
recomp <- dist_v / delay[, "mean"]
rel <- abs(recomp - vel_v) / vel_v
if (any(rel > 0.01))
  warning(item_name, ": a printed velocity departs from distance/delay by ",
          "more than 1% -- see the item README")
message(item_name, ": printed velocities reproducing as distance/delay: ",
        sum(rel <= 0.01), "/4 (worst relative difference ",
        sprintf("%.2f%%", 100 * max(rel)), ")")
stopifnot(all(rel <= 0.01))
message(item_name, ": table checks done (14 analysis rows, all secondary; velocity column snapshot-only, recomputation 4/4)")

utils::write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")),
                 row.names = FALSE, na = "NA")
item_encoded <- NA_character_
key <- function(x) gsub("_", "", x, fixed = TRUE)
## Deviation from the West 1990 readers (documented, shared with the Wong 2013,
## Latimer 1938 and Phillips 2015 readers): the registry lookup is attempted
## only when readxl is present. The built CSV and the checks above do not
## depend on it; when the item is unregistered the outcome is the same either
## way (TSV withheld).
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
