# Draw straight reference strokes read from the source page, on its original axes.
# The companion CSV records two labelled ticks per axis and two ends per stroke.
draw_figure_reference_lines <- function(path, col = "grey45", lty = 1, lwd = 1.2) {
  ref <- read.csv(path, stringsAsFactors = FALSE)
  from_pixels <- function(px, p0, p1, v0, v1, scale) {
    fraction <- (px - p0) / (p1 - p0)
    if (scale == "log") return(exp(log(v0) + fraction * log(v1 / v0)))
    v0 + fraction * (v1 - v0)
  }
  for (i in seq_len(nrow(ref))) {
    r <- ref[i, ]
    x <- from_pixels(c(r$x_start_px, r$x_end_px), r$x_tick1_px, r$x_tick2_px,
                     r$x_tick1, r$x_tick2, r$x_scale)
    y <- from_pixels(c(r$y_start_px, r$y_end_px), r$y_tick1_px, r$y_tick2_px,
                     r$y_tick1, r$y_tick2, r$y_scale)
    lines(x, y, col = rep_len(col, nrow(ref))[i], lty = rep_len(lty, nrow(ref))[i],
          lwd = rep_len(lwd, nrow(ref))[i])
  }
}
