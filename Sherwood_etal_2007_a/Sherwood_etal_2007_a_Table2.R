## Sherwood_etal_2007_a_Table2.R -- frozen printed table -> analysis CSV + public TSV
##
## Sherwood, C. C., Raghanti, M. A., Stimpson, C. D., Bonar, C. J., de Sousa, A. A.,
## Preuss, T. M., & Hof, P. R. (2007). Scaling of inhibitory interneurons in areas V1 and V2
## of anthropoid primates as revealed by calcium-binding protein immunohistochemistry.
## Brain, Behavior and Evolution, 69(3), 176-195. https://doi.org/10.1159/000096986
## (published online 13 Nov 2006; sequence letter _a set by the owner on 3 Dec 2026)
##
## TABLE 2 (printed pp. 184-185, PDF pp. 9-10): "Results of stereologic estimates of cellular
## densities in layer II/III (genus mean cells per mm3)". Species, N, brain weight and the six
## V1 columns are on p. 184; the six V2 columns continue the same 18 rows on p. 185.
## The snapshot keeps that layout side by side (V1 block, then V2 block) with the printed
## thousands separators. It is read as text and never edited here.
## Snapshot source (2026-12-03): text layer of the Karger publisher PDF, now in this folder as
## 'Sherwood-2007-Scaling of inhibitory interneuro.pdf' (added by the owner 3 Dec 2026; all 36
## row blocks re-checked against its text layer). FROZEN GUARD: the snapshot is only rewritten
## from that PDF when refresh_snapshot <- TRUE.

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
item_name <- tools::file_path_sans_ext(basename(.sp))   # "Sherwood_etal_2007_a_Table2"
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

species_order <- c("Homo sapiens", "Pan troglodytes", "Gorilla gorilla", "Pongo pygmaeus",
  "Hylobates muelleri", "Papio anubis", "Mandrillus sphinx", "Macaca maura",
  "Erythrocebus patas", "Cercopithecus kandti", "Colobus angolensis", "Alouatta caraya",
  "Ateles geoffroyi", "Saimiri sp.", "Aotus trivirgatus", "Saguinus oedipus",
  "Leontopithecus rosalia", "Pithecia pithecia")
cell_cols <- c("total neurons", "CB", "CB ovoid", "CB multipolar", "CR", "PV")

## 0b. SNAPSHOT (frozen guard) --------------------------------------
if (!file.exists(snapshot_csv) || refresh_snapshot) {
  pdfs <- list.files(folder, pattern = "[.]pdf$", full.names = TRUE)
  if (length(pdfs) != 1L) stop("Snapshot missing and no single source PDF in ", folder,
                               " (copy the Karger PDF from EndNote).", call. = FALSE)
  pg  <- pdftools::pdf_text(pdfs)
  num <- "[0-9]{1,3}(,[0-9]{3})*([.][0-9])?"
  l9  <- trimws(strsplit(pg[9], "\n")[[1]])
  v1  <- t(vapply(species_order, function(s) {
    ln <- l9[startsWith(l9, s)][1]
    tk <- regmatches(ln, gregexpr(num, sub(s, "", ln, fixed = TRUE)))[[1]]
    tk[1:8]                                    # N, brain weight, six V1 densities
  }, character(8)))
  l10 <- trimws(strsplit(pg[10], "\n")[[1]])
  l10 <- l10[grepl(paste0("^(", num, ")(\\s+", num, "){5}$"), l10)][1:18]
  v2  <- do.call(rbind, strsplit(l10, "\\s+"))
  snap_new <- rbind(c("Species", "N", "Brain weight, g", "Area V1", rep("", 5), "Area V2", rep("", 5)),
                    c("", "", "", cell_cols, cell_cols),
                    cbind(species_order, v1, v2))
  write.table(snap_new, snapshot_csv, sep = ",", row.names = FALSE, col.names = FALSE,
              qmethod = "double", fileEncoding = "UTF-8")
}

## 1. PACKAGES ------------------------------------------------------
library(readxl)

## 2. LOAD ----------------------------------------------------------
snap <- read.csv(snapshot_csv, header = FALSE, check.names = FALSE, stringsAsFactors = FALSE,
                 colClasses = "character", encoding = "UTF-8")
stopifnot(ncol(snap) == 15L, nrow(snap) == 20L,
          identical(unname(unlist(snap[1, c(1:4, 10)])), c("Species", "N", "Brain weight, g", "Area V1", "Area V2")),
          identical(unname(unlist(snap[2, 4:15])), c(cell_cols, cell_cols)),
          identical(snap[3:20, 1], species_order))
d   <- snap[3:20, ]
num <- function(x) as.numeric(gsub(",", "", x, fixed = TRUE))

## 3. CLEAN (long: one row per species x area x cell class) ---------------
group <- c(rep("hominoid", 5), rep("Old World monkey", 6), rep("New World monkey", 7))  # Fig. 1 tree
out <- list()
for (i in seq_len(nrow(d))) for (a in c("V1", "V2")) for (k in seq_along(cell_cols)) {
  j <- if (a == "V1") 3 + k else 9 + k
  out[[length(out) + 1]] <- data.frame(
    species_as_published = d[i, 1],
    Species = d[i, 1],
    phylogenetic_group = group[i],
    n_individuals = as.integer(d[i, 2]),
    brain_weight_g = num(d[i, 3]),
    cortical_area = a,
    layer = "II/III",
    cell_class_as_published = cell_cols[k],
    marker = c("Nissl (all neurons)", "calbindin", "calbindin", "calbindin", "calretinin", "parvalbumin")[k],
    density_cells_per_mm3 = num(d[i, j]),
    value_as_printed = d[i, j],
    summary = "genus mean",
    method = "optical disector (fractionator sampling), z-shrinkage corrected",
    measure = "cell density",
    data_role = "primary",
    source_location = if (a == "V1") "Table 2, printed p. 184" else "Table 2, printed p. 185",
    stringsAsFactors = FALSE)
}
final.dataframe <- do.call(rbind, out)
stopifnot(nrow(final.dataframe) == 216L, !anyNA(final.dataframe$density_cells_per_mm3))
final.dataframe <- cbind(record_id = sprintf("r%04d", seq_len(nrow(final.dataframe))),
                         row_type = "data", final.dataframe, stringsAsFactors = FALSE)

## 4. CHECKS (keep printed values; flag, never balance) --------------------
ck <- list()
add <- function(id, basis, obs, exp, tol, note = "") ck[[length(ck) + 1]] <<- data.frame(
  check_id = id, basis = basis, observed = obs, expected = exp, difference = obs - exp,
  tolerance = tol, status = ifelse(abs(obs - exp) <= tol, "pass", "mismatch"), note = note,
  stringsAsFactors = FALSE)
for (i in seq_len(nrow(d))) for (a in c("V1", "V2")) {
  o <- if (a == "V1") 3 else 9
  add(paste("CB_sum", d[i, 1], a), "CB ovoid + CB multipolar vs printed CB (in-table relation)",
      num(d[i, o + 3]) + num(d[i, o + 4]), num(d[i, o + 2]), 1, "+/-1 allowed for rounding of genus means")
}
add("N_total", "sum of N vs 27 individuals (Methods; Table 1 rows)", sum(as.integer(d[, 2])), 27, 0)
add("genera", "rows vs 18 genera (Methods)", nrow(d), 18, 0)
## Table 3 (printed p. 184) recomputed from these genus means: RMA slope = sign(r) sd(log y)/sd(log x)
lg <- function(j) log10(num(d[, j]))
t3 <- data.frame(x = c(3, 3, 4, 4, 4, 4, 4, 10, 10, 10, 10, 10), y = c(4, 10, 5, 6, 7, 8, 9, 11, 12, 13, 14, 15),
  lab = c("BW~V1 total", "BW~V2 total", "V1 CB", "V1 CB ovoid", "V1 CB multipolar", "V1 CR", "V1 PV",
          "V2 CB", "V2 CB ovoid", "V2 CB multipolar", "V2 CR", "V2 PV"),
  r = c(-0.586, -0.562, 0.815, 0.788, 0.358, 0.757, 0.561, 0.745, 0.716, 0.600, 0.824, 0.768),
  slope = c(-0.29, -0.31, 1.68, 3.47, 1.55, 1.38, 1.12, 1.74, 2.97, 1.74, 1.10, 1.07))
for (k in seq_len(nrow(t3))) {
  x <- lg(t3$x[k]); y <- lg(t3$y[k]); r <- cor(x, y)
  add(paste("T3_r", t3$lab[k]), "Pearson r of log10 genus means vs printed Table 3 r (cross-table, informational)",
      round(r, 3), t3$r[k], 0.02)
  add(paste("T3_slope", t3$lab[k]), "RMA slope of log10 genus means vs printed Table 3 slope (cross-table, informational)",
      round(sign(r) * sd(y) / sd(x), 2), t3$slope[k], 0.05)
}
checks <- do.call(rbind, ck)
core <- checks[grepl("^(CB_sum|N_total|genera)", checks$check_id), ]
if (any(core$status != "pass")) warning(sum(core$status != "pass"), " core table checks mismatch; printed values kept.")
cat("Core checks:", sum(core$status == "pass"), "pass /", nrow(core), "; Table 3 cross-checks:",
    sum(checks$status[!checks$check_id %in% core$check_id] == "pass"), "pass /",
    sum(!checks$check_id %in% core$check_id), "\n")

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
