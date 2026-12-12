# Elston_etal_2001_ResultsText_snapshot.R ------------------------------------
#
# Builds the frozen snapshot of the spine totals that Elston, Benavides-Piccione
# & DeFelipe (2001) "The pyramidal cell in cognition: a comparative study in
# human and monkey", J Neurosci 21:RC163, print only in their text:
#
#   Elston_etal_2001_ResultsText_snapshot.csv
#     - RESULTS, last paragraph, left column of p. "3 of 5" (PDF page 3):
#       estimated number of spines in the basal dendritic arbor of the
#       "average" layer III pyramidal cell, 3 species x 3 regions (9 values);
#     - Figure 3 legend, same page: repeats 6 of them (prefrontal and temporal).
#   Table 1 of the paper does not print these totals (it prints branching,
#   field area and spine density; see Elston_etal_2001_Table1).
#
# METHOD: the PDF is typeset with a usable text layer, so the sentences are
# read from it at run time with pdftools (the Bouilleret_etal_2000_Text_snapshot.R
# pattern; no value is typed in this script). Words are taken from the left
# column (x < 290) between the first and last word of each passage, joined in
# reading order, and words broken at a line end ("tempo- ral") are rejoined.
# One snapshot row per printed value, in printed order. The species and region
# of each value are read from the sentence that prints it, exactly as printed.
# Checked against a render of PDF page 3 on 2026-12-03 (AI assistant, Claude).
#
# This script refuses to overwrite a frozen copy that differs.
# ---------------------------------------------------------------------------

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
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and click Source (save first).", call. = FALSE)
})
folder <- dirname(.sp)
paper  <- basename(folder)
item_name <- sub("_snapshot$", "", tools::file_path_sans_ext(basename(.sp)))  # = item name (this script is <Item>_snapshot.R)

suppressPackageStartupMessages(library(pdftools))

pdf_file <- evom1_source_list("Elston_etal_2001", must_exist = TRUE, pattern = "^Elston-2001-.*\\.pdf$", full.names = TRUE)
stopifnot(length(pdf_file) == 1L)
words <- pdf_data(pdf_file)[[3]]
left  <- words[words$x < 290, ]
left  <- left[order(left$y, left$x), ]

## the words of one passage: from the first word of `from` to the end of `to`
passage <- function(w, from, to) {
  s <- paste(w$text, collapse = " ")
  s <- gsub("([a-z])- ([a-z])", "\\1\\2", s)           # "tempo- ral" -> "temporal"
  i <- regexpr(from, s, fixed = TRUE); j <- regexpr(to, s, fixed = TRUE)
  stopifnot(i > 0, j > i)
  substr(s, i, j + nchar(to) - 1L)
}
sentences <- function(s) strsplit(s, "(?<=[.])\\s+(?=[A-Z])", perl = TRUE)[[1]]

res <- sentences(passage(left[left$height == 11, ], "By combining", "marmoset, 1240)."))
leg <- sentences(passage(left[left$height == 9, ], "Figure 3. Plot", "lobe (5176)."))
stopifnot(length(res) == 4L, length(leg) == 4L)
leg_ctx <- paste(leg[1], leg[2])                       # "Figure 3. Plot of the estimates ... humans (black)."
leg <- leg[3:4]

grab <- function(s, rx, n) {
  m <- regmatches(s, regexec(rx, s))[[1]]
  if (length(m) != n + 1L) stop("passage not as expected: ", s, call. = FALSE)
  m[-1]
}
NUM <- "([0-9][0-9,]*)"
r2 <- grab(res[2], paste0("PFC of (humans) and (macaques) \\(", NUM, " and ", NUM,
                          ", respectively\\).* (temporal lobe) \\(", NUM, " and ", NUM, ", respectively\\)"), 7)
r3 <- grab(res[3], paste0("(marmosets), however, cells in the (frontal lobe) \\(", NUM,
                          "\\).* (temporal lobe) \\(", NUM, "\\)"), 5)
r4 <- grab(res[4], paste0("(occipital lobe) \\((human), ", NUM, "; (macaque), ", NUM,
                          "; (marmoset), ", NUM, "\\)"), 7)
l1 <- grab(leg[1], paste0("(prefrontal cortex) of (humans) and (macaques) \\(", NUM, " and ", NUM,
                          ", respectively\\).* (temporal lobe) \\(", NUM, " and ", NUM, ", respectively\\)"), 8)
l2 <- grab(leg[2], paste0("(marmosets), however, cells in the (prefrontal cortex) \\(", NUM,
                          "\\).* (temporal lobe) \\(", NUM, "\\)"), 5)

R_LOC <- "RESULTS, last paragraph, left column"; L_LOC <- "Figure 3 legend"
row <- function(loc, s, ctx, sp, reg, v) data.frame(page = "3 of 5", location = loc,
  passage_as_printed = s, value_printed = v, units_printed = "",
  species_as_printed = sp, region_as_printed = reg, context_as_printed = ctx,
  stringsAsFactors = FALSE)
snap <- rbind(
  row(R_LOC, res[2], res[1], r2[1], "PFC", r2[3]),
  row(R_LOC, res[2], res[1], r2[2], "PFC", r2[4]),
  row(R_LOC, res[2], res[1], r2[1], r2[5], r2[6]),
  row(R_LOC, res[2], res[1], r2[2], r2[5], r2[7]),
  row(R_LOC, res[3], res[1], r3[1], r3[2], r3[3]),
  row(R_LOC, res[3], res[1], r3[1], r3[4], r3[5]),
  row(R_LOC, res[4], res[1], r4[2], r4[1], r4[3]),
  row(R_LOC, res[4], res[1], r4[4], r4[1], r4[5]),
  row(R_LOC, res[4], res[1], r4[6], r4[1], r4[7]),
  row(L_LOC, leg[1], leg_ctx, l1[2], l1[1], l1[4]),
  row(L_LOC, leg[1], leg_ctx, l1[3], l1[1], l1[5]),
  row(L_LOC, leg[1], leg_ctx, l1[2], l1[6], l1[7]),
  row(L_LOC, leg[1], leg_ctx, l1[3], l1[6], l1[8]),
  row(L_LOC, leg[2], leg_ctx, l2[1], l2[2], l2[3]),
  row(L_LOC, leg[2], leg_ctx, l2[1], l2[4], l2[5]))
snap <- cbind(text_row = as.character(seq_len(nrow(snap))), snap, stringsAsFactors = FALSE)

out <- file.path(folder, paste0(item_name, "_snapshot.csv"))
tmp <- tempfile(fileext = ".csv")
write.csv(snap, tmp, row.names = FALSE, fileEncoding = "UTF-8")
if (file.exists(out) && !identical(readLines(out, warn = FALSE), readLines(tmp, warn = FALSE)))
  stop(out, " exists and differs from what the PDF gives; not overwritten.", call. = FALSE)
if (!file.exists(out)) invisible(file.copy(tmp, out))
message(item_name, "_snapshot.csv: ", nrow(snap), " rows (", sum(snap$location == R_LOC),
        " Results, ", sum(snap$location == L_LOC), " Figure 3 legend)")
