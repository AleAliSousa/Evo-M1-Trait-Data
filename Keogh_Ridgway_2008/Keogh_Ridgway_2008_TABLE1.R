## Keogh_Ridgway_2008_TABLE1.R -- item reader for Table 1 of
## Keogh & Ridgway 2008 (odontocete corpus callosum).
## Reads ONLY the frozen snapshot (written by
## Keogh_Ridgway_2008_TABLE1_snapshot.R); holds no table values.
## Writes the analysis CSV in this folder and the public TSV named by the
## registry's Item encoded. Long format: one row per specimen x measure.
## data_role = primary throughout (the paper's own measurements of its
## ten specimens).
##
## Table checks (build HOWTO 7a): the table's own CCA:BM column is
## recomputed from the table's CCA and brain mass cells and left in the
## in-memory `table_checks` frame (reported by the builder; never written
## to a file). Values are never changed to make a check pass. Result on
## the printed table: 10 pass, 0 mismatch. The closest call is TtD, whose
## printed ratio 0.136 is the truncation of 190.87 / 1397.5 = 0.13658
## (rounding would give 0.137); it passes within the rounding tolerance
## and is kept as printed.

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
stopifnot(identical(names(snap), c("Specimen", "Sex", "Mature", "Body length (cm)",
                                   "Brain mass (g)", "CCA (mm2)", "CCA:BM")))

## species group-header rows carry an empty Sex cell; specimen rows follow
## the header of their species, exactly as printed.
is_header <- !nzchar(snap$Sex)
spec_of_row <- character(nrow(snap))
current <- NA_character_
for (i in seq_len(nrow(snap))) {
  if (is_header[i]) current <- snap$Specimen[i]
  spec_of_row[i] <- current
}
specimens <- snap[!is_header, , drop = FALSE]
specimens$species <- spec_of_row[!is_header]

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

for (i in seq_len(nrow(specimens))) {
  r <- specimens[i, ]
  sex <- if (r$Sex == "M") "male" else "female"
  mat_note <- if (r$Mature == "M") "sexually mature (printed Mature = M)"
              else "sexually immature (printed Mature = I)"
  bl <- r[["Body length (cm)"]]
  if (nzchar(bl) && bl != "-" && bl != "\u2013")
    add(r$species, r$Specimen, sex, "BodyLength.cm", as.numeric(bl), "cm",
        "whole body", mat_note)
  add(r$species, r$Specimen, sex, "WholeBrain_Mass.g",
      as.numeric(r[["Brain mass (g)"]]), "g", "whole brain",
      paste0(mat_note, "; weighed at necropsy before fixation (Methods)"))
  add(r$species, r$Specimen, sex, "CorpusCallosum_MidsagittalArea.mm2",
      as.numeric(r[["CCA (mm2)"]]), "mm2", "midsagittal section",
      paste0(mat_note, "; CCA from the midsagittal photograph, ImageJ, ",
             "mean of triplicate measurements (Methods)"))
  add(r$species, r$Specimen, sex, "CorpusCallosum_AreaToBrainMassRatio",
      as.numeric(r[["CCA:BM"]]), "ratio", "midsagittal section",
      paste0(mat_note, "; printed as CCA:BM, corpus callosum area to ",
             "brain mass ratio (mm2 per g)"))
}

final.dataframe <- do.call(rbind, rows)
final.dataframe <- final.dataframe[order(final.dataframe$specimen, final.dataframe$variable), ]
row.names(final.dataframe) <- NULL

## ---- 2. table checks (HOWTO 7a; in-memory only) ------------------------------
chk <- list()
add_check <- function(id, basis, observed, printed, tol, note = "") {
  chk[[length(chk) + 1L]] <<- data.frame(
    check_id = id, basis = basis, observed = observed, printed = printed,
    difference = observed - printed, tolerance = tol,
    status = if (abs(observed - printed) <= tol) "pass" else "mismatch",
    note = note, stringsAsFactors = FALSE)
}
for (i in seq_len(nrow(specimens))) {
  r <- specimens[i, ]
  ratio <- as.numeric(r[["CCA (mm2)"]]) / as.numeric(r[["Brain mass (g)"]])
  add_check(paste0(r$Specimen, "_CCAtoBM"),
            paste0("CCA / brain mass (", r$Specimen, ")"),
            ratio, as.numeric(r[["CCA:BM"]]), 0.0011,
            "recomputed from the table's own CCA and brain mass cells")
}
table_checks <- do.call(rbind, chk)
for (i in which(table_checks$status != "pass"))
  warning("Table check ", table_checks$check_id[i], ": recomputed ",
          table_checks$observed[i], " vs printed ", table_checks$printed[i],
          " -- kept as printed.")
message("Table checks: ", sum(table_checks$status == "pass"), " pass, ",
        sum(table_checks$status != "pass"), " mismatch of ", nrow(table_checks))

## ---- 3. write the analysis CSV and the public TSV ----------------------------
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
