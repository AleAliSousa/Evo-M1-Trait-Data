## Almécija_etal_2015_SupplementaryFigure1_snapshot.R -- constructed snapshot of the fossil
## species-mean bars of Supplementary Figure 1 (extrinsic hand proportions) from located pixels
##
## Almécija, S., Smaers, J. B., & Jungers, W. L. (2015). The evolution of human and ape hand
## proportions. Nature Communications, 6, 7717. https://doi.org/10.1038/ncomms8717
##
## Supplementary Figure 1 (supplement p. 1): species-mean extrinsic hand proportions (EHP) as
## paired stacked bars for 23 anthropoid species -- a thumb (pollical) bar of three segments
## (metacarpal, proximal phalanx, distal phalanx) and a fourth-ray bar of three segments
## (metacarpal, proximal phalanx, intermediate phalanx); each segment is the element length in mm
## divided by the cube root of body mass in kg ("relative length", axis 0-80). Six bars are fossil
## (marked with a dagger in the figure): Ho. neanderthalensis, Au. sediba, Ar. ramidus under two
## body-mass iterations (L = 50.8 kg, S = 35.7 kg), Pr. heseloni and Hi. laietanus (fourth ray
## only -- no thumb elements are preserved). Only the fossil bars are built (owner decision,
## 2026-12-09: digitise the fossil hand proportions; the extant species are largely held
## elsewhere and are not digitised).
## Source bitmap: the figure's native raster as embedded in the supplement PDF (1020 x 435 px,
## extracted untouched with pdfimages), kept as
## reference_tables/Almécija_etal_2015_SupplementaryFigure1_source.png (sha256 in the item README).
## Pixels (zero-based, upper-left origin) located by Buddy (AI assistant) on 2026-12-09:
##   reference_tables/Almécija_etal_2015_SupplementaryFigure1_axis_calibration.csv gridline rows
##   reference_tables/Almécija_etal_2015_SupplementaryFigure1_digitization_points.csv segment boundaries
## Arithmetic: value = a + b * Y on row-centre coordinates (Y = row + 0.5), least squares over
## the 6 visible labelled gridlines (residuals within 0.114 units); a segment's relative length
## is the difference of the fitted values at its two boundaries. Readings at 2 decimal places in
## the snapshot; the reader rounds to 1 decimal place for the analysis table.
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
item_name <- sub("_snapshot$", "", tools::file_path_sans_ext(basename(.sp)))   # "Almécija_etal_2015_SupplementaryFigure1"
rd <- function(suffix) utils::read.csv(file.path(folder, "reference_tables", paste0(item_name, suffix)),
  colClasses = "character", na.strings = character(), check.names = FALSE, fileEncoding = "UTF-8")
cal    <- rd("_axis_calibration.csv")
points <- rd("_digitization_points.csv")
num <- function(x) as.numeric(x)

## --- axis calibration (gridline row centres) ----------------------------------
fit <- stats::lm(num(cal$tick_value) ~ I(num(cal$gridline_centre_row_px) + 0.5))
resid_val <- stats::residuals(fit)
message(item_name, ": y calibration from ", nrow(cal), " labelled gridlines; ",
        "max |residual| ", round(max(abs(resid_val)), 3), " units; ",
        round(1 / abs(stats::coef(fit)[2L]), 2), " px per unit")
cf <- stats::coef(fit)
read_v <- function(Y) cf[1L] + cf[2L] * Y
PREC <- 0.3   # reading precision in units (boundary placement +/- 1 px = 0.31, calibration
              # residuals within 0.114; corroborated by the Figure 2b re-read, max diff 0.29)

## --- provenance per taxon -------------------------------------------------------
prov <- c(
  "Ho. neanderthalensis" = "hand of Kebara 2 measured from the original for this study (Methods); first published here",
  "Au. sediba" = "measurements of MH2 taken from published sources (Kivell et al. 2011, ref. 14 of the paper) per the Methods; compiled and plotted here; count once, at Kivell et al. (2011)",
  "Ar. ramidus L" = "measurements of ARA-VP-6/500 taken from published sources (Lovejoy et al. 2009, ref. 2 of the paper) per the Methods, standardised by the authors' large body-mass estimate for the specimen (50.8 kg, quadrupedal reference sample); compiled and plotted here; count once, at Lovejoy et al. (2009)",
  "Ar. ramidus S" = "measurements of ARA-VP-6/500 taken from published sources (Lovejoy et al. 2009, ref. 2 of the paper) per the Methods, standardised by the authors' small body-mass estimate for the specimen (35.7 kg, bipedal reference sample); compiled and plotted here; count once, at Lovejoy et al. (2009)",
  "Pr. heseloni" = "measured from the originals (KNM-KPS 1, KNM-KPS 3 and KNM-RU 2036) for this study (Methods); species mean of the three specimens, each element standardised by body mass before averaging; the KNM-RU 2036 pollical metacarpal length was extracted from the literature (Napier & Davis 1959, ref. 15; Walker & Pickford 1983, ref. 38); first published here",
  "Hi. laietanus" = "manual lengths taken from the original fossil (IPS 18800) for this study (Methods; the specimen was described by Almécija et al. 2007, ref. 17 of the paper); only the fourth ray is preserved and plotted -- the taxon has no thumb bar; first published here")
role <- c(
  "Ho. neanderthalensis" = "primary",
  "Au. sediba" = "secondary",
  "Ar. ramidus L" = "secondary",
  "Ar. ramidus S" = "secondary",
  "Pr. heseloni" = "primary",
  "Hi. laietanus" = "primary")

fields <- c("record_id", "row_type", "series_as_printed", "plot_symbol", "taxon_as_printed",
            "source_order", "ray", "element_as_printed", "bar_x_range_px",
            "segment_bottom_boundary_Y_px", "segment_top_boundary_Y_px",
            "relative_length_read", "reading_precision_units",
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
  "Supplementary Figure 1 | Extrinsic hand proportions of humans, apes and other anthropoid primates.",
  "Species means are displayed for all extant hominid species, selected hylobatids, and one species representative of each non-hominoid anthropoid genus.",
  "Each element length (in mm) has been adjusted by the known or estimated cube root of body mass (in kg) of the individual.",
  "This plot demonstrates the huge disparity in hand proportions among extant hominoids. In comparison to humans, chimpanzees have longer digits and slightly shorter thumbs;",
  "contrarily, gorillas exhibit similar digital length but shorter thumbs; orangutans display longer fingers (longer than chimpanzees) and slightly shorter thumbs;",
  "finally, hylobatids exhibit much longer digits and thumbs. Other relevant observations in non-hominoids: Theropithecus approaches the human intrinsic hand",
  "proportions (Fig. 1b) by a different mechanism (longer pollical and digital metacarpals but much shorter phalanges). Nasalis exhibits chimpanzee-like digital",
  "length with a shorter thumb, but African colobines (not included) would exhibit even shorter ones (they display vestigial thumb elements).",
  "Fossil species are indicated (dagger)."))
add(row_type = "units", series_as_printed = paste(
  "y: relative length -- each manual element length in mm divided by the cube root of the individual's body mass in kg (the paper's extrinsic hand proportion, EHP);",
  "linear scale, labelled gridlines 0 to 80. Each species carries two stacked bars: the thumb (pollical) bar stacks the pollical metacarpal, pollical proximal phalanx",
  "and pollical distal phalanx; the fourth-ray bar stacks the fourth metacarpal, fourth proximal phalanx and fourth intermediate phalanx (bottom to top).",
  "Pixel coordinates are zero-based from the upper-left corner of the native bitmap embedded in the supplement PDF (1020 x 435 px), kept as",
  "reference_tables/Almécija_etal_2015_SupplementaryFigure1_source.png. The extant species' bars are not digitised (owner scope: fossil values only)."))
add(row_type = "method", series_as_printed = paste(
  "Constructed snapshot from the figure's native bitmap. Axis calibration by least squares of gridline value on gridline row centre",
  "(reference_tables/Almécija_etal_2015_SupplementaryFigure1_axis_calibration.csv; residuals within 0.114 units; the fit places value 0 at row-centre Y = 304.59,",
  "matching the printed axis line). Segment boundaries were located along each bar's centre columns: the median colour of each row was classified against the six",
  "legend swatch colours sampled from the figure itself, and boundaries were placed at the colour transitions (one-pixel gridline artefact rows inside segments bridged);",
  "the located boundaries are in reference_tables/Almécija_etal_2015_SupplementaryFigure1_digitization_points.csv. Segment values are differences of fitted boundary",
  "values, carried at 2 decimal places in the snapshot and rounded to 1 decimal place in the analysis table. Read by Buddy (AI assistant), 2026-12-09."))
add(row_type = "error_bars", series_as_printed = paste(
  "No error bars are plotted (the bars are species means). Reading precision is +/- 0.3 relative-length units per segment (boundary placement about +/- 1 px = 0.31 units;",
  "gridline calibration residuals within 0.114 units), expressed as reading_low / reading_high; it is digitisation precision, not biological variation.",
  "An independent re-read of the three fossil taxa also plotted in main-text Figure 2b agreed with every segment within 0.29 units",
  "(reference_tables/Almécija_etal_2015_SupplementaryFigure1_fig2b_crosscheck.csv)."))
add(row_type = "note", series_as_printed = paste(
  "Internal consistency: the Ar. ramidus L and S bars are the same specimen (ARA-VP-6/500) under the paper's two body-mass estimates (50.8 and 35.7 kg), so every S value",
  "should exceed the corresponding L value by the cube-root ratio (50.8/35.7)^(1/3) = 1.124. Read ratios: thumb totals 22.78/20.34 = 1.120, fourth-ray totals 42.94/38.05 = 1.129.",
  "Cross-figure: thumb-total / fourth-ray-total reproduces the Figure 1 relative thumb length for the same taxa within 0.006 (see the Figure 1 item)."))
add(row_type = "note", series_as_printed = paste(
  "Hi. laietanus has no thumb bar: the fossil preserves no thumb elements (main text, p. 6), and the paper's fourth-ray-only analysis (main Fig. 6) is the reason it appears",
  "in this figure at all. Ateles geoffroyi (extant, not built) likewise shows only a fourth-ray bar. Qafzeh 9 (fossil Homo sapiens) has no bar in this figure:",
  "the EHP sample's Homo sapiens bar is the extant species mean; Qafzeh 9's hand proportion is carried by the Figure 1 item."))

for (i in seq_len(nrow(points))) {
  p <- points[i, ]
  v <- read_v(num(p$top_boundary_Y_px)) - read_v(num(p$bottom_boundary_Y_px))
  add(row_type = "data",
      series_as_printed = "Supplementary Fig. 1 species-mean stacked bars",
      plot_symbol = "stacked bar segment",
      taxon_as_printed = p$taxon_as_printed,
      source_order = i,
      ray = p$ray,
      element_as_printed = p$element_as_printed,
      bar_x_range_px = p$bar_x_range_px,
      segment_bottom_boundary_Y_px = p$bottom_boundary_Y_px,
      segment_top_boundary_Y_px = p$top_boundary_Y_px,
      relative_length_read = format(round(v, 2), nsmall = 2),
      reading_precision_units = PREC,
      reading_low  = format(round(v - PREC, 2), nsmall = 2),
      reading_high = format(round(v + PREC, 2), nsmall = 2),
      data_role = role[[p$taxon_as_printed]],
      provenance = prov[[p$taxon_as_printed]],
      note = p$note)
}
snapshot <- do.call(rbind, lapply(rows, function(z) as.data.frame(z, stringsAsFactors = FALSE)))
snapshot$record_id <- sprintf("r%04d", seq_len(nrow(snapshot)))
snapshot <- snapshot[, fields]
stopifnot(sum(snapshot$row_type == "data") == 33L,
          sum(snapshot$data_role == "primary") == 15L,
          sum(snapshot$data_role == "secondary") == 18L)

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
  message(item_name, ": snapshot written (", nrow(snapshot), " records, 33 data segments).")
}
