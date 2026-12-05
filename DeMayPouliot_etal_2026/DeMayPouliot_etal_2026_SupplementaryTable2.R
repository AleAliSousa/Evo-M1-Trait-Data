## DeMayPouliot_etal_2026_SupplementaryTable2.R -- journal-supplied workbook -> analysis CSV + public TSV
##
## DeMay-Pouliot, L., Rothman, R. S., Mathew, V., McNamara, M., Berrios, A., Parks, A. N., Vanier, D. R.,
##   Amunts, K., & Smaers, J. B. (2026). Parallel evolutionary expansion of prefrontal projecting cerebellar
##   lobules in primates. Brain, Behavior and Evolution. Advance online publication (30 Jul 2026).
##   https://doi.org/10.1159/bbe/abqag001
##   Supplement: Karger figshare, https://doi.org/10.6084/m9.figshare.33143711 (CC BY 4.0, posted 3 Aug 2026).
##
## Item: Supplementary Table 2, "Supplementary Table2: Volumetric estimations of all individuals for all brain
##   regions considered" (caption as printed in cell A1, without a space before "2").
##
## Frozen source -- DIGITAL-NATIVE, NO DERIVED SNAPSHOT (build HOWTO sec. 0a, form b): the untouched journal
##   file "Supplementary material-SI_Table_2.xlsx" is kept under its original name in this folder (26,592 bytes,
##   sha256 23aa0824b5ff998a70b431aefcbf0c3b9c0f723624a720974bb15479f02c0065; added by the owner 4 Dec 2026).
##   This script only reads it. One sheet ('Sheet1'): A1 caption; row 2 header (9 columns, A-I); rows 3-105 one
##   specimen each; no formulas, no blank or footnote rows. 83 specimen codes are stored as numbers, 20 as text.
##
## Observation level: one row = one specimen (one brain). Species means are left to the merge.
## Units: not printed. The values are cubic millimetres (mm3): human whole cerebellum 124,594-196,240 (125-196
##   cm3); Galago senegalensis 672, Galagoides demidoff 413 and Perodicticus potto 1699 equal the cerebellum
##   volumes (mm3) of Stephan, Frahm & Baron (1981) Table II. No conversion is made.
## Side: not printed; the magnitudes are those of whole (both-sided) structures. Not confirmed from the
##   article Methods (the article is not in this folder).
## Regions (printed header -> column): whole cerebellum; Anterior (anterior lobe); Vermal VI-IX (vermal lobules
##   VI-IX); HVI (hemispheric lobule VI); CI (Crus I); CII-HVIIb (Crus II with HVIIb); HVIII-IX (hemispheric
##   lobules VIII-IX). "CI" is Crus I in Supplementary Figure 1 ("Lobule Crus I", axis "x-fold CI to Anterior").
##
## Outputs of 2026-12-04 were first written by a Python mirror of this script. R run 2026-12-04 on the owner's Mac:
##   CSV and public TSV byte-identical to the mirror's; table checks 105 pass, 3 mismatch; validation 8 pass,
##   errata check skipped (no errata file).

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
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))        # DeMayPouliot_etal_2026_SupplementaryTable2
base <- local({ d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (!file.exists(file.path(d, "__ReadMe.xlsx"))) stop("No __ReadMe.xlsx found above ", folder, call. = FALSE)
  d })
frozen <- file.path(folder, "Supplementary material-SI_Table_2.xlsx")
if (!file.exists(frozen)) stop("Frozen journal workbook missing: ", frozen,
  " -- download it from https://doi.org/10.6084/m9.figshare.33143711 and keep it untouched.", call. = FALSE)
library(readxl)

## ---- 1. Read the frozen workbook: every cell as stored, positional ----
## col_types = "list": numbers stay numbers, text stays text, blank cells are NA.
raw <- suppressMessages(readxl::read_excel(frozen, sheet = "Sheet1", col_names = FALSE, col_types = "list"))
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
## Numbers: a number stays as stored; a blank or any text stops the build (the table has no blanks).
num <- function(x, col) vapply(x, function(v) {
  if (length(v) == 0L || is.na(v)) stop("blank cell in ", col, call. = FALSE)
  if (is.numeric(v)) return(as.numeric(v))
  stop("non-numeric cell in ", col, ": ", as.character(v), call. = FALSE)
}, numeric(1), USE.NAMES = FALSE)
row_txt <- function(r) txt(lapply(seq_len(ncol(raw)), function(j) raw[[j]][[r]]))

caption <- "Supplementary Table2: Volumetric estimations of all individuals for all brain regions considered"
printed_header <- c("Species", "Specimen", "whole cerebellum", "Anterior", "Vermal VI-IX", "HVI", "CI",
                    "CII-HVIIb", "HVIII-IX")
if (!identical(row_txt(1)[1], caption) || any(!is.na(row_txt(1)[-1])))
  stop("cell A1 is not the printed caption (or row 1 holds more cells)", call. = FALSE)
if (ncol(raw) < 9L || !identical(row_txt(2)[1:9], printed_header))
  stop("unexpected header in row 2", call. = FALSE)
if (ncol(raw) > 9L && any(!is.na(unlist(lapply(10:ncol(raw), function(j) txt(raw[[j]]))))))
  stop("cells found right of column I", call. = FALSE)
blank <- vapply(seq_len(nrow(raw)), function(r) all(is.na(row_txt(r))), logical(1))
rows  <- setdiff(which(!blank), 1:2)                         # Excel row numbers
if (length(rows) != 103L || !identical(as.integer(rows), 3:105)) stop("expected data rows 3-105", call. = FALSE)
P <- function(j) raw[[j]][rows]                              # printed column j, data rows only

## ---- 2. Analysis table: one row per specimen, printed row and column order ----
## Column names: the printed header with the unit (mm3, not printed: see the header notes).
vol_cols <- c("WholeCerebellum_Vol.mm3", "Anterior_Vol.mm3", "VermalVI_IX_Vol.mm3", "HVI_Vol.mm3",
              "CI_Vol.mm3", "CII_HVIIb_Vol.mm3", "HVIII_IX_Vol.mm3")
species_as_published <- txt(P(1))
specimen_id          <- txt(P(2))                            # codes stored as numbers are written without decimals
if (any(is.na(species_as_published)) || any(is.na(specimen_id))) stop("blank species or specimen", call. = FALSE)
final.dataframe <- data.frame(source_row = as.integer(rows), species_as_published = species_as_published,
                              specimen_id = specimen_id, stringsAsFactors = FALSE, check.names = FALSE)
for (k in seq_along(vol_cols)) final.dataframe[[vol_cols[k]]] <- num(P(k + 2L), printed_header[k + 2L])

## ---- 3. Table checks (build HOWTO sec. 7a): article statements and the part-whole relation; values never changed ----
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
V   <- as.matrix(fd[, vol_cols])
lbl <- paste0(sp, " ", fd$specimen_id, " (row ", fd$source_row, ")")

## 3a. Sample statements of the article (Abstract): "51 primate species (103 specimens)".
add_check("text_specimens", "specimen rows vs '103 specimens' (Abstract)", nrow(fd), 103, 0, nrow(fd) == 103L)
add_check("text_species", "printed species labels vs '51 primate species' (Abstract)",
          length(unique(sp)), 51, 0, length(unique(sp)) == 51L,
          "labels counted as printed: 4 are trinomials (Gorilla_gorilla_gorilla, Pan_troglodytes_troglodytes, Eulemur_fulvus_albifrons, Varecia_variegata_variegata)")

## 3b. Part-whole: the six regions are non-overlapping parts of the cerebellum, so their sum must stay below the
##     whole cerebellum of the same specimen (the regions do not cover lobule X and whatever else the whole holds).
parts <- rowSums(V[, -1, drop = FALSE])
add_check(sprintf("parts_below_whole_row%03d", fd$source_row),
          paste0("sum of Anterior, Vermal VI-IX, HVI, CI, CII-HVIIb and HVIII-IX < whole cerebellum, ", lbl),
          round(parts, 6), V[, 1], 0, parts < V[, 1],
          paste0("sum / whole = ", sprintf("%.3f", parts / V[, 1])))

## 3c. One specimen per code, and no copied cells: a code printed for two species, two regions of one specimen
##     with the same value, or two specimens with the same value in one column (equality of the stored numbers).
flags <- rep(NA_character_, nrow(fd))
add_flag <- function(i, msg) flags[i] <<- ifelse(is.na(flags[i]), msg, paste(flags[i], msg, sep = "; "))
dup_codes <- unique(fd$specimen_id[duplicated(fd$specimen_id)])
for (code in dup_codes) {
  i <- which(fd$specimen_id == code)
  add_check(paste0("specimen_code_", code), paste0("specimen code ", code, " printed once (expected)"),
            length(i), 1, 0, FALSE, paste0("printed for ", paste(lbl[i], collapse = " and ")))
  for (k in i) add_flag(k, paste0("specimen code also printed for ", paste(lbl[setdiff(i, k)], collapse = ", ")))
}
if (!length(dup_codes)) add_check("specimen_code_unique", "specimen codes printed once (expected)", 0, 0, 0, TRUE)
n_within <- 0L
for (r in seq_len(nrow(fd))) {
  x <- V[r, ]
  for (val in unique(x[duplicated(x)])) {                     # compared as stored doubles, no text round trip
    cols <- printed_header[2L + which(x == val)]
    n_within <- n_within + 1L
    add_check(sprintf("identical_cells_row%03d", fd$source_row[r]),
              paste0("different regions of one specimen carry different values, ", lbl[r]),
              paste(cols, collapse = " = "), "different values", NA, FALSE,
              paste0("both print ", format(val, digits = 15)))
    add_flag(r, paste0(paste(cols, collapse = " and "), " identical (", format(val, digits = 15), ")"))
  }
}
if (!n_within) add_check("identical_cells", "regions of one specimen with identical values (expected none)", 0, 0, 0, TRUE)
n_between <- 0L
for (k in seq_along(vol_cols)) {
  x <- V[, k]
  for (val in unique(x[duplicated(x)])) {
    i <- which(x == val)
    n_between <- n_between + 1L
    add_check(paste0("identical_values_", vol_cols[k], "_", paste(fd$source_row[i], collapse = "_")),
              paste0("different specimens carry different values in '", printed_header[k + 2L], "'"),
              paste(lbl[i], collapse = " = "), "different values", NA, FALSE,
              paste0("all print ", format(val, digits = 15)))
    for (m in i) add_flag(m, paste0(printed_header[k + 2L], " identical to ", paste(lbl[setdiff(i, m)], collapse = ", "),
                                    " (", format(val, digits = 15), ")"))
  }
}
if (!n_between) add_check("identical_values", "specimens with identical values in one column (expected none)", 0, 0, 0, TRUE)

table_checks <- do.call(rbind, tc)
if (any(table_checks$status == "mismatch"))
  warning(sum(table_checks$status == "mismatch"), " table check(s) did not pass -- values kept as printed; ",
          "see the ReadMe '## Table checks'", call. = FALSE)

final.dataframe$value_flags       <- flags
final.dataframe$observation_level <- "specimen (one brain); volumes in mm3 (unit not printed)"
final.dataframe$source_locator    <- paste0("Supplementary material-SI_Table_2.xlsx, Sheet1, row ", rows)

## ---- 4. Write the analysis CSV ----
write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")), row.names = FALSE, na = "",
          fileEncoding = "UTF-8")

## ---- 5. Public TSV: Item encoded looked up by Item name in __ReadMe.xlsx ----
filecodes <- readxl::read_excel(file.path(base, "__ReadMe.xlsx"), sheet = "Sheet1")
item_encoded <- filecodes$`Item encoded`[match(item_name, filecodes$`Item name`)]
tsv_path <- NA_character_
if (length(item_encoded) != 1L || is.na(item_encoded) || !nzchar(item_encoded) || grepl("_$|\\s", item_encoded)) {
  ## CONVENTION-OK: no TSV under a guessed name. Expected: 10.1159%2Fbbe%2Fabqag001_SupplementaryTable2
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
message(item_name, ": ", nrow(final.dataframe), " specimen rows, ", length(unique(final.dataframe$species_as_published)),
        " printed species labels; table checks: ", paste(names(table(table_checks$status)), table(table_checks$status),
                                                       sep = " = ", collapse = ", "))
