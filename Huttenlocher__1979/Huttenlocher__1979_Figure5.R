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
## Huttenlocher__1979_Figure5.R -- constructed snapshot (digitised figure) -> analysis CSV + public TSV
##
## Huttenlocher, P. R. (1979). Synaptic density in human frontal cortex: developmental
## changes and effects of aging. Brain Res. 163, 195-205. doi:10.1016/0006-8993(79)90349-4
##
## THE ITEM IS A FIGURE (constructed snapshot). The paper publishes no data table at all:
## every value lives in a figure.
## FIG. 5 (p. 203) plots the mean number of synapses per neuron against age, as open
## triangles with +/- 1 S.D. confidence limits. IT IS A DERIVED FIGURE: the caption says
## 'derived from data of the present study', and p. 202 states the value was calculated
## from packing density together with synaptic density -- i.e. Fig. 3 / Fig. 4. It is NOT
## independent evidence; see the definitions Note and the README.
##
## The page is a grey SCAN; the markers were pixel-digitised from the embedded page bitmap
## by Huttenlocher__1979_Figure5_snapshot.R, which wrote the frozen
## Huttenlocher__1979_Figure5_snapshot.csv. value_origin = digitised_from_figure on every row.
##
## THE ABSCISSA IS BROKEN AND PIECEWISE LINEAR, and two of its columns ('Adult',
## 'Aged (74-90)') are CATEGORICAL, not numeric ages. age_years is NA for those; where a
## marker falls inside an axis-break gap the age is extrapolated from the nearer printed
## segment and age_in_axis_break = yes -- such an age is not an exact reading.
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
stopifnot(nrow(snap) == 10)
# Source ordinate calibration from the five printed ticks (10 to 2 in 10^4).
cap_to_count <- function(px_y) (-0.026281163554484187 * px_y + 18.336378172474866) * 10000

## 3. CLEAN -------------------------------------------------------------
final.dataframe <- snap %>%
  arrange(plot_symbol, px_x) %>%
  transmute(point_id = sprintf("%s_%s_%02d", figure, abbreviate(gsub("[^A-Za-z]", "", plot_symbol), 6),
                               ave(px_x, plot_symbol, FUN = seq_along)),
            species_as_published = "human",
            Species       = resolve("human"),
            species_basis = resolve_basis("human"),
            series_as_printed, plot_symbol,
            age_column,
            age_years = suppressWarnings(as.numeric(age_years_from_abscissa)),
            age_in_axis_break, abscissa_segment,
            Synapses_per_neuron.count = value_in_figure_units * 10000.0,
            lower_SD_endpoint.count = cap_to_count(lower_sd_cap_px_y),
            upper_SD_endpoint.count = cap_to_count(upper_sd_cap_px_y),
            value_origin = "digitised_from_figure",
            value_precision = "+/- 0.05 x 10^4 synapses/neuron (digitisation); age piecewise from a broken abscissa",
            data_role = "primary")

## 4. TABLE CHECKS (HOWTO 7a) ------------------------------------------------
## FIG. 5 IS DERIVED, NOT MEASURED (caption: "derived from data of the present study"; p. 202:
## calculated from packing density together with synaptic density). The check that multiplies each
## triangle by the neuronal density of Fig. 4 and asks whether the product is one of the 22 synaptic
## densities of Fig. 3 needs the Figure4 and Figure3 snapshots, so it lives in
## internal_checks/Huttenlocher__1979_Figure5_internal_check.R (HOWTO 7b); this item reads only its
## own snapshot. The checks below use only the Figure5 snapshot.
H <- final.dataframe
table_checks <- tibble::tribble(
  ~check_id, ~basis, ~observed, ~printed, ~tolerance, ~note,
  "n_points",     "triangles resolved in Fig. 5", nrow(final.dataframe), 10, 0,
                  "no printed count; matches the 10 open circles of Fig. 4 one for one",
  "birth_value",  "synapses per neuron at birth (p. 202: 'about 10,000 at birth')",
                  round(min(H$Synapses_per_neuron.count, na.rm = TRUE), -2), 10000, 3000, "",
  "oneyear_value","synapses per neuron at age one year (p. 202: 'to 100,000 at age one year')",
                  round(H$Synapses_per_neuron.count[which.min(abs(H$age_years - 1))], -3), 100000, 10000, "") %>%
  mutate(difference = observed - printed,
         status = ifelse(abs(difference) <= tolerance, "pass", "mismatch"))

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
format_figure_outputs("Huttenlocher__1979_Figure5")
