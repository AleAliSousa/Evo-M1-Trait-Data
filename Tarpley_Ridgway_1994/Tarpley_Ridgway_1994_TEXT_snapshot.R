#!/usr/bin/env Rscript
# ============================================================================
# Tarpley_Ridgway_1994_TEXT_snapshot.R -- FROZEN SOURCE for item
#   Tarpley_Ridgway_1994_TEXT (constructed text snapshot: quantitative
#   statements printed in the RUNNING TEXT that are NOT in any table).
#
# Source: the Tursiops truncatus sex comparison in the Results text of
# Tarpley & Ridgway (1994), journal p. 160 (PDF p. 5). Table 1 lists the
# 15 individual Tursiops specimens (5 females, 10 males) but no sex
# means; the text alone prints the sex-specific means of the CCA/BM
# ratio, of brain mass and of corpus callosum area, with the test result
# (p = 0.7226 for the ratio). One row per statement, in source order,
# with the source wording and a precise locator. All six means were
# verified against the Table 1 individuals at build time (they
# reconcile; see the item README) -- that cross-check lives outside this
# item, whose reader emits the printed text values only.
#
# Scanned source (Karger publisher PDF): transcribed from the rendered
# page image at 300 dpi and cross-checked against the (poor OCR) text
# layer. Human visual check: pending human RA (see the item README).
#
# Freeze guard: once the snapshot CSV exists it is NEVER overwritten by
# this script; a re-run verifies the typed values against the frozen file
# and stops on any difference.
# ============================================================================

.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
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
folder <- dirname(.sp); setwd(folder)
item_name <- sub("_snapshot\\.R$", "", basename(.sp))
out_csv <- file.path(folder, paste0(item_name, "_snapshot.csv"))

snap <- data.frame(
  record_id = c("T1", "T2", "T3", "T4", "T5", "T6"),
  sex = c("male", "female", "male", "female", "male", "female"),
  quantity = c("CCA/BM ratio, sex mean",
               "CCA/BM ratio, sex mean",
               "Brain mass, sex mean",
               "Brain mass, sex mean",
               "Corpus callosum area (CCA), sex mean",
               "Corpus callosum area (CCA), sex mean"),
  value_as_printed = c("0.17", "0.18", "1,542 g", "1,385 g", "262.9 mm2", "243.4 mm2"),
  source_wording = c(
    "No statistical difference in the ratio existed between sexes (0.17 in males and 0.18 in females) at p = 0.7226.",
    "No statistical difference in the ratio existed between sexes (0.17 in males and 0.18 in females) at p = 0.7226.",
    "mean BM in our CCA sample of this species was larger in males (1,542 g) than in females (1,385 g)",
    "mean BM in our CCA sample of this species was larger in males (1,542 g) than in females (1,385 g)",
    "the statistical indistinguishability of CCA/BM between sexes was maintained by a proportionately similar dichotomy in CCA (262.9 mm2 in males and 243.4 mm2 in females) (table 1)",
    "the statistical indistinguishability of CCA/BM between sexes was maintained by a proportionately similar dichotomy in CCA (262.9 mm2 in males and 243.4 mm2 in females) (table 1)"),
  locator = c("journal p. 160, Results (Tursiops sex comparison)",
              "journal p. 160, Results (Tursiops sex comparison)",
              "journal p. 160, Results (Tursiops sex comparison)",
              "journal p. 160, Results (Tursiops sex comparison)",
              "journal p. 160, Results (Tursiops sex comparison)",
              "journal p. 160, Results (Tursiops sex comparison)"),
  stringsAsFactors = FALSE, check.names = FALSE
)

if (file.exists(out_csv)) {
  frozen <- utils::read.csv(out_csv, colClasses = "character", check.names = FALSE,
                            na.strings = character(0), encoding = "UTF-8", sep = ",")
  if (!identical(as.data.frame(frozen, stringsAsFactors = FALSE), snap))
    stop("Frozen snapshot differs from the typed block -- investigate, do not overwrite.")
  message("Snapshot already frozen and identical: ", out_csv)
} else {
  utils::write.csv(snap, out_csv, row.names = FALSE, quote = TRUE, fileEncoding = "UTF-8")
  message("Wrote frozen snapshot: ", out_csv, "  (", nrow(snap), " rows)")
}
