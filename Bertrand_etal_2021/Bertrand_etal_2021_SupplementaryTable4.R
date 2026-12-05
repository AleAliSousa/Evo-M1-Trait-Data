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
