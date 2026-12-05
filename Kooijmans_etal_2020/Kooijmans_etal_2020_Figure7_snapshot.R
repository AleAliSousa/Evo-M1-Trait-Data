## Kooijmans_etal_2020_Figure7_snapshot.R -- constructed snapshot of Figure 7 (violin plots) from located pixels
##
## Kooijmans, R. N., Sierhuis, W., Self, M. W., & Roelfsema, P. R. (2020). A quantitative comparison of inhibitory
## interneuron size and distribution between mouse and macaque V1, using calcium-binding proteins. Cerebral Cortex
## Communications, 1(1), tgaa068. https://doi.org/10.1093/texcom/tgaa068 (open access, CC BY 4.0)
##
## Figure 7, PDF p. 10, native bitmap Im7 (1500 x 2037 px, kept as reference_tables/<item>_source.png).
## Pixels (zero-based, upper-left origin) located by Microsoft Copilot (AI assistant) on 2026-12-05:
##   reference_tables/<item>_axis_calibration.csv     y ticks of the five y-axes (10 and 30 um are the anchors)
##   reference_tables/<item>_digitization_points.csv  per violin: centre row of the mean bar, upper and lower tips of
##                                                    the outline (outer edge corrected by half the outline stroke)
## Arithmetic: value = v0 + (y0 - y) x (v1 - v0) / (y0 - y1) with the 10 and 30 um ticks of the violin's panel.
## The tips are plot extents (kernel-smoothed outline), not data minima or maxima.
## Frozen guard: stops if an existing snapshot differs. R NOT RUN in the build session (2026-12-05): the committed
## snapshot was written by a Python mirror of this script; run it to confirm it is reproduced identically.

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
item_name <- sub("_snapshot$", "", tools::file_path_sans_ext(basename(.sp)))   # "Kooijmans_etal_2020_Figure7"
invisible(Sys.setlocale("LC_CTYPE", "en_US.UTF-8"))
rd <- function(suffix) utils::read.csv(file.path(folder, "reference_tables", paste0(item_name, suffix)),
  colClasses = "character", na.strings = character(), check.names = FALSE, fileEncoding = "UTF-8")
points <- rd("_digitization_points.csv")
cal    <- rd("_axis_calibration.csv")
num <- function(x) as.numeric(x)

fields <- c("record_id", "row_type", "panel", "cbp_as_printed", "species_as_printed", "layer_as_printed",
  "mean_um_read", "top_extent_um_read", "bottom_extent_um_read", "source_x_px", "mean_y_px", "top_tip_y_px",
  "bottom_tip_y_px", "mean_reading_halfwidth_um", "extent_reading_halfwidth_um", "note")
rows <- list()
add <- function(...) {
  z <- stats::setNames(as.list(rep("", length(fields))), fields)
  v <- list(...)
  for (k in names(v)) z[[k]] <- v[[k]]
  rows[[length(rows) + 1L]] <<- z
}
add(row_type = "caption", cbp_as_printed = paste("Figure 7. Cell size distribution for CBP-IR populations. A. Violin",
  "plots of size distributions for cells expressing PV:green, CB:red, CR:blue. B. Violin plots of PV-IR, CB-IR and",
  "CR-IR cell size distributions for mouse (unsaturated colors) and macaque (saturated colors). C. Violin plots of size",
  "distributions of PV, CB, and CR-IR cells, per layer. Violin surfaces scale with population fraction corresponding to",
  "layer, and are normalized per species and CBP: violin surfaces per CBP add to the same area in each species. The",
  "horizontal lines indicate averages."))
add(row_type = "units", cbp_as_printed = paste("Size (\u00b5m) (y-axis label): soma diameter, linear axis 5-30 \u00b5m;",
  "pixel coordinates zero-based from the upper-left corner of the native bitmap (1500 x 2037 px)."))
add(row_type = "method", cbp_as_printed = paste("Constructed snapshot from the native 300-dpi bitmap (PDF p. 10, image",
  "Im7). Mean = centre row of the black horizontal bar (\"The horizontal lines indicate averages\"). Top and bottom",
  "extents = tips of the drawn violin outline (outermost outline row, corrected by half the 4.33-px stroke): plot",
  "extents, not data minima or maxima. Values from the 10 and 30 um ticks of each panel. Species in B by colour",
  "saturation (caption), in C by the legend. Read by Microsoft Copilot (AI assistant), 2026-12-05."))
add(row_type = "error_bars", cbp_as_printed = paste("No error bars. reading half-widths: mean +/-1 px (about 0.06-0.07",
  "um), extents +/-2 px (about 0.12-0.14 um)."))

means <- points[points$feature == "mean_line", , drop = FALSE]
for (i in seq_len(nrow(means))) {
  m <- means[i, ]
  ck <- if (m$panel %in% c("A", "B")) m$panel else paste0("C-", m$cbp_as_printed)
  a <- cal[cal$panel == ck & cal$use == "anchor", , drop = FALSE]
  if (nrow(a) != 2L) stop("two anchor ticks expected for panel ", ck, call. = FALSE)
  a <- a[order(num(a$value)), , drop = FALSE]
  v0 <- num(a$value[1]); y0 <- num(a$y_px[1]); v1 <- num(a$value[2]); y1 <- num(a$y_px[2])
  g <- points[points$panel == m$panel & points$cbp_as_printed == m$cbp_as_printed &
    points$species_as_printed == m$species_as_printed & points$layer_as_printed == m$layer_as_printed, , drop = FALSE]
  top <- g[g$feature == "top_tip", , drop = FALSE]
  bot <- g[g$feature == "bottom_tip", , drop = FALSE]
  if (nrow(top) != 1L || nrow(bot) != 1L) stop("tips missing in the points table", call. = FALSE)
  um <- function(s) if (nzchar(s)) sprintf("%.2f", v0 + (y0 - num(s)) * (v1 - v0) / (y0 - y1)) else ""
  th <- c(top$halfwidth_px, bot$halfwidth_px)
  th <- num(th[nzchar(th)][1])
  notes <- c(top$note[!nzchar(top$y_px)], bot$note[!nzchar(bot$y_px)])
  add(row_type = "data", panel = m$panel, cbp_as_printed = m$cbp_as_printed, species_as_printed = m$species_as_printed,
    layer_as_printed = m$layer_as_printed, mean_um_read = um(m$y_px), top_extent_um_read = um(top$y_px),
    bottom_extent_um_read = um(bot$y_px), source_x_px = m$x_px, mean_y_px = m$y_px, top_tip_y_px = top$y_px,
    bottom_tip_y_px = bot$y_px,
    mean_reading_halfwidth_um = sprintf("%.2f", num(m$halfwidth_px) * (v1 - v0) / (y0 - y1)),
    extent_reading_halfwidth_um = sprintf("%.2f", th * (v1 - v0) / (y0 - y1)),
    note = paste(notes, collapse = "; "))
}

snapshot <- as.data.frame(do.call(rbind, lapply(rows, unlist)), stringsAsFactors = FALSE)
snapshot$record_id <- sprintf("r%04d", seq_len(nrow(snapshot)))
stopifnot(identical(names(snapshot), fields), nrow(snapshot) == 43L)
out <- file.path(folder, paste0(item_name, "_snapshot.csv")); tmp <- tempfile(fileext = ".csv")
utils::write.csv(snapshot, tmp, row.names = FALSE, na = "", fileEncoding = "UTF-8")
if (file.exists(out)) {
  if (!identical(readLines(out, warn = FALSE, encoding = "UTF-8"), readLines(tmp, warn = FALSE, encoding = "UTF-8")))
    stop("Frozen snapshot differs; review before replacing.", call. = FALSE)
  message("Frozen snapshot reproduced identically: ", basename(out))
} else {
  file.copy(tmp, out)
  message("Froze constructed snapshot: ", basename(out))
}
unlink(tmp)
