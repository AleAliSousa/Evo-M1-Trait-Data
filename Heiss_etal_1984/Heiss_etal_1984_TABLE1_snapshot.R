# Heiss_etal_1984_TABLE1_snapshot.R ------------------------------------------
#
# Builds the frozen snapshot of TABLE 1 of Heiss, Pawlik, Herholz, Wagner,
# Goldner & Wienhard (1984) "Regional Kinetic Constants and Cerebral Metabolic
# Rate for Glucose in Normal Human Volunteers Determined by Dynamic Positron
# Emission Tomography of [18F]-2-Fluoro-2-deoxy-D-glucose", Journal of
# Cerebral Blood Flow and Metabolism 4: 212-223.
#
#   Heiss_etal_1984_TABLE1_snapshot.csv    TABLE 1, pp. 216-217 (PDF pages 5-6)
#
# TABLE 1 is printed across two pages: p. 216 carries the k1 block and the
# k2 Mean +/- SD and Mean of both sides columns; p. 217 ("TABLE 1-Continued")
# carries the k2 95% CL / Av. CV / Av. difference columns and the whole k3
# block. The snapshot joins the two pages into one grid of 17 columns in
# printed order (Region, Side, then five columns per rate constant).
#
# The source PDF in this folder (Heiss_etal_1984_article.pdf) is a born-digital
# publisher PDF, but its text layer garbles parts of Tables 3-4 and was NOT
# used as the source here: the values below are a HAND TRANSCRIPTION read from
# 300-dpi renders of PDF pages 5-6 (__HOWTO_make_a_snapshot.md method 5, the
# Heiss_etal_1985 printed-layout-block pattern), with ambiguous cells re-read
# at 600 dpi. The PDF text layer was read only afterwards as an independent
# second reading; it agreed with the transcription on every TABLE 1 value.
# This script writes the frozen file and refuses to overwrite a frozen copy
# that differs. The build script READS that file. No cleaning happens here.
#
# Fidelity decisions (all reversible from the frozen file):
#  * One snapshot row per printed row: 4 header rows + 43 region rows (21
#    bilateral regions x R/L + the midline Vermis) + 2 footnote rows = 49.
#  * The region's "(n)" is kept inside the Region cell on a second line
#    ("\\n"), exactly as printed.
#  * Statistics that span the R and L lines (Mean of both sides, 95% CL,
#    Av. CV, Av. difference) sit on the region's first (R) row, blank on the
#    L row; for the Vermis they sit on its single M row.
#  * Two printed anomalies are kept exactly as printed:
#    - Cerebellar cortex, k2, L side: SD printed "0.1277" (ten times the
#      R side's 0.01375; presumably a misprint for 0.01277).
#    - Occipital white matter, k3, 95% CL printed "0.0381 +/- 0.0490" with a
#      plus-minus sign where every other CL cell prints a range dash.
#  * Subscript digits in k1/k2/k3 are written as plain "k1", "k2", "k3".
#
# Transcribed by an AI assistant (Buddy) on 2026-12-06 from page renders.
# ---------------------------------------------------------------------------

.sp <- local({
  me <- "Heiss_etal_1984_TABLE1_snapshot.R"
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
item_name <- tools::file_path_sans_ext(basename(.sp))   # Heiss_etal_1984_TABLE1_snapshot

## ---- printed block: one line per row, cells separated by "|" ----------------
## "\\n" inside a field is a printed line break WITHIN one cell.
## Columns: Region | Side | k1 Mean+-SD | k1 both | k1 CL | k1 CV | k1 diff |
##          k2 Mean+-SD | k2 both | k2 CL | k2 CV | k2 diff |
##          k3 Mean+-SD | k3 both | k3 CL | k3 CV | k3 diff

printed_Table1 <- "
TABLE 1||||||||||||||||
Regional rate constants of Sokoloff model^a in normal human subjects||||||||||||||||
||k1|||||k2|||||k3||||
Region\\n(n)|Side|Mean ± SD\\n(min-1)|Mean of both sides\\n(min-1)|95% CL of mean (min-1)|Av. CV\\n(%)|Av. difference between sides\\n(mean ± SD)\\n(% of larger value)|Mean ± SD\\n(min-1)|Mean of both sides\\n(min-1)|95% CL of mean (min-1)|Av. CV\\n(%)|Av. difference between sides\\n(mean ± SD)\\n(% of larger value)|Mean ± SD\\n(min-1)|Mean of both sides\\n(min-1)|95% CL of mean (min-1)|Av. CV\\n(%)|Av. difference between sides\\n(mean ± SD)\\n(% of larger value)
Cerebellar cortex\\n(30)|R|0.0911 ± 0.01313|0.0906|0.0859-0.0954|14.1|3.4 ± 2.72|0.1421 ± 0.01375|0.1418|0.1370-0.1467|9.2|4.4 ± 3.45|0.0468 ± 0.00547|0.0460|0.0437-0.0483|13.5|7.6 ± 8.43
|L|0.0902 ± 0.01292|||||0.1416 ± 0.1277|||||0.0452 ± 0.00693||||
Dentate nucleus\\n(23)|R|0.0896 ± 0.02108|0.0901|0.0825-0.0977|19.5|8.8 ± 5.60|0.1462 ± 0.02204|0.1472|0.1393-0.1551|12.3|13.5 ± 8.67|0.0519 ± 0.01335|0.0509|0.0457-0.0562|23.8|24.1 ± 15.23
|L|0.0906 ± 0.01467|||||0.1481 ± 0.01472|||||0.0500 ± 0.01143||||
Vermis\\n(11)|M|0.0939 ± 0.01000|0.0939|0.0872-0.1006|10.6||0.1423 ± 0.01583|0.1423|0.1317-0.1530|11.1||0.0414 ± 0.00377|0.0414|0.0388-0.0439|9.1|
Pons\\n(18)|R|0.0674 ± 0.01177|0.0653|0.0599-0.0706|16.4|10.6 ± 6.85|0.1329 ± 0.02859|0.1312|0.1203-0.1421|16.7|15.3 ± 13.43|0.0490 ± 0.01438|0.0483|0.0412-0.0553|29.3|32.7 ± 9.99
|L|0.0631 ± 0.00976|||||0.1295 ± 0.01403|||||0.0475 ± 0.01473||||
Midbrain\\n(24)|R|0.0711 ± 0.01024|0.0729|0.0688-0.0770|13.4|8.6 ± 4.82|0.1370 ± 0.01989|0.1412|0.1327-0.1497|14.3|15.6 ± 7.44|0.0561 ± 0.02022|0.0545|0.0478-0.0612|29.1|26.2 ± 12.02
|L|0.0746 ± 0.00937|||||0.1454 ± 0.02031|||||0.0530 ± 0.01064||||
Cerebral peduncle\\n(14)|R|0.0671 ± 0.01083|0.0667|0.0608-0.0725|13.8|5.4 ± 4.36|0.1481 ± 0.02958|0.1351|0.1180-0.1522|19.9|18.5 ± 17.32|0.0487 ± 0.02198|0.0409|0.0296-0.0522|43.5|27.2 ± 22.96
|L|0.0662 ± 0.00830|||||0.1220 ± 0.01765|||||0.0332 ± 0.00831||||
Thalamus\\n(14)|R|0.0905 ± 0.01131|0.0886|0.0828-0.0944|11.4|5.0 ± 2.76|0.1338 ± 0.01272|0.1329|0.1268-0.1391|8.0|5.5 ± 4.40|0.0624 ± 0.01297|0.0638|0.0557-0.0720|22.0|13.0 ± 7.31
|L|0.0867 ± 0.00923|||||0.1321 ± 0.00901|||||0.0652 ± 0.01596||||
Lentiform nucleus\\n(22)|R|0.0953 ± 0.01989|0.0917|0.0837-0.0997|19.7|7.6 ± 5.30|0.1423 ± 0.01709|0.1382|0.1317-0.1447|10.6|11.5 ± 10.07|0.0748 ± 0.01676|0.0752|0.0660-0.0843|27.4|18.6 ± 14.98
|L|0.0881 ± 0.01616|||||0.1341 ± 0.01102|||||0.0755 ± 0.02475||||
Caudate nucleus\\n(23)|R|0.0896 ± 0.01497|0.0880|0.0814-0.0946|17.4|6.0 ± 4.36|0.1378 ± 0.01996|0.1378|0.1285-0.1472|15.7|12.2 ± 12.27|0.0837 ± 0.02490|0.0822|0.0711-0.0933|31.2|17.1 ± 14.59
|L|0.0865 ± 0.01606|||||0.1379 ± 0.02406|||||0.0808 ± 0.02732||||
Frontal white matter\\n(48)|R|0.0526 ± 0.01218|0.0527|0.0491-0.0562|23.1|8.4 ± 6.05|0.1202 ± 0.01838|0.1213|0.1162-0.1263|14.3|12.4 ± 9.60|0.0503 ± 0.01699|0.0508|0.0456-0.0560|35.2|25.3 ± 18.39
|L|0.0528 ± 0.01243|||||0.1223 ± 0.01652|||||0.0512 ± 0.01906||||
Temporal white matter\\n(20)|R|0.0577 ± 0.01137|0.0590|0.0542-0.0638|17.5|9.4 ± 7.13|0.1171 ± 0.01439|0.1198|0.1126-0.1270|12.8|9.5 ± 6.54|0.0406 ± 0.02907|0.0386|0.0317-0.0456|38.4|30.3 ± 13.88
|L|0.0603 ± 0.00954|||||0.1225 ± 0.01651|||||0.0367 ± 0.00725||||
Occipital white matter\\n(26)|R|0.0556 ± 0.01285|0.0544|0.0491-0.0597|24.0|9.3 ± 6.17|0.1274 ± 0.01931|0.1271|0.1203-0.1339|13.2|12.3 ± 6.50|0.0417 ± 0.01194|0.0436|0.0381 ± 0.0490|31.1|23.9 ± 15.71
|L|0.0532 ± 0.01363|||||0.1268 ± 0.01473|||||0.0454 ± 0.01522||||
Oval center\\n(24)|R|0.0491 ± 0.00771|0.0485|0.0452-0.0518|16.0|5.7 ± 4.18|0.1284 ± 0.01509|0.1251|0.1194-0.1309|10.9|7.6 ± 6.50|0.0512 ± 0.01440|0.0504|0.0453-0.0556|24.3|12.0 ± 10.32
|L|0.0479 ± 0.00815|||||0.1219 ± 0.01176|||||0.0496 ± 0.01025||||
Cingulate gyrus\\n(38)|R|0.0953 ± 0.01295|0.0971|0.0936-0.1006|11.1|7.2 ± 7.16|0.1359 ± 0.01584|0.1366|0.1316-0.1416|11.1|7.3 ± 5.89|0.0701 ± 0.01570|0.0685|0.0636-0.0733|21.6|12.3 ± 8.00
|L|0.0989 ± 0.00801|||||0.1373 ± 0.01485|||||0.0668 ± 0.01403||||
Hippocampal structures\\n(28)|R|0.0825 ± 0.01314|0.0833|0.0781-0.0884|15.9|6.2 ± 4.08|0.1434 ± 0.01075|0.1457|0.1382-0.1531|13.1|8.6 ± 10.10|0.0597 ± 0.02531|0.0578|0.0498-0.0658|35.7|16.8 ± 13.08
|L|0.0840 ± 0.01374|||||0.1480 ± 0.02514|||||0.0559 ± 0.01540||||
Frontomesial cortex\\n(72)|R|0.0937 ± 0.01080|0.0923|0.0895-0.0951|12.7|5.4 ± 4.26|0.1407 ± 0.01326|0.1381|0.1348-0.1413|10.0|7.7 ± 6.29|0.0707 ± 0.01943|0.0709|0.0668-0.0750|24.8|15.1 ± 9.90
|L|0.0909 ± 0.01261|||||0.1355 ± 0.01408|||||0.0711 ± 0.01575||||
Frontolateral cortex\\n(66)|R|0.0912 ± 0.01160|0.0901|0.0874-0.0928|12.1|5.2 ± 3.22|0.1376 ± 0.01348|0.1368|0.1337-0.1399|9.1|5.3 ± 5.63|0.0769 ± 0.01582|0.0763|0.0721-0.0804|22.0|8.8 ± 6.47
|L|0.0890 ± 0.01024|||||0.1359 ± 0.01155|||||0.0756 ± 0.01789||||
Insular cortex\\n(30)|R|0.0905 ± 0.01102|0.0900|0.0860-0.0941|12.0|4.2 ± 3.49|0.1383 ± 0.01287|0.1380|0.1333-0.1427|9.3|5.1 ± 3.56|0.0711 ± 0.01681|0.0727|0.0661-0.0793|24.3|12.7 ± 8.27
|L|0.0895 ± 0.01096|||||0.1376 ± 0.01327|||||0.0743 ± 0.01901||||
Temporal cortex\\n(52)|R|0.0831 ± 0.01024|0.0828|0.0801-0.0856|11.9|4.7 ± 3.79|0.1350 ± 0.01255|0.1356|0.1323-0.1389|8.7|5.9 ± 4.85|0.0668 ± 0.01537|0.0661|0.0618-0.0704|23.6|11.9 ± 7.77
|L|0.0826 ± 0.00962|||||0.1361 ± 0.01118|||||0.0654 ± 0.01607||||
Parietal cortex\\n(32)|R|0.0867 ± 0.00934|0.0864|0.0830-0.0898|11.0|3.6 ± 2.55|0.1363 ± 0.01294|0.1378|0.1333-0.1423|9.1|6.0 ± 4.26|0.0715 ± 0.01255|0.0716|0.0664-0.0767|20.1|9.4 ± 6.76
|L|0.0862 ± 0.00994|||||0.1393 ± 0.01237|||||0.0716 ± 0.01640||||
Occipital cortex\\n(58)|R|0.0827 ± 0.01356|0.0827|0.0792-0.0863|16.2|6.7 ± 5.96|0.1407 ± 0.01445|0.1405|0.1372-0.1439|9.0|5.0 ± 4.04|0.0672 ± 0.02020|0.0660|0.0606-0.0715|31.2|11.8 ± 8.94
|L|0.0828 ± 0.01351|||||0.1403 ± 0.01093|||||0.0649 ± 0.02130||||
Primary visual cortex\\n(35)|R|0.0979 ± 0.01373|0.0990|0.0943-0.1036|13.6|7.6 ± 6.59|0.1405 ± 0.01479|0.1407|0.1354-0.1460|11.0|9.0 ± 7.11|0.0684 ± 0.01473|0.0647|0.0599-0.0696|21.7|17.9 ± 11.04
|L|0.1000 ± 0.01354|||||0.1409 ± 0.01663|||||0.0613 ± 0.01286||||
^a Sokoloff et al. (1977).||||||||||||||||
CL, confidence limits; CV, coefficient of variation.||||||||||||||||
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

grid_T1 <- to_grid(printed_Table1, 17L)

## Structural guards: 4 header rows + 43 region rows + 2 footnote rows;
## 22 region labels (one per R or M row).
stopifnot(nrow(grid_T1) == 4L + 43L + 2L, ncol(grid_T1) == 17L,
          sum(nzchar(grid_T1[5:47, 1])) == 22L,
          sum(grid_T1[5:47, 2] == "R") == 21L, sum(grid_T1[5:47, 2] == "L") == 21L,
          sum(grid_T1[5:47, 2] == "M") == 1L)

## ---- freeze, refusing to overwrite a differing frozen copy --------------------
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

freeze(grid_T1, file.path(folder, paste0(sub("_snapshot$", "", item_name), "_snapshot.csv")))
