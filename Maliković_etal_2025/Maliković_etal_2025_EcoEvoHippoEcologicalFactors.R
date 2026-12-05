## Maliković_etal_2025_EcoEvoHippoEcologicalFactors.R -- born-digital Dryad workbook -> analysis CSV + public TSV
##
## Malikovic, J., Cantalapiedra, J. L., Vinciguerra, L., Schonbachler, K., Destro, A. L. F., Rodger, J.,
##   Jorimann, M., Las, L., Horpel, S. G., Wolfer, D. P., Slomianka, L., & Amrein, I. (2025). Traces of
##   phylogeny and ecology in hippocampal neuron numbers. PNAS Nexus, 4(9), pgaf261.
##   https://doi.org/10.1093/pnasnexus/pgaf261   (names with their diacritics: see the README)
##   Data: Dryad https://doi.org/10.5061/dryad.kd51c5bht (CC0). Registry col C holds this DOI, so the
##   Item encoded starts 10.5061%2Fdryad.kd51c5bht_.
##
## Item: Dryad file EcoEvoHippo_Ecological_Factors.xlsx, the ecological factors of the 65 analysed species
##   (Methods "Phylogenetic generalized least square method"): diet breadth, habitat breadth, home range,
##   social group size and trophic level, taken from PanTHERIA (Jones et al. 2009), vetted and, where
##   necessary, adjusted or estimated by the authors. Sheets:
##   'data'               the values used for the analysis (65 species x 9 columns, header row 1);
##   'data_annotated'     the same values plus column J 'Reference' (reference numbers) and CELL COLOURS
##                        that say which values were supplemented, estimated or corrected;
##   'read_me_references' the PanTHERIA field names and units (rows 6-12), the colour legend (rows 14-17,
##                        colour in A15:A17, meaning in B15:B17) and the numbered references (rows 19-72).
##
## Frozen source -- DIGITAL-NATIVE, NO DERIVED SNAPSHOT (build HOWTO sec. 0a, form b): the untouched Dryad
##   file is kept under its original name in this folder (sha256
##   2b6f74b713186dfd3679e6a98fb21285313f4704c7ddae27e66921a455302083, 36,576 bytes; saved by the owner
##   2026-12-04). This script only reads it. No formulas. Values come from sheet 'data'; the colour of each
##   value cell and the Reference column come from 'data_annotated' (checked equal, value by value).
##
## The colours are data: they are read with tidyxl (readxl does not read fills) and named from the legend
##   cells A15:A17 of 'read_me_references', so no colour is hard-coded here. A value cell without colour is
##   'unmarked' (the legend gives no meaning to it; the build does not claim it is unchanged PanTHERIA).
##
## Observation level: one row = one species (species-level factor values). Data role: secondary.
## The paper ran every test twice: on the 56 species with found values ("56 data", HomeRange printed) and on
## all 65 with the estimates added ("65 data", HomeRange_plus_estimate). in_56_species_set marks the 56.
##
## Outputs of 2026-12-04 were written by a Python mirror of this script: R NOT RUN (Python parity).

options(scipen = 999)
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and Source (save first).", call. = FALSE)
})
nfc <- function(x) {                                         # folder name carries a c-acute: compare in NFC
  x <- enc2utf8(as.character(x))
  if (requireNamespace("stringi", quietly = TRUE)) stringi::stri_trans_nfc(x) else x
}
folder    <- dirname(.sp)
item_name <- nfc(tools::file_path_sans_ext(basename(.sp)))   # Malikovic (c-acute) _etal_2025_EcoEvoHippoEcologicalFactors
base <- local({ d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (!file.exists(file.path(d, "__ReadMe.xlsx"))) stop("No __ReadMe.xlsx found above ", folder, call. = FALSE)
  d })
frozen <- file.path(folder, "EcoEvoHippo_Ecological_Factors.xlsx")
if (!file.exists(frozen)) stop("Frozen Dryad workbook missing: ", frozen,
  " -- download it from https://doi.org/10.5061/dryad.kd51c5bht and keep it untouched.", call. = FALSE)
library(readxl)
if (!requireNamespace("tidyxl", quietly = TRUE))
  stop("Package 'tidyxl' is needed to read the cell colours of sheet 'data_annotated' (the authors' ",
       "annotation of each value): install.packages(\"tidyxl\")", call. = FALSE)

## ---- 1. Read the frozen workbook: every cell as stored, positional ----
read_sheet <- function(sheet) suppressMessages(readxl::read_excel(frozen, sheet = sheet,
                                                   col_names = FALSE, col_types = "list"))
cell_chr <- function(x) vapply(x, function(v) {
  if (length(v) == 0L || is.na(v)) return(NA_character_)
  if (is.logical(v)) return(if (v) "TRUE" else "FALSE")
  if (is.numeric(v)) return(format(v, digits = 15, scientific = FALSE, trim = TRUE))
  as.character(v)
}, character(1), USE.NAMES = FALSE)
txt <- function(x) {                                          # U+00A0 -> space, collapse, trim, blank -> NA
  x <- trimws(gsub("[[:space:]]+", " ", gsub("\u00a0", " ", cell_chr(x), fixed = TRUE)))
  x[!is.na(x) & x == ""] <- NA_character_
  x
}
num <- function(x, col) vapply(x, function(v) {
  if (length(v) == 0L || is.na(v)) return(NA_real_)
  if (is.numeric(v)) return(as.numeric(v))
  s <- trimws(gsub("\u00a0", " ", as.character(v), fixed = TRUE))
  if (s == "") return(NA_real_)
  stop("non-numeric cell in ", col, ": ", s, call. = FALSE)
}, numeric(1), USE.NAMES = FALSE)

factors <- c("DietBreadth", "HabitatBreadth", "HomeRange", "HomeRange_plus_estimate", "SocialGrpSize", "TrophicLevel")
hdr_data <- c("Species", "Order", "Family", factors)
dat <- read_sheet("data")
ann <- read_sheet("data_annotated")
rtx <- function(sh, r) txt(lapply(seq_len(ncol(sh)), function(j) sh[[j]][[r]]))
if (ncol(dat) != 9L || !identical(rtx(dat, 1), hdr_data)) stop("unexpected header of sheet 'data'", call. = FALSE)
if (ncol(ann) != 10L || !identical(rtx(ann, 1), c(hdr_data, "Reference"))) stop("unexpected header of sheet 'data_annotated'", call. = FALSE)
rows <- setdiff(which(vapply(seq_len(nrow(dat)), function(r) any(!is.na(rtx(dat, r))), logical(1))), 1L)
if (length(rows) != 65L || min(rows) != 2L || max(rows) != 66L) stop("expected 65 species rows (2-66) in 'data'", call. = FALSE)
if (nrow(ann) != nrow(dat)) stop("'data' and 'data_annotated' differ in length", call. = FALSE)

## Legend and references (sheet 'read_me_references').
rmr <- read_sheet("read_me_references")
rcell <- function(r, j) txt(list(rmr[[j]][[r]]))
legend_text <- c(supplemented_from_references = "Missing data in PanTHERIA supplemented from references (see below)",
                 estimated_from_distance_data = "Missing home range (km2) data estimated if distance data were available from references (see below)",
                 corrected_from_references    = "Correction of data in PanTHERIA based on references (see below)")
if (!identical(vapply(15:17, function(r) rcell(r, 2), ""), unname(legend_text)) ||
    !identical(rcell(14, 1), "Color coding in data_annotated"))
  stop("colour legend of 'read_me_references' (rows 14-17) changed", call. = FALSE)
if (!identical(rcell(12, 3), "Categorical (1: herbivore, 2: omnivore, 3: carnivore)"))
  stop("TrophicLevel legend changed (read_me_references C12)", call. = FALSE)
ref_rows <- 20:72
ref_no   <- num(lapply(ref_rows, function(r) rmr[[1]][[r]]), "reference number")
if (!identical(ref_no, as.numeric(seq_along(ref_rows))) || !identical(rcell(19, 1), "References"))
  stop("references are not numbered 1-53 in rows 20-72", call. = FALSE)

## Cell colours: tidyxl format of every cell of 'data_annotated' and of the legend cells A15:A17.
fmts <- tidyxl::xlsx_formats(frozen)
fill_sig <- function(id) {
  pf <- fmts$local$fill$patternFill
  paste(pf$patternType[id], pf$fgColor$rgb[id], pf$fgColor$theme[id], round(pf$fgColor$tint[id], 6), sep = "|")
}
cl <- tidyxl::xlsx_cells(frozen, sheets = c("data_annotated", "read_me_references"))
legend_sig <- vapply(15:17, function(r) fill_sig(cl$local_format_id[cl$sheet == "read_me_references" & cl$row == r & cl$col == 1L]), "")
if (anyDuplicated(legend_sig)) stop("legend colours are not distinct", call. = FALSE)
names(legend_sig) <- names(legend_text)
ca <- cl[cl$sheet == "data_annotated", ]
sig_of <- function(r, j) { k <- which(ca$row == r & ca$col == j); if (!length(k)) return(NA_character_); fill_sig(ca$local_format_id[k]) }
status_of <- function(r, j, value) {
  if (is.na(value)) return(NA_character_)
  s <- sig_of(r, j)
  m <- names(legend_sig)[match(s, legend_sig)]
  if (!is.na(m)) return(m)
  if (is.na(s) || grepl("^(NA|none)\\|", s)) return("unmarked")
  stop("cell ", r, ",", j, " of 'data_annotated' has a fill that is not in the legend: ", s, call. = FALSE)
}
## Species, Order, Family and Reference cells carry no colour.
for (r in rows) for (j in c(1:3, 10)) { s <- sig_of(r, j)
  if (!is.na(s) && !grepl("^(NA|none)\\|", s)) stop("unexpected fill in data_annotated row ", r, " col ", j, call. = FALSE) }

## ---- 2. Analysis table: one row per species, printed column order ----
D <- function(j) dat[[j]][rows]
A <- function(j) ann[[j]][rows]
species_as_published <- txt(D(1))
final.dataframe <- data.frame(source_row = as.integer(rows), species_as_published = species_as_published,
                              order = txt(D(2)), family = txt(D(3)), stringsAsFactors = FALSE, check.names = FALSE)
for (k in seq_along(factors)) {
  j <- 3L + k
  v <- num(D(j), factors[k])
  final.dataframe[[factors[k]]] <- v
  final.dataframe[[paste0(factors[k], "_status")]] <- vapply(seq_along(rows), function(i) status_of(rows[i], j, v[i]), "")
  if (factors[k] == "TrophicLevel")
    final.dataframe$TrophicLevel_label <- c("herbivore", "omnivore", "carnivore")[match(v, 1:3)]
}
final.dataframe$in_56_species_set <- !is.na(final.dataframe$HomeRange)
## Reference column: printed text kept; ref_keys = the numbers, '; '-separated (join on ref_key of
## reference_tables/<item>_references.csv); reference_note = text printed in parentheses.
ref_txt <- txt(A(10))
final.dataframe$reference_as_printed <- ref_txt
paren <- regmatches(ref_txt, gregexpr("\\(([^)]*)\\)", ref_txt))
final.dataframe$ref_keys <- vapply(seq_along(ref_txt), function(i) {
  k <- trimws(strsplit(gsub("\\([^)]*\\)", "", ref_txt[i]), ",", fixed = TRUE)[[1]])
  paste(k[nzchar(k)], collapse = "; ") }, "")
final.dataframe$reference_note <- vapply(paren, function(p) if (length(p)) paste(gsub("^\\(|\\)$", "", p), collapse = "; ") else NA_character_, "")
final.dataframe$observation_level <- "species (ecological factor values for the species)"
final.dataframe$data_role <- "secondary"
final.dataframe$source_locator <- paste0("EcoEvoHippo_Ecological_Factors.xlsx, sheet 'data' row ", rows,
                                         " (colours and Reference: sheet 'data_annotated' row ", rows, ")")

## ---- 3. Table checks (build HOWTO sec. 7a); values are never changed ----
tc <- list()
add_check <- function(check_id, basis, observed, printed, tolerance, ok, note = "") {
  if (!length(check_id)) return(invisible(NULL))
  difference <- if (is.numeric(observed) && is.numeric(printed)) observed - printed else NA_real_
  tc[[length(tc) + 1L]] <<- data.frame(check_id = check_id, basis = basis,
    observed = as.character(observed), printed = as.character(printed), difference = difference,
    tolerance = tolerance, status = ifelse(is.na(ok), "not_evaluable", ifelse(ok, "pass", "mismatch")),
    note = note, stringsAsFactors = FALSE)
}
fd <- final.dataframe

## 3a. 'data' and 'data_annotated' hold the same values (column by column, 65 rows each).
for (j in 1:9) {
  a <- if (j <= 3L) txt(D(j)) else cell_chr(D(j)); b <- if (j <= 3L) txt(A(j)) else cell_chr(A(j))
  same <- sum((is.na(a) & is.na(b)) | (!is.na(a) & !is.na(b) & a == b))
  add_check(paste0("annotated_equals_data_", hdr_data[j]), paste0("rows where 'data_annotated' equals 'data', column ", hdr_data[j]),
            same, 65, 0, same == 65L)
}
## 3b. HomeRange_plus_estimate equals HomeRange wherever HomeRange is printed (read_me_references: the
##     '_plus_estimate' column adds estimates for the missing home ranges).
i <- which(!is.na(fd$HomeRange))
add_check(paste0("home_range_plus_estimate_", fd$species_as_published[i]),
          paste0("HomeRange_plus_estimate = HomeRange where HomeRange is printed, ", fd$species_as_published[i]),
          fd$HomeRange_plus_estimate[i], fd$HomeRange[i], 0, fd$HomeRange_plus_estimate[i] == fd$HomeRange[i])
## 3c. The article's species sets.
add_check("text_species_65", "species rows vs '65 species' ('65 data'; Results, Methods)", nrow(fd), 65, 0, nrow(fd) == 65L)
add_check("text_orders_11", "orders vs '11 orders' (Abstract)", length(unique(fd$order)), 11, 0, length(unique(fd$order)) == 11L)
add_check("text_species_56", "species with HomeRange printed vs 'available for 56 species' ('56 data'; Results)",
          sum(fd$in_56_species_set), 56, 0, sum(fd$in_56_species_set) == 56L)
est <- fd$HomeRange_plus_estimate_status == "estimated_from_distance_data"
add_check("estimates_fill_blank_home_ranges", "rows whose HomeRange is blank vs rows whose HomeRange_plus_estimate is coloured as an estimate",
          sum(is.na(fd$HomeRange) & est %in% TRUE), sum(is.na(fd$HomeRange)), 0,
          identical(is.na(fd$HomeRange), est %in% TRUE))
nh <- sum(is.na(fd$HomeRange) & fd$species_as_published != "homo_sapiens")
add_check("text_eight_species_estimated", "species other than humans with an estimated home range vs 'could not be found for eight species' (Methods)",
          nh, 8, 0, nh == 8L, "humans are the ninth species of the 65 data (Methods: any human value is an estimate)")
other_est <- sum(vapply(setdiff(factors, "HomeRange_plus_estimate"), function(f) sum(fd[[paste0(f, "_status")]] == "estimated_from_distance_data", na.rm = TRUE), 0))
add_check("estimate_colour_only_home_range", "cells outside HomeRange_plus_estimate coloured as a home-range estimate (expected none)",
          other_est, 0, 0, other_est == 0)
## 3d. Value domains printed in 'read_me_references' and the article.
dbr <- fd$DietBreadth; hbr <- fd$HabitatBreadth; tl <- fd$TrophicLevel
add_check("diet_breadth_1_to_8", "DietBreadth values that are whole numbers 1-8 ('max 8', read_me_references C7)",
          sum(dbr %in% 1:8), 65, 0, all(dbr %in% 1:8))
add_check("text_diet_breadth_max_7", "largest DietBreadth vs 'across the range of diet breadth from 1 to 7' (Fig. 5 legend)",
          max(dbr), 7, 0, max(dbr) == 7 && min(dbr) == 1)
add_check("habitat_breadth_1_to_4", "HabitatBreadth values that are whole numbers 1-4 ('max 4', read_me_references C8)",
          sum(hbr %in% 1:4), 65, 0, all(hbr %in% 1:4))
add_check("trophic_level_1_to_3", "TrophicLevel values in 1, 2, 3 (read_me_references C12)", sum(tl %in% 1:3), 65, 0, all(tl %in% 1:3))
add_check("no_blank_factor", "blank cells outside HomeRange (expected none)",
          sum(is.na(as.matrix(fd[, setdiff(factors, "HomeRange")]))), 0, 0, !anyNA(as.matrix(fd[, setdiff(factors, "HomeRange")])))
## 3e. Every printed reference number is in the reference list (1-53).
keys <- unlist(strsplit(fd$ref_keys, "; ", fixed = TRUE))
bad <- setdiff(keys, as.character(ref_no))
add_check("reference_keys_resolve", "printed reference numbers not in the list 1-53 of read_me_references (expected none)",
          length(bad), 0, 0, length(bad) == 0L, paste(bad, collapse = "; "))
unused <- setdiff(as.character(ref_no), keys)
add_check("references_cited", "references of the list never printed in column Reference (expected none)",
          length(unused), 0, 0, length(unused) == 0L, paste(unused, collapse = "; "))

table_checks <- do.call(rbind, tc)
if (any(table_checks$status == "mismatch"))
  warning(sum(table_checks$status == "mismatch"), " table check(s) did not pass -- values kept as printed; ",
          "see the ReadMe '## Table checks'", call. = FALSE)

## ---- 4. Write the analysis CSV ----
write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")), row.names = FALSE, na = "",
          fileEncoding = "UTF-8")

## ---- 5. Public TSV: Item encoded looked up by Item name in __ReadMe.xlsx ----
filecodes <- readxl::read_excel(file.path(base, "__ReadMe.xlsx"), sheet = "Sheet1")
item_encoded <- filecodes$`Item encoded`[match(item_name, nfc(filecodes$`Item name`))]
tsv_path <- NA_character_
if (length(item_encoded) != 1L || is.na(item_encoded) || !nzchar(item_encoded) || grepl("_$|\\s", item_encoded)) {
  ## CONVENTION-OK: no TSV under a guessed name. Expected: 10.5061%2Fdryad.kd51c5bht_EcoEvoHippoEcologicalFactors
  warning("No 'Item encoded' in __ReadMe.xlsx for ", item_name, " -- public TSV NOT written.", call. = FALSE)
} else {
  tsv_path <- file.path(base, "__Public", "comparative-data", paste0(item_encoded, ".tsv"))
  utils::write.table(final.dataframe, tsv_path, sep = "\t", row.names = FALSE, na = "", fileEncoding = "UTF-8")
  message("Wrote public TSV: ", tsv_path)
}

## ---- 6. Validate (when the dataset-builder tools are present) ----
loader <- file.path(base, "_tools", "dataset_builder", "load_dataset_builder.R")
if (file.exists(loader)) {
  source(loader)
  print(validate_dataset_item(
    csv_file           = file.path(folder, paste0(item_name, ".csv")),
    tsv_file           = tsv_path,
    readme_file        = file.path(folder, paste0(item_name, ".README.md")),
    definitions_file   = file.path(folder, "reference_tables", paste0(item_name, "_definitions.csv")),
    frozen_source_file = frozen,
    registry           = filecodes,
    item_name          = item_name,
    item_encoded       = if (is.na(tsv_path)) NULL else item_encoded))
}
message(item_name, ": ", nrow(final.dataframe), " species rows; table checks: ",
        paste(names(table(table_checks$status)), table(table_checks$status), sep = " = ", collapse = ", "))
