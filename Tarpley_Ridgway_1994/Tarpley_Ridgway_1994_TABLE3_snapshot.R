#!/usr/bin/env Rscript
# ============================================================================
# Tarpley_Ridgway_1994_TABLE3_snapshot.R -- FROZEN SOURCE for item
#   Tarpley_Ridgway_1994_TABLE3 (build HOWTO, snapshot method 5: hand
#   transcription typed as a verbatim printed-layout block).
#
# Source: Table 3 of Tarpley & Ridgway (1994), "Brain morphometrics in
# other marine mammal species", journal p. 162 (PDF p. 7): brain mass,
# corpus callosum midsagittal area (CCA) and the CCA/BM ratio for eight
# individual marine mammals outside the delphinid study sample (two
# mysticetes, one platanistid, four California sea lions, one walrus, one
# manatee). Species headings are printed in abbreviated form ("B.
# acutorostrata (1)" etc.) and are typed here exactly as printed; the
# reader expands them to the full binomials spelled out in the text.
# Two rows rest on published photographs of other authors (Wilson 1933
# for B. musculus; Pilleri 1974 for P. gangetica) -- the reader marks
# those rows secondary with the source named.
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

## ---- the printed table, verbatim (one row per printed specimen row) -------
## Columns: species heading as printed (abbreviated, with the printed
## count) | sex group as printed | specimen code as printed |
## brain mass (g) | CC area (mm2) | CCA/BM ratio (mm2/g).
printed <- c(
  "species_heading|sex_group|code|brain_mass_g|cc_area_mm2|cca_bm_ratio",
  "B. acutorostrata (1)|Males|BA9010B|2,217|334.8|0.151",
  "B. musculus (1)|Unknown sex|Bm001|5,678|850.1|0.150",
  "P. gangetica (1)|Females|Pg464|293|126.3|0.431",
  "Z. californianus (4)|Females|Zc559F|314|109.2|0.348",
  "Z. californianus (4)|Females|Zc001|327|138.1|0.422",
  "Z. californianus (4)|Males|Zc002|420|222.2|0.529",
  "Z. californianus (4)|Unknown sex|Zc003|372|173.8|0.467",
  "O. rosmarus (1)|Females|SW89047|1,250|188.7|0.151",
  "T. manatus (1)|Unknown sex|Tm8869B|302|250.3|0.829"
)

snap <- utils::read.csv(text = paste(printed, collapse = "\n"), header = TRUE, sep = "|",
                        colClasses = "character", check.names = FALSE,
                        na.strings = character(0), encoding = "UTF-8")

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
