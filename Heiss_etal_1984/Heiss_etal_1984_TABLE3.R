# Heiss_etal_1984_TABLE3.R ---------------------------------------------------
#
# Heiss, Pawlik, Herholz, Wagner, Goldner & Wienhard (1984), Journal of
# Cerebral Blood Flow and Metabolism 4: 212-223. TABLE 3 "Regional cerebral
# metabolic rates for glucose (CMRglu) in normal human subjects - kinetic
# approach", p. 220.
#
# Reads the frozen snapshot (Heiss_etal_1984_TABLE3_snapshot.csv, written by
# Heiss_etal_1984_TABLE3_snapshot.R) and does all the cleaning:
#   - one analysis row per printed cell: per region, the sampled size
#     (mean +/- SD, cm3), the kinetic CMRglu per side (mean +/- SD) and for
#     both sides, its 95% CL, Av. CV and Av. difference between sides, the
#     autoradiographic CMRglu (mean) and its Av. CV, and the two printed
#     significance columns (kept verbatim; they are p-value statements, not
#     numbers);
#   - CMRglu is already in the project unit (umol/100 g/min); no conversion.
#     The Size column is the SAMPLED region-of-interest size as printed
#     (cm3), not a whole-structure volume - see the README and
#     ANATOMICAL_MATCHING.md; it is carried as printed and given no volume
#     measure code.
# No table value is typed in this script.

.sp <- local({
  me <- "Heiss_etal_1984_TABLE3.R"
  ## 1) Sourced with source references kept (source() / RStudio Source):
  ##    the innermost calling expression that carries a srcfile wins.
  for (k in rev(seq_len(sys.nframe()))) {
    sr <- get0("srcref", envir = sys.frame(k), inherits = FALSE)
    if (!is.null(sr)) {
      sf <- attr(sr, "srcfile")
      if (!is.null(sf) && !is.null(sf$filename) &&
          identical(basename(sf$filename), me))
        return(normalizePath(sf$filename))
    }
  }
  ## 2) Rscript direct run: --file= names this script.
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) {
    f0 <- sub("^--file=", "", a[1])
    if (identical(basename(f0), me)) return(normalizePath(f0))
  }
  ## 3) sys.source() by the dataset builder: its call names the file
  ##    (a literal path or a variable holding one).
  calls <- sys.calls()
  for (k in rev(seq_along(calls))) {
    cl <- calls[[k]]
    if (!is.call(cl) || !identical(deparse(cl[[1L]]), "sys.source")) next
    f <- tryCatch(eval(cl[[2L]], envir = sys.frame(k)), error = function(e) NULL)
    if (is.null(f) || !is.character(f)) f <- cl[[2L]]
    if (is.character(f) && length(f) == 1L && nzchar(f) &&
        identical(basename(f), me))
      return(normalizePath(f))
  }
  ## 4) RStudio: the editor's active document.
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p) && identical(basename(p), me)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and click Source (save first).", call. = FALSE)
})
folder <- dirname(.sp); setwd(folder)
item_name <- sub("\\.R$", "", basename(.sp))
base  <- item_name
paper <- basename(folder)
locus <- sub(paste0("^", paper, "_"), "", item_name)

read_snapshot <- function(file, header = FALSE) {
  x <- utils::read.csv(file, header = header, colClasses = "character", na.strings = character(0),
                check.names = FALSE, encoding = "UTF-8")
  if (header) return(x)
  x <- as.matrix(x); dimnames(x) <- NULL; x
}

mean_lexeme <- function(x) trimws(sub("\\s*±.*$", "", x))
disp_lexeme <- function(x) ifelse(grepl("±", x), trimws(sub("^.*±\\s*", "", x)), NA_character_)
num_of <- function(x) suppressWarnings(as.numeric(gsub("\\s+", "", x)))

snap <- read_snapshot(paste0(base, "_snapshot.csv"))
stopifnot(identical(dim(snap), c(48L, 13L)), snap[1, 1] == "TABLE 3",
          snap[4, 1] == "Region", snap[3, 4] == "Side")

hdr <- gsub("\n", " ", snap[4, ], fixed = TRUE)
hdr[9] <- gsub("\n", " ", snap[3, 9], fixed = TRUE)   # Av. difference header sits in the spanner row
data_rows <- 5:47
first_rows <- data_rows[nzchar(snap[data_rows, 1])]
stopifnot(length(first_rows) == 22L)
blocks <- lapply(seq_along(first_rows), function(i) {
  r0 <- first_rows[i]
  r1 <- if (i < length(first_rows)) first_rows[i + 1] - 1L else max(data_rows)
  list(rows = r0:r1, label = snap[r0, 1])
})

mk <- function(printed_row, bi, structure, n_reg, side, statistic, column, cell,
               unit, disp_type = NA_character_) {
  is_pair <- grepl("±", cell, fixed = TRUE)
  data.frame(printed_row = printed_row, structure_order = bi,
             structure_as_published = structure, n_regions_evaluated = n_reg,
             side = side, statistic = statistic, column_as_published = column,
             cell_as_printed = cell,
             mean_printed = if (is_pair) mean_lexeme(cell) else cell,
             dispersion_printed = if (is_pair) disp_lexeme(cell) else NA_character_,
             dispersion_type = if (is_pair) "SD" else disp_type,
             value_numeric = if (is_pair) num_of(mean_lexeme(cell)) else num_of(cell),
             dispersion_numeric = if (is_pair) num_of(disp_lexeme(cell)) else NA_real_,
             cl_low_numeric = NA_real_, cl_high_numeric = NA_real_,
             unit_as_printed = unit, stringsAsFactors = FALSE)
}

out <- do.call(rbind, lapply(seq_along(blocks), function(bi) {
  blk <- blocks[[bi]]
  structure <- blk$label
  r0 <- blk$rows[1]
  n_reg <- as.integer(snap[r0, 3])
  rows_out <- list()
  add <- function(...) rows_out[[length(rows_out) + 1L]] <<- mk(...)
  add(r0, bi, structure, n_reg, NA_character_, "size_sampled", hdr[2], snap[r0, 2], "cm3")
  for (r in blk$rows)
    add(r, bi, structure, n_reg, snap[r, 4], "kinetic_side_mean", hdr[5], snap[r, 5],
        "µmol/100 g/min")
  add(r0, bi, structure, n_reg, NA_character_, "kinetic_mean_both_sides", hdr[6], snap[r0, 6],
      "µmol/100 g/min")
  ## 95% CL: parse the printed range into bounds
  cl <- mk(r0, bi, structure, n_reg, NA_character_, "kinetic_cl95_of_mean", hdr[7], snap[r0, 7],
           "µmol/100 g/min")
  parts <- strsplit(snap[r0, 7], "-", fixed = TRUE)[[1]]
  if (length(parts) == 2L) { cl$cl_low_numeric <- num_of(parts[1]); cl$cl_high_numeric <- num_of(parts[2]) }
  cl$value_numeric <- NA_real_; cl$mean_printed <- NA_character_
  rows_out[[length(rows_out) + 1L]] <- cl
  add(r0, bi, structure, n_reg, NA_character_, "kinetic_av_cv", hdr[8], snap[r0, 8], "%")
  if (nzchar(snap[r0, 9]))
    add(r0, bi, structure, n_reg, NA_character_, "av_difference_between_sides", hdr[9],
        snap[r0, 9], "%")
  add(r0, bi, structure, n_reg, NA_character_, "autoradiographic_mean", hdr[10], snap[r0, 10],
      "µmol/100 g/min")
  add(r0, bi, structure, n_reg, NA_character_, "autoradiographic_av_cv", hdr[11], snap[r0, 11], "%")
  add(r0, bi, structure, n_reg, NA_character_, "significance_means", hdr[12], snap[r0, 12], "p value")
  add(r0, bi, structure, n_reg, NA_character_, "significance_variances", hdr[13], snap[r0, 13], "p value")
  do.call(rbind, rows_out)
}))
out$CMRglc.umol_100g_min <- ifelse(out$statistic %in% c("kinetic_side_mean", "kinetic_mean_both_sides",
                                                        "autoradiographic_mean"),
                                   out$value_numeric, NA_real_)
out$Size.cm3 <- ifelse(out$statistic == "size_sampled", out$value_numeric, NA_real_)
out$species_as_published <- "normal human subjects"
out$note <- NA_character_
out$note[grepl("<<", out$cell_as_printed, fixed = TRUE)] <-
  "Printed with a doubled less-than glyph (<<0.001, 'much less than') where other cells print a single <. Kept as printed."
## 21 bilateral regions x 11 cells + Vermis x 9 cells (no Av. difference) = 240
stopifnot(nrow(out) == 240L,
          !anyNA(out$value_numeric[out$statistic %in% c("kinetic_side_mean", "kinetic_mean_both_sides",
                                                        "autoradiographic_mean", "size_sampled")]))
final.dataframe <- out
rownames(final.dataframe) <- NULL

## ---- table checks (HOWTO section 7a) ------------------------------------------
## The kinetic Both sides (mean) must equal the mean of the two printed
## Either side means (the Vermis: its single M value), in whole units of the
## last printed decimal (one decimal, tolerance half a unit = 0.05).

chk <- function(id, basis, observed, printed, tol, note = NA_character_) {
  ok <- !is.na(observed) & !is.na(printed)
  data.frame(check_id = id, basis = basis, observed = observed, printed = printed,
             difference = observed - printed, tolerance = tol,
             status = ifelse(!ok, "not_evaluable", ifelse(abs(observed - printed) <= tol + 1e-9, "pass", "mismatch")),
             note = note, stringsAsFactors = FALSE)
}

fd <- final.dataframe
getv <- function(structure, stat, side = NA_character_) {
  sel <- fd$structure_as_published == structure & fd$statistic == stat
  if (!is.na(side)) sel <- sel & fd$side == side else sel <- sel & is.na(fd$side)
  fd$value_numeric[sel]
}
structures <- unique(fd$structure_as_published)
table_checks <- do.call(rbind, lapply(structures, function(st) {
  both <- getv(st, "kinetic_mean_both_sides")
  if (st == "Vermis") {
    obs <- getv(st, "kinetic_side_mean", "M")
    basis <- "Vermis: kinetic Both sides (mean) vs the single midline (M) value"
  } else {
    obs <- mean(c(getv(st, "kinetic_side_mean", "R"), getv(st, "kinetic_side_mean", "L")))
    basis <- sprintf("%s: kinetic Both sides (mean) vs mean of the printed R and L Either side means", st)
  }
  chk(paste0("kinetic_mean_both_sides_", gsub("[^A-Za-z0-9]+", "_", st)), basis, obs, both, 0.05)
}))

tally <- table(factor(table_checks$status, c("pass", "mismatch", "not_evaluable")))
message(item_name, ": table checks  pass=", tally[["pass"]], "  mismatch=", tally[["mismatch"]],
        "  not_evaluable=", tally[["not_evaluable"]])
if (tally[["mismatch"]] > 0L) {
  bad <- table_checks[table_checks$status == "mismatch", ]
  for (i in seq_len(nrow(bad)))
    warning(sprintf("%s: %s observed %.6g vs printed %.6g (diff %.3g, tol %.3g)",
                    bad$check_id[i], bad$basis[i], bad$observed[i], bad$printed[i],
                    bad$difference[i], bad$tolerance[i]), call. = FALSE)
}

## ---- outputs ----------------------------------------------------------------
utils::write.csv(final.dataframe, paste0(base, ".csv"), row.names = FALSE, na = "NA",
          fileEncoding = "UTF-8")
message(item_name, ": ", nrow(final.dataframe), " rows x ", ncol(final.dataframe),
        " cols written to ", base, ".csv")

## ---- public TSV ---------------------------------------------------------------
doi <- "10.1038/jcbfm.1984.30"
root <- folder
while (dirname(root) != root && !file.exists(file.path(root, "__ReadMe.xlsx"))) root <- dirname(root)
item_encoded <- NA_character_
if (file.exists(file.path(root, "__ReadMe.xlsx"))) {
  registry <- readxl::read_excel(file.path(root, "__ReadMe.xlsx"), sheet = "Sheet1",
                                 .name_repair = "minimal")
  item_encoded <- registry[["Item encoded"]][match(item_name, registry[["Item name"]])]
}
if (length(item_encoded) != 1L || is.na(item_encoded) || !nzchar(item_encoded)) {
  item_encoded <- paste0(gsub("/", "%2F", doi, fixed = TRUE), "_", locus)
  message(item_name, ": not (yet) in __ReadMe.xlsx; public TSV named by the derived code ",
          item_encoded, " (awaiting registration)")
}
stopifnot(!grepl("_$", item_encoded))
tsv_dir <- file.path(root, "__Public", "comparative-data")
if (dir.exists(tsv_dir)) {
  utils::write.table(final.dataframe, file.path(tsv_dir, paste0(item_encoded, ".tsv")),
              sep = "\t", row.names = FALSE, quote = TRUE, na = "", fileEncoding = "UTF-8")
  message(item_name, ": public TSV ", item_encoded, ".tsv")
} else warning(item_name, ": __Public/comparative-data not found; public TSV not written.")
