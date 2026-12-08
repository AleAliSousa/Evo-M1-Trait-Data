## AvelinodeSouza_etal_2026_TEXT_snapshot.R -- writes the frozen constructed
## snapshot of the quantitative statements printed in the RUNNING TEXT of
## Avelino-de-Souza et al. 2026 that are NOT in Table 2 (superior colliculi
## volumes; gyrification index; encephalization quotients), plus the text
## passage that conflicts with Table 2 on the amygdala (kept verbatim as a
## conflict record; it contributes NO analysis rows).
##
## Constructed text snapshot (snapshot HOWTO, "Constructed snapshots from
## figures or prose"): one row per statement, in source order, with the
## source wording and a precise locator (journal page + section). Values are
## never pooled with the paper's own later statements of the same quantity:
## the amygdala text values (3.27 / 4.31 cm3) contradict Table 2 (4.55 / 4.16
## cm3) inside the same paper; the table is the item of record for the
## amygdala and the text passage is frozen here as evidence of the conflict.
## Transcribed from the PDF (text layer verified against the rendered page
## images) by an AI assistant (Buddy) on 2026-12-07. Human visual check:
## pending human RA. Freeze-guard: refuses to overwrite a differing copy.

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
item_name <- table_name <- sub("_snapshot$", "", tools::file_path_sans_ext(basename(.sp)))  # = AvelinodeSouza_etal_2026_TEXT
setwd(folder)

snapshot_csv <- file.path(paper_dir, paste0(table_name, "_snapshot.csv"))

snap <- data.frame(
  record_id = c("T1", "T2", "T3", "T4", "T5"),
  specimen = c("BB1", "BB2", "BB1", "BB2", "BB1 and BB2"),
  quantity = c("Superior colliculi volume (paired)",
               "Superior colliculi volume (paired)",
               "Gyrification index (GI)",
               "Gyrification index (GI)",
               "Amygdala volume -- TEXT statement (conflicts with Table 2; evidence only)"),
  value_as_printed = c("2.58 cm3", "2.45 cm3", "5.16", "5.35",
                       "3.27 cm3 (BB1) and 4.31 cm3 (BB2)"),
  source_wording = c(
    "The volume of the paired superior colliculi in Baird's beaked whale was 2.58 cm3 and 2.45 cm3 for BB1 and BB2, respectively, occupying 0.05% of the total brain volume for both specimens.",
    "The volume of the paired superior colliculi in Baird's beaked whale was 2.58 cm3 and 2.45 cm3 for BB1 and BB2, respectively, occupying 0.05% of the total brain volume for both specimens.",
    "The cerebral cortex is highly gyrencephalic. The calculated GIs were 5.16 for BB1 and 5.35 for BB2.",
    "The cerebral cortex is highly gyrencephalic. The calculated GIs were 5.16 for BB1 and 5.35 for BB2.",
    "The amygdala volumes were 3.27 cm3 and 4.31 cm3, occupying 0.07 and 0.09% of total brain volume for BB1 and BB2, respectively."),
  locator = c("journal p. 11, Results, Brainstem",
              "journal p. 11, Results, Brainstem",
              "journal p. 4, Results, Telencephalon",
              "journal p. 4, Results, Telencephalon",
              "journal p. 5, Results, Telencephalon"),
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
