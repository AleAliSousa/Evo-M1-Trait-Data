# file_list.R
# -----------------------------------------------------------------------------
# 1. Validates the Sheet1 E:L naming/check formula family and fills only missing
#    formulas for populated registry rows. Existing formulas are never silently
#    replaced. Excel is asked to perform a full recalculation on next open.
# 2. Rebuilds the auto-generated "AUTO_Public_TSV_FileList" sheet in
#    __ReadMe.xlsx from the .tsv files in __Public/comparative-data (one file
#    name per row, no header). The directory is the sole source of truth; never
#    edit this worksheet manually.
# 3. Reports (to the R console only) the .tsv files in that folder whose name
#    is NOT catalogued in Sheet1 column K ("Item encoded"). These are orphan
#    data files (e.g. a .tsv that was renamed and no longer matches its encoded
#    entry in the ReadMe). No FileStrays sheet is written; any leftover
#    FileStrays sheet from a previous run is removed.
#
# Re-running is safe: the generated sheet is rebuilt each time; all other
# sheets (except the legacy FileList and stale FileStrays sheets) are preserved.
# -----------------------------------------------------------------------------

library(openxlsx)

# ---- Paths ------------------------------------------------------------------
## project root = nearest ancestor containing __ReadMe.xlsx (works from _tools/ or root,
## and on any clone, via Rscript / source() / RStudio)
.script_path <- local({
  argv <- commandArgs(FALSE)
  f <- sub("^--file=", "", argv[grep("^--file=", argv)])
  if (length(f) == 1L && nzchar(f)) return(normalizePath(f))
  sf <- tryCatch(normalizePath(sys.frames()[[1]]$ofile), error = function(e) NULL)
  if (!is.null(sf) && nzchar(sf)) return(sf)
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  normalizePath(getwd())
})
root_dir <- local({
  d <- if (file.exists(.script_path)) dirname(.script_path) else normalizePath(getwd())
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d
  else if (file.exists(.script_path)) dirname(.script_path) else normalizePath(getwd())
})
readme_xlsx <- file.path(root_dir, "__ReadMe.xlsx")
file_dir    <- file.path(root_dir, "__Public", "comparative-data")
filelist_sheet <- "AUTO_Public_TSV_FileList"
## Column L looks a K value up in AUTO_Public_TSV_FileList!$A$1:$A$<lookup_rows>.
## The bound was 1000 until 4 Dec 2026; once the list passed 1000 names, every item
## whose TSV sorted after row 1000 showed "notfound" in Excel although the TSV was
## there (387 rows on 4 Dec 2026). Existing L formulas with any other bound are
## re-pointed below, so raising this number and re-running is the whole fix.
lookup_rows <- 5000L
source(file.path(root_dir, "_helpers", "openxlsx_compat.R"))
openxlsx_input <- openxlsx_compatible_copy(readme_xlsx)

# ---- .tsv files in the folder -----------------------------------------------
tsv_files <- list.files(file_dir, pattern = "\\.tsv$", ignore.case = TRUE)
if (length(tsv_files) > lookup_rows) {
  stop(length(tsv_files), " .tsv files in __Public/comparative-data, but column L looks up only ",
       lookup_rows, " rows of ", filelist_sheet, ". Raise lookup_rows near the top of ",
       "_tools/file_list.R and re-run.", call. = FALSE)
}
if (length(tsv_files) > 0.9 * lookup_rows) {
  warning(length(tsv_files), " .tsv files: column L looks up ", lookup_rows,
          " rows; raise lookup_rows in _tools/file_list.R soon.", call. = FALSE)
}

# ---- Catalogued names from Sheet1's "Item encoded" column -------------------
# Read Sheet1 keeping the exact column positions (skipEmptyCols = FALSE), then
# locate "Item encoded" by header name rather than assuming a fixed column
# letter/index (the sheet has drifted from earlier fixed-position assumptions).
sheet1 <- read.xlsx(
  openxlsx_input,
  sheet         = "Sheet1",
  colNames      = TRUE,
  skipEmptyCols = FALSE,
  skipEmptyRows = FALSE
)

col_star_index <- which(grepl("Item.?encoded", names(sheet1), ignore.case = TRUE))[1]  # column with the Item encoded
if (is.na(col_star_index)) {
  warning("No column matching 'Item encoded' found in Sheet1's header row. Check column alignment.")
}
col_star_name <- if (!is.na(col_star_index)) names(sheet1)[col_star_index] else NA_character_

# Reproduce the E:L naming formulas in R. This gives deterministic cache values
# even when a row was just added and Excel has not opened/recalculated the file.
as_text <- function(x) if (length(x) == 0L || is.na(x)) "" else as.character(x)
text_before <- function(x, delimiter) {
  p <- regexpr(delimiter, x, fixed = TRUE)[1]
  if (p < 0L) "" else substr(x, 1L, p - 1L)
}
text_after <- function(x, delimiter) {
  p <- regexpr(delimiter, x, fixed = TRUE)[1]
  if (p < 0L) "" else substr(x, p + nchar(delimiter), nchar(x))
}
derive_formula_values <- function(data_row) {
  citation <- as_text(sheet1[data_row, 1])
  sequence <- as_text(sheet1[data_row, 2])
  doi_alt <- as_text(sheet1[data_row, 3])
  item_number <- as_text(sheet1[data_row, 4])
  year <- text_before(text_after(citation, "("), ")")
  authors <- text_before(citation, paste0(" (", year, ")"))
  first_author <- gsub("[- ]", "", text_before(citation, ","))
  if (grepl("^Hardus ME,", citation)) first_author <- "Hardus"
  # has_amp <- grepl("&", authors, fixed = TRUE)
  # other_author <- ""
  # if (has_amp) {
  #   before_amp <- text_before(authors, "&")
  #   comma_count <- nchar(before_amp) - nchar(gsub(",", "", before_amp, fixed = TRUE))
  #   other_author <- if (comma_count > 2L) "etal" else trimws(text_before(text_after(authors, "& "), ","))
  # }
  has_amp      <- grepl("&", authors, fixed = TRUE)
  has_ellipsis <- grepl("…", authors, fixed = TRUE) || grepl("et al", authors, fixed = TRUE)
  other_author <- ""
  if (has_ellipsis) {
    other_author <- "etal"
  } else if (has_amp) {
    before_amp <- text_before(authors, "&")
    comma_count <- nchar(before_amp) -
      nchar(gsub(",", "", before_amp, fixed = TRUE))
    other_author <- if (comma_count > 2L) {
      "etal"
    } else {
      gsub("-", "", trimws(text_before(text_after(authors, "& "), ",")), fixed = TRUE)
    }
  }
  publication_name <- paste0(
    first_author,
    if (nzchar(other_author)) paste0("_", gsub(" ", "", other_author, fixed = TRUE)) else "_",
    if (nzchar(year)) paste0("_", year) else "_",
    if (nzchar(sequence)) paste0("_", sequence) else ""
  )
  publication_name <- gsub("[\u0027\u2019]", "", publication_name)
  if (grepl("10.3389/feart.2020.00273", citation, fixed = TRUE)) {
    publication_name <- paste0(publication_name, "_brain_shape")
  }
  doi <- if (nzchar(doi_alt)) doi_alt else text_after(citation, "https://doi.org/")
  doi <- gsub("/", "%2F", doi, fixed = TRUE)
  doi <- gsub(":", "%3A", doi, fixed = TRUE)
  doi <- gsub("<", "%3C", doi, fixed = TRUE)
  doi <- gsub(">", "%3E", doi, fixed = TRUE)
  item_clean <- gsub("\u00a0", "", item_number, fixed = TRUE)
  item_clean <- gsub(" ", "", item_clean, fixed = TRUE)
  # The separators in these named table/contrast IDs are meaningful and match
  # the existing item readers and public files. Other historical item numbers
  # retain the established underscore-stripping convention.
  keep_item_underscores <- publication_name %in%
    c("Schenker__2007", "Sun_etal_2020", "Walton_etal_2022") &&
    grepl("_", item_number, fixed = TRUE)
  if (!keep_item_underscores) item_clean <- gsub("_", "", item_clean, fixed = TRUE)
  # Order matches the real E:K column layout (verified 2026-09 by diffing actual
  # deployed formulas against their own header row): E=1st Author, F=other
  # author(s), G=year, H=Publication name, I=DOI (or Alt), J=Item name,
  # K=Item encoded. (There is no "RIGHT(A,1)" concept in the real convention;
  # the old "end" element here was a leftover from that stale template.)
  c(
    first_author = first_author,
    other_authors = other_author,
    year = year,
    publication_name = publication_name,
    doi_encoded = doi,
    item_name = paste(publication_name, item_clean, sep = "_"),
    item_encoded = paste0(doi, "_", item_clean)
  )
}

populated_data_rows <- which(!is.na(sheet1[[1]]) & nzchar(trimws(as.character(sheet1[[1]]))))
populated_rows <- populated_data_rows + 1L
derived_cache <- setNames(lapply(populated_data_rows, derive_formula_values), populated_rows)
encoded <- unique(vapply(derived_cache, function(x) unname(x["item_encoded"]), character(1)))
encoded <- encoded[nzchar(encoded)]

# ---- Orphan .tsv check (console only) ---------------------------------------
# A .tsv is a match if its name without the extension is in column K (Item
# encoded). Also allow a full-name match, in case a K entry includes the extension.
tsv_stems <- tools::file_path_sans_ext(tsv_files)
is_match  <- tsv_stems %in% encoded | tsv_files %in% encoded
strays    <- tsv_files[!is_match]

# ---- Rebuild generated file list; migrate old formula references ------------
wb <- loadWorkbook(openxlsx_input)

# Sheet1 naming formulas are a protected convention. Audit every explicit
# (non-shared-continuation) formula against the canonical family, and fill only
# genuinely missing formula cells on rows whose citation in column A is present.
formula_family <- function(r) {
  publication <- as_text(sheet1[r - 1L, 8])
  item_number <- as_text(sheet1[r - 1L, 4])
  is_melchionna_brain_shape <- grepl(
    "10.3389/feart.2020.00273", as_text(sheet1[r - 1L, 1]), fixed = TRUE
  )
  keep_item_underscores <- publication %in%
    c("Schenker__2007", "Sun_etal_2020", "Walton_etal_2022") &&
    grepl("_", item_number, fixed = TRUE)
  item_for_j <- if (keep_item_underscores) {
    sprintf('SUBSTITUTE(D%d," ","")', r)
  } else {
    sprintf('SUBSTITUTE(SUBSTITUTE(D%d," ",""), "_", "")', r)
  }
  item_for_k <- if (keep_item_underscores) {
    sprintf('SUBSTITUTE(SUBSTITUTE(D%d,CHAR(160),""), " ", "")', r)
  } else {
    sprintf('SUBSTITUTE(SUBSTITUTE(SUBSTITUTE(D%d,CHAR(160),""), " ", ""), "_", "")', r)
  }
  publication_formula <- sprintf('SUBSTITUTE(SUBSTITUTE(E%d & IF(F%d<>"", "_" & SUBSTITUTE(F%d," ",""), "_") & IF(G%d<>"", "_" & G%d, "_") & IF(B%d<>"", "_" & B%d, ""),"\'",""),"\u2019","")',
                                 r, r, r, r, r, r, r)
  if (is_melchionna_brain_shape) {
    publication_formula <- paste0('(', publication_formula, ') & "_brain_shape"')
  }
  c(
  sprintf('SUBSTITUTE(SUBSTITUTE(_xlfn.TEXTBEFORE(A%d,","), "-", ""), " ", "")', r),   # E: 1st Author
  # paste0(                                                                              # F: other author(s)
  #   "_xlfn.LET(\n",
  #   sprintf('_xlpm.authors,_xlfn.TEXTBEFORE(A%d," ("&G%d&")"),\n', r, r),
  #   '_xlpm.hasAmp,ISNUMBER(SEARCH("&",_xlpm.authors)),\n',
  #   '_xlpm.commasBeforeAmp,IF(_xlpm.hasAmp,LEN(_xlfn.TEXTBEFORE(_xlpm.authors,"&"))-LEN(SUBSTITUTE(_xlfn.TEXTBEFORE(_xlpm.authors,"&"),",","")),0),\n',
  #   'IF(NOT(_xlpm.hasAmp),"",IF(_xlpm.commasBeforeAmp>2,"etal",TRIM(_xlfn.TEXTBEFORE(_xlfn.TEXTAFTER(_xlpm.authors,"& "),","))))\n',
  #   ")"
  # ),
  paste0(                                                                              # F: other author(s)
    "_xlfn.LET(\n",
    sprintf('_xlpm.authors,_xlfn.TEXTBEFORE(A%d," ("&G%d&")"),\n', r, r),
    '_xlpm.hasAmp,ISNUMBER(SEARCH("&",_xlpm.authors)),\n',
    '_xlpm.hasEllipsis,ISNUMBER(SEARCH(_xlfn.UNICHAR(8230),_xlpm.authors)),\n',
  # '_xlpm.hasEllipsis,ISNUMBER(SEARCH("…",_xlpm.authors)),\n',
    '_xlpm.commasBeforeAmp,IF(_xlpm.hasAmp,LEN(_xlfn.TEXTBEFORE(_xlpm.authors,"&"))-LEN(SUBSTITUTE(_xlfn.TEXTBEFORE(_xlpm.authors,"&"),",","")),0),\n',
    ## 2026-09-27: the second-author name now has hyphens stripped, like column E
    ## already did for the first author (Herculano-Houzel -> HerculanoHouzel,
    ## Penaherrera-Aguirre -> PenaherreraAguirre), so Item names match the renamed
    ## folders Mota_HerculanoHouzel_2015 / Schniter_PenaherreraAguirre_2026. The
    ## workbook's F cells were updated to this form in Excel; before this change the
    ## audit rejected every one of them as "non-canonical".
    'IF(_xlpm.hasEllipsis,"etal",IF(NOT(_xlpm.hasAmp),"",IF(_xlpm.commasBeforeAmp>2,"etal",SUBSTITUTE(TRIM(_xlfn.TEXTBEFORE(_xlfn.TEXTAFTER(_xlpm.authors,"& "),",")),"-",""))))\n',
    ")"
  ),
  sprintf('_xlfn.TEXTBEFORE(_xlfn.TEXTAFTER(A%d, "("), ")")', r),                       # G: year
  ## 2026-10-31: H now strips apostrophes, straight and curly, the same way column
  ## E already stripped hyphens -- this is what turns Reep_O'Shea_1990 into the
  ## Reep_OShea_1990 Item name that matches the renamed folder. The workbook's H
  ## cells were updated to this form in Excel; until this line was updated to match,
  ## the audit rejected all 21 shared-formula master cells (H2, H66, H130, ... H936)
  ## as "non-canonical" and refused to run. Only the masters carry formula text --
  ## the continuation cells are <f t="shared" si="n"/> and audit as empty -- which is
  ## why the error named exactly those 21 rows.
  publication_formula,                                                                  # H: Publication name
  paste0(                                                                              # I: DOI (or Alt)
    "_xlfn.LET(\n",
    sprintf('_xlpm.doi,IF(C%d<>"",C%d,_xlfn.TEXTAFTER(A%d,"https://doi.org/")),\n', r, r, r),
    "SUBSTITUTE(\nSUBSTITUTE(\nSUBSTITUTE(\nSUBSTITUTE(\n",
    '_xlpm.doi,\n"/","%2F"),\n":","%3A"),\n"<","%3C"),\n">","%3E")\n',
    ")"
  ),
  sprintf('TRIM(_xlfn.TEXTJOIN("_",FALSE(),H%d,(%s)))', r, item_for_j),  # J: Item name
  sprintf('I%d & "_" & %s', r, item_for_k),   # K: Item encoded
  sprintf("IFERROR(INDEX('%s'!$A$1:$A$%d,MATCH(TRUE(),EXACT(K%d,IFERROR(_xlfn.TEXTBEFORE('%s'!$A$1:$A$%d,\".tsv\"),\"\")),0)),\"notfound\")",
          filelist_sheet, lookup_rows, r, filelist_sheet, lookup_rows)                 # L: Public TSV match
  )
}
normalize_formula <- function(x) {
  x <- gsub("'AUTO_Public_TSV_FileList'!", "AUTO_Public_TSV_FileList!", x, fixed = TRUE)
  gsub("[[:space:]]+", "", x)
}
formula_text <- function(xml) {
  x <- sub("^<f[^>]*>", "", xml)
  x <- sub("</f>$", "", x)
  x <- gsub("&quot;", '"', x, fixed = TRUE)
  x <- gsub("&apos;", "'", x, fixed = TRUE)
  x <- gsub("&#10;", "\n", x, fixed = TRUE)
  x <- gsub("&lt;", "<", x, fixed = TRUE)
  x <- gsub("&gt;", ">", x, fixed = TRUE)
  gsub("&amp;", "&", x, fixed = TRUE)
}

sheet1_index <- match("Sheet1", names(wb))
sheet_data <- wb$worksheets[[sheet1_index]]$sheet_data

# Migrate only the historical sheet token `FileList!`; do not perform a bare
# substring replacement because that also matches the end of the new sheet
# name. The first two replacements repair files produced by the older unsafe
# migration before the formula audit runs.
formula_cells <- !is.na(sheet_data$f)
if (any(formula_cells)) {
  formulas <- sheet_data$f[formula_cells]
  formulas <- gsub(
    "AUTO_Public_TSV_'AUTO_Public_TSV_FileList'!",
    "'AUTO_Public_TSV_FileList'!",
    formulas,
    fixed = TRUE
  )
  formulas <- gsub(
    "AUTO_Public_TSV_&apos;AUTO_Public_TSV_FileList&apos;!",
    "&apos;AUTO_Public_TSV_FileList&apos;!",
    formulas,
    fixed = TRUE
  )
  formulas <- gsub(
    "(?<![[:alnum:]_])(?:&apos;|')?FileList(?:&apos;|')?!",
    "&apos;AUTO_Public_TSV_FileList&apos;!",
    formulas,
    perl = TRUE
  )
  sheet_data$f[formula_cells] <- formulas
  wb$worksheets[[sheet1_index]]$sheet_data <- sheet_data
}

# ---- One-time migration of the old column-F formula family -------------------
migrated_f <- character()

for (r in populated_rows) {
  hit <- which(sheet_data$rows == r & sheet_data$cols == 6L)
  
  if (!length(hit) || is.na(sheet_data$f[hit[1]])) {
    next
  }
  
  actual <- formula_text(sheet_data$f[hit[1]])
  
  old_f <- paste0(
    "_xlfn.LET(\n",
    sprintf('_xlpm.authors,_xlfn.TEXTBEFORE(A%d," ("&G%d&")"),\n', r, r),
    '_xlpm.hasAmp,ISNUMBER(SEARCH("&",_xlpm.authors)),\n',
    '_xlpm.commasBeforeAmp,IF(_xlpm.hasAmp,LEN(_xlfn.TEXTBEFORE(_xlpm.authors,"&"))-LEN(SUBSTITUTE(_xlfn.TEXTBEFORE(_xlpm.authors,"&"),",","")),0),\n',
    'IF(NOT(_xlpm.hasAmp),"",IF(_xlpm.commasBeforeAmp>2,"etal",TRIM(_xlfn.TEXTBEFORE(_xlfn.TEXTAFTER(_xlpm.authors,"& "),","))))\n',
    ")"
  )
  
  ## The ellipsis-aware family as it stood until 2026-09-27 (no hyphen strip).
  prev_f <- paste0(
    "_xlfn.LET(\n",
    sprintf('_xlpm.authors,_xlfn.TEXTBEFORE(A%d," ("&G%d&")"),\n', r, r),
    '_xlpm.hasAmp,ISNUMBER(SEARCH("&",_xlpm.authors)),\n',
    '_xlpm.hasEllipsis,ISNUMBER(SEARCH(_xlfn.UNICHAR(8230),_xlpm.authors)),\n',
    '_xlpm.commasBeforeAmp,IF(_xlpm.hasAmp,LEN(_xlfn.TEXTBEFORE(_xlpm.authors,"&"))-LEN(SUBSTITUTE(_xlfn.TEXTBEFORE(_xlpm.authors,"&"),",","")),0),\n',
    'IF(_xlpm.hasEllipsis,"etal",IF(NOT(_xlpm.hasAmp),"",IF(_xlpm.commasBeforeAmp>2,"etal",TRIM(_xlfn.TEXTBEFORE(_xlfn.TEXTAFTER(_xlpm.authors,"& "),",")))))\n',
    ")"
  )

  new_f <- formula_family(r)[2]
  
  # Replace only formulas that exactly match a known historical family.
  simple_f <- sprintf('IF(ISNUMBER(SEARCH("et al",A%d)),"etal","")', r)
  if (identical(normalize_formula(actual), normalize_formula(old_f)) ||
      identical(normalize_formula(actual), normalize_formula(prev_f)) ||
      identical(normalize_formula(actual), normalize_formula(simple_f))) {
    writeFormula(
      wb,
      sheet = "Sheet1",
      x     = new_f,
      startCol = 6L,
      startRow = r
    )
    
    migrated_f <- c(migrated_f, sprintf("F%d", r))
  }
}

# Reload internal sheet data after writeFormula() changed the workbook.
sheet_data <- wb$worksheets[[sheet1_index]]$sheet_data

if (length(migrated_f)) {
  message(
    "Migrated ", length(migrated_f),
    " historical column-F formula(s) to the current (ellipsis-aware, hyphen-stripping) family."
  )
}

# Preserve meaningful separators in the named Schenker tables and Sun/Walton
# ENIGMA contrasts. Their item readers already use the names written in D.
# Migrate only the known underscore-stripping J/K formulas; unrelated formula
# differences still fail the audit below.
migrated_item_names <- character()
for (r in populated_rows) {
  publication <- as_text(sheet1[r - 1L, 8])
  item_number <- as_text(sheet1[r - 1L, 4])
  if (!(publication %in% c("Schenker__2007", "Sun_etal_2020", "Walton_etal_2022")) ||
      !grepl("_", item_number, fixed = TRUE)) next
  old <- c(
    sprintf('TRIM(_xlfn.TEXTJOIN("_",FALSE(),H%d,(SUBSTITUTE(SUBSTITUTE(D%d," ",""), "_", ""))))', r, r),
    sprintf('I%d & "_" & SUBSTITUTE(SUBSTITUTE(SUBSTITUTE(D%d,CHAR(160),""), " ", ""), "_", "")', r, r)
  )
  expected <- formula_family(r)[6:7]
  for (j in seq_along(expected)) {
    c <- j + 9L
    hit <- which(sheet_data$rows == r & sheet_data$cols == c)
    if (!length(hit) || is.na(sheet_data$f[hit[1]])) next
    actual <- formula_text(sheet_data$f[hit[1]])
    if (identical(normalize_formula(actual), normalize_formula(old[j]))) {
      writeFormula(wb, sheet = "Sheet1", x = expected[j], startRow = r, startCol = c)
      migrated_item_names <- c(migrated_item_names, sprintf("%s%d", int2col(c), r))
    }
  }
  sheet_data <- wb$worksheets[[sheet1_index]]$sheet_data
}
if (length(migrated_item_names)) {
  message("Preserved item separators in ", length(migrated_item_names), " J/K formula cells.")
}
# The second Melchionna 2020 paper has a distinct local `brain_shape` source
# folder; retain that identity in H rather than colliding with the first paper.
for (r in populated_rows) {
  if (!grepl("10.3389/feart.2020.00273", as_text(sheet1[r - 1L, 1]), fixed = TRUE)) next
  hit <- which(sheet_data$rows == r & sheet_data$cols == 8L)
  if (!length(hit) || is.na(sheet_data$f[hit[1]])) next
  expected <- formula_family(r)[4]
  previous <- sub('^\\(', '', expected)
  previous <- sub('\\) & "_brain_shape"$', '', previous)
  actual <- formula_text(sheet_data$f[hit[1]])
  if (identical(normalize_formula(actual), normalize_formula(previous))) {
    writeFormula(wb, sheet = "Sheet1", x = expected, startRow = r, startCol = 8L)
    sheet_data <- wb$worksheets[[sheet1_index]]$sheet_data
    message("Distinguished Melchionna brain-shape publication in H", r, ".")
  }
}
# Column L: re-point lookups written with another row bound (e.g. the old
# $A$1:$A$1000) to $A$1:$A$<lookup_rows>. Only formulas that are otherwise exactly
# canonical are rewritten; any other difference still fails the audit below.
migrated_l <- character()
for (r in populated_rows) {
  hit <- which(sheet_data$rows == r & sheet_data$cols == 12L)
  if (!length(hit) || is.na(sheet_data$f[hit[1]])) next
  actual <- formula_text(sheet_data$f[hit[1]])
  if (!nzchar(actual)) next
  expected <- formula_family(r)[8]
  rebound <- gsub("\\$A\\$1:\\$A\\$[0-9]+", sprintf("$A$1:$A$%d", lookup_rows), actual)
  if (!identical(normalize_formula(actual), normalize_formula(expected)) &&
      identical(normalize_formula(rebound), normalize_formula(expected))) {
    writeFormula(wb, sheet = "Sheet1", x = expected, startRow = r, startCol = 12L, array = TRUE)
    migrated_l <- c(migrated_l, sprintf("L%d", r))
  }
}
if (length(migrated_l)) {
  sheet_data <- wb$worksheets[[sheet1_index]]$sheet_data
  message("Re-pointed ", length(migrated_l), " column-L lookup(s) to ", filelist_sheet,
          "!$A$1:$A$", lookup_rows, ".")
}
# Formula audit
missing_formulas <- list()
formula_mismatches <- character()
for (r in populated_rows) {
  expected <- formula_family(r)
  for (j in seq_along(expected)) {
    c <- j + 4L
    hit <- which(sheet_data$rows == r & sheet_data$cols == c)
    xml <- if (length(hit)) sheet_data$f[hit[1]] else NA_character_
    if (!length(hit) || is.na(xml) || !nzchar(xml)) {
      missing_formulas[[length(missing_formulas) + 1L]] <- c(row = r, col = c, formula = expected[j])
      next
    }
    actual <- formula_text(xml)
    # Empty text is a valid continuation of an Excel shared-formula block.
    if (nzchar(actual) && !identical(normalize_formula(actual), normalize_formula(expected[j]))) {
      formula_mismatches <- c(formula_mismatches, sprintf("%s%d", int2col(c), r))
    }
  }
}
if (length(formula_mismatches)) {
  stop("Non-canonical Sheet1 naming formula(s): ", paste(formula_mismatches, collapse = ", "),
       ". Review explicitly; file_list.R will not overwrite them.")
}
if (length(missing_formulas)) {
  for (entry in missing_formulas) {
    writeFormula(wb, sheet = "Sheet1", x = unname(entry["formula"]),
                 startRow = as.integer(entry["row"]), startCol = as.integer(entry["col"]),
                 array = as.integer(entry["col"]) == 12L)  # L: the INDEX/MATCH lookup is an array formula
  }
}
# openxlsx does not calculate formulas; require Excel to refresh their cached
# values (including column L's file-existence check) the next time it opens.
wb$workbook$calcPr <- '<calcPr calcId="191029" calcMode="auto" fullCalcOnLoad="1" forceFullCalc="1"/>'

# E:L is fully deterministic, so refresh its cached values directly while
# retaining every Excel formula. Non-Excel readers are therefore accurate
# immediately after this script runs.
sheet_data <- wb$worksheets[[sheet1_index]]$sheet_data
m_found <- 0L
for (r in populated_rows) {
  values <- derived_cache[[as.character(r)]]
  for (j in seq_along(values)) {
    c <- j + 4L
    hit <- which(sheet_data$rows == r & sheet_data$cols == c)
    if (length(hit)) {
      sheet_data$t[hit[1]] <- 3L
      sheet_data$v[hit[1]] <- if (nzchar(values[j])) unname(values[j]) else NA_character_
    }
  }
  encoded_value <- unname(values["item_encoded"])
  expected_file <- if (is.na(encoded_value) || !nzchar(encoded_value)) {
    NA_character_
  } else if (grepl("\\.tsv$", encoded_value, ignore.case = TRUE)) {
    encoded_value
  } else {
    paste0(encoded_value, ".tsv")
  }
  cache_value <- if (!is.na(expected_file) && expected_file %in% tsv_files) expected_file else "notfound"
  m_found <- m_found + as.integer(cache_value != "notfound")
  hit <- which(sheet_data$rows == r & sheet_data$cols == 12L)  # L: Public TSV match
  if (length(hit)) {
    sheet_data$t[hit[1]] <- 3L
    sheet_data$v[hit[1]] <- cache_value
  }
}
wb$worksheets[[sheet1_index]]$sheet_data <- sheet_data

for (sheet_name in c(filelist_sheet, "FileList", "FileStrays")) {
  if (sheet_name %in% names(wb)) removeWorksheet(wb, sheet_name)
}

addWorksheet(wb, filelist_sheet)
writeData(
  wb,
  sheet    = filelist_sheet,
  x        = data.frame(tsv_files, stringsAsFactors = FALSE),
  colNames = FALSE
)

# Make the maintenance rule visible from the main registry without duplicating
# the generated list or adding a header row to it.
writeData(
  wb,
  sheet    = "Sheet1",
  x        = "Public TSV match from AUTO_Public_TSV_FileList (generated by _tools/file_list.R; do not edit manually)",
  startCol = 12,  # L: Public TSV match
  startRow = 1,
  colNames = FALSE
)
setColWidths(wb, sheet = "Sheet1", cols = 12, widths = 52)
removeComment(wb, sheet = "Sheet1", cols = 12, rows = 1)

# The historical workbook contains empty drawing relationships whose target
# files do not exist. openxlsx tolerates them, but stricter workbook readers do
# not. Retain real drawings/VML objects and drop only relationships with no
# corresponding in-memory object.
for (sheet_index in seq_along(wb$worksheets_rels)) {
  relationships <- wb$worksheets_rels[[sheet_index]]
  if (length(wb$drawings[[sheet_index]]) == 0L) {
    relationships <- relationships[!grepl("/drawing\"", relationships)]
  }
  if (length(wb$vml[[sheet_index]]) == 0L && length(wb$comments[[sheet_index]]) == 0L) {
    relationships <- relationships[!grepl("/vmlDrawing\"", relationships)]
  }
  wb$worksheets_rels[[sheet_index]] <- relationships
}

# openxlsx otherwise writes every worksheet dimension as A1, which makes
# read-only spreadsheet readers see only the first row despite populated XML.
for (sheet_index in seq_along(wb$worksheets)) {
  cells <- wb$worksheets[[sheet_index]]$sheet_data
  last_row <- if (length(cells$rows)) max(cells$rows, na.rm = TRUE) else 1L
  last_col <- if (length(cells$cols)) max(cells$cols, na.rm = TRUE) else 1L
  wb$worksheets[[sheet_index]]$dimension <- sprintf(
    '<dimension ref="A1:%s%d"/>', int2col(last_col), last_row
  )
}

saveWorkbook(wb, readme_xlsx, overwrite = TRUE)

# ---- Console summary --------------------------------------------------------
cat(sprintf("%s: %d .tsv files written to __ReadMe.xlsx (no header)\n",
            filelist_sheet, length(tsv_files)))
cat(sprintf("Sheet1 naming formulas: %d missing cell(s) filled; existing formulas validated\n",
            length(missing_formulas)))
cat(sprintf("Sheet1 E:L cache: %d populated registry row(s) refreshed from A:D\n",
            length(populated_rows)))
cat(sprintf("Sheet1 column L cache: %d populated registry item(s) matched a public TSV\n", m_found))
cat(sprintf("Orphan .tsv file(s) not found in Sheet1 column K (Item encoded): %d\n", length(strays)))
if (length(strays) > 0) {
  cat(paste0("  - ", strays, collapse = "\n"), "\n")
} else {
  cat("  (none)\n")
}
