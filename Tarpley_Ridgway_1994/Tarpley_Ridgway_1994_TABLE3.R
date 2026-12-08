#!/usr/bin/env Rscript
# ============================================================================
# Tarpley_Ridgway_1994_TABLE3.R -- item reader for Tarpley_Ridgway_1994_TABLE3
#
# Reads ONLY the frozen snapshot (Tarpley_Ridgway_1994_TABLE3_snapshot.csv,
# produced by Tarpley_Ridgway_1994_TABLE3_snapshot.R) and writes the
# analysis CSV + the public TSV. No table value is typed in this script.
#
# Table 3 (journal p. 162): brain mass (g), corpus callosum midsagittal
# area (mm2) and the CCA/BM ratio (mm2/g) for eight individual marine
# mammals outside the delphinid study sample. Long format: one row per
# specimen x measure. data_role is primary for the authors' own
# specimens, and secondary for the two rows the paper derives from other
# authors' published photographs -- the blue whale B. musculus (Wilson
# 1933) and the Ganges river dolphin P. gangetica (Pilleri 1974) -- with
# the source named in every affected row's note (provenance at the
# data-point level).
#
# Table checks (in memory only): the printed CCA/BM ratio is recomputed
# from the table's own CC area and brain mass for all eight specimens
# (tolerance 0.0006, the printed 3-decimal rounding). Values are never
# changed to make a check pass.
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
stopifnot(identical(names(snap), c("species_heading", "sex_group", "code",
                                   "brain_mass_g", "cc_area_mm2", "cca_bm_ratio")))

num <- function(x) suppressWarnings(as.numeric(gsub(",", "", x, fixed = TRUE)))

## abbreviated printed headings -> full binomials as spelled out in the
## paper's text; provenance per heading.
species_map <- list(
  "B. acutorostrata (1)"  = c("Balaenoptera acutorostrata", "primary", ""),
  "B. musculus (1)"       = c("Balaenoptera musculus", "secondary",
                              "measured from the midsagittal photograph published in Wilson (1933); brain mass as published there"),
  "P. gangetica (1)"      = c("Platanista gangetica", "secondary",
                              "measured from the midsagittal photograph figured in Pilleri (1974); brain mass as given in Pilleri (1974)"),
  "Z. californianus (4)"  = c("Zalophus californianus", "primary", ""),
  "O. rosmarus (1)"       = c("Odobenus rosmarus", "primary", ""),
  "T. manatus (1)"        = c("Trichechus manatus", "primary", "")
)
sex_of <- c("Females" = "female", "Males" = "male", "Unknown sex" = "unknown")

rows <- list()
add <- function(species, specimen, sex, variable, value, unit, role, note = "") {
  rows[[length(rows) + 1L]] <<- data.frame(
    species_as_printed = species, species_harmonised = species,
    specimen = specimen, sex = sex, variable = variable, value = value,
    unit = unit, scope = "individual", data_role = role, note = note,
    stringsAsFactors = FALSE)
}

for (i in seq_len(nrow(snap))) {
  info <- species_map[[snap$species_heading[i]]]
  sp <- info[1]; role <- info[2]; note <- info[3]
  sex <- unname(sex_of[snap$sex_group[i]])
  add(sp, snap$code[i], sex, "WholeBrain_Mass.g", num(snap$brain_mass_g[i]), "g", role, note)
  add(sp, snap$code[i], sex, "CorpusCallosum_MidsagittalArea.mm2", num(snap$cc_area_mm2[i]), "mm2", role, note)
  add(sp, snap$code[i], sex, "CorpusCallosum_BrainMassRatio.mm2_per_g", num(snap$cca_bm_ratio[i]), "mm2/g", role, note)
}

final.dataframe <- do.call(rbind, rows)
final.dataframe <- final.dataframe[order(final.dataframe$species_as_printed,
                                         final.dataframe$specimen,
                                         final.dataframe$variable), ]
row.names(final.dataframe) <- NULL

## ---- 2. table checks (in memory only) ---------------------------------------
chk <- list()
for (i in seq_len(nrow(snap))) {
  obs <- num(snap$cc_area_mm2[i]) / num(snap$brain_mass_g[i])
  printed <- num(snap$cca_bm_ratio[i])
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
