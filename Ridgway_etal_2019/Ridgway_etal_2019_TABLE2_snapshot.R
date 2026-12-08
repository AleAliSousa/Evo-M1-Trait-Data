#!/usr/bin/env Rscript
# ============================================================================
# Ridgway_etal_2019_TABLE2_snapshot.R -- FROZEN SOURCE for item
#   Ridgway_etal_2019_TABLE2 (build HOWTO §7, snapshot method 5: hand
#   transcription typed as a verbatim printed-layout block).
#
# Source: Table 2 of Ridgway, Brownson, van Alstyne & Hauser (2019), journal
# p. 6 (PDF p. 7): "Neuron density by cortex layer." Average neuron counts
# (cells/mm3) in the anterior paralimbic lobule (APL) and supralimbic lobule
# (SLL) of four species, by cortical layer (I, II, IIIA, IIIB, V, VI), with
# the table's own per-area means ("Area Mean") and per-species layer means
# ("Layer Mean" rows). The number in parentheses in each species heading is
# the specimen's brain mass in grams.
#
# Born-digital source (open access, CC BY): typed from the article PDF's
# text layer and cross-checked against the rendered page; full agreement.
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
## layer I | II | IIIA | IIIB | V | VI | Area Mean (the table's own mean).
## "Layer Mean" is a printed row label of the table.
printed <- c(
  "species_heading|brain_area|L_I|L_II|L_IIIA|L_IIIB|L_V|L_VI|area_mean",
  "Delphinus delphis (Brain: 783g)|APL|2,970|343,613|18,008|11,630|14,256|10,598|16,846",
  "Delphinus delphis (Brain: 783g)|SLL|2,814|57,963|30,201|24,386|17,914|16,038|24,886",
  "Delphinus delphis (Brain: 783g)|Layer Mean|2,892|50,788|24,105|18,008|16,085|13,318|20,866",
  "Tursiops truncatus (Brain:1,559g)|APL|4,690|35,224|13,765|10,630|12,922|11,463|14,782",
  "Tursiops truncatus (Brain:1,559g)|SLL|1,876|43,144|21,728|17,508|15,632|14,325|19,036",
  "Tursiops truncatus (Brain:1,559g)|Layer Mean|3,283|39,184|17,747|14,069|14,277|12,894|16,909",
  "Ziphius cavirostris (Brain: 2,004g)|APL|938|23,448|9,379|8,910|9,848|10,786|10,552",
  "Ziphius cavirostris (Brain: 2,004g)|SLL|321|34,234|11,724|7,503|12,193|6,096|12,012",
  "Ziphius cavirostris (Brain: 2,004g)|Layer Mean|630|28,841|10,552|8,207|11,021|8,441|11,282",
  "Orcinus orca (Brain: 6,215g)|APL|285|31,889|13,131|10,183|11,255|7,503|12,374",
  "Orcinus orca (Brain: 6,215g)|SLL|703|42,441|22,510|23,213|16,648|15,476|20,165",
  "Orcinus orca (Brain: 6,215g)|Layer Mean|494|37,165|17,821|16,698|13,952|11,490|16,270"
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
