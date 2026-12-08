## Streitferdt_Caspar_2026_DatasetMammalPeri-iridalColoration.R -- deposited data file -> analysis CSV + public TSV
##
## Streitferdt, C. S., & Caspar, K. R. (2026). Photoprotective demands predict external eye pigmentation in terrestrial
##   mammals. Ecology and Evolution, 16, e74783. https://doi.org/10.1002/ece3.74783
##   Data: OSF project "Photoprotective demands predict external eye pigmentation in terrestrial mammals",
##   https://doi.org/10.17605/OSF.IO/VMPYC (Kai R. Caspar; files created 2026-11-18). The deposit's README.txt
##   (in this folder) describes the three CSV files; the DataCite records of the three files are also here
##   (hjc3x = dataset_mammal_peri-iridal_coloration.csv, nfu85 = point_area.csv, hr3c7 = tanning.csv).
##
## Item: dataset_mammal_peri-iridal_coloration.csv: 960 photographs (lines 2-961) of 62 terrestrial non-primate
##  mammal species; 14 columns: species, id, peri-iridal_brightness (grey value 0-255, mean of the darkest and brightest
##  peri-iridal value on a plot profile, temporal side of the eye; ImageJ), eye_size (axial eye diameter, mm; a
##  literature value per species), reference_eye_size, min_latitude, median_latitude (degrees; PanTHERIA and others),
##  reference_latitude, nocturnality (yes/no), reference_nocturnality, locality, notes, native_lat._range
##  (yes/no/ambiguous), photo_url. 930 rows form the article's interspecific sample; 30 lions and elephants
##  photographed in zoos outside their range are "Only used for intraspecific comparison".
##
## Frozen source -- DIGITAL-NATIVE, NO DERIVED SNAPSHOT (build HOWTO sec. 0a, form b): the untouched deposit file
##   "dataset_mammal_peri-iridal_coloration.csv" (755,657 bytes, sha256 e4e6d57dbb85570a512edcd02b13293e4ba5c705922b2c042d788cdbf7a1398d;
##   downloaded by the owner from OSF on 8 Dec 2026) is kept under its original name in this folder. This script only
##   reads it.
##
## Data role: BOTH -- peri-iridal brightness is the authors' own measurement (primary); eye size, latitudes and
##   nocturnality are literature values per species (secondary; references kept in reference_tables).
## Observation level: photograph (one eye of one animal); grey value 0-255; species-level literature values repeated per row.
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
item_name <- tools::file_path_sans_ext(basename(.sp))        # Streitferdt_Caspar_2026_DatasetMammalPeri-iridalColoration
base <- local({ d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (!file.exists(file.path(d, "__ReadMe.xlsx"))) stop("No __ReadMe.xlsx found above ", folder, call. = FALSE)
  d })
frozen <- file.path(folder, "dataset_mammal_peri-iridal_coloration.csv")
if (!file.exists(frozen)) stop("Frozen deposit file missing: ", frozen, " -- download it from https://osf.io/hjc3x ",
  "(project https://doi.org/10.17605/OSF.IO/VMPYC) and keep it untouched under its own name.", call. = FALSE)

## ---- 1. Read the frozen file: every field as text ----
## Semicolon-separated, double-quoted where needed (embedded quotes doubled), CRLF line ends, Windows-1252 (cp1252) encoding; the source already shows "?" where a dash was lost ("species?level").
## na.strings = character(0): no field is turned into NA on reading; comment.char = "": '#' is text.
raw <- utils::read.table(frozen, sep = ";", header = TRUE, quote = "\"", colClasses = "character", check.names = FALSE,
                         fileEncoding = "CP1252", comment.char = "", na.strings = character(0), strip.white = FALSE,
                         blank.lines.skip = TRUE, stringsAsFactors = FALSE)
printed_header <- c("species", "id", "peri-iridal_brightness", "eye_size", "reference_eye_size", "min_latitude", "median_latitude", "reference_latitude", "nocturnality", "reference_nocturnality", "locality", "notes", "native_lat._range", "photo_url")
if (!identical(names(raw), printed_header)) stop("unexpected header: ", paste(names(raw), collapse = ";"), call. = FALSE)
if (nrow(raw) != 960L) stop("expected 960 data lines, found ", nrow(raw), call. = FALSE)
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

## ---- 2. Analysis table: one row per photograph (one eye of one animal), printed order ----
## Species-level literature values (eye size, latitudes, activity) and their references are repeated on every row
## of a species in the file; they are kept per row. The three reference columns become keys into
## reference_tables/Streitferdt_Caspar_2026_DatasetMammalPeri-iridalColoration_references.csv (ref_key, cited_in_column, citation, note), numbered in order of
## first appearance: E01.. (eye size), L01.. (latitude), N01.. (nocturnality).
ref_key <- function(x, prefix) { x <- txt(x); u <- unique(x); sprintf("%s%02d", prefix, match(x, u)) }
final.dataframe <- data.frame(
  source_line            = source_line,
  species_as_published   = txt(raw[["species"]]),
  id                     = txt(raw[["id"]]),
  peri_iridal_brightness = num(raw[["peri-iridal_brightness"]], "peri-iridal_brightness"),
  eye_size_mm            = num(raw[["eye_size"]], "eye_size"),
  eye_size_ref_key       = ref_key(raw[["reference_eye_size"]], "E"),
  min_latitude_deg       = num(raw[["min_latitude"]], "min_latitude"),
  median_latitude_deg    = num(raw[["median_latitude"]], "median_latitude"),
  latitude_ref_key       = ref_key(raw[["reference_latitude"]], "L"),
  nocturnality           = txt(raw[["nocturnality"]]),
  nocturnality_ref_key   = ref_key(raw[["reference_nocturnality"]], "N"),
  locality               = txt(raw[["locality"]]),
  notes                  = txt(raw[["notes"]]),
  native_lat_range       = txt(raw[["native_lat._range"]]),
  photo_url              = txt(raw[["photo_url"]]),
  stringsAsFactors = FALSE, check.names = FALSE)
fd <- final.dataframe
## The 30 photographs marked 'Only used for intraspecific comparison' (lions and elephants outside their native
## range) are not in the article's interspecific sample (n = 930).
final.dataframe$in_interspecific_sample <- is.na(fd$notes) | fd$notes != "Only used for intraspecific comparison"
if (anyNA(fd$species_as_published) || anyNA(fd$id) || anyNA(fd$photo_url)) stop("blank species, id or photo_url", call. = FALSE)

## references table (item-scoped; build HOWTO sec. 8)
refs <- do.call(rbind, lapply(list(c("reference_eye_size", "eye_size_ref_key"), c("reference_latitude", "latitude_ref_key"),
                                   c("reference_nocturnality", "nocturnality_ref_key")), function(p) {
  k <- fd[[p[2]]]; cit <- txt(raw[[p[1]]]); u <- !duplicated(k)
  data.frame(ref_key = k[u], cited_in_column = p[2], citation = cit[u],
             note = paste0("printed in column '", p[1], "' on ", as.integer(table(k)[k[u]]), " rows"), stringsAsFactors = FALSE)
}))
dir.create(file.path(folder, "reference_tables"), showWarnings = FALSE)
write.csv(refs, file.path(folder, "reference_tables", paste0(item_name, "_references.csv")), row.names = FALSE, na = "",
          fileEncoding = "UTF-8")

## ---- 3. Table checks (build HOWTO sec. 7a): relations inside the file; values never changed ----
lbl <- paste0(fd$species_as_published, " ", fd$id, " (line ", fd$source_line, ")")
sp_cols <- c(eye_size_mm = "eye_size", eye_size_ref_key = "reference_eye_size", min_latitude_deg = "min_latitude",
             median_latitude_deg = "median_latitude", latitude_ref_key = "reference_latitude", nocturnality = "nocturnality",
             nocturnality_ref_key = "reference_nocturnality")
for (k in names(sp_cols)) {
  nval <- tapply(fd[[k]], fd$species_as_published, function(v) length(unique(v)))
  bad  <- names(nval)[nval > 1L]
  add_check(paste0("one_value_per_species_", sp_cols[[k]]), paste0("'", sp_cols[[k]], "' (a species-level value) is the same on every row of a species"),
            length(bad), 0, 0, length(bad) == 0L, if (length(bad)) paste("species with more than one value:", paste(sort(bad), collapse = ", ")) else "")
  for (s in bad) {
    i <- which(fd$species_as_published == s)
    tab <- table(fd[[k]][i]); mode_v <- names(tab)[which.max(tab)]
    for (j in i[as.character(fd[[k]][i]) != mode_v])
      add_flag(j, paste0(sp_cols[[k]], " printed ", format(fd[[k]][j], digits = 15), " here but ", mode_v, " on the species' other ",
                         sum(as.character(fd[[k]][i]) == mode_v), " rows"))
  }
}
n_bad <- sum(fd$min_latitude_deg > fd$median_latitude_deg)
add_check("min_latitude_not_above_median", "min_latitude <= median_latitude on every row", n_bad, 0, 0, n_bad == 0L)
n_out <- sum(fd$peri_iridal_brightness < 0 | fd$peri_iridal_brightness > 255)
add_check("brightness_0_255", "peri-iridal_brightness within the grey scale 0-255", n_out, 0, 0, n_out == 0L,
          paste0("range ", format(min(fd$peri_iridal_brightness), digits = 15), "-", format(max(fd$peri_iridal_brightness), digits = 15)))
n_dup <- sum(duplicated(paste(fd$species_as_published, fd$id)))
add_check("id_unique_within_species", "each id once within its species", n_dup, 0, 0, n_dup == 0L)
dup_url <- unique(fd$photo_url[duplicated(fd$photo_url)])
add_check("photo_url_unique", "each photograph URL once", length(dup_url), 0, 0, length(dup_url) == 0L,
          if (length(dup_url)) paste0(length(dup_url), " URLs on two rows each (two animals or two eyes from one photograph?)") else "")
for (u in dup_url) {
  i <- which(fd$photo_url == u)
  for (j in i) add_flag(j, paste0("same photo_url as ", paste(lbl[setdiff(i, j)], collapse = ", ")))
}
add_check("nocturnality_values", "nocturnality is 'yes' or 'no'", sum(!fd$nocturnality %in% c("yes", "no")), 0, 0,
          all(fd$nocturnality %in% c("yes", "no")))
add_check("native_lat_range_values", "native_lat._range is 'yes', 'no' or 'ambiguous'", sum(!fd$native_lat_range %in% c("yes", "no", "ambiguous")), 0, 0,
          all(fd$native_lat_range %in% c("yes", "no", "ambiguous")))
intra <- which(!final.dataframe$in_interspecific_sample)
add_check("intraspecific_only_outside_range", "rows 'Only used for intraspecific comparison' are outside the native range (native_lat._range = 'no')",
          sum(fd$native_lat_range[intra] != "no"), 0, 0, all(fd$native_lat_range[intra] == "no"),
          paste0(length(intra), " rows: ", paste(names(table(fd$species_as_published[intra])), table(fd$species_as_published[intra]), collapse = ", ")))

table_checks <- do.call(rbind, tc)
if (any(table_checks$status == "mismatch"))
  warning(sum(table_checks$status == "mismatch"), " table check(s) did not pass -- values kept as printed; ",
          "see the ReadMe '## Table checks'", call. = FALSE)
final.dataframe$value_flags       <- flags
final.dataframe$observation_level <- "photograph (one eye of one animal); grey value 0-255; species-level literature values repeated per row"
final.dataframe$source_locator    <- paste0("dataset_mammal_peri-iridal_coloration.csv, line ", final.dataframe$source_line)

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
  ## CONVENTION-OK: no TSV under a guessed name. Expected: 10.17605%2FOSF.IO%2FVMPYC_DatasetMammalPeri-iridalColoration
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
