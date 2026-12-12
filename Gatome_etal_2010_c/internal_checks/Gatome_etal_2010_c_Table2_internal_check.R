## Gatome_etal_2010_c_Table2_internal_check.R -- the paper checked against itself (build HOWTO sec. 7b)
##
## Compares every printed "mean +/- SD" cell of Table 2 (printed p. 119; the item's frozen snapshot, transcribed from
## the 400-ppi rendered page) with the text layer of PDF page 4 of the source PDF in the paper folder,
## "Gatome-2010-Hippocampal Neurogenesis and Corti.pdf". The text layer drops the plus-minus sign (it reads as an "8")
## and the spaces around it, so "322 +/- 74" is looked for as "322874" in the first text-layer line that starts with
## the marker name and a number (commas and whitespace removed). Needs pdftools; without it, or without the PDF,
## every row is not_evaluable.
## Only reads; never writes a snapshot, CSV or TSV; never changes a value. Writes
## internal_checks/Gatome_etal_2010_c_Table2_internal_check.csv (one row per check).
##
## Outputs of 2026-12-05 were written by a Python mirror of this script (R run 2026-12-05: outputs byte-identical). The mirror read the
## page-4 text layer with pdfplumber (pdfminer) instead of pdftools (poppler).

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
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and Source (save first).", call. = FALSE)
})
check_dir <- dirname(.sp)
folder    <- dirname(check_dir)                                          # the paper folder
item_name <- sub("_internal_check$", "", tools::file_path_sans_ext(basename(.sp)))

## ---- 1. Table 2 (the item's own snapshot): the printed mean +/- SD cells (columns 3 = young, 7 = adult) ----
snap <- read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), header = FALSE, check.names = FALSE,
                 stringsAsFactors = FALSE, colClasses = "character", encoding = "UTF-8")
markers <- c("PCNA", "BrdU", "DCX", "PSA-NCAM", "Pyknotic cells", "GC")
stopifnot(dim(snap) == c(11L, 10L), snap[1, 2] == "Young", snap[1, 6] == "Adult", snap[2, 3] == "cell numbers means \u00b1 SD",
          identical(snap[3:8, 1], markers))
d <- snap[3:8, ]

## ---- 2. PDF text layer, page 4 (Table 2, printed p. 119) ----
pdf_file <- evom1_source_file("Gatome_etal_2010_c", "Gatome-2010-Hippocampal Neurogenesis and Corti.pdf", must_exist = FALSE)
tl <- NULL; why <- ""
if (!requireNamespace("pdftools", quietly = TRUE)) {
  why <- "pdftools not installed: text layer not read"
} else if (!file.exists(pdf_file)) {
  why <- "source PDF not found in the paper folder: text layer not read"
} else {
  tl <- gsub(",", "", strsplit(pdftools::pdf_text(pdf_file)[4], "\n")[[1]], fixed = TRUE)
}

## ---- 3. Checks ----
tc <- list()
add_check <- function(check_id, basis, observed, printed, tolerance, note = "") {
  tc[[length(tc) + 1L]] <<- data.frame(check_id = check_id, basis = basis, observed = observed, printed = printed,
    difference = round(observed - printed, 6), tolerance = tolerance,
    status = ifelse(is.na(observed), "not_evaluable", ifelse(abs(observed - printed) <= tolerance + 1e-9, "pass", "mismatch")),
    note = note, stringsAsFactors = FALSE)
}
for (k in 1:6) for (cc in c(3, 7)) {
  key <- gsub(",", "", paste0(trimws(sub("\u00b1.*", "", d[k, cc])), "8", trimws(sub(".*\u00b1", "", d[k, cc]))), fixed = TRUE)
  found <- NA_real_
  if (!is.null(tl)) {
    ln    <- tl[grepl(paste0("^\\s*", markers[k], "\\s+[0-9]"), tl)]
    found <- as.numeric(length(ln) > 0 && grepl(key, gsub("\\s", "", ln[1]), fixed = TRUE))
  }
  add_check(paste("textlayer", markers[k], cc), "snapshot mean/SD cell found in the PDF text layer (plus-minus read as 8)",
            found, 1, 0, why)
}

internal_check <- do.call(rbind, tc)
write.csv(internal_check, file.path(check_dir, paste0(item_name, "_internal_check.csv")), row.names = FALSE, na = "",
          fileEncoding = "UTF-8")
if (any(internal_check$status == "mismatch"))
  warning(sum(internal_check$status == "mismatch"), " internal check(s) did not pass -- values kept as printed", call. = FALSE)
if (any(internal_check$status == "not_evaluable"))
  warning(sum(internal_check$status == "not_evaluable"), " internal check(s) not evaluable: ", why, call. = FALSE)
message(item_name, " internal check: ", paste(names(table(internal_check$status)), table(internal_check$status),
                                              sep = " = ", collapse = ", "))
