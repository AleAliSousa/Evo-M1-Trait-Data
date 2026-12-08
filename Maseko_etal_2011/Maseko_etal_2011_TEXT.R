## Maseko_etal_2011_TEXT.R -- item reader for the running-text quantitative
## statements of Maseko et al. 2011 (African elephant ventricular system).
## The paper prints NO data table; its primary measurements appear in one
## sentence in the Results (journal p. 1414). Reads ONLY the frozen
## constructed snapshot (written by Maseko_etal_2011_TEXT_snapshot.R);
## holds no values itself. Emits, per specimen (LA1, LA2, LA3 -- three
## adult male Loxodonta africana, ages 20-30 years, Manger et al. 2009):
## total ventricular volume (TVV, mL) and brain mass (g).
## TVV as defined in the Methods (journal pp. 1413-1414) includes the
## lateral ventricles, the third ventricle, the cerebral aqueduct and the
## fourth ventricle, traced around the ventricular walls on coronal MR
## slices (2 mm) in OsiriX; the olfactory ventricles are EXCLUDED because
## the olfactory bulbs could not be dissected with the whole brain. The
## paper prints NO breakdown of TVV by individual ventricle anywhere.
## The snapshot's Abstract summary records (T7, T8) are evidence only and
## emit NO rows; they are used by the consistency checks below.
## data_role: primary throughout (the paper's own MRI measurements).

## ---- paths: self-contained (Rscript or RStudio; full repo or lone folder) ----
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)             # Rscript file.R
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path                    # RStudio: Source
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path  # RStudio: Run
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
folder <- paper_dir <- dirname(.sp)                                   # this paper's folder
item_name <- table_name <- tools::file_path_sans_ext(basename(.sp))   # = file name (matches __ReadMe.xlsx)
base <- dataset_root <- local({                                       # repo root; NA if run as a lone folder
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
snap <- utils::read.csv(snapshot_csv, colClasses = "character", check.names = FALSE)
names(snap)[1] <- sub("^\ufeff", "", names(snap)[1])
val_of <- function(id) {
  w <- snap$value_as_printed[snap$record_id == id]
  stopifnot(length(w) == 1L)
  as.numeric(sub(" .*", "", w))
}

species_printed <- "Loxodonta africana"
species_harmonised <- "Loxodonta africana"
rows <- list()
add <- function(specimen, variable, value, unit, scope, note = "") {
  rows[[length(rows) + 1L]] <<- data.frame(
    species_as_printed = species_printed,
    species_harmonised = species_harmonised,
    specimen = specimen, sex = "male", variable = variable,
    value = value, unit = unit, scope = scope,
    data_role = "primary", note = note,
    stringsAsFactors = FALSE)
}

tvv_note <- paste0("text only (Results, journal p. 1414); total ventricular volume (TVV) as ",
                   "defined in Methods (pp. 1413-1414): lateral ventricles + third ventricle + ",
                   "cerebral aqueduct + fourth ventricle, traced on coronal MR slices (2 mm, ",
                   "OsiriX); olfactory ventricles excluded (olfactory bulbs not available); ",
                   "no per-ventricle breakdown is printed in the paper")
mass_note <- paste0("text only (Results, journal p. 1414); brain mass printed alongside the TVV; ",
                    "specimen one of three adult males aged 20-30 years (Methods, journal p. 1413; ",
                    "brains from Manger et al. 2009)")

add("LA1", "Ventricles_Vol.mL",  val_of("T1"), "mL", "total ventricular system", tvv_note)
add("LA1", "WholeBrain_Mass.g",  val_of("T2"), "g",  "whole brain", mass_note)
add("LA2", "Ventricles_Vol.mL",  val_of("T3"), "mL", "total ventricular system", tvv_note)
add("LA2", "WholeBrain_Mass.g",  val_of("T4"), "g",  "whole brain", mass_note)
add("LA3", "Ventricles_Vol.mL",  val_of("T5"), "mL", "total ventricular system", tvv_note)
add("LA3", "WholeBrain_Mass.g",  val_of("T6"), "g",  "whole brain", mass_note)

final.dataframe <- do.call(rbind, rows)
final.dataframe <- final.dataframe[order(final.dataframe$specimen, final.dataframe$variable), ]
row.names(final.dataframe) <- NULL

## ---- 2. consistency checks (in-memory only; never written to a file) --------
## The Abstract (journal p. 1412) rounds the Results values to "~240 mL"
## (TVV) and "~5 kg" (brain). Recompute the means of the printed Results
## values and compare; values are never changed to make a check pass.
chk <- list()
add_check <- function(id, basis, observed, printed, tol, note = "") {
  chk[[length(chk) + 1L]] <<- data.frame(
    check_id = id, basis = basis, observed = observed, printed = printed,
    difference = observed - printed, tolerance = tol,
    status = if (abs(observed - printed) <= tol) "pass" else "mismatch",
    note = note, stringsAsFactors = FALSE)
}
tvv_vals  <- c(val_of("T1"), val_of("T3"), val_of("T5"))
mass_vals <- c(val_of("T2"), val_of("T4"), val_of("T6"))
add_check("mean_TVV_vs_abstract",
          "mean of the three printed TVVs vs the Abstract's approximate TVV",
          round(mean(tvv_vals), 2), val_of("T7"), 2.5,
          "Abstract prints the value as approximate ('~240 mL'); the mean of the Results values rounds to it")
add_check("mean_brainmass_vs_abstract",
          "mean of the three printed brain masses (kg) vs the Abstract's approximate brain mass",
          round(mean(mass_vals) / 1000, 3), val_of("T8"), 0.25,
          "Abstract prints the value as approximate ('~5 kg'); the mean of the Results values rounds to it")
table_checks <- do.call(rbind, chk)
for (i in which(table_checks$status != "pass"))
  warning("Table check ", table_checks$check_id[i], ": recomputed ",
          table_checks$observed[i], " vs printed ", table_checks$printed[i],
          " -- kept as printed.")

## ---- 3. write the analysis CSV and the public TSV ----------------------------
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
