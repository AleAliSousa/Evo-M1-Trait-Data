## Kooijmans_etal_2020_Figure3_snapshot.R -- constructed snapshot of Figure 3 (donut charts) from located pixels
##
## Kooijmans, R. N., Sierhuis, W., Self, M. W., & Roelfsema, P. R. (2020). A quantitative comparison of inhibitory
## interneuron size and distribution between mouse and macaque V1, using calcium-binding proteins. Cerebral Cortex
## Communications, 1(1), tgaa068. https://doi.org/10.1093/texcom/tgaa068 (open access, CC BY 4.0)
##
## Figure 3, PDF p. 6, native bitmap Im3 (1750 x 1430 px, kept as reference_tables/<item>_source.png).
## Pixels (zero-based, upper-left origin) located by Microsoft Copilot (AI assistant) on 2026-12-05:
##   reference_tables/<item>_axis_calibration.csv     outline extremes of each donut (centre = their midpoints)
##   reference_tables/<item>_digitization_points.csv  slice boundaries (separator centres on a reading circle inside
##                                                    the ring) and the printed white % labels
## Arithmetic: angle = atan2(x - cx, cy - y) in degrees (0 = 12 o'clock, clockwise); slice % = angle span / 360 x 100;
## reading half-width = boundary half-widths (px of arc) / radius, in percent. No fit, no smoothing.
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
item_name <- sub("_snapshot$", "", tools::file_path_sans_ext(basename(.sp)))   # "Kooijmans_etal_2020_Figure3"
invisible(Sys.setlocale("LC_CTYPE", "en_US.UTF-8"))
rd <- function(suffix) utils::read.csv(file.path(folder, "reference_tables", paste0(item_name, suffix)),
  colClasses = "character", na.strings = character(), check.names = FALSE, fileEncoding = "UTF-8")
points <- rd("_digitization_points.csv")
cal    <- rd("_axis_calibration.csv")
num <- function(x) as.numeric(x)

DONUTS <- c("Mouse", "Mouse 1", "Mouse 2", "Macaque", "Monkey A", "Monkey R")
PANEL  <- c("A", "A", "A", "B", "B", "B")
ORDER  <- c("CR+PV", "CB+CR+PV", "PV", "PV+CB", "CB", "CB+CR", "CR")   # clockwise drawing order from 12 o'clock

fields <- c("record_id", "row_type", "panel", "donut_as_printed", "class_as_printed", "clockwise_order",
  "percent_label_as_printed", "slice_percent_read", "start_angle_deg", "end_angle_deg",
  "start_boundary_x_px", "start_boundary_y_px", "end_boundary_x_px", "end_boundary_y_px",
  "label_x_px", "label_y_px", "reading_halfwidth_percent", "detection_limit_percent", "note")
rows <- list()
add <- function(...) {
  z <- stats::setNames(as.list(rep("", length(fields))), fields)
  v <- list(...)
  for (k in names(v)) z[[k]] <- v[[k]]
  rows[[length(rows) + 1L]] <<- z
}
add(row_type = "caption", donut_as_printed = paste("Figure 3. Overall CBP prevalence in mouse (A) and monkey (B).",
  "Percentage of somata in each species (upper panels) and specimen (lower panels). PV:green, CB:red, CR:blue,",
  "CB + CR:purple, CB + PV:yellow, CR + PV:cyan, CB + CR + PV:gray."))
add(row_type = "units", donut_as_printed = paste("slice_percent_read: percent of all counted CBP-IR cells of the donut",
  "(slice angle / 360 x 100); angles in degrees clockwise from 12 o'clock; pixel coordinates zero-based from the",
  "upper-left corner of the native bitmap (1750 x 1430 px)."))
add(row_type = "method", donut_as_printed = paste("Constructed snapshot from the native 300-dpi bitmap (PDF p. 6,",
  "image Im3). Donut centre = midpoint of the outer outline extremes. Slice boundaries = centre of each black",
  "separator, located along a reading circle 14 px (large donuts) or 10 px (small donuts) inside the outer outline.",
  "Slice classes follow the clockwise drawing order CR+PV, CB+CR+PV, PV, PV+CB, CB, CB+CR, CR (checked against the",
  "fill colour). White % labels transcribed as printed. Read by Microsoft Copilot (AI assistant), 2026-12-05."))
add(row_type = "error_bars", donut_as_printed = paste("No error bars. reading_halfwidth_percent = boundary precision",
  "(+/-0.5 px of arc, +/-1 px for overlapping separators) converted to percent; detection_limit_percent = 2 px of arc",
  "(a slice that narrow is hidden in its separator)."))

for (di in seq_along(DONUTS)) {
  d <- DONUTS[di]
  cc <- function(anchor, col) {
    r <- cal[cal$donut_as_printed == d & cal$anchor == anchor, , drop = FALSE]
    if (nrow(r) != 1L) stop("calibration anchor missing: ", d, " ", anchor, call. = FALSE)
    num(r[[col]])
  }
  cx <- (cc("outer_left", "x_px") + cc("outer_right", "x_px")) / 2
  cy <- (cc("outer_top", "y_px") + cc("outer_bottom", "y_px")) / 2
  b <- points[points$donut_as_printed == d & points$feature == "slice_boundary", , drop = FALSE]
  b <- b[order(num(b$boundary_order)), , drop = FALSE]
  x <- num(b$x_px); y <- num(b$y_px); hw <- num(b$halfwidth_px)
  theta <- atan2(x - cx, cy - y) * 180 / pi
  theta <- ifelse(theta < 0, theta + 360, theta)
  r <- sqrt((x - cx) * (x - cx) + (y - cy) * (y - cy))
  cls <- b$slice_class
  if (!identical(cls, ORDER[ORDER %in% cls]) || anyDuplicated(cls))
    stop("slice classes out of drawing order in ", d, call. = FALSE)
  lab <- points[points$donut_as_printed == d & points$feature == "percent_label", , drop = FALSE]
  nb <- nrow(b)
  limit <- 2 / r[1] * 180 / pi / 360 * 100
  for (k in seq_along(ORDER)) {
    cl <- ORDER[k]
    li <- match(cl, lab$slice_class)
    lx <- if (is.na(li)) "" else lab$x_px[li]
    ly <- if (is.na(li)) "" else lab$y_px[li]
    lt <- if (is.na(li)) "" else lab$label_as_printed[li]
    i <- match(cl, cls)
    if (is.na(i)) {
      add(row_type = "data", panel = PANEL[di], donut_as_printed = d, class_as_printed = cl,
        clockwise_order = as.character(k), percent_label_as_printed = lt, label_x_px = lx, label_y_px = ly,
        detection_limit_percent = sprintf("%.2f", limit),
        note = "no slice visible at its place in the drawing order: not read (narrower than about 2 px of arc)")
      next
    }
    j <- if (i < nb) i + 1L else 1L
    span <- theta[j] - theta[i]
    if (span < 0) span <- span + 360
    pct <- span / 360 * 100
    hwp <- (hw[i] / r[i] + hw[j] / r[j]) * 180 / pi / 360 * 100
    add(row_type = "data", panel = PANEL[di], donut_as_printed = d, class_as_printed = cl,
      clockwise_order = as.character(k), percent_label_as_printed = lt,
      slice_percent_read = sprintf("%.2f", pct), start_angle_deg = sprintf("%.2f", theta[i]),
      end_angle_deg = sprintf("%.2f", theta[j]), start_boundary_x_px = b$x_px[i], start_boundary_y_px = b$y_px[i],
      end_boundary_x_px = b$x_px[j], end_boundary_y_px = b$y_px[j], label_x_px = lx, label_y_px = ly,
      reading_halfwidth_percent = sprintf("%.3f", hwp), note = b$slice_note[i])
  }
}

snapshot <- as.data.frame(do.call(rbind, lapply(rows, unlist)), stringsAsFactors = FALSE)
snapshot$record_id <- sprintf("r%04d", seq_len(nrow(snapshot)))
stopifnot(identical(names(snapshot), fields), nrow(snapshot) == 46L)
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
