## Jang__2026_SupplementaryTableS2.R -- frozen snapshot -> analysis CSV + public TSV
##
## Source: Jang, Y.-J. (2026). Dendritic caliber scales with brain mass across mammals. Brain Structure and Function, 232, 3. https://doi.org/10.1007/s00429-026-03243-0
## Locus : Supplementary Table S2, Electronic Supplementary Material 2 (429_2026_3243_MOESM2_ESM.xlsx), sheet 'Table S2'
##
## Input : Jang__2026_SupplementaryTableS2_snapshot.xlsx = the journal download 429_2026_3243_MOESM2_ESM.xlsx,
##         copy-renamed byte for byte (never opened and re-saved)
## Output: Jang__2026_SupplementaryTableS2.csv and __Public/comparative-data/<Item encoded>.tsv
##         (Item encoded looked up in __ReadMe.xlsx Sheet1 by Item name).
##
## What this reader changes (the snapshot keeps the printed layout):
##   - reads the sheet as text, finds the header row by its printed headings and keeps the
##     1,733 data rows (title and blank rows dropped), in sheet order (row_order);
##   - keeps every printed cell as is (*_as_published) and adds three fields parsed from
##     'Brain region': neocortical_region (2nd word: frontal, prefrontal, occipital, temporal or
##     somatosensory), depth_label ('superficial' / 'deep' when the string ends with that word,
##     'layer 2-3' when it contains it, else blank) and hemisphere ('left' / 'right' when present);
##   - identifiers and metadata only: the per-neuron measurements are not in this file.
##
## Built 2026-12-03 by Microsoft Copilot (AI assistant). R NOT RUN in that session: the
## committed CSV/TSV were written by a Python parity of this script (same rules, same output
## format). Run it once in R to confirm that its output is unchanged.

## 0. PATHS (no setwd) ------------------------------------------------------------
.sp <- local({
  for (f in rev(sys.frames())) {                                      # source("file.R")
    p <- f$ofile
    if (is.character(p) && length(p) == 1L && file.exists(p)) return(normalizePath(p))
  }
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)             # Rscript file.R
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path                    # RStudio editor
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, source() the file, or run it from the RStudio editor (save it first).",
       call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))
base <- local({                                                       # repo root; NA if run as a lone folder
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})

## 1. FROZEN INPUT (digital-native; no PDF-to-snapshot visual check) -----------------
raw <- suppressMessages(readxl::read_excel(file.path(folder, paste0(item_name, "_snapshot.xlsx")),
  sheet = "Table S2", col_names = FALSE, col_types = "text"))
raw <- as.data.frame(raw, stringsAsFactors = FALSE)
title <- raw[[1]][1]
s2_header <- c("NeuroMorpho neuron name", "Common name", "Species", "Archive", "Brain region", "Cell type")
h <- which(raw[[1]] == s2_header[1])
if (length(h) != 1L || !identical(unname(unlist(raw[h, 1:6])), s2_header))
  stop("Sheet header differs from the published header.", call. = FALSE)
d <- raw[(h + 1L):nrow(raw), 1:6, drop = FALSE]
d <- d[rowSums(!is.na(d) & nzchar(trimws(as.matrix(d)))) > 0, , drop = FALSE]
if (anyDuplicated(d[[1]])) stop("Duplicated NeuroMorpho neuron name.", call. = FALSE)

## 2. PARSE ---------------------------------------------------------------------------
region_lab <- c("frontal", "prefrontal", "occipital", "temporal", "somatosensory")
words <- strsplit(d[[5]], " ", fixed = TRUE)
neocortical_region <- vapply(words, function(w) if (length(w) >= 2L) w[2] else NA_character_, character(1))
ok <- vapply(words, function(w) length(w) >= 2L && w[1] == "neocortex", logical(1)) &
      neocortical_region %in% region_lab
if (!all(ok)) stop("Unexpected Brain region: ", d[[5]][!ok][1], call. = FALSE)
depth_label <- ifelse(grepl(" deep$", d[[5]]), "deep",
               ifelse(grepl(" superficial$", d[[5]]), "superficial",
               ifelse(grepl("layer 2-3", d[[5]], fixed = TRUE), "layer 2-3", "")))
hemisphere <- vapply(words, function(w) if ("left" %in% w) "left" else if ("right" %in% w) "right" else "",
                     character(1))

## 3. BUILD ---------------------------------------------------------------------------
final.dataframe <- data.frame(
  Reference                   = item_name,
  source_doi                  = "10.1007/s00429-026-03243-0",
  source_locus                = "Supplementary Table S2",
  source_file                 = "429_2026_3243_MOESM2_ESM.xlsx",
  row_order                   = seq_len(nrow(d)),
  neuron_name                 = d[[1]],
  species_common_as_published = d[[2]],
  species_as_published        = d[[3]],
  archive                     = d[[4]],
  brain_region_as_published   = d[[5]],
  neocortical_region          = neocortical_region,
  depth_label                 = depth_label,
  hemisphere                  = hemisphere,
  cell_type_as_published      = d[[6]],
  observation_level           = "neuron: one NeuroMorpho.Org reconstruction (identifier and metadata; no measurements)",
  stringsAsFactors = FALSE, check.names = FALSE)

## Table checks: the sheet title states the number of reconstructions and the archive.

## table_checks helper (__HOWTO_build_a_dataset_file.md 7a). With `scale`, the comparison is made
## in whole units of the last printed decimal (round(x * scale)) so floating point cannot blur it.
tc <- function(check_id, basis, observed, printed, tolerance, note = "", scale = NA_real_) {
  status <- if (is.na(observed) || is.na(printed)) "not_evaluable" else if (!is.na(scale)) {
    if (abs(round(observed * scale) - round(printed * scale)) <= round(tolerance * scale)) "pass" else "mismatch"
  } else if (abs(observed - printed) <= tolerance + 1e-9) "pass" else "mismatch"
  data.frame(check_id = check_id, basis = basis, observed = as.numeric(observed),
             printed = as.numeric(printed), difference = as.numeric(observed) - as.numeric(printed),
             tolerance = tolerance, status = status, note = note, stringsAsFactors = FALSE)
}
n_title <- as.numeric(gsub(",", "", sub("^.*Complete list of ([0-9,]+) .*$", "\\1", title), fixed = TRUE))
table_checks <- rbind(
  tc("row_count", "data rows vs 'Complete list of 1,733 ... reconstructions' in the sheet title",
     nrow(final.dataframe), n_title, 0),
  tc("archive_jacobs", "rows with Archive = Jacobs vs the title count ('All reconstructions were obtained from the Jacobs ... archive')",
     sum(final.dataframe$archive == "Jacobs"), n_title, 0))

## 4. WRITE: analysis CSV, then the public TSV named by the registry ----------------
utils::write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")),
  row.names = FALSE, na = "", fileEncoding = "UTF-8")
message("Rows: ", nrow(final.dataframe), "  CSV: ", item_name, ".csv")
if (exists("table_checks") && nrow(table_checks)) {
  bad <- table_checks[table_checks$status != "pass", , drop = FALSE]
  message("table_checks: ", sum(table_checks$status == "pass"), " pass, ",
          sum(table_checks$status == "mismatch"), " mismatch, ",
          sum(table_checks$status == "not_evaluable"), " not evaluable")
  if (any(bad$status == "mismatch")) for (k in which(bad$status == "mismatch"))
    warning("Table check ", bad$check_id[k], ": printed ", bad$printed[k], ", observed ",
            signif(bad$observed[k], 6), " (", bad$note[k], ")", call. = FALSE)
}
item_encoded <- NA_character_
if (!is.na(base)) {
  filecodes <- readxl::read_excel(file.path(base, "__ReadMe.xlsx"), sheet = "Sheet1")
  item_encoded <- filecodes$`Item encoded`[match(item_name, filecodes$`Item name`)]
}
if (!is.na(item_encoded) && nzchar(item_encoded)) {
  utils::write.table(final.dataframe,
    file.path(base, "__Public", "comparative-data", paste0(item_encoded, ".tsv")),
    sep = "\t", row.names = FALSE, quote = FALSE, na = "", fileEncoding = "UTF-8")
  message("Wrote public file: ", item_encoded, ".tsv")
} else {
  message("No registry row for ", item_name, " yet: analysis CSV only (no encoded name guessed).")
}
