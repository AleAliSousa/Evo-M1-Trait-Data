## AvelinodeSouza_etal_2026_TABLE2_snapshot.R -- writes the frozen snapshot of
## Table 2 (journal p. 5; PDF page 6) of Avelino-de-Souza et al. 2026.
##
## Snapshot HOWTO method 5 (hand transcription): the printed table is typed
## below VERBATIM, in printed layout (indentation kept as leading spaces on
## the row labels; "% of the brain" sub-rows stay with their parent row;
## values exactly as printed, thousands commas kept). The script writes the
## block to the snapshot CSV once and then REFUSES to overwrite a differing
## frozen copy (freeze-guard, Heiss_etal_1985 / Jacobs_etal_2018 pattern).
## Transcribed from the rendered page image at 200 dpi by an AI assistant
## (Buddy) on 2026-12-07; every value cross-checked against the PDF text
## layer, which agreed on all 24 data rows. Human visual check: pending human RA.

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
item_name <- table_name <- sub("_snapshot$", "", tools::file_path_sans_ext(basename(.sp)))  # = file name minus _snapshot (matches __ReadMe.xlsx)
setwd(folder)

snapshot_csv <- file.path(paper_dir, paste0(table_name, "_snapshot.csv"))

## ---- the printed table, verbatim -------------------------------------------
## Table 2. Measurements of regions of interest (ROIs) for the two Baird's
## beaked whales' brains. Columns: ROI Measurement | BB1 | BB2.
printed <- c(
  "Height (cm),17.51,15.76",
  "Width (cm),27.71,28.92",
  "Antero-posterior length (cm),17.82,17.14",
  "Brain mass (g),\"5,325\",\"4,967\"",
  "Brain volume (cm3),\"4,989.86\",\"4,834.98\"",
  "Telencephalon volume (cm3),\"4,092.2\",\"3,926.46\"",
  "  % of the brain,82.01,78.69",
  "Cerebellum volume (cm3),358.7,363.5",
  "  % of the brain,7.19,7.52",
  "Ventricular volume (cm3),56.83,56.58",
  "  % of the brain,1.14,1.17",
  "Corpus callosum midsagittal area (cm2),5.37,5.39",
  "Hippocampus volume (cm3),2.24,1.97",
  "  % of the brain,0.04,0.04",
  "  Left,1.1,1.01",
  "  Right,1.15,0.97",
  "Amygdala volume (cm3),4.55,4.16",
  "  % of the brain,0.09,0.09",
  "  Left,2.22,1.83",
  "  Right,2.33,2.33",
  "Inferior colliculi volume (cm3),7.39,8.33",
  "  % of the brain,0.15,0.17",
  "  Left,3.73,3.94",
  "  Right,3.67,4.39"
)

snap <- utils::read.csv(text = paste(c("ROI Measurement,BB1,BB2", printed), collapse = "\n"),
                        colClasses = "character", check.names = FALSE)

## ---- freeze-guard: write once; never silently overwrite --------------------
if (file.exists(snapshot_csv)) {
  old <- utils::read.csv(snapshot_csv, colClasses = "character", check.names = FALSE)
  if (!identical(old, snap))
    stop("Frozen snapshot already exists and DIFFERS from the transcription in this script: ",
         snapshot_csv, "\nDo not overwrite; resolve the difference against the paper first.",
         call. = FALSE)
  message("Snapshot already frozen and identical: ", snapshot_csv)
} else {
  utils::write.csv(snap, snapshot_csv, row.names = FALSE)
  message("Wrote frozen snapshot: ", snapshot_csv, "  (", nrow(snap), " rows)")
}
