## Kooijmans_etal_2020_ResultsText.R -- frozen text snapshot -> analysis CSV + table checks + public TSV
##
## Kooijmans, R. N., Sierhuis, W., Self, M. W., & Roelfsema, P. R. (2020). A quantitative
## comparison of inhibitory interneuron size and distribution between mouse and macaque V1,
## using calcium-binding proteins. Cerebral Cortex Communications, 1(1), tgaa068.
## https://doi.org/10.1093/texcom/tgaa068 (open access, CC BY 4.0; PMC8152890)
##
## ITEM: the values stated in the text (Materials and Methods, Results, Discussion). The paper
## has no tables. Its layer and depth profiles (Figures 4-7) are not built here: they need the
## PDF for digitising.
## SOURCE: the PMC full text (HTML) of PMC8152890, read 4 Dec 2026. The journal PDF is not in
## this folder yet; page numbers are added at the human check.
## SNAPSHOT (4 Dec 2026): constructed by hand, one record per printed value (X01-X73) with its
## section and the sentence it comes from; every sentence was matched to the PMC text. Where a
## sentence leaves the species or cell class to the previous sentence (X34-X35 mouse, X39-X40
## macaque, X51-X55 correlation), the label comes from that context.
## 11 records (ANOVA and t-test degrees of freedom and statistics, the design count 320) are
## kept for the table checks only (record_use = "check_only") and are not written to the CSV.
##
## Built 2026-12-04 by Microsoft Copilot (AI assistant). R NOT RUN in that session: the
## committed CSV and public TSV were written by a Python parity of this reader. Run
## this script from a clean R session to confirm it reproduces them.
## Edited 2026-12-05 (Microsoft Copilot, AI assistant; R NOT RUN): the checks frame is now the top-level
## table_checks data frame (column expected -> printed), warned and no longer written to
## reference_tables/Kooijmans_etal_2020_ResultsText_checks.csv (QA metadata, build HOWTO sec. 7a). CSV and TSV
## unchanged. Figures 3-7 are separate items; the text is checked against them in
## internal_checks/Kooijmans_etal_2020_ResultsText_internal_check.R.

## 0. PATHS (no setwd) -----------------------------------------------------------
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or source() the saved file.", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))   # "Kooijmans_etal_2020_ResultsText"
base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})
snapshot_csv <- file.path(folder, paste0(item_name, "_snapshot.csv"))
final_csv    <- file.path(folder, paste0(item_name, ".csv"))
tsv_dir      <- if (!is.na(base)) file.path(base, "__Public", "comparative-data") else NA
invisible(Sys.setlocale("LC_CTYPE", "en_US.UTF-8"))
if (!file.exists(snapshot_csv)) stop("Frozen snapshot missing: ", basename(snapshot_csv),
  " (constructed by hand from the PMC text; restore it from the repository).", call. = FALSE)
suppressPackageStartupMessages(library(readxl))

## 1. FROZEN INPUT ----------------------------------------------------------------
snapshot <- utils::read.csv(snapshot_csv, header = FALSE, colClasses = "character",
  na.strings = character(), check.names = FALSE, fileEncoding = "UTF-8")
recs <- stats::setNames(snapshot[-1, , drop = FALSE], unlist(snapshot[1, ]))
rownames(recs) <- NULL
expected_cols <- c("record_id", "source_section", "species_as_printed", "specimen_as_printed",
  "cell_class_as_printed", "layer_as_printed", "measure", "statistic_as_printed",
  "qualifier_as_printed", "value_as_printed", "unit_as_printed", "uncertainty_as_printed",
  "uncertainty_type_as_printed", "n_as_printed", "record_use", "source_wording")
if (!identical(names(recs), expected_cols)) stop("Snapshot header differs.", call. = FALSE)
if (nrow(recs) != 73L || !identical(recs$record_id, sprintf("X%02d", 1:73)))
  stop("Expected records X01-X73.", call. = FALSE)

## 2. PARSE -----------------------------------------------------------------------
MINUS <- "\u2212"
num <- function(x) suppressWarnings(as.numeric(gsub(MINUS, "-", x, fixed = TRUE)))
WORDS <- c("a single" = 1, "twice" = 2, "doubling" = 2)
vp <- recs$value_as_printed
value <- ifelse(vp %in% names(WORDS), WORDS[vp], num(vp))
if (anyNA(value)) stop("Unparsed printed value: ", paste(vp[is.na(value)], collapse = ", "), call. = FALSE)
v <- function(id) value[match(id, recs$record_id)]            # printed value of one record
hu <- function(id) {                                           # half a unit of its last digit
  p <- vp[match(id, recs$record_id)]
  if (grepl(".", p, fixed = TRUE)) 0.5 * 10^(-nchar(sub("^.*\\.", "", p))) else 0.5
}
up <- recs$uncertainty_as_printed
is_ci <- grepl("^\\[", up)
uncertainty <- ifelse(nzchar(up) & !is_ci, num(up), NA_real_)
ci <- t(vapply(up, function(u) {
  if (!grepl("^\\[", u)) return(c(NA_real_, NA_real_))
  num(trimws(strsplit(gsub("\\[|\\]", "", u), ",", fixed = TRUE)[[1]]))
}, numeric(2), USE.NAMES = FALSE))

## species: the printed label (or its context) -> scope -> binomial. Macaca mulatta is printed
## in the Methods; the mice are "C57BL/6" (laboratory strain of the house mouse), so Mus
## musculus is assigned (no binomial printed; see the proposed species-key rows).
SCOPE <- stats::setNames(
  c("macaque", "mouse", "both", "macaque", "mouse", "both", "both", "macaque vs mouse",
    "macaque vs mouse", "macaque vs mouse", "macaque", "macaque", "mouse", "macaque", "both", "both"),
  c("macaque monkey (Macaca mulatta)", "mice (C57BL/6)", "monkey (A and R), and mouse (1 and 2)",
    "macaque", "mouse", "macaque and mouse", "mouse and macaque", "macaque as compared with the mouse",
    "monkey vs mouse", "macaque vs mouse", "monkey", "the 2 macaques", "mice", "monkeys",
    "2 species", ""))
scope <- unname(SCOPE[match(recs$species_as_printed, names(SCOPE))])
if (anyNA(scope)) stop("Unmapped species label: ",
  paste(unique(recs$species_as_printed[is.na(scope)]), collapse = ", "), call. = FALSE)
Species <- unname(c(macaque = "Macaca mulatta", mouse = "Mus musculus")[scope])
strain  <- ifelse(scope == "mouse", "C57BL/6", NA_character_)

CLASS <- stats::setNames(
  c(NA, "all CBP-IR", "all CBP-IR (inhibitory interneurons)", "PV+ (any)", "CB+ (any)", "CR+ (any)",
    "single CBP (any)", "PV only", "CB only", "CR only", "coexpressing (any)", "CB+CR", "CB+PV",
    "CR+PV", "CB+CR+PV", "CB+CR and CB+PV", "all CBP-IR", "PV+ and CB+ counts", "size-analysis cells",
    "PV-IR", "CB-IR", "CR-IR", "PV-IR", "CB-IR", "CR-IR", "PV-IR", "CB-IR"),
  c("", "CBP-IR cell bodies", "inhibitory neurons", "positive for PV", "for CB", "for CR",
    "a single CBP", "PV-only", "CB-only", "CR-only", "coexpressing multiple CBPs", "CB + CR", "CB + PV",
    "CR + PV", "CB + CR + PV", "CB + CR and CB + PV", "Neuronal cell-bodies", "CB-IR and PV-IR cell counts",
    "cell bodies", "PV-IR cells", "CB-IR cells", "CR-IR cells", "PV-IR cell bodies", "CB-IR cell bodies",
    "CR-IR cell bodies", "PV-IR neurons", "CB-IR neurons"))
cell_class <- unname(CLASS[match(recs$cell_class_as_printed, names(CLASS))])
if (any(is.na(cell_class) & nzchar(recs$cell_class_as_printed))) stop("Unmapped cell class.", call. = FALSE)

UNIT <- c(n_animals = "animals", n_sections_per_animal = "sections", n_sections_total = "sections",
  n_sections_for_correlation = "sections", n_depth_bins = "bins", n_depth_bins_for_correlation = "bins",
  depth_bin_width = "um", n_cells_counted = "cells", n_cells_size_analysis = "cells",
  interneuron_abundance_difference = "percent", cortical_thickness_ratio = "ratio",
  percent_of_cbp_ir_cells = "percent", fold_difference = "fold",
  pv_cb_count_correlation = "correlation coefficient", soma_diameter = "um",
  soma_size_difference = "percent", prevalence_difference = "percent",
  anova_error_df = "df", n_samples_coexpression = "samples", t_statistic = "t")
unit <- unname(UNIT[recs$measure])
if (anyNA(unit)) stop("No unit rule for a measure.", call. = FALSE)
QUAL <- c("~" = "approximately", "<" = "less than")
qualifier <- ifelse(recs$qualifier_as_printed %in% names(QUAL), QUAL[recs$qualifier_as_printed],
  recs$qualifier_as_printed)
qualifier[!nzchar(qualifier)] <- NA
## "<3%" (layer I share) is an upper bound: kept in value_high, value left empty
value_high <- ifelse(recs$qualifier_as_printed == "<", value, NA_real_)
value[recs$qualifier_as_printed == "<"] <- NA

## denominators of the percentages: the cells counted in that species (X08 mouse, X11 macaque)
denominator <- ifelse(recs$measure == "percent_of_cbp_ir_cells" & scope == "mouse", v("X08"),
  ifelse(recs$measure == "percent_of_cbp_ir_cells" & scope == "macaque", v("X11"), NA_real_))

specimen <- ifelse(nzchar(recs$specimen_as_printed), recs$specimen_as_printed, NA_character_)
observation_level <- ifelse(recs$record_use == "design", "study design",
  ifelse(recs$record_use == "comparison", "authors' comparison (macaque vs mouse)",
  ifelse(specimen %in% c("mouse 1", "mouse 2", "Monkey A", "Monkey R"), "animal",
  ifelse(scope == "both", "both species pooled", "species (2 animals pooled)"))))
layer <- ifelse(nzchar(recs$layer_as_printed), recs$layer_as_printed, NA_character_)

METHOD_COUNT <- paste("triple immunofluorescence for PV, CB and CR on 4 systematically sampled sections",
  "per animal; x10 epifluorescence images cropped from pia to white matter (1020 px wide);",
  "objective threshold-based automatic cell-body detection (ImageJ watershed and Analyze Particles,",
  "size and circularity filters); costained cells by image subtraction")
METHOD_SIZE <- paste("cell-body area in pixels from the same detection, converted to the diameter of",
  "a circle (Methods)")
METHOD_CORR <- paste("correlation between CB-IR and PV-IR counts across the ~100-um depth bins of layers",
  "II/III and IV (5 bins mouse, 14 macaque), one coefficient per section; mean over 8 sections")
method <- ifelse(recs$measure == "soma_diameter", METHOD_SIZE,
  ifelse(recs$measure == "pv_cb_count_correlation", METHOD_CORR,
  ifelse(recs$record_use %in% c("data", "comparison"), METHOD_COUNT, NA_character_)))

FLAG <- c(
  X14 = "not reproducible from the text: cortical depths not printed (check abundance_78)",
  X15 = "word value: doubling = 2",
  X16 = "PV+ 45% vs PV only + PV-coexpressing classes = 46.5% (check any_PV_mouse)",
  X40 = "word value: twice = 2",
  X41 = "word value: a single = 1",
  X47 = "upper bound (<3%): value left empty, bound in value_high",
  X51 = paste("species inferred: printed in the monkey-vs-mouse comparison (the monkey mean is",
    "-0.34); the +/- type is not stated, the t(7) = 1.1 check fits an SD of 8 sections"),
  X57 = "single-labelled mouse cells implied by 89.7% of 770 = 691 (check size_n_mouse)",
  X60 = "size classes: N 3824 = the single-labelled cells, so presumably PV only (inferred)",
  X61 = "size classes: N 3824 = the single-labelled cells, so presumably CB only (inferred)",
  X62 = "size classes: N 3824 = the single-labelled cells, so presumably CR only (inferred)",
  X63 = "presumably PV only (size-analysis N; inferred)",
  X64 = "presumably PV only (size-analysis N; inferred)",
  X66 = "presumably CB only (size-analysis N; inferred)",
  X67 = "presumably CB only (size-analysis N; inferred)",
  X71 = "computed from the PV-only percentages (48 vs 42); PV+ (any) gives 8.9%",
  X72 = "17% = mouse / macaque - 1 (16.8%); the macaque is 14.4% smaller than the mouse",
  X73 = "computed from the CB-only percentages (29 vs 24); CB+ (any) is lower in the macaque (31 vs 33)")
flag <- unname(FLAG[recs$record_id])

## 3. ANALYSIS TABLE (check-only records left out) -----------------------------------
keep <- recs$record_use != "check_only"
final.dataframe <- data.frame(
  record_id = sprintf("r%04d", seq_len(sum(keep))), snapshot_record = recs$record_id[keep],
  record_type = recs$record_use[keep], species_as_published = recs$species_as_printed[keep],
  Species = Species[keep], species_scope = scope[keep], strain = strain[keep],
  specimen = specimen[keep], cortical_area = "V1", layer = layer[keep],
  cell_class_as_published = recs$cell_class_as_printed[keep], cell_class = cell_class[keep],
  measure = recs$measure[keep], statistic_as_published = recs$statistic_as_printed[keep],
  qualifier = qualifier[keep], value = value[keep], value_high = value_high[keep],
  unit = unit[keep], uncertainty = uncertainty[keep],
  uncertainty_type = ifelse(nzchar(recs$uncertainty_type_as_printed), recs$uncertainty_type_as_printed, NA)[keep],
  ci_low = ci[keep, 1], ci_high = ci[keep, 2], n = num(recs$n_as_printed)[keep],
  percent_denominator_cells = denominator[keep], value_as_printed = vp[keep],
  uncertainty_as_printed = ifelse(nzchar(up), up, NA)[keep],
  observation_level = observation_level[keep], flag = flag[keep], method = method[keep],
  data_role = "primary",
  source_location = paste0(recs$source_section[keep], " (PMC8152890 full text; PDF page to add)"),
  source_wording = recs$source_wording[keep], stringsAsFactors = FALSE, row.names = NULL)

## 4. TABLE CHECKS (values are never changed; a mismatch is warned and kept as printed) -----
## Tolerance: half a unit of the last printed digit of every value used (propagated for
## ratios), or as stated in the note.
ck <- list()
add <- function(id, basis, observed, printed, tolerance, note = "", status = NULL) {
  d <- observed - printed
  if (is.null(status)) status <- if (abs(d) <= tolerance + 1e-9) "pass" else "mismatch"
  ck[[length(ck) + 1L]] <<- data.frame(check_id = id, basis = basis,
    observed = signif(observed, 6), printed = signif(printed, 6), difference = signif(d, 6),
    tolerance = signif(tolerance, 6), status = status, note = note, stringsAsFactors = FALSE)
}
LAYERS <- 5; CBPS <- 3; COEXP <- 4   # layers I, II/III, IV, V, VI; PV, CB, CR; 4 coexpression classes
## 4a. counts and design
add("animal_counts_mouse", "X09 + X10 (mouse 1 + mouse 2) vs X08", v("X09") + v("X10"), v("X08"), 0)
add("animal_counts_macaque", "X12 + X13 (Monkey A + Monkey R) vs X11", v("X12") + v("X13"), v("X11"), 0)
add("sections_total", "X03 sections per animal x (X01 + X02) animals vs X04", v("X03") * (v("X01") + v("X02")), v("X04"), 0)
add("sections_per_species", "X03 x X01 vs X48 (8 sections per species)", v("X03") * v("X01"), v("X48"), 0)
add("anova_counts_df", "3-way count ANOVA: 16 sections x 5 layers x 3 CBPs - 30 cells vs X43",
  (v("X01") + v("X02")) * v("X03") * LAYERS * CBPS - 2 * LAYERS * CBPS, v("X43"), 0)
add("anova_counts_df_mouse", "2-way mouse ANOVA: 8 sections x 5 x 3 - 15 cells vs X44",
  v("X02") * v("X03") * LAYERS * CBPS - LAYERS * CBPS, v("X44"), 0)
add("anova_counts_df_macaque", "2-way macaque ANOVA: 8 sections x 5 x 3 - 15 cells vs X45",
  v("X01") * v("X03") * LAYERS * CBPS - LAYERS * CBPS, v("X45"), 0)
add("coexpression_samples", "2 species x 2 specimens x 4 sections x 5 layers x 4 coexpressions vs X46",
  2 * v("X01") * v("X03") * LAYERS * COEXP, v("X46"), 0)
add("size_n_species", "X57 + X58 vs X56", v("X57") + v("X58"), v("X56"), 0)
add("anova_size_df", "3-way size ANOVA: X56 - 30 cells vs X59", v("X56") - 2 * LAYERS * CBPS, v("X59"), 0)
add("anova_size_per_cbp_n", "per-CBP species x layer ANOVAs: (X65 + 10) + (X68 + 10) + (X69 + 10) vs X56",
  v("X65") + v("X68") + v("X69") + 3 * 2 * LAYERS, v("X56"), 0)
## 4b. percentages
sumv <- function(ids) sum(sapply(ids, v)); sumh <- function(ids) sum(sapply(ids, hu))
pc <- function(id, ids, target, basis, note = "")
  add(id, basis, sumv(ids), v(target), sumh(c(ids, target)), note)
pc("single_sum_mouse", c("X24", "X25", "X26"), "X22", "PV only + CB only + CR only vs single CBP (mouse)")
pc("single_sum_macaque", c("X27", "X28", "X29"), "X23", "PV only + CB only + CR only vs single CBP (macaque)")
pc("coexp_sum_mouse", c("X32", "X33", "X34", "X35"), "X30", "CB+CR + CB+PV + CR+PV + CB+CR+PV vs coexpressing (mouse)")
pc("coexp_sum_macaque", c("X36", "X37", "X39", "X42"), "X31", "CB+CR + CB+PV + CR+PV + CB+CR+PV vs coexpressing (macaque)")
add("single_plus_coexp_mouse", "X22 + X30 vs 100", v("X22") + v("X30"), 100, hu("X22") + hu("X30"))
add("single_plus_coexp_macaque", "X23 + X31 vs 100", v("X23") + v("X31"), 100, hu("X23") + hu("X31"))
pc("any_PV_mouse", c("X24", "X33", "X34", "X35"), "X16", "PV only + CB+PV + CR+PV + CB+CR+PV vs PV+ (mouse)",
   "kept as printed: the classes give 46.5%, not 45%")
pc("any_CB_mouse", c("X25", "X32", "X33", "X35"), "X17", "CB only + CB+CR + CB+PV + CB+CR+PV vs CB+ (mouse)")
pc("any_CR_mouse", c("X26", "X32", "X34", "X35"), "X18", "CR only + CB+CR + CR+PV + CB+CR+PV vs CR+ (mouse)")
pc("any_PV_macaque", c("X27", "X37", "X39", "X42"), "X19", "PV only + CB+PV + CR+PV + CB+CR+PV vs PV+ (macaque)")
pc("any_CB_macaque", c("X28", "X36", "X37", "X42"), "X20", "CB only + CB+CR + CB+PV + CB+CR+PV vs CB+ (macaque)")
pc("any_CR_macaque", c("X29", "X36", "X39", "X42"), "X21", "CR only + CB+CR + CR+PV + CB+CR+PV vs CR+ (macaque)")
over <- function(id, ids, basis, note) { s <- sumv(ids)
  add(id, basis, s, 100, 0, note, status = if (s > 100) "pass" else "mismatch") }
over("any_sum_over_100_mouse", c("X16", "X17", "X18"), "PV+ + CB+ + CR+ (mouse) exceeds 100",
  "text: 'these numbers add up to more than 100% because some cells were doubly labeled'")
over("any_sum_over_100_macaque", c("X19", "X20", "X21"), "PV+ + CB+ + CR+ (macaque) exceeds 100",
  "implied by the coexpressing cells (2.9%)")
add("triple_percent_macaque", "100 x X41 (a single neuron) / X11 vs X42", 100 * v("X41") / v("X11"), v("X42"), hu("X42"))
add("fold_CBCR", "mouse CB+CR / macaque CB+CR (X32 / X36) vs '5 times less' (X38)", v("X32") / v("X36"), v("X38"), 0.5,
  "tolerance: nearest whole number")
add("fold_CBPV", "mouse CB+PV / macaque CB+PV (X33 / X37) vs '5 times less' (X38)", v("X33") / v("X37"), v("X38"), 0.5,
  "tolerance: nearest whole number")
add("fold_CRPV", "macaque CR+PV / mouse CR+PV (X39 / X34) vs 'twice' (X40)", v("X39") / v("X34"), v("X40"), 0.25,
  "tolerance for a verbal 'twice': 1.75-2.25")
add("thickness_bins", "X05 / X06 bins of ~100 um vs 'approximate doubling' (X15)", v("X05") / v("X06"), v("X15"), 0)
## 4c. correlation coefficients (n = 8 sections per species, X48)
n8 <- v("X48"); m1 <- v("X51"); s1 <- uncertainty[match("X51", recs$record_id)]
t1 <- m1 / (s1 / sqrt(n8))
add("corr_t_mouse", "one-sample t from the mouse mean 0.2 and +/- 0.53 read as SD (n = 8) vs t(7) X53",
  t1, v("X53"), hu("X53") + sqrt(n8) / s1 * hu("X51") + m1 * sqrt(n8) / s1^2 * 0.005,   # 0.005: half unit of 0.53
  "supports reading 0.2 +/- 0.53 as the mouse mean +/- SD")
lo <- ci[match("X52", recs$record_id), 1]; hi <- ci[match("X52", recs$record_id), 2]
m2 <- v("X52"); se2 <- (hi - lo) / (2 * stats::qt(0.975, n8 - 1)); t2 <- m2 / se2
add("corr_t_macaque", "one-sample t from the macaque mean -0.34 and its 95% CI [-0.46, -0.2] (n = 8) vs t(7) X54",
  t2, v("X54"), hu("X54") + abs(t2) * (0.005 + 0.05) / (hi - lo) + 0.005 / se2,
  "CI bound -0.2 printed with one decimal")
sp <- sqrt((s1^2 + (se2 * sqrt(n8))^2) / 2); t3 <- (m2 - m1) / (sp * sqrt(2 / n8))
add("corr_t_between", "pooled two-sample t (macaque vs mouse, 8 + 8 sections) vs t(14) X55",
  t3, v("X55"), hu("X55") + (0.05 + 0.005) / (sp * sqrt(2 / n8)))
## 4d. cell size and the size-analysis sample
btw <- function(id, x, a, b, basis) add(id, basis, v(x), (v(a) + v(b)) / 2,
  abs(v(a) - v(b)) / 2 + hu(x), "a pooled mean must lie between the species means")
btw("size_PV_between", "X60", "X64", "X63", "pooled PV-IR 15.2 within mouse 14.5 - macaque 15.3")
btw("size_CB_between", "X61", "X67", "X66", "pooled CB-IR 13.5 within macaque 13.1 - mouse 15.3")
add("size_n_total_vs_single", "X56 vs cells counted minus coexpressing (X08 + X11 - (X30 x X08 + X31 x X11) / 100)",
  v("X56"), v("X08") + v("X11") - (v("X30") * v("X08") + v("X31") * v("X11")) / 100,
  (hu("X30") * v("X08") + hu("X31") * v("X11")) / 100, "the size analysis appears to use the single-labelled cells")
add("size_n_mouse", "X57 vs single-labelled mouse cells (X22 x X08 / 100)", v("X57"), v("X22") * v("X08") / 100,
  hu("X22") * v("X08") / 100, "89.7% of 770 implies 691 single-labelled mouse cells; 690 printed (one cell fewer)")
add("size_n_macaque", "X58 vs single-labelled macaque cells (X23 x X11 / 100)", v("X58"), v("X23") * v("X11") / 100,
  hu("X23") * v("X11") / 100)
onl <- function(id, df_id, a, b, basis) add(id, basis, v(df_id) + 2 * LAYERS,
  (v(a) * v("X08") + v(b) * v("X11")) / 100, (hu(a) * v("X08") + hu(b) * v("X11")) / 100,
  "N = error df + 10 (species x layer cells)")
onl("size_n_PV_vs_PV_only", "X65", "X24", "X27", "PV-IR N in the size ANOVA vs PV-only cells (mouse + macaque)")
onl("size_n_CB_vs_CB_only", "X68", "X25", "X28", "CB-IR N in the size ANOVA vs CB-only cells (mouse + macaque)")
onl("size_n_CR_vs_CR_only", "X69", "X26", "X29", "CR-IR N in the size ANOVA vs CR-only cells (mouse + macaque)")
## 4e. the Discussion's comparisons
rel <- function(a, b) 100 * (v(a) / v(b) - 1)
reltol <- function(a, b, target) hu(target) + 100 * (hu(a) / v(b) + v(a) * hu(b) / v(b)^2)
add("disc_PV_size", "100 x (macaque PV 15.3 / mouse 14.5 - 1) vs 'approximately 5% larger' (X70)",
  rel("X63", "X64"), v("X70"), reltol("X63", "X64", "X70"))
add("disc_PV_prevalence", "100 x (macaque PV only 48 / mouse 42 - 1) vs '14% higher' (X71)",
  rel("X27", "X24"), v("X71"), reltol("X27", "X24", "X71"), "PV+ (any) 49 vs 45 would give 8.9%")
add("disc_CB_size", "100 x (1 - macaque CB 13.1 / mouse 15.3) vs '17% smaller' (X72)",
  -rel("X67", "X66"), v("X72"), reltol("X67", "X66", "X72"),
  "kept as printed: 17% = mouse / macaque - 1 (16.8%); the macaque is 14.4% smaller")
add("disc_CB_prevalence", "100 x (macaque CB only 29 / mouse 24 - 1) vs '21% higher' (X73)",
  rel("X28", "X25"), v("X73"), reltol("X28", "X25", "X73"), "CB+ (any) is lower in the macaque (31 vs 33)")
dens <- (v("X11") / v("X05")) / (v("X08") / v("X06"))
add("abundance_78", "cells per ~100-um bin, macaque / mouse (X11 / X05) / (X08 / X06) vs 1 + X14 / 100",
  dens, 1 + v("X14") / 100, NA, status = "not_evaluable",
  sprintf(paste("not evaluable: the cortical depths are not printed; the bin counts give %.2f (+%.0f%%);",
    "+78%% needs a depth ratio of about %.2f"), dens, 100 * (dens - 1), (v("X11") / v("X08")) / (1 + v("X14") / 100)))
table_checks <- do.call(rbind, ck)
message("Table checks: ", sum(table_checks$status == "pass"), " pass, ", sum(table_checks$status == "mismatch"),
  " mismatch, ", sum(table_checks$status == "not_evaluable"), " not evaluable (of ", nrow(table_checks), ")")
if (any(table_checks$status == "mismatch"))
  warning(sum(table_checks$status == "mismatch"), " table check(s) differ beyond rounding; values kept as printed ",
    "(see the README).", call. = FALSE)

## 5. WRITE CSV + PUBLIC TSV --------------------------------------------------
utils::write.csv(final.dataframe, final_csv, row.names = FALSE, na = "", fileEncoding = "UTF-8")
if (!is.na(tsv_dir) && dir.exists(tsv_dir)) {
  filecodes    <- read_excel(file.path(base, "__ReadMe.xlsx"), sheet = "Sheet1")
  item_encoded <- filecodes$`Item encoded`[match(item_name, filecodes$`Item name`)]
  if (length(item_encoded) != 1L || is.na(item_encoded) || !nzchar(item_encoded) ||
      grepl("_$|\\s", item_encoded))
    stop("No usable 'Item encoded' in __ReadMe.xlsx for ", item_name,
         " -- register it first (Kooijmans_etal_2020_registry_rows.csv).", call. = FALSE)
  utils::write.table(final.dataframe, file.path(tsv_dir, paste0(item_encoded, ".tsv")),
    sep = "\t", row.names = FALSE, na = "", fileEncoding = "UTF-8")
} else warning("__Public not mounted; TSV not written -- copy later")
message("Built ", item_name, ": ", nrow(final.dataframe), " rows x ", ncol(final.dataframe), " cols")
