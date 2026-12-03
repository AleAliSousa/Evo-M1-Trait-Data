## Jang__2026_SupplementaryTableS1.R -- frozen snapshot -> analysis CSV + public TSV
##
## Source: Jang, Y.-J. (2026). Dendritic caliber scales with brain mass across mammals. Brain Structure and Function, 232, 3. https://doi.org/10.1007/s00429-026-03243-0
## Locus : Supplementary Table S1, Electronic Supplementary Material 1 (429_2026_3243_MOESM1_ESM.pdf), PDF page 2
##
## Input : Jang__2026_SupplementaryTableS1_snapshot.csv (written by Jang__2026_SupplementaryTableS1_snapshot.R)
## Output: Jang__2026_SupplementaryTableS1.csv and __Public/comparative-data/<Item encoded>.tsv
##         (Item encoded looked up in __ReadMe.xlsx Sheet1 by Item name).
##
## What this reader changes (the snapshot keeps the printed layout):
##   - drops the caption, header and Note rows, and the 'All species' row (its printed totals,
##     across-species mean and SD are checked in table_checks, not written to the CSV);
##   - splits every 'mean +/- SD' cell into _mean and _sd (within-species values, per the caption);
##   - brain mass: printed g kept as text and converted to project units (mg = g x 1000);
##   - the Note's species sentences ('Manatee: ...', 'Human: ...') are carried onto those rows
##     (brain_mass_note): they qualify the brain mass of those two species;
##   - species names kept exactly as printed (common name and binomial); no harmonisation here.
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
header  <- unname(unlist(snapshot[2, ]))
note    <- snapshot[nrow(snapshot), 1]
expected_header <- c("Common name", "Species", "Order", "Brain (g)", "Brain source", "n",
                     "Caliber (\u00b5m)", "50% attenuation distance (\u00b5m)", "Electrotonic extent")
if (!identical(header, expected_header)) stop("Snapshot header differs from the printed header.", call. = FALSE)
if (!startsWith(note, "Note.")) stop("The last snapshot row is not the table Note.", call. = FALSE)
body        <- snapshot[3:(nrow(snapshot) - 1L), , drop = FALSE]
summary_row <- body[body[[1]] == "All species", , drop = FALSE]
sp          <- body[body[[1]] != "All species", , drop = FALSE]
if (nrow(summary_row) != 1L) stop("Expected exactly one 'All species' row.", call. = FALSE)

## 2. PARSE ---------------------------------------------------------------------------

num <- function(x) {                       # printed number -> numeric; dashes and blanks -> NA
  x <- trimws(gsub(",", "", x, fixed = TRUE))
  x[x %in% c("", "-", "\u2013", "\u2014")] <- NA_character_
  as.numeric(x)
}
pm <- function(x, k) {                     # "1.19 \u00b1 0.20" -> 1.19 (k = 1) or 0.20 (k = 2)
  p <- strsplit(x, "\u00b1", fixed = TRUE)
  if (any(lengths(p) != 2L)) stop("Cell is not 'mean \u00b1 SD': ", x[lengths(p) != 2L][1], call. = FALSE)
  num(vapply(p, `[`, character(1), k))
}
## Note sentences that start with a printed common name and a colon ("Manatee: ...")
common <- sp[[1]]
lab_re <- paste0("(?<![A-Za-z])(", paste0("\\Q", common, "\\E", collapse = "|"), "): ")
hit    <- gregexpr(lab_re, note, perl = TRUE)[[1]]
brain_mass_note <- rep("", nrow(sp))
if (hit[1] > 0) {
  starts <- as.integer(hit)
  ends   <- c(starts[-1] - 1L, nchar(note))
  seg    <- trimws(substring(note, starts, ends))
  brain_mass_note[match(sub(": .*$", "", seg), common)] <- seg
}

## 3. BUILD ---------------------------------------------------------------------------
final.dataframe <- data.frame(
  Reference                      = item_name,
  source_doi                     = "10.1007/s00429-026-03243-0",
  source_locus                   = "Supplementary Table S1",
  source_file                    = "429_2026_3243_MOESM1_ESM.pdf",
  source_page                    = 2L,
  row_order                      = seq_len(nrow(sp)),
  species_common_as_published    = sp[[1]],
  species_as_published           = sp[[2]],
  order_as_published             = sp[[3]],
  observation_level              = "species: mean \u00b1 SD across the reconstructed neurons (n) of the species",
  brain_mass_g_as_printed        = sp[[4]],
  brain_mass_mg                  = num(sp[[4]]) * 1000,          # project unit: g x 1000 -> mg
  brain_mass_source_as_published = sp[[5]],
  brain_mass_note                = brain_mass_note,
  n_neurons                      = as.integer(num(sp[[6]])),
  caliber_um_mean                = pm(sp[[7]], 1L),
  caliber_um_sd                  = pm(sp[[7]], 2L),
  attenuation50_distance_um_mean = pm(sp[[8]], 1L),
  attenuation50_distance_um_sd   = pm(sp[[8]], 2L),
  electrotonic_extent_mean       = pm(sp[[9]], 1L),
  electrotonic_extent_sd         = pm(sp[[9]], 2L),
  stringsAsFactors = FALSE, check.names = FALSE)

## Table checks: the 'All species' row and the caption print relations the table can check itself.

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
n_species_caption <- as.numeric(sub("^.* for ([0-9]+) species.*$", "\\1", caption))
table_checks <- rbind(
  tc("n_total", "sum of n over the species rows vs n printed in the All species row",
     sum(final.dataframe$n_neurons), num(summary_row[[6]]), 0, "integer counts; no rounding"),
  tc("species_count", "number of species rows vs 'for 25 species' in the caption",
     nrow(final.dataframe), n_species_caption, 0),
  tc("order_count", "distinct Order values vs '9 orders' in the All species row",
     length(unique(final.dataframe$order_as_published)), as.numeric(sub(" orders$", "", summary_row[[3]])), 0))
for (j in 7:9) {
  lab   <- c("caliber", "attenuation50", "extent")[j - 6L]
  means <- pm(sp[[j]], 1L)
  dec   <- nchar(sub("^[^.]*\\.", "", trimws(strsplit(summary_row[[j]], "\u00b1", fixed = TRUE)[[1]][1])))
  sc    <- 10^dec
  rule  <- paste("compared in whole units of the last printed decimal; tolerance 1 unit (half a unit from",
                 "rounding of the printed species means, half from rounding of the printed summary)")
  table_checks <- rbind(table_checks,
    tc(paste0(lab, "_mean_across_species"),
       paste0("mean of the printed species means vs the All species row (", header[j], ")"),
       mean(means), pm(summary_row[[j]], 1L), 1 / sc, rule, sc),
    tc(paste0(lab, "_sd_across_species"),
       paste0("SD (n - 1) of the printed species means vs the All species row (", header[j], ")"),
       stats::sd(means), pm(summary_row[[j]], 2L), 1 / sc, rule, sc))
}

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
