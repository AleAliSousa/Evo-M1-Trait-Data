## Malikovic_etal_2025_EcoEvoHippoNeuronNumbers_internal_check.R (file name with c-acute, Malikovi\u0107, as the folder)
##   -- the item checked against the article text (build HOWTO sec. 7b)
##
## Compares the item's frozen Dryad workbook EcoEvoHippo_Neuron_Numbers_Hippocampus.xlsx (sheet 'data', one row per
## specimen; the rows with used_for_this_study = Yes are the analysed sample, read_me row 2) with values printed in the
## article, Malikovic et al. (2025) PNAS Nexus 4(9):pgaf261, typed below as constants with their locus (not data):
##   - Abstract and Introduction: 65 species, 11 orders; Introduction: 418 specimens;
##   - Methods "Animals and tissue preparation": minimum sample size 3, average 5.4 excluding humans, humans n = 73;
##   - Methods "Ancestral state estimation": across-species mean of the log-transformed data 5.5548;
##   - Results "Log-linear correlations" (Figs. 2B, S1): 0.74 < r2 < 0.87, CA3 slope lower than the others.
## The workbook is parsed with the reader's code (same columns, data rows 2-485; HIL + RB as read_me row 1 says;
## species means, log10, lm). These checks were sections 4b-4d of the reader until 2026-12-05 (same check_ids,
## bases, tolerances and notes).
## Only reads; never writes a snapshot, CSV or TSV; never changes a value. Writes
## internal_checks/<item_name>_internal_check.csv (one row per check; item_name from this file's name).
##
## Outputs of 2026-12-05 were written by a Python mirror of this script (R run 2026-12-05: outputs byte-identical).

options(scipen = 999)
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
frozen <- file.path(folder, "EcoEvoHippo_Neuron_Numbers_Hippocampus.xlsx")
if (!file.exists(frozen)) stop("Frozen Dryad workbook missing: ", frozen, call. = FALSE)
library(readxl)

## ---- 1. The item's frozen workbook, sheet 'data', parsed as in the reader ----
read_sheet <- function(sheet) suppressMessages(readxl::read_excel(frozen, sheet = sheet,
                                                   col_names = FALSE, col_types = "list"))
cell_chr <- function(x) vapply(x, function(v) {              # one cell as text (numbers: 15 significant digits)
  if (length(v) == 0L || is.na(v)) return(NA_character_)
  if (is.logical(v)) return(if (v) "TRUE" else "FALSE")
  if (is.numeric(v)) return(format(v, digits = 15, scientific = FALSE, trim = TRUE))
  as.character(v)
}, character(1), USE.NAMES = FALSE)
txt <- function(x) {                                          # U+00A0 -> space, collapse, trim, blank -> NA
  x <- trimws(gsub("[[:space:]]+", " ", gsub("\u00a0", " ", cell_chr(x), fixed = TRUE)))
  x[!is.na(x) & x == ""] <- NA_character_
  x
}
num <- function(x, col) vapply(x, function(v) {             # numbers as stored; blanks -> NA; text stops
  if (length(v) == 0L || is.na(v)) return(NA_real_)
  if (is.numeric(v)) return(as.numeric(v))
  s <- trimws(gsub("\u00a0", " ", as.character(v), fixed = TRUE))
  if (s == "") return(NA_real_)
  stop("non-numeric cell in ", col, ": ", s, call. = FALSE)
}, numeric(1), USE.NAMES = FALSE)

raw <- read_sheet("data")
row_txt <- function(r) txt(lapply(seq_len(ncol(raw)), function(j) raw[[j]][[r]]))
pops <- c("GC", "HIL", "CA3", "CA1", "SUB", "RB")
sampling <- c("", "_CE0", "_CE1", "_xy", "_disector", "_ssf", "_sections_analyzed", "_cell_counted")
printed_header <- c("species_latin", "ID", "data_source", "common_name", "order", "family",
                    "used_for_this_study", "brain_weight", "brain_weight_plus_estimates", "body_weight",
                    "body_weight_plus_estimates", "age", "age_category", "sex",
                    as.vector(t(outer(pops, sampling, paste0))))
if (ncol(raw) < 62L || !identical(row_txt(1)[1:62], printed_header))
  stop("unexpected header in row 1 of sheet 'data'", call. = FALSE)
blank <- vapply(seq_len(nrow(raw)), function(r) all(is.na(row_txt(r))), logical(1))
rows  <- setdiff(which(!blank), 1L)                          # Excel row numbers
if (length(rows) != 484L || min(rows) != 2L || max(rows) != 485L) stop("expected data rows 2-485", call. = FALSE)
P <- function(name) raw[[match(name, printed_header)]][rows] # printed column, data rows only

fd <- data.frame(species_as_published = txt(P("species_latin")), order = txt(P("order")),
                 used_for_this_study = txt(P("used_for_this_study")),
                 brain_weight_plus_estimates_g = num(P("brain_weight_plus_estimates"), "brain_weight_plus_estimates"),
                 stringsAsFactors = FALSE, check.names = FALSE)
if (!all(fd$used_for_this_study %in% c("Yes", "No"))) stop("used_for_this_study is not Yes/No on every row", call. = FALSE)
if (any(is.na(fd$species_as_published))) stop("blank species", call. = FALSE)
for (p in pops) fd[[p]] <- num(P(p), p)
if (any(is.na(as.matrix(fd[, c("GC", "HIL", "CA3", "CA1", "SUB")])))) stop("a GC-SUB neuron number is blank", call. = FALSE)
sp <- fd$species_as_published

## ---- 2. Values printed in the article (constants, not data) ----
art_species    <- 65               # Abstract and Introduction: "data from 65 species"
art_specimens  <- 418              # Introduction: "418 specimens"
art_orders     <- 11               # Abstract and Introduction: "11 orders"
art_min_n      <- 3                # Methods, "Animals and tissue preparation": "the minimum sample size was 3"
art_mean_n     <- 5.4              # Methods, same section: "average sample size was 5.4 (excluding humans, n = 73)"
art_human_n    <- 73               # Methods, same sentence: "humans, n = 73"
art_log10_mean <- 5.5548           # Methods, "Ancestral state estimation": across-species mean of the log-transformed data
art_r2_range   <- c(0.74, 0.87)    # Results, "Log-linear correlations" (Figs. 2B, S1): 0.74 < r2 < 0.87

## ---- 3. Checks (formerly sections 4b-4d of the reader) ----
tc <- list()
add_check <- function(check_id, basis, observed, printed, tolerance, ok, note = "") {
  if (!length(check_id)) return(invisible(NULL))
  difference <- if (is.numeric(observed) && is.numeric(printed)) observed - printed else NA_real_
  tc[[length(tc) + 1L]] <<- data.frame(check_id = check_id, basis = basis,
    observed = as.character(observed), printed = as.character(printed), difference = difference,
    tolerance = tolerance, status = ifelse(is.na(ok), "not_evaluable", ifelse(ok, "pass", "mismatch")),
    note = note, stringsAsFactors = FALSE)
}

## 3a. Sample statements (Abstract, Introduction, Methods "Animals and tissue preparation").
u <- fd$used_for_this_study == "Yes"
n_by_sp <- table(sp[u])
add_check("text_species_analysed", "species with used_for_this_study = Yes vs 'data from 65 species' (Abstract, Introduction)",
          length(n_by_sp), art_species, 0, length(n_by_sp) == art_species)
add_check("text_specimens_analysed", "rows with used_for_this_study = Yes vs '418 specimens' (Introduction)",
          sum(u), art_specimens, 0, sum(u) == art_specimens)
add_check("text_orders_analysed", "orders of those rows vs '11 orders' (Abstract, Introduction)",
          length(unique(fd$order[u])), art_orders, 0, length(unique(fd$order[u])) == art_orders)
add_check("text_min_n", "smallest number of specimens of an analysed species vs 'the minimum sample size was 3' (Methods)",
          min(n_by_sp), art_min_n, 0, min(n_by_sp) == art_min_n)
mean_n <- round(mean(n_by_sp[names(n_by_sp) != "homo_sapiens"]), 1)
add_check("text_mean_n", "mean specimens per analysed species without humans, 1 decimal, vs 'average sample size was 5.4 (excluding humans, n = 73)' (Methods)",
          mean_n, art_mean_n, 0, mean_n == art_mean_n)
add_check("text_human_n", "analysed homo_sapiens rows vs 'humans, n = 73' (Methods)",
          as.integer(n_by_sp[["homo_sapiens"]]), art_human_n, 0, n_by_sp[["homo_sapiens"]] == art_human_n)

## 3b. Methods "Ancestral state estimation": the across-species mean of the log-transformed data is 5.5548.
##     Reproduced with HIL + RB (read_me row 1), species means of the specimen numbers, then log10, then the
##     mean over the 5 populations and the 65 analysed species. Tolerance: half a unit of the 4th decimal.
fu <- fd[u, ]
su <- fu$species_as_published
vals <- list(GC = fu$GC, HIL = fu$HIL + ifelse(is.na(fu$RB), 0, fu$RB), CA3 = fu$CA3, CA1 = fu$CA1, SUB = fu$SUB)
lg <- sapply(vals, function(v) log10(tapply(v, su, mean)))   # species x population
grand <- mean(rowMeans(lg))
add_check("text_log10_grand_mean", paste("mean over the 65 analysed species of the mean log10 species-mean neuron number",
          "(GC, HIL + RB, CA3, CA1, SUB) vs '5.5548' (Methods, ancestral state)"),
          round(grand, 6), art_log10_mean, 0.00005, abs(grand - art_log10_mean) <= 0.00005,
          "the 'across-species mean SD of centered data (0.4966)' of the same sentence is not reproduced: its definition is not given")

## 3c. Results "Log-linear correlations": r2 between log10 brain weight and log10 neuron number, 0.74 < r2 < 0.87,
##     and the CA3 slope lower than the others. Species means over the 65 analysed species; brain weight from
##     brain_weight_plus_estimates (every analysed species has one); HIL + RB as in 3b.
bwm <- tapply(fu$brain_weight_plus_estimates_g, su, mean, na.rm = TRUE)
if (any(is.na(bwm)) || !identical(names(bwm), rownames(lg))) stop("brain weight missing for an analysed species", call. = FALSE)
xb <- log10(bwm)
fit <- t(sapply(colnames(lg), function(p) { f <- stats::lm(lg[, p] ~ xb)
  c(r2 = summary(f)$r.squared, slope = unname(stats::coef(f)[2])) }))
add_check(paste0("text_r2_", rownames(fit)),
          paste0("r2 of log10 species-mean ", rownames(fit), " vs log10 species-mean brain weight (plus estimates) within 0.74-0.87 (Results; Figs. 2B, S1)"),
          round(fit[, "r2"], 4), "0.74 < r2 < 0.87", NA, fit[, "r2"] > art_r2_range[1] & fit[, "r2"] < art_r2_range[2])
add_check("text_CA3_slope_lowest", "CA3 slope vs the lowest slope of GC, HIL, CA1, SUB: 'the slope of CA3 was lower than that of other populations' (Results)",
          round(fit["CA3", "slope"], 4), round(min(fit[c("GC", "HIL", "CA1", "SUB"), "slope"]), 4), NA,
          fit["CA3", "slope"] < min(fit[c("GC", "HIL", "CA1", "SUB"), "slope"]),
          "printed relation: CA3 slope lower; observed CA3 slope vs the lowest of the other four")

internal_check <- do.call(rbind, tc)
write.csv(internal_check, file.path(check_dir, paste0(item_name, "_internal_check.csv")), row.names = FALSE, na = "",
          fileEncoding = "UTF-8")
if (any(internal_check$status == "mismatch"))
  warning(sum(internal_check$status == "mismatch"), " internal check(s) did not pass -- values kept as printed", call. = FALSE)
message(item_name, " internal check: ", paste(names(table(internal_check$status)), table(internal_check$status),
                                              sep = " = ", collapse = ", "))
