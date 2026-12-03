## Jang__2026_SupplementaryTableS3.R -- frozen snapshot -> analysis CSV + public TSV
##
## Source: Jang, Y.-J. (2026). Dendritic caliber scales with brain mass across mammals. Brain Structure and Function, 232, 3. https://doi.org/10.1007/s00429-026-03243-0
## Locus : Supplementary Table S3, Electronic Supplementary Material 1 (429_2026_3243_MOESM1_ESM.pdf), PDF pages 3-4
##
## Input : Jang__2026_SupplementaryTableS3_snapshot.csv (written by Jang__2026_SupplementaryTableS3_snapshot.R)
## Output: Jang__2026_SupplementaryTableS3.csv and __Public/comparative-data/<Item encoded>.tsv
##         (Item encoded looked up in __ReadMe.xlsx Sheet1 by Item name).
##
## What this reader changes (the snapshot keeps the printed layout):
##   - drops the caption, the two header tiers (printed on both pages) and the continuation
##     heading; keeps one row per printed species row (26, incl. the elephant, which is
##     'not included' in the primary dataset and has dashes in its primary cells);
##   - keeps every printed cell as text (*_as_published) and adds the counts parsed from the
##     '(n)' cells: cortical region, cortical depth (primary dataset) and objective (dataset
##     without the 60x oil-immersion criterion). A label not printed in a cell is 0 (each cell's
##     counts sum to its Neurons cell; checked below); dash cells stay NA;
##   - species names kept exactly as printed; no harmonisation here.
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

## 1. FROZEN INPUT ------------------------------------------------------------------
snapshot <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), header = FALSE,
  colClasses = "character", na.strings = character(), check.names = FALSE, fileEncoding = "UTF-8")
caption <- snapshot[1, 1]
tier_a  <- c("", "", "Primary dataset", "", "", "", "Dataset without the 60\u00d7 oil-immersion criterion", "", "")
tier_b  <- c("Species", "Scientific name", "Neurons", "Source publication (n)", "Cortical region (n)",
             "Cortical depth (n)", "Neurons", "Objective (n)", "Source publication (n)")
rows_chr <- lapply(seq_len(nrow(snapshot)), function(i) unname(unlist(snapshot[i, ])))
is_a     <- vapply(rows_chr, identical, logical(1), tier_a)
is_b     <- vapply(rows_chr, identical, logical(1), tier_b)
is_cont  <- snapshot[[1]] == "Supplementary Table S3 (continued)"
is_cap   <- seq_len(nrow(snapshot)) == 1L
if (sum(is_a) != 2L || sum(is_b) != 2L || sum(is_cont) != 1L)
  stop("Unexpected snapshot layout (header tiers or continuation heading).", call. = FALSE)
keep <- !(is_a | is_b | is_cont | is_cap)
sp   <- snapshot[keep, , drop = FALSE]
page <- ifelse(seq_len(nrow(snapshot)) > which(is_cont), 4L, 3L)[keep]

## 2. PARSE ---------------------------------------------------------------------------
## "superficial 40; deep 31" (paren = FALSE) or "Jacobs et al. 2018 (20); ..." (paren = TRUE)
## -> named numeric vector; a dash cell -> NULL
pairs <- function(x, paren) {
  if (x %in% c("\u2013", "-", "")) return(NULL)
  rx <- if (paren) "^(.+) \\(([0-9,]+)\\)$" else "^(.+) ([0-9,]+)$"
  parts <- trimws(strsplit(x, ";", fixed = TRUE)[[1]])
  if (!all(grepl(rx, parts, perl = TRUE))) stop("Unparsed cell: ", x, call. = FALSE)
  lab <- sub(rx, "\\1", parts, perl = TRUE)
  if (anyDuplicated(lab)) stop("Duplicated label in cell: ", x, call. = FALSE)
  stats::setNames(as.numeric(gsub(",", "", sub(rx, "\\2", parts, perl = TRUE), fixed = TRUE)), lab)
}
counts <- function(p, labs, what) {
  if (is.null(p)) return(rep(NA_integer_, length(labs)))
  bad <- setdiff(names(p), labs)
  if (length(bad)) stop("Unexpected ", what, " label: ", paste(bad, collapse = ", "), call. = FALSE)
  out <- rep(0L, length(labs)); out[match(names(p), labs)] <- as.integer(p); out
}
region_lab <- c("frontal", "prefrontal", "occipital", "temporal", "somatosensory")
depth_lab  <- c("superficial", "deep", "unspecified")
obj_lab    <- c("60\u00d7 oil", "40\u00d7 dry")
prim_num <- grepl("^[0-9,]+$", sp[[3]])                 # 'not included' -> FALSE
pn <- rep(NA_integer_, nrow(sp))
pn[prim_num] <- as.integer(gsub(",", "", sp[[3]][prim_num], fixed = TRUE))
src1 <- lapply(sp[[4]], pairs, paren = TRUE)
reg  <- lapply(sp[[5]], pairs, paren = FALSE)
dep  <- lapply(sp[[6]], pairs, paren = FALSE)
obj  <- lapply(sp[[8]], pairs, paren = FALSE)
src2 <- lapply(sp[[9]], pairs, paren = TRUE)
rc <- t(vapply(reg, counts, integer(length(region_lab)), labs = region_lab, what = "region"))
dc <- t(vapply(dep, counts, integer(length(depth_lab)), labs = depth_lab, what = "depth"))
oc <- t(vapply(obj, counts, integer(length(obj_lab)), labs = obj_lab, what = "objective"))
nn <- as.integer(gsub(",", "", sp[[7]], fixed = TRUE))

## 3. BUILD ---------------------------------------------------------------------------
final.dataframe <- data.frame(
  Reference                                    = item_name,
  source_doi                                   = "10.1007/s00429-026-03243-0",
  source_locus                                 = "Supplementary Table S3",
  source_file                                  = "429_2026_3243_MOESM1_ESM.pdf",
  source_page                                  = page,
  row_order                                    = seq_len(nrow(sp)),
  species_common_as_published                  = sp[[1]],
  species_as_published                         = sp[[2]],
  observation_level                            = "species: counts of analysed reconstructions (neurons) by publication, cortical region, depth and objective",
  primary_included                             = prim_num,
  primary_neurons_as_printed                   = sp[[3]],
  primary_neurons                              = pn,
  primary_source_publication_as_published      = sp[[4]],
  primary_cortical_region_as_published         = sp[[5]],
  primary_cortical_depth_as_published          = sp[[6]],
  n_frontal                                    = rc[, 1],
  n_prefrontal                                 = rc[, 2],
  n_occipital                                  = rc[, 3],
  n_temporal                                   = rc[, 4],
  n_somatosensory                              = rc[, 5],
  n_superficial                                = dc[, 1],
  n_deep                                       = dc[, 2],
  n_depth_unspecified                          = dc[, 3],
  no_criterion_neurons                         = nn,
  no_criterion_objective_as_published          = sp[[8]],
  n_60x_oil                                    = oc[, 1],
  n_40x_dry                                    = oc[, 2],
  no_criterion_source_publication_as_published = sp[[9]],
  stringsAsFactors = FALSE, check.names = FALSE)

## Table checks: every '(n)' cell sums to its Neurons cell; the caption prints both totals.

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
key <- gsub("^_+|_+$", "", gsub("[^A-Za-z0-9]+", "_", sp[[1]]))
sum_or_na <- function(p) if (is.null(p)) NA_real_ else sum(p)
dash_note <- "primary cells printed as a dash / 'not included': cannot be checked"
table_checks <- do.call(rbind, lapply(seq_len(nrow(sp)), function(i) {
  pni <- if (prim_num[i]) as.numeric(pn[i]) else NA_real_
  rbind(
    tc(paste0("primary_source_sum_", key[i]),
       paste0(sp[[1]][i], ": sum of Source publication (n) vs Neurons (primary dataset)"),
       sum_or_na(src1[[i]]), pni, 0, if (is.null(src1[[i]])) dash_note else "integer counts"),
    tc(paste0("primary_region_sum_", key[i]),
       paste0(sp[[1]][i], ": sum of Cortical region (n) vs Neurons (primary dataset)"),
       sum_or_na(reg[[i]]), pni, 0, if (is.null(reg[[i]])) dash_note else "integer counts"),
    tc(paste0("primary_depth_sum_", key[i]),
       paste0(sp[[1]][i], ": sum of Cortical depth (n) vs Neurons (primary dataset)"),
       sum_or_na(dep[[i]]), pni, 0, if (is.null(dep[[i]])) dash_note else "integer counts"),
    tc(paste0("nocrit_objective_sum_", key[i]),
       paste0(sp[[1]][i], ": sum of Objective (n) vs Neurons (dataset without the 60x criterion)"),
       sum_or_na(obj[[i]]), nn[i], 0, "integer counts"),
    tc(paste0("nocrit_source_sum_", key[i]),
       paste0(sp[[1]][i], ": sum of Source publication (n) vs Neurons (dataset without the 60x criterion)"),
       sum_or_na(src2[[i]]), nn[i], 0, "integer counts"))
}))
cap <- regmatches(caption, gregexpr("comprised [0-9,]+ neurons from [0-9]+ species", caption))[[1]]
if (length(cap) != 2L) stop("Caption totals not found.", call. = FALSE)
cap_n  <- as.numeric(gsub(",", "", sub("^comprised ([0-9,]+) neurons.*$", "\\1", cap), fixed = TRUE))
cap_sp <- as.numeric(sub("^.* from ([0-9]+) species$", "\\1", cap))
table_checks <- rbind(table_checks,
  tc("primary_total_neurons", "sum of primary Neurons vs caption 'comprised 1,733 neurons'",
     sum(pn, na.rm = TRUE), cap_n[1], 0, "Elephant ('not included') left out"),
  tc("primary_total_species", "species with a primary Neurons count vs caption '25 species'",
     sum(prim_num), cap_sp[1], 0),
  tc("nocrit_total_neurons", "sum of Neurons (without the 60x criterion) vs caption 'comprised 3,041 neurons'",
     sum(nn), cap_n[2], 0),
  tc("nocrit_total_species", "species rows vs caption '26 species'", nrow(sp), cap_sp[2], 0))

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
