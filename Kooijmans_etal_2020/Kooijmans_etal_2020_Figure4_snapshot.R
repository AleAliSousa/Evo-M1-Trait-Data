## Kooijmans_etal_2020_Figure4_snapshot.R -- constructed snapshot of Figure 4 (bars +/- SEM) from located pixels
##
## Kooijmans, R. N., Sierhuis, W., Self, M. W., & Roelfsema, P. R. (2020). A quantitative comparison of inhibitory
## interneuron size and distribution between mouse and macaque V1, using calcium-binding proteins. Cerebral Cortex
## Communications, 1(1), tgaa068. https://doi.org/10.1093/texcom/tgaa068 (open access, CC BY 4.0)
##
## Figure 4, PDF p. 6, native bitmap Im4 (2000 x 890 px, kept as reference_tables/<item>_source.png).
## Pixels (zero-based, upper-left origin) located by Microsoft Copilot (AI assistant) on 2026-12-05:
##   reference_tables/<item>_axis_calibration.csv     y ticks of panel A (two labelled ticks per subpanel are the
##                                                    anchors), x-axis lines, y-axis line extents, layer ticks
##   reference_tables/<item>_digitization_points.csv  per bar slot: bar-top outline centre and SEM cap centres
## Arithmetic: value = v0 + (y0 - y) x (v1 - v0) / (y0 - y1) with the two anchors of the subpanel (I: 0 and 0.3;
## II: 0 and 0.05). Panel B has no ticks or labels; it shares panel A's frame, so A's anchors are used for B.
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
item_name <- sub("_snapshot$", "", tools::file_path_sans_ext(basename(.sp)))   # "Kooijmans_etal_2020_Figure4"
invisible(Sys.setlocale("LC_CTYPE", "en_US.UTF-8"))
rd <- function(suffix) utils::read.csv(file.path(folder, "reference_tables", paste0(item_name, suffix)),
  colClasses = "character", na.strings = character(), check.names = FALSE, fileEncoding = "UTF-8")
points <- rd("_digitization_points.csv")
cal    <- rd("_axis_calibration.csv")
num <- function(x) as.numeric(x)

fields <- c("record_id", "row_type", "panel", "species_as_printed", "subpanel", "layer_as_printed", "class_as_printed",
  "fraction_read", "sem_lower_endpoint_read", "sem_upper_endpoint_read", "source_x_px", "bar_top_y_px",
  "sem_upper_cap_y_px", "sem_lower_cap_y_px", "reading_halfwidth_fraction", "detection_limit_fraction", "note")
rows <- list()
add <- function(...) {
  z <- stats::setNames(as.list(rep("", length(fields))), fields)
  v <- list(...)
  for (k in names(v)) z[[k]] <- v[[k]]
  rows[[length(rows) + 1L]] <<- z
}
add(row_type = "caption", species_as_printed = paste("Figure 4. Average CBP-IR cell counts per layer in mouse (A) and",
  "macaque (B), normalized to the overall cell count. Bars represent standard error of the mean across sections.",
  "PV:green, CB:red, CR:blue, CB + CR:purple, CB + PV:yellow, CR + PV:cyan, CB + CR + PV:gray."))
add(row_type = "units", species_as_printed = paste("fraction_read and SEM endpoints: \"Fraction of cells\" (y-axis",
  "label), linear axis; subpanel I 0 to 0.3, subpanel II 0 to 0.05; pixel coordinates zero-based from the upper-left",
  "corner of the native bitmap (2000 x 890 px)."))
add(row_type = "method", species_as_printed = paste("Constructed snapshot from the native 300-dpi bitmap (PDF p. 6,",
  "image Im4). Bar top = centre of the bar's top outline; SEM endpoints = centre of the error-bar caps. Values from two",
  "labelled ticks per subpanel of panel A (I: 0 and 0.3; II: 0 and 0.05). Panel B has no ticks or labels: it shares",
  "panel A's frame (same baseline rows, y-axis lines over the same rows within 1 px), so A's ticks are used for B.",
  "Read by Microsoft Copilot (AI assistant), 2026-12-05."))
add(row_type = "error_bars", species_as_printed = paste("Error bars = standard error of the mean across sections",
  "(caption); both endpoints read where visible; lower caps hidden in the baseline are not read.",
  "reading_halfwidth_fraction = +/-1 px (subpanel I 0.0010, II 0.00016)."))

conv <- list()
for (sub in c("I", "II")) {
  a <- cal[cal$panel == "A" & cal$subpanel == sub & cal$use == "anchor", , drop = FALSE]
  z <- a[num(a$value) == 0, , drop = FALSE]
  t <- a[num(a$value) != 0, , drop = FALSE]
  if (nrow(a) != 2L || nrow(z) != 1L || nrow(t) != 1L) stop("two anchors expected for subpanel ", sub, call. = FALSE)
  conv[[sub]] <- c(y0 = num(z$y_px), v0 = num(z$value), y1 = num(t$y_px), v1 = num(t$value))
}
val <- function(sub, y) {
  k <- conv[[sub]]
  k[["v0"]] + (k[["y0"]] - y) * (k[["v1"]] - k[["v0"]]) / (k[["y0"]] - k[["y1"]])
}
DEC <- c(I = 4L, II = 5L)                       # decimals: about 0.1 px in each subpanel
fmt <- function(sub, ystr) if (nzchar(ystr)) sprintf(paste0("%.", DEC[[sub]], "f"), val(sub, num(ystr))) else ""

slots <- points[points$feature == "bar_top", , drop = FALSE]
for (i in seq_len(nrow(slots))) {
  s <- slots[i, ]
  g <- points[points$panel == s$panel & points$subpanel == s$subpanel & points$layer_as_printed == s$layer_as_printed &
    points$class_as_printed == s$class_as_printed, , drop = FALSE]
  bt <- g[g$feature == "bar_top", , drop = FALSE]
  up <- g[g$feature == "sem_upper_cap", , drop = FALSE]
  lo <- g[g$feature == "sem_lower_cap", , drop = FALSE]
  if (nrow(bt) != 1L || nrow(up) != 1L || nrow(lo) != 1L) stop("incomplete slot in the points table", call. = FALSE)
  sub <- s$subpanel
  k <- conv[[sub]]
  f <- paste0("%.", DEC[[sub]], "f")
  notes <- c(bt$note, up$note, lo$note)
  notes <- paste(notes[nzchar(notes)], collapse = "; ")
  if (!nzchar(bt$y_px)) {                       # no bar visible: value left empty, 1 px recorded as detection limit
    add(row_type = "data", panel = s$panel, species_as_printed = s$species_as_printed, subpanel = sub,
      layer_as_printed = s$layer_as_printed, class_as_printed = s$class_as_printed, source_x_px = s$x_px,
      detection_limit_fraction = sprintf(f, 1 * (k[["v1"]] - k[["v0"]]) / (k[["y0"]] - k[["y1"]])), note = notes)
    next
  }
  add(row_type = "data", panel = s$panel, species_as_printed = s$species_as_printed, subpanel = sub,
    layer_as_printed = s$layer_as_printed, class_as_printed = s$class_as_printed,
    fraction_read = fmt(sub, bt$y_px), sem_lower_endpoint_read = fmt(sub, lo$y_px),
    sem_upper_endpoint_read = fmt(sub, up$y_px), source_x_px = s$x_px, bar_top_y_px = bt$y_px,
    sem_upper_cap_y_px = up$y_px, sem_lower_cap_y_px = lo$y_px,
    reading_halfwidth_fraction = sprintf(f, num(bt$halfwidth_px) * (k[["v1"]] - k[["v0"]]) / (k[["y0"]] - k[["y1"]])),
    note = notes)
}

snapshot <- as.data.frame(do.call(rbind, lapply(rows, unlist)), stringsAsFactors = FALSE)
snapshot$record_id <- sprintf("r%04d", seq_len(nrow(snapshot)))
stopifnot(identical(names(snapshot), fields), nrow(snapshot) == 74L)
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
