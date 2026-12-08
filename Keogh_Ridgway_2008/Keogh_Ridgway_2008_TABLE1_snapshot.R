## Keogh_Ridgway_2008_TABLE1_snapshot.R -- writes the frozen snapshot of
## Table 1 (journal p. 782) of Keogh & Ridgway 2008.
##
## Snapshot HOWTO method 5 (hand transcription): the printed table is typed
## below VERBATIM, in printed layout (species names stand as group header
## rows above their specimens, exactly as printed; values exactly as
## printed). Missing body lengths are typed with the mark as printed: an
## en dash for OoA and IgB, a hyphen for TtG. The script writes the block
## to the snapshot CSV once and then REFUSES to overwrite a differing
## frozen copy (freeze-guard, Heiss_etal_1985 / Jacobs_etal_2018 pattern).
## Transcribed from the PDF text layer and verified cell by cell against
## the rendered page image at 300 dpi by an AI assistant (Buddy) on
## 2026-12-07; the two agreed on all 10 specimen rows. Human visual
## check: pending human RA.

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
## Table 1. Specimen life history information, corpus callosum area (CCA),
## and corpus callosum area to brain mass ratio (CCA:BM). Columns:
## Specimen | Sex | Mature | Body length (cm) | Brain mass (g) |
## CCA (mm2) | CCA:BM.
printed <- c(
  "Orcinus orca,,,,,,",
  "OoA,M,M,\u2013,6052.0,534.98,0.088",
  "Inia geoffrensis,,,,,,",
  "IgB,M,M,\u2013,630.0,139.27,0.221",
  "Tursiops truncatus,,,,,,",
  "TtC,F,M,256,1606.2,233.67,0.145",
  "TtD,M,M,277,1397.5,190.87,0.136",
  "TtE,F,M,252,1609.0,320.17,0.199",
  "TtF,M,M,260,1509.0,287.70,0.191",
  "TtG,F,M,-,1609.3,305.64,0.190",
  "TtH,M,M,260,1320.8,236.45,0.179",
  "TtI,F,I,153,993.0,131.03,0.132",
  "TtJ,M,I,234,1519.3,160.13,0.105"
)

snap <- utils::read.csv(text = paste(c("Specimen,Sex,Mature,Body length (cm),Brain mass (g),CCA (mm2),CCA:BM", printed), collapse = "\n"),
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
