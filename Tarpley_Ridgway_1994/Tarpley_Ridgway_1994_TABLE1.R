#!/usr/bin/env Rscript
# ============================================================================
# Tarpley_Ridgway_1994_TABLE1.R -- item reader for Tarpley_Ridgway_1994_TABLE1
#
# Reads ONLY the frozen snapshot (Tarpley_Ridgway_1994_TABLE1_snapshot.csv,
# produced by Tarpley_Ridgway_1994_TABLE1_snapshot.R) and writes the
# analysis CSV + the public TSV. No table value is typed in this script.
#
# Table 1 (journal pp. 159-160): body length (cm), body mass (kg), brain
# mass (g), corpus callosum midsagittal area (mm2) and the CCA/BM ratio
# (mm2/g) for 57 individual delphinids of 13 species. Long format: one
# row per specimen x measure. Printed "-" cells (body length/mass not
# recorded) emit no rows. Body masses carrying the printed footnote
# marker b are the paper's estimated body masses (footnote b) and are
# flagged in the row note. data_role = primary throughout (the authors'
# own specimens and measurements).
#
# Table checks (in memory only, never written to a file): the printed
# CCA/BM ratio is recomputed from the table's own CC area and brain mass
# for all 57 specimens and compared with the printed ratio (tolerance
# 0.0006, i.e. the printed 3-decimal rounding plus a small allowance for
# the paper's own rounding of the inputs). Values are never changed to
# make a check pass.
# ============================================================================

.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  ## sourced by the dataset builder (sys.source): locate via the calling frame
  fr <- sys.frames()
  for (k in rev(seq_along(fr))) {
    of <- tryCatch(fr[[k]]$ofile, error = function(e) NULL)
    if (is.character(of) && length(of) == 1L && file.exists(of)) return(normalizePath(of))
  }
  stop("Run with Rscript file.R, or open in RStudio and click Source (save first).", call. = FALSE)
})
folder <- paper_dir <- dirname(.sp)
item_name <- table_name <- tools::file_path_sans_ext(basename(.sp))
base <- dataset_root <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})
setwd(folder)

snapshot_csv   <- file.path(paper_dir, paste0(table_name, "_snapshot.csv"))
final_csv      <- file.path(paper_dir, paste0(table_name, ".csv"))
readme_xlsx    <- file.path(dataset_root, "__ReadMe.xlsx")
public_tsv_dir <- file.path(dataset_root, "__Public", "comparative-data")

## ---- 1. read the frozen snapshot -------------------------------------------
snap <- utils::read.csv(snapshot_csv, colClasses = "character", check.names = FALSE,
                        na.strings = character(0), encoding = "UTF-8")
names(snap)[1] <- sub("^\ufeff", "", names(snap)[1])
stopifnot(identical(names(snap), c("species_heading", "sex_group", "code", "age_index",
                                   "body_length_cm", "body_mass_kg", "brain_mass_g",
                                   "cc_area_mm2", "cca_bm_ratio")))

num <- function(x) suppressWarnings(as.numeric(gsub(",", "", x, fixed = TRUE)))

## species heading -> species as printed / harmonised. The heading's
## parenthetical count is dropped; the printed genus spelling
## "Lissodelphis" is kept in species_as_printed and harmonised to
## Lissodelphis borealis.
species_of <- function(heading) {
  sp <- sub(" \\([0-9]+\\)$", "", heading)
  harm <- if (sp == "Lissodelphis borealis") "Lissodelphis borealis" else sp
  c(printed = sp, harmonised = harm)
}
sex_of <- c("Females" = "female", "Males" = "male", "Unknown Sex" = "unknown")

rows <- list()
add <- function(species_printed, species_harm, specimen, sex, age_index,
                variable, value, unit, note = "") {
  rows[[length(rows) + 1L]] <<- data.frame(
    species_as_printed = species_printed, species_harmonised = species_harm,
    specimen = specimen, sex = sex, age_index = age_index,
    variable = variable, value = value, unit = unit,
    scope = "individual", data_role = "primary", note = note,
    stringsAsFactors = FALSE)
}

for (i in seq_len(nrow(snap))) {
  sp <- species_of(snap$species_heading[i])
  sex <- unname(sex_of[snap$sex_group[i]])
  code <- snap$code[i]; age <- snap$age_index[i]
  age_note <- if (age == "?") "age index printed '?' in the table" else ""
  ## body length (printed "-" for one specimen emits no row)
  if (snap$body_length_cm[i] != "-")
    add(sp[["printed"]], sp[["harmonised"]], code, sex, age,
        "BodyLength.cm", num(snap$body_length_cm[i]), "cm", age_note)
  ## body mass: "-" not recorded; trailing "b" = estimated (footnote b)
  bm_raw <- snap$body_mass_kg[i]
  if (bm_raw != "-") {
    est <- grepl("b$", bm_raw)
    add(sp[["printed"]], sp[["harmonised"]], code, sex, age,
        "BodyMass.kg", num(sub("b$", "", bm_raw)), "kg",
        if (est) "estimated body mass (table footnote b)" else age_note)
  }
  add(sp[["printed"]], sp[["harmonised"]], code, sex, age,
      "WholeBrain_Mass.g", num(snap$brain_mass_g[i]), "g", age_note)
  add(sp[["printed"]], sp[["harmonised"]], code, sex, age,
      "CorpusCallosum_MidsagittalArea.mm2", num(snap$cc_area_mm2[i]), "mm2", age_note)
  add(sp[["printed"]], sp[["harmonised"]], code, sex, age,
      "CorpusCallosum_BrainMassRatio.mm2_per_g", num(snap$cca_bm_ratio[i]), "mm2/g", age_note)
}

final.dataframe <- do.call(rbind, rows)
final.dataframe <- final.dataframe[order(final.dataframe$species_as_printed,
                                         final.dataframe$specimen,
                                         final.dataframe$variable), ]
row.names(final.dataframe) <- NULL

## ---- 2. table checks (in memory only) ---------------------------------------
chk <- list()
for (i in seq_len(nrow(snap))) {
  cca <- num(snap$cc_area_mm2[i]); bm <- num(snap$brain_mass_g[i])
  printed <- num(snap$cca_bm_ratio[i]); obs <- cca / bm
  chk[[length(chk) + 1L]] <- data.frame(
    check_id = paste0(snap$code[i], "_ratio"),
    basis = "CC area / brain mass recomputed from the table's own cells",
    observed = obs, printed = printed, difference = obs - printed,
    tolerance = 0.0006,
    status = if (abs(obs - printed) <= 0.0006) "pass" else "mismatch",
    note = "", stringsAsFactors = FALSE)
}
table_checks <- do.call(rbind, chk)
for (i in which(table_checks$status != "pass"))
  warning("Table check ", table_checks$check_id[i], ": recomputed ",
          round(table_checks$observed[i], 5), " vs printed ", table_checks$printed[i],
          " -- kept as printed.")
message("Table checks: ", sum(table_checks$status == "pass"), " pass, ",
        sum(table_checks$status != "pass"), " mismatch of ", nrow(table_checks), ".")

## ---- 3. write the analysis CSV and the public TSV ---------------------------
utils::write.csv(final.dataframe, final_csv, row.names = FALSE)
message("Wrote ", final_csv, "  (", nrow(final.dataframe), " rows)")

if (!is.na(dataset_root) && requireNamespace("readxl", quietly = TRUE)) {
  filecodes <- readxl::read_excel(readme_xlsx, sheet = "Sheet1")
  item_encoded <- filecodes[["Item encoded"]][match(table_name, filecodes[["Item name"]])]
  if (length(item_encoded) != 1L || is.na(item_encoded) || !nzchar(item_encoded)) {
    warning("No 'Item encoded' found for '", table_name, "' in __ReadMe.xlsx; TSV copy skipped.")
  } else {
    dir.create(public_tsv_dir, recursive = TRUE, showWarnings = FALSE)
    tsv_path <- file.path(public_tsv_dir, paste0(item_encoded, ".tsv"))
    utils::write.table(final.dataframe, file = tsv_path, sep = "\t", row.names = FALSE)
    message("Wrote ", tsv_path)
  }
} else {
  warning("Repo root / readxl unavailable; public TSV skipped (registry lookup needs __ReadMe.xlsx).")
}
