## Imam_etal_2026_brainVolumesStephan81.R -- one sheet of an author-deposited workbook -> analysis CSV + public TSV
##
## Imam, N., Kielo, M., Trude, B. M., & Finlay, B. L. (2026). Dual computational systems in the development and
##   evolution of mammalian brains. Sci Adv, 12(17), eaec6112. https://doi.org/10.1126/sciadv.aec6112
##   Deposit: Zenodo, "Code for: Dual computational systems in the development and evolution of mammalian brains",
##   https://doi.org/10.5281/zenodo.18158106 (version 1.0, published 6 Jan 2026, CC BY 4.0). Its one file,
##   dual_systems_code.zip, holds brainVolumes.xlsx: five sheets, one per source compilation.
##
## Item: sheet 'stephan81' of brainVolumes.xlsx.
##   76 species under three group rows (Insectivores, row 2; Prosimians, row 31; Simians, row 53). Columns A-N:
##   Code Number, Species, Total brain, Medulla oblongata, Mesencephalon, Diencephalon, Striatum, Bulbus olfactorius,
##   Bulbus olfactorius accessorius, Lobus piriformis, Hippocampus, Schizocortex, Septum, Neocortex (no Cerebellum).
##   Row 83: "Source: Stephan, Heinz, Heiko Frahm, and Georg Baron. 'New and revised data on volumes of brain
##   structures in insectivores and primates.' Folia primatologica 35.1 (1981): 1-29."
##
## Frozen source -- DIGITAL-NATIVE, NO DERIVED SNAPSHOT (build HOWTO sec. 0a, form b): the untouched workbook
##   "brainVolumes.xlsx" (41,555 bytes, sha256 f725c6954d6ad1a5904b50ad8e44a267d39f7520dd36ba0d3db3044e4be3c565;
##   last saved by Nabil Imam 2026-01-05 16:11 UTC) is kept under its original name in this folder. Five items
##   read it, one sheet each (brainVolumesStephan91Insectivora, brainVolumesStephan81, brainVolumesReep07,
##   brainVolumesFinlay2011, brainVolumesBaron96). This script only reads it.
##
## Data role: SECONDARY --
##   the sheet re-reports Stephan, Frahm & Baron (1981) (built in this repository as Stephan_etal_1981:
##   Tables I-III hold Total brain and the brain-stem parts, Tables IV-VI the telencephalic parts).
## Units: not printed in the workbook. The article plots these volumes as "ln(structure volume mm3)" (Fig. 1A)
##   and the original sources print mm3, so the values are mm3. No conversion.
## Observation level: species (values as compiled in the sheet); volumes in mm3 (unit not printed).
##
## Outputs of 2026-12-08 were written by a Python mirror of this script: R NOT RUN (Python parity).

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
item_name <- tools::file_path_sans_ext(basename(.sp))        # Imam_etal_2026_brainVolumesStephan81
base <- local({ d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (!file.exists(file.path(d, "__ReadMe.xlsx"))) stop("No __ReadMe.xlsx found above ", folder, call. = FALSE)
  d })
frozen <- file.path(folder, "brainVolumes.xlsx")
if (!file.exists(frozen)) stop("Frozen workbook missing: ", frozen, " -- it is inside dual_systems_code.zip at ",
  "https://doi.org/10.5281/zenodo.18158106; keep it untouched under its own name.", call. = FALSE)
library(readxl)
sheet <- "stephan81"
if (!sheet %in% readxl::excel_sheets(frozen)) stop("sheet '", sheet, "' not found in ", basename(frozen), call. = FALSE)

## ---- 1. Read the frozen sheet: every cell as stored, positional ----
## col_types = "list": numbers stay numbers, text stays text, blank cells are NA. A formula cell gives the
## result Excel saved with the workbook (its cached value).
raw <- suppressMessages(readxl::read_excel(frozen, sheet = sheet, col_names = FALSE, col_types = "list"))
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
## Numbers: a number stays as stored; a blank is NA only where allowed; any text stops the build.
num <- function(x, col, blank_ok = FALSE) vapply(x, function(v) {
  if (length(v) == 0L || is.na(v)) {
    if (blank_ok) return(NA_real_)
    stop("blank cell in ", col, call. = FALSE)
  }
  if (is.numeric(v)) return(as.numeric(v))
  stop("non-numeric cell in ", col, ": ", as.character(v), call. = FALSE)
}, numeric(1), USE.NAMES = FALSE)
NC <- 14L                                                   # printed columns A-N
if (ncol(raw) < NC) stop("the sheet has fewer than ", NC, " columns", call. = FALSE)
if (ncol(raw) > NC && any(!is.na(unlist(lapply((NC + 1L):ncol(raw), function(j) txt(raw[[j]]))))))
  stop("cells found right of column N", call. = FALSE)
cells <- lapply(seq_len(nrow(raw)), function(r) txt(lapply(seq_len(NC), function(j) raw[[j]][[r]])))
colA  <- vapply(cells, function(x) x[1], character(1))
nonblank <- vapply(cells, function(x) any(!is.na(x)), logical(1))
note_rows <- which(!is.na(colA) & grepl("^(Source|Note):", colA))
source_note <- colA[note_rows[grepl("^Source:", colA[note_rows])]]
if (length(source_note) != 1L) stop("expected one 'Source:' note below the table", call. = FALSE)
P <- function(j) lapply(rows, function(r) raw[[j]][[r]])     # printed column j, data rows only (set below)
fmt <- function(x, d = 3) sprintf(paste0("%.", d, "f"), x)

## ---- table-check helper (build HOWTO sec. 7a): results stay in memory; values are never changed ----
tc <- list()
add_check <- function(check_id, basis, observed, printed, tolerance, ok, note = "") {
  if (!length(check_id)) return(invisible(NULL))
  difference <- if (is.numeric(observed) && is.numeric(printed)) observed - printed else NA_real_
  tc[[length(tc) + 1L]] <<- data.frame(check_id = check_id, basis = basis,
    observed = as.character(observed), printed = as.character(printed), difference = difference,
    tolerance = tolerance, status = ifelse(is.na(ok), "not_evaluable", ifelse(ok, "pass", "mismatch")),
    note = note, stringsAsFactors = FALSE)
}
flags <- NULL                                                 # one entry per data row once `rows` is known
add_flag <- function(i, msg) flags[i] <<- ifelse(is.na(flags[i]), msg, paste(flags[i], msg, sep = "; "))
## number of decimals a stored number shows (15 significant digits), for rounding tolerances
ndec <- function(x) vapply(x, function(v) { s <- format(v, digits = 15, scientific = FALSE, trim = TRUE)
  if (grepl(".", s, fixed = TRUE)) nchar(sub("^[^.]*[.]", "", s)) else 0L }, integer(1), USE.NAMES = FALSE)

## ---- 2. Layout guard and data rows ----
printed_header <- c("Code Number", "Species", "Total brain", "Medulla oblongata", "Mesencephalon", "Diencephalon",
                    "Striatum", "Bulbus olfactorius", "Bulbus olfactorius accessorius", "Lobus piriformis",
                    "Hippocampus", "Schizocortex", "Septum", "Neocortex")
if (!identical(cells[[1]], printed_header)) stop("unexpected header in row 1", call. = FALSE)
colB <- vapply(cells, function(x) x[2], character(1))
idx  <- seq_along(cells)
group_rows <- which(nonblank & idx > 1L & !is.na(colA) & is.na(colB) & !idx %in% note_rows)
rows       <- which(nonblank & idx > 1L & !is.na(colB))
if (!identical(as.integer(group_rows), c(2L, 31L, 53L))) stop("expected group rows 2, 31 and 53", call. = FALSE)
if (any(vapply(cells[group_rows], function(x) any(!is.na(x[-1])), logical(1)))) stop("group row with more cells", call. = FALSE)
if (length(rows) != 76L || min(rows) != 3L || max(rows) != 80L) stop("expected 76 species rows within 3-80", call. = FALSE)
if (!grepl("New and revised data on volumes of brain structures in insectivores and primates", source_note, fixed = TRUE))
  stop("unexpected source note: ", source_note, call. = FALSE)
flags <- rep(NA_character_, length(rows))

## ---- 3. Analysis table: one row per printed species label, printed row and column order ----
## Column names: the printed header, spaces -> '_'. The group header rows (Insectivores, Prosimians, Simians)
## become a column.
code <- num(P(1), "Code Number")
if (any(code != round(code))) stop("non-integer Code Number", call. = FALSE)
vol_cols <- gsub(" ", "_", printed_header[-(1:2)], fixed = TRUE)
final.dataframe <- data.frame(source_row = as.integer(rows),
                              group_as_printed = colA[group_rows][findInterval(rows, group_rows)],
                              code_number = as.integer(code), species_as_published = txt(P(2)),
                              stringsAsFactors = FALSE, check.names = FALSE)
for (k in seq_along(vol_cols)) final.dataframe[[vol_cols[k]]] <- num(P(k + 2L), printed_header[k + 2L])
fd  <- final.dataframe
lbl <- paste0(fd$species_as_published, " (code ", fd$code_number, ", row ", fd$source_row, ")")
part_cols <- vol_cols[-1]                                     # the 11 printed parts; there is no Cerebellum column

## 3a. Parts below the whole: the 11 printed parts < Total brain (Cerebellum is not in this sheet).
parts <- rowSums(as.matrix(fd[, part_cols]))
rem   <- fd$Total_brain - parts
add_check(sprintf("parts_below_total_row%03d", fd$source_row),
          paste0("sum of the 11 printed parts < Total brain, ", lbl),
          round(parts, 6), fd$Total_brain, 0, parts < fd$Total_brain,
          paste0("remainder (cerebellum and anything unlisted) = ", fmt(rem), " (", fmt(100 * rem / fd$Total_brain, 1),
                 "% of Total brain)"))
## 3b. Screen, not a printed relation: the remainder share of every other row lies between 8.5% and 18.1%;
##     a share outside 5-25% points to a slip in Total brain.
share <- rem / fd$Total_brain
add_check(sprintf("remainder_share_row%03d", fd$source_row),
          paste0("screen: (Total brain - sum of the 11 parts) / Total brain within 0.05-0.25, ", lbl),
          round(share, 6), "0.05-0.25", NA, share >= 0.05 & share <= 0.25,
          "screen for slips in Total brain; the cerebellum is about 8-18% of the brain in this sheet")
for (i in which(parts >= fd$Total_brain))
  add_flag(i, paste0("Total brain ", format(fd$Total_brain[i], digits = 15), " is below the sum of the 11 printed parts (",
                     fmt(parts[i]), ")"))
for (i in which(parts < fd$Total_brain & (share < 0.05 | share > 0.25)))
  add_flag(i, paste0("Total brain ", format(fd$Total_brain[i], digits = 15), " is ", fmt(fd$Total_brain[i] / parts[i], 1),
                     " times the sum of the 11 printed parts (", fmt(parts[i]), ")"))
## 3c. One row per Code Number.
dup <- unique(fd$code_number[duplicated(fd$code_number)])
add_check("code_number_unique", "each Code Number printed once", length(dup), 0, 0, length(dup) == 0L,
          if (length(dup)) paste("repeated:", paste(dup, collapse = ", ")) else "")

table_checks <- do.call(rbind, tc)
if (any(table_checks$status == "mismatch"))
  warning(sum(table_checks$status == "mismatch"), " table check(s) did not pass -- values kept as printed; ",
          "see the ReadMe '## Table checks'", call. = FALSE)

final.dataframe$value_flags       <- flags
final.dataframe$original_source   <- "Stephan_etal_1981"
final.dataframe$observation_level <- "species (values as compiled in the sheet); volumes in mm3 (unit not printed)"
final.dataframe$source_locator    <- paste0("brainVolumes.xlsx, sheet '", sheet, "', row ", final.dataframe$source_row)

## ---- 4. Write the analysis CSV ----
write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")), row.names = FALSE, na = "",
          fileEncoding = "UTF-8")

## ---- 5. Public TSV: Item encoded looked up by Item name in __ReadMe.xlsx, then in __ReadMeAddON.xlsx ----
## The owner registers new items in __ReadMeAddON.xlsx (same Sheet1 columns) before moving them into __ReadMe.xlsx.
read_registry <- function(path) {
  if (!file.exists(path)) return(NULL)
  x <- suppressMessages(readxl::read_excel(path, sheet = "Sheet1"))
  if (!all(c("Item name", "Item encoded") %in% names(x))) return(NULL)
  data.frame(`Item name` = as.character(x[["Item name"]]), `Item encoded` = as.character(x[["Item encoded"]]),
             check.names = FALSE, stringsAsFactors = FALSE)
}
filecodes <- rbind(read_registry(file.path(base, "__ReadMe.xlsx")), read_registry(file.path(base, "__ReadMeAddON.xlsx")))
item_encoded <- if (is.null(filecodes)) NA_character_ else filecodes$`Item encoded`[match(item_name, filecodes$`Item name`)]
tsv_path <- NA_character_
if (length(item_encoded) != 1L || is.na(item_encoded) || !nzchar(item_encoded) || grepl("_$|\\s", item_encoded)) {
  ## CONVENTION-OK: no TSV under a guessed name. Expected: 10.5281%2Fzenodo.18158106_brainVolumesStephan81
  warning("No 'Item encoded' in __ReadMe.xlsx or __ReadMeAddON.xlsx for ", item_name, " -- public TSV NOT written.",
          call. = FALSE)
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
message(item_name, ": ", nrow(final.dataframe), " rows; table checks: ",
        paste(names(table(table_checks$status)), table(table_checks$status), sep = " = ", collapse = ", "))
