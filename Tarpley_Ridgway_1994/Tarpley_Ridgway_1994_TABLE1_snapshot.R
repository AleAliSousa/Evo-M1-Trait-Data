#!/usr/bin/env Rscript
# ============================================================================
# Tarpley_Ridgway_1994_TABLE1_snapshot.R -- FROZEN SOURCE for item
#   Tarpley_Ridgway_1994_TABLE1 (build HOWTO, snapshot method 5: hand
#   transcription typed as a verbatim printed-layout block).
#
# Source: Table 1 of Tarpley & Ridgway (1994), "Brain and body
# morphometrics", journal pp. 159-160 (PDF pp. 4-5): body length, body
# mass, brain mass, corpus callosum midsagittal area (CCA) and the CCA/BM
# ratio for 57 individual delphinid cetaceans of 13 species, grouped by
# species and sex. Footnotes as printed: "a Age index: j = juvenile;
# a = adult; o = old adult." and "b Estimated body mass." The estimated
# body masses carry the superscript b in the body-mass cell (typed here
# as e.g. "386b"). "-" is the printed dash for not recorded; the Feresa
# attenuata specimen SW8264B has age index printed "?".
#
# Scanned source (Karger publisher PDF): the text layer is poor OCR, so
# the values below were transcribed from the rendered page images at
# 300 dpi and cross-checked against the text layer; disagreements were
# resolved from the images (e.g. specimen code "1B7154", not the text
# layer's "IB7154"). Human visual check: pending human RA (see the item
# README).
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
## Columns: species heading as printed (with the printed specimen count) |
## sex group as printed | specimen code as printed | age index |
## body length (cm) | body mass (kg) | brain mass (g) | CC area (mm2) |
## CCA/BM ratio.
printed <- c(
  "species_heading|sex_group|code|age_index|body_length_cm|body_mass_kg|brain_mass_g|cc_area_mm2|cca_bm_ratio",
  "Cephalorhynchus commersonii (3)|Females|SWCc8329|a|147|42|833|160.2|0.192",
  "Cephalorhynchus commersonii (3)|Females|Cc91032|a|157|48|725|186.2|0.257",
  "Cephalorhynchus commersonii (3)|Males|SWCc9088|a|150|41|685|176.8|0.258",
  "Delphinus delphis (7)|Females|(Dd)SW0883|j|137|34|714|167.9|0.235",
  "Delphinus delphis (7)|Females|P76024|a|215|86|809|138.9|0.172",
  "Delphinus delphis (7)|Females|Dd110879|a|170|55|688|104.1|0.151",
  "Delphinus delphis (7)|Females|SW910723|a|188|69|749|139.5|0.186",
  "Delphinus delphis (7)|Males|Dd8448B|j|155|46|810|113.4|0.140",
  "Delphinus delphis (7)|Males|Dd8436B|a|191|81|620|171.9|0.277",
  "Delphinus delphis (7)|Males|Dd486M|a|195|91|757|218.9|0.289",
  "Feresa attenuata (4)|Males|C811|j|199|110|1,040|211.6|0.203",
  "Feresa attenuata (4)|Males|C803|j|190|-|987|206.2|0.209",
  "Feresa attenuata (4)|Males|C815|j|208|140|1,252|208.0|0.166",
  "Feresa attenuata (4)|Unknown Sex|SW8264B|?|-|-|841|175.1|0.208",
  "Globicephala macrorhynchus (3)|Females|KwGm0791|a|313|386b|2,466|405.3|0.164",
  "Globicephala macrorhynchus (3)|Males|Gm910412|a|420|-|2,449|369.2|0.151",
  "Globicephala macrorhynchus (3)|Males|Gm910413|a|430|-|2,733|456.6|0.167",
  "Grampus griseus (2)|Females|Gg9103|j|250|159|1,991|370.5|0.186",
  "Grampus griseus (2)|Females|Gg766F|o|288|282|1,738|212.2|0.122",
  "Lissodelphis borealis (1)|Females|SWLb2|a|204|73|1,162|160.0|0.138",
  "Lagenorhynchus obliquidens (3)|Females|SW84189|a|189|105|1,182|188.3|0.159",
  "Lagenorhynchus obliquidens (3)|Females|SW86051|a|220|130|1,253|248.0|0.198",
  "Lagenorhynchus obliquidens (3)|Males|Lo#1|j|158|46|931|159.2|0.171",
  "Orcinus orca (6)|Females|SW1077|a|582|2,409|6,215|742.1|0.119",
  "Orcinus orca (6)|Females|SW89079|a|536|2,090|5,667|446.7|0.079",
  "Orcinus orca (6)|Females|SWTX0951|a|516|2,077|6,299|507.1|0.081",
  "Orcinus orca (6)|Males|SW0683|o|618|2,677|6,052|593.1|0.098",
  "Orcinus orca (6)|Males|Oo8701|o|675|5,568|6,875|596.4|0.087",
  "Orcinus orca (6)|Males|SW88142|o|665|3,455|7,100|828.6|0.117",
  "Pseudorca crassidens (4)|Females|PS0487F|j|329|310|4,307|559.8|0.130",
  "Pseudorca crassidens (4)|Females|SWPc8729|a|379|536|4,739|462.5|0.098",
  "Pseudorca crassidens (4)|Females|SWPc8329|a|359|385|4,150|451.3|0.109",
  "Pseudorca crassidens (4)|Males|Pc739M|j|325|377|3,798|461.4|0.122",
  "Stenella attenuata (4)|Males|SWF289|a|213|-|805|245.5|0.305",
  "Stenella attenuata (4)|Males|SWF789|a|198|-|641|140.6|0.219",
  "Stenella attenuata (4)|Males|SWF489|a|180|-|748|142.4|0.190",
  "Stenella attenuata (4)|Males|SWF589|a|191|-|765|151.1|0.198",
  "Stenella longirostris (3)|Females|SWF1189|j|150|-|435|134.8|0.310",
  "Stenella longirostris (3)|Females|SWF389|a|185|-|514|136.5|0.266",
  "Stenella longirostris (3)|Males|SWF1289|a|160|-|775|185.6|0.239",
  "Steno bredanensis (2)|Females|Sb910525|a|228|91b|1,503|243.0|0.162",
  "Steno bredanensis (2)|Males|MM9119|a|213|91b|1,575|182.6|0.116",
  "Tursiops truncatus (15)|Females|Tt663F|j|214|131|1,404|214.1|0.152",
  "Tursiops truncatus (15)|Females|Tt654F|j|226|126|1,388|233.9|0.169",
  "Tursiops truncatus (15)|Females|1B7154|a|242|226|1,410|319.7|0.227",
  "Tursiops truncatus (15)|Females|Tt453F|o|227|140|1,112|191.1|0.172",
  "Tursiops truncatus (15)|Females|Tt20F|o|252|197|1,609|258.1|0.160",
  "Tursiops truncatus (15)|Males|TtGF9189|j|144|43|954|139.3|0.146",
  "Tursiops truncatus (15)|Males|Tt024M|a|234|158|1,382|274.5|0.199",
  "Tursiops truncatus (15)|Males|Tt743M|a|237|135|1,562|256.8|0.164",
  "Tursiops truncatus (15)|Males|Tt9006B|a|241|-|1,590|255.8|0.161",
  "Tursiops truncatus (15)|Males|Tt665M|j|242|136|1,487|252.7|0.170",
  "Tursiops truncatus (15)|Males|Tg90522|o|253|245|1,910|272.6|0.143",
  "Tursiops truncatus (15)|Males|Tt87012|a|259|186|1,630|269.2|0.165",
  "Tursiops truncatus (15)|Males|SWTt0587|o|260|190|1,509|291.3|0.193",
  "Tursiops truncatus (15)|Males|Tg624M|a|281|222|1,828|324.9|0.178",
  "Tursiops truncatus (15)|Males|MML9014|o|295|193|1,563|291.4|0.186"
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
