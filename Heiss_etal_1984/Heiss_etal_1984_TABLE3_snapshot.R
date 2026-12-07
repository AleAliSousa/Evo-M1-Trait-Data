# Heiss_etal_1984_TABLE3_snapshot.R ------------------------------------------
#
# Builds the frozen snapshot of TABLE 3 of Heiss, Pawlik, Herholz, Wagner,
# Goldner & Wienhard (1984), Journal of Cerebral Blood Flow and Metabolism
# 4: 212-223.
#
#   Heiss_etal_1984_TABLE3_snapshot.csv    TABLE 3, p. 220 (PDF page 9)
#
# The values below are a HAND TRANSCRIPTION read from a 300-dpi render of
# PDF page 9 (__HOWTO_make_a_snapshot.md method 5, the Heiss_etal_1985
# printed-layout-block pattern), with the significance columns re-read at
# 600 dpi. The PDF's own text layer garbles much of this table (rotated and
# substituted glyphs) and was used only as a partial second reading where
# legible. This script writes the frozen file and refuses to overwrite a
# frozen copy that differs. The build script READS that file.
#
# Fidelity decisions:
#  * One snapshot row per printed row: 4 header rows + 43 region rows (21
#    bilateral regions x R/L + the midline Vermis) + 1 footnote row = 48.
#  * Region-level cells (Size, No. regions, Both sides, 95% CL, Av. CV,
#    Av. difference, autoradiographic mean and CV, both p values) sit on the
#    region's first (R) row, blank on the L row; on the Vermis' M row.
#  * Region labels are printed on one or two lines; they are kept on one
#    line here ("Frontal white matter"), as the page's line break is a
#    typesetting wrap, not two entries. (In TABLE 1 the "(n)" sits on its
#    own printed line and is kept there with "\\n".)
#  * The significance columns print three forms, all kept verbatim:
#    "(>0.1)" for a non-significant result the text calls a tendency,
#    "<0.05"-style bounds, two exact values in parentheses ("(=0.066)",
#    "(=0.079)"), and "much less than" printed with a doubled less-than
#    glyph, written here as "<<0.001" (Occipital white matter, Frontolateral
#    cortex and Occipital cortex, Variances column) where other cells print
#    a single "<0.001".
#
# Transcribed by an AI assistant (Buddy) on 2026-12-06 from page renders.
# ---------------------------------------------------------------------------

.sp <- local({
  me <- "Heiss_etal_1984_TABLE3_snapshot.R"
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
item_name <- tools::file_path_sans_ext(basename(.sp))   # Heiss_etal_1984_TABLE3_snapshot

## ---- printed block: one line per row, cells separated by "|" ----------------
## Columns: Region | Size | No. regions | Side | kinetic Either side |
##          kinetic Both sides | 95% CL | Av. CV | Av. difference |
##          autoradiographic mean | Av. CV (auto) | p Means | p Variances

printed_Table3 <- "
TABLE 3||||||||||||
Regional cerebral metabolic rates for glucose (CMRglu) in normal human subjects-kinetic approach||||||||||||
|||Side|CMRglu kinetic\\n(µmol/100 g/min)|||Av. difference between sides\\n(mean ± SD)\\n(% of larger value)|CMRglu autoradiographic\\n(mean)\\n(µmol/100 g/min)|Av. CV\\n(%)|Significance of differences between CMRglu kinetic and CMRglu autoradiographic (p value)|
Region|Size\\n(mean ± SD)\\n(cm3)|No. regions of interest evaluated||Either side\\n(mean ± SD)|Both sides\\n(mean)|95% CL of mean|Av. CV\\n(%)||||Means|Variances
Cerebellar cortex|19.2 ± 5.74|30|R|29.0 ± 3.88|28.6|27.1-30.1|13.9|5.2 ± 5.69|28.6|19.2|(>0.1)|<0.001
|||L|28.2 ± 4.15||||||||
Dentate nucleus|2.1 ± 1.07|23|R|29.3 ± 4.71|29.2|27.5-30.9|13.6|11.4 ± 7.96|29.0|19.8|(>0.1)|<0.002
|||L|29.1 ± 3.35||||||||
Vermis|3.6 ± 1.66|11|M|27.6 ± 2.02|27.6|26.3-29.0|7.3||28.8|14.8|(>0.1)|<0.001
Pons|2.7 ± 0.99|18|R|22.8 ± 4.67|22.1|19.8-24.3|20.4|13.4 ± 7.10|18.8|33.8|<0.05|<0.02
|||L|21.3 ± 4.45||||||||
Midbrain|4.3 ± 1.20|24|R|26.0 ± 6.78|26.0|23.4-28.5|22.9|13.0 ± 8.57|22.7|28.0|<0.01|(>0.1)
|||L|25.9 ± 5.28||||||||
Cerebral peduncle|2.3 ± 0.80|14|R|20.5 ± 4.09|19.2|16.8-21.5|19.1|15.2 ± 9.25|21.4|19.5|<0.05|<0.05
|||L|17.9 ± 2.96||||||||
Thalamus|4.0 ± 1.13|14|R|37.0 ± 7.90|36.8|32.4-41.2|20.7|5.9 ± 3.88|36.9|23.6|(>0.1)|<0.02
|||L|36.7 ± 7.93||||||||
Lentiform nucleus|3.9 ± 1.00|22|R|41.8 ± 7.68|40.8|37.5-44.1|18.3|8.5 ± 7.37|41.6|23.5|(>0.1)|<0.005
|||L|39.8 ± 7.44||||||||
Caudate nucleus|2.4 ± 1.19|23|R|41.9 ± 6.65|40.9|37.8-44.0|17.5|10.2 ± 6.61|40.0|20.7|(>0.1)|<0.02
|||L|39.9 ± 7.79||||||||
Frontal white matter|14.5 ± 4.10|48|R|19.0 ± 3.71|18.9|17.9-19.9|17.7|12.1 ± 10.67|18.4|26.0|(>0.1)|<0.001
|||L|18.8 ± 3.03||||||||
Temporal white matter|5.5 ± 2.84|20|R|17.8 ± 4.11|17.8|16.3-19.3|18.4|16.9 ± 9.60|19.2|20.5|(>0.1)|(>0.1)
|||L|17.8 ± 2.41||||||||
Occipital white matter|15.2 ± 7.15|26|R|16.8 ± 3.19|17.0|16.0-17.9|14.4|15.7 ± 10.19|16.6|29.3|(>0.1)|<<0.001
|||L|17.1 ± 1.51||||||||
Oval center|20.8 ± 8.15|24|R|17.5 ± 2.65|17.5|16.4-18.5|13.9|4.3 ± 3.21|15.7|19.8|<0.005|<0.01
|||L|17.4 ± 2.29||||||||
Cingulate gyrus|10.3 ± 3.85|38|R|40.8 ± 5.21|41.0|39.2-42.8|13.6|6.0 ± 5.47|41.8|14.5|(>0.1)|<0.02
|||L|41.1 ± 6.03||||||||
Hippocampal structures|7.3 ± 3.54|28|R|30.1 ± 5.28|29.9|27.8-32.0|18.1|8.0 ± 5.89|28.3|21.9|(>0.1)|<0.05
|||L|29.7 ± 5.74||||||||
Frontomesial cortex|22.8 ± 3.28|72|R|39.3 ± 5.40|39.4|38.2-40.7|13.4|6.9 ± 4.56|39.6|15.8|(>0.1)|(>0.1)
|||L|39.5 ± 5.24||||||||
Frontolateral cortex|41.4 ± 6.55|66|R|41.6 ± 5.95|41.1|39.7-42.5|13.7|3.8 ± 2.81|40.6|16.8|(>0.1)|<<0.001
|||L|40.6 ± 5.31||||||||
Insular cortex|14.7 ± 4.05|30|R|39.1 ± 5.61|39.5|37.4-41.5|14.1|6.3 ± 4.94|39.2|17.2|(>0.1)|<0.001
|||L|39.8 ± 5.67||||||||
Temporal cortex|32.7 ± 8.78|52|R|35.0 ± 5.67|34.4|33.0-35.8|15.1|5.6 ± 3.31|33.0|18.6|<0.05|<0.001
|||L|33.9 ± 4.72||||||||
Parietal cortex|23.3 ± 5.88|32|R|37.7 ± 4.05|37.2|35.8-38.6|10.4|4.7 ± 3.85|36.0|12.3|<0.05|<0.05
|||L|36.6 ± 3.77||||||||
Occipital cortex|24.3 ± 6.28|58|R|33.5 ± 5.59|33.0|31.5-34.5|17.3|6.2 ± 3.51|31.8|21.9|(=0.066)|<<0.001
|||L|32.6 ± 5.88||||||||
Primary visual cortex|7.7 ± 2.16|35|R|41.0 ± 5.94|40.1|38.0-42.2|15.1|8.5 ± 5.91|42.6|16.8|(=0.079)|<0.001
|||L|39.2 ± 6.18||||||||
CL, confidence limits; CV, coefficient of variation.||||||||||||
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

grid_T3 <- to_grid(printed_Table3, 13L)

## Structural guards: 4 header rows + 43 region rows + 1 footnote row.
stopifnot(nrow(grid_T3) == 4L + 43L + 1L, ncol(grid_T3) == 13L,
          sum(nzchar(grid_T3[5:47, 1])) == 22L,
          sum(grid_T3[5:47, 4] == "R") == 21L, sum(grid_T3[5:47, 4] == "L") == 21L,
          sum(grid_T3[5:47, 4] == "M") == 1L)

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

freeze(grid_T3, file.path(folder, paste0(sub("_snapshot$", "", item_name), "_snapshot.csv")))
