## Bertrand_etal_2021_SupplementaryTable4.R -- frozen printed table -> analysis CSV + public TSV
##
## Bertrand, O. C., P\u00fcschel, H. P., Schwab, J. A., Silcox, M. T., & Brusatte, S. L. (2021). The
## impact of locomotion on the brain evolution of squirrels and close relatives. Communications
## Biology, 4, 460. https://doi.org/10.1038/s42003-021-01887-8
##
## SUPPLEMENTARY TABLE 4 (SI PDF "Supplementary Figures, Tables and Code", p. 10; journal file
## 42003_2021_1887_MOESM2_ESM.pdf): "Sample of rodents used for the different analyses with
## associated body mass based on cranial length, status and locomotor behaviour." The caption adds
## that the cranial lengths of AMNH 128706, ROMV 1007 and YPM 14736 gave the body masses of Rapamys
## atramontis, Ischyromys typus and Protosciurus cf. rachelae. One printed row per taxon (38; 42
## specimens): subfamily, species, specimen numbers, status (Extinct/Extant), body mass (g),
## locomotion and the numbers of the SI references for the locomotion category (SI p. 13).
##
## SNAPSHOT SOURCE (4 Dec 2026): the text layer of the SI PDF as returned by a web fetch (no PDF
## viewer was available). The text layer drops the spaces at column and font boundaries
## ("ParamyinaeParamys copei", "Scansorial2", "Protosciuruscf.rachelae"); the snapshot restores the
## cell boundaries and writes "Protosciurus cf. rachelae" (spelled with spaces in Supp. Table 3).
## Specimen numbers are kept as printed, including "AMNH F: AM 144638" (Supp. Table 5 prints
## "AMNH F:AM 144638") and "AMNH114522". Read as text and never edited here.
## The SI PDF is not yet in this folder: download it (URL in the registry row) next to this script.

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
item_name <- tools::file_path_sans_ext(basename(.sp))   # "Bertrand_etal_2021_SupplementaryTable4"
base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})
snapshot_csv <- file.path(folder, paste0(item_name, "_snapshot.csv"))
final_csv    <- file.path(folder, paste0(item_name, ".csv"))
checks_csv   <- file.path(folder, "reference_tables", paste0(item_name, "_checks.csv"))
t5_snapshot  <- file.path(folder, "Bertrand_etal_2021_SupplementaryTable5_snapshot.csv")
tsv_dir      <- if (!is.na(base)) file.path(base, "__Public", "comparative-data") else NA
invisible(Sys.setlocale("LC_CTYPE", "en_US.UTF-8"))
if (!file.exists(snapshot_csv)) stop("Frozen manual snapshot missing: re-transcribe Supplementary ",
  "Table 4 (p. 10 of 42003_2021_1887_MOESM2_ESM.pdf, the Supplementary Information PDF).", call. = FALSE)

## 1. PACKAGES ------------------------------------------------------
library(readxl)

## 2. LOAD ----------------------------------------------------------
snap <- read.csv(snapshot_csv, header = FALSE, check.names = FALSE, stringsAsFactors = FALSE,
                 colClasses = "character", encoding = "UTF-8", na.strings = character(0))
printed_header <- c("Subfamily", "Species", "Specimens", "Status", "Body mass (g)", "Locomotion",
                    "References (locomotion)")
stopifnot(ncol(snap) == 7L, nrow(snap) == 39L,
          identical(unname(unlist(snap[1, ])), printed_header))
body <- snap[-1, ]
names(body) <- c("subfamily", "species", "specimens", "status", "bm", "locomotion", "refs")
rownames(body) <- NULL
stopifnot(!anyDuplicated(body$species), all(body$status %in% c("Extinct", "Extant")),
          all(body$locomotion %in% c("Arboreal", "Fossorial", "Glider", "Scansorial", "Terrestrial")),
          grepl("^[0-9]+[.][0-9]{2}$", body$bm), grepl("^[0-9]+(, [0-9]+)*$", body$refs))

## 3. CLEAN (one row per printed row) -------------------------------
binomial <- sub("Protosciurus cf. rachelae", "Protosciurus rachelae", body$species, fixed = TRUE)
family_of <- c(Paramyinae = "Ischyromyidae", Reithroparamyinae = "Ischyromyidae",
  Ischyromyinae = "Ischyromyidae", Cedromurinae = "Sciuridae", "Sciurinae (Sciurini)" = "Sciuridae",
  "Sciurinae (Pteromyini)" = "Sciuridae", Xerinae = "Sciuridae", Callosciurinae = "Sciuridae",
  Ratufinae = "Sciuridae", Aplodontinae = "Aplodontiidae", Mylagaulinae = "Aplodontiidae",
  Prosciurinae = "Aplodontiidae")
stopifnot(all(body$subfamily %in% names(family_of)))
specimen_list <- lapply(strsplit(body$specimens, ";", fixed = TRUE), trimws)
n_specimens   <- lengths(specimen_list)

## Specimen whose cranial length gave the body mass: the only specimen, or the one named in the
## caption for the three averaged taxa
bm_specimen <- vapply(specimen_list, function(x) x[1], character(1))
caption_bm  <- c("Rapamys atramontis" = "AMNH 128706", "Ischyromys typus" = "ROMV 1007",
                 "Protosciurus rachelae" = "YPM 14736")
bm_specimen[match(names(caption_bm), binomial)] <- caption_bm
bm_method <- ifelse(binomial == "Paramys copei",
  "cheek-tooth area equation (Bertrand et al. 2016, article ref. 85; Methods p. 11)",
  "cranial length equation (Bertrand et al. 2016, article ref. 85; Methods p. 11)")

## SI reference list (SI p. 13): numbers printed in the References (locomotion) column
si_refs <- c("2" = "Rose & Chinnery 2004", "3" = "Wood 1962", "4" = "Dunn & Rasmussen 2007",
  "5" = "Bhagat et al. 2020", "6" = "Scott et al. 1937", "7" = "Korth & Samuels 2015",
  "8" = "Reid 2006", "9" = "Emmons & Feer 1990", "10" = "Eisenberg 1989", "11" = "Nitikman 1985",
  "12" = "Kingdon 1974", "13" = "Thorington et al. 2012", "14" = "Nowak 1999",
  "15" = "Francis 2019", "16" = "Smith & Xie 2013", "17" = "Hopkins 2007")
ref_numbers <- strsplit(body$refs, ", ", fixed = TRUE)
stopifnot(all(unlist(ref_numbers) %in% names(si_refs)))
loc_refs <- vapply(ref_numbers, function(x) paste(si_refs[x], collapse = "; "), character(1))

flag <- rep("", nrow(body))
dup <- body$specimens == "USNM 294865"
stopifnot(sum(dup) == 2L)
flag[dup] <- paste("specimen number USNM 294865 is printed for both Funisciurus pyrropus and",
  "Callosciurus sp. (Supp. Tables 3-5; different scan settings in Table 3): one is probably a slip; kept as printed")
cf <- body$species == "Protosciurus cf. rachelae"
flag[cf] <- paste("text layer reads 'Protosciuruscf.rachelae' (spaces lost at the font change);",
  "transcribed 'Protosciurus cf. rachelae' as in Supp. Table 3; Supp. Table 5 prints 'Protosciurus_rachelae'")

final.dataframe <- data.frame(
  record_id = sprintf("r%04d", seq_len(nrow(body))), row_type = "data",
  species_as_published = body$species, Species = binomial, status = body$status,
  family = unname(family_of[body$subfamily]), subfamily_as_published = body$subfamily,
  specimens_as_published = body$specimens, n_specimens = n_specimens,
  body_mass_specimen = bm_specimen, body_mass_g = as.numeric(body$bm),
  body_mass_as_printed = body$bm, body_mass_method = bm_method, locomotion = body$locomotion,
  locomotion_reference_numbers_as_printed = body$refs, locomotion_references = loc_refs,
  flag = flag,
  method = paste("body mass estimated from cranial measurements of the specimen; locomotor category",
                 "from postcranial and semicircular-canal evidence (fossils) or the cited natural-history",
                 "sources (extant); terrestrial = semi-fossorial of Samuels & Van Valkenburgh (Methods p. 11)"),
  measure = "sample composition, status, estimated body mass and locomotor category",
  data_role = "both",
  source_location = "Supplementary Table 4, SI PDF p. 10 (42003_2021_1887_MOESM2_ESM.pdf)",
  stringsAsFactors = FALSE)

## 4. CHECKS (printed values are never changed by a check) ----------
ck <- list()
add <- function(id, basis, obs, exp, tol, note = "") ck[[length(ck) + 1]] <<- data.frame(
  check_id = id, basis = basis, observed = round(obs, 6), expected = exp,
  difference = round(obs - exp, 6), tolerance = tol,
  status = ifelse(abs(obs - exp) <= tol + 1e-9, "pass", "mismatch"), note = note,
  stringsAsFactors = FALSE)
add("n taxa", "printed rows vs 38 species (Abstract; Methods p. 11)", nrow(body), 38, 0)
add("n extinct", "Status 'Extinct' vs 13 extinct species (Methods p. 11)", sum(body$status == "Extinct"), 13, 0)
add("n extant", "Status 'Extant' vs 25 extant species (Methods p. 11)", sum(body$status == "Extant"), 25, 0)
extinct_methods <- c("Paramys copei", "Paramys delicatus", "Pseudotomus horribilis",
  "Pseudotomus oweni", "Pseudotomus petersoni", "Pseudotomus hians", "Reithroparamys delicatissimus",
  "Rapamys atramontis", "Ischyromys typus", "Cedromus wilsoni", "Protosciurus rachelae",
  "Mesogaulus paniensis", "Prosciurus relictus")
add("status vs Methods", "rows whose Status matches the 13 extinct species named in the Methods (p. 11)",
    sum((body$status == "Extinct") == (binomial %in% extinct_methods)), 38, 0)
add("n specimens", "specimen numbers listed vs 42 virtual endocasts (Methods p. 11)", sum(n_specimens), 42, 0)
add("n ischyromyid specimens", "specimens in Ischyromyidae vs 12 endocasts of ischyromyids (Methods p. 11)",
    sum(n_specimens[family_of[body$subfamily] == "Ischyromyidae"]), 12, 0)
for (s in names(caption_bm)) {
  add(paste("N", s), "specimens listed vs N printed in the Methods (p. 11: Rapamys N = 2, Ischyromys N = 3, Protosciurus N = 2)",
      n_specimens[binomial == s], c("Rapamys atramontis" = 2, "Ischyromys typus" = 3, "Protosciurus rachelae" = 2)[[s]], 0)
  add(paste("caption body-mass specimen", s), "caption's body-mass specimen is listed first in the row (1 = yes)",
      as.numeric(specimen_list[[which(binomial == s)]][1] == caption_bm[[s]]), 1, 0)
}
squirrel_extant <- family_of[body$subfamily] == "Sciuridae" & body$status == "Extant"
squirrel_modes  <- c(Glider = 7, Arboreal = 7, Scansorial = 4, Terrestrial = 6)
for (mode_ in names(squirrel_modes))
  add(paste("extant squirrels", mode_),
      "extant squirrels per locomotor mode vs Methods p. 11 (7 gliding, 7 arboreal, 4 scansorial, 6 terrestrial)",
      sum(squirrel_extant & body$locomotion == mode_), squirrel_modes[[mode_]], 0)
add("Aplodontia rufa fossorial", "Aplodontia rufa classified fossorial (Methods p. 11)",
    as.numeric(body$locomotion[binomial == "Aplodontia rufa"] == "Fossorial"), 1, 0)
fossil_mode <- c(Paramys = "Scansorial", Reithroparamys = "Scansorial", Rapamys = "Scansorial",
                 Pseudotomus = "Fossorial", Ischyromys = "Fossorial", Mesogaulus = "Fossorial",
                 Cedromus = "Arboreal", Protosciurus = "Arboreal", Prosciurus = "Arboreal")
genus <- sub(" .*", "", binomial)
add("fossil locomotion", "extinct taxa whose locomotion matches the Methods genus categories (p. 11)",
    sum(body$status == "Extinct" & body$locomotion == fossil_mode[genus], na.rm = TRUE), 13, 0)
add("reference numbers", "reference numbers found in the SI reference list (refs 2-17, SI p. 13)",
    sum(unlist(ref_numbers) %in% names(si_refs)), length(unlist(ref_numbers)), 0)

## Cross-table: Supplementary Table 5 prints the same taxa, body masses, locomotion and specimens
if (file.exists(t5_snapshot)) {
  t5 <- read.csv(t5_snapshot, header = TRUE, check.names = FALSE, stringsAsFactors = FALSE,
                 colClasses = "character", encoding = "UTF-8", na.strings = character(0))
  t5_bin <- sub("_", " ", t5$Species, fixed = TRUE)
  t5_bin[t5_bin == "Callosciurus sp"] <- "Callosciurus sp."
  i5 <- match(binomial, t5_bin)
  add("t5 taxa", "taxa also in Supplementary Table 5, same order (1 = yes)",
      as.numeric(identical(i5, seq_len(nrow(body)))), 1, 0)
  add("t5 body mass", "rows whose body mass equals Supplementary Table 5 (as printed)",
      sum(t5[["Body mass (g)"]][i5] == body$bm, na.rm = TRUE), 38, 0)
  add("t5 locomotion", "rows whose locomotion equals Supplementary Table 5",
      sum(t5$Locomotion[i5] == body$locomotion, na.rm = TRUE), 38, 0)
  nospace <- function(x) gsub(" ", "", x, fixed = TRUE)
  add("t5 specimens", "rows whose specimen numbers equal Supplementary Table 5 (spaces ignored)",
      sum(nospace(t5[["Collection number"]][i5]) == nospace(body$specimens), na.rm = TRUE), 38, 0,
      "Ischyromys typus prints 'AMNH F: AM 144638' here and 'AMNH F:AM 144638' in Table 5")
} else warning("Supplementary Table 5 snapshot not found: cross-table checks skipped")

checks <- do.call(rbind, ck)
if (any(checks$status != "pass")) warning(sum(checks$status != "pass"),
  " check(s) mismatch; printed values kept (see ", basename(checks_csv), ").", call. = FALSE)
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
         " -- register it first (Bertrand_etal_2021_registry_rows.csv).", call. = FALSE)
  write.table(final.dataframe, file.path(tsv_dir, paste0(item_encoded, ".tsv")),
              sep = "\t", row.names = FALSE, na = "", fileEncoding = "UTF-8")
} else warning("__Public not mounted; TSV not written -- copy later")
cat("Built", item_name, ":", nrow(final.dataframe), "rows x", ncol(final.dataframe), "cols\n")
