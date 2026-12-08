## AvelinodeSouza_etal_2024_TEXT.R -- item reader for the running-text
## quantitative statements of Avelino-de-Souza et al. 2024 that are NOT
## in Table 1. Reads ONLY the frozen constructed snapshot (written by
## AvelinodeSouza_etal_2024_TEXT_snapshot.R); holds no values itself --
## every number below is pulled by position from a snapshot record's
## printed value string. Emits: body length and body mass, the fresh
## brain mass, the encephalization quotient, the telencephalon volume
## and fraction, the telencephalon hemisphere totals, the gray- and
## white-matter hemisphere volumes, the average cortical thickness and
## the gyrification index. The gray/white-matter totals carried in
## records T6/T7 are check basis only (they are Table 1's values, also
## printed in the text) and emit no rows; the brainstem conflict record
## (T10) is evidence only and emits NO rows: Table 1 is the item of
## record for the brainstem.
## data_role: primary throughout -- the paper's own measurements; the
## EQ is the paper's own published derivation from its measured brain
## and body masses, carried as primary with the derivation stated in
## the row's note (house rule, as in the AvelinodeSouza_etal_2026 build).
##
## Text checks (build HOWTO 7a, applied to the text item's own printed
## statements): the telencephalon fraction is recomputed from the text's
## own telencephalon and brain volumes, the hemisphere totals are summed
## against the telencephalon volume, and the gray/white-matter side
## volumes are summed against their printed totals. Result: 3 pass,
## 2 mismatch, kept as printed:
##   * Telencephalon fraction: printed 78.40%, but the text's own
##     volumes give 518.40 / 659.052 = 78.66%.
##   * Gray matter: right + left = 318.46 cm3 vs the printed total
##     319.47 cm3 (the same total Table 1 prints).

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
## numeric tokens of a record's printed value string, in printed order
## (unit strings are stripped first, so the "3" of "cm3" is not a token)
toks <- function(id) {
  w <- snap$value_as_printed[snap$record_id == id]
  stopifnot(length(w) == 1L)
  w <- gsub("cm3", "", gsub("cm2", "", w, fixed = TRUE), fixed = TRUE)
  as.numeric(regmatches(w, gregexpr("[0-9.]+", w))[[1L]])
}

specimen_label <- "adult female (single specimen)"
species_printed <- "Sotalia guianensis"
species_harmonised <- "Sotalia guianensis"
rows <- list()
add <- function(variable, value, unit, scope, note = "") {
  rows[[length(rows) + 1L]] <<- data.frame(
    species_as_printed = species_printed,
    species_harmonised = species_harmonised,
    specimen = specimen_label, sex = "female", variable = variable,
    value = value, unit = unit, scope = scope,
    data_role = "primary", note = note,
    stringsAsFactors = FALSE)
}

## ---- 2. specimen and whole-brain statements ----------------------------------
add("BodyLength.cm", toks("T1")[1L], "cm", "whole body",
    "total body length of the stranded adult female (Materials and methods, Specimen, journal p. 1891)")
add("BodyMass.kg", toks("T2")[1L], "kg", "whole body",
    "measured body mass (Results, Whole brain, journal p. 1893)")
add("WholeBrain_Mass.g", toks("T2")[2L], "g", "whole brain",
    "FRESH brain mass including the meninges (Results, Whole brain, journal p. 1893); the Mass row of Table 1 (682.78 g) is instead the paper's volume-derived mass")

## ---- 3. encephalization quotient ----------------------------------------------
add("EQ_mammal", toks("T3")[1L], "ratio", "whole brain",
    "paper's own EQ from its measured brain and body masses, using the general mammalian regression equation described in Manger (2006) (Methods, journal p. 1893); value in Results, Whole brain, journal p. 1893")

## ---- 4. telencephalon statements ----------------------------------------------
tele <- toks("T4")   # volume, fraction
add("Telencephalon_Vol.cm3", tele[1L], "cm3", "both hemispheres",
    "text only (Results, Telencephalon, journal p. 1895); not in Table 1")
add("Telencephalon_p.BrainVol", tele[2L], "%", "both hemispheres",
    "printed fraction of the overall brain volume; recomputation from the text's own volumes gives 78.66% -- kept as printed, see text checks")
hemi <- toks("T5")   # right, left
add("TelencephalonRight_Vol.cm3", hemi[1L], "cm3", "right hemisphere",
    "hemisphere total comprising gray and white matter (Results, Telencephalon, journal p. 1895)")
add("TelencephalonLeft_Vol.cm3", hemi[2L], "cm3", "left hemisphere",
    "hemisphere total comprising gray and white matter (Results, Telencephalon, journal p. 1895)")
wmx <- toks("T6")    # total (check basis), right, left
add("CerebralWhiteMatterRight_Vol.cm3", wmx[2L], "cm3", "right hemisphere",
    "text only (Results, Telencephalon, journal p. 1895); the total is Table 1's value")
add("CerebralWhiteMatterLeft_Vol.cm3", wmx[3L], "cm3", "left hemisphere",
    "text only (Results, Telencephalon, journal p. 1895); the total is Table 1's value")
gmx <- toks("T7")    # total (check basis), right, left
add("CorticalGrayMatterRight_Vol.cm3", gmx[2L], "cm3", "right hemisphere",
    "text only (Results, Telencephalon, journal p. 1895); the total is Table 1's value; the two sides sum to 318.46 cm3 against that printed total of 319.47 cm3 -- kept as printed, see text checks")
add("CorticalGrayMatterLeft_Vol.cm3", gmx[3L], "cm3", "left hemisphere",
    "text only (Results, Telencephalon, journal p. 1895); the total is Table 1's value; the two sides sum to 318.46 cm3 against that printed total of 319.47 cm3 -- kept as printed, see text checks")
add("CerebralCortex_Thickness.mm", toks("T8")[1L], "mm", "cerebral cortex (average)",
    "average cortical thickness, calculated as (total volume - white matter volume) / total area (Methods); text only (Results, Telencephalon, journal p. 1895)")

## ---- 5. gyrification index ------------------------------------------------------
add("GI", toks("T9")[1L], "ratio", "whole cortex",
    "gyrification index, Zilles method: pial surface area / external (exposed) surface area (Methods, after Zilles et al. 1989); text only (Results, Telencephalon, journal p. 1895); the paper notes its contours include the diencephalon, which lowers the value relative to studies that exclude it (Discussion)")

final.dataframe <- do.call(rbind, rows)
final.dataframe <- final.dataframe[order(final.dataframe$variable), ]
row.names(final.dataframe) <- NULL

## ---- 6. text checks (HOWTO 7a; in-memory only) ----------------------------------
chk <- list()
add_check <- function(id, basis, observed, printed, tol, note = "") {
  chk[[length(chk) + 1L]] <<- data.frame(
    check_id = id, basis = basis, observed = observed, printed = printed,
    difference = observed - printed, tolerance = tol,
    status = if (abs(observed - printed) <= tol) "pass" else "mismatch",
    note = note, stringsAsFactors = FALSE)
}
bvol_text <- toks("T2")[3L]   # brain volume at text precision (659.052)
add_check("Telencephalon_fraction", "telencephalon volume / brain volume x 100 (text values)",
          round(100 * tele[1L] / bvol_text, 2), tele[2L], 0.011,
          "recomputed from the text's own volumes (Table 1 prints no telencephalon row)")
add_check("Hemispheres_sum", "right + left hemisphere totals = telencephalon volume",
          sum(hemi), tele[1L], 0.011, "recomputed from the text's own hemisphere totals")
add_check("GMplusWM_totals", "gray matter total + white matter total = telencephalon volume",
          gmx[1L] + wmx[1L], tele[1L], 0.011, "totals as printed in the text (also Table 1)")
add_check("WM_LplusR", "white matter right + left = printed total",
          wmx[2L] + wmx[3L], wmx[1L], 0.011, "recomputed from the text's own side volumes")
add_check("GM_LplusR", "gray matter right + left = printed total",
          gmx[2L] + gmx[3L], gmx[1L], 0.011, "recomputed from the text's own side volumes")
table_checks <- do.call(rbind, chk)
for (i in which(table_checks$status != "pass"))
  warning("Text check ", table_checks$check_id[i], ": recomputed ",
          table_checks$observed[i], " vs printed ", table_checks$printed[i],
          " -- kept as printed.")
message("Text checks: ", sum(table_checks$status == "pass"), " pass, ",
        sum(table_checks$status != "pass"), " mismatch of ", nrow(table_checks), ".")

## ---- 7. write the analysis CSV and the public TSV ----------------------------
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
