## Maseko_etal_2012_TABLE1.R -- item reader for Table 1 of Maseko et al.
## 2012 (elephant cerebellar volumetrics; the comparative table behind
## Fig. 5 panel f of Avelino-de-Souza et al. 2026, ref [48]).
## Reads ONLY the frozen snapshot (written by
## Maseko_etal_2012_TABLE1_snapshot.R); holds no table values.
## Writes the analysis CSV in this folder and the public TSV named by the
## registry's Item encoded. Long format: one row per printed row x measure.
##
## Data roles follow the table's printed Source column and the compilation
## rule: Source (1) "this study" rows are the authors' own measurements
## (primary); every other source is a value re-reported from a published
## study and is secondary, with the cited study named in every row's note:
## (2) Shoshani et al. (2006); (3) Stephan et al. (1981); (4) Baron et al.
## (1996); (5) Schwerdtfeger et al. (1984); (6) Marino et al. (2000).
## The four group rows (insectivores, microchiropterans, megachiropterans,
## primates) print RANGES across the species of the cited source, not
## species values; they are emitted as min/max rows at group scope.
##
## Table checks (build HOWTO 7a): the cerebellar quotient (CQ) of every
## individual row is recomputed from the table's own brain mass and
## cerebellar volume using the equation AS PRINTED in the paper
## (pp. 665/667: CQ = Cbvol / (0.145 * Mb^0.978)) and left in the
## in-memory `table_checks` frame (never written to a file). Values are
## never changed to make a check pass. Result on the printed table:
## 0 pass, 46 mismatch -- the printed equation does NOT reproduce any
## printed CQ. The printed CQs are instead reproduced (44 of 46 within
## rounding) by a coefficient of 0.125, i.e. the equation's printed 0.145
## appears to be a misprint or the CQs were computed with a different
## coefficient than the one published; LA2 (printed 1.88) and LA3
## (printed 1.66) reconcile under neither coefficient. All CQs are kept
## exactly as printed; see the item README.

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
stopifnot(identical(names(snap), c("Species", "Brain mass (g)", "Cerebellar volume (mL)",
                                   "Cerebellar quotient", "Source")))

## printed Source codes -> data role + the cited study (table footnote, p. 663)
source_map <- list(
  "1" = list(role = "primary",   cite = "this study (authors' own MRI measurements)"),
  "2" = list(role = "secondary", cite = "Shoshani et al. (2006)"),
  "3" = list(role = "secondary", cite = "Stephan et al. (1981)"),
  "4" = list(role = "secondary", cite = "Baron et al. (1996)"),
  "5" = list(role = "secondary", cite = "Schwerdtfeger et al. (1984)"),
  "6" = list(role = "secondary", cite = "Marino et al. (2000)")
)
elephant_ids <- c("LA1", "LA2", "LA3")   # the three adult male African elephants of Manger et al. (2009)

rows <- list()
add <- function(species_printed, species_harm, specimen, sex, variable, value, unit,
                scope, role, note) {
  rows[[length(rows) + 1L]] <<- data.frame(
    species_as_printed = species_printed, species_harmonised = species_harm,
    specimen = specimen, sex = sex, variable = variable, value = value,
    unit = unit, scope = scope, data_role = role, note = note,
    stringsAsFactors = FALSE)
}

measures <- list(
  list(col = "Brain mass (g)",        var = "WholeBrain_Mass",          unit = "g"),
  list(col = "Cerebellar volume (mL)", var = "Cerebellum_Vol",          unit = "mL"),
  list(col = "Cerebellar quotient",    var = "Cerebellum_CerebellarQuotient", unit = "ratio")
)

for (i in seq_len(nrow(snap))) {
  sp_cell <- snap$Species[i]
  if (!nzchar(snap[["Brain mass (g)"]][i])) next            # group heading row: no data
  src <- source_map[[snap$Source[i]]]
  note <- paste0("Table 1 source (", snap$Source[i], "): ", src$cite)
  if (grepl("\u2013", snap[["Brain mass (g)"]][i], fixed = TRUE)) {
    ## group range row: emit min and max for each measure, at group scope
    for (m in measures) {
      parts <- strsplit(snap[[m$col]][i], "\u2013", fixed = TRUE)[[1]]
      stopifnot(length(parts) == 2L)
      add(sp_cell, "", "", "", paste0(m$var, "_min"), as.numeric(parts[1]), m$unit,
          "group range as printed", src$role,
          paste0(note, "; printed range across the species of the cited source (see the table footnote)"))
      add(sp_cell, "", "", "", paste0(m$var, "_max"), as.numeric(parts[2]), m$unit,
          "group range as printed", src$role,
          paste0(note, "; printed range across the species of the cited source (see the table footnote)"))
    }
  } else {
    specimen <- ""
    species <- sp_cell
    for (id in elephant_ids) {
      suffix <- paste0(" (", id, ")")
      if (endsWith(sp_cell, suffix)) {
        specimen <- id
        species <- substr(sp_cell, 1, nchar(sp_cell) - nchar(suffix))
      }
    }
    sex <- if (specimen %in% elephant_ids) "male" else ""
    for (m in measures)
      add(species, species, specimen, sex, m$var, as.numeric(snap[[m$col]][i]), m$unit,
          "individual", src$role, note)
  }
}

final.dataframe <- do.call(rbind, rows)
row.names(final.dataframe) <- NULL

## ---- 2. table checks (HOWTO 7a; in-memory only) ------------------------------
## CQ recomputed with the equation as printed (pp. 665/667):
## CQ = Cbvol / (0.145 * Mb^0.978), for every individual (non-range) row.
chk <- list()
for (i in seq_len(nrow(snap))) {
  if (!nzchar(snap[["Brain mass (g)"]][i])) next
  if (grepl("\u2013", snap[["Brain mass (g)"]][i], fixed = TRUE)) next
  mb <- as.numeric(snap[["Brain mass (g)"]][i])
  cb <- as.numeric(snap[["Cerebellar volume (mL)"]][i])
  printed_cq <- as.numeric(snap[["Cerebellar quotient"]][i])
  recomputed <- round(cb / (0.145 * mb^0.978), 2)
  chk[[length(chk) + 1L]] <- data.frame(
    check_id = paste0("CQ_row", i, "_", snap$Species[i]),
    basis = "CQ = cerebellar volume / (0.145 x brain mass^0.978), equation as printed (pp. 665/667)",
    observed = recomputed, printed = printed_cq,
    difference = recomputed - printed_cq, tolerance = 0.011,
    status = if (abs(recomputed - printed_cq) <= 0.011) "pass" else "mismatch",
    note = "printed CQs are reproduced by coefficient 0.125, not the printed 0.145 (see README)",
    stringsAsFactors = FALSE)
}
table_checks <- do.call(rbind, chk)
for (i in which(table_checks$status != "pass"))
  warning("Table check ", table_checks$check_id[i], ": recomputed ",
          table_checks$observed[i], " vs printed ", table_checks$printed[i],
          " -- kept as printed.")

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
