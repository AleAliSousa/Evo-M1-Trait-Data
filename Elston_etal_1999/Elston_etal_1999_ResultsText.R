## Elston_etal_1999_ResultsText.R -- frozen snapshot -> analysis CSV + public TSV
##
## Source: Elston, G. N., Tweedale, R., & Rosa, M. G. (1999). Cellular heterogeneity in cerebral cortex: a study of the morphology of pyramidal neurones in visual areas of the marmoset monkey. The Journal of Comparative Neurology, 415(1), 33–51. https://doi.org/10.1002/(SICI)1096-9861(19991206)415:1<33::AID-CNE3>3.0.CO;2-M
## Locus : values printed in the Methods and Results text (pages in each row)
##
## Input : Elston_etal_1999_ResultsText_snapshot.csv
## Output: Elston_etal_1999_ResultsText.csv and __Public/comparative-data/<Item encoded>.tsv
##         (Item encoded looked up in __ReadMe.xlsx Sheet1 by Item name).
##
## Constructed text snapshot: one row per value stated in the Methods or Results
## that no table prints (peak intersections, peak spine densities, spine totals),
## with the source sentence, page and section. Hand transcription by the AI assistant
## (no snapshot script); every value was located in the PDF text layer.

## Built 2026-12-03 by Microsoft Copilot (AI assistant). R NOT RUN in that session: the
## committed CSV/TSV were written by a Python parity of this reader. Run this script
## from a clean R session to confirm it reproduces them.

## 0. PATHS (no setwd) ------------------------------------------------------------
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript, or source from RStudio (save the file first).", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))
base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})

## 1. FROZEN INPUT ------------------------------------------------------------------
snapshot <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), header = FALSE,
  colClasses = "character", na.strings = character(), check.names = FALSE, fileEncoding = "UTF-8")

## 2. PARSE -------------------------------------------------------------------------
## One snapshot row per printed value (constructed snapshot of the Methods/Results
## prose; record_id, page, section and the source sentence are kept with each value).
recs <- stats::setNames(snapshot[-1, , drop = FALSE], unlist(snapshot[1, ]))
rownames(recs) <- NULL
if (!identical(names(recs)[1:3], c("record_id", "source_section", "source_page"))) stop("Snapshot header differs.", call. = FALSE)

WORDS <- c("Three hundred and twenty" = 320, "Two hundred and thirty-three" = 233, "Four" = 4)
is_range <- grepl("\u2013", recs$value_as_printed)
scale <- ifelse(recs$scale_as_printed == "\u00d7 10\u00b3", 1000, 1)
value <- rep(NA_real_, nrow(recs)); value_low <- value; value_high <- value
for (k in seq_len(nrow(recs))) {
  v <- recs$value_as_printed[k]
  if (is_range[k]) {
    p <- as.numeric(strsplit(v, "\u2013", fixed = TRUE)[[1]])
    value_low[k] <- p[1]; value_high[k] <- p[2]
  } else {
    value[k] <- (if (v %in% names(WORDS)) WORDS[[v]] else as.numeric(gsub(",", "", v, fixed = TRUE))) * scale[k]
  }
}
if (anyNA(value[!is_range])) stop("Unparsed printed value.", call. = FALSE)
## uncertainty: its own "× 10³" when printed with one; otherwise the value's scale
parse_unc <- function(u, s) {
  if (!nzchar(u)) return(NA_real_)
  if (grepl("\u00d7", u, fixed = TRUE)) {
    p <- trimws(strsplit(u, "\u00d7", fixed = TRUE)[[1]])
    if (p[2] != "10\u00b3") stop("Unexpected uncertainty scale: ", u, call. = FALSE)
    return(as.numeric(p[1]) * 1000)
  }
  as.numeric(u) * s
}
uncertainty <- mapply(parse_unc, recs$uncertainty_as_printed, scale, USE.NAMES = FALSE)

## project units by measure (declared; see README "Units")
unit_of <- function(measure, u) switch(measure,
  v1_area = c("mm\u00b2", NA),
  basal_dendritic_tree_area = , soma_area =
    c("\u00b5m\u00b2", if (u == "mm2") "printed as mm\u00b2; read as \u00b5m\u00b2 (Table 1 heading \u00b5m\u00b2 and magnitude of the values)" else NA),
  basal_dendritic_field_area = c("\u00b5m\u00b2", NA),
  peak_spine_density = c("spines per 10 \u00b5m", if (nzchar(u)) NA else "unit not printed in this sentence; spines per 10 \u00b5m (Methods)"),
  peak_branching_complexity = c("intersections", "peak number of dendritic intersections with 25 \u00b5m concentric circles (Sholl analysis)"),
  total_spines_basal_tree = c("spines", NA),
  total_spines_ratio = c("ratio", NA),
  n_animals = , neurons_injected = , neurons_included = , spines_drawn = c("count", NA),
  age = c("months", NA),
  body_mass = c("g", NA),
  stop("No unit rule for measure ", measure, call. = FALSE))
units <- t(mapply(unit_of, recs$measure, recs$unit_as_printed, USE.NAMES = FALSE))
blank_na <- function(x) { x[!nzchar(x)] <- NA_character_; x }

## The paper names the animal only as the marmoset (monkey); no binomial is printed in its
## own text, so no binomial column is written (see README, Species).
binomial <- NA_character_
observation_level <- ifelse(recs$measure %in% c("n_animals", "neurons_injected", "neurons_included", "age", "body_mass"),
  "study-level count or range",
  ifelse(grepl("(", recs$cortical_area_as_printed, fixed = TRUE),
    "visual-area summary within one case (animal)", "visual-area summary (cells pooled across cases)"))

## 3. ANALYSIS TABLE ------------------------------------------------------------------
final.dataframe <- data.frame(
  Reference = item_name, source_doi = "10.1002/(SICI)1096-9861(19991206)415:1<33::AID-CNE3>3.0.CO;2-M", record_id = recs$record_id,
  source_section = recs$source_section, source_page = recs$source_page,
  species_as_published = recs$species_as_printed, species_binomial_as_published = binomial,
  cortical_area = blank_na(recs$cortical_area_as_printed), measure = recs$measure,
  statistic = recs$statistic_as_printed, qualifier = blank_na(recs$qualifier_as_printed),
  value_as_printed = recs$value_as_printed, value = value, value_low = value_low, value_high = value_high,
  unit = units[, 1], uncertainty_as_printed = blank_na(recs$uncertainty_as_printed), uncertainty = uncertainty,
  uncertainty_type = blank_na(recs$uncertainty_type_as_printed),
  n = suppressWarnings(as.numeric(recs$n_as_printed)),
  distance_from_soma_as_printed = blank_na(recs$distance_from_soma_as_printed),
  unit_note = units[, 2], observation_level = observation_level, data_role = "primary",
  source_wording = recs$source_wording, stringsAsFactors = FALSE, row.names = NULL)

## No binomial and no n are printed with these values: drop those always-empty columns
## of the shared text schema (species stays in species_as_published).
final.dataframe[c("species_binomial_as_published", "n")] <- NULL
## Relations printed in the passage (build HOWTO §7a): each printed fold difference
## against the ratio of the printed spine totals. Tolerance: half a unit of the printed
## decimal. Values are never changed; a mismatch is warned and kept as printed.
tot <- final.dataframe[final.dataframe$measure == "total_spines_basal_tree", c("cortical_area", "value")]
v1 <- tot$value[tot$cortical_area == "V1"]
spec <- data.frame(id = c("X23", "X24", "X31"), area = c("MT", "PP", "ITr"), stringsAsFactors = FALSE)
table_checks <- do.call(rbind, lapply(seq_len(nrow(spec)), function(k) {
  a <- tot$value[tot$cortical_area == spec$area[k]]
  printed <- final.dataframe$value[final.dataframe$record_id == spec$id[k]]
  observed <- a / v1
  data.frame(check_id = paste0("spine_ratio_", spec$area[k], "_V1"),
    basis = paste0(spec$id[k], ": printed fold difference vs ", spec$area[k], " total (", a, ") / V1 total (", v1, ")"),
    observed = observed, printed = printed, difference = observed - printed, tolerance = 0.05,
    status = if (abs(observed - printed) <= 0.05 + 1e-12) "pass" else "mismatch",
    note = "half a unit of the printed decimal; V1 total printed as 'approximately 699'", stringsAsFactors = FALSE)
}))


## 4. WRITE: analysis CSV, then the public TSV named by the registry ----------------
utils::write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")),
  row.names = FALSE, na = "", fileEncoding = "UTF-8")
message("Rows: ", nrow(final.dataframe), "  CSV: ", item_name, ".csv")
if (exists("table_checks") && nrow(table_checks)) {
  bad <- table_checks[table_checks$status != "pass", , drop = FALSE]
  message("table_checks: ", sum(table_checks$status == "pass"), " pass, ",
          sum(table_checks$status == "mismatch"), " mismatch, ",
          sum(table_checks$status == "not_evaluable"), " not evaluable")
  if (nrow(bad)) for (k in seq_len(nrow(bad)))
    warning("Table check ", bad$check_id[k], ": printed ", bad$printed[k], ", observed ",
            signif(bad$observed[k], 6), " (", bad$note[k], ")", call. = FALSE)
}
item_encoded <- NA_character_
if (!is.na(base)) {
  filecodes <- readxl::read_excel(file.path(base, "__ReadMe.xlsx"), sheet = "Sheet1")
  item_encoded <- filecodes$`Item encoded`[match(item_name, filecodes$`Item name`)]
}
if (!is.na(item_encoded) && nzchar(item_encoded)) {
  utils::write.table(final.dataframe,
    file.path(base, "__Public", "comparative-data", paste0(item_encoded, ".tsv")),
    sep = "\t", row.names = FALSE, quote = FALSE, na = "", fileEncoding = "UTF-8")
  message("Wrote public file: ", item_encoded, ".tsv")
} else {
  message("No registry row for ", item_name, " yet: analysis CSV only (no encoded name guessed).")
}
