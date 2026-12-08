## AvelinodeSouza_etal_2024_TABLE1.R -- item reader for Table 1 of
## Avelino-de-Souza et al. 2024 (Guiana dolphin MRI volumetry).
## Reads ONLY the frozen snapshot (written by
## AvelinodeSouza_etal_2024_TABLE1_snapshot.R); holds no table values.
## Writes the analysis CSV in this folder and the public TSV named by the
## registry's Item encoded. Long format: one row per measure of the single
## specimen, following the AvelinodeSouza_etal_2026 item pattern.
## data_role = primary throughout (the paper's own MRI measurements of
## its specimen). Rows are taken from the snapshot IN PRINTED ORDER via a
## cursor, because the printed sub-row labels ("Fraction of total brain
## volume", "Left-side volume", "Right-side volume") repeat across groups.
##
## Table checks (build HOWTO 7a): the table's own "Fraction of total brain
## volume" rows and the Left + Right = total relations are recomputed from
## the table's cells, plus the Mass row against the table footnote's
## conversion (total volume x 1.036 g/cm3, Stephan et al. 1981), and left
## in the in-memory `table_checks` frame (reported via message/warning;
## never written to a file). Values are never changed to make a check
## pass. Result on the printed table: 12 pass, 2 mismatch, kept as
## printed and explained in the item README:
##   * Superior colliculi: Left + Right = 0.539 cm3 vs the printed total
##     0.512 cm3.
##   * Inferior colliculi: Left + Right = 2.563 cm3 vs the printed total
##     2.68 cm3 (the table prints the singular label "Inferior colliculus
##     volume"; the running text repeats both the total and the sides).
## One further text-vs-table difference sits outside the table's own
## cells and is documented in the README / TEXT item: the brainstem
## volume (text 25.01 vs table 25.02 cm3).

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
stopifnot(identical(names(snap), c("ROI", "Measurements", "Result")))

## first numeric token of a printed Result string ("682.78 g*" -> 682.78)
num <- function(x) {
  toks <- regmatches(x, gregexpr("[0-9.]+", x))[[1L]]
  as.numeric(toks[1L])
}
meas <- snap[["Measurements"]]
res  <- snap[["Result"]]
roi  <- snap[["ROI"]]

## sequential cursor over the printed rows: take() returns the numeric
## Result of the NEXT row (after the cursor) whose Measurements label is
## `label`, and advances the cursor past it. take_roi() additionally
## requires the row to open the named ROI group.
cursor <- 0L
take <- function(label) {
  w <- which(seq_along(meas) > cursor & meas == label)
  stopifnot(length(w) >= 1L)
  cursor <<- w[1L]
  num(res[cursor])
}
take_roi <- function(roi_label, label) {
  w <- which(seq_along(meas) > cursor & meas == label & roi == roi_label)
  stopifnot(length(w) >= 1L)
  cursor <<- w[1L]
  num(res[cursor])
}

specimen_label <- "adult female (single specimen)"
species_printed <- "Sotalia guianensis"
species_harmonised <- "Sotalia guianensis"

rows <- list()
add <- function(variable, value, unit, scope, note = "") {
  rows[[length(rows) + 1L]] <<- data.frame(
    species_as_printed = species_printed,
    species_harmonised = species_harmonised,
    specimen = specimen_label, sex = "female", variable = variable,
    value = value, unit = unit, scope = scope,
    data_role = "primary", note = note,
    stringsAsFactors = FALSE)
}

## ---- 2. whole brain ---------------------------------------------------------
h   <- take_roi("Whole brain and external anatomy", "Maximal height")
w   <- take("Maximal width")
len <- take("Antero-posterior length")
bv  <- take("Total volume")
bm  <- take("Mass")
add("WholeBrain_Height.cm", h,   "cm",  "whole brain", "printed as 'Maximal height'")
add("WholeBrain_Width.cm",  w,   "cm",  "whole brain", "printed as 'Maximal width'")
add("WholeBrain_Length.cm", len, "cm",  "whole brain", "printed as 'Antero-posterior length'")
add("WholeBrain_Vol.cm3",   bv,  "cm3", "whole brain",
    "MRI total volume; the running text prints 659.052 cm3 at higher precision (Results, Whole brain, journal p. 1893); table value is this item's record")
add("WholeBrain_Mass.g",    bm,  "g",   "whole brain",
    "DERIVED by the paper from the MRI total volume x 1.036 g/cm3 (table footnote, Stephan et al. 1981); not a weighed mass -- the fresh brain mass including meninges (716.4 g) is in the TEXT item")

## ---- 3. telencephalon: gray / white matter totals ---------------------------
gm <- take_roi("Telencephalon", "Gray matter (GM) volume")
wm <- take("White matter (WM) volume")
add("CorticalGrayMatter_Vol.cm3", gm, "cm3", "both hemispheres",
    "cortical gray matter; the text's hemisphere split (right 160.13, left 158.33 cm3) is in the TEXT item, whose sides sum to 318.46, not to this printed total (see the TEXT item's checks)")
add("CerebralWhiteMatter_Vol.cm3", wm, "cm3", "both hemispheres",
    "cerebral white matter; the text's hemisphere split (right 106.76, left 92.18 cm3) is in the TEXT item")

## ---- 4. structures with fraction + Left/Right sub-rows ----------------------
## (the four printed rows of each structure are taken in printed order)

hip <- take("Hippocampus volume"); hip_p <- take("Fraction of total brain volume")
hip_l <- take("Left-side volume"); hip_r <- take("Right-side volume")
add("Hippocampus_Vol.cm3",       hip,   "cm3", "both sides")
add("Hippocampus_p.BrainVol",    hip_p, "%",   "both sides", "printed 'Fraction of total brain volume' sub-row of the table")
add("HippocampusLeft_Vol.cm3",   hip_l, "cm3", "left side")
add("HippocampusRight_Vol.cm3",  hip_r, "cm3", "right side")

amy <- take("Amygdala volume"); amy_p <- take("Fraction of total brain volume")
amy_l <- take("Left-side volume"); amy_r <- take("Right-side volume")
add("Amygdala_Vol.cm3",          amy,   "cm3", "both sides")
add("Amygdala_p.BrainVol",       amy_p, "%",   "both sides", "printed 'Fraction of total brain volume' sub-row of the table")
add("AmygdalaLeft_Vol.cm3",      amy_l, "cm3", "left side")
add("AmygdalaRight_Vol.cm3",     amy_r, "cm3", "right side")

tha <- take_roi("Diencephalon", "Thalamus volume"); tha_p <- take("Fraction of total brain volume")
tha_l <- take("Left-side volume"); tha_r <- take("Right-side volume")
add("Thalamus_Vol.cm3",          tha,   "cm3", "both sides")
add("Thalamus_p.BrainVol",       tha_p, "%",   "both sides", "printed 'Fraction of total brain volume' sub-row of the table")
add("ThalamusLeft_Vol.cm3",      tha_l, "cm3", "left side")
add("ThalamusRight_Vol.cm3",     tha_r, "cm3", "right side")

## ---- 5. cerebellum, corpus callosum, ventricular system ---------------------
cer <- take_roi("Cerebellum", "Volume"); cer_p <- take("Fraction of total brain volume")
add("Cerebellum_Vol.cm3",        cer,   "cm3", "both sides")
add("Cerebellum_p.BrainVol",     cer_p, "%",   "both sides", "printed 'Fraction of total brain volume' sub-row of the table")

cca <- take_roi("Corpus callosum", "Cross-sectional area")
add("CorpusCallosum_MidsagittalArea.cm2", cca, "cm2", "midsagittal section",
    "printed as 'Cross-sectional area'; most-midsagittal section, average of three manual measurements (Methods; Fig. 2b)")

ven <- take_roi("Ventricular system", "Volume"); ven_p <- take("Fraction of total brain volume")
add("Ventricles_Vol.cm3",        ven,   "cm3", "whole ventricular system",
    "lateral, third and fourth ventricles plus the cerebral aqueduct (Results, Ventricular system)")
add("Ventricles_p.BrainVol",     ven_p, "%",   "whole ventricular system", "printed 'Fraction of total brain volume' sub-row of the table")

## ---- 6. brainstem and the colliculi ------------------------------------------
bst <- take_roi("Brainstem", "Volume"); bst_p <- take("Fraction of total brain volume")
add("Brainstem_Vol.cm3",         bst,   "cm3", "whole brainstem",
    "mesencephalon, pons and medulla oblongata; the running text (Results, Brainstem, journal p. 1901) prints 25.01 cm3 against the table's 25.02 -- table value kept; the text passage is frozen as a conflict record in the TEXT item")
add("Brainstem_p.BrainVol",      bst_p, "%",   "whole brainstem", "printed 'Fraction of total brain volume' sub-row of the table")

sc <- take("Superior colliculi volume"); sc_p <- take("Fraction of total brain volume")
sc_l <- take("Left-side volume"); sc_r <- take("Right-side volume")
add("SuperiorColliculi_Vol.cm3", sc,    "cm3", "paired (both sides)",
    "filed in the table's Brainstem group; Left + Right (0.539 cm3) does not equal the printed total (0.512 cm3) -- kept as printed, see table checks")
add("SuperiorColliculi_p.BrainVol", sc_p, "%", "paired (both sides)", "printed 'Fraction of total brain volume' sub-row of the table")
add("SuperiorColliculiLeft_Vol.cm3",  sc_l, "cm3", "left side")
add("SuperiorColliculiRight_Vol.cm3", sc_r, "cm3", "right side")

ic <- take("Inferior colliculus volume"); ic_p <- take("Fraction of total brain volume")
ic_l <- take("Left-side volume"); ic_r <- take("Right-side volume")
add("InferiorColliculi_Vol.cm3", ic,    "cm3", "paired (both sides)",
    "printed with the singular label 'Inferior colliculus volume'; Left + Right (2.563 cm3) does not equal the printed total (2.68 cm3) -- kept as printed, see table checks")
add("InferiorColliculi_p.BrainVol", ic_p, "%", "paired (both sides)",
    "printed 'Fraction of total brain volume' sub-row of the table; recomputation from the table's own volumes gives 0.41% against the printed 0.40% (within the rounding tolerance, see table checks)")
add("InferiorColliculiLeft_Vol.cm3",  ic_l, "cm3", "left side")
add("InferiorColliculiRight_Vol.cm3", ic_r, "cm3", "right side")

stopifnot(cursor == nrow(snap))   # every printed row consumed exactly once

final.dataframe <- do.call(rbind, rows)
final.dataframe <- final.dataframe[order(final.dataframe$variable), ]
row.names(final.dataframe) <- NULL

## ---- 7. table checks (HOWTO 7a; in-memory only) ------------------------------
chk <- list()
add_check <- function(id, basis, observed, printed, tol, note = "") {
  chk[[length(chk) + 1L]] <<- data.frame(
    check_id = id, basis = basis, observed = observed, printed = printed,
    difference = observed - printed, tolerance = tol,
    status = if (abs(observed - printed) <= tol) "pass" else "mismatch",
    note = note, stringsAsFactors = FALSE)
}
frac_block <- function(var, tot, frac) {
  add_check(paste0(var, "_fraction"), paste0(var, " volume / total brain volume x 100"),
            round(100 * tot / bv, 3), frac, 0.011,
            "recomputed from the table's own volumes")
}
lr_block <- function(var, tot, l, r) {
  add_check(paste0(var, "_LplusR"), paste0("Left + Right = total (", var, ")"),
            l + r, tot, 0.011, "recomputed from the table's own Left/Right sub-rows")
}
frac_block("Hippocampus", hip, hip_p);        lr_block("Hippocampus", hip, hip_l, hip_r)
frac_block("Amygdala", amy, amy_p);           lr_block("Amygdala", amy, amy_l, amy_r)
frac_block("Thalamus", tha, tha_p);           lr_block("Thalamus", tha, tha_l, tha_r)
frac_block("Cerebellum", cer, cer_p)
frac_block("Ventricles", ven, ven_p)
frac_block("Brainstem", bst, bst_p)
frac_block("SuperiorColliculi", sc, sc_p);    lr_block("SuperiorColliculi", sc, sc_l, sc_r)
frac_block("InferiorColliculi", ic, ic_p);    lr_block("InferiorColliculi", ic, ic_l, ic_r)
add_check("WholeBrain_Mass_conversion", "total volume x 1.036 g/cm3 (table footnote)",
          round(bv * 1.036, 2), bm, 0.011,
          "the Mass row is the paper's volume-derived mass, not a weighed mass")
table_checks <- do.call(rbind, chk)
for (i in which(table_checks$status != "pass"))
  warning("Table check ", table_checks$check_id[i], ": recomputed ",
          table_checks$observed[i], " vs printed ", table_checks$printed[i],
          " -- kept as printed.")
message("Table checks: ", sum(table_checks$status == "pass"), " pass, ",
        sum(table_checks$status != "pass"), " mismatch of ", nrow(table_checks), ".")

## ---- 8. write the analysis CSV and the public TSV ----------------------------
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
