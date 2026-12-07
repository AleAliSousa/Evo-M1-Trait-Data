# Heiss_etal_1984_TABLE4_snapshot.R ------------------------------------------
#
# Builds the frozen snapshot of TABLE 4 of Heiss, Pawlik, Herholz, Wagner,
# Goldner & Wienhard (1984), Journal of Cerebral Blood Flow and Metabolism
# 4: 212-223.
#
#   Heiss_etal_1984_TABLE4_snapshot.csv    TABLE 4, p. 221 (PDF page 10)
#
# TABLE 4 is the paper's comparison table: for each of the 22 regions it
# prints the present study's autoradiographic CMRglu (mean / coefficient of
# variation, recalculated from TABLE 3) beside the values of nine earlier
# studies. It is a secondary (compilation) item; only its first column is
# the authors' own data.
#
# The values below are a HAND TRANSCRIPTION read from a 300-dpi render of
# PDF page 10 (__HOWTO_make_a_snapshot.md method 5). The PDF text layer was
# read afterwards as a second reading; it agreed on every legible TABLE 4
# value. This script writes the frozen file and refuses to overwrite a
# frozen copy that differs. The build script READS that file.
#
# Fidelity decisions:
#  * One snapshot row per printed row: title row, caption row, header row,
#    22 region rows, footnote row = 26 rows x 11 columns.
#  * Cells are kept exactly as printed, "mean/CV" strings included. Blank
#    cells (the study did not report that region) stay blank. Two printed
#    non-values are kept verbatim: Reivich et al. (1979) prints "-"
#    (an em dash) for the CV of Cerebellar cortex and Temporal cortex, and
#    Alavi et al. (1981) prints "?" for every CV it reports.
#  * Region labels printed on two lines are kept on one line, as in TABLE 3.
#
# Transcribed by an AI assistant (Buddy) on 2026-12-06 from page renders.
# ---------------------------------------------------------------------------

.sp <- local({
  me <- "Heiss_etal_1984_TABLE4_snapshot.R"
  ## 1) Sourced with source references kept (source() / RStudio Source):
  ##    the innermost calling expression that carries a srcfile wins.
  for (k in rev(seq_len(sys.nframe()))) {
    sr <- get0("srcref", envir = sys.frame(k), inherits = FALSE)
    if (!is.null(sr)) {
      sf <- attr(sr, "srcfile")
      if (!is.null(sf) && !is.null(sf$filename) &&
          identical(basename(sf$filename), me))
        return(normalizePath(sf$filename))
    }
  }
  ## 2) Rscript direct run: --file= names this script.
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) {
    f0 <- sub("^--file=", "", a[1])
    if (identical(basename(f0), me)) return(normalizePath(f0))
  }
  ## 3) sys.source() by the dataset builder: its call names the file
  ##    (a literal path or a variable holding one).
  calls <- sys.calls()
  for (k in rev(seq_along(calls))) {
    cl <- calls[[k]]
    if (!is.call(cl) || !identical(deparse(cl[[1L]]), "sys.source")) next
    f <- tryCatch(eval(cl[[2L]], envir = sys.frame(k)), error = function(e) NULL)
    if (is.null(f) || !is.character(f)) f <- cl[[2L]]
    if (is.character(f) && length(f) == 1L && nzchar(f) &&
        identical(basename(f), me))
      return(normalizePath(f))
  }
  ## 4) RStudio: the editor's active document.
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p) && identical(basename(p), me)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and click Source (save first).", call. = FALSE)
})
folder <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))   # Heiss_etal_1984_TABLE4_snapshot

## ---- printed block: one line per row, cells separated by "|" ----------------
## Columns: Region | Present study | Reivich 1979 | Kuhl 1980 | Alavi 1981 |
##          Mazziotta 1981 | Kuhl 1982 | Hawkins 1983 | Rapoport 1983 |
##          Rougemont 1983 | Schwartz 1983

printed_Table4 <- "
TABLE 4||||||||||
Regional cerebral metabolic rates for glucose (CMRglu) in normal human subjects. Comparison of autoradiographic CMRglu values from present study with those in the literature||||||||||
|Present study|Reivich et al.\\n(1979)|Kuhl et al.\\n(1980)|Alavi et al.\\n(1981)|Mazziotta et al.\\n(1981)|Kuhl et al.\\n(1982)|Hawkins et al.\\n(1983)|Rapoport et al.\\n(1983)|Rougemont et al.\\n(1983)|Schwartz et al.\\n(1983)
Cerebellar cortex|28.6/19.2|32.1/—|||23.4/4.4|||||22.8/20.5
Dentate nucleus|29.0/19.8|||||||||
Vermis|28.8/14.8|||||||||
Pons|18.8/33.8|||||||||
Midbrain|22.7/28.0|||||||||
Cerebral peduncle|21.4/19.5|||||||||
Thalamus|36.9/23.6|41.2/26.0|||36.6/19.2|33.4/20.9|24.3/15.2|30.7/26.2|31.5/31.5|28.4/25.0
Lentiform nucleus|41.6/23.5|35.6/7.2|||45.2/20.0||36.9/22.8||38.5/14.1|33.3/14.0
Caudate nucleus|40.0/20.7|38.0/7.8|37.2/8.3||39.8/23.5|34.7/21.2|35.5/18.9|30.7/24.2|36.6/20.8|30.0/19.6
Frontal white matter|18.4/26.0|20.2/49.3|23.1/24.0||||||||
Temporal white matter|19.2/20.5|||||||||
Occipital white matter|16.6/29.3|23.5/15.6|19.5/16.0||||||||
Oval center|15.7/19.8|20.6/6.5|18.2/18.0||29.0/26.2|15.5/24.6|21.9/28.3|15.2/24.3||14.8/21.4
Cingulate gyrus|41.8/14.5||||43.2/27.1|||36.1/21.4||34.4/21.6
Hippocampal structures|28.3/21.9|33.5/4.4||||||24.5/28.9||24.9/28.1
Frontomesial cortex|39.6/15.8|46.0/2.4||||||31.5/25.9|40.4/25.2|30.5/23.8
Frontolateral cortex|40.6/16.8|47.0/4.8|37.7/13.5|26.4/?|43.0/24.2|32.7/26.3||33.6/24.5|33.3/20.3|32.2/22.9
Insular cortex|39.2/17.2|||||||||32.5/21.5
Temporal cortex|33.0/18.6|45.1/—|38.0/6.6|28.3/?|44.1/26.0|34.2/24.2||27.9/23.2|39.2/22.3|23.5/24.7
Parietal cortex|36.0/12.3|37.9/16.9|35.7/12.9|29.1/?|43.1/22.7|33.0/24.7||31.4/23.9|42.1/16.4|30.3/21.2
Occipital cortex|31.8/21.9||35.6/14.4|22.0/?|37.1/24.4|28.7/25.7||26.6/29.2||24.1/21.1
Primary visual cortex|42.6/16.8|57.0/13.4|43.7/11.7|33.2/?|46.6/23.7|40.8/23.2||33.4/21.4|46.6/25.3|30.9/18.9
Values are means (µmol/100 g/min)/coefficient of variations (%).||||||||||
"

to_grid <- function(txt, ncol) {
  g <- do.call(rbind, lapply(strsplit(trimws(txt), "\n", fixed = TRUE)[[1]], function(line) {
    x <- strsplit(line, "|", fixed = TRUE)[[1]]
    length(x) <- ncol
    x
  }))
  g[is.na(g)] <- ""
  g[] <- gsub("\\n", "\n", g, fixed = TRUE)
  g
}

grid_T4 <- to_grid(printed_Table4, 11L)

## Structural guards: title + caption + header + 22 region rows + footnote.
stopifnot(nrow(grid_T4) == 3L + 22L + 1L, ncol(grid_T4) == 11L,
          sum(nzchar(grid_T4[4:25, 1])) == 22L,
          sum(nzchar(grid_T4[4:25, 2])) == 22L)   # Present study reports every region

freeze <- function(grid, file) {
  if (file.exists(file)) {
    old <- as.matrix(utils::read.csv(file, header = FALSE, colClasses = "character",
                              na.strings = character(0), check.names = FALSE,
                              encoding = "UTF-8"))
    dimnames(old) <- NULL
    new <- grid; dimnames(new) <- NULL
    if (!identical(dim(old), dim(new)) || !identical(old, new))
      stop(basename(file), ": the frozen snapshot on disk differs from the block in this ",
           "script. Refusing to overwrite. Reconcile the difference against the PDF and ",
           "move the superseded file to archive/ before re-running.", call. = FALSE)
    message(basename(file), ": frozen snapshot already on disk and identical; nothing written.")
  } else {
    utils::write.table(grid, file, sep = ",", row.names = FALSE, col.names = FALSE,
                qmethod = "double", fileEncoding = "UTF-8")
    message(basename(file), ": wrote ", nrow(grid), " rows x ", ncol(grid), " cols")
  }
}

freeze(grid_T4, file.path(folder, paste0(sub("_snapshot$", "", item_name), "_snapshot.csv")))
