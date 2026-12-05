## Bertrand_etal_2021_SupplementaryTable4_internal_check.R -- the paper checked against itself (build HOWTO sec. 7b)
##
## Compares Supplementary Table 4 (SI PDF p. 10; the item's frozen snapshot
## Bertrand_etal_2021_SupplementaryTable4_snapshot.csv, which holds the printed header and 38 rows, not the caption)
## with the rest of the paper:
##   - the sibling snapshot Bertrand_etal_2021_SupplementaryTable5_snapshot.csv (Supplementary Table 5, SI p. 11):
##     same taxa in the same order, same body masses, locomotion and specimen numbers;
##   - values printed elsewhere, typed below with their locus (constants, not data): the Abstract (p. 1) and the
##     Methods "Dataset" section (article p. 11): 38 species, 13 extinct and 25 extant, the 13 extinct species, 42
##     endocasts, 12 of ischyromyids, N per averaged taxon, extant squirrels per locomotor mode, Aplodontia
##     fossorial, the locomotor category of each fossil genus; the Supplementary Table 4 caption (SI p. 10): the
##     specimen whose cranial length gave the body mass of the three averaged taxa; the SI reference list
##     ("References for supplementary figures and tables", SI p. 13): reference numbers 2-17.
## Only reads; never writes a snapshot, CSV or TSV; never changes a value. Writes
## internal_checks/Bertrand_etal_2021_SupplementaryTable4_internal_check.csv (one row per check).
##
## Outputs of 2026-12-05 were written by a Python mirror of this script (R run 2026-12-05: outputs byte-identical).

.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and Source (save first).", call. = FALSE)
})
check_dir <- dirname(.sp)
folder    <- dirname(check_dir)                                          # the paper folder
item_name <- sub("_internal_check$", "", tools::file_path_sans_ext(basename(.sp)))

## ---- 1. Supplementary Table 4 (the item's frozen snapshot), parsed as in Bertrand_etal_2021_SupplementaryTable4.R ----
snap <- read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), header = FALSE, check.names = FALSE,
                 stringsAsFactors = FALSE, colClasses = "character", encoding = "UTF-8", na.strings = character(0))
printed_header <- c("Subfamily", "Species", "Specimens", "Status", "Body mass (g)", "Locomotion",
                    "References (locomotion)")
stopifnot(ncol(snap) == 7L, nrow(snap) == 39L,
          identical(unname(unlist(snap[1, ])), printed_header))
body <- snap[-1, ]
names(body) <- c("subfamily", "species", "specimens", "status", "bm", "locomotion", "refs")
rownames(body) <- NULL
binomial <- sub("Protosciurus cf. rachelae", "Protosciurus rachelae", body$species, fixed = TRUE)
family_of <- c(Paramyinae = "Ischyromyidae", Reithroparamyinae = "Ischyromyidae",
  Ischyromyinae = "Ischyromyidae", Cedromurinae = "Sciuridae", "Sciurinae (Sciurini)" = "Sciuridae",
  "Sciurinae (Pteromyini)" = "Sciuridae", Xerinae = "Sciuridae", Callosciurinae = "Sciuridae",
  Ratufinae = "Sciuridae", Aplodontinae = "Aplodontiidae", Mylagaulinae = "Aplodontiidae",
  Prosciurinae = "Aplodontiidae")
stopifnot(all(body$subfamily %in% names(family_of)))
specimen_list <- lapply(strsplit(body$specimens, ";", fixed = TRUE), trimws)
n_specimens   <- lengths(specimen_list)
ref_numbers   <- strsplit(body$refs, ", ", fixed = TRUE)

## ---- 2. Values printed elsewhere in the paper (typed here; constants, not data) ----
## Abstract (p. 1): "virtual endocasts from 38 extinct and extant rodent species"; Methods, "Dataset" (article
## p. 11): "a dataset of 42 virtual cranial endocasts ... from 38 species of rodents: 25 extant species and 13 extinct";
## "These include 12 endocasts of well-preserved crania of ischyromyids"; "Rapamys atramontis (N = 2)", "Ischyromys
## typus (N = 3)", Protosciurus rachelae two endocasts; the 13 fossil species named there; "a total of 7 gliding,
## 7 arboreal, 4 scansorial, and 6 terrestrial species for squirrels; Aplodontia rufa was classified as fossorial";
## fossil genera "scansorial (Paramys, Reithroparamys, and Rapamys), fossorial (Pseudotomus, Ischyromys, and
## Mesogaulus) and arboreal (Cedromus, Protosciurus, and Prosciurus)".
methods_n_taxa    <- 38
methods_n_extinct <- 13
methods_n_extant  <- 25
extinct_methods <- c("Paramys copei", "Paramys delicatus", "Pseudotomus horribilis",
  "Pseudotomus oweni", "Pseudotomus petersoni", "Pseudotomus hians", "Reithroparamys delicatissimus",
  "Rapamys atramontis", "Ischyromys typus", "Cedromus wilsoni", "Protosciurus rachelae",
  "Mesogaulus paniensis", "Prosciurus relictus")
methods_n_endocasts   <- 42
methods_n_ischyromyid <- 12
methods_N <- c("Rapamys atramontis" = 2, "Ischyromys typus" = 3, "Protosciurus rachelae" = 2)
squirrel_modes <- c(Glider = 7, Arboreal = 7, Scansorial = 4, Terrestrial = 6)
fossil_mode <- c(Paramys = "Scansorial", Reithroparamys = "Scansorial", Rapamys = "Scansorial",
                 Pseudotomus = "Fossorial", Ischyromys = "Fossorial", Mesogaulus = "Fossorial",
                 Cedromus = "Arboreal", Protosciurus = "Arboreal", Prosciurus = "Arboreal")
## Supplementary Table 4 caption (SI p. 10): "The cranial length of AMNH 128706, ROMV 1007, YPM 14736 were used to
## determine the body mass of Rapamys atramontis, Ischyromys typus, and Protosciurus cf. rachelae respectively."
caption_bm <- c("Rapamys atramontis" = "AMNH 128706", "Ischyromys typus" = "ROMV 1007",
                "Protosciurus rachelae" = "YPM 14736")
## SI reference list, "References for supplementary figures and tables" (SI p. 13): numbers 2-17
si_refs <- c("2" = "Rose & Chinnery 2004", "3" = "Wood 1962", "4" = "Dunn & Rasmussen 2007",
  "5" = "Bhagat et al. 2020", "6" = "Scott et al. 1937", "7" = "Korth & Samuels 2015",
  "8" = "Reid 2006", "9" = "Emmons & Feer 1990", "10" = "Eisenberg 1989", "11" = "Nitikman 1985",
  "12" = "Kingdon 1974", "13" = "Thorington et al. 2012", "14" = "Nowak 1999",
  "15" = "Francis 2019", "16" = "Smith & Xie 2013", "17" = "Hopkins 2007")

## ---- 3. Checks ----
tc <- list()
add_check <- function(check_id, basis, observed, printed, tolerance, note = "")
  tc[[length(tc) + 1L]] <<- data.frame(check_id = check_id, basis = basis, observed = round(observed, 6),
    printed = printed, difference = round(observed - printed, 6), tolerance = tolerance,
    status = ifelse(abs(observed - printed) <= tolerance + 1e-9, "pass", "mismatch"), note = note,
    stringsAsFactors = FALSE)
add_check("n taxa", "printed rows vs 38 species (Abstract; Methods p. 11)", nrow(body), methods_n_taxa, 0)
add_check("n extinct", "Status 'Extinct' vs 13 extinct species (Methods p. 11)", sum(body$status == "Extinct"),
          methods_n_extinct, 0)
add_check("n extant", "Status 'Extant' vs 25 extant species (Methods p. 11)", sum(body$status == "Extant"),
          methods_n_extant, 0)
add_check("status vs Methods", "rows whose Status matches the 13 extinct species named in the Methods (p. 11)",
          sum((body$status == "Extinct") == (binomial %in% extinct_methods)), methods_n_taxa, 0)
add_check("n specimens", "specimen numbers listed vs 42 virtual endocasts (Methods p. 11)", sum(n_specimens),
          methods_n_endocasts, 0)
add_check("n ischyromyid specimens", "specimens in Ischyromyidae vs 12 endocasts of ischyromyids (Methods p. 11)",
          sum(n_specimens[family_of[body$subfamily] == "Ischyromyidae"]), methods_n_ischyromyid, 0)
for (s in names(caption_bm)) {
  add_check(paste("N", s), "specimens listed vs N printed in the Methods (p. 11: Rapamys N = 2, Ischyromys N = 3, Protosciurus N = 2)",
            n_specimens[binomial == s], methods_N[[s]], 0)
  add_check(paste("caption body-mass specimen", s), "caption's body-mass specimen is listed first in the row (1 = yes)",
            as.numeric(specimen_list[[which(binomial == s)]][1] == caption_bm[[s]]), 1, 0)
}
squirrel_extant <- family_of[body$subfamily] == "Sciuridae" & body$status == "Extant"
for (mode_ in names(squirrel_modes))
  add_check(paste("extant squirrels", mode_),
            "extant squirrels per locomotor mode vs Methods p. 11 (7 gliding, 7 arboreal, 4 scansorial, 6 terrestrial)",
            sum(squirrel_extant & body$locomotion == mode_), squirrel_modes[[mode_]], 0)
add_check("Aplodontia rufa fossorial", "Aplodontia rufa classified fossorial (Methods p. 11)",
          as.numeric(body$locomotion[binomial == "Aplodontia rufa"] == "Fossorial"), 1, 0)
genus <- sub(" .*", "", binomial)
add_check("fossil locomotion", "extinct taxa whose locomotion matches the Methods genus categories (p. 11)",
          sum(body$status == "Extinct" & body$locomotion == fossil_mode[genus], na.rm = TRUE), methods_n_extinct, 0)
add_check("reference numbers", "reference numbers found in the SI reference list (refs 2-17, SI p. 13)",
          sum(unlist(ref_numbers) %in% names(si_refs)), length(unlist(ref_numbers)), 0)

## Cross-table: Supplementary Table 5 prints the same taxa, body masses, locomotion and specimens
t5_snapshot <- file.path(folder, "Bertrand_etal_2021_SupplementaryTable5_snapshot.csv")
if (file.exists(t5_snapshot)) {
  t5 <- read.csv(t5_snapshot, header = TRUE, check.names = FALSE, stringsAsFactors = FALSE,
                 colClasses = "character", encoding = "UTF-8", na.strings = character(0))
  t5_bin <- sub("_", " ", t5$Species, fixed = TRUE)
  t5_bin[t5_bin == "Callosciurus sp"] <- "Callosciurus sp."
  i5 <- match(binomial, t5_bin)
  add_check("t5 taxa", "taxa also in Supplementary Table 5, same order (1 = yes)",
            as.numeric(identical(i5, seq_len(nrow(body)))), 1, 0)
  add_check("t5 body mass", "rows whose body mass equals Supplementary Table 5 (as printed)",
            sum(t5[["Body mass (g)"]][i5] == body$bm, na.rm = TRUE), methods_n_taxa, 0)
  add_check("t5 locomotion", "rows whose locomotion equals Supplementary Table 5",
            sum(t5$Locomotion[i5] == body$locomotion, na.rm = TRUE), methods_n_taxa, 0)
  nospace <- function(x) gsub(" ", "", x, fixed = TRUE)
  add_check("t5 specimens", "rows whose specimen numbers equal Supplementary Table 5 (spaces ignored)",
            sum(nospace(t5[["Collection number"]][i5]) == nospace(body$specimens), na.rm = TRUE), methods_n_taxa, 0,
            "Ischyromys typus prints 'AMNH F: AM 144638' here and 'AMNH F:AM 144638' in Table 5")
} else warning("Supplementary Table 5 snapshot not found: cross-table checks skipped")

internal_check <- do.call(rbind, tc)
write.csv(internal_check, file.path(check_dir, paste0(item_name, "_internal_check.csv")), row.names = FALSE, na = "",
          fileEncoding = "UTF-8")
if (any(internal_check$status == "mismatch"))
  warning(sum(internal_check$status == "mismatch"), " internal check(s) did not pass -- values kept as printed", call. = FALSE)
message(item_name, " internal check: ", paste(names(table(internal_check$status)), table(internal_check$status),
                                              sep = " = ", collapse = ", "))
