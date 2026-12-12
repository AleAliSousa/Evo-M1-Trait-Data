## Elston_Manger_2014_Table1_snapshot.R -- PDF text layer -> frozen snapshot of Table 1
##
## Source: Elston, G. N., & Manger, P. (2014). Pyramidal cells in V1 of African rodents are bigger, more branched and more spiny than those in primates. Frontiers in Neuroanatomy, 8, 4. https://doi.org/10.3389/fnana.2014.00004
## Locus : Table 1, printed page 5 (PDF page 5 of "Elston-2014-Pyramidal cells in V.pdf").
##
## Snapshot HOWTO method 3 (Jacob_etal_2021 pattern): every DATA cell is read from the
## PDF's word layer at run time with pdftools::pdf_data(); no table value is typed in
## this script. Only structural literals live here (the caption, the printed column
## headings, the footnote lines) and each is checked against the page text first.
##
## Reading rules (documented in Elston_Manger_2014_Table1.README.md):
##   - words inside the table block (x 40-600 pt; between the anchor lines
##     below) are kept; a word whose height is < 0.9 x the median word height in the
##     block is a printed superscript (footnote marker) and is re-attached to the word
##     whose right edge it touches on the same line (|dx| < 2.5 pt, |dy| < 3 pt),
##     written as a Unicode superscript (a -> ᵃ, 2 -> ²). pdftools::pdf_data reports
##     word boxes in whole points, so no rule depends on fractions of a point: the
##     rules were tested with exact, truncated and rounded boxes (same snapshot);
##   - words on one baseline (|dy| < 2 pt) form one printed row; words closer than
##     5 pt form one cell ("Case CJ17", "Striped mouse", "V2 vs.").
##   - every row must carry the printed row label expected at that position and the
##     expected number of cells, otherwise the script stops.
##
## Writes ONLY: Elston_Manger_2014_Table1_snapshot.csv (UTF-8, LF). The item reader Elston_Manger_2014_Table1.R
## reads this frozen file and never regenerates it.
## Frozen-file guard: if the snapshot exists and the new extraction differs, the new
## text goes to Elston_Manger_2014_Table1_snapshot_NEW.csv and the run stops.
##
## Built 2026-12-03 by Microsoft Copilot (AI assistant). R NOT RUN in that session:
## the committed snapshot was produced by a Python parity of this reader (poppler word
## boxes, same rules and tolerances). Run this script once in R to confirm it reports
## "unchanged (frozen)".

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
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript, or source from RStudio (save the file first).", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- sub("_snapshot$", "", tools::file_path_sans_ext(basename(.sp)))
pdf_file  <- evom1_source_file("Elston_Manger_2014", "Elston-2014-Pyramidal cells in V.pdf")
if (!file.exists(pdf_file)) stop("Source PDF not found: ", pdf_file, call. = FALSE)
if (!requireNamespace("pdftools", quietly = TRUE)) stop("Install pdftools", call. = FALSE)

## 1. WORD LAYER --------------------------------------------------------------------
page <- 5
w <- pdftools::pdf_data(pdf_file)[[page]]
ws <- data.frame(x0 = w$x, y0 = w$y, x1 = w$x + w$width, y1 = w$y + w$height,
                 t = w$text, stringsAsFactors = FALSE)
ws <- ws[ws$x0 >= 40 & ws$x1 <= 600, , drop = FALSE]
page_text <- gsub("[[:space:]]+", " ", pdftools::pdf_text(pdf_file)[[page]])
anchor <- function(x)
  if (!grepl(x, page_text, fixed = TRUE)) stop("PDF anchor not found: ", x, call. = FALSE)

## y of the first line (below `after`) whose words start with `seq`
find_y <- function(seq, after = -Inf) {
  o <- ws[ws$y0 > after, , drop = FALSE]
  o <- o[order(o$y0, o$x0), , drop = FALSE]
  for (i in seq_len(nrow(o) - length(seq) + 1L))
    if (identical(o$t[i:(i + length(seq) - 1L)], seq)) return(c(o$y0[i], o$y1[i]))
  stop("Anchor line not found: ", paste(seq, collapse = " "), call. = FALSE)
}

SUP <- c("0" = "\u2070", "1" = "\u00b9", "2" = "\u00b2", "3" = "\u00b3", "4" = "\u2074",
         "5" = "\u2075", "6" = "\u2076", "7" = "\u2077", "8" = "\u2078", "9" = "\u2079",
         a = "\u1d43", b = "\u1d47", c = "\u1d9c", d = "\u1d48", e = "\u1d49",
         f = "\u1da0", g = "\u1d4d", h = "\u02b0", i = "\u2071", j = "\u02b2")

table_lines <- function(ytop, ybot, sup_ratio = 0.9, attach_tol = 2.5, line_tol = 2, cell_gap = 5) {
  b <- ws[ws$y0 >= ytop & ws$y1 <= ybot, , drop = FALSE]
  h <- b$y1 - b$y0
  is_sup <- h < sup_ratio * stats::median(h)
  base <- b[!is_sup, , drop = FALSE]; sups <- b[is_sup, , drop = FALSE]
  base$sup <- ""
  for (k in seq_len(nrow(sups))) {
    s <- sups[k, ]
    hit <- which(abs(base$x1 - s$x0) < attach_tol & abs(base$y0 - s$y0) < 3)
    if (length(hit) != 1L) stop("Unattached superscript: ", s$t, call. = FALSE)
    ch <- strsplit(s$t, "")[[1]]
    if (!all(ch %in% names(SUP))) stop("Unknown superscript: ", s$t, call. = FALSE)
    base$sup[hit] <- paste0(base$sup[hit], paste(SUP[ch], collapse = ""))
  }
  base <- base[order(base$y0, base$x0), , drop = FALSE]
  line_id <- integer(nrow(base)); cur <- 0L; y_ref <- -Inf
  for (k in seq_len(nrow(base))) {
    if (abs(base$y0[k] - y_ref) >= line_tol) { cur <- cur + 1L; y_ref <- base$y0[k] }
    line_id[k] <- cur
  }
  lapply(split(base, line_id), function(ln) {
    ln <- ln[order(ln$x0), , drop = FALSE]
    cell <- cumsum(c(TRUE, ln$x0[-1] - ln$x1[-nrow(ln)] >= cell_gap))
    unname(vapply(split(paste0(ln$t, ln$sup), cell), paste, character(1), collapse = " "))
  })
}

csv_line <- function(x) {
  q <- grepl("[\",\n]", x)
  x[q] <- paste0("\"", gsub("\"", "\"\"", x[q], fixed = TRUE), "\"")
  paste(x, collapse = ",")
}
pad <- function(x, width) c(x, rep("", width - length(x)))

## frozen-file guard + writer (UTF-8, LF)
write_snapshot <- function(rows, width) {
  path <- file.path(folder, paste0(item_name, "_snapshot.csv"))
  txt <- paste0(paste(vapply(rows, function(r) csv_line(pad(r, width)), character(1)), collapse = "\n"), "\n")
  if (file.exists(path)) {
    old <- readBin(path, "raw", file.info(path)$size)
    if (identical(old, charToRaw(enc2utf8(txt)))) { message(basename(path), ": unchanged (frozen)"); return(invisible()) }
    alt <- sub("\\.csv$", "_NEW.csv", path)
    con <- file(alt, open = "wb"); writeLines(enc2utf8(txt), con, sep = "", useBytes = TRUE); close(con)
    stop(basename(path), " differs from the frozen copy -- review ", basename(alt),
         " against the PDF before replacing it.", call. = FALSE)
  }
  con <- file(path, open = "wb"); writeLines(enc2utf8(txt), con, sep = "", useBytes = TRUE); close(con)
  message(basename(path), ": written")
}

## 2. TABLE BLOCK -----------------------------------------------------------------
for (a in c("Data on the size of the brain and V1, and the size, branching complexity, spine density, and total number of spines in the dendritic", "Present study", "Elston et al., 2006a", "Stephan et al., 1981", "Elston et al., 2005c", "Elston et al., 2005b", "Elston et al., 1999", "Elston, 2003b", "Elston and Rosa, 1997, 1998; Elston et al., 2005a", "Elston et al., 2005d", "Elston et al., 2005e")) anchor(a)
cap_y  <- find_y(c("Table", "1", "|"))
top_y  <- find_y(c("mass", "(g)"), cap_y[1])
foot_y <- find_y(c("Present", "study"), top_y[2])
lines  <- table_lines(top_y[2] + 1, foot_y[1] - 0.5)
labels <- c("Striped mouse", "Highveld gerbil", "Cane rat", "Cutia", "Tree shrew", "Galago", "Marmoset", "Owl monkey", "Macaque monkey", "Vervet monkey", "Chacma baboon")
got <- vapply(lines, `[`, character(1), 1L)
if (!identical(unname(got), labels)) stop("Printed row labels differ: ", paste(got, collapse = " | "), call. = FALSE)
expected <- rep(8L, length(labels))
if (!identical(unname(lengths(lines)), expected)) stop("Printed cell counts differ.", call. = FALSE)
body <- lines
header <- c("Species", "Brain mass (g)", "Area of V1 (mm²)", "Number of cells included in analyses", "Basal dendritic tree area (µm²)", "Peak branching complexity", "Peak spine density", "Total number of spines")
caption   <- c("Table 1 | Data on the size of the brain and V1, and the size, branching complexity, spine density, and total number of spines in the dendritic trees of layer III pyramidal cells in species included in the present investigation.")
footnotes <- c("ᵃ Present study", "ᵇ Elston et al., 2006a", "ᶜ Stephan et al., 1981", "ᵈ Elston et al., 2005c", "ᵉ Elston et al., 2005b", "ᶠ Elston et al., 1999", "ᵍ Elston, 2003b", "ʰ Elston and Rosa, 1997, 1998; Elston et al., 2005a", "ⁱ Elston et al., 2005d", "ʲ Elston et al., 2005e")
write_snapshot(c(list(caption), list(header), body, as.list(footnotes)), 8L)

