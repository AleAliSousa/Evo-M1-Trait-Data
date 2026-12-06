## Sherwood_etal_2007_a_Table5.R -- frozen printed table -> analysis CSV + public TSV
##
## Sherwood, C. C., Raghanti, M. A., Stimpson, C. D., Bonar, C. J., de Sousa, A. A.,
## Preuss, T. M., & Hof, P. R. (2007). Scaling of inhibitory interneurons in areas V1 and V2
## of anthropoid primates as revealed by calcium-binding protein immunohistochemistry.
## Brain, Behavior and Evolution, 69(3), 176-195. https://doi.org/10.1159/000096986
##
## TABLE 5 (printed p. 189, PDF p. 14): "Mean cell soma volumes (um3)" of calretinin- and
## parvalbumin-immunoreactive interneurons in layer II/III of V1 and V2; one individual per
## species (12 individuals: 4 New World monkeys, 4 Old World monkeys, 4 hominoids; Methods p. 179),
## nucleator probe, average 55 (32-90) neurons per type per area per individual.
## Snapshot source (2026-12-03): text layer of the Karger publisher PDF, now in this folder
## (added by the owner 3 Dec 2026; all 12 rows re-checked against it). The snapshot is frozen by
## Sherwood_etal_2007_a_Table5_snapshot.R; this reader only reads it and stops if it is missing.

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
item_name <- tools::file_path_sans_ext(basename(.sp))   # "Sherwood_etal_2007_a_Table5"
base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})
snapshot_csv <- file.path(folder, paste0(item_name, "_snapshot.csv"))
final_csv    <- file.path(folder, paste0(item_name, ".csv"))
tsv_dir      <- if (!is.na(base)) file.path(base, "__Public", "comparative-data") else NA
invisible(Sys.setlocale("LC_CTYPE", "en_US.UTF-8"))
species_order <- c("Homo sapiens", "Gorilla gorilla", "Pongo pygmaeus", "Hylobates muelleri",
  "Mandrillus sphinx", "Macaca maura", "Erythrocebus patas", "Colobus angolensis",
  "Alouatta caraya", "Saimiri boliviensis", "Aotus trivirgatus", "Leontopithecus rosalia")

## 1. PACKAGES ------------------------------------------------------
library(readxl)

## 2. LOAD ----------------------------------------------------------
if (!file.exists(snapshot_csv)) stop("Snapshot not found: ", basename(snapshot_csv),
  " -- run ", paste0(item_name, "_snapshot.R"), " first to freeze it from the source PDF.",
  call. = FALSE)
snap <- read.csv(snapshot_csv, header = FALSE, check.names = FALSE, stringsAsFactors = FALSE,
                 colClasses = "character", encoding = "UTF-8")
stopifnot(dim(snap) == c(14L, 5L),
          identical(unname(unlist(snap[1, ])), c("Species", "CR", "", "PV", "")),
          identical(unname(unlist(snap[2, 2:5])), c("V1", "V2", "V1", "V2")),
          identical(snap[3:14, 1], species_order))
d   <- snap[3:14, ]
num <- function(x) as.numeric(gsub(",", "", x, fixed = TRUE))

## 3. CLEAN (long: one row per species x marker x area) ------------------
group <- c(rep("hominoid", 4), rep("Old World monkey", 4), rep("New World monkey", 4))
spec  <- data.frame(j = 2:5, marker = c("calretinin", "calretinin", "parvalbumin", "parvalbumin"),
                    cls = c("CR", "CR", "PV", "PV"), area = c("V1", "V2", "V1", "V2"))
out <- list()
for (i in seq_len(nrow(d))) for (k in seq_len(nrow(spec))) out[[length(out) + 1]] <- data.frame(
  species_as_published = d[i, 1], Species = d[i, 1], phylogenetic_group = group[i],
  n_individuals = 1L, cortical_area = spec$area[k], layer = "II/III",
  cell_class_as_published = spec$cls[k], marker = spec$marker[k],
  mean_soma_volume_um3 = num(d[i, spec$j[k]]), value_as_printed = d[i, spec$j[k]],
  summary = "individual mean (one individual per species)",
  method = "nucleator (vertical design) on neurons sampled by optical disector",
  measure = "cell soma volume", data_role = "primary",
  source_location = "Table 5, printed p. 189", stringsAsFactors = FALSE)
final.dataframe <- do.call(rbind, out)
stopifnot(nrow(final.dataframe) == 48L, !anyNA(final.dataframe$mean_soma_volume_um3))
final.dataframe <- cbind(record_id = sprintf("r%04d", seq_len(nrow(final.dataframe))),
                         row_type = "data", final.dataframe, stringsAsFactors = FALSE)

## 5. WRITE CSV + PUBLIC TSV ----------------------------------
write.csv(final.dataframe, final_csv, row.names = FALSE, na = "", fileEncoding = "UTF-8")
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
