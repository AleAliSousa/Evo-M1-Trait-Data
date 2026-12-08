## AvelinodeSouza_etal_2024_TABLE1_snapshot.R -- writes the frozen snapshot of
## Table 1 (journal p. 1895; PDF page 7) of Avelino-de-Souza et al. 2024.
##
## Snapshot HOWTO method 5 (hand transcription): the printed table is typed
## below VERBATIM, in printed layout (the ROI group label is printed once,
## spanning its rows, so it is typed on the group's first row and left blank
## on the continuation rows; "Fraction of total brain volume" and
## "Left-side volume" / "Right-side volume" sub-rows stay in printed order
## under their parent rows; values exactly as printed, units as printed,
## including the asterisk on the Mass row). The script writes the block to
## the snapshot CSV once and then REFUSES to overwrite a differing frozen
## copy (freeze-guard, Heiss_etal_1985 / Jacobs_etal_2018 pattern).
## Transcribed from the rendered page image at 200 dpi by an AI assistant
## (Buddy) on 2026-12-07; every value cross-checked against the PDF text
## layer, which agreed on all 34 data rows. Human visual check: pending human RA.
##
## Table footnote (printed below the table, not a table row): "*The
## conversion from brain volume to weight units was made by multiplying
## the total brain volume by the brain tissue-specific gravity
## (1.036 g/cm3) (Stephan et al. 1981)" -- so the table's Mass row is a
## volume-derived mass, NOT the weighed fresh mass (716.4 g, running text).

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
## Table 1. Measurements of regions of interest (ROIs) for the S. guianensis
## brain. Columns: ROI | Measurements | Result.
printed <- c(
  "Whole brain and external anatomy,Maximal height,6.8 cm",
  ",Maximal width,15 cm",
  ",Antero-posterior length,12 cm",
  ",Total volume,659.05 cm3",
  ",Mass,682.78 g*",
  "Telencephalon,Gray matter (GM) volume,319.47 cm3",
  ",White matter (WM) volume,198.93 cm3",
  ",Hippocampus volume,0.66 cm3",
  ",Fraction of total brain volume,0.10%",
  ",Left-side volume,0.329 cm3",
  ",Right-side volume,0.331 cm3",
  ",Amygdala volume,0.95 cm3",
  ",Fraction of total brain volume,0.14%",
  ",Left-side volume,0.49 cm3",
  ",Right-side volume,0.46 cm3",
  "Diencephalon,Thalamus volume,15.04 cm3",
  ",Fraction of total brain volume,2.28%",
  ",Left-side volume,7.27 cm3",
  ",Right-side volume,7.76 cm3",
  "Cerebellum,Volume,113.82 cm3",
  ",Fraction of total brain volume,17.27%",
  "Corpus callosum,Cross-sectional area,1.132 cm2",
  "Ventricular system,Volume,6.263 cm3",
  ",Fraction of total brain volume,0.95%",
  "Brainstem,Volume,25.02 cm3",
  ",Fraction of total brain volume,3.80%",
  ",Superior colliculi volume,0.512 cm3",
  ",Fraction of total brain volume,0.078%",
  ",Left-side volume,0.276 cm3",
  ",Right-side volume,0.263 cm3",
  ",Inferior colliculus volume,2.68 cm3",
  ",Fraction of total brain volume,0.40%",
  ",Left-side volume,1.352 cm3",
  ",Right-side volume,1.211 cm3"
)

snap <- utils::read.csv(text = paste(c("ROI,Measurements,Result", printed), collapse = "\n"),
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
