## Tower__1954_Figure1_snapshot.R -- constructed snapshot of Figure 1 (log-log scatter) from located pixels
##
## Tower, D. B. (1954). Structural and functional organization of mammalian cerebral cortex:
## The correlation of neurone density with brain size; cortical neurone density in the fin
## whale (Balaenoptera physalus L.) with a note on the cortical neurone density in the Indian
## elephant. Journal of Comparative Neurology, 101(1), 19-51. https://doi.org/10.1002/cne.901010103
##
## Figure 1, printed p. 25 (PDF p. 7): neurone density in the cerebral cortex of various adult
## mammals against average total brain weight, both axes log scales. The native bitmap of the
## page (CCITT, 300 dpi, 2849 x 1950 px) is kept untouched as
## reference_tables/Tower__1954_Figure1_source.png (sha256 in the item README).
## Pixels (zero-based, upper-left origin) located by Buddy (AI assistant) on 2026-12-09:
##   reference_tables/Tower__1954_Figure1_axis_calibration.csv    labelled tick centres of both axes
##   reference_tables/Tower__1954_Figure1_digitization_points.csv marker centres and how each was located
## Arithmetic: log10(value) = a + b * centre_px, fitted by least squares over the labelled ticks
## of each axis (x: 13 ticks, residuals within 2.0 px; y: 6 ticks, within 0.7 px). The y axis is
## labelled in thousands of neurones per cu. mm.; readings are converted to neurones per cu. mm.
## and rounded to 3 significant figures. No fit to the data points, no smoothing.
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
item_name <- sub("_snapshot$", "", tools::file_path_sans_ext(basename(.sp)))   # "Tower__1954_Figure1"
rd <- function(suffix) utils::read.csv(file.path(folder, "reference_tables", paste0(item_name, suffix)),
  colClasses = "character", na.strings = character(), check.names = FALSE, fileEncoding = "UTF-8")
cal    <- rd("_axis_calibration.csv")
points <- rd("_digitization_points.csv")
num <- function(x) as.numeric(x)

## --- axis calibrations -------------------------------------------------------
fit_axis <- function(axis) {
  d <- cal[cal$axis == axis, ]
  fit <- stats::lm(log10(num(d$tick_value)) ~ num(d$tick_centre_px))
  resid_px <- stats::residuals(fit) / stats::coef(fit)[2L]
  message(item_name, ": ", axis, " calibration from ", nrow(d), " labelled ticks; ",
          "max |residual| ", round(max(abs(resid_px)), 2), " px; ",
          round(1 / stats::coef(fit)[2L], 1), " px per decade")
  stats::coef(fit)
}
cx <- fit_axis("x")   # log10(brain weight in gm) = cx[1] + cx[2] * x_px
cy <- fit_axis("y")   # log10(density in thousands per cu. mm.) = cy[1] + cy[2] * y_px
read_w <- function(x_px) 10^(cx[1L] + cx[2L] * x_px)
read_n <- function(y_px) 1000 * 10^(cy[1L] + cy[2L] * y_px)   # neurones per cu. mm.

## --- provenance per series ---------------------------------------------------
prov <- c(
  "x_primary_elephant" = "counted for the present study (3 sections of cerebral cortex from the Indian elephant brain M 140-43; text average 6900 per cu. mm., printed p. 24); first published here",
  "x_primary_whale"    = "counted for the present study (14 sections of cerebral cortex from the fin whale brains Cst I and C293; text average 6800 per cu. mm., printed p. 23); first published here",
  "x" = "value from Tower and Elliott (1952a), re-plotted here; brain weight from Count (1947) per the caption; count once, at Tower and Elliott (1952a)",
  "d" = "value from Shariff (1953) for agranular cortex, obtained by his indirect method, re-plotted here; brain weight from Count (1947) and Shariff (1953) per the caption; count once, at Shariff (1953)",
  "s" = "value averaged by Tower from data of Sugita (1918a) for rat cortex; count once, at Sugita (1918a)",
  "e" = "value calculated by Tower from data of von Economo (1926) for human cortex; count once, at von Economo (1926)")

fields <- c("record_id", "row_type", "series_as_printed", "plot_symbol", "taxon_as_printed",
            "source_order", "brain_weight_g_as_captioned", "source_x_px", "source_y_px",
            "neurone_density_read_per_cu_mm", "reading_halfwidth_px",
            "reading_low_per_cu_mm", "reading_high_per_cu_mm",
            "data_role", "provenance", "note")
rows <- list()
add <- function(...) {
  z <- stats::setNames(as.list(rep("", length(fields))), fields)
  v <- list(...)
  for (k in names(v)) z[[k]] <- v[[k]]
  rows[[length(rows) + 1L]] <<- z
}
add(row_type = "caption", series_as_printed = paste(
  "Fig. 1 Neurone density in the cerebral cortex of various adult mammals in relation to average total brain weight (Log Scales).",
  "X = Values from Tower and Elliott ('52a) and present study for species with the following average total brain weights (from Count, '47 with the exception of elephant and whale): Mouse 0.4 gm, rat 1.6 gm, guinea pig 4.75 gm, rabbit 9.3 gm, cat 31 gm, dog 65 gm, monkey (Macaca) 88.5 gm, beef 375 gm, man 1320 gm, elephant 6075 gm, and fin whale 6785 gm.",
  "Filled circle = Values from Shariff ('53) for agranular cortex of primate species with the following average total brain weights (from Count, '47 and Shariff, '53): Tarsius 4 gm, Hapale 8 gm, Cercopithecus 67 gm, chimpanzee 375 gm, and man 1320 gm.",
  "Circle with centre point = Value averaged from data of Sugita ('18a) for rat cortex.",
  "Open circle = Value calculated from data of von Economo ('26) for human cortex.",
  "The regression coefficients, k, for the equation, N = K_N W^k are shown beside each regression line (k = -0.32 beside the dashed line, k = -0.28 beside the dotted line)."))
add(row_type = "units", series_as_printed = paste(
  "x: average total brain weight in grams, log scale (labelled ticks 0.5 to 5000 gm; the axis line is printed detached below the plot).",
  "y: neurone density in thousands of neurones per cu. mm., log scale (labelled ticks 5 to 200).",
  "Pixel coordinates are zero-based from the upper-left corner of the native bitmap (2849 x 1950 px), kept as reference_tables/Tower__1954_Figure1_source.png."))
add(row_type = "method", series_as_printed = paste(
  "Constructed snapshot from the native 300-dpi bitmap of PDF p. 7 (printed p. 25). Axis calibration by least squares of log10(tick value) on tick centre pixel",
  "(reference_tables/Tower__1954_Figure1_axis_calibration.csv). Marker centres located by connected-component analysis of the binarised bitmap;",
  "the overlapping elephant and fin whale crosses were separated by a joint template fit against the isolated rat cross",
  "(reference_tables/Tower__1954_Figure1_digitization_points.csv). Densities are read from the y calibration and rounded to 3 significant figures;",
  "the caption's printed brain weights are carried as the x values and the x calibration is used as a check on the centres.",
  "Read by Buddy (AI assistant), 2026-12-09."))
add(row_type = "error_bars", series_as_printed = paste(
  "No error bars are plotted. reading_halfwidth_px is the digitisation precision of the marker centre (2 px; 3 px for the two overlapping crosses),",
  "expressed as reading_low / reading_high in neurones per cu. mm.; it is reading precision, not biological uncertainty.",
  "The fin whale and elephant section ranges in the text (6500-7100 and 6700-7100 per cu. mm.) are text observations, not plotted intervals."))
add(row_type = "note", series_as_printed = paste(
  "Text check values: fin whale average 6800 neurones per cu. mm. (printed p. 23); elephant average 6900 (p. 24);",
  "Sugita rat average about 80000 (p. 27); von Economo human value about 24300 (p. 27). All four agree with the figure readings within 0.5%."))
add(row_type = "note", series_as_printed = paste(
  "The label above the plot prints 'MACACCA' [sic] for the monkey; the caption prints 'monkey (Macaca)'.",
  "The plotted human cross (Tower and Elliott, 1952a) is material from patients with focal cortical seizures (printed p. 26) and the paper excludes it from its correlation."))

for (i in seq_len(nrow(points))) {
  p <- points[i, ]
  series_key <- substr(p$point_id, 1L, 1L)
  role <- if (p$point_id %in% c("x10", "x11")) "primary" else "secondary"
  provenance <- if (p$point_id == "x10") prov[["x_primary_elephant"]] else
                if (p$point_id == "x11") prov[["x_primary_whale"]] else prov[[series_key]]
  hw <- if (p$point_id %in% c("x10", "x11")) 3 else 2
  cy_px <- num(p$centre_y_px)
  add(row_type = "data",
      series_as_printed = p$series_as_printed,
      plot_symbol = p$plot_symbol,
      taxon_as_printed = p$taxon_as_printed,
      source_order = i,
      brain_weight_g_as_captioned = p$brain_weight_g_as_captioned,
      source_x_px = p$centre_x_px,
      source_y_px = p$centre_y_px,
      neurone_density_read_per_cu_mm = format(signif(read_n(cy_px), 3), scientific = FALSE),
      reading_halfwidth_px = hw,
      reading_low_per_cu_mm  = format(signif(read_n(cy_px + hw), 3), scientific = FALSE),
      reading_high_per_cu_mm = format(signif(read_n(cy_px - hw), 3), scientific = FALSE),
      data_role = role,
      provenance = provenance,
      note = p$note)
}
snapshot <- do.call(rbind, lapply(rows, function(z) as.data.frame(z, stringsAsFactors = FALSE)))
snapshot$record_id <- sprintf("r%04d", seq_len(nrow(snapshot)))
snapshot <- snapshot[, fields]
stopifnot(sum(snapshot$row_type == "data") == 18L,
          sum(snapshot$data_role == "primary") == 2L,
          sum(snapshot$data_role == "secondary") == 16L)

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
  message(item_name, ": snapshot written (", nrow(snapshot), " records, 18 data points).")
}
