## Kooijmans_etal_2020_Figure5_snapshot.R -- constructed snapshot of Figure 5 (100% stacked bars) from located pixels
##
## Kooijmans, R. N., Sierhuis, W., Self, M. W., & Roelfsema, P. R. (2020). A quantitative comparison of inhibitory
## interneuron size and distribution between mouse and macaque V1, using calcium-binding proteins. Cerebral Cortex
## Communications, 1(1), tgaa068. https://doi.org/10.1093/texcom/tgaa068 (open access, CC BY 4.0)
##
## Figure 5, PDF p. 7, native bitmap Im5 (2000 x 1407 px, kept as reference_tables/<item>_source.png).
## Pixels (zero-based, upper-left origin) located by Microsoft Copilot (AI assistant) on 2026-12-05:
##   reference_tables/<item>_axis_calibration.csv     0 and 1 ticks of panel A and of the Mouse 1/2 axis; x-axis line
##                                                    of every stack group (its zero)
##   reference_tables/<item>_digitization_points.csv  every boundary of every stack (separator-line centres; stack
##                                                    bottom and top = outline centres), with the class above it
## Arithmetic: fraction = (lower - upper boundary row) x (1 - 0) / (row of tick 0 - row of tick 1); cumulative bounds =
## (row of the stack's own x-axis line - boundary row) x the same scale. Stack groups without ticks (Macaque, Monkey A,
## Monkey R) use the tick spacing named in scale_from. Frozen guard: stops if an existing snapshot differs.
## R NOT RUN in the build session (2026-12-05): the committed snapshot was written by a Python mirror of this script.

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
item_name <- sub("_snapshot$", "", tools::file_path_sans_ext(basename(.sp)))   # "Kooijmans_etal_2020_Figure5"
invisible(Sys.setlocale("LC_CTYPE", "en_US.UTF-8"))
rd <- function(suffix) utils::read.csv(file.path(folder, "reference_tables", paste0(item_name, suffix)),
  colClasses = "character", na.strings = character(), check.names = FALSE, fileEncoding = "UTF-8")
points <- rd("_digitization_points.csv")
cal    <- rd("_axis_calibration.csv")
num <- function(x) as.numeric(x)
nz  <- function(s) sub("^-(0[.]0+)$", "\\1", s)    # a value that rounds to zero is written without a sign

STACKS <- c("Mouse", "Mouse 1", "Mouse 2", "Macaque", "Monkey A", "Monkey R")
PANEL  <- c("A", "A", "A", "B", "B", "B")
LAYERS <- c("I", "II/III", "IV", "V", "VI")
STACK_ORDER <- c("CB+CR+PV", "CR+PV", "PV", "PV+CB", "CB", "CB+CR", "CR")   # bottom to top

fields <- c("record_id", "row_type", "panel", "stack_as_printed", "layer_as_printed", "hatched", "class_as_printed",
  "stack_position", "fraction_read", "cumulative_lower_read", "cumulative_upper_read", "source_x_px",
  "lower_boundary_y_px", "upper_boundary_y_px", "reading_halfwidth_fraction", "detection_limit_fraction", "note")
rows <- list()
add <- function(...) {
  z <- stats::setNames(as.list(rep("", length(fields))), fields)
  v <- list(...)
  for (k in names(v)) z[[k]] <- v[[k]]
  rows[[length(rows) + 1L]] <<- z
}
add(row_type = "caption", stack_as_printed = paste("Figure 5. CBP-IR fraction within the cortical layers of mouse (A)",
  "and macaque (B) V1. PV:green, CB:red, CR:blue, CB + CR:purple, CB + PV:yellow, CR + PV:cyan, CB + CR + PV:gray.",
  "Hatched bars: data for layer 1 was variable across sections."))
add(row_type = "units", stack_as_printed = paste("fraction_read: fraction of the CBP-IR cells of the layer (\"Fraction of",
  "cells\", y-axis label; linear 0 to 1); cumulative bounds on the same axis; pixel coordinates zero-based from the",
  "upper-left corner of the native bitmap (2000 x 1407 px)."))
add(row_type = "method", stack_as_printed = paste("Constructed snapshot from the native 300-dpi bitmap (PDF p. 7, image",
  "Im5). Each boundary = centre of the dark separator line between two segments (stack bottom and top = centre of the",
  "bar outline). fraction = (lower - upper boundary row) x scale; scale from the 0 and 1 ticks of panel A (upper",
  "stacks) or of the Mouse 1/2 axis (lower stacks); panels without ticks (Macaque, Monkey A, Monkey R) use that tick",
  "spacing; cumulative bounds are measured from each stack's own x-axis line. Read by Microsoft Copilot (AI",
  "assistant), 2026-12-05."))
add(row_type = "error_bars", stack_as_printed = paste("No error bars. reading_halfwidth_fraction = +/-0.5 px per",
  "boundary (+/-1 px at the two wide separators) in fraction units; detection_limit_fraction = 2 px (a thinner segment",
  "would be hidden in a separator)."))

for (si in seq_along(STACKS)) {
  st <- STACKS[si]
  z <- cal[cal$stack_as_printed == st & cal$use == "zero", , drop = FALSE]
  if (nrow(z) != 1L) stop("no zero line for ", st, call. = FALSE)
  y_zero <- num(z$y_px)
  sc <- cal[cal$axis == z$scale_from & cal$use == "scale", , drop = FALSE]
  hi <- sc[num(sc$value) == 1, , drop = FALSE]
  lo <- sc[num(sc$value) == 0, , drop = FALSE]
  if (nrow(hi) != 1L || nrow(lo) != 1L) stop("0 and 1 ticks expected for axis ", z$scale_from, call. = FALSE)
  per_px <- (num(hi$value) - num(lo$value)) / (num(lo$y_px) - num(hi$y_px))
  for (lay in LAYERS) {
    b <- points[points$stack_as_printed == st & points$layer_as_printed == lay, , drop = FALSE]
    b <- b[order(num(b$boundary_index)), , drop = FALSE]
    nb <- nrow(b)
    y <- num(b$y_px); hw <- num(b$halfwidth_px)
    seg <- b$class_above[-nb]
    if (!identical(seg, STACK_ORDER[STACK_ORDER %in% seg]) || b$boundary_kind[1] != "stack_bottom" ||
        b$boundary_kind[nb] != "stack_top") stop("unexpected boundaries in ", st, " layer ", lay, call. = FALSE)
    xc <- (num(b$x0_px[1]) + num(b$x1_px[1])) / 2
    for (k in seq_along(STACK_ORDER)) {
      cl <- STACK_ORDER[k]
      j <- match(cl, seg)
      if (is.na(j)) {
        above <- STACK_ORDER[k:length(STACK_ORDER)]
        above <- above[above %in% seg]
        bj <- if (length(above)) match(above[1], seg) else nb       # the boundary where the class would sit
        note <- "no segment visible at its place in the stack: not read"
        if (nzchar(b$note[bj])) note <- paste0(note, "; ", b$note[bj])
        add(row_type = "data", panel = PANEL[si], stack_as_printed = st, layer_as_printed = lay, hatched = b$hatched[1],
          class_as_printed = cl, stack_position = as.character(k), source_x_px = sprintf("%.1f", xc),
          detection_limit_fraction = sprintf("%.4f", 2 * per_px), note = note)
        next
      }
      add(row_type = "data", panel = PANEL[si], stack_as_printed = st, layer_as_printed = lay, hatched = b$hatched[1],
        class_as_printed = cl, stack_position = as.character(k),
        fraction_read = nz(sprintf("%.3f", (y[j] - y[j + 1]) * per_px)),
        cumulative_lower_read = nz(sprintf("%.3f", (y_zero - y[j]) * per_px)),
        cumulative_upper_read = nz(sprintf("%.3f", (y_zero - y[j + 1]) * per_px)),
        source_x_px = sprintf("%.1f", xc), lower_boundary_y_px = b$y_px[j], upper_boundary_y_px = b$y_px[j + 1],
        reading_halfwidth_fraction = sprintf("%.4f", (hw[j] + hw[j + 1]) * per_px), note = "")
    }
  }
}

snapshot <- as.data.frame(do.call(rbind, lapply(rows, unlist)), stringsAsFactors = FALSE)
snapshot$record_id <- sprintf("r%04d", seq_len(nrow(snapshot)))
stopifnot(identical(names(snapshot), fields), nrow(snapshot) == 214L)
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
