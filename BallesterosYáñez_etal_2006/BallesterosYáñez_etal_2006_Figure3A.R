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
folder <- local({
  for (fr in rev(sys.frames())) {
    p <- fr$ofile
    if (is.null(p)) p <- fr$file
    if (is.character(p) && length(p) == 1L && file.exists(p) &&
        grepl("\\.R$", p) && startsWith(basename(p), basename(dirname(normalizePath(p)))))
      return(normalizePath(p))
  }
  argv <- commandArgs(FALSE)
  p <- sub("^--file=", "", argv[grepl("^--file=", argv)])
  if (length(p) == 1L && file.exists(p)) return(normalizePath(p))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Cannot locate this build script; use Rscript or source().")
})
base <- sub("\\.R$", "", basename(folder))
folder <- dirname(folder)
item_name <- base
root <- folder
while (!file.exists(file.path(root, "__ReadMe.xlsx")) && dirname(root) != root)
  root <- dirname(root)
filecodes <- readxl::read_excel(file.path(root, "__ReadMe.xlsx"), sheet = "Sheet1")
## NFC on both sides: macOS may hand back the accented folder/file name decomposed (NFD).
nfc <- function(x) if (requireNamespace("stringi", quietly = TRUE)) stringi::stri_trans_nfc(x) else x
item_encoded <- filecodes[["Item encoded"]][match(nfc(item_name), nfc(filecodes[["Item name"]]))]
stopifnot(length(item_encoded) == 1L, !is.na(item_encoded), !grepl("_$", item_encoded))
snapshot <- figure_read_csv(file.path(folder, paste0(item_name, "_snapshot.csv")),
                           check.names = FALSE, stringsAsFactors = FALSE, na.strings = "", fileEncoding = "UTF-8")
context <- figure_read_csv(file.path(folder, "reference_tables", paste0(item_name, "_context.csv")), stringsAsFactors = FALSE, fileEncoding = "UTF-8")
final.dataframe <- do.call(rbind, lapply(seq_len(nrow(snapshot)), function(i) {
  do.call(rbind, lapply(seq.int(2L, ncol(snapshot)), function(j) {
    label <- names(snapshot)[j]
    data.frame(species_as_published = context$species_as_published, area_as_published = sub("_[23]D$", "", gsub("V2L_TeA", "V2L/TeA", label)),
      analysis_dimension = sub(".*_([23])D$", "\\1-D", label), distance_from_soma_um = snapshot$distance_um[i],
      sholl_intersections_mean_approx = as.numeric(snapshot[i, j]), n_individuals = as.integer(context$n_individuals),
      n_cells_per_area = as.integer(context$n_per_area_per_mouse) * as.integer(context$n_individuals), hemisphere = context$hemisphere, cortical_layer = context$cortical_layer, data_role = "primary",
      method = "Sholl analysis; 2-D circles or 3-D Neurolucida spheres at 25 µm intervals",
      value_basis = "approximate digitized figure point; not author-supplied numeric data",
      source_locus = "Figure 3A, PDF p. 4, printed p. 406", stringsAsFactors = FALSE)
  }))
}))

# Independently separable source cap tips; the source does not define their statistic.
u <- figure_read_csv(file.path(folder, "reference_tables", paste0(item_name, "_uncertainty_readings.csv")), stringsAsFactors=FALSE)
final.dataframe$source_uncertainty_lower_endpoint_approx <- NA_real_
final.dataframe$source_uncertainty_upper_endpoint_approx <- NA_real_
final.dataframe$uncertainty_type_as_published <- "unspecified"
final.dataframe$uncertainty_reading_status <- "not independently resolved; do not infer endpoint or absence"
for (i in seq_len(nrow(u))) {
  area <- gsub("V2L_TeA", "V2L/TeA", sub("_[23]D$", "", u$series_as_snapshot[i]))
  dimension <- sub(".*_([23])D$", "\\1-D", u$series_as_snapshot[i])
  j <- which(final.dataframe$area_as_published == area & final.dataframe$analysis_dimension == dimension &
             final.dataframe$distance_from_soma_um == u$distance_um[i])
  stopifnot(length(j)==1L)
  convert <- function(y) round((u$axis_zero_y_px[i]-y) /
                        (u$axis_zero_y_px[i]-u$axis_30_y_px[i])*u$axis_upper_value[i], 1)
  final.dataframe$source_uncertainty_lower_endpoint_approx[j] <- convert(u$lower_cap_y_px[i])
  final.dataframe$source_uncertainty_upper_endpoint_approx[j] <- convert(u$upper_cap_y_px[i])
  final.dataframe$uncertainty_reading_status[j] <- if (!is.na(u$lower_cap_y_px[i]) && !is.na(u$upper_cap_y_px[i]))
    "two separately visible caps; approximate native-pixel reading" else
    "one separately visible cap; opposite endpoint unresolved, not inferred"
}

dir.create(file.path(root, "__Public", "comparative-data"), recursive = TRUE, showWarnings = FALSE)
# Check the existing observation identities and metadata before replacing the outputs.
p <- file.path(root, "__Public", "comparative-data", paste0(item_encoded, ".tsv"))
if (file.exists(p)) {
  old <- figure_read_delim(p, check.names = FALSE, stringsAsFactors = FALSE, na.strings = "", fileEncoding = "UTF-8")
  stable <- setdiff(intersect(names(old), names(final.dataframe)),
                    c("sholl_intersections_mean_approx", "source_uncertainty_lower_endpoint_approx", "source_uncertainty_upper_endpoint_approx",
                      "uncertainty_type_as_published", "uncertainty_reading_status"))
  stopifnot(isTRUE(all.equal(old[stable], final.dataframe[stable], check.attributes = FALSE)))
}
utils::write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")), row.names = FALSE, na = "", fileEncoding = "UTF-8")
utils::write.table(final.dataframe, p, sep = "\t", row.names = FALSE, quote = TRUE, na = "", fileEncoding = "UTF-8")

# Save the common layout after the source-specific calculations.
format_figure_outputs("BallesterosYáñez_etal_2006_Figure3A")
