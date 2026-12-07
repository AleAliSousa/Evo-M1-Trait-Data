# Heiss_etal_1984_TABLE1.R ---------------------------------------------------
#
# Heiss, Pawlik, Herholz, Wagner, Goldner & Wienhard (1984), Journal of
# Cerebral Blood Flow and Metabolism 4: 212-223. TABLE 1 "Regional rate
# constants of Sokoloff model in normal human subjects", pp. 216-217.
#
# Reads the frozen snapshot (Heiss_etal_1984_TABLE1_snapshot.csv, written by
# Heiss_etal_1984_TABLE1_snapshot.R) and does all the cleaning:
#   - one analysis row per printed cell: 22 regions x 3 rate constants
#     (k1, k2, k3) x the printed statistics (per-side Mean +/- SD, Mean of
#     both sides, 95% CL of mean, Av. CV, Av. difference between sides);
#   - splits each "mean +/- SD" cell into its printed lexemes and parses them;
#   - the rate constants are already in the project unit (min-1); no
#     conversion. The Av. CV and Av. difference columns are percentages.
# No table value is typed in this script.

.sp <- local({
  me <- "Heiss_etal_1984_TABLE1.R"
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
stopifnot(identical(dim(snap), c(49L, 17L)), snap[1, 1] == "TABLE 1",
          snap[3, 3] == "k1", snap[3, 8] == "k2", snap[3, 13] == "k3",
          snap[4, 1] == "Region\n(n)", snap[4, 2] == "Side")

hdr <- gsub("\n", " ", snap[4, ], fixed = TRUE)
data_rows <- 5:47
first_rows <- data_rows[nzchar(snap[data_rows, 1])]
stopifnot(length(first_rows) == 22L)

## region blocks: each first row starts a block of 2 rows (R, L) or 1 (Vermis, M)
blocks <- lapply(seq_along(first_rows), function(i) {
  r0 <- first_rows[i]
  r1 <- if (i < length(first_rows)) first_rows[i + 1] - 1L else max(data_rows)
  list(rows = r0:r1, label = snap[r0, 1])
})

constants <- list(
  k1 = list(cols = 3:7),
  k2 = list(cols = 8:12),
  k3 = list(cols = 13:17)
)
stat_names <- c("side_mean", "mean_both_sides", "cl95_of_mean", "av_cv",
                "av_difference_between_sides")
stat_units <- c("min-1", "min-1", "min-1", "%", "%")

out <- do.call(rbind, lapply(seq_along(blocks), function(bi) {
  blk <- blocks[[bi]]
  label <- gsub("\n", " ", blk$label, fixed = TRUE)
  structure <- trimws(sub("\\s*\\(\\d+\\)\\s*$", "", label))
  n_reg <- as.integer(sub("^.*\\((\\d+)\\)\\s*$", "\\1", label))
  do.call(rbind, lapply(names(constants), function(k) {
    cc <- constants[[k]]$cols
    rows_out <- list()
    ## per-side means, in printed row order
    for (r in blk$rows) {
      cell <- snap[r, cc[1]]
      rows_out[[length(rows_out) + 1L]] <- data.frame(
        printed_row = r, structure_order = bi, structure_as_published = structure,
        n_regions_evaluated = n_reg, side = snap[r, 2], constant = k,
        statistic = "side_mean", column_as_published = hdr[cc[1]],
        cell_as_printed = cell, mean_printed = mean_lexeme(cell),
        dispersion_printed = disp_lexeme(cell), dispersion_type = "SD",
        value_numeric = num_of(mean_lexeme(cell)),
        dispersion_numeric = num_of(disp_lexeme(cell)),
        cl_low_numeric = NA_real_, cl_high_numeric = NA_real_,
        unit_as_printed = "min-1", stringsAsFactors = FALSE)
    }
    ## region-level statistics, printed on the block's first row
    ## (the Vermis prints no Av. difference: a blank cell makes no row)
    r0 <- blk$rows[1]
    for (j in 2:5) {
      cell <- snap[r0, cc[j]]
      if (!nzchar(cell)) next
      is_pair <- stat_names[j] == "av_difference_between_sides"
      is_cl <- stat_names[j] == "cl95_of_mean"
      lo <- hi <- NA_real_
      if (is_cl && grepl("-", cell, fixed = TRUE)) {
        parts <- strsplit(cell, "-", fixed = TRUE)[[1]]
        if (length(parts) == 2L) { lo <- num_of(parts[1]); hi <- num_of(parts[2]) }
      }
      rows_out[[length(rows_out) + 1L]] <- data.frame(
        printed_row = r0, structure_order = bi, structure_as_published = structure,
        n_regions_evaluated = n_reg, side = NA_character_, constant = k,
        statistic = stat_names[j], column_as_published = hdr[cc[j]],
        cell_as_printed = cell,
        mean_printed = if (is_pair) mean_lexeme(cell) else if (is_cl) NA_character_ else cell,
        dispersion_printed = if (is_pair) disp_lexeme(cell) else NA_character_,
        dispersion_type = if (is_pair) "SD" else NA_character_,
        value_numeric = if (is_cl) NA_real_ else num_of(if (is_pair) mean_lexeme(cell) else cell),
        dispersion_numeric = if (is_pair) num_of(disp_lexeme(cell)) else NA_real_,
        cl_low_numeric = lo, cl_high_numeric = hi,
        unit_as_printed = stat_units[j], stringsAsFactors = FALSE)
    }
    do.call(rbind, rows_out)
  }))
}))
## CL cells: the printed range itself is the value; keep its bounds in
## value/dispersion-free numeric columns and the lexeme in cell_as_printed.
## For mean_both_sides and av_cv the value sits in value_numeric already.
out$species_as_published <- "normal human subjects"
out$note <- NA_character_
out$note[out$structure_as_published == "Cerebellar cortex" & out$constant == "k2" &
         out$statistic == "side_mean" & out$side == "L"] <-
  "SD printed as 0.1277, ten times the R side's 0.01375; presumably a misprint for 0.01277. Kept as printed."
out$note[out$structure_as_published == "Occipital white matter" & out$constant == "k3" &
         out$statistic == "cl95_of_mean"] <-
  "95% CL printed with a plus-minus sign (0.0381 \u00b1 0.0490) where every other CL cell prints a range dash; bounds not parsed. Kept as printed."
out$note[out$structure_as_published == "Primary visual cortex" & out$constant == "k3" &
         out$statistic == "mean_both_sides"] <-
  "Printed both-sides mean (0.0647) differs from the mean of the two printed side means (0.0684, 0.0613 -> 0.06485) by 0.00015: the both-sides value was pooled over the underlying regions, not averaged from the rounded side means. Kept as printed; see the table checks in the README."
## 21 bilateral regions x (2 side means + 4 region statistics) + Vermis x
## (1 side mean + 3 region statistics; no Av. difference is printed), for
## each of the 3 constants = 390.
stopifnot(nrow(out) == 3L * (21L * 6L + 4L),
          !anyNA(out$value_numeric[out$statistic %in% c("side_mean", "mean_both_sides", "av_cv",
                                                       "av_difference_between_sides")]))
final.dataframe <- out
rownames(final.dataframe) <- NULL

## ---- table checks (HOWTO section 7a) ------------------------------------------
## The table prints, for every region and constant, the two side means and
## their mean ("Mean of both sides"). That relation is recomputed from the
## printed side means and compared with the printed both-sides value, in
## whole units of the last printed decimal (values carry 4 decimals, so the
## tolerance is half a unit of the fourth decimal). The Vermis is midline:
## its both-sides value must equal its single M value.

chk <- function(id, basis, observed, printed, tol, note = NA_character_) {
  ok <- !is.na(observed) & !is.na(printed)
  data.frame(check_id = id, basis = basis, observed = observed, printed = printed,
             difference = observed - printed, tolerance = tol,
             status = ifelse(!ok, "not_evaluable", ifelse(abs(observed - printed) <= tol + 1e-9, "pass", "mismatch")),
             note = note, stringsAsFactors = FALSE)
}

fd <- final.dataframe
getv <- function(structure, k, stat, side = NA_character_) {
  sel <- fd$structure_as_published == structure & fd$constant == k & fd$statistic == stat
  if (!is.na(side)) sel <- sel & fd$side == side else sel <- sel & is.na(fd$side)
  fd$value_numeric[sel]
}
structures <- unique(fd$structure_as_published)
table_checks <- do.call(rbind, lapply(structures, function(st) {
  do.call(rbind, lapply(c("k1", "k2", "k3"), function(k) {
    both <- getv(st, k, "mean_both_sides")
    if (st == "Vermis") {
      obs <- getv(st, k, "side_mean", "M")
      basis <- sprintf("%s %s: Mean of both sides vs the single midline (M) value", st, k)
    } else {
      obs <- mean(c(getv(st, k, "side_mean", "R"), getv(st, k, "side_mean", "L")))
      basis <- sprintf("%s %s: Mean of both sides vs mean of the printed R and L side means", st, k)
    }
    chk(paste0("mean_both_sides_", gsub("[^A-Za-z0-9]+", "_", st), "_", k), basis, obs, both, 5e-5)
  }))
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
## Item encoded is looked up in __ReadMe.xlsx by Item name. While the item is not
## yet registered, the code is derived exactly as the registry formula would
## build it (DOI with "/" percent-encoded, "_", item locus) and the README says
## the item awaits registration; the registry stays the authority.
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
