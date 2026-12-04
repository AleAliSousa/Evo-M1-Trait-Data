## Gatome_etal_2010_a_Table1.R -- frozen printed table -> analysis CSV + public TSV
##
## Gatome, C. W., Slomianka, L., Mwangi, D. K., Lipp, H.-P., & Amrein, I. (2010). The entorhinal
## cortex of the Megachiroptera: A comparative study of Wahlberg's epauletted fruit bat and the
## straw-coloured fruit bat. Brain Structure and Function, 214(4), 375-393.
## https://doi.org/10.1007/s00429-010-0239-z  (published online 4 Feb 2010; sequence letter _a
## set by the owner on 3 Dec 2026; the built Gatome_etal_2010 folder takes _b later)
##
## TABLE 1 (printed p. 387, PDF p. 13): "MEA layer II neuronal phenotypes, profile areas and proportions".
## Source: the Springer PDF in this folder (Gatome-2010-The entorhinal cortex of the Megac.pdf, added by the
## owner 3 Dec 2026). The snapshot keeps the printed layout (one row per cell type x species; the cell-type
## label printed once per pair). First transcribed 3 Dec 2026 from the ZORA open postprint; re-checked the
## same day against the typeset table: all 48 values identical (only the header reads "Mean area").
## Read as text and never edited here.
## Methods: 4 adult females per species; Nissl, 20 um GMA horizontal sections;
## nucleator profile areas of cells counted in optical-fractionator disectors.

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
item_name <- tools::file_path_sans_ext(basename(.sp))   # "Gatome_etal_2010_a_Table1"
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
if (!file.exists(snapshot_csv)) stop("Frozen manual snapshot missing: re-transcribe Table 1 from the PDF in this folder (p. 387).", call. = FALSE)

## 1. PACKAGES ------------------------------------------------------
library(readxl)

## 2. LOAD ----------------------------------------------------------
snap <- read.csv(snapshot_csv, check.names = FALSE, stringsAsFactors = FALSE,
                 colClasses = "character", encoding = "UTF-8")
types <- c("Ovoid stellate", "Polygonal stellate", "Pyramidal", "Oblique pyramidal", "Other", "All cells measured")
stopifnot(identical(names(snap), c("Cell type", "Species", "N", "Mean area (\u03bcm2)", "SD (\u03bcm2)", "Proportion (%)")),
          nrow(snap) == 12L, identical(snap$Species, rep(c("E. helvum", "E. wahlbergi"), 6)),
          identical(snap$`Cell type`[seq(1, 11, 2)], types), all(snap$`Cell type`[seq(2, 12, 2)] == ""))
cell_type <- rep(types, each = 2)                    # fill the printed once-per-pair label
binomial  <- c("E. helvum" = "Eidolon helvum", "E. wahlbergi" = "Epomophorus wahlbergi")
common    <- c("E. helvum" = "straw-coloured fruit bat", "E. wahlbergi" = "Wahlberg's epauletted fruit bat")

## 3. CLEAN (one row per species x cell type) -----------------------------
final.dataframe <- data.frame(
  species_as_published = snap$Species,
  Species = unname(binomial[snap$Species]),
  common_name = unname(common[snap$Species]),
  n_animals = 4L,
  region = "medial entorhinal area (MEA)",
  layer = "II",
  cell_type_as_published = cell_type,
  row_role = ifelse(cell_type == "All cells measured", "printed total", "cell type"),
  n_cells_measured = as.integer(snap$N),
  mean_profile_area_um2 = as.numeric(snap[["Mean area (\u03bcm2)"]]),
  sd_profile_area_um2 = as.numeric(snap[["SD (\u03bcm2)"]]),
  proportion_pct = as.numeric(snap$`Proportion (%)`),
  proportion_as_printed = snap$`Proportion (%)`,
  method = "Nissl (Giemsa) GMA sections; cells counted in optical-fractionator disectors; nucleator profile area",
  measure = "cell-type proportion and profile area",
  data_role = "primary",
  source_location = "Table 1, printed p. 387",
  stringsAsFactors = FALSE)
final.dataframe <- cbind(record_id = sprintf("r%04d", seq_len(nrow(final.dataframe))),
                         row_type = "data", final.dataframe, stringsAsFactors = FALSE)

## 4. CHECKS (keep printed values; flag, never balance) --------------------
ck <- list()
add <- function(id, basis, obs, exp, tol) ck[[length(ck) + 1]] <<- data.frame(
  check_id = id, basis = basis, observed = obs, expected = exp, difference = round(obs - exp, 6),
  tolerance = tol, status = ifelse(abs(obs - exp) <= tol + 1e-9, "pass", "mismatch"), stringsAsFactors = FALSE)
for (s in c("E. helvum", "E. wahlbergi")) {
  x <- final.dataframe[final.dataframe$species_as_published == s, ]
  ty <- x[x$row_role == "cell type", ]; tot <- x[x$row_role == "printed total", ]
  add(paste("N_sum", s), "sum of cell-type N vs printed 'All cells measured' N", sum(ty$n_cells_measured), tot$n_cells_measured, 0)
  for (k in seq_len(nrow(ty))) add(paste("prop", s, ty$cell_type_as_published[k]),
      "N / all-cells N x 100 vs printed proportion", round(100 * ty$n_cells_measured[k] / tot$n_cells_measured, 2),
      ty$proportion_pct[k], 0.06)
  add(paste("prop_sum", s), "sum of printed proportions vs 100", sum(ty$proportion_pct), 100, 0.2)
  add(paste("area_wmean", s), "N-weighted mean of cell-type mean areas vs printed all-cells mean (rounded inputs)",
      round(sum(ty$n_cells_measured * ty$mean_profile_area_um2) / sum(ty$n_cells_measured), 2),
      tot$mean_profile_area_um2, 1)
}
## Abstract (informational): "ovoid ~38%, polygonal ~8%, pyramidal ~18%, oblique ~6%, other ~29%"
ab <- c(38, 8, 18, 6, 29); ty <- final.dataframe[final.dataframe$row_role == "cell type", ]
mean_prop <- tapply(ty$proportion_pct, factor(ty$cell_type_as_published, levels = types[1:5]), mean)
pooled    <- tapply(ty$n_cells_measured, factor(ty$cell_type_as_published, levels = types[1:5]), sum) / sum(ty$n_cells_measured) * 100
for (k in 1:5) {
  add(paste("abstract_mean_of_species", types[k]), "mean of the two species' proportions vs abstract ~% (informational)", round(mean_prop[[k]], 2), ab[k], 0.5)
  add(paste("abstract_pooled", types[k]), "pooled N proportion vs abstract ~% (informational)", round(pooled[[k]], 2), ab[k], 0.5)
}
checks <- do.call(rbind, ck)
core <- !grepl("^abstract", checks$check_id)
if (any(checks$status[core] != "pass")) warning(sum(checks$status[core] != "pass"), " core checks mismatch; printed values kept.")
cat("Core checks:", sum(checks$status[core] == "pass"), "pass /", sum(core), "; abstract cross-checks:",
    sum(checks$status[!core] == "pass"), "pass /", sum(!core), "\n")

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
