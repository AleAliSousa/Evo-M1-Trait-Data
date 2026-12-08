## Keogh_Ridgway_2008_TEXT.R -- item reader for the running-text
## quantitative statements of Keogh & Ridgway 2008 that are NOT in
## Table 1. Reads ONLY the frozen constructed snapshot (written by
## Keogh_Ridgway_2008_TEXT_snapshot.R); holds no values itself.
## Emits: the four callosal fiber diameter-class shares of total fibers
## (means across all ten specimens, pooled over the three species exactly
## as printed; the printed SD is carried in each row's note), the adult
## Tursiops truncatus sex-group means for brain mass and total callosal
## area (the paper's own published group statistics; the per-specimen
## values are the TABLE1 item), the Inia geoffrensis brain-mass change
## after four years of fixation, and the ages of the two immature
## Tursiops specimens. data_role = primary throughout (the paper's own
## measurements and its own summaries of them).

## ---- paths: self-contained (Rscript or RStudio; full repo or lone folder) ----
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)             # Rscript file.R
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path                    # RStudio: Source
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path  # RStudio: Run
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
folder <- paper_dir <- dirname(.sp)                                   # this paper's folder
item_name <- table_name <- tools::file_path_sans_ext(basename(.sp))   # = file name (matches __ReadMe.xlsx)
base <- dataset_root <- local({                                       # repo root; NA if run as a lone folder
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
snap <- utils::read.csv(snapshot_csv, colClasses = "character", check.names = FALSE)
names(snap)[1] <- sub("^\ufeff", "", names(snap)[1])
printed_of <- function(id) {
  w <- snap$value_as_printed[snap$record_id == id]
  stopifnot(length(w) == 1L)
  w
}
mean_of <- function(id) {                       # first token, % sign dropped
  tok <- strsplit(printed_of(id), " ", fixed = TRUE)[[1]][1]
  as.numeric(sub("%", "", tok, fixed = TRUE))
}

rows <- list()
add <- function(species, specimen, sex, variable, value, unit, scope, note = "") {
  rows[[length(rows) + 1L]] <<- data.frame(
    species_as_printed = species,
    species_harmonised = species,
    specimen = specimen, sex = sex, variable = variable,
    value = value, unit = unit, scope = scope,
    data_role = "primary", note = note,
    stringsAsFactors = FALSE)
}

pooled <- "Orcinus orca; Inia geoffrensis; Tursiops truncatus"
fiber_note <- function(id) paste0(
  "printed as ", printed_of(id), " (mean \u00b1 SD across all specimens; ",
  "Results, journal p. 785); fibers counted by light microscopy at 10 loci ",
  "along the corpus callosum, diameters measured on the myelin-sheath fibre ",
  "(Methods); fibers below the 0.4 \u00b5m resolution limit are not counted")
add(pooled, "all specimens", "", "CallosalFiberShare_p.Total", mean_of("T1"), "%",
    "fiber diameter class 0.4\u20130.99 \u00b5m", fiber_note("T1"))
add(pooled, "all specimens", "", "CallosalFiberShare_p.Total", mean_of("T2"), "%",
    "fiber diameter class 1.0\u20132.99 \u00b5m", fiber_note("T2"))
add(pooled, "all specimens", "", "CallosalFiberShare_p.Total", mean_of("T3"), "%",
    "fiber diameter class 3.0\u20134.99 \u00b5m", fiber_note("T3"))
add(pooled, "all specimens", "", "CallosalFiberShare_p.Total", mean_of("T4"), "%",
    "fiber diameter class >5.0 \u00b5m", fiber_note("T4"))

group_note <- function(id, members) paste0(
  "printed as ", printed_of(id), " (mean \u00b1 SD; members ", members, "; ",
  "the paper's t-test group summary, Results, journal p. 785); the ",
  "per-specimen values are in the TABLE1 item")
add("Tursiops truncatus", "adult females (n = 3)", "female", "WholeBrain_Mass.g",
    mean_of("T5"), "g", "adult group mean", group_note("T5", "TtC, TtE, TtG"))
add("Tursiops truncatus", "adult males (n = 3)", "male", "WholeBrain_Mass.g",
    mean_of("T6"), "g", "adult group mean", group_note("T6", "TtD, TtF, TtH"))
add("Tursiops truncatus", "adult females (n = 3)", "female",
    "CorpusCallosum_MidsagittalArea.mm2",
    mean_of("T7"), "mm2", "adult group mean", group_note("T7", "TtC, TtE, TtG"))
add("Tursiops truncatus", "adult males (n = 3)", "male",
    "CorpusCallosum_MidsagittalArea.mm2",
    mean_of("T8"), "mm2", "adult group mean", group_note("T8", "TtD, TtF, TtH"))

add("Inia geoffrensis", "IgB", "male", "WholeBrain_MassChange_Fixation.p",
    mean_of("T9"), "%", "whole brain",
    paste0("printed as ", printed_of("T9"), ": brain re-weighed before ",
           "midsagittal sectioning against its pre-fixation weight after ",
           "four years fixed whole in 10% buffered formalin (Materials and ",
           "Methods, journal p. 782); sign of the change is not stated"))
add("Tursiops truncatus", "TtI", "female", "AgeAtDeath", mean_of("T10"),
    "months", "specimen",
    "sexually immature (Table 1); age printed only in the text (Results, journal p. 785)")
add("Tursiops truncatus", "TtJ", "male", "AgeAtDeath", mean_of("T11"),
    "years", "specimen",
    "sexually immature (Table 1); age printed only in the text (Results, journal p. 785)")

final.dataframe <- do.call(rbind, rows)
final.dataframe <- final.dataframe[order(final.dataframe$specimen, final.dataframe$variable), ]
row.names(final.dataframe) <- NULL

## ---- 2. write the analysis CSV and the public TSV ----------------------------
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
