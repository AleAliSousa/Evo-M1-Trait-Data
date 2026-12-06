## Elston_Manger_2014_ResultsText_internal_check.R -- the paper checked against itself (build HOWTO sec. 7b)
##
## Compares the values that the Methods (p.2) and Results (pp.2-4) state for the three rodents of this study (the item's
## constructed snapshot, Elston_Manger_2014_ResultsText_snapshot.csv) with the same quantities printed in Table 1 (rows
## "Striped mouse", "Highveld gerbil", "Cane rat"; its frozen snapshot Elston_Manger_2014_Table1_snapshot.csv): cells
## included in the analyses per species (Methods), area of V1, basal dendritic tree area and the n printed with it, peak
## branching complexity, peak spine density, total number of spines, and the n printed with the cell-body areas.
## Every value comes from a snapshot, except the two Discussion constants of section 4, which are typed in the code
## (decision, 2026-12-05; verified against the paper PDF the same day; they are not records of the ResultsText
## snapshot): the greater cane rat's basal dendritic tree area, "122.85 x 10^3 um^2" (Discussion, "Developmental
## influences on the mature pyramidal cell phenotype", p.5), against Table 1's 124.4, and the "743" of "120 x 743"
## (Discussion, p.7, repeated p.8) -- the average total number of spines of an adult macaque cell -- against
## Table 1's 734 for Macaque monkey.
## The basal dendritic tree area is compared as printed: thousands of um^2 in both (text "x 10^3 mm2", read as um^2;
## Table 1 heading "(um2)"; see the item READMEs).
## Tolerance: half a unit of the last printed digit of each value compared (whole units, so floating point cannot blur
## a result); counts of cells must agree exactly.
## Only reads; never writes a snapshot, CSV or TSV; never changes a value. Writes
## internal_checks/Elston_Manger_2014_ResultsText_internal_check.csv (one row per check).
##
## Outputs of 2026-12-05 were written by a Python mirror of this script (R run 2026-12-05: outputs byte-identical).
## Extended the same day with the two typed-constant checks of section 4 (decision (i)); re-run in R 2026-12-05:
## the 24 pre-existing rows are unchanged.

.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and Source (save first).", call. = FALSE)
})
check_dir <- dirname(.sp)
folder    <- dirname(check_dir)                                          # the paper folder
item_name <- sub("_internal_check$", "", tools::file_path_sans_ext(basename(.sp)))
paper     <- sub("_[^_]+$", "", item_name)                               # prefix shared by the paper's items
read_snapshot <- function(file) utils::read.csv(file.path(folder, file), header = FALSE,
  colClasses = "character", na.strings = character(), check.names = FALSE, fileEncoding = "UTF-8")

## ---- 1. Methods/Results text (the item's constructed snapshot; parse copied from its reader) ----
snapshot <- read_snapshot(paste0(item_name, "_snapshot.csv"))
recs <- stats::setNames(snapshot[-1, , drop = FALSE], unlist(snapshot[1, ]))
rownames(recs) <- NULL
if (!identical(names(recs)[1:3], c("record_id", "source_section", "source_page"))) stop("Snapshot header differs.", call. = FALSE)
if (any(recs$scale_as_printed[recs$measure == "basal_dendritic_tree_area"] != "\u00d7 10\u00b3"))
  stop("Text tree areas expected with 'x 10^3'.", call. = FALSE)

## ---- 2. Table 1: each cell split into its value and footnote letter (copied from its reader) ----
t1_snapshot <- read_snapshot(paste0(paper, "_Table1_snapshot.csv"))
SUPKEY <- c("\u1d43" = "a", "\u1d47" = "b", "\u1d9c" = "c", "\u1d48" = "d", "\u1d49" = "e",
            "\u1da0" = "f", "\u1d4d" = "g", "\u02b0" = "h", "\u2071" = "i", "\u02b2" = "j")
split_cell <- function(x) {
  num <- sub("^([0-9]+(\\.[0-9]+)?).*$", "\\1", x)
  if (!grepl("^[0-9]+(\\.[0-9]+)?$", num)) stop("Unparsed printed cell: ", x, call. = FALSE)
  mark <- substring(x, nchar(num) + 1L)
  ch <- if (nzchar(mark)) strsplit(mark, "")[[1]] else character()
  if (!all(ch %in% names(SUPKEY))) stop("Unknown footnote marker in: ", x, call. = FALSE)
  c(value = num, key = if (length(ch)) paste(SUPKEY[ch], collapse = "") else NA_character_)
}
labels <- c("Striped mouse", "Highveld gerbil", "Cane rat", "Cutia", "Tree shrew", "Galago", "Marmoset",
            "Owl monkey", "Macaque monkey", "Vervet monkey", "Chacma baboon")
data <- t1_snapshot[3:13, , drop = FALSE]
if (t1_snapshot[2, 1] != "Species" || !identical(data[[1]], labels)) stop("Snapshot layout differs from Table 1.", call. = FALSE)
if (!identical(unname(unlist(t1_snapshot[2, 3:8])), c("Area of V1 (mm\u00b2)", "Number of cells included in analyses",
    "Basal dendritic tree area (\u00b5m\u00b2)", "Peak branching complexity", "Peak spine density", "Total number of spines")))
  stop("Table 1 headings differ.", call. = FALSE)
cells <- lapply(2:8, function(j) t(vapply(data[[j]], split_cell, character(2))))
val <- function(j) unname(cells[[j]][, "value"])

## Text names of the three rodents -> Table 1 rows (used for these checks only): the text's "gerbil" / "bushveld gerbil"
## is Table 1's "Highveld gerbil" (Tatera branstii in the Methods; see the item READMEs).
TO_TABLE1 <- c("cane rat" = "Cane rat", "greater cane rat" = "Cane rat", "gerbil" = "Highveld gerbil",
               "bushveld gerbil" = "Highveld gerbil", "striped mouse" = "Striped mouse", "four-striped mouse" = "Striped mouse")
## Text measure -> Table 1 value column (1-7 = brain mass ... total spines), check_id stem and wording
COLUMN <- c(neurons_included = 3, v1_area = 2, basal_dendritic_tree_area = 4, peak_branching_complexity = 5,
            peak_spine_density = 6, total_spines_basal_tree = 7)
STEM <- c(neurons_included = "cells_included", v1_area = "v1_area", basal_dendritic_tree_area = "tree_area",
          peak_branching_complexity = "peak_branching", peak_spine_density = "peak_spine_density",
          total_spines_basal_tree = "total_spines")
WHAT <- c(neurons_included = "cells included", v1_area = "area of V1 (mm2)",
          basal_dendritic_tree_area = "basal dendritic tree area (x 10^3)",
          peak_branching_complexity = "peak branching complexity", peak_spine_density = "peak spine density",
          total_spines_basal_tree = "total number of spines")
## Measures printed with the n of cells they are based on (compared with Table 1's number of cells)
N_STEM <- c(basal_dendritic_tree_area = "tree_area_n", soma_area = "soma_area_n")
N_WITH <- c(basal_dendritic_tree_area = "basal dendritic tree area", soma_area = "cell-body area")

## ---- 3. Checks ----
dec <- function(x) ifelse(grepl(".", x, fixed = TRUE), nchar(sub("^[^.]*\\.", "", x)), 0)
tc <- list()
add_check <- function(check_id, basis, observed, printed, difference, tolerance, note = "") {
  status <- if (is.na(difference)) "not_evaluable" else if (abs(difference) <= tolerance + 1e-12) "pass" else "mismatch"
  tc[[length(tc) + 1L]] <<- data.frame(check_id = check_id, basis = basis, observed = observed, printed = printed,
    difference = difference, tolerance = tolerance, status = status, note = note, stringsAsFactors = FALSE)
}
## Table 1 value (observed) vs text value (printed), both in whole units of their finer last digit (build HOWTO sec. 7a)
compare <- function(check_id, basis, table_value, text_value, exact, note) {
  d <- max(dec(table_value), dec(text_value))
  o <- round(as.numeric(table_value) * 10^d); p <- round(as.numeric(text_value) * 10^d)
  tol <- if (exact) 0 else 0.5 * 10^(d - dec(table_value)) + 0.5 * 10^(d - dec(text_value))
  add_check(check_id, basis, o / 10^d, p / 10^d, (o - p) / 10^d, tol / 10^d, note)
}
for (k in seq_len(nrow(recs))) {
  r <- recs[k, , drop = FALSE]
  if (!(r$species_as_printed %in% names(TO_TABLE1))) next
  label <- TO_TABLE1[[r$species_as_printed]]; row <- match(label, labels)
  slug  <- tolower(gsub(" ", "_", label))
  where <- paste0(r$record_id, " (", r$source_section, ", p.", r$source_page, "), ", r$species_as_printed, ": ")
  if (r$measure %in% names(COLUMN)) {
    tv <- val(COLUMN[[r$measure]])[row]; exact <- r$measure == "neurons_included"
    compare(paste0(STEM[[r$measure]], "_", slug),
            paste0(where, WHAT[[r$measure]], " ", r$value_as_printed, " vs Table 1, ", label, ": ", tv),
            tv, r$value_as_printed, exact,
            if (exact) "counts; no rounding allowed" else if (r$measure == "basal_dendritic_tree_area")
              "half a unit of each value's last printed digit; both in thousands of um^2 (text 'x 10^3 mm2', Table 1 heading '(um2)')" else
              "half a unit of each value's last printed digit")
  }
  if (r$measure %in% names(N_WITH) && nzchar(r$n_as_printed)) {
    tv <- val(3)[row]
    compare(paste0(N_STEM[[r$measure]], "_", slug),
            paste0(where, "n = ", r$n_as_printed, " printed with the ", N_WITH[[r$measure]], " vs Table 1, ", label,
                   ": number of cells included in analyses ", tv),
            tv, r$n_as_printed, TRUE, "counts; no rounding allowed")
  }
}

## ---- 4. Typed constants: two Discussion values (not records of the snapshot) ----
## Wording and numbers verified against the paper PDF on 2026-12-05 (decision (i): typed-constant checks).
## (a) Discussion ("Developmental influences on the mature pyramidal cell phenotype"), p.5: "The basal dendritic
##     trees of layer III pyramidal cells in the adult greater cane rat are more than twice the size
##     (122.85 x 10^3 um^2) and approximately twice as spinous (7903 spines) as the largest, most spiny cells
##     observed in the macaque during development". Table 1 prints 124.4 for the cane rat, and the Results text
##     (T12) prints 123.15: text, Discussion and Table 1 all differ. Kept as printed on both sides.
row <- match("Cane rat", labels); tv <- val(COLUMN[["basal_dendritic_tree_area"]])[row]
compare("typed_discussion_tree_area_cane_rat",
        paste0("typed constant (Discussion, p.5), greater cane rat: basal dendritic tree area (x 10^3) 122.85 vs Table 1, Cane rat: ", tv),
        tv, "122.85", FALSE,
        "half a unit of each value's last printed digit; both in thousands of um^2; typed from the Discussion text, not a snapshot record; the Results value (T12) is 123.15, so text, Discussion and Table 1 all differ")
## (b) Discussion, p.7 (repeated p.8, before the Conclusions): "One hundred and twenty cells in the adult macaque
##     V1 have, on average, a sum total of more than 88,000 spines (120 x 743), being more than 110 times the
##     number of spines in an individual cell in the adult cane rat". The 743 is the average total number of
##     spines of an adult macaque cell, which Table 1 prints as 734 for Macaque monkey. Kept as printed.
row <- match("Macaque monkey", labels); tv <- val(COLUMN[["total_spines_basal_tree"]])[row]
compare("typed_discussion_total_spines_macaque",
        paste0("typed constant (Discussion, p.7; repeated p.8), macaque monkey: total number of spines 743 (in '120 x 743') vs Table 1, Macaque monkey: ", tv),
        tv, "743", FALSE,
        "half a unit of each value's last printed digit; typed from the Discussion text, not a snapshot record; kept as printed on both sides")

internal_check <- do.call(rbind, tc)
write.csv(internal_check, file.path(check_dir, paste0(item_name, "_internal_check.csv")), row.names = FALSE, na = "",
          fileEncoding = "UTF-8")
if (any(internal_check$status == "mismatch"))
  warning(sum(internal_check$status == "mismatch"), " internal check(s) did not pass -- values kept as printed", call. = FALSE)
message(item_name, " internal check: ", paste(names(table(internal_check$status)), table(internal_check$status),
                                              sep = " = ", collapse = ", "))
