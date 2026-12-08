## Maseko_etal_2011_TEXT_snapshot.R -- writes the frozen constructed snapshot
## of the quantitative statements printed in the RUNNING TEXT of Maseko et
## al. 2011. The paper prints NO data table: its only primary measurements
## are the total ventricular volume (TVV) and brain mass of three adult
## male African elephants, stated in one sentence in the Results (journal
## p. 1414). Records T1-T6 freeze that sentence (one record per specimen x
## quantity); records T7-T8 freeze the Abstract's rounded summary of the
## same data ("~240 mL", "~5 kg") as evidence only -- they emit NO analysis
## rows and exist so the reader can check the summary against the Results
## values.
##
## Constructed text snapshot (snapshot HOWTO, "Constructed snapshots from
## figures or prose"): one row per statement, in source order, with the
## source wording and a precise locator (journal page + section).
## Transcribed from the PDF text layer and verified against the rendered
## page image of journal p. 1414 by an AI assistant (Buddy) on 2026-12-07.
## Human visual check: pending human RA. Freeze-guard: refuses to
## overwrite a differing copy.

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
item_name <- table_name <- sub("_snapshot$", "", tools::file_path_sans_ext(basename(.sp)))  # = Maseko_etal_2011_TEXT
setwd(folder)

snapshot_csv <- file.path(paper_dir, paste0(table_name, "_snapshot.csv"))

results_wording <- paste0("In terms of TVV, the results obtained for the three elephants were: ",
                          "LA1 - TVV = 223.58 mL, brain mass = 5145 g; ",
                          "LA2 - TVV = 249.06 mL, brain mass = 5250 g; ",
                          "LA3 - TVV = 243.68 mL, brain mass = 4835 g.")
results_locator <- "journal p. 1414, Results, The Ventricular System of the African Elephant"

snap <- data.frame(
  record_id = c("T1", "T2", "T3", "T4", "T5", "T6", "T7", "T8"),
  specimen = c("LA1", "LA1", "LA2", "LA2", "LA3", "LA3",
               "LA1, LA2 and LA3 (summary)", "LA1, LA2 and LA3 (summary)"),
  quantity = c("Total ventricular volume (TVV)",
               "Brain mass",
               "Total ventricular volume (TVV)",
               "Brain mass",
               "Total ventricular volume (TVV)",
               "Brain mass",
               "Total ventricular volume (TVV) -- Abstract summary (approximate; evidence only)",
               "Brain mass -- Abstract summary (approximate; evidence only)"),
  value_as_printed = c("223.58 mL", "5145 g", "249.06 mL", "5250 g",
                       "243.68 mL", "4835 g",
                       "240 mL (printed as approximate, '~240 mL')",
                       "5 kg (printed as approximate, '~5 kg')"),
  source_wording = c(
    results_wording, results_wording, results_wording,
    results_wording, results_wording, results_wording,
    "The ventricular system of the elephant has a volume of ~240 mL, an order of magnitude larger than that seen in the adult human.",
    "Despite this large size, allometric analysis indicates that the volume of the ventricles in the elephant is what one would expect for a mammal with an ~5 kg brain."),
  locator = c(results_locator, results_locator, results_locator,
              results_locator, results_locator, results_locator,
              "journal p. 1412, Abstract",
              "journal p. 1412, Abstract"),
  stringsAsFactors = FALSE, check.names = FALSE
)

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
