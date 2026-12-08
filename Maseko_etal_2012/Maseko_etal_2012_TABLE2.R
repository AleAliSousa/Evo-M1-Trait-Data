## Maseko_etal_2012_TABLE2.R -- item reader for Table 2 of Maseko et al.
## 2012 (vermal and hemispheric cerebellar volumes in 51 eutherian
## mammals). Reads ONLY the frozen snapshot (written by
## Maseko_etal_2012_TABLE2_snapshot.R); holds no table values.
## Writes the analysis CSV in this folder and the public TSV named by the
## registry's Item encoded. Long format: one row per printed row x measure.
##
## Data roles follow the table's printed Source column and the compilation
## rule: Source (1) "this study" and Source (2) "this study using sections
## available at www.brainmuseum.org" are the authors' own measurements,
## first published here (primary); Source (3) rows are re-reported from
## Smaers et al. (2011) and are secondary, named in every row's note.
##
## Kept as printed: the species names "Aloutta seniculus",
## "Cercopithecus ascianus" and "Pantera leo" are the paper's misspellings
## (for Alouatta seniculus, Cercopithecus ascanius, Panthera leo); the
## printed name is carried in species_as_printed and the accepted name in
## species_harmonised. The Aotus trivirgatus hemispheric cell is printed
## as "1.21; 98", which is not a number: it is frozen verbatim in the
## snapshot and emits NO data row (see the item README).
##
## Table checks (build HOWTO 7a): for the five specimens measured by the
## authors in both tables (LA1, LA2, LA3 and the two Phocoena phocoena),
## vermal + hemispheric volume (this table) is checked against the total
## cerebellar volume printed for the same specimen in Table 1 (read from
## the sibling TABLE1 snapshot in this folder). Checks live in the
## in-memory `table_checks` frame (never written to a file). Result:
## 4 pass, 1 mismatch -- LA3 sums to 902.28 mL against Table 1's printed
## total of 902.30 mL, a 0.02 mL discrepancy inside the paper, kept as
## printed in both items.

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
stopifnot(identical(names(snap), c("Species", "Common name", "Brain mass (g)",
                                   "Vermal vol (mL)", "Hemispheric vol (mL)", "Source")))

## printed Source codes -> data role + provenance (table footnote, p. 664)
source_map <- list(
  "1" = list(role = "primary",   cite = "this study (authors' own MRI measurements)"),
  "2" = list(role = "primary",   cite = "this study, measured by the authors from sections at www.brainmuseum.org"),
  "3" = list(role = "secondary", cite = "Smaers et al. (2011)")
)
## printed name -> accepted name, only where they differ (misspellings as
## printed, plus two names revised since 2012); all other species are
## carried unchanged.
harmonised_map <- c(
  "Aloutta seniculus"      = "Alouatta seniculus",
  "Cercopithecus ascianus" = "Cercopithecus ascanius",
  "Pantera leo"            = "Panthera leo",
  "Neovison vison"         = "Neogale vison",
  "Bos taurus indicus"     = "Bos indicus"
)
elephant_ids <- c("LA1", "LA2", "LA3")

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
  list(col = "Brain mass (g)",       var = "WholeBrain_Mass",            unit = "g"),
  list(col = "Vermal vol (mL)",      var = "CerebellumVermis_Vol",       unit = "mL"),
  list(col = "Hemispheric vol (mL)", var = "CerebellumHemispheres_Vol",  unit = "mL")
)

for (i in seq_len(nrow(snap))) {
  if (!nzchar(snap[["Brain mass (g)"]][i])) next            # group heading row: no data
  species <- snap$Species[i]
  harm <- if (species %in% names(harmonised_map)) unname(harmonised_map[species]) else species
  src <- source_map[[snap$Source[i]]]
  specimen <- ""
  for (id in elephant_ids)
    if (endsWith(snap[["Common name"]][i], paste0("(", id, ")"))) specimen <- id
  sex <- if (specimen %in% elephant_ids) "male" else ""
  note <- paste0("common name as printed: '", snap[["Common name"]][i],
                 "'; Table 2 source (", snap$Source[i], "): ", src$cite)
  if (!identical(harm, species))
    note <- paste0(note, "; species name as printed ('", species, "') is a misspelling or superseded name -- see the species key")
  for (m in measures) {
    val <- suppressWarnings(as.numeric(snap[[m$col]][i]))
    if (is.na(val)) {
      warning("Printed cell is not a number and emits no data row: ", species, " / ",
              m$col, " = '", snap[[m$col]][i], "' (kept verbatim in the snapshot).")
      next
    }
    add(species, harm, specimen, sex, m$var, val, m$unit, "individual", src$role, note)
  }
}

final.dataframe <- do.call(rbind, rows)
row.names(final.dataframe) <- NULL

## ---- 2. table checks (HOWTO 7a; in-memory only) ------------------------------
## Vermal + hemispheric (this table) vs the total cerebellar volume of the
## same specimen in Table 1, for the five author-measured specimens that
## appear in both tables, matched by species + brain mass.
chk <- list()
t1_csv <- file.path(paper_dir, "Maseko_etal_2012_TABLE1_snapshot.csv")
if (file.exists(t1_csv)) {
  t1 <- utils::read.csv(t1_csv, colClasses = "character", check.names = FALSE)
  names(t1)[1] <- sub("^\ufeff", "", names(t1)[1])
  for (i in seq_len(nrow(snap))) {
    if (!nzchar(snap[["Brain mass (g)"]][i]) || snap$Source[i] != "1") next
    j <- which(t1$Species == snap$Species[i] |
                 startsWith(t1$Species, paste0(snap$Species[i], " (")))
    j <- j[which(as.numeric(t1[["Brain mass (g)"]][j]) == as.numeric(snap[["Brain mass (g)"]][i]))]
    if (length(j) != 1L) next
    total <- as.numeric(t1[["Cerebellar volume (mL)"]][j])
    parts <- as.numeric(snap[["Vermal vol (mL)"]][i]) + as.numeric(snap[["Hemispheric vol (mL)"]][i])
    chk[[length(chk) + 1L]] <- data.frame(
      check_id = paste0("vermal_plus_hemispheric_", t1$Species[j]),
      basis = "vermal + hemispheric volume (Table 2) vs total cerebellar volume of the same specimen (Table 1)",
      observed = round(parts, 2), printed = total,
      difference = round(parts - total, 2), tolerance = 0.0151,
      status = if (abs(parts - total) <= 0.0151) "pass" else "mismatch",
      note = "cross-table check within the paper; both values kept as printed",
      stringsAsFactors = FALSE)
  }
}
table_checks <- if (length(chk)) do.call(rbind, chk) else NULL
if (!is.null(table_checks))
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
