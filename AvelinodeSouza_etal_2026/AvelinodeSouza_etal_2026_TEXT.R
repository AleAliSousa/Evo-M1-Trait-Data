## AvelinodeSouza_etal_2026_TEXT.R -- item reader for the running-text
## quantitative statements of Avelino-de-Souza et al. 2026 that are NOT in
## Table 2. Reads ONLY the frozen constructed snapshot (written by
## AvelinodeSouza_etal_2026_TEXT_snapshot.R); holds no values itself.
## Emits, per specimen: superior colliculi volume, gyrification index (GI),
## and the two encephalization quotients (odontocete and mammalian
## regressions). The EQ equations are printed in the Methods (journal p. 3)
## and the EQ values in the Results (journal p. 4); the equations are part
## of each EQ row's note so the derived values stay interpretable.
## The snapshot's amygdala conflict record (T5) is evidence only and emits
## NO rows: Table 2 is the item of record for the amygdala.
## data_role: primary for the measured volumes and GI (the paper's own
## measurements); the EQs are the paper's own published derivations from
## its measured brain mass and a literature average body mass (AnAge,
## 11.38 t) -- carried as primary with the derivation stated in the note,
## following the house rule that a paper's own reported values are its data.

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

species_printed <- "Berardius bairdii"
species_harmonised <- "Berardius bairdii"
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

add("BB1", "SuperiorColliculi_Vol.cm3", val_of("T1"), "cm3", "paired (both sides)",
    "text only (Results, Brainstem, journal p. 11); not in Table 2; printed as 0.05% of total brain volume for both specimens")
add("BB2", "SuperiorColliculi_Vol.cm3", val_of("T2"), "cm3", "paired (both sides)",
    "text only (Results, Brainstem, journal p. 11); not in Table 2; printed as 0.05% of total brain volume for both specimens")
add("BB1", "GI", val_of("T3"), "ratio", "whole cortex",
    "gyrification index, Zilles method as in Manger et al. 2012: total pial contour length / exposed contour length, every 10th section (Methods); text only (Results, Telencephalon, journal p. 4)")
add("BB2", "GI", val_of("T4"), "ratio", "whole cortex",
    "gyrification index, Zilles method as in Manger et al. 2012: total pial contour length / exposed contour length, every 10th section (Methods); text only (Results, Telencephalon, journal p. 4)")

## Encephalization quotients: values printed in Results, General Aspects
## (journal p. 4); equations printed in Methods (journal p. 3). The body
## mass was NOT measured (specimens too large); the paper used the AnAge
## species average of 11.38 t for both specimens.
eq_note <- paste0("paper's own EQ from its measured brain mass and the AnAge average ",
                  "body mass of 11.38 t (body mass not measured; total body length ",
                  "approx. 10 m); Results, General Aspects, journal p. 4")
add("BB1", "EQ_odontocete", 0.76, "ratio", "whole brain",
    paste0(eq_note, "; odontocete regression: expected brain mass = 3.426 x body mass^0.469 (Methods)"))
add("BB2", "EQ_odontocete", 0.71, "ratio", "whole brain",
    paste0(eq_note, "; odontocete regression: expected brain mass = 3.426 x body mass^0.469 (Methods)"))
add("BB1", "EQ_mammal", 0.66, "ratio", "whole brain",
    paste0(eq_note, "; mammalian regression: expected brain mass = 0.069 x body mass^0.718 (Methods)"))
add("BB2", "EQ_mammal", 0.61, "ratio", "whole brain",
    paste0(eq_note, "; mammalian regression: expected brain mass = 0.069 x body mass^0.718 (Methods)"))

final.dataframe <- do.call(rbind, rows)
final.dataframe <- final.dataframe[order(final.dataframe$specimen, final.dataframe$variable), ]
row.names(final.dataframe) <- NULL

## ---- 2. write the analysis CSV and the public TSV ----------------------------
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
