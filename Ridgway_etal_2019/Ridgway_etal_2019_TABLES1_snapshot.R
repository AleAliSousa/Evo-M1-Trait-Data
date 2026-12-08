#!/usr/bin/env Rscript
# ============================================================================
# Ridgway_etal_2019_TABLES1_snapshot.R -- FROZEN SOURCE for item
#   Ridgway_etal_2019_TABLES1 (build HOWTO §7, snapshot method 5: the
#   supplementary Word table transcribed as a verbatim printed-layout block).
#
# Source: S1 Table of Ridgway, Brownson, van Alstyne & Hauser (2019),
# supplementary file pone.0226206.s001.docx (filed in this folder):
# "Values from the current studies compared to published values." One row per
# species/sample, columns: Family | Species | NDAVG | GDAVG | SACx | TCx |
# NTotal | MBrain | MCGM | MCb | MBody | Source, where (caption):
#   NDAVG = average neuron density of the neocortex (cells/mm3);
#   GDAVG = average glial cell density of the neocortex (cells/mm3);
#   SACx = cortical surface area (cm2); TCx = cortical thickness (mm);
#   NTOTAL = total number of neurons in the neocortex (x10^9);
#   MBrain = brain mass (g); MCGM = cortical gray matter mass (g);
#   MCb = cerebellum mass (g); MBody = body mass (kg).
# Marks as printed: "-" = no value; "AVG" suffix = averaged adult data from a
# previous publication [37]; "*" after the species code = neonatal specimen;
# triangle mark on some SACx values = estimates based on other previously
# measured brains of similar mass [37]; "(as)"/"(ps)" after the Mn NDAVG =
# anterior / posterior supracallosal sector values (the Mn row carries two
# NDAVG values on two printed lines; both are frozen here as two rows).
# Source codes: "auth" = measurements by the authors of this study; bracketed
# numbers are the paper's reference list. Family and species are printed as
# abbreviations; the expansions (caption legend) are applied by the reader:
#   Bal. Balaenopteridae, Mon. Monodontidae, Phoc. Phocoenidae,
#   Ziph. Ziphiidae, Kog. Kogiidae, Delph. Delphinidae, Hom. Hominidae;
#   Bp Balaenoptera physalus, Mn Megaptera novaeangliae,
#   Dl Delphinapterus leucas, Pp Phocoena phocoena, Zc Ziphius cavirostris,
#   Kb Kogia breviceps, Pc Pseudorca crassidens, Dd Delphinus delphis,
#   Tt Tursiops truncatus, Oo Orcinus orca, Gm Globicephala melas,
#   Hs Homo sapiens.
# The docx table's merged Family cells are carried down here (each row
# states its family). Cross-checks: the five "auth" rows agree with the
# paper's Tables 1-3 (brain masses and layer-mean densities) and with the
# Fig. 3/4 values quoted in the text.
#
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
printed <- c(
  "family|species|NDAVG|GDAVG|SACx|TCx|NTotal|MBrain|MCGM|MCb|MBody|source",
  "Bal.|Bp|6,800|-|-|-|-|6,856AVG|-|-|39,365AVG|[38]",
  "Bal.|Mn|8,325 (as)|-|-|2.08|-|5,869AVG|-|-|36,797AVG|[31]",
  "Bal.|Mn|8,357 (ps)|-|-|-|-|-|-|-|-|[31]",
  "Mon.|Dl|12,332|-|-|-|-|1,505|-|-|560AVG|[31]",
  "Phoc.|Pp|18,350|-|-|1.6|-|506AVG|-|-|57.5AVG|[44]",
  "Phoc.|Pp|13,223|-|1,300|1.6|2.75|500|215|-|-|[36, 87]",
  "Ziph.|Zc|11,282|35,839|3,996|2.01|9.1|2,004|832|220|2,273|auth",
  "Kog.|Kb|10,883|-|1,295|1.43|2.02|596|188|57|151|[37]",
  "Delph.|Pc|16,597|-|7,392▲|-|-|4,307|-|-|483AVG|[36]",
  "Delph.|Dd|20,866|41,548|1,980|1.7|6.7|783|321|136|75|auth",
  "Delph.|Tt|16,909|33,205|3,802|1.64|12.7|1,559|646|273|186|auth",
  "Delph.|Tt|23,000|-|3,110▲|1.64|11.7|-|528|-|-|[40]",
  "Delph.|Tt*|48,700|77,300|1,904▲|1.64|15.2|637|323|100|12|[40]",
  "Delph.|Oo*|21,503|37,030|8,032|1.85|31.9|3,292|1,539|398|148|auth",
  "Delph.|Oo|16,270|27,376|14,307|1.85|43.1|6,215|2,742|753|2,409|auth",
  "Delph.|Gm|-|-|7,503▲|-|37.2|3,499AVG|-|-|1,369AVG|[45]",
  "Hom.|Hs|13,520|49,230|2,000|2.5|16.3|1,508|518|154|75|[88]"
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
