## Imam_etal_2026_brainVolumesReep07.R -- one sheet of an author-deposited workbook -> analysis CSV + public TSV
##
## Imam, N., Kielo, M., Trude, B. M., & Finlay, B. L. (2026). Dual computational systems in the development and
##   evolution of mammalian brains. Sci Adv, 12(17), eaec6112. https://doi.org/10.1126/sciadv.aec6112
##   Deposit: Zenodo, "Code for: Dual computational systems in the development and evolution of mammalian brains",
##   https://doi.org/10.5281/zenodo.18158106 (version 1.0, published 6 Jan 2026, CC BY 4.0). Its one file,
##   dual_systems_code.zip, holds brainVolumes.xlsx: five sheets, one per source compilation.
##
## Item: sheet 'reep07' of brainVolumes.xlsx.
##   29 specimens, one per species (rows 2-30): Carnivora with pinnipeds, Artiodactyla, Perissodactyla, Xenarthra
##   and Sirenia. Column C prints "<common name> <specimen number> (<binomial>)"; columns A and B print order and
##   family labels ("Order Carnivora" sits in A1, beside the header); columns D-N: Medulla, Cerebellum,
##   Mesencephalon, Diencephalon, Striatum, Septum, Amygdala, Paleocortex, Hippocampus, Schizocortex, Isocortex.
##   No olfactory bulb column. Row 33: "Source: Reep, R. L., B. L. Finlay, and R. B. Darlington. 'The limbic
##   system in mammalian brain evolution.' Brain, behavior and evolution 70.1 (2007): 57-70."
##
## Frozen source -- DIGITAL-NATIVE, NO DERIVED SNAPSHOT (build HOWTO sec. 0a, form b): the untouched workbook
##   "brainVolumes.xlsx" (41,555 bytes, sha256 f725c6954d6ad1a5904b50ad8e44a267d39f7520dd36ba0d3db3044e4be3c565;
##   last saved by Nabil Imam 2026-01-05 16:11 UTC) is kept under its original name in this folder. Five items
##   read it, one sheet each (brainVolumesStephan91Insectivora, brainVolumesStephan81, brainVolumesReep07,
##   brainVolumesFinlay2011, brainVolumesBaron96). This script only reads it.
##
## Data role: SECONDARY --
##   the sheet re-reports Reep, Finlay & Darlington (2007) (built in this repository as Reep_etal_2007_Table1).
## Units: not printed in the workbook. The article plots these volumes as "ln(structure volume mm3)" (Fig. 1A)
##   and the original sources print mm3, so the values are mm3. No conversion.
## Observation level: specimen (one brain per species; specimen number printed); volumes in mm3 (unit not printed).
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
item_name <- tools::file_path_sans_ext(basename(.sp))        # Imam_etal_2026_brainVolumesReep07
base <- local({ d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (!file.exists(file.path(d, "__ReadMe.xlsx"))) stop("No __ReadMe.xlsx found above ", folder, call. = FALSE)
  d })
frozen <- file.path(folder, "brainVolumes.xlsx")
if (!file.exists(frozen)) stop("Frozen workbook missing: ", frozen, " -- it is inside dual_systems_code.zip at ",
  "https://doi.org/10.5281/zenodo.18158106; keep it untouched under its own name.", call. = FALSE)
library(readxl)
sheet <- "reep07"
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
printed_header <- c("Medulla", "Cerebellum", "Mesencephalon", "Diencephalon", "Striatum", "Septum", "Amygdala",
                    "Paleocortex", "Hippocampus", "Schizocortex", "Isocortex")
if (!identical(cells[[1]][1], "Order Carnivora") || any(!is.na(cells[[1]][2:3])) ||
    !identical(cells[[1]][4:14], printed_header)) stop("unexpected header in row 1", call. = FALSE)
colB <- vapply(cells, function(x) x[2], character(1))
colC <- vapply(cells, function(x) x[3], character(1))
idx  <- seq_along(cells)
rows <- which(idx > 1L & !is.na(colC))
if (!identical(as.integer(rows), 2:30)) stop("expected specimen rows 2-30", call. = FALSE)
if (!grepl("The limbic system in mammalian brain evolution", source_note, fixed = TRUE))
  stop("unexpected source note: ", source_note, call. = FALSE)
order_rows  <- which(!is.na(colA) & !idx %in% note_rows)      # row 1 holds 'Order Carnivora' beside the header
family_rows <- which(!is.na(colB))
flags <- rep(NA_character_, length(rows))

## ---- 3. Analysis table: one row per specimen, printed row and column order ----
## Column C prints "<common name> <specimen number> (<binomial>)"; the three parts become columns and the label
## is kept whole. Order and family labels (columns A and B) are carried down to the rows below them.
label <- colC[rows]
m <- regmatches(label, regexec("^(.*?)\\s*([0-9]+-[0-9]+)\\s*\\((.+)\\)$", label, perl = TRUE))
part <- function(k) vapply(m, function(z) if (length(z) == 4L) trimws(z[k + 1L]) else NA_character_, character(1))
vol_cols <- printed_header
final.dataframe <- data.frame(source_row = as.integer(rows),
                              order_as_printed  = colA[order_rows][findInterval(rows, order_rows)],
                              family_as_printed = colB[family_rows][findInterval(rows, family_rows)],
                              label_as_published = label, common_name = part(1), specimen_number = part(2),
                              species_as_published = part(3), stringsAsFactors = FALSE, check.names = FALSE)
for (k in seq_along(vol_cols)) final.dataframe[[vol_cols[k]]] <- num(P(k + 3L), printed_header[k])
fd  <- final.dataframe
lbl <- paste0(fd$label_as_published, " (row ", fd$source_row, ")")

## 3a. Every label splits into common name, specimen number and binomial.
n_ok <- sum(!is.na(fd$specimen_number))
add_check("label_parts", "labels read as '<common name> <specimen number> (<binomial>)'", n_ok, nrow(fd), 0,
          n_ok == nrow(fd), "a missing space before '(' is allowed (e.g. 'Coatimundi 58-360(Nasua nasua)')")
## 3b. Pattern inferred from the sheet itself (not printed): within each specimen all 11 volumes are whole
##     multiples of one constant -- the largest of 1.00, 0.99, ..., 0.01 that divides at least 10 of them.
cand_units <- rev(seq_len(100L)) / 100
V <- as.matrix(fd[, vol_cols])
for (i in seq_len(nrow(fd))) {
  v <- V[i, ]
  hit <- function(u) abs(v / u - round(v / u)) < 1e-6
  u <- NA_real_
  for (cu in cand_units) if (sum(hit(cu)) >= length(v) - 1L) { u <- cu; break }
  ok <- if (is.na(u)) rep(FALSE, length(v)) else hit(u)
  off <- which(!ok)
  add_check(sprintf("unit_multiple_row%03d", fd$source_row[i]),
            paste0("the 11 volumes are whole multiples of one per-specimen constant (inferred, not printed), ", lbl[i]),
            sum(ok), length(v), 0, all(ok),
            paste0("constant ", if (is.na(u)) "none" else fmt(u, 2),
                   if (length(off)) paste0("; off the pattern: ", paste0(vol_cols[off], " ", format(v[off], digits = 15),
                     " (nearest multiple ", fmt(round(v[off] / u) * u, 2), ")", collapse = ", ")) else ""))
  for (j in off) add_flag(i, paste0(vol_cols[j], " ", format(v[j], digits = 15), " is not a whole multiple of ", fmt(u, 2),
                                    " (nearest ", fmt(round(v[j] / u) * u, 2), "); the specimen's other ",
                                    length(v) - 1L, " volumes are"))
}

table_checks <- do.call(rbind, tc)
if (any(table_checks$status == "mismatch"))
  warning(sum(table_checks$status == "mismatch"), " table check(s) did not pass -- values kept as printed; ",
          "see the ReadMe '## Table checks'", call. = FALSE)

final.dataframe$value_flags       <- flags
final.dataframe$original_source   <- "Reep_etal_2007"
final.dataframe$observation_level <- "specimen (one brain per species; specimen number printed); volumes in mm3 (unit not printed)"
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
  ## CONVENTION-OK: no TSV under a guessed name. Expected: 10.5281%2Fzenodo.18158106_brainVolumesReep07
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
