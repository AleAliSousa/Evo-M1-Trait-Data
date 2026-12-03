## Jang__2026_SupplementaryMaterialReferences.R -- frozen snapshot -> analysis CSV + public TSV
##
## Source: Jang, Y.-J. (2026). Dendritic caliber scales with brain mass across mammals. Brain Structure and Function, 232, 3. https://doi.org/10.1007/s00429-026-03243-0
## Locus : Supplementary Material, References, Electronic Supplementary Material 1 (429_2026_3243_MOESM1_ESM.pdf), PDF page 9
##
## Input : Jang__2026_SupplementaryMaterialReferences_snapshot.csv (written by Jang__2026_SupplementaryMaterialReferences_snapshot.R)
## Output: Jang__2026_SupplementaryMaterialReferences.csv and __Public/comparative-data/<Item encoded>.tsv
##         (Item encoded looked up in __ReadMe.xlsx Sheet1 by Item name).
##
## What this reader changes (the snapshot keeps the printed layout):
##   - drops the 'References' heading row; one row per printed entry, in printed order;
##   - splits each entry into authors, year, title, journal, volume, pages and DOI (the full
##     printed entry is kept in citation_as_published);
##   - derives ref_key, the short form the supplement's tables print ('Jacobs et al. 2018'), so
##     the Brain source (Table S1) and Source publication (Table S3) cells can be joined here.
##
## Built 2026-12-03 by Microsoft Copilot (AI assistant). R NOT RUN in that session: the
## committed CSV/TSV were written by a Python parity of this script (same rules, same output
## format). Run it once in R to confirm that its output is unchanged.

## 0. PATHS (no setwd) ------------------------------------------------------------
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
item_name <- tools::file_path_sans_ext(basename(.sp))
base <- local({                                                       # repo root; NA if run as a lone folder
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})

## 1. FROZEN INPUT ------------------------------------------------------------------
snapshot <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), header = FALSE,
  colClasses = "character", na.strings = character(), check.names = FALSE, fileEncoding = "UTF-8")
if (!identical(snapshot[1, 1], "References")) stop("First snapshot row is not the 'References' heading.", call. = FALSE)
cit <- snapshot[-1, 1]

## 2. PARSE ---------------------------------------------------------------------------
ref_re <- "^(.+?) \\(([0-9]{4})\\) (.+)$"                                  # authors (year) rest
doi_re <- " https://doi\\.org/(\\S+)$"
src_re <- "^(.+)\\. ([A-Z][A-Za-z ]*?) ([0-9]+):([0-9A-Za-z-]+)\\.$"        # title. Journal vol:pages.
if (!all(grepl(ref_re, cit, perl = TRUE))) stop("Entry without 'authors (year)': ", cit[!grepl(ref_re, cit, perl = TRUE)][1], call. = FALSE)
authors <- sub(ref_re, "\\1", cit, perl = TRUE)
year    <- as.integer(sub(ref_re, "\\2", cit, perl = TRUE))
rest    <- sub(ref_re, "\\3", cit, perl = TRUE)
doi     <- ifelse(grepl(doi_re, rest, perl = TRUE), sub(paste0("^.*", doi_re), "\\1", rest, perl = TRUE), "")
body    <- sub(doi_re, "", rest, perl = TRUE)
if (!all(grepl(src_re, body, perl = TRUE))) stop("Entry without 'Journal vol:pages.': ", body[!grepl(src_re, body, perl = TRUE)][1], call. = FALSE)
first_author <- sub(" .*$", "", authors)
au <- strsplit(authors, ", ", fixed = TRUE)
ref_key <- vapply(seq_along(authors), function(i) {
  if (endsWith(authors[i], " et al") || length(au[[i]]) >= 3L) {
    paste0(first_author[i], " et al. ", year[i])
  } else if (length(au[[i]]) == 2L) {
    paste0(first_author[i], " and ", sub(" .*$", "", au[[i]][2]), " ", year[i])
  } else {
    paste0(first_author[i], " ", year[i])
  }
}, character(1))
if (anyDuplicated(ref_key)) stop("Duplicated ref_key: ", ref_key[duplicated(ref_key)][1], call. = FALSE)

## 3. BUILD ---------------------------------------------------------------------------
final.dataframe <- data.frame(
  Reference             = item_name,
  source_doi            = "10.1007/s00429-026-03243-0",
  source_locus          = "Supplementary Material, References",
  source_file           = "429_2026_3243_MOESM1_ESM.pdf",
  source_page           = 9L,
  printed_order         = seq_along(cit),
  ref_key               = ref_key,
  first_author          = first_author,
  authors_as_published  = authors,
  year                  = year,
  title                 = sub(src_re, "\\1", body, perl = TRUE),
  journal               = sub(src_re, "\\2", body, perl = TRUE),
  volume                = sub(src_re, "\\3", body, perl = TRUE),
  pages                 = sub(src_re, "\\4", body, perl = TRUE),
  doi                   = doi,
  citation_as_published = cit,
  stringsAsFactors = FALSE, check.names = FALSE)

## 4. WRITE: analysis CSV, then the public TSV named by the registry ----------------
utils::write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")),
  row.names = FALSE, na = "", fileEncoding = "UTF-8")
message("Rows: ", nrow(final.dataframe), "  CSV: ", item_name, ".csv")
if (exists("table_checks") && nrow(table_checks)) {
  bad <- table_checks[table_checks$status != "pass", , drop = FALSE]
  message("table_checks: ", sum(table_checks$status == "pass"), " pass, ",
          sum(table_checks$status == "mismatch"), " mismatch, ",
          sum(table_checks$status == "not_evaluable"), " not evaluable")
  if (any(bad$status == "mismatch")) for (k in which(bad$status == "mismatch"))
    warning("Table check ", bad$check_id[k], ": printed ", bad$printed[k], ", observed ",
            signif(bad$observed[k], 6), " (", bad$note[k], ")", call. = FALSE)
}
item_encoded <- NA_character_
if (!is.na(base)) {
  filecodes <- readxl::read_excel(file.path(base, "__ReadMe.xlsx"), sheet = "Sheet1")
  item_encoded <- filecodes$`Item encoded`[match(item_name, filecodes$`Item name`)]
}
if (!is.na(item_encoded) && nzchar(item_encoded)) {
  utils::write.table(final.dataframe,
    file.path(base, "__Public", "comparative-data", paste0(item_encoded, ".tsv")),
    sep = "\t", row.names = FALSE, quote = FALSE, na = "", fileEncoding = "UTF-8")
  message("Wrote public file: ", item_encoded, ".tsv")
} else {
  message("No registry row for ", item_name, " yet: analysis CSV only (no encoded name guessed).")
}
