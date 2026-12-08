#!/usr/bin/env Rscript
# ============================================================================
# Tarpley_Ridgway_1994_TABLE2_snapshot.R -- FROZEN SOURCE for item
#   Tarpley_Ridgway_1994_TABLE2 (build HOWTO, snapshot method 5: hand
#   transcription typed as a verbatim printed-layout block).
#
# Source: Table 2 of Tarpley & Ridgway (1994), journal p. 161 (PDF p. 6):
# "Odontocete corpus callosum area (mm2) to brain mass (g) ratio ranges
# and means and brain mass means by species for juveniles and adults,
# sorted within families by ascending species mean ratio." The 13
# Delphinidae rows summarise the paper's own Table 1 specimens; the five
# rows for Kogiidae, Monodontidae, Physeteridae and Ziphiidae are the
# authors' preliminary measurements in other odontocete families.
# Footnote as printed: "a Neonate." -- the Physeter macrocephalus sample
# size is printed "1" with the superscript a (typed here as "1a").
# Ranges are typed with a plain hyphen for the printed en dash; the
# two-decimal ranges of the non-delphinid rows are kept at their printed
# precision.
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

## ---- the printed table, verbatim (one row per printed species row) --------
## Columns: family heading as printed | species as printed | n |
## ratio range as printed | ratio mean | brain mass (g mean).
printed <- c(
  "family|species|n|range|mean|brain_mass_mean_g",
  "Delphinidae|Orcinus orca|6|0.079-0.119|0.097|6,368",
  "Delphinidae|Pseudorca crassidens|4|0.098-0.130|0.115|4,249",
  "Delphinidae|Lissodelphis borealis|1|0.138|0.138|1,162",
  "Delphinidae|Steno bredanensis|2|0.116-0.162|0.139|1,539",
  "Delphinidae|Grampus griseus|2|0.122-0.186|0.154|1,865",
  "Delphinidae|Globicephala macrorhynchus|3|0.151-0.167|0.161|2,549",
  "Delphinidae|Tursiops truncatus|15|0.143-0.227|0.172|1,489",
  "Delphinidae|Lagenorhynchus obliquidens|3|0.159-0.198|0.176|1,122",
  "Delphinidae|Feresa attenuata|4|0.166-0.209|0.197|1,030",
  "Delphinidae|Delphinus delphis|7|0.140-0.289|0.207|735",
  "Delphinidae|Stenella attenuata|4|0.190-0.305|0.228|740",
  "Delphinidae|Cephalorhynchus commersonii|3|0.192-0.258|0.236|748",
  "Delphinidae|Stenella longirostris|3|0.239-0.310|0.272|575",
  "Kogiidae|Kogia breviceps|5|0.15-0.23|0.189|768",
  "Kogiidae|Kogia simus|1|0.23|0.230|625",
  "Monodontidae|Delphinapterus leucas|6|0.13-0.21|0.147|2,009",
  "Physeteridae|Physeter macrocephalus|1a|0.17|0.174|3,784",
  "Ziphiidae|Mesoplodon europaeus|1|0.24|0.238|971"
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
