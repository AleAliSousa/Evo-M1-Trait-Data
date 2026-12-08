#!/usr/bin/env Rscript
# ============================================================================
# Ridgway_etal_2019_TABLE1_snapshot.R -- FROZEN SOURCE for item
#   Ridgway_etal_2019_TABLE1 (build HOWTO §7, snapshot method 5: hand
#   transcription typed as a verbatim printed-layout block).
#
# Source: Table 1 of Ridgway, Brownson, van Alstyne & Hauser (2019), journal
# p. 5 (PDF p. 6): "A trend for larger paralimbic neurons in larger brains."
# Neuron and neuroglia soma area (um2) and diameter (um) in the anterior
# paralimbic lobule (APL) and supralimbic lobule (SLL) of five specimens
# (four species; Orcinus orca adult and neonate). The number in parentheses
# in each species heading is the specimen's brain mass in grams. The
# neonate's neuroglia cells are printed "--" (not measured).
#
# Born-digital source (open access, CC BY): the values below were typed from
# the article PDF's text layer and cross-checked against the rendered page;
# the two agreed on every cell. The article PDF is filed in this folder.
# Human visual check: pending human RA (see the item README).
#
# Freeze guard: once the snapshot CSV exists it is NEVER overwritten by this
# script; a re-run verifies the typed values against the frozen file and
# stops on any difference.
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

## ---- the printed table, verbatim (one row per printed row) -----------------
## Columns: species heading as printed | brain area as printed |
## neuron area | neuron diameter | neuroglia area | neuroglia diameter.
## "--" is the printed dash for the unmeasured neonate neuroglia.
printed <- c(
  "species_heading|brain_area|neuron_area|neuron_diameter|neuroglia_area|neuroglia_diameter",
  "Delphinus delphis (783)|Anterior Paralimbic Lobule|89.4|10.7|34.5|6.6",
  "Delphinus delphis (783)|Supralimbic Lobule|76.5|9.9|37.4|6.9",
  "Tursiops truncatus (1,559)|Anterior Paralimbic Lobule|109.7|11.8|35.8|6.8",
  "Tursiops truncatus (1,559)|Supralimbic Lobule|94.5|11|35.7|6.7",
  "Ziphius cavirostris (2,004)|Anterior Paralimbic Lobule|107.6|11.7|47|7.7",
  "Ziphius cavirostris (2,004)|Supralimbic Lobule|76.5|9.9|39.3|7.1",
  "Orcinus orca adult (6,215)|Anterior Paralimbic Lobule|130.7|12.9|40.2|7.2",
  "Orcinus orca adult (6,215)|Supralimbic Lobule|77.2|9.9|33.3|6.5",
  "Orcinus orca neonate (3,292)|Anterior Paralimbic Lobule|112.4|12|--|--",
  "Orcinus orca neonate (3,292)|Supralimbic Lobule|83.5|10.3|--|--"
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
