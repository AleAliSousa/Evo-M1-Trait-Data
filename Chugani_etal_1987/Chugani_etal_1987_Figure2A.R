# Common figure-matrix fields; retain legacy calculation names internally.
local({
  a <- grep('^--file=',commandArgs(FALSE),value=TRUE)
  p <- if (length(a)) sub('^--file=','',a[1]) else NULL
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { p <- fr$ofile; break }
  if (is.null(p)) stop('Run this saved figure script with Rscript or source().')
  d <- dirname(normalizePath(p))
  while (!file.exists(file.path(d,'_helpers','figure_matrix_format.R')) && dirname(d)!=d) d <- dirname(d)
  source(file.path(d,'_helpers','figure_matrix_format.R'),local=.GlobalEnv)
})
## Chugani_etal_1987_Figure2A.R -- constructed snapshot (digitised figure) -> analysis CSV + public TSV
##
## Chugani, H. T., Phelps, M. E., & Mazziotta, J. C. (1987). Positron emission tomography
## study of human brain functional development. Ann. Neurol. 22, 487-497.
## doi:10.1002/ana.410220408
##
## THE ITEM IS A FIGURE (constructed snapshot). FIG 2 plots absolute lCMRGlc against
## age. PANEL A (p. 492): absolute lCMRGlc for four regions of cerebral cortex --
## filled square = Frontal cortex, filled circle = Parietal cortex, open circle =
## Temporal cortex, filled triangle = Occipital cortex.
## Caption: in infants and children each point is ONE patient of Table 1 (29 of them);
## the rightmost point of each series is the mean of 7 normal adults aged 19-30 years,
## plotted with the symbol size equal to its SEM. These are 30 possible cohort cells per series.
##
## The pages are grey SCANS; the points were pixel-digitised from the embedded page
## bitmaps by Chugani_etal_1987_Figure2_extract.py (axis calibration + glyph template
## matching, constrained to the 29 printed patient ages). The current frozen snapshot
## retains those 101 readings and one subsequently recovered temporal ring.
## See the README for patient-identity limits and unresolved composite marks.
## value_origin = digitised_from_figure on every row; data_role = primary.
## 0. PATHS --------------------------------------------------------
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and click Source (save first).", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))
base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})
setwd(folder)
snapshot_csv <- file.path(folder, paste0(item_name, "_snapshot.csv"))
final_csv    <- file.path(folder, paste0(item_name, ".csv"))
tsv_dir      <- if (!is.na(base)) file.path(base, "__Public", "comparative-data") else NA
invisible(Sys.setlocale("LC_CTYPE", "en_US.UTF-8"))

## 1. PACKAGES ------------------------------------------------------
suppressPackageStartupMessages({ library(tidyverse); library(readxl) })

## 1b. SPECIES KEY (collection-scoped: _keys/General, source_publication = folder name)
key_file <- file.path(base, "_keys", "General", "species_key.csv")
key <- figure_read_csv(key_file, stringsAsFactors = FALSE, encoding = "UTF-8")
key <- key[trimws(key$source_publication) == basename(folder), , drop = FALSE]
if (nrow(key) == 0L)
  stop("No species_key rows for source_publication == '", basename(folder), "' in ", key_file, call. = FALSE)
resolve <- function(x) {
  out <- key$accepted_name[match(tolower(trimws(x)), tolower(trimws(key$variant_name)))]
  bad <- unique(x[is.na(out) & !is.na(x) & nzchar(x)])
  if (length(bad)) stop("Printed names missing from species key: ", paste(bad, collapse = "; "), call. = FALSE)
  out
}
resolve_basis <- function(x) key$basis[match(tolower(trimws(x)), tolower(trimws(key$variant_name)))]

## 2. LOAD (frozen snapshot -- the digitisation as captured) -----------------
snap <- figure_read_csv(snapshot_csv, comment.char = "#", stringsAsFactors = FALSE, encoding = "UTF-8")
stopifnot(nrow(snap) == 102, all(c("panel","series_as_printed","plot_symbol",
          "subject_slot","age_as_printed_Table1","lCMRGlc_umol_min_100g") %in% names(snap)))

## 3. CLEAN -------------------------------------------------------------
## printed age strings -> decimal years (the snapshot keeps the printed string)
age_to_years <- function(x) {
  n <- suppressWarnings(as.numeric(sub("^([0-9.]+)\\s+.*$", "\\1", x)))
  ifelse(grepl("^adult", x), NA_real_,
  ifelse(grepl("day",   x), n / 365.25,
  ifelse(grepl("week",  x), n * 7 / 365.25,
  ifelse(grepl("month", x), n / 12,
  ifelse(grepl("year",  x), n, NA_real_)))))
}
# Existing observations retain capture order and stable keys. New glyphs without
# a defensible patient slot have a source-coordinate key.
slotted <- nzchar(snap$subject_slot)
snap$point_id <- sprintf("%s_x%d_y%d", snap$panel, snap$px_x, snap$px_y)
snap$point_id[slotted] <- sprintf("%s_%s_%s", snap$panel[slotted], snap$subject_slot[slotted],
                                  abbreviate(gsub("[^A-Za-z]", "", snap$series_as_printed[slotted]), 6))
stopifnot(!anyDuplicated(snap$point_id))
final.dataframe <- snap %>%
  transmute(point_id,
            panel,
            species_as_published = "human",
            Species       = resolve("human"),
            species_basis = resolve_basis("human"),
            structure_as_printed = series_as_printed,
            plot_symbol,
            subject_slot,
            observation_level = ifelse(subject_slot == "Adult",
                                       "group mean of 7 normal adults aged 19-30 y",
                                       "individual plotted measurement; patient identity not source-labelled"),
            age_as_printed = age_as_printed_Table1,
            age_years      = round(age_to_years(age_as_printed_Table1), 4),
            age_years_from_abscissa,
            lCMRGlc.umol_min_100g = lCMRGlc_umol_min_100g,
            ncc_score = ncc,
            value_origin   = "digitised_from_figure",
            value_precision = "+/- 0.3 umol/min/100 g (digitisation; see README)",
            data_role = "primary")

# Adult uncertainty is printed in Table2, explicitly linked by the figure caption.
# Preserve every frozen digitized mean and age; append the independently printed mean/SEM.
final.dataframe$adult_mean_Table2_umol_min_100g <- snap$adult_mean_Table2_umol_min_100g
final.dataframe$adult_sem_Table2_umol_min_100g <- snap$adult_sem_Table2_umol_min_100g
final.dataframe$adult_uncertainty_source <- snap$adult_uncertainty_source
final.dataframe$subject_assignment_basis <- snap$subject_assignment_basis
final.dataframe$source_patient_identity_status <- snap$source_patient_identity_status

## 4. TABLE CHECKS (HOWTO 7a) -- digitised points vs this paper's own Table 2 --------
## Table 2 prints the mean lCMRGlc of the same patients, by the same four age bins
## (n = 7 / 4 / 12 / 6) plus the adult group, for every series plotted here. The bin
## means are recomputed from the resolved points and compared.
T2 <- tibble::tribble(
  ~structure_as_printed, ~bin, ~printed,
  "Frontal cortex", "Birth-1 year", 19.68,
  "Frontal cortex", "1-2 years", 29.65,
  "Frontal cortex", "3-8 years", 54.01,
  "Frontal cortex", "9-15 years", 44.59,
  "Frontal cortex", "Adult", 27.11,
  "Parietal cortex", "Birth-1 year", 20.23,
  "Parietal cortex", "1-2 years", 28.76,
  "Parietal cortex", "3-8 years", 53.98,
  "Parietal cortex", "9-15 years", 43.1,
  "Parietal cortex", "Adult", 24.15,
  "Temporal cortex", "Birth-1 year", 20.0,
  "Temporal cortex", "1-2 years", 28.64,
  "Temporal cortex", "3-8 years", 48.94,
  "Temporal cortex", "9-15 years", 40.05,
  "Temporal cortex", "Adult", 23.98,
  "Occipital cortex", "Birth-1 year", 20.54,
  "Occipital cortex", "1-2 years", 30.39,
  "Occipital cortex", "3-8 years", 56.35,
  "Occipital cortex", "9-15 years", 45.66,
  "Occipital cortex", "Adult", 26.85

)
bin_of <- function(a, slot) ifelse(slot == "Adult", "Adult",
                            ifelse(a <= 0.99, "Birth-1 year",
                            ifelse(a <= 2.5, "1-2 years",
                            ifelse(a <= 8.99, "3-8 years", "9-15 years"))))
obs <- final.dataframe %>%
  mutate(bin = bin_of(coalesce(age_years, age_years_from_abscissa), subject_slot)) %>%
  group_by(structure_as_printed, bin) %>%
  summarise(observed = round(mean(lCMRGlc.umol_min_100g), 2), n_resolved = dplyr::n(),
            .groups = "drop")
n_expected <- c("Birth-1 year" = 7, "1-2 years" = 4, "3-8 years" = 12, "9-15 years" = 6, "Adult" = 1)
table_checks <- T2 %>%
  left_join(obs, by = c("structure_as_printed", "bin")) %>%
  transmute(check_id = paste0("fig_vs_Table2_", gsub("[^A-Za-z0-9]+", "", structure_as_printed),
                              "_", gsub("[^A-Za-z0-9]+", "", bin)),
            basis = paste0("mean of the resolved Fig. 2 points vs the Table 2 mean: ",
                           structure_as_printed, ", ", bin),
            observed, printed,
            difference = round(observed - printed, 2),
            ## isolated markers reproduce Table 2 to +/- 0.3 (the 13 adult points);
            ## a bin mean computed from an incomplete set of resolved points can
            ## legitimately differ further, so the tolerance scales with the fraction
            ## of that bin's points that could be resolved.
            tolerance = round(0.3 + 3.0 * (1 - n_resolved / n_expected[bin]), 2),
            note = paste0(n_resolved, " of ", n_expected[bin], " plotted points resolved")) %>%
  mutate(status = ifelse(is.na(observed), "not_evaluable",
                  ifelse(abs(difference) <= tolerance, "pass", "mismatch")))

## WRITE CSV + PUBLIC TSV ---------------------------------------------
write.csv(final.dataframe, final_csv, row.names = FALSE, na = "", fileEncoding = "UTF-8")
if (!is.na(tsv_dir) && dir.exists(tsv_dir)) {
  filecodes    <- read_excel(file.path(base, "__ReadMe.xlsx"), sheet = "Sheet1")
  item_encoded <- filecodes$`Item encoded`[match(item_name, filecodes$`Item name`)]
  if (length(item_encoded) != 1L || is.na(item_encoded) || !nzchar(item_encoded) ||
      grepl("_$", item_encoded))
    stop("No usable 'Item encoded' in __ReadMe.xlsx for ", item_name,
         " -- refusing to write NA.tsv.", call. = FALSE)
  write.table(final.dataframe, file.path(tsv_dir, paste0(item_encoded, ".tsv")),
              sep = "\t", row.names = FALSE, na = "", fileEncoding = "UTF-8")
} else warning("__Public not mounted; TSV not written -- copy later")
if (exists("table_checks")) {
  bad <- table_checks[table_checks$status != "pass", , drop = FALSE]
  cat("table_checks:", nrow(table_checks), "checks,", nrow(bad), "not pass\n")
  if (nrow(bad)) print(as.data.frame(bad), row.names = FALSE)
}
cat("Built", item_name, ":", nrow(final.dataframe), "rows x", ncol(final.dataframe), "cols\n")

# Save the common layout after the source-specific calculations.
format_figure_outputs("Chugani_etal_1987_Figure2A")
