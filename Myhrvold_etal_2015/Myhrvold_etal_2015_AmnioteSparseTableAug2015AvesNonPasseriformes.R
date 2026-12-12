## =============================================================================
## Myhrvold et al. (2015), Amniote Life-History Database (Aug 2015 release)
## Item: one PART of Amniote_Sparse_Table_Aug_2015.csv -- the underlying literature RECORDS.
## One published row per record: a species, one (occasionally more) trait value, and
## the `dataset` column naming the study the record was taken from. This is the most
## direct trait-value -> primary-study link the database publishes; the single values
## in Amniote_Database_Aug_2015.csv are selected or averaged from these records.
## =============================================================================
##
## Split on 2026-12-03 (AGENTS.md, "File size and GitHub"): the one item for the whole file
## (Myhrvold_etal_2015_AmnioteSparseTableAug2015.csv) wrote a 72.9 MiB CSV and TSV, and its frozen
## source was 32.8 MiB, all over the 25 MiB kept in Git. There are now four items, one per class and
## birds in two (perching birds, Passeriformes, and all other bird orders), each built by an
## identical script; the part comes from this script's file name:
##   Myhrvold_etal_2015_AmnioteSparseTableAug2015AvesNonPasseriformes  (71,358 rows, about 18.1 MiB)
##   Myhrvold_etal_2015_AmnioteSparseTableAug2015AvesPasseriformes     (61,073 rows, about 15.6 MiB)
##   Myhrvold_etal_2015_AmnioteSparseTableAug2015Mammalia              (88,227 rows, about 23.7 MiB)
##   Myhrvold_etal_2015_AmnioteSparseTableAug2015Reptilia              (58,801 rows, about 15.5 MiB)
## Every row is the same line the single item wrote (same build, same writer, same row_id), so the
## four outputs together are the old table, row for row.
##
## Frozen source: <Item name>_snapshot.csv, this part's records cut byte for byte from
## Data_Files/Amniote_Sparse_Table_Aug_2015.csv (header line plus the part's lines, CRLF kept).
## Myhrvold_etal_2015_AmnioteSparseTableAug2015_slices.csv gives each part's rows in the whole file,
## its size and SHA-256, and the whole file's SHA-256 (md5 03253b795e400f629b823e730cd7f75a). The
## whole download is kept in the OneDrive large-file folder; the parts put back in row order rebuild it.
##
## Output:
##   <Item name>.csv                                 long analysis table
##   __Public/comparative-data/<Item encoded>.tsv    public TSV
##
## Missing-value convention as published: -999.
##
## Written 2026-12-03 by Microsoft Copilot (AI assistant) from
## Myhrvold_etal_2015_AmnioteSparseTableAug2015.csv.R (now in archive/). R NOT RUN in that session;
## _tools/__apply_size_rule_Myhrvold_20261203.R compares the outputs with the single item's before
## anything is removed.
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
options(stringsAsFactors = FALSE, scipen = 999)
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value=TRUE)
  if(length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if(requireNamespace("rstudioapi", quietly=TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if(!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
    if(nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and click Source (save first).", call.=FALSE)
})
folder <- dirname(.sp); item_name <- sub("\\.R$","",basename(.sp)); setwd(folder)
family_stem <- "Myhrvold_etal_2015_AmnioteSparseTableAug2015"
EXPECTED_ROWS <- c(AvesNonPasseriformes = 71358L, AvesPasseriformes = 61073L,   # rows the single item
                   Mammalia = 88227L, Reptilia = 58801L)                          # wrote for each part
size_limit_mib <- 25                                                              # AGENTS.md, "File size and GitHub"
part <- substring(item_name, nchar(family_stem) + 1L)
if(!startsWith(item_name, family_stem) || !part %in% names(EXPECTED_ROWS))
  stop("This script must be named ", family_stem, "<Part>.R with <Part> one of ",
       paste(names(EXPECTED_ROWS), collapse=", "), call.=FALSE)
base <- local({ d<-folder; while(dirname(d)!=d && !file.exists(file.path(d,"__ReadMe.xlsx"))) d<-dirname(d); if(file.exists(file.path(d,"__ReadMe.xlsx"))) d else NA_character_ })

req <- c("readr","dplyr","tidyr","readxl")
miss <- req[!vapply(req, requireNamespace, logical(1), quietly=TRUE)]
if(length(miss)) stop("Install the required package(s): ", paste(miss, collapse=", "), call.=FALSE)
suppressPackageStartupMessages({ library(readr); library(dplyr); library(tidyr) })

ctype_ok <- tryCatch({ Sys.setlocale("LC_CTYPE", "en_US.UTF-8"); grepl("UTF-8", Sys.getlocale("LC_CTYPE"), fixed=TRUE) }, error=function(e) FALSE)
if(!ctype_ok) ctype_ok <- tryCatch({ Sys.setlocale("LC_CTYPE", "C.UTF-8"); grepl("UTF-8", Sys.getlocale("LC_CTYPE"), fixed=TRUE) }, error=function(e) FALSE)
if(!ctype_ok) stop("No UTF-8 LC_CTYPE locale available; citation text would be corrupted on write.", call.=FALSE)

## ---- frozen source: this part of the published file -------------------------
snapshot_file <- file.path(folder, paste0(item_name, "_snapshot.csv"))
if(!file.exists(snapshot_file)) stop("Missing frozen source: ", snapshot_file, call.=FALSE)
slices <- read.csv(file.path(folder, paste0(family_stem, "_slices.csv")), colClasses = "character",
                   check.names = FALSE, na.strings = character(0), encoding = "UTF-8")
sl <- slices[slices$file == basename(snapshot_file), , drop = FALSE]
if(nrow(sl) != 1L) stop("No single row for ", basename(snapshot_file), " in ", family_stem, "_slices.csv", call.=FALSE)
x <- read_csv(snapshot_file, col_types = cols(.default = col_character()),
              show_col_types = FALSE, progress = FALSE)
if(nrow(x) != as.integer(sl$n_records) || ncol(x) != 36L)
  stop("Expected ", sl$n_records, " x 36 in the frozen source, got ", nrow(x), " x ", ncol(x), call.=FALSE)
## the row of each record in the whole published file (row_id, as in the single item)
rng <- strsplit(strsplit(sl$source_data_rows, ";", fixed = TRUE)[[1]], "-", fixed = TRUE)
source_rows <- unlist(lapply(rng, function(r) seq.int(as.integer(r[1]), as.integer(r[2]))))
if(length(source_rows) != nrow(x)) stop("source_data_rows in the slice map do not match the records in ", basename(snapshot_file), call.=FALSE)

TAX <- c("class","order","family","genus","species","subspecies","common_name")
if(!identical(names(x)[seq_along(TAX)], TAX))
  stop("Taxonomy columns are not the published first seven.", call.=FALSE)
if(!identical(names(x)[ncol(x)], "dataset"))
  stop("Last column is not the published `dataset` (source) column.", call.=FALSE)
in_part <- switch(part,
  AvesNonPasseriformes = x$class == "Aves" & x$order != "Passeriformes",
  AvesPasseriformes    = x$class == "Aves" & x$order == "Passeriformes",
  x$class == part)
if(!all(in_part)) stop(sum(!in_part), " record(s) in ", basename(snapshot_file), " are not ", part, call.=FALSE)
TRAIT <- setdiff(names(x), c(TAX, "dataset"))

## ---- units, from the paper's own field-information table ---------------------
## Supplemental Table 9 names the traits as they appear in Amniote_Database_Aug_2015.csv.
## This file matches those names except for one: the sparse table writes
## `litters_or_clutches_n_or_y` where the database writes `litters_or_clutches_per_y`.
field_info <- read.csv(evom1_source_file("Myhrvold_etal_2015", "Supplemental_Materials/Supplemental_Table_9_Dataset_Field_Information.csv"),
                        skip = 1, stringsAsFactors = FALSE)
names(field_info) <- c("field_number","field_name","units","taxon_group","description")
field_info <- field_info[nzchar(field_info$field_name), ]
TRAIT_ALIAS <- c(litters_or_clutches_n_or_y = "litters_or_clutches_per_y")
lookup <- ifelse(TRAIT %in% names(TRAIT_ALIAS), TRAIT_ALIAS[TRAIT], TRAIT)
hit <- match(lookup, field_info$field_name)
if(anyNA(hit))
  stop("Trait column(s) with no Supplemental Table 9 field: ", paste(TRAIT[is.na(hit)], collapse=", "), call.=FALSE)
unit_map <- setNames(field_info$units[hit], TRAIT)
database_field <- setNames(field_info$field_name[hit], TRAIT)

## ---- long form: one row per published record x trait carrying a value --------
final.dataframe <- x %>%
  mutate(row_id = source_rows) %>%
  pivot_longer(all_of(TRAIT), names_to = "trait", values_to = "value") %>%
  filter(!is.na(value), value != "-999", nzchar(trimws(value))) %>%
  mutate(value_num = suppressWarnings(as.numeric(value)))
if(anyNA(final.dataframe$value_num))
  stop(sum(is.na(final.dataframe$value_num)), " non-numeric trait value(s) in the frozen source.", call.=FALSE)

final.dataframe <- final.dataframe %>%
  mutate(
    value = value_num,
    subspecies = ifelse(subspecies == "-999", NA_character_, subspecies),
    common_name = ifelse(common_name == "-999", NA_character_, common_name),
    reference = ifelse(dataset == "-999" | !nzchar(trimws(dataset)), NA_character_, dataset),
    unit = unname(unit_map[trait]),
    database_field = unname(database_field[trait]),
    data_role = "secondary",
    source_location = "Amniote_Sparse_Table_Aug_2015.csv (one row per literature record; `dataset` = source)"
  ) %>%
  select(row_id, class, order, family, genus, species, subspecies, common_name,
         trait, database_field, unit, value, reference, data_role, source_location) %>%
  arrange(class, order, family, genus, species, trait, row_id)

if(any(final.dataframe$value %in% -999)) stop("A retained record still carries the -999 sentinel.", call.=FALSE)
if(!all(final.dataframe$row_id %in% seq_len(139827L))) stop("row_id outside the frozen source row range.", call.=FALSE)
if(nrow(final.dataframe) != EXPECTED_ROWS[[part]])
  stop(part, ": ", nrow(final.dataframe), " rows, but the single item had ", EXPECTED_ROWS[[part]],
       " rows of this part.", call.=FALSE)

## A file over the limit is not kept in Git; a public TSV over it means this item must be sliced further
check_size <- function(path) {
  mib <- file.size(path) / 1024^2
  if(mib > size_limit_mib)
    stop(basename(path), " is ", round(mib, 1), " MiB, over the ", size_limit_mib, " MiB kept in Git: ",
         "slice this item further (AGENTS.md, \"File size and GitHub\").", call.=FALSE)
  invisible(mib)
}

csv_path <- file.path(folder, paste0(item_name, ".csv"))
write.csv(final.dataframe, csv_path, row.names = FALSE, na = "", fileEncoding = "UTF-8")
check_size(csv_path)
message("Wrote: ", csv_path, " (", nrow(final.dataframe), " rows)")

## ---- public TSV --------------------------------------------------------------
if(!is.na(base)) {
  fc <- readxl::read_excel(file.path(base, "__ReadMe.xlsx"), sheet = "Sheet1")
  item_encoded <- fc$`Item encoded`[match(item_name, fc$`Item name`)]
  public_dir <- file.path(base, "__Public", "comparative-data")
  if(is.na(item_encoded) || !nzchar(item_encoded)) warning("Registry row pending for ", item_name, "; public TSV skipped.")
  else if(!dir.exists(public_dir)) warning("Public directory unavailable; public TSV skipped.")
  else {
    tsv_path <- file.path(public_dir, paste0(item_encoded, ".tsv"))
    utils::write.table(final.dataframe, tsv_path, sep = "\t", row.names = FALSE, na = "")
    check_size(tsv_path)
    message("Wrote: ", tsv_path)
  }
} else warning("Repository root not found; public TSV skipped.")

cat(item_name, ":", nrow(final.dataframe), "rows x", ncol(final.dataframe), "columns;",
    length(TRAIT), "trait columns;",
    length(unique(paste(final.dataframe$genus, final.dataframe$species))), "binomials;",
    length(unique(na.omit(final.dataframe$reference))), "distinct source strings;",
    sum(is.na(final.dataframe$reference)), "records with no source string\n")
