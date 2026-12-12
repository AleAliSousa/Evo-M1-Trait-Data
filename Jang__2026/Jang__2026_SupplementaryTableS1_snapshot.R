## Jang__2026_SupplementaryTableS1_snapshot.R -- PDF text layer -> frozen snapshot of Supplementary Table S1
##
## Source: Jang, Y.-J. (2026). Dendritic caliber scales with brain mass across mammals. Brain Structure and Function, 232, 3. https://doi.org/10.1007/s00429-026-03243-0
## Locus : Supplementary Table S1, Electronic Supplementary Material 1 (429_2026_3243_MOESM1_ESM.pdf), PDF page 2.
##         The ESM pages carry no printed page numbers.
##
## Snapshot HOWTO method 3 (Jacob_etal_2021 pattern): every DATA cell is read from the
## PDF's word layer at run time with pdftools::pdf_data(); no table value is typed in this
## script. Only structural literals live here (the caption, the printed column headings, the
## printed row labels and the table Note), and each is checked against the page text first.
## Layout kept: caption row, one header row (the wrapped headings joined), one row per printed
## row (25 species + 'All species'), the Note row. Wrapped cell text (Lion: two brain-mass
## sources on two lines) is joined with a space.
##
## Writes ONLY: Jang__2026_SupplementaryTableS1_snapshot.csv (UTF-8, LF). The item reader Jang__2026_SupplementaryTableS1.R
## reads this frozen file and never regenerates it.
## Frozen-file guard: if the snapshot exists and the new extraction differs, the new
## text goes to Jang__2026_SupplementaryTableS1_snapshot_NEW.csv and the run stops.
##
## Built 2026-12-03 by Microsoft Copilot (AI assistant). R NOT RUN in that session: the
## committed snapshot was written by a Python parity of this script (same rules, same output
## format). Run it once in R to confirm that its output is unchanged.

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
  for (f in rev(sys.frames())) {                                      # source("file.R")
    p <- f$ofile
    if (is.character(p) && length(p) == 1L && file.exists(p)) return(normalizePath(p))
  }
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)             # Rscript file.R
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path                    # RStudio editor
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, source() the file, or run it from the RStudio editor (save it first).",
       call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- sub("_snapshot$", "", tools::file_path_sans_ext(basename(.sp)))
pdf_file  <- evom1_source_file("Jang__2026", "429_2026_3243_MOESM1_ESM.pdf")
if (!file.exists(pdf_file)) stop("Source PDF not found: ", pdf_file, call. = FALSE)
if (!requireNamespace("pdftools", quietly = TRUE)) stop("Install the pdftools package.", call. = FALSE)

## 1. WORD LAYER HELPERS --------------------------------------------------------------
## pdftools::pdf_data() reports word boxes in whole points; every rule below keeps at least
## 4 pt of slack, and the rules were tested with exact, truncated and rounded boxes.
word_layer <- function(page) {
  w <- pdftools::pdf_data(pdf_file)[[page]]
  data.frame(x0 = w$x, y0 = w$y, x1 = w$x + w$width, y1 = w$y + w$height, t = w$text,
             stringsAsFactors = FALSE)
}
page_text <- function(page) gsub("[[:space:]]+", " ", pdftools::pdf_text(pdf_file)[[page]])
anchor <- function(page, x) {
  pt <- page_text(page)
  for (a in x) if (!grepl(a, pt, fixed = TRUE)) stop("PDF anchor not found on page ", page, ": ", a, call. = FALSE)
}

## y0/y1 of the first word sequence `seq` (reading order) below `after`
find_y <- function(ws, seq, after = -Inf) {
  o <- ws[ws$y0 > after, , drop = FALSE]
  o <- o[order(o$y0, o$x0), , drop = FALSE]
  for (i in seq_len(max(0L, nrow(o) - length(seq) + 1L)))
    if (identical(o$t[i:(i + length(seq) - 1L)], seq)) return(c(o$y0[i], o$y1[i]))
  stop("Anchor line not found: ", paste(seq, collapse = " "), call. = FALSE)
}

## printed lines: words whose top edges lie within 2 pt of the line's first word
line_ids <- function(b, line_tol = 2) {
  id <- integer(nrow(b)); cur <- 0L; y_ref <- -Inf
  for (k in seq_len(nrow(b))) {
    if (abs(b$y0[k] - y_ref) >= line_tol) { cur <- cur + 1L; y_ref <- b$y0[k] }
    id[k] <- cur
  }
  id
}

## CSV writer (UTF-8, LF) with the frozen-file guard
csv_line <- function(x) {
  q <- grepl("[\",\n]", x)
  x[q] <- paste0("\"", gsub("\"", "\"\"", x[q], fixed = TRUE), "\"")
  paste(x, collapse = ",")
}
pad <- function(x, width) c(x, rep("", width - length(x)))
write_snapshot <- function(rows, width) {
  path <- file.path(folder, paste0(item_name, "_snapshot.csv"))
  txt <- paste0(paste(vapply(rows, function(r) csv_line(pad(r, width)), character(1)), collapse = "\n"), "\n")
  if (file.exists(path)) {
    old <- readBin(path, "raw", file.info(path)$size)
    if (identical(old, charToRaw(enc2utf8(txt)))) {
      message(basename(path), ": unchanged (frozen)"); return(invisible())
    }
    alt <- sub("\\.csv$", "_NEW.csv", path)
    con <- file(alt, open = "wb"); writeLines(enc2utf8(txt), con, sep = "", useBytes = TRUE); close(con)
    stop(basename(path), " differs from the frozen copy -- review ", basename(alt),
         " against the PDF before replacing it.", call. = FALSE)
  }
  con <- file(path, open = "wb"); writeLines(enc2utf8(txt), con, sep = "", useBytes = TRUE); close(con)
  message(basename(path), ": written")
}

## Table body -> printed rows. Each word goes to the column whose x-range holds its left edge
## (a word reaching past its column's right boundary stops the script). A printed row starts at
## every line that has a word in column `start_col` (a column that never wraps); the other lines
## are wrapped continuations and are appended, word by word, to the cells of the row above.
assemble_rows <- function(ws, top, bot, bins, start_col) {
  b <- ws[ws$y0 >= top & ws$y1 <= bot & ws$x0 >= bins[1] & ws$x1 <= bins[length(bins)], , drop = FALSE]
  b <- b[order(b$y0, b$x0), , drop = FALSE]
  b$col <- findInterval(b$x0, bins)
  bad <- b$col < 1L | b$col >= length(bins) | b$x1 > bins[pmin(b$col + 1L, length(bins))]
  if (any(bad)) stop("Word outside its column: ", paste(b$t[bad], collapse = " "), call. = FALSE)
  ncol <- length(bins) - 1L
  rows <- list()
  for (ln in split(b, line_ids(b))) {
    ln <- ln[order(ln$x0), , drop = FALSE]
    if (any(ln$col == start_col)) {
      rows[[length(rows) + 1L]] <- rep("", ncol)
    } else if (!length(rows)) {
      stop("Continuation line before the first table row.", call. = FALSE)
    }
    r <- rows[[length(rows)]]
    for (k in seq_len(nrow(ln))) {
      j <- ln$col[k]
      r[j] <- if (nzchar(r[j])) paste(r[j], ln$t[k]) else ln$t[k]
    }
    rows[[length(rows)]] <- r
  }
  rows
}
## lowest edge of the header block whose second tier starts with `seq`
header_bottom <- function(ws, seq) {
  y <- find_y(ws, seq)
  max(ws$y1[ws$y0 >= y[1] - 0.5 & ws$y0 < y[1] + 8])
}
check_rows <- function(rows, labels) {
  got <- vapply(rows, `[`, character(1), 1L)
  if (!identical(unname(got), labels))
    stop("Printed row labels differ: ", paste(got, collapse = " | "), call. = FALSE)
  empty <- vapply(rows, function(r) any(!nzchar(r)), logical(1))
  if (any(empty)) stop("Empty cell in row: ", paste(got[empty], collapse = " | "), call. = FALSE)
}

## 2. TABLE BLOCK (PDF page 2) ------------------------------------------------------
page <- 2L
ws <- word_layer(page)
caption <- "Supplementary Table S1. Species cohort and per-species values. The table summarizes the Jacobs neocortical pyramidal neuron dataset, including brain mass, dendritic caliber, passive-cable outputs, and data sources. Values are reported as within-species mean \u00b1 SD; the final row shows the across-species mean \u00b1 SD for 25 species."
header  <- c("Common name", "Species", "Order", "Brain (g)", "Brain source", "n", "Caliber (\u00b5m)",
  "50% attenuation distance (\u00b5m)", "Electrotonic extent")
note    <- "Note. Brain mass is that of the animals from which the neurons were reconstructed, as reported in the source publication listed, with two exceptions (manatee and human, below); where several animals contributed, their mean is given. Manatee: the publication of the neurons (Reyes et al. 2016) reports no brain mass; the value is that of the Florida manatee described by the same laboratory in Jacobs et al. (2014), and the publications do not state whether it is the same animal. Human: brain mass was reported for one of the 6 individuals (Jacobs et al. 2018) and not for the 5 individuals of Warling et al. (2021); the reported value is used for the species."
anchor(page, c(caption, note, "50% attenuation", "Electrotonic",
    "Common name Species Order Brain (g) Brain source n Caliber (\u00b5m)", "distance (\u00b5m)",
    "extent"))
labels  <- c("Rat", "Banded mongoose", "Lion tamarin", "Rabbit", "Lemur", "Bennett's wallaby", "Caracal",
  "Clouded leopard", "Domestic dog", "Cheetah", "Leopard", "Baboon", "African wild dog",
  "Greater kudu", "Lion", "Tiger", "Blue wildebeest", "Manatee", "Mountain zebra", "Giraffe",
  "Plains zebra", "Bottlenose dolphin", "Human", "Minke whale", "Humpback whale", "All species")
## column boundaries (pt) in the gutters between printed columns:
## Common name | Species | Order | Brain (g) | Brain source | n | Caliber | 50% attenuation | Electrotonic
bins <- c(70, 170, 305, 385, 425, 515, 555, 620, 708, 775)
top  <- header_bottom(ws, c("distance", "(\u00b5m)")) + 1      # below the 3-line header block
note_y <- find_y(ws, c("Note.", "Brain", "mass"), top)
rows <- assemble_rows(ws, top, note_y[1] - 0.5, bins, start_col = 6L)   # n never wraps
check_rows(rows, labels)
write_snapshot(c(list(caption), list(header), rows, list(note)), 9L)
