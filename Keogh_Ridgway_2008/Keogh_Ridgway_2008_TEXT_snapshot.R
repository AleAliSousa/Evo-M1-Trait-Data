## Keogh_Ridgway_2008_TEXT_snapshot.R -- writes the frozen constructed
## snapshot of the quantitative statements printed in the RUNNING TEXT of
## Keogh & Ridgway 2008 that are NOT in Table 1: the callosal fiber
## diameter-class shares of total fibers (all specimens pooled), the adult
## Tursiops truncatus sex-group means for brain mass and total callosal
## area, the Inia geoffrensis brain-mass change after four years of
## fixation, and the ages of the two immature Tursiops specimens.
##
## Constructed text snapshot (snapshot HOWTO, "Constructed snapshots from
## figures or prose"): one row per statement, in source order, with the
## source wording and a precise locator (journal page + section). The
## fiber densities plotted in Figures 4, 7 and 8 are NOT frozen here:
## they exist only as figure graphics, with no printed values, and figure
## digitisation is a separate item type (see the item README).
## Transcribed from the PDF text layer and verified against the rendered
## page images at 300 dpi by an AI assistant (Buddy) on 2026-12-07 --
## the page images settle the fiber diameter unit, which the text layer
## renders as "mm": the paper prints micrometres (um). Human visual
## check: pending human RA. Freeze-guard: refuses to overwrite a
## differing copy.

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
item_name <- table_name <- sub("_snapshot$", "", tools::file_path_sans_ext(basename(.sp)))  # = Keogh_Ridgway_2008_TEXT
setwd(folder)

snapshot_csv <- file.path(paper_dir, paste0(table_name, "_snapshot.csv"))

fiber_wording <- paste0(
  "Fibers of 0.4\u20130.99 \u00b5m and 1.0\u20132.99 \u00b5m represented ",
  "38.95 \u00b1 3.2% and 59.00 \u00b1 2.10%, respectively, of the total ",
  "fibers and remained consistent across all specimens. The greatest ",
  "amount of variation was found in the large diameter fibers ",
  "(3.0\u20134.99 \u00b5m and >5.0 \u00b5m), which comprised 3.50 \u00b1 ",
  "3.12% and 2.04 \u00b1 3.05%, respectively.")
sex_wording <- paste0(
  "There was not a significant difference in brain mass (df = 4; t = 3.63; ",
  "P = 0.068) between the adult females (1608.17 \u00b1 1.71 g) and males ",
  "(1409.10 \u00b1 94.63 g), nor was there a difference in the total ",
  "callosal area (df = 4; t = 1.24; P = 0.281) between the adult females ",
  "(286.49 \u00b1 46.3 mm2) and males (238.3 \u00b1 48.4 mm2).")

snap <- data.frame(
  record_id = c("T1", "T2", "T3", "T4", "T5", "T6", "T7", "T8", "T9", "T10", "T11"),
  specimen = c("all specimens (3 species, n = 10)",
               "all specimens (3 species, n = 10)",
               "all specimens (3 species, n = 10)",
               "all specimens (3 species, n = 10)",
               "adult Tursiops truncatus females (TtC, TtE, TtG; n = 3)",
               "adult Tursiops truncatus males (TtD, TtF, TtH; n = 3)",
               "adult Tursiops truncatus females (TtC, TtE, TtG; n = 3)",
               "adult Tursiops truncatus males (TtD, TtF, TtH; n = 3)",
               "IgB",
               "TtI",
               "TtJ"),
  quantity = c("Callosal fibers 0.4\u20130.99 \u00b5m, share of total fibers (mean \u00b1 SD)",
               "Callosal fibers 1.0\u20132.99 \u00b5m, share of total fibers (mean \u00b1 SD)",
               "Callosal fibers 3.0\u20134.99 \u00b5m, share of total fibers (mean \u00b1 SD)",
               "Callosal fibers >5.0 \u00b5m, share of total fibers (mean \u00b1 SD)",
               "Brain mass, adult females (mean \u00b1 SD)",
               "Brain mass, adult males (mean \u00b1 SD)",
               "Total callosal area, adult females (mean \u00b1 SD)",
               "Total callosal area, adult males (mean \u00b1 SD)",
               "Brain mass change after extended (4-year) fixation",
               "Age at death",
               "Age at death"),
  value_as_printed = c("38.95 \u00b1 3.2%", "59.00 \u00b1 2.10%",
                       "3.50 \u00b1 3.12%", "2.04 \u00b1 3.05%",
                       "1608.17 \u00b1 1.71 g", "1409.10 \u00b1 94.63 g",
                       "286.49 \u00b1 46.3 mm2", "238.3 \u00b1 48.4 mm2",
                       "1.62%", "4 months", "4 years"),
  source_wording = c(fiber_wording, fiber_wording, fiber_wording, fiber_wording,
                     sex_wording, sex_wording, sex_wording, sex_wording,
                     paste0("To assess the impact of the increased fixation time, ",
                            "the Inia brain was re-weighed before midsagittal ",
                            "sectioning for this study and compared with the brain ",
                            "weight taken before fixation. The extended fixation ",
                            "time resulted in a change in brain mass of 1.62%."),
                     paste0("This study included two sexually immature Tursiops ",
                            "truncatus, a 4-month-old female (TtI) and a 4-year-old ",
                            "male (TtJ)."),
                     paste0("This study included two sexually immature Tursiops ",
                            "truncatus, a 4-month-old female (TtI) and a 4-year-old ",
                            "male (TtJ).")),
  locator = c("journal p. 785, Results",
              "journal p. 785, Results",
              "journal p. 785, Results",
              "journal p. 785, Results",
              "journal p. 785, Results",
              "journal p. 785, Results",
              "journal p. 785, Results",
              "journal p. 785, Results",
              "journal p. 782, Materials and Methods",
              "journal p. 785, Results",
              "journal p. 785, Results"),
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
