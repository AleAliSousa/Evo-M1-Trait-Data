## ============================================================================
## Sherwood_etal_2007_Table1_snapshot.R
##
## Snapshot script for Sherwood_etal_2007_Table1 -- writes ONLY the
## snapshot (house rule: snapshot scripts are separate from item
## scripts, one per item). The capture source is the PMC author
## manuscript HTML frozen in this folder (fulltext.html, PMC2680156;
## Europe PMC's full-text XML endpoint returns an error for this
## article, so the PMC HTML rendering is the capture source). The
## table is extracted programmatically from the HTML and no value is
## typed by hand.
##
## Source captured: Table 1 ("Individual Subject Data") of Sherwood,
## Wahl, Erwin, Hof & Hopkins (2007), "Histological asymmetries of
## primary motor cortex predict handedness in chimpanzees
## (Pan troglodytes)", Journal of Comparative Neurology 503(4):
## 525-537 (doi:10.1002/cne.21399) -- per-individual handedness and
## asymmetry quotients for 18 Yerkes chimpanzees.
##
## Heading normalisation (documented, headings only): the PMC HTML
## loses some spaces inside the printed headings ("YerkesCode",
## "Age atDeath"). The script asserts the extracted headings equal
## the printed headings once spaces are removed, and writes the
## snapshot with the printed (spaced) headings. Every VALUE is
## captured verbatim.
##
## Output: Sherwood_etal_2007_Table1_snapshot.csv -- the table exactly
## as published: 18 subject rows in printed order. Negative values
## carry the HTML's U+2212 minus; the build converts for analysis.
##
## Guard (Jacob_etal_2021 pattern): if a snapshot already exists and
## the freshly captured table differs from it, this script stops
## instead of overwriting the frozen copy.
## ============================================================================

## ---- self-locating header ---------------------------------------------------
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
script_path <- local({
  me   <- "Sherwood_etal_2007_Table1_snapshot.R"
  argv <- commandArgs(trailingOnly = FALSE)
  f    <- sub("^--file=", "", argv[grep("^--file=", argv)])
  if (length(f) == 1L && nzchar(f) && basename(f) == me) return(normalizePath(f))
  fr <- sys.frames()
  for (k in rev(seq_along(fr))) {
    of <- tryCatch(fr[[k]]$ofile, error = function(e) NULL)
    if (is.character(of) && length(of) == 1L && basename(of) == me &&
        file.exists(of)) return(normalizePath(of))
  }
  if (requireNamespace("rstudioapi", quietly = TRUE) &&
      rstudioapi::isAvailable()) {
    p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p) && basename(p) == me) return(normalizePath(p))
  }
  stop("Cannot locate ", me, " -- run it with Rscript <path>.")
})
folder <- dirname(script_path)
base   <- sub("_snapshot\\.R$", "", basename(script_path))

html_path <- evom1_source_file("Sherwood_etal_2007", "fulltext.html")
if (!file.exists(html_path)) stop("PMC full text not found in ", folder)
doc <- xml2::read_html(html_path)
clean <- function(x) trimws(gsub("\\s+", " ", xml2::xml_text(x)))
tables <- xml2::xml_find_all(doc, "//table")
stopifnot(length(tables) == 2L)
extract <- function(tbl) {
  rows <- xml2::xml_find_all(tbl, ".//tr")
  do.call(rbind, lapply(rows, function(tr) {
    cells <- xml2::xml_find_all(tr, "./td | ./th")
    vapply(cells, clean, character(1))
  }))
}
grid <- extract(tables[[1]])
printed_hdr <- c("Yerkes Code", "Sex", "Age at Death", "HI", "HC", "Hand Knob",
                 "Neuron Density in Layer II/III",
                 "Glia Density in Layer II/III", "AF in Layer II/III",
                 "AF in Layer V/VI", "Relative Thickness of Layer I",
                 "Relative Thickness of Layer II/III",
                 "Relative Thickness of Layer V/VI",
                 "PV-ir Interneuron Density in Layer II/III",
                 "PV-ir Interneuron Mean Cell Volume in Layer II/III",
                 "NPNFP-ir Mean Cell Volume in Layer II/III")
stopifnot(identical(gsub(" ", "", grid[1, ]), gsub(" ", "", printed_hdr)))
snap <- as.data.frame(grid[-1, , drop = FALSE], stringsAsFactors = FALSE)
names(snap) <- printed_hdr
row.names(snap) <- NULL
stopifnot(nrow(snap) == 18L)
expected_codes <- c("C0630", "C0576", "C0342", "C0320", "C0406", "C0336",
                    "C0408", "C0242", "C0645", "C0573", "C0507", "C0491",
                    "C0429", "C0423", "C0369", "C0301", "C0273", "C0367")
if (!identical(snap$`Yerkes Code`, expected_codes))
  stop("Captured codes do not match the printed table's rows, in order.")
stopifnot(identical(snap$HI[1], "0.51"), identical(snap$HC[18], "L"))

out_path <- file.path(folder, paste0(base, "_snapshot.csv"))
if (file.exists(out_path)) {
  old <- utils::read.csv(out_path, check.names = FALSE, colClasses = "character")
  if (!identical(as.matrix(old), as.matrix(snap)))
    stop("Frozen snapshot exists and differs from a fresh capture: ", out_path)
  cat("Snapshot already frozen and identical: ", out_path, "\n", sep = "")
} else {
  utils::write.csv(snap, out_path, row.names = FALSE, na = "",
                   fileEncoding = "UTF-8")
  cat("Wrote ", out_path, ": ", nrow(snap), " rows (verbatim).\n", sep = "")
}
