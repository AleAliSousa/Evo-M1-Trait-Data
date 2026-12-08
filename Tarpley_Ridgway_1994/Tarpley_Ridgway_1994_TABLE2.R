#!/usr/bin/env Rscript
# ============================================================================
# Tarpley_Ridgway_1994_TABLE2.R -- item reader for Tarpley_Ridgway_1994_TABLE2
#
# Reads ONLY the frozen snapshot (Tarpley_Ridgway_1994_TABLE2_snapshot.csv,
# produced by Tarpley_Ridgway_1994_TABLE2_snapshot.R) and writes the
# analysis CSV + the public TSV. No table value is typed in this script.
#
# Table 2 (journal p. 161): corpus callosum area (mm2) to brain mass (g)
# ratio ranges and means, and brain mass means, by species. The 13
# Delphinidae rows are the paper's own summaries of its Table 1
# specimens; the five rows for other odontocete families (Kogia
# breviceps, Kogia simus, Delphinapterus leucas, Physeter macrocephalus,
# Mesoplodon europaeus) are the authors' preliminary measurements,
# reported only here. Long format: one row per species x statistic.
# data_role = primary throughout (the authors' own measurements and
# their own summaries of them). The Physeter sample is a single neonate
# (printed footnote a).
#
# Table checks (in memory only): for species with a printed range, the
# printed mean must lie inside the range; for single-value species
# (n = 1), the printed range value must agree with the printed mean at
# the range's printed precision (the non-delphinid ranges are printed to
# two decimals). Values are never changed to make a check pass.
# ============================================================================

.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  ## sourced by the dataset builder (sys.source): locate via the calling frame
  fr <- sys.frames()
  for (k in rev(seq_along(fr))) {
    of <- tryCatch(fr[[k]]$ofile, error = function(e) NULL)
    if (is.character(of) && length(of) == 1L && file.exists(of)) return(normalizePath(of))
  }
  stop("Run with Rscript file.R, or open in RStudio and click Source (save first).", call. = FALSE)
})
folder <- paper_dir <- dirname(.sp)
item_name <- table_name <- tools::file_path_sans_ext(basename(.sp))
base <- dataset_root <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})
setwd(folder)

snapshot_csv   <- file.path(paper_dir, paste0(table_name, "_snapshot.csv"))
final_csv      <- file.path(paper_dir, paste0(table_name, ".csv"))
readme_xlsx    <- file.path(dataset_root, "__ReadMe.xlsx")
public_tsv_dir <- file.path(dataset_root, "__Public", "comparative-data")

## ---- 1. read the frozen snapshot -------------------------------------------
snap <- utils::read.csv(snapshot_csv, colClasses = "character", check.names = FALSE,
                        na.strings = character(0), encoding = "UTF-8")
names(snap)[1] <- sub("^\ufeff", "", names(snap)[1])
stopifnot(identical(names(snap), c("family", "species", "n", "range", "mean",
                                   "brain_mass_mean_g")))

num <- function(x) suppressWarnings(as.numeric(gsub(",", "", x, fixed = TRUE)))

harmonised_of <- function(sp) {
  if (sp == "Lissodelphis borealis") return("Lissodelphis borealis")
  if (sp == "Kogia simus") return("Kogia sima")
  sp
}

rows <- list()
add <- function(family, species_printed, species_harm, variable, value, unit,
                scope, note = "") {
  rows[[length(rows) + 1L]] <<- data.frame(
    species_as_printed = species_printed, species_harmonised = species_harm,
    family = family, variable = variable, value = value, unit = unit,
    scope = scope, data_role = "primary", note = note,
    stringsAsFactors = FALSE)
}

chk <- list()
add_check <- function(id, basis, observed, printed, tol, note = "") {
  chk[[length(chk) + 1L]] <<- data.frame(
    check_id = id, basis = basis, observed = observed, printed = printed,
    difference = observed - printed, tolerance = tol,
    status = if (abs(observed - printed) <= tol) "pass" else "mismatch",
    note = note, stringsAsFactors = FALSE)
}

for (i in seq_len(nrow(snap))) {
  fam <- snap$family[i]; sp <- snap$species[i]; harm <- harmonised_of(sp)
  n_raw <- snap$n[i]
  neonate <- grepl("a$", n_raw)
  n_val <- num(sub("a$", "", n_raw))
  note <- if (neonate) "single neonate specimen (table footnote a)" else ""
  scope <- if (fam == "Delphinidae") "species summary of the Table 1 specimens"
           else "species summary (preliminary measurements, this table only)"
  add(fam, sp, harm, "SampleSize.n", n_val, "n", scope, note)
  rng <- snap$range[i]
  parts <- strsplit(rng, "-", fixed = TRUE)[[1]]
  mean_val <- num(snap$mean[i])
  if (length(parts) == 2L) {
    lo <- num(parts[1]); hi <- num(parts[2])
    add(fam, sp, harm, "CorpusCallosum_BrainMassRatio_RangeLow.mm2_per_g", lo, "mm2/g", scope, note)
    add(fam, sp, harm, "CorpusCallosum_BrainMassRatio_RangeHigh.mm2_per_g", hi, "mm2/g", scope, note)
    inside <- if (mean_val >= lo - 1e-9 && mean_val <= hi + 1e-9) 1 else 0
    add_check(paste0(sp, "_mean_in_range"),
              "printed mean lies inside the printed range (1 = yes)",
              inside, 1, 0, paste0("range ", rng, ", mean ", snap$mean[i]))
  } else {
    single <- num(parts[1])
    add_check(paste0(sp, "_range_equals_mean"),
              "single printed range value vs printed mean, at the range's printed precision",
              single, mean_val, 0.0051,
              "n = 1 species: Range and Mean columns print the same value at different precisions")
  }
  add(fam, sp, harm, "CorpusCallosum_BrainMassRatio_Mean.mm2_per_g", mean_val, "mm2/g", scope, note)
  add(fam, sp, harm, "WholeBrain_Mass_Mean.g", num(snap$brain_mass_mean_g[i]), "g", scope, note)
}

final.dataframe <- do.call(rbind, rows)
final.dataframe <- final.dataframe[order(final.dataframe$species_as_printed,
                                         final.dataframe$variable), ]
row.names(final.dataframe) <- NULL

## ---- 2. table checks summary -------------------------------------------------
table_checks <- do.call(rbind, chk)
for (i in which(table_checks$status != "pass"))
  warning("Table check ", table_checks$check_id[i], ": ", table_checks$basis[i],
          " -- kept as printed.")
message("Table checks: ", sum(table_checks$status == "pass"), " pass, ",
        sum(table_checks$status != "pass"), " mismatch of ", nrow(table_checks), ".")

## ---- 3. write the analysis CSV and the public TSV ---------------------------
utils::write.csv(final.dataframe, final_csv, row.names = FALSE)
message("Wrote ", final_csv, "  (", nrow(final.dataframe), " rows)")

if (!is.na(dataset_root) && requireNamespace("readxl", quietly = TRUE)) {
  filecodes <- readxl::read_excel(readme_xlsx, sheet = "Sheet1")
  item_encoded <- filecodes[["Item encoded"]][match(table_name, filecodes[["Item name"]])]
  if (length(item_encoded) != 1L || is.na(item_encoded) || !nzchar(item_encoded)) {
    warning("No 'Item encoded' found for '", table_name, "' in __ReadMe.xlsx; TSV copy skipped.")
  } else {
    dir.create(public_tsv_dir, recursive = TRUE, showWarnings = FALSE)
    tsv_path <- file.path(public_tsv_dir, paste0(item_encoded, ".tsv"))
    utils::write.table(final.dataframe, file = tsv_path, sep = "\t", row.names = FALSE)
    message("Wrote ", tsv_path)
  }
} else {
  warning("Repo root / readxl unavailable; public TSV skipped (registry lookup needs __ReadMe.xlsx).")
}
