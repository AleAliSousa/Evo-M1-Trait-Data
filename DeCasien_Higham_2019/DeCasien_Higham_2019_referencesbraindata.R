## =============================================================================
## DeCasien & Higham 2019 references used by Brain Region Data
## Supplementary Data 1, sheet "Brain Region Data (mm3)" -> reference CSV
## =============================================================================
##
## Purpose
## -----------------------------------------------------------------------------
## Build DeCasien_Higham_2019_referencesbraindata.csv from the reference codes
## used in the supplementary spreadsheet.
##
## Output
## -----------------------------------------------------------------------------
## Two columns:
##   ref_number, citation
##
## One row per individual reference number actually cited, not per printed
## code: a range such as "51-52" is expanded to two rows, ref_number 51 and
## ref_number 52, each carrying its own single citation. A number cited alone
## in one spreadsheet row and inside a range in another (e.g. both "51" and
## "51-52" appear in the References column) still produces exactly one output
## row for 51 -- rows are deduplicated by reference number, sorted ascending.
## =============================================================================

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
options(stringsAsFactors = FALSE)


## ---- locale ------------------------------------------------------------------
##
## In a "C" LC_CTYPE locale, write.csv()/writeLines() cannot represent non-ASCII
## characters in the current locale and silently substitute a literal
## "<U+00E4>"-style escape for each one instead of erroring -- so a citation's
## accented author name (e.g. reference 59, "Rehk\u00e4mper") gets corrupted in
## the OUTPUT FILE even though the in-memory string is correct UTF-8 throughout
## extraction. Force a UTF-8 LC_CTYPE before any citation text is read or
## written, so this cannot happen regardless of the caller's shell locale.
ctype_ok <- tryCatch(
  {
    Sys.setlocale("LC_CTYPE", "en_US.UTF-8")
    grepl("UTF-8", Sys.getlocale("LC_CTYPE"), fixed = TRUE)
  },
  error = function(e) FALSE
)

if (!ctype_ok) {
  ctype_ok <- tryCatch(
    {
      Sys.setlocale("LC_CTYPE", "C.UTF-8")
      grepl("UTF-8", Sys.getlocale("LC_CTYPE"), fixed = TRUE)
    },
    error = function(e) FALSE
  )
}

if (!ctype_ok) {
  stop(
    "No UTF-8 LC_CTYPE locale is available (tried en_US.UTF-8, C.UTF-8). ",
    "Non-ASCII citation text (e.g. author names with diacritics) would be ",
    "corrupted on write. Install a UTF-8 locale before running this script.",
    call. = FALSE
  )
}


## ---- packages ---------------------------------------------------------------

required_packages <- c("readxl", "pdftools")

missing_packages <- required_packages[
  !vapply(required_packages, requireNamespace, logical(1), quietly = TRUE)
]

if (length(missing_packages)) {
  stop(
    "Install the required package(s): ",
    paste(missing_packages, collapse = ", "),
    call. = FALSE
  )
}


## ---- paths ------------------------------------------------------------------

script_path <- local({
  argv <- commandArgs(trailingOnly = FALSE)
  file_arg <- grep("^--file=", argv, value = TRUE)
  
  if (length(file_arg) == 1L) {
    path <- sub("^--file=", "", file_arg)
    if (nzchar(path)) return(normalizePath(path, mustWork = FALSE))
  }
  
  source_path <- tryCatch(
    sys.frames()[[1]]$ofile,
    error = function(e) NULL
  )
  
  if (!is.null(source_path) && nzchar(source_path)) {
    return(normalizePath(source_path, mustWork = FALSE))
  }
  
  if (
    requireNamespace("rstudioapi", quietly = TRUE) &&
    rstudioapi::isAvailable()
  ) {
    path <- tryCatch(
      rstudioapi::getSourceEditorContext()$path,
      error = function(e) ""
    )
    
    if (!nzchar(path)) {
      path <- tryCatch(
        rstudioapi::getActiveDocumentContext()$path,
        error = function(e) ""
      )
    }
    
    if (nzchar(path)) {
      return(normalizePath(path, mustWork = FALSE))
    }
  }
  
  file.path(getwd(), "DeCasien_Higham_2019_referencesbraindata.R")
})

paper_dir <- dirname(script_path)

supp_xlsx <- file.path(
  paper_dir,
  "41559_2019_969_MOESM3_ESM.xlsx"
)

pdf_file <- evom1_source_file("DeCasien_Higham_2019", "DeCasien-2019-Primate mosaic brain evolution r.pdf")

output_csv <- file.path(
  paper_dir,
  paste0(
    tools::file_path_sans_ext(basename(script_path)),
    ".csv"
  )
)

if (!file.exists(supp_xlsx)) {
  stop("Cannot find supplementary spreadsheet: ", supp_xlsx, call. = FALSE)
}

if (!file.exists(pdf_file)) {
  stop("Cannot find article PDF: ", pdf_file, call. = FALSE)
}


## ---- helpers ----------------------------------------------------------------

normalize_space <- function(x) {
  trimws(gsub("\\s+", " ", x))
}


## Some poppler/pdftools builds cannot map a glyph to its font's encoding
## (visible here as "PDF error: Invalid Font Weight" during extraction) and
## emit a literal "<U+00E4>"-style placeholder in the extracted text instead
## of the real character. Decode any such placeholder back to the actual
## Unicode character so citation text does not silently regress across
## pdftools/poppler versions. Confirmed against the previously committed CSV:
## this affected exactly one character (a Umlaut in reference 59) when this
## script was re-run in a different poppler build.
decode_unicode_placeholders <- function(x) {
  pattern <- "<U\\+[0-9A-Fa-f]+>"
  
  vapply(
    x,
    function(s) {
      locs <- gregexpr(pattern, s, perl = TRUE)
      codes <- regmatches(s, locs)[[1]]
      
      if (!length(codes)) return(s)
      
      replacements <- vapply(
        codes,
        function(code) {
          hex <- sub("^<U\\+([0-9A-Fa-f]+)>$", "\\1", code)
          intToUtf8(strtoi(hex, base = 16L))
        },
        character(1)
      )
      
      regmatches(s, locs) <- list(replacements)
      s
    },
    character(1),
    USE.NAMES = FALSE
  )
}


normalize_ref_code <- function(x) {
  x <- trimws(as.character(x))
  x <- gsub("\u2010|\u2011|\u2012|\u2013|\u2014|\u2212", "-", x)
  x <- gsub("\\s*-\\s*", "-", x)
  x
}


first_number <- function(x) {
  suppressWarnings(as.integer(sub("^([0-9]+).*", "\\1", x)))
}


expand_ref_code <- function(code) {
  code <- normalize_ref_code(code)
  
  if (grepl("^[0-9]+-[0-9]+$", code)) {
    bounds <- as.integer(strsplit(code, "-", fixed = TRUE)[[1]])
    
    if (bounds[2] < bounds[1]) {
      stop("Invalid descending reference range: ", code, call. = FALSE)
    }
    
    return(seq.int(bounds[1], bounds[2]))
  }
  
  if (!grepl("^[0-9]+$", code)) {
    stop("Unrecognized reference code: ", code, call. = FALSE)
  }
  
  as.integer(code)
}


## ---- read reference codes from spreadsheet ----------------------------------

get_reference_codes_from_sheet <- function(path) {
  brain <- readxl::read_excel(
    path,
    sheet = "Brain Region Data (mm3)",
    col_types = "text"
  )
  
  if (!"References" %in% names(brain)) {
    stop(
      "Sheet 'Brain Region Data (mm3)' does not contain a 'References' column.",
      call. = FALSE
    )
  }
  
  values <- brain$References
  values <- values[!is.na(values) & nzchar(trimws(values))]
  
  refs <- unlist(
    strsplit(values, "\\s*[,;]\\s*", perl = TRUE),
    use.names = FALSE
  )
  
  refs <- normalize_ref_code(refs)
  refs <- unique(refs[nzchar(refs)])
  
  invalid <- refs[
    !grepl("^[0-9]+(?:-[0-9]+)?$", refs, perl = TRUE)
  ]
  
  if (length(invalid)) {
    stop(
      "Unrecognized reference code(s) in spreadsheet: ",
      paste(invalid, collapse = ", "),
      call. = FALSE
    )
  }
  
  refs[order(first_number(refs), grepl("-", refs), refs)]
}


## ---- extract numbered references from PDF -----------------------------------

extract_references_from_pdf <- function(path) {
  txt <- pdftools::pdf_text(path)
  
  if (length(txt) < 11L) {
    stop(
      "The PDF has fewer than 11 extracted pages. ",
      "The expected reference pages cannot be processed.",
      call. = FALSE
    )
  }
  
  page_lines <- function(page_text) {
    strsplit(page_text, "\n", fixed = TRUE)[[1]]
  }
  
  detect_right_column_start <- function(lines) {
    positions <- unlist(
      lapply(lines, function(line) {
        matches <- gregexpr(
          "(^|\\s{2,})([0-9]{1,3})\\.\\s+[A-Z]",
          line,
          perl = TRUE
        )[[1]]
        
        if (identical(matches, -1L)) {
          return(integer(0))
        }
        
        capture_starts <- attr(matches, "capture.start")
        
        if (is.null(capture_starts)) {
          return(integer(0))
        }
        
        starts <- capture_starts[, 2]
        starts[starts > 75L]
      }),
      use.names = FALSE
    )
    
    if (!length(positions)) {
      return(NA_integer_)
    }
    
    counts <- sort(table(positions), decreasing = TRUE)
    as.integer(names(counts)[1])
  }
  
  split_two_columns <- function(page_text) {
    lines <- page_lines(page_text)
    right_start <- detect_right_column_start(lines)
    
    if (is.na(right_start)) {
      return(list(left = lines, right = character(0)))
    }
    
    left <- vapply(
      lines,
      function(line) {
        substr(line, 1L, min(nchar(line), right_start - 1L))
      },
      character(1)
    )
    
    right <- vapply(
      lines,
      function(line) {
        if (nchar(line) >= right_start) {
          substr(line, right_start, nchar(line))
        } else {
          ""
        }
      },
      character(1)
    )
    
    list(left = left, right = right)
  }
  
  page9 <- split_two_columns(txt[9])
  heading_line <- grep("^References\\s*$", trimws(page9$left))[1]
  
  if (is.na(heading_line)) {
    stop(
      "Could not find the References heading on extracted PDF page 9.",
      call. = FALSE
    )
  }
  
  page9_left_references <- page9$left[
    seq.int(heading_line + 1L, length(page9$left))
  ]
  
  page10 <- split_two_columns(txt[10])
  page11 <- split_two_columns(txt[11])
  
  reference_lines <- c(
    page9_left_references,
    page9$right,
    page10$left,
    page10$right,
    page11$left,
    page11$right
  )
  
  section <- paste(reference_lines, collapse = "\n")
  
  section <- sub("(?s)Acknowledgements.*$", "", section, perl = TRUE)
  section <- sub("(?s)Author contributions.*$", "", section, perl = TRUE)
  section <- sub("(?s)Competing interests.*$", "", section, perl = TRUE)
  section <- sub("(?s)Additional information.*$", "", section, perl = TRUE)
  
  section <- gsub(
    "\u2010|\u2011|\u2012|\u2013|\u2014|\u2212",
    "-",
    section
  )
  section <- gsub("\u00a0", " ", section, fixed = TRUE)
  section <- gsub("\r", "\n", section, fixed = TRUE)
  
  section <- gsub(
    "(^|\\n)\\s*([0-9]{1,3})\\.\\s+",
    "\\1@@REF@@\\2. ",
    section,
    perl = TRUE
  )
  
  pieces <- strsplit(section, "@@REF@@", fixed = TRUE)[[1]]
  pieces <- pieces[grepl("^[0-9]{1,3}\\.\\s+", pieces)]
  
  numbers <- sub(
    "^([0-9]{1,3})\\.\\s+.*$",
    "\\1",
    pieces
  )
  
  citations <- sub(
    "^[0-9]{1,3}\\.\\s+",
    "",
    pieces
  )
  
  citations <- normalize_space(citations)
  citations <- decode_unicode_placeholders(citations)
  
  keep <- nzchar(numbers) & nzchar(citations)
  numbers <- numbers[keep]
  citations <- citations[keep]
  
  if (!length(numbers)) {
    stop("No numbered references were extracted from the PDF.", call. = FALSE)
  }
  
  citation_lookup <- split(citations, numbers)
  
  citation_lookup <- vapply(
    citation_lookup,
    function(x) x[which.max(nchar(x))],
    character(1)
  )
  
  citation_lookup[
    order(as.integer(names(citation_lookup)))
  ]
}


## ---- build ------------------------------------------------------------------

refs <- get_reference_codes_from_sheet(supp_xlsx)
citation_lookup <- extract_references_from_pdf(pdf_file)

needed_numbers <- sort(
  unique(
    unlist(
      lapply(refs, expand_ref_code),
      use.names = FALSE
    )
  )
)

missing_numbers <- setdiff(
  as.character(needed_numbers),
  names(citation_lookup)
)

if (length(missing_numbers)) {
  stop(
    "Reference number(s) used in the spreadsheet were not extracted ",
    "from the PDF: ",
    paste(missing_numbers, collapse = ", "),
    call. = FALSE
  )
}

## One row per individual reference number, not per printed code: ranges are
## already expanded into `needed_numbers` above, and that set is already
## deduplicated (a number cited standalone in one row and inside a range in
## another still appears once). No "|"-joining -- every row has exactly one
## citation, for exactly the reference number it names.
out <- data.frame(
  ref_number = needed_numbers,
  citation = unname(citation_lookup[as.character(needed_numbers)]),
  check.names = FALSE
)


## ---- write ------------------------------------------------------------------

write.csv(
  out,
  output_csv,
  row.names = FALSE,
  fileEncoding = "UTF-8",
  na = ""
)

message(
  "Wrote ",
  nrow(out),
  " reference code rows to: ",
  output_csv
)