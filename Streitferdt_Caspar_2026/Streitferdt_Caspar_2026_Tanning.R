## Streitferdt_Caspar_2026_Tanning.R -- deposited data file -> analysis CSV + public TSV
##
## Streitferdt, C. S., & Caspar, K. R. (2026). Photoprotective demands predict external eye pigmentation in terrestrial
##   mammals. Ecology and Evolution, 16, e74783. https://doi.org/10.1002/ece3.74783
##   Data: OSF project "Photoprotective demands predict external eye pigmentation in terrestrial mammals",
##   https://doi.org/10.17605/OSF.IO/VMPYC (Kai R. Caspar; files created 2026-11-18). The deposit's README.txt
##   (in this folder) describes the three CSV files; the DataCite records of the three files are also here
##   (hjc3x = dataset_mammal_peri-iridal_coloration.csv, nfu85 = point_area.csv, hr3c7 = tanning.csv).
##
## Item: tanning.csv: 60 photographs (lines 2-61) of lions and African savanna elephants, 15 per species inside
##  and 15 outside the native range (European and North American zoos); README.txt calls it an excerpt of
##  dataset_mammal_peri-iridal_coloration.csv for the intraspecific comparison (Fig. 4; Table A3).
##
## Frozen source -- DIGITAL-NATIVE, NO DERIVED SNAPSHOT (build HOWTO sec. 0a, form b): the untouched deposit file
##   "tanning.csv" (1,341 bytes, sha256 cd27661c8a78f32a0f178d0ddfe8e90778b23d7621cec882a42d114b0a3345ce;
##   downloaded by the owner from OSF on 8 Dec 2026) is kept under its original name in this folder. This script only
##   reads it.
##
## Data role: SECONDARY -- every value repeats a row of dataset_mammal_peri-iridal_coloration.csv (same paper;
##   internal check). Keep it for the intraspecific test; do not pool it with that item.
## Observation level: photograph (one eye of one animal); grey value 0-255.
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
item_name <- tools::file_path_sans_ext(basename(.sp))        # Streitferdt_Caspar_2026_Tanning
base <- local({ d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (!file.exists(file.path(d, "__ReadMe.xlsx"))) stop("No __ReadMe.xlsx found above ", folder, call. = FALSE)
  d })
frozen <- file.path(folder, "tanning.csv")
if (!file.exists(frozen)) stop("Frozen deposit file missing: ", frozen, " -- download it from https://osf.io/hr3c7 ",
  "(project https://doi.org/10.17605/OSF.IO/VMPYC) and keep it untouched under its own name.", call. = FALSE)

## ---- 1. Read the frozen file: every field as text ----
## Semicolon-separated, double-quoted where needed (embedded quotes doubled), CRLF line ends, ASCII.
## na.strings = character(0): no field is turned into NA on reading; comment.char = "": '#' is text.
raw <- utils::read.table(frozen, sep = ";", header = TRUE, quote = "\"", colClasses = "character", check.names = FALSE,
                         fileEncoding = "UTF-8", comment.char = "", na.strings = character(0), strip.white = FALSE,
                         blank.lines.skip = TRUE, stringsAsFactors = FALSE)
printed_header <- c("species", "range", "brightness")
if (!identical(names(raw), printed_header)) stop("unexpected header: ", paste(names(raw), collapse = ";"), call. = FALSE)
if (nrow(raw) != 60L) stop("expected 60 data lines, found ", nrow(raw), call. = FALSE)
## Text: U+00A0 -> space, runs of white space -> one space, trimmed; "" -> NA. Nothing else changes.
txt <- function(x) {
  x <- trimws(gsub("[[:space:]]+", " ", gsub("\u00a0", " ", x, fixed = TRUE)))
  x[!is.na(x) & x == ""] <- NA_character_
  x
}
num <- function(x, col) {
  y <- txt(x)
  if (any(is.na(y))) stop("blank field in ", col, call. = FALSE)
  if (any(!grepl("^-?[0-9]+([.][0-9]+)?$", y))) stop("non-numeric field in ", col, ": ", y[!grepl("^-?[0-9]+([.][0-9]+)?$", y)][1], call. = FALSE)
  as.numeric(y)
}
fmt <- function(x, d = 3) sprintf(paste0("%.", d, "f"), x)
tc <- list()
add_check <- function(check_id, basis, observed, printed, tolerance, ok, note = "") {
  if (!length(check_id)) return(invisible(NULL))
  difference <- if (is.numeric(observed) && is.numeric(printed)) observed - printed else NA_real_
  tc[[length(tc) + 1L]] <<- data.frame(check_id = check_id, basis = basis,
    observed = as.character(observed), printed = as.character(printed), difference = difference,
    tolerance = tolerance, status = ifelse(is.na(ok), "not_evaluable", ifelse(ok, "pass", "mismatch")),
    note = note, stringsAsFactors = FALSE)
}
flags <- rep(NA_character_, nrow(raw))
add_flag <- function(i, msg) flags[i] <<- ifelse(is.na(flags[i]), msg, paste(flags[i], msg, sep = "; "))
source_line <- seq_len(nrow(raw)) + 1L                        # line 1 is the header; no blank or multi-line records

## ---- 2. Analysis table: one row per photograph, printed order ----
## The file names the species in English ('lion', 'elephant'); the article and README.txt give Panthera leo and
## Loxodonta africana. 'range': photographed inside ('native') or outside ('non-native', European and North American
## zoos) the species' native range.
sp_named <- c(lion = "Panthera leo", elephant = "Loxodonta africana")
final.dataframe <- data.frame(source_line = source_line, species_as_published = txt(raw[["species"]]),
                              species_named_in_article = unname(sp_named[txt(raw[["species"]])]),
                              range = txt(raw[["range"]]), brightness = num(raw[["brightness"]], "brightness"),
                              stringsAsFactors = FALSE, check.names = FALSE)
fd <- final.dataframe
if (anyNA(fd$species_named_in_article)) stop("unexpected species label", call. = FALSE)

## ---- 3. Table checks (build HOWTO sec. 7a) ----
for (s in c("lion", "elephant")) for (r in c("native", "non-native"))
  add_check(paste0("rows_", s, "_", r), paste0("15 rows for ", s, ", ", r), sum(fd$species_as_published == s & fd$range == r), 15, 0,
            sum(fd$species_as_published == s & fd$range == r) == 15L)
n_out <- sum(fd$brightness < 0 | fd$brightness > 255)
add_check("brightness_0_255", "brightness within the grey scale 0-255", n_out, 0, 0, n_out == 0L)

table_checks <- do.call(rbind, tc)
if (any(table_checks$status == "mismatch"))
  warning(sum(table_checks$status == "mismatch"), " table check(s) did not pass -- values kept as printed; ",
          "see the ReadMe '## Table checks'", call. = FALSE)
final.dataframe$value_flags       <- flags
final.dataframe$observation_level <- "photograph (one eye of one animal); grey value 0-255"
final.dataframe$source_locator    <- paste0("tanning.csv, line ", final.dataframe$source_line)

## ---- 4. Write the analysis CSV ----
write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")), row.names = FALSE, na = "", fileEncoding = "UTF-8")

## ---- 5. Public TSV: Item encoded looked up by Item name in __ReadMe.xlsx, then in __ReadMeAddON.xlsx ----
## The owner registers new items in __ReadMeAddON.xlsx (same Sheet1 columns) before moving them into __ReadMe.xlsx.
read_registry <- function(path) {
  if (!file.exists(path) || !requireNamespace("readxl", quietly = TRUE)) return(NULL)
  x <- suppressMessages(readxl::read_excel(path, sheet = "Sheet1"))
  if (!all(c("Item name", "Item encoded") %in% names(x))) return(NULL)
  data.frame(`Item name` = as.character(x[["Item name"]]), `Item encoded` = as.character(x[["Item encoded"]]),
             check.names = FALSE, stringsAsFactors = FALSE)
}
filecodes <- rbind(read_registry(file.path(base, "__ReadMe.xlsx")), read_registry(file.path(base, "__ReadMeAddON.xlsx")))
item_encoded <- if (is.null(filecodes)) NA_character_ else filecodes$`Item encoded`[match(item_name, filecodes$`Item name`)]
tsv_path <- NA_character_
if (length(item_encoded) != 1L || is.na(item_encoded) || !nzchar(item_encoded) || grepl("_$|\\s", item_encoded)) {
  ## CONVENTION-OK: no TSV under a guessed name. Expected: 10.17605%2FOSF.IO%2FVMPYC_Tanning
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
