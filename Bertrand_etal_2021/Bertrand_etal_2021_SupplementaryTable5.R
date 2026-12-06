## Bertrand_etal_2021_SupplementaryTable5.R -- frozen printed table -> analysis CSV + public TSV
##
## Bertrand, O. C., P\u00fcschel, H. P., Schwab, J. A., Silcox, M. T., & Brusatte, S. L. (2021). The
## impact of locomotion on the brain evolution of squirrels and close relatives. Communications
## Biology, 4, 460. https://doi.org/10.1038/s42003-021-01887-8
##
## SUPPLEMENTARY TABLE 5 (SI PDF "Supplementary Figures, Tables and Code", p. 11; journal file
## 42003_2021_1887_MOESM2_ESM.pdf): "Dataset based on various studies and new specimens (see
## material and method section for more information)." The caption adds: PEQ from the PGLS equation
## of endocranial volume vs. body mass; newly generated data printed in blue. One printed row per
## taxon: 38 species (13 extinct, 25 extant) from 42 virtual endocasts; endocranial values are
## means for Rapamys atramontis (2 endocasts), Ischyromys typus (3) and Protosciurus rachelae (2).
## 18 printed columns: subfamily/tribe, species, collection number(s), 14 values, locomotion.
##
## SNAPSHOT SOURCE (4 Dec 2026): the text layer of the SI PDF as returned by a web fetch (no PDF
## viewer was available). The text layer runs some neighbouring cells together (e.g. "856.236.43",
## "550.88148.86206.31", "AMNH 179092353.90"); they were split by the printed 2-decimal format and
## by the specimen numbers printed in Supplementary Tables 3-4. Every row passes the in-table checks
## below; internal_checks/ reproduces the sums of squares of Supplementary Table 1 and the permutation
## statistics of the article's Table 1. Species keep the printed underscores. The blue colouring
## (newly generated data) is NOT in the text layer: taxon_note gives what the Methods (p. 11) say
## is new; confirm the blue cells on the PDF during the human visual check.
## The SI PDF is not yet in this folder: download it (URL in the registry row) next to this script.
## Read as text and never edited here.
##
## OUTSIDE VALUES FROZEN WITH THE ITEM (2026-12-05): four things in the analysis table are not in
## the snapshot; they come from elsewhere in the paper and are frozen as data in reference_tables/,
## not typed into this script: the Extinct/Extant split (the 13 extinct species named in the
## Methods, p. 11), the taxon notes (Methods pp. 11-13 and the Supplementary Table 4 caption) and
## the data roles, in Bertrand_etal_2021_SupplementaryTable5_lookup.csv (keyed by Species); the
## family grouping (Methods p. 11) in Bertrand_etal_2021_SupplementaryTable5_families.csv (keyed
## by the printed subfamily/tribe); and the per-measure names, units, value types and method texts
## in Bertrand_etal_2021_SupplementaryTable5_measures.csv (keyed by measure key).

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
item_name <- tools::file_path_sans_ext(basename(.sp))   # "Bertrand_etal_2021_SupplementaryTable5"
base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})
snapshot_csv <- file.path(folder, paste0(item_name, "_snapshot.csv"))
final_csv    <- file.path(folder, paste0(item_name, ".csv"))
lookup_csv     <- file.path(folder, "reference_tables", paste0(item_name, "_lookup.csv"))
families_csv   <- file.path(folder, "reference_tables", paste0(item_name, "_families.csv"))
measures_csv   <- file.path(folder, "reference_tables", paste0(item_name, "_measures.csv"))
tsv_dir      <- if (!is.na(base)) file.path(base, "__Public", "comparative-data") else NA
invisible(Sys.setlocale("LC_CTYPE", "en_US.UTF-8"))
if (!file.exists(snapshot_csv)) stop("Frozen manual snapshot missing: re-transcribe Supplementary ",
  "Table 5 (p. 11 of 42003_2021_1887_MOESM2_ESM.pdf, the Supplementary Information PDF).", call. = FALSE)
for (f in c(lookup_csv, families_csv, measures_csv))
  if (!file.exists(f)) stop("Frozen outside-value table missing: ", f, call. = FALSE)

## 1. PACKAGES ------------------------------------------------------
library(readxl)

## 2. LOAD ----------------------------------------------------------
snap <- read.csv(snapshot_csv, header = FALSE, check.names = FALSE, stringsAsFactors = FALSE,
                 colClasses = "character", encoding = "UTF-8", na.strings = character(0))
printed_header <- c("Subfamily/tribe", "Species", "Collection number", "Body mass (g)",
  "Brain volume (cm3)", "Brain surface (mm2)", "Neocortex surface (mm2)",
  "Petrosal lobule volume (mm3)", "Olfactory bulb volume (mm3)",
  "Neocortex surface area percentage (%)", "Petrosal lobule percentage (%)",
  "Petrosal lobule percentage (%) Body mass", "Olfactory bulb percentage (%)",
  "Olfactory bulb percentage (%) Body mass", "Predicted (Brain vs. Body size)",
  "Residuals (Brain vs. Body size)", "PEQ", "Locomotion")
stopifnot(ncol(snap) == 18L, nrow(snap) == 39L,
          identical(unname(unlist(snap[1, ])), printed_header))
body <- snap[-1, ]
keys <- c("bm", "bv", "bs", "ns", "pl", "ob", "ns_pct", "pl_pct", "pl_pct_bm", "ob_pct",
          "ob_pct_bm", "predicted", "residual", "peq")
names(body) <- c("subfamily_tribe", "species", "collection", keys, "locomotion")
rownames(body) <- NULL
locomotor_modes <- c("Arboreal", "Fossorial", "Glider", "Scansorial", "Terrestrial")
stopifnot(!anyDuplicated(body$species), all(body$locomotion %in% locomotor_modes))

num <- function(x) {                       # "NA" is printed (Petinomys setosus) -> NA
  out <- rep(NA_real_, length(x))
  ok  <- x != "NA"
  out[ok] <- suppressWarnings(as.numeric(x[ok]))
  if (anyNA(out[ok])) stop("Unreadable number(s) in the snapshot: ",
                           paste(x[ok][is.na(out[ok])], collapse = ", "), call. = FALSE)
  out
}
w <- as.data.frame(lapply(body[keys], num))          # numeric copy, one row per taxon
stopifnot(sum(is.na(as.matrix(w))) == 3L, all(is.na(w[body$species == "Petinomys_setosus",
                                                         c("pl", "pl_pct", "pl_pct_bm")])))

## 3. CLEAN (long: one row per printed value) -----------------------
read_frozen <- function(path) read.csv(path, check.names = FALSE, stringsAsFactors = FALSE,
                                       colClasses = "character", encoding = "UTF-8",
                                       na.strings = character(0))
binomial <- sub("_", " ", body$species, fixed = TRUE)
binomial[binomial == "Callosciurus sp"] <- "Callosciurus sp."

## Per-species outside values, frozen in the lookup table (keyed by Species): the Extinct/Extant
## split (the 13 extinct species named in the Methods, article p. 11; the same split is printed as
## "Status" in Supplementary Table 4, checked in internal_checks/), the taxon notes and the data
## roles (see below).
lk <- read_frozen(lookup_csv)
stopifnot(identical(names(lk), c("Species", "status", "taxon_note", "data_role")),
          !anyDuplicated(lk$Species), all(binomial %in% lk$Species),
          all(lk$status %in% c("Extinct", "Extant")), all(lk$data_role %in% c("primary", "both")))
status <- lk$status[match(binomial, lk$Species)]

## Families as the article groups them (Methods p. 11: ischyromyids; squirrels incl. Cedromus;
## aplodontiids incl. Prosciurus and Mesogaulus), frozen in the families table
fam <- read_frozen(families_csv)
stopifnot(identical(names(fam), c("subfamily_tribe_as_published", "family")),
          !anyDuplicated(fam$subfamily_tribe_as_published))
family_of <- fam$family; names(family_of) <- fam$subfamily_tribe_as_published
stopifnot(all(body$subfamily_tribe %in% names(family_of)))
n_specimens <- lengths(strsplit(body$collection, ";", fixed = TRUE))

## What the Methods (p. 11-13) and the Supplementary Table 4 caption say about single taxa, and
## the data role of each taxon (primary for the three taxa whose endocasts are presented for the
## first time, both for the rest): both are frozen in the lookup table, keyed by Species
taxon_note <- lk$taxon_note[match(binomial, lk$Species)]; names(taxon_note) <- binomial
data_role <- lk$data_role[match(binomial, lk$Species)]

## Row-level issues kept as printed and flagged
row_flag <- rep("", nrow(body))
dup <- body$collection == "USNM 294865"
stopifnot(sum(dup) == 2L)
row_flag[dup] <- paste("collection number USNM 294865 is printed for both Funisciurus pyrropus and",
  "Callosciurus sp. (Supp. Tables 3-5; different scan settings in Table 3): one is probably a slip; kept as printed")

## Per-measure names, units, value types and method texts (Methods pp. 11-12), frozen in the
## measures table, keyed by measure key and kept in the printed column order
measures <- read_frozen(measures_csv)
stopifnot(identical(names(measures), c("key", "measure", "unit", "value_type", "method")),
          identical(measures$key, keys))

long <- do.call(rbind, lapply(seq_len(nrow(measures)), function(m) {
  k <- measures$key[m]
  data.frame(src_row = seq_len(nrow(body)), m = m, key = k,
             measure_as_printed = printed_header[3 + m], measure = measures$measure[m],
             unit = measures$unit[m], value = w[[k]], value_as_printed = body[[k]],
             value_type = measures$value_type[m], method = measures$method[m],
             stringsAsFactors = FALSE)
}))
long <- long[order(long$src_row, long$m), ]
rownames(long) <- NULL
r <- long$src_row
value_flag <- ifelse(long$value_as_printed == "NA",
  "printed NA: Petinomys setosus lacks petrosal lobules (Methods p. 13)", "")
flag <- ifelse(row_flag[r] != "" & value_flag != "", paste(row_flag[r], value_flag, sep = "; "),
               paste0(row_flag[r], value_flag))
note <- unname(taxon_note[binomial[r]])
note[is.na(note)] <- ""

final.dataframe <- data.frame(
  record_id = sprintf("r%04d", seq_len(nrow(long))), row_type = "data",
  species_as_published = body$species[r], Species = binomial[r], status = status[r],
  family = unname(family_of[body$subfamily_tribe[r]]),
  subfamily_tribe_as_published = body$subfamily_tribe[r],
  collection_number_as_published = body$collection[r], n_specimens = n_specimens[r],
  locomotion = body$locomotion[r], measure_as_printed = long$measure_as_printed,
  measure = long$measure, unit = long$unit, value = long$value,
  value_as_printed = long$value_as_printed, value_type = long$value_type, flag = flag,
  taxon_note = note, method = long$method, data_role = data_role[r],
  source_location = "Supplementary Table 5, SI PDF p. 11 (42003_2021_1887_MOESM2_ESM.pdf)",
  stringsAsFactors = FALSE)
stopifnot(nrow(final.dataframe) == 532L)

## 4. CHECKS (printed values are never changed by a check) ----------
ck <- list()
add <- function(id, basis, obs, exp, tol, note = "") ck[[length(ck) + 1]] <<- data.frame(
  check_id = id, basis = basis, observed = round(obs, 6), printed = exp,
  difference = round(obs - exp, 6), tolerance = round(tol, 6),
  status = ifelse(abs(obs - exp) <= tol + 1e-9, "pass", "mismatch"), note = note,
  stringsAsFactors = FALSE)
sp <- body$species

## 4a. printed percentages = component / total x 100 (in-table relations). Tolerance: half a unit
## of the printed last digit (0.005) plus the relative rounding of the two printed inputs.
pct_def <- data.frame(
  key = c("ns_pct", "pl_pct", "pl_pct_bm", "ob_pct", "ob_pct_bm"),
  numer = c("ns", "pl", "pl", "ob", "ob"), denom = c("bs", "bv", "bm", "bv", "bm"),
  scale = c(100, 100 / 1000, 100 / 1000, 100 / 1000, 100 / 1000),
  basis = c("100 x neocortex surface / brain surface vs printed neocortex %",
            "100 x petrosal lobule (mm3) / (1000 x brain volume (cm3)) vs printed petrosal lobule %",
            "100 x petrosal lobule (mm3 / 1000) / body mass (g) vs printed petrosal lobule % body mass",
            "100 x olfactory bulb (mm3) / (1000 x brain volume (cm3)) vs printed olfactory bulb %",
            "100 x olfactory bulb (mm3 / 1000) / body mass (g) vs printed olfactory bulb % body mass"),
  stringsAsFactors = FALSE)
for (j in seq_len(nrow(pct_def))) for (i in seq_len(nrow(w))) {
  x <- w[[pct_def$numer[j]]][i]; den <- w[[pct_def$denom[j]]][i]
  if (is.na(x)) next                       # printed NA (Petinomys setosus petrosal lobules)
  est <- pct_def$scale[j] * x / den
  add(paste(pct_def$key[j], sp[i]), pct_def$basis[j], est, w[[pct_def$key[j]]][i],
      0.005 + est * (0.005 / x + 0.005 / den), "in-table relation; rounding of the printed values")
}

## 4b. PEQ: the printed PEQ follows one power law fitted to the 38 printed rows (row-wise
## internal-consistency check; it would expose a misread PEQ, brain volume or body mass).
## The Methods equation (article p. 12) is compared in internal_checks/.
peq_tol <- 0.005 + w$peq * 0.005 / w$bv
fit <- lm(log10(w$bv / w$peq) ~ log10(w$bm))
pa <- 10^unname(coef(fit)[1]); pb <- unname(coef(fit)[2])
for (i in seq_len(nrow(w)))
  add(paste("peq_powerlaw", sp[i]),
      "brain volume / (a x body mass^b) vs printed PEQ; a, b fitted to the 38 printed rows (internal consistency)",
      w$bv[i] / (pa * w$bm[i]^pb), w$peq[i], peq_tol[i] + 0.001,
      sprintf("fitted Ec = %.4f x BM^%.4f; tolerance = PEQ and brain-volume rounding + 0.001", pa, pb))

table_checks <- do.call(rbind, ck)
if (exists("table_checks") && nrow(table_checks)) {
  bad <- table_checks[table_checks$status != "pass", , drop = FALSE]
  message("table_checks: ", sum(table_checks$status == "pass"), " pass, ",
          sum(table_checks$status == "mismatch"), " mismatch, ",
          sum(table_checks$status == "not_evaluable"), " not evaluable")
  if (nrow(bad)) for (k in seq_len(nrow(bad)))
    warning("Table check ", bad$check_id[k], ": printed ", bad$printed[k], ", observed ",
            signif(bad$observed[k], 6), " (", bad$note[k], ")", call. = FALSE)
}

## 5. WRITE CSV + PUBLIC TSV ----------------------------------
write.csv(final.dataframe, final_csv, row.names = FALSE, na = "", fileEncoding = "UTF-8")
if (!is.na(tsv_dir) && dir.exists(tsv_dir)) {
  filecodes    <- read_excel(file.path(base, "__ReadMe.xlsx"), sheet = "Sheet1")
  item_encoded <- filecodes$`Item encoded`[match(item_name, filecodes$`Item name`)]
  if (length(item_encoded) != 1L || is.na(item_encoded) || !nzchar(item_encoded) ||
      grepl("_$|\\s", item_encoded))
    stop("No usable 'Item encoded' in __ReadMe.xlsx for ", item_name,
         " -- register it first (Bertrand_etal_2021_registry_rows.csv).", call. = FALSE)
  write.table(final.dataframe, file.path(tsv_dir, paste0(item_encoded, ".tsv")),
              sep = "\t", row.names = FALSE, na = "", fileEncoding = "UTF-8")
} else warning("__Public not mounted; TSV not written -- copy later")
cat("Built", item_name, ":", nrow(final.dataframe), "rows x", ncol(final.dataframe), "cols\n")
