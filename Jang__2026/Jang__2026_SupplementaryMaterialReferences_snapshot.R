## Jang__2026_SupplementaryMaterialReferences_snapshot.R -- PDF text layer -> frozen snapshot of Supplementary Material, References
##
## Source: Jang, Y.-J. (2026). Dendritic caliber scales with brain mass across mammals. Brain Structure and Function, 232, 3. https://doi.org/10.1007/s00429-026-03243-0
## Locus : Supplementary Material, References, Electronic Supplementary Material 1 (429_2026_3243_MOESM1_ESM.pdf), PDF page 9.
##         The ESM pages carry no printed page numbers.
##
## Snapshot HOWTO method 3 (Jacob_etal_2021 pattern): each reference is read from the
## PDF's word layer at run time with pdftools::pdf_data(); no reference text is typed in this
## script. Lines are joined with a space; a new entry starts after a vertical gap of at least
## 19.5 pt (lines within an entry are ~17.2 pt apart, entries ~21.2 pt). Layout kept: the
## 'References' heading row, then one row per printed entry, in printed order.
##
## Writes ONLY: Jang__2026_SupplementaryMaterialReferences_snapshot.csv (UTF-8, LF). The item reader Jang__2026_SupplementaryMaterialReferences.R
## reads this frozen file and never regenerates it.
## Frozen-file guard: if the snapshot exists and the new extraction differs, the new
## text goes to Jang__2026_SupplementaryMaterialReferences_snapshot_NEW.csv and the run stops.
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

## 2. REFERENCE LIST (PDF page 9) ---------------------------------------------------
page <- 9L
ws <- word_layer(page)
head_y <- find_y(ws, "References")
b <- ws[ws$y0 > head_y[2], , drop = FALSE]
b <- b[order(b$y0, b$x0), , drop = FALSE]
entries <- character(); prev <- NA_real_
for (ln in split(b, line_ids(b))) {
  y <- min(ln$y0)
  txt <- paste(ln$t[order(ln$x0)], collapse = " ")
  if (is.na(prev) || y - prev >= 19.5) entries <- c(entries, txt)
  else entries[length(entries)] <- paste(entries[length(entries)], txt)
  prev <- y
}
if (length(entries) != 12L) stop("Expected 12 reference entries, found ", length(entries), call. = FALSE)
if (!all(grepl("\\([0-9]{4}\\) ", entries))) stop("An entry has no '(year)'.", call. = FALSE)
anchor(page, entries)
write_snapshot(c(list("References"), as.list(entries)), 1L)
