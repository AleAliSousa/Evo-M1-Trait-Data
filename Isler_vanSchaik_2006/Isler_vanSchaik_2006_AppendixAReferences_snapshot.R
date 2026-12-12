# Isler_vanSchaik_2006_AppendixAReferences_snapshot.R -------------------------
#
# Isler, K., & van Schaik, C. P. (2006). Metabolic costs of brain size
# evolution. Biology Letters, 2, 557-560. https://doi.org/10.1098/rsbl.2006.0538
#
# Extracts the bibliography of Electronic Appendix A ("Brain mass data") from
# the supplement PDF (rsbl20060538supp1.pdf, PDF page 1): the 14 published
# sources the 313-species brain/body compilation was taken from. No numeric
# data. The two unpublished databases named in the Appendix A prose (R. D.
# Martin; G. M. Mace) have no bibliography entries and are NOT snapshot rows;
# the reader carries them in its check against the folder's earlier one-off
# extraction (see the reader's header).
#
# Method: the bibliography's STRUCTURE is located with poppler word
# positions via pdftools::pdf_data (the Isler_vanSchaik_2012
# SupplementaryInformation4.References snapshot pattern), but this
# supplement's embedded text layer corrupts the bibliography's words (the
# "rn" glyph pair drops out: "Bernard" extracts as "Be a d"), so the entry
# TEXT is hand-transcribed from the rendered page, one string per printed
# line, and cross-checked against the layer (entry count, order, and each
# entry's year, which extracts reliably). Entry text is frozen verbatim,
# printed lines joined by "\n". Nothing is altered: misspellings in the
# print ("artiodacytles") are kept; the reader's one join repair is
# line-break hyphenation ("23-\n36" -> "23-36" once the newline collapses).
#
# Internal consistency, asserted before freezing: the Appendix A prose names
# the same 14 sources in its "as well as from ..." list; the set of ref_keys
# built from the bibliography must equal the set parsed from that list.
#
# Writes only Isler_vanSchaik_2006_AppendixAReferences_snapshot.csv and
# refuses to overwrite a differing frozen copy.
# Requires the pdftools package (poppler).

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
  me <- "Isler_vanSchaik_2006_AppendixAReferences_snapshot.R"
  for (k in rev(seq_len(sys.nframe()))) {
    sr <- get0("srcref", envir = sys.frame(k), inherits = FALSE)
    if (!is.null(sr)) {
      sf <- attr(sr, "srcfile")
      if (!is.null(sf) && !is.null(sf$filename) &&
          identical(basename(sf$filename), me))
        return(normalizePath(sf$filename))
    }
  }
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) {
    f0 <- sub("^--file=", "", a[1])
    if (identical(basename(f0), me)) return(normalizePath(f0))
  }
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
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p) && identical(basename(p), me)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and click Source (save first).", call. = FALSE)
})
folder <- dirname(.sp); setwd(folder)
item_name <- sub("_snapshot$", "", tools::file_path_sans_ext(basename(.sp)))

library(pdftools)

## Text lines of one page from poppler words (as the 2012 snapshot script):
## words whose y differ by <= 3 pt form a line. NOTE: this supplement's
## text layer is unreliable at word level -- in the bibliography it drops
## the "rn" glyph pair from many words (rendered "Bernard" extracts as
## "Be a d") -- so the assembled line text is used ONLY to locate the
## bibliography and to parse the Appendix A prose source list (whose words
## extract cleanly). The frozen entry text itself is hand-transcribed from
## the printed page (see below).
lines_of <- function(p, tol = 3) {
  if (!nrow(p)) return(data.frame(top = numeric(), x0 = numeric(), text = character(), stringsAsFactors = FALSE))
  p <- p[order(p$y, p$x), ]
  g <- cumsum(c(1, diff(p$y) > tol))
  do.call(rbind, lapply(split(p, g), function(w) {
    w <- w[order(w$x), ]; n <- nrow(w)
    gap <- c(w$x[-1] - (w$x + w$width)[-n], Inf)
    sep <- ifelse(!w$space & gap <= tol, "", " "); sep[n] <- ""
    data.frame(top = min(w$y), x0 = min(w$x), text = paste0(w$text, sep, collapse = ""), stringsAsFactors = FALSE)
  }))
}

## Freeze as UTF-8 with BOM, LF line ends, a field quoted only if it holds
## , " CR or LF; never overwrite a differing frozen copy (2012 pattern).
csv_field <- function(x) { x <- enc2utf8(as.character(x)); q <- grepl("[\"\\,\r\n]", x)
  x[q] <- paste0("\"", gsub("\"", "\"\"", x[q], fixed = TRUE), "\""); x }
freeze <- function(rows) {
  txt <- paste0(paste(c(paste(csv_field(names(rows)), collapse = ","),
                        do.call(paste, c(unname(lapply(rows, csv_field)), sep = ","))), collapse = "\n"), "\n")
  p <- file.path(folder, paste0(item_name, "_snapshot.csv"))
  if (file.exists(p)) {
    old <- readBin(p, "raw", file.size(p)); new <- c(as.raw(c(0xef, 0xbb, 0xbf)), charToRaw(txt))
    if (!identical(old, new)) stop("Refusing differing snapshot overwrite: ", p)
    message("Snapshot unchanged: ", p); return(invisible(p))
  }
  con <- file(p, "wb"); on.exit(close(con))
  writeBin(as.raw(c(0xef, 0xbb, 0xbf)), con); writeBin(charToRaw(txt), con)
  message(item_name, "_snapshot.csv: wrote ", nrow(rows), " rows x ", ncol(rows), " cols")
  invisible(p)
}

## ref_key from a bibliography entry, in the folder's established style:
## one author "Bauchot (1985)"; two "Crile & Quiring (1940)"; three or more
## "Mace et al. (1981)". Surnames are the author-segment parts that are not
## initials-only.
ref_key_of <- function(entry) {
  ## chartr, not a bracket-class gsub: on this VM's R build, TRE bracket
  ## classes containing \r\n also matched the letter pair "rn" and ate it
  ## from surnames (verified 2026-12-06); chartr is a plain byte map.
  flat <- chartr("\r\n", "  ", entry)
  year <- regmatches(flat, regexpr("\\b(19|20)\\d{2}\\b", flat))
  authors <- trimws(sub(paste0("\\s*", year, "\\b.*$"), "", flat))
  parts <- trimws(strsplit(authors, ",\\s*")[[1]])
  ## a surname can carry the next author's initials after "& "
  ## ("G. W. & Quiring" is Quiring's segment, not a surname)
  parts <- sub("^.*\\s&\\s*", "", parts)
  surnames <- parts[!grepl("^([A-Z]\\.(\\s|$))+$", parts) & nzchar(parts)]
  stopifnot(length(surnames) >= 1L)
  if (length(surnames) == 1L) paste0(surnames, " (", year, ")")
  else if (length(surnames) == 2L) paste0(surnames[1], " & ", surnames[2], " (", year, ")")
  else paste0(surnames[1], " et al. (", year, ")")
}

pd <- pdf_data(evom1_source_file("Isler_vanSchaik_2006", "rsbl20060538supp1.pdf"))
stopifnot(length(pd) >= 1L)
L <- lines_of(pd[[1]])

## --- the Appendix A prose source list (for the set check) -------------------
## The prose paragraph is the block of margin-aligned lines (x0 < 100) above
## the "References" heading; its wrapped continuation lines share that x0.
refs_start <- which(trimws(L$text) == "References" & L$top > 190)
stopifnot(length(refs_start) == 1L)
prose_lines <- L$text[L$x0 < 100 & L$top > 130 & L$top < L$top[refs_start]]
prose <- paste(prose_lines, collapse = " ")
seg <- sub(".*as well as from\\s+", "", prose)
seg <- sub("\\.\\s*Cranial capacity.*$", "", seg)
seg <- gsub("\\s+", " ", seg)
prose_keys <- trimws(strsplit(seg, ",\\s*|\\s+and\\s+")[[1]])
prose_keys <- prose_keys[nzchar(prose_keys)]
stopifnot(length(prose_keys) == 14L)

## --- the bibliography -------------------------------------------------------
## Structure from the text layer: entries start at the margin (x0 < 78),
## continuation lines are indented; the layer must find exactly 14 entries
## in alphabetical order below the heading, and each entry's year (which
## extracts reliably) must match the transcribed block below.
starts <- which(L$x0 < 78 & L$top > L$top[refs_start] & L$top < 790)
stopifnot(length(starts) == 14L)
layer_years <- vapply(starts, function(k) {
  regmatches(L$text[k], regexpr("\\b(19|20)\\d{2}\\b", L$text[k]))
}, character(1))

## The entries as printed, hand-transcribed from the rendered page
## (200 dpi, read 2026-12-06) because the text layer corrupts the words
## (see above); one string per printed line, in printed order. Misspellings
## kept ("artiodacytles"). The only repair is line-break hyphenation:
## Gittleman's "23-" / "36." is frozen as printed across the break and the
## reader joins it to "23-36".
printed <- list(
  c("Bauchot, R. 1985 The encephalization in the carnivores and the artiodacytles. Mammalia",
    "49, 559-572."),
  c("Bernard, R. T. F. & Nurton, J. 1993 Ecological correlates of relative brain size in some",
    "South-African rodents. South African Journal of Zoology 28, 95-98."),
  c("Crile, G. W. & Quiring, D. P. 1940 A record of the body weights and certain organ and",
    "gland weights of 3690 animals. Ohio J. Sci. 40, 219-259."),
  c("Gittleman, J. 1986 Carnivore size, behavioral ecology, and phylogeny. J. Mammal. 67, 23-",
    "36."),
  c("Hutcheon, J. M., Kirsch, J. W. & Garland, T. 2002 A comparative analysis of brain size in",
    "relation to foraging ecology and phylogeny in the chiroptera. Brain Behav. Evol. 60,",
    "165-180."),
  c("Iwaniuk, A. 2001 Interspecific variation in sexual dimorphism in brain size in Nearctic",
    "ground squirrels (Spermophilus spp.). Can. J. Zool. 79, 759-765."),
  c("Jones, K. E. & MacLarnon, A. M. 2004 Affording larger brains: Testing hypotheses of",
    "mammalian brain evolution on bats. Am. Nat. 164, E20-E31."),
  c("Kirk, E. C. 2006 Visual influences on primate encephalization. J. Hum. Evol. 51, 76-90."),
  c("Mace, G. M. & Eisenberg, J. F. 1982 Competition, niche specialization and the evolution of",
    "brain size in the genus Peromyscus. Biol. J. Linnean Soc. 17, 243-257."),
  c("Mace, G. M., Harvey, P. H. & Cluttonbrock, T. H. 1981 Brain size and ecology in small",
    "mammals. J. Zool. 193, 333-354."),
  c("Mann, M. & Towe, A. 2003 Brain-body size relations in grasshopper mice. Brain Behav.",
    "Evol. 62, 13-18."),
  c("Oboussier, H. & Schliemann, H. 1966 Hirn- und Körpergewichtsbeziehungen bei Boviden.",
    "Z Säugetierk 31, 464-471."),
  c("Smith, R. J. & Jungers, W. L. 1997 Body mass in comparative primatology. J. Hum. Evol.",
    "32, 523-559."),
  c("Stephan, H., Frahm, H. & Baron, G. 1981 New and revised data on volumes of brain",
    "structures in Insectivores and Primates. Folia Primatol. 35, 1-29.")
)
stopifnot(length(printed) == 14L)
refs <- lapply(seq_along(printed), function(i) list(
  source_row = i, source_pdf_page = "1",
  citation_as_printed = paste(printed[[i]], collapse = "\n")))
## Cross-check the transcription against the text layer: same years, same order.
block_years <- vapply(refs, function(r) {
  regmatches(r$citation_as_printed, regexpr("\\b(19|20)\\d{2}\\b", r$citation_as_printed))
}, character(1))
stopifnot(identical(unname(block_years), unname(layer_years)))
rows <- do.call(rbind, lapply(refs, function(r) data.frame(r, stringsAsFactors = FALSE)))
rows[] <- lapply(rows, as.character)
rows$ref_key <- vapply(rows$citation_as_printed, ref_key_of, character(1))
rows <- rows[, c("source_row", "source_pdf_page", "ref_key", "citation_as_printed")]

stopifnot(nrow(rows) == 14L)
stopifnot(all(grepl("\\b(19|20)\\d{2}\\b", rows$citation_as_printed)))
stopifnot(setequal(rows$ref_key, prose_keys))

freeze(rows)
cat(nrow(rows), "bibliography entries\n")
