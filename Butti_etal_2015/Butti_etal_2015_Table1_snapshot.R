## Butti_etal_2015_Table1_snapshot.R -- PDF text layer -> frozen snapshot of TABLE 1
##
## Butti, C., Janeway, C. M., Townshend, C., Wicinski, B. A., Reidenberg, J. S., Ridgway, S. H.,
## Sherwood, C. C., Hof, P. R., & Jacobs, B. (2015). The neocortex of cetartiodactyls: I. A comparative
## Golgi analysis of neuronal morphology in the bottlenose dolphin (Tursiops truncatus), the minke
## whale (Balaenoptera acutorostrata), and the humpback whale (Megaptera novaeangliae). Brain
## Structure and Function, 220(6), 3339-3368. https://doi.org/10.1007/s00429-014-0860-3
## Locus : TABLE 1, printed pp. 3348-3349 (PDF pp. 10-11 of
##         "Butti-2015-The neocortex of cetartiodactyls_ I.pdf").
##
## Every value is read from the PDF's text layer at run time with pdftools::pdf_text();
## no table value is typed in this script. Only structural literals live here (the
## printed column headings and the row pattern). The snapshot keeps the printed rows in
## order (class, species and region label rows, the page-break 'Table 1 continued'
## header, footnotes) and the printed cell text.
##
## Writes ONLY: Butti_etal_2015_Table1_snapshot.csv (UTF-8). The item reader
## Butti_etal_2015_Table1.R reads this frozen file and never regenerates it; if the
## snapshot is missing the reader stops and names this script.
## Frozen-file guard: if the snapshot exists and the new extraction differs, the new
## text goes to Butti_etal_2015_Table1_snapshot_NEW.csv and the run stops.
##
## Split out of Butti_etal_2015_Table1.R on 2026-12-05 (decision (e) of the
## 2026-12-05 internal-checks handoff): the parsing below is the reader's former
## section 0b, unchanged; it used to run inside the reader when the snapshot was
## missing or refresh_snapshot was TRUE.

## 0. PATHS (no setwd) ------------------------------------------------------------
## step 42: publisher sources are read through ONE helper (_helpers/source_files.R); see _REPO_BOUNDARY.md
if (!exists("evom1_source_file", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  d <- if (length(a)) dirname(normalizePath(sub("^--file=", "", a[1]), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "source_files.R"))) d <- dirname(d)
  h <- file.path(d, "_helpers", "source_files.R")
  if (file.exists(h)) source(h, local = FALSE) else {   # a lone folder without the repository: the file must sit beside the script
    nm <- function(paper, name) stop("PRIVATE SOURCE NOT MOUNTED: ", paper, "/", name, call. = FALSE)
    assign("evom1_source_file", function(paper, name, ..., must_exist = TRUE) {
      p <- file.path(getwd(), name, ...); if (file.exists(p) || !must_exist) p else nm(paper, name) }, envir = globalenv())
    assign("evom1_source_dir", function(paper, ..., must_exist = TRUE) nm(paper, file.path(...)), envir = globalenv())
    assign("evom1_source_list", function(paper, ..., pattern = NULL, full.names = FALSE, ignore.case = FALSE)
      list.files(getwd(), pattern = pattern, full.names = full.names, ignore.case = ignore.case), envir = globalenv())
  }
})
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or source() the saved file.", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- sub("_snapshot$", "", tools::file_path_sans_ext(basename(.sp)))   # "Butti_etal_2015_Table1"
snapshot_csv <- file.path(folder, paste0(item_name, "_snapshot.csv"))
if (!requireNamespace("pdftools", quietly = TRUE)) stop("Install pdftools", call. = FALSE)
invisible(Sys.setlocale("LC_CTYPE", "en_US.UTF-8"))

hdr   <- c("Type", "na", "Vol.b", "TDLc", "MSLc", "DSCd", "DSNe", "DSDf", "SoSizeg", "SoDepthh")
num_re <- "[0-9][0-9,]*(?:\\.[0-9]+)?"
val_re <- paste0(num_re, "(?:\\s*\u00b1\\s*", num_re, ")?")
row_re <- paste0("^([A-Za-z][A-Za-z ]*?)\\s+([0-9]+)", paste(rep(paste0("\\s+(", val_re, ")"), 8), collapse = ""), "\\s*$")

## frozen-file guard + writer (renders exactly as the reader's write.table did)
write_snapshot <- function(snap_new) {
  tmp <- tempfile(fileext = ".csv")
  on.exit(unlink(tmp), add = TRUE)
  write.table(snap_new, tmp, sep = ",", row.names = FALSE, col.names = FALSE,
              qmethod = "double", fileEncoding = "UTF-8")
  new <- readBin(tmp, "raw", file.info(tmp)$size)
  if (file.exists(snapshot_csv)) {
    old <- readBin(snapshot_csv, "raw", file.info(snapshot_csv)$size)
    if (identical(old, new)) { message(basename(snapshot_csv), ": unchanged (frozen)"); return(invisible()) }
    alt <- sub("\\.csv$", "_NEW.csv", snapshot_csv)
    con <- file(alt, open = "wb"); writeBin(new, con); close(con)
    stop(basename(snapshot_csv), " differs from the frozen copy -- review ", basename(alt),
         " against the PDF before replacing it.", call. = FALSE)
  }
  con <- file(snapshot_csv, open = "wb"); writeBin(new, con); close(con)
  message(basename(snapshot_csv), ": written")
}

## 1. TEXT LAYER --------------------------------------------------------------------
pdfs <- evom1_source_list("Butti_etal_2015", must_exist = TRUE, pattern = "[.]pdf$", full.names = TRUE)
if (length(pdfs) != 1L) stop("Need exactly one source PDF in ", folder, call. = FALSE)
pg <- pdftools::pdf_text(pdfs)
ln <- function(i) { x <- trimws(gsub("[ \t]+", " ", strsplit(pg[i], "\n")[[1]])); x[nzchar(x)] }
l10 <- ln(10); l11 <- ln(11)
l10 <- l10[which(startsWith(l10, "Table 1 Summary")):(grep("^[0-9]+ Brain Struct Funct", l10)[1] - 1)]
l11 <- l11[which(startsWith(l11, "Table 1 continued")):which(startsWith(l11, "h Soma depth"))]
to_row <- function(x) {
  if (grepl(row_re, x, perl = TRUE)) {
    m <- regmatches(x, regexec(row_re, x, perl = TRUE))[[1]]
    c(trimws(m[2]), m[3], trimws(m[4:11]))
  } else if (startsWith(x, "Type ")) hdr else c(x, rep("", 9))
}
snap_new <- do.call(rbind, lapply(c(l10, l11), to_row))
write_snapshot(snap_new)
