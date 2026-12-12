## =============================================================================
## Myhrvold et al. (2015), Amniote Life-History Database (Aug 2015 release)
## Item: one CLASS of Amniote_Database_Aug_2015.csv -> long analysis table with per-value references
## =============================================================================
##
## Source: Myhrvold, N. P., Baldridge, E., Chan, B., Sivam, D., Freeman, D. L., & Ernest, S. K. M.
##   (2015). An amniote life-history database to perform comparative analyses with birds, mammals,
##   and reptiles. Ecology 96:3109. https://doi.org/10.1890/15-0846R.1
##
## Split by class on 2026-12-03 (AGENTS.md, "File size and GitHub"): the one item for all three
## classes wrote a 32.3 MiB CSV and a 32.1 MiB TSV, over the 25 MiB kept in Git. There are now three
## items, one per class as the paper itself groups them, each built by an identical script:
##   Myhrvold_etal_2015_AmnioteDatabaseAug2015Aves      (54,348 rows, about 14.8 MiB)
##   Myhrvold_etal_2015_AmnioteDatabaseAug2015Mammalia  (33,662 rows, about 10.6 MiB)
##   Myhrvold_etal_2015_AmnioteDatabaseAug2015Reptilia  (25,095 rows, about 7.0 MiB)
## The class comes from this script's file name. Every row is the same line the single item wrote
## (same build, same writer), so the three outputs together are the old table, row for row.
##
## Frozen sources, shared by the three class items (byte-identical copies of the two Data_Files,
## never edited; each item uses the rows of its class):
##   Myhrvold_etal_2015_AmnioteDatabaseAug2015_snapshot.csv            values, -999 = missing
##   Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015_snapshot.csv  same shape and row order,
##                                                                     per-cell reference string
## Units come from Supplemental_Materials/Supplemental_Table_9_Dataset_Field_Information.csv.
##
## DATA ROLE = SECONDARY throughout: the database is itself a compilation, and each cell's
## reference names the work the value was actually reported in (or the derivation, e.g.
## "mean of X and Y"). -999 is the paper's own missing sentinel and those cells are dropped;
## subspecies -999 means "no subspecies recorded" and becomes an empty cell.
##
## Written 2026-12-03 by Microsoft Copilot (AI assistant) from Myhrvold_etal_2015_AmnioteDatabaseAug2015.R
## (now in archive/). R NOT RUN in that session; _tools/__apply_size_rule_Myhrvold_20261203.R compares
## the outputs with the single item's before anything is removed.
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
options(stringsAsFactors = FALSE, scipen = 0)
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  of <- tryCatch(sys.frames()[[1]]$ofile, error = function(e) NULL)
  if (is.character(of) && length(of) == 1L && nzchar(of)) return(normalizePath(of))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open it in RStudio and click Source.", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- sub("\\.R$", "", basename(.sp))
family_stem <- "Myhrvold_etal_2015_AmnioteDatabaseAug2015"
EXPECTED_ROWS <- c(Aves = 54348L, Mammalia = 33662L, Reptilia = 25095L)   # rows the single item wrote per class
size_limit_mib <- 25                                                       # AGENTS.md, "File size and GitHub"
part <- substring(item_name, nchar(family_stem) + 1L)
if (!startsWith(item_name, family_stem) || !part %in% names(EXPECTED_ROWS))
  stop("This script must be named ", family_stem, "<Class>.R with <Class> one of ",
       paste(names(EXPECTED_ROWS), collapse = ", "), call. = FALSE)
base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})

invisible(Sys.setlocale("LC_COLLATE", "C"))   # byte-order sort, locale-independent
TAX_COLS <- c("class", "order", "family", "genus", "species", "subspecies", "common_name")

rd <- function(f) utils::read.csv(file.path(folder, f), colClasses = "character",
                                  check.names = FALSE, na.strings = character(0), encoding = "UTF-8")
db   <- rd(paste0(family_stem, "_snapshot.csv"))
refs <- rd("Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015_snapshot.csv")
if (!identical(names(db), names(refs)))
  stop("Database and References snapshots have different columns", call. = FALSE)
if (!identical(db[TAX_COLS], refs[TAX_COLS]))
  stop("Database and References files must be row-for-row, taxon-for-taxon aligned.", call. = FALSE)
if (!part %in% db$class) stop("No rows of class ", part, " in the frozen source.", call. = FALSE)
TRAIT_COLS <- setdiff(names(db), TAX_COLS)

## ---- units from Supplemental Table 9 (its first line is a title row) --------
fi <- utils::read.csv(evom1_source_file("Myhrvold_etal_2015", "Supplemental_Materials/Supplemental_Table_9_Dataset_Field_Information.csv"),
                      skip = 1, colClasses = "character", check.names = FALSE,
                      na.strings = character(0), encoding = "UTF-8")
names(fi)[1:5] <- c("field_number", "field_name", "units", "taxon_group", "description")
fi <- fi[nzchar(trimws(fi$field_name)), , drop = FALSE]
unit_map <- setNames(fi$units, fi$field_name)[!duplicated(fi$field_name)]

## ---- melt both files the same way, then pair value with reference -----------
n <- nrow(db)
long <- data.frame(
  idx       = rep(seq_len(n), times = length(TRAIT_COLS)),
  trait     = rep(TRAIT_COLS, each = n),
  value_chr = unlist(db[TRAIT_COLS], use.names = FALSE),
  reference = unlist(refs[TRAIT_COLS], use.names = FALSE),
  stringsAsFactors = FALSE)
long$value <- suppressWarnings(as.numeric(long$value_chr))
long <- long[!is.na(long$value) & long$value != -999, , drop = FALSE]
long$reference[long$reference == "-999"] <- ""

out <- data.frame(db[long$idx, TAX_COLS], trait = long$trait,
                  unit = unname(unit_map[long$trait]),
                  value = long$value, reference = long$reference,
                  data_role = "secondary",
                  source_location = paste("Amniote_Database_Aug_2015.csv +",
                                          "Amniote_Database_References_Aug_2015.csv (per-cell reference)"),
                  stringsAsFactors = FALSE, check.names = FALSE)
out$subspecies[out$subspecies == "-999"] <- ""   # "no subspecies recorded", not a missing value
out$unit[is.na(out$unit)] <- ""
out <- out[order(out$class, out$order, out$family, out$genus, out$species, out$trait,
                 method = "radix"), , drop = FALSE]
## ---- this item's class: the rows of the single item's table for that class, in the same order ----
out <- out[out$class == part, , drop = FALSE]
rownames(out) <- NULL
if (nrow(out) != EXPECTED_ROWS[[part]])
  stop(part, ": ", nrow(out), " rows, but the single item had ", EXPECTED_ROWS[[part]],
       " rows of this class.", call. = FALSE)

## ---- write CSV and TSV ------------------------------------------------------
## The values are read as doubles and printed the way the source file prints them plus a ".0" on
## whole numbers, and fields are quoted only when the separator, a quote or a newline is in them:
## that is what the .py produced, so the published files stay byte-identical across the two builds.
num_fmt <- function(x) {
  ## plain decimal unless the magnitude is outside the range Python prints plainly (<1e-4, >=1e16),
  ## then a trailing ".0" on whole numbers -- i.e. the float repr the .py wrote
  a <- abs(x)
  sci <- a != 0 & (a < 1e-4 | a >= 1e16)
  s <- vapply(seq_along(x), function(i)
    format(x[i], digits = 15, trim = TRUE, scientific = sci[i]), character(1))
  ifelse(grepl("[.eE]", s), s, paste0(s, ".0"))
}
write_sep <- function(df, path, sep) {
  cols <- lapply(df, function(cl) if (is.numeric(cl)) num_fmt(cl) else as.character(cl))
  qt <- function(x) {
    needs <- grepl(paste0("[", if (sep == ",") "," else "\t", "\"\n\r]"), x)
    ifelse(needs, paste0("\"", gsub("\"", "\"\"", x), "\""), x)
  }
  body <- do.call(paste, c(lapply(cols, qt), sep = sep))
  con <- file(path, open = "wb")
  on.exit(close(con))
  writeLines(c(paste(qt(names(df)), collapse = sep), body), con, sep = "\n", useBytes = TRUE)
}
## A file over the limit is not kept in Git; a public TSV over it means this item must be sliced further
check_size <- function(path) {
  mib <- file.size(path) / 1024^2
  if (mib > size_limit_mib)
    stop(basename(path), " is ", round(mib, 1), " MiB, over the ", size_limit_mib, " MiB kept in Git: ",
         "slice this item further (AGENTS.md, \"File size and GitHub\").", call. = FALSE)
  invisible(mib)
}

csv_path <- file.path(folder, paste0(item_name, ".csv"))
write_sep(out, csv_path, ",")
check_size(csv_path)
if (!is.na(base)) {
  filecodes <- readxl::read_excel(file.path(base, "__ReadMe.xlsx"), sheet = "Sheet1")
  nfc <- function(x) if (requireNamespace("stringi", quietly = TRUE)) stringi::stri_trans_nfc(x) else x
  item_encoded <- filecodes$`Item encoded`[match(nfc(item_name), nfc(filecodes$`Item name`))]
  tsv_dir <- file.path(base, "__Public", "comparative-data")
  if (length(item_encoded) != 1L || is.na(item_encoded) || !nzchar(item_encoded) || grepl("_$", item_encoded)) {
    message("No 'Item encoded' in __ReadMe.xlsx for ", item_name, " -- CSV written, public TSV skipped.")
  } else if (!dir.exists(tsv_dir)) {
    message("__Public/comparative-data not mounted; TSV skipped.")
  } else {
    tsv_path <- file.path(tsv_dir, paste0(item_encoded, ".tsv"))
    write_sep(out, tsv_path, "\t")
    check_size(tsv_path)
    message("Wrote TSV: ", item_encoded)
  }
}
message(item_name, ".csv: ", nrow(out), " rows written (class ", part, ")")
