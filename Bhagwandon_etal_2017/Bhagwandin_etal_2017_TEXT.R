## Bhagwandin_etal_2017_TEXT.R -- item reader for the running-text
## quantitative statements of Bhagwandin, Haagensen & Manger (2017)
## (black and white rhinoceros brain morphology and MRI volumetrics).
## The paper has NO data table; all of its primary measurements are in
## the prose, so this single TEXT item carries them all. Reads ONLY the
## frozen constructed snapshot (written by
## Bhagwandin_etal_2017_TEXT_snapshot.R); holds no values itself.
## data_role = primary throughout: brain mass, hemisphere dimensions and
## the MRI structure volumes are the paper's own measurements of its two
## specimens (one per species); the EQs are the paper's own published
## derivations from its measured brain masses and LITERATURE average body
## masses (body mass was not measured) -- carried as primary with the
## derivation stated in each row's note, following the house rule that a
## paper's own reported values are its data.
## The snapshot's T24 record (the Discussion's derived statement that the
## white rhinoceros ventricular system is "2.19 cm3 (or 122%) larger")
## emits NO data rows; the reader uses it in `table_checks` to verify the
## two printed ventricular volumes against each other. Both checks pass.
##
## NAME NOTE: the repo folder is spelled "Bhagwandon"; the paper's first
## author is Bhagwandin. Item/file names follow the folder (house
## convention); the citation uses the correct spelling.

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
stopifnot(identical(names(snap), c("record_id", "specimen", "quantity",
                                   "value_as_printed", "source_wording", "locator")))
## numeric value of a record: drop a leading "around ", take the first token
val_of <- function(id) {
  w <- snap$value_as_printed[snap$record_id == id]
  stopifnot(length(w) == 1L)
  w <- sub("around ", "", w, fixed = TRUE)
  as.numeric(strsplit(w, " ", fixed = TRUE)[[1]][1])
}

## the two specimens (one per species; the paper gives no specimen IDs)
sp_black <- list(species = "Diceros bicornis", specimen = "single specimen (40-year-old male)",
                 sex = "male")
sp_white <- list(species = "Ceratotherium simum", specimen = "single specimen (3-year-old female)",
                 sex = "female")

rows <- list()
add <- function(sp, variable, value, unit, scope, note = "") {
  rows[[length(rows) + 1L]] <<- data.frame(
    species_as_printed = sp$species,
    species_harmonised = sp$species,
    specimen = sp$specimen, sex = sp$sex, variable = variable,
    value = value, unit = unit, scope = scope,
    data_role = "primary", note = note,
    stringsAsFactors = FALSE)
}
pair <- function(id_black, id_white, variable, unit, scope, note = "") {
  add(sp_black, variable, val_of(id_black), unit, scope, note)
  add(sp_white, variable, val_of(id_white), unit, scope, note)
}

## ---- 2. whole-brain measures (Results, journal p. 3) ------------------------
pair("T1", "T2", "WholeBrain_Mass.g", "g", "whole brain",
     "weighed postmortem (fixed brain; specimens perfused with 4% paraformaldehyde before removal -- Materials and Methods)")
eq_note <- paste0("paper's own EQ from its measured brain mass and a literature average body mass ",
                  "(body mass NOT measured: male black rhinoceros 852 kg, Hitchins 1968; female white ",
                  "rhinoceros 1600 kg, Kirby 1920), against the Manger (2006) least-squares regression ",
                  "(271 mammal species, primates and cetaceans excluded); the white rhinoceros specimen ",
                  "was 3 years old but the ADULT female average was used -- the paper cautions that the ",
                  "EQs 'must be interpreted cautiously when used in a comparative sense'")
pair("T3", "T4", "EQ_mammal", "ratio", "whole brain", eq_note)
pair("T5", "T6", "CerebralHemisphere_Length.cm", "cm", "cerebral hemisphere (as printed)",
     "rostrocaudal length, printed as a measure of the cerebral hemisphere")
pair("T7", "T8", "CerebralHemisphere_Height.cm", "cm", "cerebral hemisphere (as printed)",
     "dorsoventral height, printed as a measure of the cerebral hemisphere")
pair("T9", "T10", "CerebralHemisphere_Width.cm", "cm", "cerebral hemisphere (as printed)",
     paste0("mediolateral width, printed as a measure of the cerebral hemisphere; the printed width ",
            "approaches the rostrocaudal length, which suggests the measurement spans the whole ",
            "brain rather than one hemisphere -- kept as printed"))

## ---- 3. olfactory tract width (Results, journal p. 4; both species) ---------
olf_note <- paste0("printed as 'around 15 mm mediolateral' -- approximate as printed; stated in the ",
                   "general surface description that the paper says applies to both species")
add(sp_black, "OlfactoryTract_Width.mm", val_of("T11"), "mm", "olfactory tract", olf_note)
add(sp_white, "OlfactoryTract_Width.mm", val_of("T11"), "mm", "olfactory tract", olf_note)

## ---- 4. MRI volumetrics (Results, Volumetric Analyses, pp. 7-8) -------------
pair("T12", "T13", "GI", "ratio", "whole cortex",
     paste0("gyrification index, Zilles method (Zilles et al. 1989; Pillay & Manger 2007; ",
            "Manger et al. 2012): total pial contour length / exposed contour length"))
pair("T14", "T15", "CorpusCallosum_MidsagittalArea.cm2", "cm2", "midsagittal section",
     "mid-sagittal cross-sectional area from MRI, method of Manger et al. (2010)")
pair("T16", "T17", "Hippocampus_Vol.cm3", "cm3", "both sides",
     "MRI volume (OsiriX), method of Patzke et al. (2015)")
pair("T18", "T19", "Amygdala_Vol.cm3", "cm3", "both sides",
     "MRI volume (OsiriX), method of Patzke et al. (2015)")
pair("T20", "T21", "Cerebellum_Vol.cm3", "cm3", "whole cerebellum",
     "MRI volume (OsiriX), method of Maseko et al. (2012)")
pair("T22", "T23", "Ventricles_Vol.ml", "ml", "whole ventricular system",
     paste0("total ventricular volume, MRI (OsiriX), method of Maseko et al. (2011); ",
            "printed in ml (1 ml = 1 cm3)"))

final.dataframe <- do.call(rbind, rows)
final.dataframe <- final.dataframe[order(final.dataframe$species_as_printed,
                                         final.dataframe$variable), ]
row.names(final.dataframe) <- NULL

## ---- 5. table checks (HOWTO 7a; in-memory only) ------------------------------
## The Discussion (journal p. 10) states the white rhinoceros ventricular
## system is "2.19 cm3 (or 122%) larger" than the black rhinoceros one.
## Both numbers are recomputed from the printed ventricular volumes
## (snapshot T22/T23) and compared with the printed statement (T24).
## The paper prints the difference in cm3 although the volumes themselves
## are printed in ml; 1 ml = 1 cm3, so the numbers are directly comparable.
t24 <- snap$value_as_printed[snap$record_id == "T24"]
t24_tok <- strsplit(t24, " ", fixed = TRUE)[[1]]
printed_diff <- as.numeric(t24_tok[1])
printed_pct  <- as.numeric(gsub(")", "", gsub("%", "", t24_tok[4], fixed = TRUE), fixed = TRUE))
vb <- val_of("T22"); vw <- val_of("T23")
chk <- list()
add_check <- function(id, basis, observed, printed, tol, note = "") {
  chk[[length(chk) + 1L]] <<- data.frame(
    check_id = id, basis = basis, observed = observed, printed = printed,
    difference = observed - printed, tolerance = tol,
    status = if (abs(observed - printed) <= tol) "pass" else "mismatch",
    note = note, stringsAsFactors = FALSE)
}
add_check("Ventricles_white_minus_black",
          "white ventricular volume - black ventricular volume (T23 - T22)",
          round(vw - vb, 2), printed_diff, 0.011,
          "Discussion (p. 10) prints the difference as 2.19 cm3; volumes printed in ml (1 ml = 1 cm3)")
add_check("Ventricles_white_pct_of_black",
          "white ventricular volume / black ventricular volume x 100 (T23 / T22)",
          round(100 * vw / vb, 1), printed_pct, 0.6,
          "Discussion (p. 10) prints the white system as 122% of the black one (integer percent)")
table_checks <- do.call(rbind, chk)
for (i in which(table_checks$status != "pass"))
  warning("Table check ", table_checks$check_id[i], ": recomputed ",
          table_checks$observed[i], " vs printed ", table_checks$printed[i],
          " -- kept as printed.")

## ---- 6. write the analysis CSV and the public TSV ----------------------------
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
