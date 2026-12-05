## West_Slomianka_1998_Table1.R -- frozen printed table -> analysis CSV + public TSV
##
## West, M. J., & Slomianka, L. (1998). Total number of neurons in the layers of the human
## entorhinal cortex. Hippocampus, 8(1), 69-82.
## https://doi.org/10.1002/(SICI)1098-1063(1998)8:1<69::AID-HIPO7>3.0.CO;2-2
##
## TABLE 1 (printed p. 70, PDF p. 2): "Subjects Used in Study" -- age, sex, brain weight, body
## weight, height and cause of death of the five male donors whose left entorhinal cortex was
## counted (Methods: brains immersion-fixed in 4% formalin for 6-36 months; Danish material).
## SOURCE: the Wiley PDF in this folder ('West-1998-Total number of neurons in the layer.pdf',
## added by the owner 4 Dec 2026). The snapshot was transcribed from its text layer; the wrapped
## column headings are joined into one header row. Read as text; never edited here.
## These five donors are NOT those of West & Gundersen (1990) Table 1 (ages 47-85 there).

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
item_name <- tools::file_path_sans_ext(basename(.sp))   # "West_Slomianka_1998_Table1"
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
if (!file.exists(snapshot_csv)) stop("Frozen manual snapshot missing: re-transcribe Table 1 from ",
  "the PDF in this folder (printed p. 70).", call. = FALSE)

## 1. PACKAGES ------------------------------------------------------
library(readxl)

## 2. LOAD ----------------------------------------------------------
snap <- read.csv(snapshot_csv, check.names = FALSE, stringsAsFactors = FALSE,
                 colClasses = "character", encoding = "UTF-8")
stopifnot(identical(names(snap), c("Subject", "Age", "Sex", "Brain weight (g)",
                                   "Body weight (kg)", "Height (cm)", "Cause of death")),
          nrow(snap) == 5L, identical(snap$Subject, as.character(1:5)))

## 3. CLEAN (one row per donor) ------------------------------------
final.dataframe <- data.frame(
  record_id = sprintf("r%04d", seq_len(nrow(snap))), row_type = "data",
  species_as_published = "human", Species = "Homo sapiens",
  subject_as_published = snap$Subject,
  age_years = as.numeric(snap$Age), sex = ifelse(snap$Sex == "M", "male", snap$Sex),
  brain_weight_g = as.numeric(snap[["Brain weight (g)"]]),
  body_weight_kg = as.numeric(snap[["Body weight (kg)"]]),
  height_cm = as.numeric(snap[["Height (cm)"]]),
  cause_of_death = snap[["Cause of death"]],
  sex_as_printed = snap$Sex,
  hemisphere_counted = "left (Methods)",
  fixation = "immersion, 4% phosphate-buffered formalin, 6-36 months (Methods)",
  measure = "donor age, brain weight, body weight, height",
  data_role = "primary", source_location = "Table 1, printed p. 70",
  stringsAsFactors = FALSE)
stopifnot(!anyNA(final.dataframe[, c("age_years", "brain_weight_g", "body_weight_kg", "height_cm")]))

## 4. CHECKS (Methods text; nothing in the table is derived) --------
ck <- list()
add <- function(id, basis, obs, exp, tol) ck[[length(ck) + 1]] <<- data.frame(
  check_id = id, basis = basis, observed = obs, expected = exp, difference = round(obs - exp, 6),
  tolerance = tol, status = ifelse(abs(obs - exp) <= tol + 1e-9, "pass", "mismatch"),
  stringsAsFactors = FALSE)
add("n donors", "Methods: brains of five males", nrow(final.dataframe), 5, 0)
add("n male", "Methods: all five are males", sum(final.dataframe$sex == "male"), 5, 0)
add("age min", "Methods: ages ranging from 19 years", min(final.dataframe$age_years), 19, 0)
add("age max", "Methods: ages ranging to 58 years", max(final.dataframe$age_years), 58, 0)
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
         " -- register it first (West_Slomianka_1998_registry_rows.csv).", call. = FALSE)
  write.table(final.dataframe, file.path(tsv_dir, paste0(item_encoded, ".tsv")),
              sep = "\t", row.names = FALSE, na = "", fileEncoding = "UTF-8")
} else warning("__Public not mounted; TSV not written -- copy later")
cat("Built", item_name, ":", nrow(final.dataframe), "rows x", ncol(final.dataframe), "cols\n")
