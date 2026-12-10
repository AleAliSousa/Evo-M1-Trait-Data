# =============================================================================
# region_columns.R -- the Region Comparison columns of the table (step 39, item 6)
#
# Sourced by __compiled/build_compiled.R. Defines region_build(), which returns the five columns
#   region, layer, cell_type, measure, n_printed
# for every row of the table (all text; a blank is the empty string). They are filled for the cells of the eight
# datasets that Region Comparison reads and blank elsewhere:
#   Brain-part weights, Brain-structure volumes, Cell counts, Cell type, size & morphology, Cerebral metabolic rate,
#   Cortical areas & surfaces, Cortical layer thickness, Grey-level index.
#
# region, layer, cell_type, measure: one value per label, from the hand-kept key
#   _keys/vocabulary/region_labels.csv  (label, dataset, region, layer, cell_type, measure, source)
# looked up by label and dataset. The key's rows for "Cell type, size & morphology" are derived from
# _keys/vocabulary/cell_morphology/cell_morphology_labels.csv by _keys/sync_region_labels.py (not typed in twice).
# `region` is the label's own structure as the Region Comparison tab takes it from the label (keeps _left, _right and
# layer tokens of volume labels), so that the anatomy crosswalk join (_keys/anatomy_crosswalk.csv, domain|term) can
# keep using it. The build STOPS if a cell of one of the eight datasets has a label the key does not hold for that
# dataset, if a key label is served in another dataset, or if a key row has no region or measure.
#
# n_printed: the sum, over the reports that enter the cell, of the sample sizes those reports print. A cell is the
# served data points (status "served", datapoints.csv.gz) of one species name, label and dataset, the cell the table
# row was made from (a printed subspecies name is the cell's name until the subspecies rule files it under its
# species). A report prints n when at least one of its served points of the cell has a printed n (column `n` of the
# data points); its sample size is the sum of the printed n of its served points. Reports that print no n add
# nothing; where no report of the cell prints one the cell is blank. A cell where only some reports print n is the
# sum of those that do (it understates the cell: the build prints how many such cells there are); a report whose points
# of the cell only partly print n adds the printed ones. Derived cells
# (sums of parts, ratios, fill-only masses: no served point of their own) are blank. Whole numbers are written as
# integers, any other with its decimals.
#
# Option: EVOM1_REGION_COLUMNS=off builds the table without these five columns.
# =============================================================================
REGION_COLS <- c("region", "layer", "cell_type", "measure", "n_printed")
REGION_KEY_FILE <- "_keys/vocabulary/region_labels.csv"
REGION_KEY_HDR <- c("label", "dataset", "region", "layer", "cell_type", "measure", "source")

region_read_key <- function(repo) {
  f <- file.path(repo, REGION_KEY_FILE)
  if (!file.exists(f)) stop("region_columns: ", REGION_KEY_FILE, " does not exist.", call. = FALSE)
  k <- read.csv(f, colClasses = "character", na.strings = character(0), check.names = FALSE,
                stringsAsFactors = FALSE, fileEncoding = "UTF-8")
  if (!identical(names(k), REGION_KEY_HDR))
    stop("region_columns: ", REGION_KEY_FILE, " has columns [", paste(names(k), collapse = ", "), "]; expected [",
         paste(REGION_KEY_HDR, collapse = ", "), "].", call. = FALSE)
  if (anyDuplicated(k$label)) stop("region_columns: label twice in ", REGION_KEY_FILE, ": ", k$label[anyDuplicated(k$label)], call. = FALSE)
  for (cn in c("label", "dataset", "region", "measure"))
    if (any(!nzchar(k[[cn]]))) stop("region_columns: ", REGION_KEY_FILE, ": empty ", cn, " in row of label '", k$label[!nzchar(k[[cn]])][1], "'.", call. = FALSE)
  k
}

region_fmt_n <- function(x) {            # integer where whole, else the fewest digits that read back as the same double
  s <- ifelse(is.na(x), "", sprintf("%.0f", x)); fr <- !is.na(x) & x != round(x)
  if (any(fr)) { s[fr] <- sprintf("%.15g", x[fr])
    for (d in 16:17) { bad <- fr & as.numeric(s) != x; if (!any(bad)) break; s[bad] <- sprintf(paste0("%.", d, "g"), x[bad]) } }
  s
}

region_build <- function(compiled, dp, repo) {
  key <- region_read_key(repo); ds <- unique(key$dataset)
  kk <- paste(key$label, key$dataset, sep = "\r"); ck <- paste(compiled$Variable, compiled$Dataset, sep = "\r")
  in8 <- compiled$Dataset %in% ds
  m <- match(ck, kk); m[!in8] <- NA_integer_
  if (anyNA(m[in8])) {
    lab <- unique(compiled$Variable[in8 & is.na(m)])
    stop("region_columns: ", length(lab), " label(s) of the eight Region Comparison datasets have no row in ", REGION_KEY_FILE,
         " for their dataset, e.g. ", paste(head(lab, 3), collapse = "; "), ". Add the rows (cell morphology: run _keys/sync_region_labels.py).", call. = FALSE)
  }
  other <- !in8 & compiled$Variable %in% key$label
  if (any(other)) stop("region_columns: label '", compiled$Variable[other][1], "' is served in dataset '", compiled$Dataset[other][1],
                       "' but ", REGION_KEY_FILE, " keeps it for another dataset.", call. = FALSE)
  out <- data.frame(region = rep("", nrow(compiled)), layer = "", cell_type = "", measure = "", n_printed = "", stringsAsFactors = FALSE)
  for (cn in c("region", "layer", "cell_type", "measure")) out[[cn]][in8] <- key[[cn]][m[in8]]

  # n_printed ---------------------------------------------------------------------------------------------------
  s <- dp[dp$status == "served" & dp$dataset %in% ds, c("species", "trait", "dataset", "item", "report", "n"), drop = FALSE]
  s$n[is.na(s$n)] <- ""; nn <- suppressWarnings(as.numeric(s$n)); badn <- nzchar(s$n) & is.na(nn)
  if (any(badn)) stop("region_columns: a served data point of the eight datasets has an n that is not a number: '", s$n[badn][1], "'.", call. = FALSE)
  s$nn <- nn; cell <- paste(s$species, s$trait, s$dataset, sep = "\r")
  sub_or_sp <- ifelse(nzchar(compiled$Subspecies), compiled$Subspecies, compiled$Species)
  rk <- paste(sub_or_sp, compiled$Variable, compiled$Dataset, sep = "\r")
  ncell <- tapply(s$nn, cell, function(v) if (all(is.na(v))) NA_real_ else sum(v, na.rm = TRUE))
  items <- tapply(s$item, cell, function(v) paste(sort(unique(v)), collapse = "; "))
  hit <- in8 & rk %in% names(ncell)
  if (any(hit)) {                                  # the row must be the cell the points make (derived rows share no points)
    bad <- hit & compiled$Items != unname(items[rk])
    bad[is.na(bad)] <- FALSE
    if (any(bad)) stop("region_columns: ", sum(bad), " table row(s) do not list the items of the served data points of their cell, e.g. ",
                       compiled$Species[bad][1], " / ", compiled$Variable[bad][1], ". n_printed is not written.", call. = FALSE)
  }
  v <- rep(NA_real_, nrow(compiled)); v[hit] <- unname(ncell[rk[hit]])
  out$n_printed <- region_fmt_n(v)
  # cells where only some reports print n (for the message and the notes)
  rp <- aggregate(has ~ cell + report, data = data.frame(cell = cell, report = s$report, has = !is.na(s$nn), stringsAsFactors = FALSE), FUN = any)
  nrep <- table(rp$cell); nwith <- table(rp$cell[rp$has])       # a report prints n when at least one of its points of the cell does
  w <- nwith[names(nrep)]; w[is.na(w)] <- 0L
  partial_cells <- names(nrep)[w > 0L & w < nrep]
  stats <- list(rows = sum(in8), with_n = sum(nzchar(out$n_printed)), partial = sum(hit & rk %in% partial_cells), derived_or_no_points = sum(in8 & !hit), datasets = ds)
  list(table = out, stats = stats)
}
