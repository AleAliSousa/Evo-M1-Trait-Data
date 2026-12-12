## =============================================================================
## Myhrvold et al. (2015), Amniote Life-History Database (Aug 2015 release)
## Item: one CLASS of Amniote_Database_References_Aug_2015.csv -- the per-cell source-tracking
## layer of the database. Same shape and row order as Amniote_Database_Aug_2015.csv;
## each cell holds the citation string(s) behind the value in the matching cell there.
## =============================================================================
##
## Split by class on 2026-12-03 (AGENTS.md, "File size and GitHub"): the one item for all three
## classes (Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015.csv) wrote a 33.1 MiB CSV and TSV,
## over the 25 MiB kept in Git. There are now three items, one per class, each built by an
## identical script; the class comes from this script's file name:
##   Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015Aves      (54,348 rows, about 15.2 MiB)
##   Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015Mammalia  (33,662 rows, about 10.8 MiB)
##   Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015Reptilia  (25,091 rows, about 7.1 MiB)
## Every row is the same line the single item wrote (same build, same writer), so the three
## outputs together are the old table, row for row. The new names drop the ".csv" the single
## item's name carried.
##
## Frozen source, shared by the three class items (byte-identical copy of the Ecological Archives
## download; never edited; each item uses the rows of its class):
##   Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015_snapshot.csv
##     == Data_Files/Amniote_Database_References_Aug_2015.csv, md5 58ce0c047162154dd752cfdd16c1dd26
##
## Output:
##   <Item name>.csv                                 long analysis table
##   __Public/comparative-data/<Item encoded>.tsv    public TSV
##
## Missing-value convention as published: -999 (no reference recorded).
##
## Written 2026-12-03 by Microsoft Copilot (AI assistant) from
## Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015.csv.R (now in archive/). R NOT RUN in that
## session; _tools/__apply_size_rule_Myhrvold_20261203.R compares the outputs with the single item's
## before anything is removed.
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
family_stem <- "Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015"
EXPECTED_ROWS <- c(Aves = 54348L, Mammalia = 33662L, Reptilia = 25091L)   # rows the single item wrote per class
size_limit_mib <- 25                                                       # AGENTS.md, "File size and GitHub"
part <- substring(item_name, nchar(family_stem) + 1L)
if(!startsWith(item_name, family_stem) || !part %in% names(EXPECTED_ROWS))
  stop("This script must be named ", family_stem, "<Class>.R with <Class> one of ",
       paste(names(EXPECTED_ROWS), collapse=", "), call.=FALSE)
base <- local({ d<-folder; while(dirname(d)!=d && !file.exists(file.path(d,"__ReadMe.xlsx"))) d<-dirname(d); if(file.exists(file.path(d,"__ReadMe.xlsx"))) d else NA_character_ })

req <- c("readr","dplyr","tidyr","readxl")
miss <- req[!vapply(req, requireNamespace, logical(1), quietly=TRUE)]
if(length(miss)) stop("Install the required package(s): ", paste(miss, collapse=", "), call.=FALSE)
suppressPackageStartupMessages({ library(readr); library(dplyr); library(tidyr) })

ctype_ok <- tryCatch({ Sys.setlocale("LC_CTYPE", "en_US.UTF-8"); grepl("UTF-8", Sys.getlocale("LC_CTYPE"), fixed=TRUE) }, error=function(e) FALSE)
if(!ctype_ok) ctype_ok <- tryCatch({ Sys.setlocale("LC_CTYPE", "C.UTF-8"); grepl("UTF-8", Sys.getlocale("LC_CTYPE"), fixed=TRUE) }, error=function(e) FALSE)
if(!ctype_ok) stop("No UTF-8 LC_CTYPE locale available; citation text would be corrupted on write.", call.=FALSE)

## ---- frozen source (shared by the three class items) ----------------------------
snapshot_file <- file.path(folder, paste0(family_stem, "_snapshot.csv"))
if(!file.exists(snapshot_file)) stop("Missing frozen source: ", snapshot_file, call.=FALSE)
x <- read_csv(snapshot_file, col_types = cols(.default = col_character()),
              show_col_types = FALSE, progress = FALSE)
if(nrow(x) != 21322L || ncol(x) != 36L)
  stop("Expected 21322 x 36 in the frozen source, got ", nrow(x), " x ", ncol(x), call.=FALSE)

TAX <- c("class","order","family","genus","species","subspecies","common_name")
if(!identical(names(x)[seq_along(TAX)], TAX))
  stop("Taxonomy columns are not the published first seven.", call.=FALSE)
TRAIT <- setdiff(names(x), TAX)

## ---- alignment with the value table -----------------------------------------
## The two snapshots must be row-for-row, taxon-for-taxon aligned for a reference cell to name the
## source of the value cell beside it. That comparison needs the sibling (Database) snapshot, so it
## is not made here: it lives in
## internal_checks/Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015.csv_internal_check.R
## (build HOWTO 7b). This script reads only its own snapshot.

## ---- units, from the paper's own field-information table ---------------------
field_info <- read.csv(evom1_source_file("Myhrvold_etal_2015", "Supplemental_Materials/Supplemental_Table_9_Dataset_Field_Information.csv"),
                        skip = 1, stringsAsFactors = FALSE)
names(field_info) <- c("field_number","field_name","units","taxon_group","description")
field_info <- field_info[nzchar(field_info$field_name), ]
hit <- match(TRAIT, field_info$field_name)
if(anyNA(hit))
  stop("Trait column(s) with no Supplemental Table 9 field: ", paste(TRAIT[is.na(hit)], collapse=", "), call.=FALSE)
unit_map <- setNames(field_info$units[hit], TRAIT)

## ---- long form: one row per species row x trait with a recorded reference ----
## row_id is the row number in the whole frozen source, as in the single item.
final.dataframe <- x %>%
  mutate(row_id = seq_len(n())) %>%
  pivot_longer(all_of(TRAIT), names_to = "trait", values_to = "reference") %>%
  filter(!is.na(reference), reference != "-999", nzchar(trimws(reference))) %>%
  mutate(
    subspecies = ifelse(subspecies == "-999", NA_character_, subspecies),
    common_name = ifelse(common_name == "-999", NA_character_, common_name),
    unit = unname(unit_map[trait]),
    ## the compilers' derivation constructs, kept verbatim in `reference`
    cell_form = case_when(
      grepl("^mean of .* from median of [0-9]+\\(", reference) ~ "mean_of_median_select",
      grepl(" from median of [0-9]+\\(", reference)            ~ "median_select",
      grepl("^mean of ", reference)                            ~ "mean_of_two",
      TRUE                                                      ~ "single"
    ),
    data_role = "secondary",
    source_location = "Amniote_Database_References_Aug_2015.csv (per-cell reference string)"
  ) %>%
  select(row_id, class, order, family, genus, species, subspecies, common_name,
         trait, unit, reference, cell_form, data_role, source_location) %>%
  arrange(class, order, family, genus, species, trait) %>%
  ## this item's class: the rows of the single item's table for that class, in the same order
  filter(class == part)

if(any(final.dataframe$reference == "-999")) stop("A retained cell still carries the -999 sentinel.", call.=FALSE)
if(!all(final.dataframe$row_id %in% seq_len(21322L))) stop("row_id outside the frozen source row range.", call.=FALSE)
if(nrow(final.dataframe) != EXPECTED_ROWS[[part]])
  stop(part, ": ", nrow(final.dataframe), " rows, but the single item had ", EXPECTED_ROWS[[part]],
       " rows of this class.", call.=FALSE)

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
    length(TRAIT), "trait columns; class", part, "\n")
print(table(final.dataframe$cell_form))
