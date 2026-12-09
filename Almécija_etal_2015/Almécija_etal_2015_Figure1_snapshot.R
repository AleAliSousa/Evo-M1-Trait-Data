## Almécija_etal_2015_Figure1_snapshot.R -- constructed snapshot of the fossil values in Figure 1b
## (relative thumb length) from located pixels
##
## Almécija, S., Smaers, J. B., & Jungers, W. L. (2015). The evolution of human and ape hand
## proportions. Nature Communications, 6, 7717. https://doi.org/10.1038/ncomms8717
##
## Figure 1 (article p. 2): panel (b) plots relative thumb length (intrinsic hand proportions,
## IHP = pollical ray length / fourth ray length excluding the distal fourth phalanx) as boxplots
## for 15 extant taxa. Five fossil values are plotted in the same panel: two full-height grey
## projection lines (Ar. ramidus, Pr. heseloni, per the caption) and three short black ticks below
## the Homo sapiens boxplot (Kebara 2, Qafzeh 9, MH2). Only the fossil values are built (owner
## decision, 2026-12-09: digitise the fossil hand proportions; the extant boxplots are summary
## statistics of data largely held elsewhere and are not digitised).
## Source render: 600-dpi rendering of the publisher PDF page (4961 x 6520 px), kept as
## reference_tables/Almécija_etal_2015_Figure1_source.png (sha256 in the item README).
## Pixels (zero-based, upper-left origin) located by Buddy (AI assistant) on 2026-12-09:
##   reference_tables/Almécija_etal_2015_Figure1_axis_calibration.csv    labelled tick centres
##   reference_tables/Almécija_etal_2015_Figure1_digitization_points.csv marker centres and methods
## Arithmetic: value = a + b * centre_x_px, least squares over the 6 labelled ticks
## (residuals within 0.0002, about 0.5 px). Readings rounded to 3 decimal places.
## Frozen guard: stops if an existing snapshot differs.
options(scipen = 999)
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1L])))
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or source() the saved file.", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- sub("_snapshot$", "", tools::file_path_sans_ext(basename(.sp)))   # "Almécija_etal_2015_Figure1"
rd <- function(suffix) utils::read.csv(file.path(folder, "reference_tables", paste0(item_name, suffix)),
  colClasses = "character", na.strings = character(), check.names = FALSE, fileEncoding = "UTF-8")
cal    <- rd("_axis_calibration.csv")
points <- rd("_digitization_points.csv")
num <- function(x) as.numeric(x)

## --- axis calibration ---------------------------------------------------------
fit <- stats::lm(num(cal$tick_value) ~ num(cal$tick_centre_px))
resid_val <- stats::residuals(fit)
message(item_name, ": x calibration from ", nrow(cal), " labelled ticks; ",
        "max |residual| ", format(max(abs(resid_val)), digits = 2), " units (",
        round(max(abs(resid_val)) / stats::coef(fit)[2L], 2), " px); ",
        round(1 / stats::coef(fit)[2L], 1), " px per unit")
cf <- stats::coef(fit)
read_v <- function(x_px) cf[1L] + cf[2L] * x_px
HW <- 4   # reading half-width in px: half the marker stroke width (7-9 px)

fields <- c("record_id", "row_type", "series_as_printed", "plot_symbol", "taxon_as_printed",
            "source_order", "specimen_as_printed", "source_x_px",
            "relative_thumb_length_read", "reading_halfwidth_px",
            "reading_low", "reading_high",
            "data_role", "provenance", "note")
rows <- list()
add <- function(...) {
  z <- stats::setNames(as.list(rep("", length(fields))), fields)
  v <- list(...)
  for (k in names(v)) z[[k]] <- v[[k]]
  rows[[length(rows) + 1L]] <<- z
}
add(row_type = "caption", series_as_printed = paste(
  "Figure 1 | Intrinsic hand proportions of humans and other anthropoid primates.",
  "(a) Drawings of a chimpanzee and human hands are shown to similar scale.",
  "(b) Relative length of the thumb = pollical/fourth ray lengths (minus distal fourth phalanx; see inset).",
  "Box represents the interquartile range, centerline is the median, whiskers represent non-outlier range and dots are outliers.",
  "The ranges of humans and modern apes are highlighted (green and red-shaded areas, respectively).",
  "Samples for each boxplot are Homo sapiens (n = 40), Pan troglodytes (n = 34), Pan paniscus (n = 12), Gorilla beringei (n = 21), Gorilla gorilla (n = 13), Pongo abelii (n = 8), Pongo pygmaeus (n = 19), Hylobatidae (n = 14), Theropithecus (n = 5), Papio (n = 50), Mandrillus (n = 3), Macaca (n = 18), Nasalis (n = 14), Cebus (n = 11) and Alouatta (n = 8).",
  "The values for Pr. heseloni and Ar. ramidus are projected onto the remaining taxa to facilitate visual comparisons."))
add(row_type = "units", series_as_printed = paste(
  "x: relative thumb length (intrinsic hand proportions, IHP), the ratio of the pollical ray long bones (metacarpal, proximal and distal phalanges)",
  "to the fourth ray long bones excluding the distal phalanx (metacarpal, proximal and intermediate phalanges); linear scale, labelled ticks 0.35 to 0.85.",
  "Pixel coordinates are zero-based from the upper-left corner of the 600-dpi render of article p. 2 (4961 x 6520 px), kept as reference_tables/Almécija_etal_2015_Figure1_source.png.",
  "The extant boxplots of the same panel are not digitised (owner scope: fossil values only)."))
add(row_type = "method", series_as_printed = paste(
  "Constructed snapshot from the 600-dpi render of the publisher PDF page. Axis calibration by least squares of tick value on tick centre pixel",
  "(reference_tables/Almécija_etal_2015_Figure1_axis_calibration.csv; residuals within 0.0002). Marker centres located in the render:",
  "the two projection lines as centroids of the neutral-grey column clusters spanning the plot height; the three ticks as connected-component centroids",
  "of the binarised render (reference_tables/Almécija_etal_2015_Figure1_digitization_points.csv). The adjacent MH2 and Qafzeh 9 ticks (centres 12 px apart)",
  "were assigned by the geometry of their label arrows (documented in the digitisation points file and the item README).",
  "Values are read from the calibration and rounded to 3 decimal places. Read by Buddy (AI assistant), 2026-12-09."))
add(row_type = "error_bars", series_as_printed = paste(
  "No error bars are plotted. reading_halfwidth_px (4 px, half the marker stroke width) is the digitisation precision of the marker centre,",
  "expressed as reading_low / reading_high (about +/- 0.0015 in the ratio); it is reading precision, not biological uncertainty.",
  "The Pr. heseloni value is a mean over three specimens and the extant boxplots show sample variation, but no uncertainty is plotted for any fossil value."))
add(row_type = "note", series_as_printed = paste(
  "Cross-check: the same taxa's bar totals in Supplementary Fig. 1 give IHP as thumb-ray total / fourth-ray total = 0.535 (Ar. ramidus, L iteration)",
  "and 0.531 (S iteration) against 0.533 read here; 0.648 (Pr. heseloni) against 0.649; 0.809 (Au. sediba) against 0.804; 0.766 (Ho. neanderthalensis)",
  "against 0.763 -- all within the combined reading precision of the two figures (see Almécija_etal_2015_SupplementaryFigure1 item).",
  "The colour scale of Supplementary Fig. 8 (IHP mapped on the phylogeny) runs from 0.411 to 0.804; its maximum matches the Au. sediba (MH2) tip value read here (0.804)."))
add(row_type = "note", series_as_printed = paste(
  "Fossil Homo sapiens (Qafzeh 9) is built as a fossil specimen of Homo sapiens; it is not the extant species mean (the Homo sapiens boxplot, n = 40, is extant material and is not digitised).",
  "Pierolapithecus is not plotted in this figure (or in any figure of the paper): it appears only in the Supplementary Note 2 discussion and is not built.",
  "Hispanopithecus laietanus has no IHP value: it does not preserve thumb elements (main text, p. 6); its fourth-ray proportions are in the Supplementary Figure 1 item."))

for (i in seq_len(nrow(points))) {
  p <- points[i, ]
  cx_px <- num(p$centre_x_px)
  add(row_type = "data",
      series_as_printed = p$series_as_printed,
      plot_symbol = p$plot_symbol,
      taxon_as_printed = p$taxon_as_printed,
      source_order = i,
      specimen_as_printed = p$specimen_as_printed,
      source_x_px = p$centre_x_px,
      relative_thumb_length_read = format(round(read_v(cx_px), 3), nsmall = 3),
      reading_halfwidth_px = HW,
      reading_low  = format(round(read_v(cx_px - HW), 3), nsmall = 3),
      reading_high = format(round(read_v(cx_px + HW), 3), nsmall = 3),
      data_role = p$data_role,
      provenance = p$provenance,
      note = p$note)
}
snapshot <- do.call(rbind, lapply(rows, function(z) as.data.frame(z, stringsAsFactors = FALSE)))
snapshot$record_id <- sprintf("r%04d", seq_len(nrow(snapshot)))
snapshot <- snapshot[, fields]
stopifnot(sum(snapshot$row_type == "data") == 5L,
          sum(snapshot$data_role == "primary") == 3L,
          sum(snapshot$data_role == "secondary") == 2L)

out <- file.path(folder, paste0(item_name, "_snapshot.csv"))
if (file.exists(out)) {
  old <- utils::read.csv(out, colClasses = "character", na.strings = character(),
                         check.names = FALSE, fileEncoding = "UTF-8")
  if (isTRUE(all.equal(old, snapshot, check.attributes = FALSE))) {
    message(item_name, ": frozen snapshot reproduced identically; not rewritten.")
  } else {
    stop(item_name, ": existing snapshot differs -- frozen snapshot must not change. ",
         "Investigate before overwriting.", call. = FALSE)
  }
} else {
  utils::write.csv(snapshot, out, row.names = FALSE, na = "", fileEncoding = "UTF-8")
  message(item_name, ": snapshot written (", nrow(snapshot), " records, 5 data points).")
}
