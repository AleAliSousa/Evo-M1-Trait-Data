## AvelinodeSouza_etal_2026_TABLE2.R -- item reader for Table 2 of
## Avelino-de-Souza et al. 2026 (Baird's beaked whale MRI volumetry).
## Reads ONLY the frozen snapshot (written by
## AvelinodeSouza_etal_2026_TABLE2_snapshot.R); holds no table values.
## Writes the analysis CSV in this folder and the public TSV named by the
## registry's Item encoded. Long format: one row per specimen x measure,
## following the Nowak_1999 item pattern. data_role = primary throughout
## (the paper's own MRI measurements of its two specimens).
##
## Table checks (build HOWTO 7a): the table's own "% of the brain" sub-rows
## and the Left + Right = total relations are recomputed from the table's
## cells and left in the in-memory `table_checks` frame (reported by the
## builder; never written to a file). Values are never changed to make a
## check pass. Result on the printed table: 17 pass, 1 mismatch, kept as
## printed and explained in the item README:
##   * BB2 telencephalon "% of the brain": printed 78.69, but the table's
##     own BB2 volumes give 3,926.46 / 4,834.98 = 81.21%. The printed 78.69
##     equals BB2's telencephalon volume divided by BB1's brain volume
##     (3,926.46 / 4,989.86 = 78.69) -- an apparent wrong-denominator slip
##     in the paper, repeated in the running text (p. 4). Kept as printed.
## Two further text-vs-table differences sit outside the table's own cells
## and are documented in the README / TEXT item: the amygdala volumes
## (text 3.27 / 4.31 vs table 4.55 / 4.16) and BB2 inferior colliculi
## (text 8.34 vs table 8.33, whose Left + Right sums to 8.33).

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
stopifnot(identical(names(snap), c("ROI Measurement", "BB1", "BB2")))

num <- function(x) as.numeric(gsub(",", "", x, fixed = TRUE))
labels <- snap[["ROI Measurement"]]
trimmed <- trimws(labels)
get_row <- function(lab) {
  i <- which(trimmed == lab)
  stopifnot(length(i) == 1L)
  c(BB1 = num(snap$BB1[i]), BB2 = num(snap$BB2[i]))
}
## "% of the brain" sub-row belonging to the parent row at position i
pct_of <- function(parent_lab) {
  i <- which(trimmed == parent_lab)
  stopifnot(length(i) == 1L, trimmed[i + 1L] == "% of the brain")
  c(BB1 = num(snap$BB1[i + 1L]), BB2 = num(snap$BB2[i + 1L]))
}
## Left / Right sub-rows belonging to the parent row at position i
side_of <- function(parent_lab, side) {
  i <- which(trimmed == parent_lab)
  j <- i + which(trimmed[(i + 1L):length(trimmed)] == side)[1L]
  c(BB1 = num(snap$BB1[j]), BB2 = num(snap$BB2[j]))
}

specimens <- c("BB1", "BB2")
species_printed <- "Berardius bairdii"
species_harmonised <- "Berardius bairdii"

rows <- list()
add <- function(specimen, variable, value, unit, scope, note = "") {
  rows[[length(rows) + 1L]] <<- data.frame(
    species_as_printed = species_printed,
    species_harmonised = species_harmonised,
    specimen = specimen, sex = "male", variable = variable,
    value = value, unit = unit, scope = scope,
    data_role = "primary", note = note,
    stringsAsFactors = FALSE)
}
emit <- function(variable, vals, unit, scope, note = "") {
  for (s in specimens) add(s, variable, unname(vals[s]), unit, scope, note)
}

## ---- 2. whole-brain measures ------------------------------------------------
emit("WholeBrain_Height.cm",        get_row("Height (cm)"),                  "cm", "whole brain")
emit("WholeBrain_Width.cm",         get_row("Width (cm)"),                   "cm", "whole brain")
emit("WholeBrain_Length.cm",        get_row("Antero-posterior length (cm)"), "cm", "whole brain",
     "printed as 'Antero-posterior length'")
emit("WholeBrain_Mass.g",           get_row("Brain mass (g)"),               "g",  "whole brain",
     "fresh mass including the surrounding meninges (Results, General Aspects)")
emit("WholeBrain_Vol.cm3",          get_row("Brain volume (cm3)"),           "cm3", "whole brain",
     "estimated from MR images")

## ---- 3. structure volumes ----------------------------------------------------
bv <- get_row("Brain volume (cm3)")
structures <- list(
  list(lab = "Telencephalon volume (cm3)",       var = "Telencephalon",  scope = "both sides"),
  list(lab = "Cerebellum volume (cm3)",          var = "Cerebellum",     scope = "both sides"),
  list(lab = "Ventricular volume (cm3)",         var = "Ventricles",     scope = "whole ventricular system"),
  list(lab = "Hippocampus volume (cm3)",         var = "Hippocampus",    scope = "both sides"),
  list(lab = "Amygdala volume (cm3)",            var = "Amygdala",       scope = "both sides"),
  list(lab = "Inferior colliculi volume (cm3)",  var = "InferiorColliculi", scope = "paired (both sides)")
)
for (st in structures) {
  v <- get_row(st$lab)
  emit(paste0(st$var, "_Vol.cm3"), v, "cm3", st$scope)
  p <- pct_of(st$lab)
  emit(paste0(st$var, "_p.BrainVol"), p, "%", st$scope,
       "printed '% of the brain' sub-row of the table")
}
emit("CorpusCallosum_MidsagittalArea.cm2",
     get_row("Corpus callosum midsagittal area (cm2)"), "cm2", "midsagittal section",
     "average of three manual measurements at the most-midsagittal section (Methods)")

## ---- 4. hemispheric (Left / Right) volumes -----------------------------------
for (st in list(list(lab = "Hippocampus volume (cm3)",        var = "Hippocampus"),
                list(lab = "Amygdala volume (cm3)",           var = "Amygdala"),
                list(lab = "Inferior colliculi volume (cm3)", var = "InferiorColliculi"))) {
  emit(paste0(st$var, "Left_Vol.cm3"),  side_of(st$lab, "Left"),  "cm3", "left side")
  emit(paste0(st$var, "Right_Vol.cm3"), side_of(st$lab, "Right"), "cm3", "right side")
}

final.dataframe <- do.call(rbind, rows)
final.dataframe <- final.dataframe[order(final.dataframe$specimen, final.dataframe$variable), ]
row.names(final.dataframe) <- NULL

## ---- 5. table checks (HOWTO 7a; in-memory only) ------------------------------
chk <- list()
add_check <- function(id, basis, observed, printed, tol, note = "") {
  chk[[length(chk) + 1L]] <<- data.frame(
    check_id = id, basis = basis, observed = observed, printed = printed,
    difference = observed - printed, tolerance = tol,
    status = if (abs(observed - printed) <= tol) "pass" else "mismatch",
    note = note, stringsAsFactors = FALSE)
}
for (s in specimens) {
  bvol <- unname(bv[s])
  for (st in structures) {
    v <- unname(get_row(st$lab)[s]); p <- unname(pct_of(st$lab)[s])
    add_check(paste0(s, "_", st$var, "_pct"),
              paste0(st$var, " volume / brain volume x 100 (", s, ")"),
              round(100 * v / bvol, 2), p, 0.011,
              "recomputed from the table's own volumes")
  }
  for (st in list(list(lab = "Hippocampus volume (cm3)",        var = "Hippocampus"),
                  list(lab = "Amygdala volume (cm3)",           var = "Amygdala"),
                  list(lab = "Inferior colliculi volume (cm3)", var = "InferiorColliculi"))) {
    tot <- unname(get_row(st$lab)[s])
    lr <- unname(side_of(st$lab, "Left")[s]) + unname(side_of(st$lab, "Right")[s])
    add_check(paste0(s, "_", st$var, "_LplusR"), paste0("Left + Right = total (", s, ")"),
              lr, tot, 0.011, "recomputed from the table's own Left/Right sub-rows")
  }
}
table_checks <- do.call(rbind, chk)
for (i in which(table_checks$status != "pass"))
  warning("Table check ", table_checks$check_id[i], ": recomputed ",
          table_checks$observed[i], " vs printed ", table_checks$printed[i],
          " -- kept as printed.")

## ---- 6. write the analysis CSV and the public TSV ----------------------------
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
