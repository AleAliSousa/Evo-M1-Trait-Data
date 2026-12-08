#!/usr/bin/env Rscript
# ============================================================================
# Ridgway_etal_2019_TABLE3_snapshot.R -- FROZEN SOURCE for item
#   Ridgway_etal_2019_TABLE3 (build HOWTO §7, snapshot method 5: hand
#   transcription typed as a verbatim printed-layout block).
#
# Source: Table 3 of Ridgway, Brownson, van Alstyne & Hauser (2019), journal
# p. 6 (PDF p. 7): "Glia density by cortex layer." Average glial counts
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
  "Delphinus delphis (Brain: 783g)|APL|48,944|36,733|39,215|47,852|47,852|48,149|44,791",
  "Delphinus delphis (Brain: 783g)|SLL|40,902|37,130|33,357|36,633|41,796|40,009|38,305",
  "Delphinus delphis (Brain: 783g)|Layer Mean|44,923|36,932|36,286|42,243|44,824|44,079|41,548",
  "Tursiops truncatus (Brain: 1,559g)|APL|26,859|32,274|30,108|36,390|28,808|36,173|31,769",
  "Tursiops truncatus (Brain: 1,559g)|SLL|32,991|29,875|32,807|34,274|41,422|36,473|34,640",
  "Tursiops truncatus (Brain: 1,559g)|Layer Mean|29,925|31,075|31,458|35,332|35,115|36,323|33,205",
  "Ziphius cavirostris (Brain: 2,004g)|APL|35,144|32,166|36,931|29,783|43,483|47,057|37,427",
  "Ziphius cavirostris (Brain: 2,004g)|SLL|28,592|22,040|35,144|44,079|33,357|42,292|34,251",
  "Ziphius cavirostris (Brain: 2,004g)|Layer Mean|31,868|27,103|36,038|36,931|38,420|44,675|35,839",
  "Orcinus orca (Brain: 6,215g)|APL|29,188|29,485|25,018|21,146|22,933|22,933|25,117",
  "Orcinus orca (Brain: 6,215g)|SLL|34,846|26,507|27,401|28,592|30,677|29,783|29,634",
  "Orcinus orca (Brain: 6,215g)|Layer Mean|32,017|27,996|26,210|24,869|26,805|26,358|27,376"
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
