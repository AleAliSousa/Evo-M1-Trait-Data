## Maliković_etal_2025_EcoEvoHippoNeuronNumbers.R -- born-digital Dryad workbook -> analysis CSV + public TSV
##
## Malikovic, J., Cantalapiedra, J. L., Vinciguerra, L., Schonbachler, K., Destro, A. L. F., Rodger, J.,
##   Jorimann, M., Las, L., Horpel, S. G., Wolfer, D. P., Slomianka, L., & Amrein, I. (2025). Traces of
##   phylogeny and ecology in hippocampal neuron numbers. PNAS Nexus, 4(9), pgaf261.
##   https://doi.org/10.1093/pnasnexus/pgaf261   (names with their diacritics: see the README)
##   Data: Dryad https://doi.org/10.5061/dryad.kd51c5bht (CC0). Registry col C holds this DOI, so the
##   Item encoded starts 10.5061%2Fdryad.kd51c5bht_.
##
## Item: the paper's "specimen-based primary dataset" (Methods), Dryad file
##   EcoEvoHippo_Neuron_Numbers_Hippocampus.xlsx (the article's Data Availability prints
##   "EcoEvoHippo_Neuron_numbers_Hippocampus.xlsx"; the Dryad README and the file use capital N).
##   Sheets: 'read_me' (column notes; rows 1-2 in red say how to replicate the analysis),
##   'data' (one row per specimen), 'sources_and_permits' (per species: number of specimens, source of the
##   cell numbers, source of the material / permits).
##
## Frozen source -- DIGITAL-NATIVE, NO DERIVED SNAPSHOT (build HOWTO sec. 0a, form b): the untouched Dryad
##   file is kept under its original name in this folder (sha256
##   3145ff15733bd495ec4c599c8860823b9ecea481f703a4fa2ec9adf71130dba7, 158,650 bytes; saved by the owner
##   2026-12-04). This script only reads it. The workbook holds no formulas; readxl reads the stored values.
##   Layout of sheet 'data': row 1 = header (62 columns, A-BJ); rows 2-485 = 484 specimen rows; no blank
##   or footnote rows. Empty cells mean "not available" (read_me row 4).
##
## Observation level: one row = one specimen (one animal or one human donor). Neuron numbers are UNILATERAL
##   optical-fractionator estimates (one hemisphere; Methods "Stereology"): never doubled here.
## Data role: both. Rows with data_source 'this_study' are primary (223); the other 261 rows re-report
##   per-specimen values published before (data_source names the work; reference_tables/<item>_references.csv).
## HIL is printed WITHOUT the reflected blade of CA3 (RB). The paper's analysis added RB to HIL
##   (read_me row 1; Methods "Definitions of neuron populations"); this script keeps both as printed. HIL + RB is
##   used only by the checks against the article text, in internal_checks/ (moved from section 4 on 2026-12-05).
##
## Outputs of 2026-12-04 were written by a Python mirror of this script: R run 2026-12-05 (outputs byte-identical to the Python mirror).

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
## The folder name carries a c-acute: compare names in Unicode NFC so a decomposed file name still matches.
nfc <- function(x) {
  x <- enc2utf8(as.character(x))
  if (requireNamespace("stringi", quietly = TRUE)) stringi::stri_trans_nfc(x) else x
}
folder    <- dirname(.sp)
item_name <- nfc(tools::file_path_sans_ext(basename(.sp)))   # Malikovic (c-acute) _etal_2025_EcoEvoHippoNeuronNumbers
base <- local({ d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (!file.exists(file.path(d, "__ReadMe.xlsx"))) stop("No __ReadMe.xlsx found above ", folder, call. = FALSE)
  d })
frozen <- file.path(folder, "EcoEvoHippo_Neuron_Numbers_Hippocampus.xlsx")
if (!file.exists(frozen)) stop("Frozen Dryad workbook missing: ", frozen,
  " -- download it from https://doi.org/10.5061/dryad.kd51c5bht and keep it untouched.", call. = FALSE)
library(readxl)

## ---- 1. Read the frozen workbook: every cell as stored, positional ----
## col_types = "list": numbers stay numbers, text stays text, blank (and empty-string) cells are NA.
read_sheet <- function(sheet) suppressMessages(readxl::read_excel(frozen, sheet = sheet,
                                                   col_names = FALSE, col_types = "list"))
cell_chr <- function(x) vapply(x, function(v) {              # one cell as text (numbers: 15 significant digits)
  if (length(v) == 0L || is.na(v)) return(NA_character_)
  if (is.logical(v)) return(if (v) "TRUE" else "FALSE")
  if (is.numeric(v)) return(format(v, digits = 15, scientific = FALSE, trim = TRUE))
  as.character(v)
}, character(1), USE.NAMES = FALSE)
## Text: U+00A0 -> space, runs of white space -> one space, trimmed; blanks -> NA. Nothing else changes.
txt <- function(x) {
  x <- trimws(gsub("[[:space:]]+", " ", gsub("\u00a0", " ", cell_chr(x), fixed = TRUE)))
  x[!is.na(x) & x == ""] <- NA_character_
  x
}
## Numbers: a number stays as stored; blanks -> NA; any text stops the build.
num <- function(x, col) vapply(x, function(v) {
  if (length(v) == 0L || is.na(v)) return(NA_real_)
  if (is.numeric(v)) return(as.numeric(v))
  s <- trimws(gsub("\u00a0", " ", as.character(v), fixed = TRUE))
  if (s == "") return(NA_real_)
  stop("non-numeric cell in ", col, ": ", s, call. = FALSE)
}, numeric(1), USE.NAMES = FALSE)
int <- function(x, col) {                                    # counts and sampling settings: whole numbers only
  v <- num(x, col)
  if (any(!is.na(v) & v != round(v))) stop("non-integer value in ", col, call. = FALSE)
  as.integer(v)
}

raw <- read_sheet("data")
row_txt <- function(r) txt(lapply(seq_len(ncol(raw)), function(j) raw[[j]][[r]]))
pops <- c("GC", "HIL", "CA3", "CA1", "SUB", "RB")
sampling <- c("", "_CE0", "_CE1", "_xy", "_disector", "_ssf", "_sections_analyzed", "_cell_counted")
printed_header <- c("species_latin", "ID", "data_source", "common_name", "order", "family",
                    "used_for_this_study", "brain_weight", "brain_weight_plus_estimates", "body_weight",
                    "body_weight_plus_estimates", "age", "age_category", "sex",
                    as.vector(t(outer(pops, sampling, paste0))))
if (ncol(raw) < 62L || !identical(row_txt(1)[1:62], printed_header))
  stop("unexpected header in row 1 of sheet 'data'", call. = FALSE)
if (ncol(raw) > 62L && any(!is.na(unlist(lapply(63:ncol(raw), function(j) txt(raw[[j]]))))))
  stop("cells found right of column BJ in sheet 'data'", call. = FALSE)
blank <- vapply(seq_len(nrow(raw)), function(r) all(is.na(row_txt(r))), logical(1))
rows  <- setdiff(which(!blank), 1L)                          # Excel row numbers
if (length(rows) != 484L || min(rows) != 2L || max(rows) != 485L) stop("expected data rows 2-485", call. = FALSE)
P <- function(name) raw[[match(name, printed_header)]][rows] # printed column, data rows only

## read_me rows 1-2 (red) say how the paper's analysis used the file; checked so a new release is noticed.
rm_raw <- read_sheet("read_me")
rm_a <- txt(rm_raw[[1]][1:2])
if (!grepl("add reflected blade (RB) cell numbers to hilar (HIL) cell numbers", rm_a[1], fixed = TRUE) ||
    !grepl("select 'used_for_this_study' == Yes", rm_a[2], fixed = TRUE))
  stop("sheet 'read_me' rows 1-2 changed: re-read the replication notes", call. = FALSE)

## ---- 2. Analysis table: one row per specimen, printed column order ----
species_as_published <- txt(P("species_latin"))
data_source <- txt(P("data_source"))
used        <- txt(P("used_for_this_study"))
sex         <- txt(P("sex"))
age_cat     <- txt(P("age_category"))
if (!all(used %in% c("Yes", "No"))) stop("used_for_this_study is not Yes/No on every row", call. = FALSE)
if (!all(sex %in% c("m", "f", NA))) stop("unexpected sex code", call. = FALSE)
if (!all(age_cat %in% c("young", "adult", NA))) stop("unexpected age_category", call. = FALSE)
if (any(is.na(species_as_published)) || any(is.na(data_source))) stop("blank species or data_source", call. = FALSE)

## Units (read_me): brain and body weight in g, age in months, xy step and disector frame in micrometres;
## ssf printed as the denominator of the section sampling fraction (12 = every 12th section).
## Project unit added beside the printed brain weight: g x 1000 -> mg (house sec. 6). Body weight is in g.
bw  <- num(P("brain_weight"), "brain_weight")
bwp <- num(P("brain_weight_plus_estimates"), "brain_weight_plus_estimates")
bdw <- num(P("body_weight"), "body_weight")
bdp <- num(P("body_weight_plus_estimates"), "body_weight_plus_estimates")
final.dataframe <- data.frame(
  source_row                    = as.integer(rows),
  species_as_published          = species_as_published,
  specimen_id                   = txt(P("ID")),
  data_source                   = data_source,
  data_role                     = ifelse(data_source == "this_study", "primary", "secondary"),
  common_name                   = txt(P("common_name")),
  order                         = txt(P("order")),
  family                        = txt(P("family")),
  used_for_this_study           = used,
  brain_weight_g                = bw,
  brain_weight_mg               = bw * 1000,
  brain_weight_plus_estimates_g = bwp,
  brain_weight_plus_estimates_mg = bwp * 1000,
  brain_weight_plus_estimates_is_estimate = ifelse(is.na(bwp), NA, is.na(bw)),
  body_weight_g                 = bdw,
  body_weight_plus_estimates_g  = bdp,
  body_weight_plus_estimates_is_estimate = ifelse(is.na(bdp), NA, is.na(bdw)),
  age_months                    = int(P("age"), "age"),
  age_category                  = age_cat,
  sex                           = sex,
  stringsAsFactors = FALSE, check.names = FALSE)
for (p in pops) {                                            # 8 printed columns per population, names kept
  final.dataframe[[p]]                         <- num(P(p), p)
  final.dataframe[[paste0(p, "_CE0")]]         <- num(P(paste0(p, "_CE0")), paste0(p, "_CE0"))
  final.dataframe[[paste0(p, "_CE1")]]         <- num(P(paste0(p, "_CE1")), paste0(p, "_CE1"))
  final.dataframe[[paste0(p, "_xy")]]          <- int(P(paste0(p, "_xy")), paste0(p, "_xy"))
  dis <- txt(P(paste0(p, "_disector")))
  if (any(!is.na(dis) & !grepl("^[0-9.]+x[0-9.]+x[0-9.]+$", dis)))
    stop("unexpected disector format in ", p, "_disector", call. = FALSE)
  final.dataframe[[paste0(p, "_disector")]]    <- dis
  final.dataframe[[paste0(p, "_ssf")]]         <- int(P(paste0(p, "_ssf")), paste0(p, "_ssf"))
  final.dataframe[[paste0(p, "_sections_analyzed")]] <- int(P(paste0(p, "_sections_analyzed")), paste0(p, "_sections_analyzed"))
  final.dataframe[[paste0(p, "_cell_counted")]] <- int(P(paste0(p, "_cell_counted")), paste0(p, "_cell_counted"))
}
pops5 <- c("GC", "HIL", "CA3", "CA1", "SUB")
if (any(is.na(as.matrix(final.dataframe[, pops5])))) stop("a GC-SUB neuron number is blank", call. = FALSE)

## ---- 3. Same specimen twice? (flag only; nothing is dropped) ----
## (a) all five numbers identical; (b) same species, same age and sex, and at least 4 of the 5 numbers
## within 2% (one donor re-reported with a re-estimated population). Partners go to possible_same_specimen_as.
fd <- final.dataframe
X  <- as.matrix(fd[, pops5])
same_pairs <- list()
for (s in unique(fd$species_as_published)) {
  idx <- which(fd$species_as_published == s)
  if (length(idx) < 2L) next
  for (a in seq_along(idx)[-length(idx)]) for (b in (a + 1L):length(idx)) {
    i <- idx[a]; j <- idx[b]
    if (all(X[i, ] == X[j, ])) {
      same_pairs[[length(same_pairs) + 1L]] <- c(i, j, 1L)
    } else if (!is.na(fd$age_months[i]) && !is.na(fd$age_months[j]) && fd$age_months[i] == fd$age_months[j] &&
               !is.na(fd$sex[i]) && !is.na(fd$sex[j]) && fd$sex[i] == fd$sex[j] &&
               sum(abs(X[i, ] - X[j, ]) <= 0.02 * pmax(X[i, ], X[j, ])) >= 4L) {
      same_pairs[[length(same_pairs) + 1L]] <- c(i, j, 2L)
    }
  }
}
partner <- rep(NA_character_, nrow(fd))
for (pr in same_pairs) {
  for (k in 1:2) {
    me <- pr[k]; other <- fd$source_row[pr[3 - k]]
    partner[me] <- if (is.na(partner[me])) as.character(other) else paste(partner[me], other, sep = "; ")
  }
}
final.dataframe$hemisphere                <- "one hemisphere (unilateral estimate; side not stated)"
final.dataframe$possible_same_specimen_as <- partner
final.dataframe$observation_level         <- "specimen (one animal or human donor); unilateral neuron numbers"
final.dataframe$source_locator            <- paste0("EcoEvoHippo_Neuron_Numbers_Hippocampus.xlsx, sheet 'data', row ", rows)

## ---- 4. Table checks (build HOWTO sec. 7a): relations the workbook defines; values are never changed ----
tc <- list()
add_check <- function(check_id, basis, observed, printed, tolerance, ok, note = "") {
  if (!length(check_id)) return(invisible(NULL))
  difference <- if (is.numeric(observed) && is.numeric(printed)) observed - printed else NA_real_
  tc[[length(tc) + 1L]] <<- data.frame(check_id = check_id, basis = basis,
    observed = as.character(observed), printed = as.character(printed), difference = difference,
    tolerance = tolerance, status = ifelse(is.na(ok), "not_evaluable", ifelse(ok, "pass", "mismatch")),
    note = note, stringsAsFactors = FALSE)
}
fd  <- final.dataframe
sp  <- fd$species_as_published

## 4a. Rows per species vs '# of specimens' in sheet 'sources_and_permits' (rows 2-80, one per species).
sp_raw <- read_sheet("sources_and_permits")
sp_hdr <- c("Species", "# of specimens", "Source of cell numbers", "Source / Permits of material")
if (!identical(txt(lapply(1:4, function(j) sp_raw[[j]][[1]])), sp_hdr))
  stop("unexpected header in sheet 'sources_and_permits'", call. = FALSE)
sp_blank <- vapply(seq_len(nrow(sp_raw)), function(r) all(is.na(txt(lapply(1:4, function(j) sp_raw[[j]][[r]])))), logical(1))
sp_rows  <- setdiff(which(!sp_blank), 1L)
sp_name  <- txt(sp_raw[[1]][sp_rows])
sp_n     <- int(sp_raw[[2]][sp_rows], "# of specimens")
label_alias <- c(C57BL6 = "C57B6")       # printed C57BL6 in this sheet and C57B6 in sheet 'data' (used for this check only)
sp_data  <- ifelse(sp_name %in% names(label_alias), unname(label_alias[sp_name]), sp_name)
obs <- vapply(sp_data, function(s) sum(sp == s), integer(1), USE.NAMES = FALSE)
add_check(paste0("n_specimens_", sp_name),
          paste0("rows in sheet 'data' vs '# of specimens' in sheet 'sources_and_permits', ", sp_name),
          obs, sp_n, 0, obs == sp_n,
          ifelse(sp_name %in% names(label_alias), "label printed C57BL6 here and C57B6 in sheet 'data'", ""))
missing_sp <- setdiff(unique(sp), sp_data)
add_check("species_in_sources_sheet", "species of sheet 'data' missing from sheet 'sources_and_permits' (expected none)",
          length(missing_sp), 0, 0, length(missing_sp) == 0L, paste(missing_sp, collapse = "; "))

## 4b. One used_for_this_study flag per species. (The article's sample statements, Methods grand mean and Results
##     correlations, formerly 4b-4d, are checked in internal_checks/ since 2026-12-05.)
mixed <- names(which(tapply(fd$used_for_this_study, sp, function(x) length(unique(x)) > 1L)))
add_check("used_flag_per_species", "species whose rows differ in used_for_this_study (expected none)",
          length(mixed), 0, 0, length(mixed) == 0L, paste(mixed, collapse = "; "))

## 4e. '..._plus_estimates' equals the measured weight wherever the measured weight is printed (read_me: the
##     plus_estimates columns only fill missing values). Tolerance: half a unit of the last decimal printed in the
##     measured column (e.g. 0.93 printed, 0.925 in plus_estimates: pass).
ndec <- function(x) vapply(x, function(v) { s <- format(v, digits = 15, scientific = FALSE, trim = TRUE)
  if (grepl(".", s, fixed = TRUE)) nchar(sub("^[^.]*\\.", "", s)) else 0L }, integer(1), USE.NAMES = FALSE)
for (w in list(c("brain_weight_g", "brain_weight_plus_estimates_g", "brain_weight"),
               c("body_weight_g", "body_weight_plus_estimates_g", "body_weight"))) {
  a <- fd[[w[1]]]; b <- fd[[w[2]]]
  i <- which(!is.na(a) & !is.na(b))
  tol <- 0.5 * 10^(-ndec(a[i]))
  add_check(sprintf("%s_plus_estimates_row%03d", w[3], fd$source_row[i]),
            paste0(w[3], "_plus_estimates = ", w[3], " where both are printed, ", sp[i], " ", ifelse(is.na(fd$specimen_id[i]), "", fd$specimen_id[i])),
            b[i], a[i], tol, abs(b[i] - a[i]) <= tol + 1e-9)
}

## 4f. One specimen per row: no two rows with the same five numbers, and no donor reported twice (section 3).
if (length(same_pairs)) {
  for (pr in same_pairs) add_check(sprintf("same_specimen_rows%03d_%03d", fd$source_row[pr[1]], fd$source_row[pr[2]]),
    paste0(if (pr[3] == 1L) "all five neuron numbers identical: " else "same age and sex, >= 4 of 5 neuron numbers within 2%: ",
           sp[pr[1]], " ", fd$data_source[pr[1]], " ", ifelse(is.na(fd$specimen_id[pr[1]]), "", fd$specimen_id[pr[1]]),
           " vs ", fd$data_source[pr[2]], " ", ifelse(is.na(fd$specimen_id[pr[2]]), "", fd$specimen_id[pr[2]])),
    fd$source_row[pr[2]], fd$source_row[pr[1]], NA, FALSE,
    "kept as printed; flagged in possible_same_specimen_as (count one specimen once)")
} else add_check("same_specimen", "rows that repeat a specimen (expected none)", 0, 0, 0, TRUE)

table_checks <- do.call(rbind, tc)
if (any(table_checks$status == "mismatch"))
  warning(sum(table_checks$status == "mismatch"), " table check(s) did not pass -- values kept as printed; ",
          "see the ReadMe '## Table checks'", call. = FALSE)

## ---- 5. Write the analysis CSV ----
write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")), row.names = FALSE, na = "",
          fileEncoding = "UTF-8")

## ---- 6. Public TSV: Item encoded looked up by Item name in __ReadMe.xlsx ----
filecodes <- readxl::read_excel(file.path(base, "__ReadMe.xlsx"), sheet = "Sheet1")
item_encoded <- filecodes$`Item encoded`[match(item_name, nfc(filecodes$`Item name`))]
tsv_path <- NA_character_
if (length(item_encoded) != 1L || is.na(item_encoded) || !nzchar(item_encoded) || grepl("_$|\\s", item_encoded)) {
  ## CONVENTION-OK: no TSV under a guessed name. Expected: 10.5061%2Fdryad.kd51c5bht_EcoEvoHippoNeuronNumbers
  warning("No 'Item encoded' in __ReadMe.xlsx for ", item_name, " -- public TSV NOT written.", call. = FALSE)
} else {
  tsv_path <- file.path(base, "__Public", "comparative-data", paste0(item_encoded, ".tsv"))
  utils::write.table(final.dataframe, tsv_path, sep = "\t", row.names = FALSE, na = "", fileEncoding = "UTF-8")
  message("Wrote public TSV: ", tsv_path)
}

## ---- 7. Validate (when the dataset-builder tools are present) ----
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
message(item_name, ": ", nrow(final.dataframe), " specimen rows, ", length(unique(final.dataframe$species_as_published)),
        " printed species labels; table checks: ", paste(names(table(table_checks$status)), table(table_checks$status),
                                                       sep = " = ", collapse = ", "))
