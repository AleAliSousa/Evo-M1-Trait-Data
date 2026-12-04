## Gatome_etal_2010_c_Table1.R -- frozen printed table -> analysis CSV + public TSV
##
## Gatome, C. W., Mwangi, D. K., Lipp, H.-P., & Amrein, I. (2010). Hippocampal neurogenesis and
## cortical cellular plasticity in Wahlberg's epauletted fruit bat: A qualitative and quantitative
## study. Brain, Behavior and Evolution, 76(2), 116-127. https://doi.org/10.1159/000320210
## (sequence letter _c: folder created by the owner 3 Dec 2026)
##
## TABLE 1 (printed p. 118, PDF p. 3): "Animal and section characteristics" of the 17 wild-caught
## Epomophorus wahlbergi (young vs adult by epiphyseal closure, body weight, forearm length and
## sexual maturity; Methods p. 117). Superscript 1 = brains used for PCNA, BrdU, DCX, PSA-NCAM and
## for granule-cell / pyknotic-cell estimates; superscript 2 = PCNA and BrdU only.
## Snapshot transcribed 2026-12-03 from the PDF in this folder (text layer, checked against the
## rendered page); printed layout and footnotes kept. Read as text and never edited here.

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
item_name <- tools::file_path_sans_ext(basename(.sp))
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
if (!file.exists(snapshot_csv)) stop("Frozen manual snapshot missing: re-transcribe from the PDF in this folder.", call. = FALSE)

## 1. PACKAGES ------------------------------------------------------
library(readxl)

## 2. LOAD ----------------------------------------------------------
snap <- read.csv(snapshot_csv, check.names = FALSE, stringsAsFactors = FALSE,
                 colClasses = "character", encoding = "UTF-8")
stopifnot(identical(names(snap), c("Age group", "Gender n", "Mean body weight, g (SD)",
            "Mean brain weight, g (SD)", "Cryosections mean (range)", "Plastic sections mean (range)")),
          nrow(snap) == 6L, identical(snap$`Age group`[1:4], c("Young\u00b9", "Young\u00b2", "Adult\u00b9", "Adult\u00b2")))
d <- snap[1:4, ]
first_num <- function(x) as.numeric(sub("^\\s*([0-9.]+).*$", "\\1", x))
paren_num <- function(x) ifelse(grepl("\\(", x), as.numeric(sub("^.*\\(([0-9.]+)\\).*$", "\\1", x)), NA_real_)
count_sex <- function(x, s) { m <- regmatches(x, regexpr(paste0("[0-9]+ ", s), x)); if (length(m)) as.integer(sub(" .*", "", m)) else 0L }

## 3. CLEAN (one row per printed group) ----------------------------------
final.dataframe <- data.frame(
  group_as_published = d$`Age group`,
  age_group = ifelse(startsWith(d$`Age group`, "Young"), "young", "adult"),
  analysis_set = ifelse(endsWith(d$`Age group`, "\u00b9"), "PCNA, BrdU, DCX, PSA-NCAM + GMA granule/pyknotic estimates", "PCNA and BrdU only"),
  species_as_published = "Wahlberg's epauletted fruit bat", Species = "Epomophorus wahlbergi",
  n_male = vapply(d$`Gender n`, count_sex, integer(1), s = "M", USE.NAMES = FALSE),
  n_female = vapply(d$`Gender n`, count_sex, integer(1), s = "F", USE.NAMES = FALSE),
  sex_n_as_printed = d$`Gender n`,
  body_mass_mean_g = first_num(d$`Mean body weight, g (SD)`), body_mass_sd_g = paren_num(d$`Mean body weight, g (SD)`),
  brain_mass_mean_g = first_num(d$`Mean brain weight, g (SD)`), brain_mass_sd_g = paren_num(d$`Mean brain weight, g (SD)`),
  cryosections_as_printed = d$`Cryosections mean (range)`, plastic_sections_as_printed = d$`Plastic sections mean (range)`,
  data_role = "primary", source_location = "Table 1, printed p. 118", stringsAsFactors = FALSE)
final.dataframe$n_animals <- final.dataframe$n_male + final.dataframe$n_female
final.dataframe <- cbind(record_id = sprintf("r%04d", seq_len(nrow(final.dataframe))),
                         row_type = "data", final.dataframe, stringsAsFactors = FALSE)

## 4. CHECKS ----------------------------------------------------------
ck <- list()
add <- function(id, basis, obs, exp, tol) ck[[length(ck) + 1]] <<- data.frame(
  check_id = id, basis = basis, observed = obs, expected = exp, difference = round(obs - exp, 6),
  tolerance = tol, status = ifelse(abs(obs - exp) <= tol + 1e-9, "pass", "mismatch"), stringsAsFactors = FALSE)
add("n_total", "sum of group n vs 17 animals (Methods)", sum(final.dataframe$n_animals), 17, 0)
add("n_young", "young n vs PCNA young n in Table 2", sum(final.dataframe$n_animals[final.dataframe$age_group == "young"]), 8, 0)
add("n_adult", "adult n vs PCNA adult n in Table 2", sum(final.dataframe$n_animals[final.dataframe$age_group == "adult"]), 9, 0)
add("n_set1_young", "Young1 n vs Table 2 DCX/GC n (7)", final.dataframe$n_animals[1], 7, 0)
add("n_set1_adult", "Adult1 n vs Table 2 DCX/GC n (7)", final.dataframe$n_animals[3], 7, 0)
checks <- do.call(rbind, ck)
if (any(checks$status != "pass")) warning(sum(checks$status != "pass"), " checks mismatch; printed values kept.")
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
