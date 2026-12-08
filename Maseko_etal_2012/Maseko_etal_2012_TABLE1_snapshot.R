## Maseko_etal_2012_TABLE1_snapshot.R -- writes the frozen snapshot of
## Table 1 (journal p. 663; PDF page 3) of Maseko et al. 2012.
##
## Snapshot HOWTO method 5 (hand transcription): the printed table is typed
## below VERBATIM, in printed layout (group heading rows kept as rows with
## empty value cells, exactly where they stand in the printed table; the
## four group-range rows keep their printed en-dash ranges; values exactly
## as printed). The script writes the block to the snapshot CSV once and
## then REFUSES to overwrite a differing frozen copy (freeze-guard,
## Heiss_etal_1985 / Jacobs_etal_2018 pattern).
## Transcribed from the PDF text layer and verified cell by cell against
## the rendered page image at 200 dpi by an AI assistant (Buddy) on
## 2026-12-07; the text layer and the page image agreed on every cell.
## Human visual check: pending human RA.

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
item_name <- table_name <- sub("_snapshot$", "", tools::file_path_sans_ext(basename(.sp)))  # = file name minus _snapshot (matches __ReadMe.xlsx)
setwd(folder)

snapshot_csv <- file.path(paper_dir, paste0(table_name, "_snapshot.csv"))

## ---- the printed table, verbatim -------------------------------------------
## Table 1. Brain mass, cerebellar volumes, and cerebellar quotients of the
## species analyzed in the current study. Columns: Species | Brain mass (g)
## | Cerebellar volume (mL) | Cerebellar quotient | Source.
## Sources of data (printed footnote): (1) this study; (2) Shoshani et al.
## (2006); (3) Stephan et al. (1981); (4) Baron et al. (1996);
## (5) Schwerdtfeger et al. (1984); (6) Marino et al. (2000).
## "For insectivores, microchiropterans, megachiropterans, and primates
## ranges are provided."
printed <- c(
  "Proboscideans,,,,",
  "Loxodonta africana (LA1),5145.00,946.36,1.78,1",
  "Loxodonta africana (LA2),5250.00,941.54,1.88,1",
  "Loxodonta africana (LA3),4835.00,902.30,1.66,1",
  "Loxodonta africana,4420.00,761.46,1.66,2",
  "Elephas maximus,5220.00,994.56,1.84,2",
  "Elephas maximus,5000.00,1036.00,2.00,2",
  "Elephas maximus,4550.00,888.89,1.88,2",
  "Insectivores (28 species),0.11–6.10,0.01–0.80,0.76–1.33,3",
  "Microchiropterans (222 species),0.80–2.59,0.01–0.53,1.09–2.15,4",
  "Megachiropterans (47 species),0.51–9.12,0.06–1.02,0.88–1.21,4",
  "Primates (46 species),1.78–1330.00,0.23–137.42,0.71–1.28,3",
  "Odontocete cetaceans,,,,",
  "Pontoporia blainvillei,220.00,34.61,1.41,5",
  "Inia geoffrensis,610.00,74.07,1.13,5",
  "Phocoena phocoena,486.00,66.85,1.26,1",
  "Phocoena phocoena,503.00,74.08,1.35,1",
  "Lagenorhynchus acutus,839.00,108.93,1.20,6",
  "Lagenorhynchus acutus,1057.80,141.05,1.24,6",
  "Lagenorhynchus acutus,1292.20,166.84,1.20,6",
  "Lagenorhynchus acutus,1305.30,172.30,1.23,6",
  "Delphinus delphis,664.09,92.66,1.28,6",
  "Delphinus delphis,726.83,107.14,1.36,6",
  "Delphinus delphis,730.69,116.80,1.47,6",
  "Delphinus delphis,755.79,131.27,1.60,6",
  "Delphinus delphis,779.92,120.66,1.43,6",
  "Delphinus delphis,780.89,125.48,1.48,6",
  "Delphinus delphis,783.78,116.80,1.37,6",
  "Delphinus delphis,805.02,123.55,1.42,6",
  "Delphinus delphis,845.56,114.87,1.25,6",
  "Delphinus delphis,990.35,136.10,1.27,6",
  "Tursiops truncatus,1323.36,223.94,1.58,6",
  "Tursiops truncatus,1361.00,208.49,1.43,6",
  "Tursiops truncatus,1395.75,215.25,1.44,6",
  "Tursiops truncatus,1408.30,183.40,1.22,6",
  "Tursiops truncatus,1430.50,214.29,1.40,6",
  "Tursiops truncatus,1453.67,218.15,1.40,6",
  "Tursiops truncatus,1456.56,217.18,1.39,6",
  "Tursiops truncatus,1471.04,215.25,1.37,6",
  "Tursiops truncatus,1500.97,273.17,1.70,6",
  "Tursiops truncatus,1503.86,224.90,1.40,6",
  "Tursiops truncatus,1548.26,213.32,1.29,6",
  "Tursiops truncatus,1552.12,197.88,1.19,6",
  "Tursiops truncatus,1561.78,213.32,1.28,6",
  "Tursiops truncatus,1568.53,256.76,1.53,6",
  "Tursiops truncatus,1572.39,230.70,1.37,6",
  "Tursiops truncatus,1614.87,250.00,1.45,6",
  "Tursiops truncatus,1632.24,222.01,1.27,6",
  "Tursiops truncatus,1664.09,248.07,1.40,6",
  "Tursiops truncatus,1716.22,288.61,1.58,6",
  "Tursiops truncatus,1783.78,264.48,1.39,6",
  "Tursiops truncatus,1843.63,290.54,1.48,6"
)

snap <- utils::read.csv(text = paste(c("Species,Brain mass (g),Cerebellar volume (mL),Cerebellar quotient,Source", printed), collapse = "\n"),
                        colClasses = "character", check.names = FALSE)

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
