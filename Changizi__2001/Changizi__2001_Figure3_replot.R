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
# Caption coordinates are already logarithms; the hypothetical human is off plot.
args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', args[grep('^--file=', args)][1])
folder <- dirname(normalizePath(script))
item <- 'Changizi__2001_Figure3'
d <- figure_read_csv(file.path(folder, paste0(item, '.csv')), check.names = FALSE)
animals <- d[d$common_name != "human", ]
panel <- read.csv(file.path(folder, "reference_tables", paste0(item, "_panel_centres.csv")))
panel <- panel[match(animals$common_name, panel$common_name), ]
stopifnot(nrow(animals) == 11L, identical(panel$common_name, animals$common_name))

# Native 1350 x 1000 stencil, PDF p. 5. Pixel origin is the upper left.
panel_x <- 2.5 + 3 * (panel$x_px - 94) / (1327 - 94)
panel_y <- 2 * (876 - panel$y_px) / (876 - 12)
labels <- paste0(toupper(substr(animals$common_name, 1, 1)), substring(animals$common_name, 2))
draw_panel <- function(x, y, heading, caption = FALSE) {
  plot(x, y, type = "n", xlim = c(2.5, 5.5), ylim = c(0, 2),
       axes = FALSE, xaxs = "i", yaxs = "i",
       xlab = expression("log brain volume (" * mm^3 * ")"), ylab = "log # areas",
       main = heading)
  axis(1, at = seq(2.5, 5.5, 0.5))
  axis(2, at = 0:2, las = 1)
  box(lwd = 0.7)
  abline(h = 1, col = "gray55", lwd = 0.8)
  # Published Fig. 3 equation, drawn over the 11 animals' x range.
  xx <- range(x)
  lines(xx, 0.4032 * xx - 0.4988, lwd = 1.2)
  points(x, y, pch = 18)
  dx <- c(0.06, 0, 0, 0.15, -0.10, -0.07, 0.01, -0.10, -0.09, -0.10, 0.02)
  dy <- c(-0.12, -0.11, 0.11, -0.07, -0.10, 0.12, 0.10, 0.11, 0.10, 0.13, -0.12)
  if (caption) {
    i <- match("marmoset", animals$common_name)
    dx[i] <- -0.02
    dy[i] <- -0.14
  }
  text(x + dx, y + dy, labels, cex = 0.83)
}
png(file.path(folder, paste0(item, "_replot.png")), width = 1760, height = 730, res = 150)
par(mfrow = c(1, 2), mar = c(4, 4, 2.2, 0.8), oma = c(2, 0, 0, 0))
draw_panel(panel_x, panel_y, "Printed panel")
draw_panel(animals$log_brain_volume, animals$log_n_areas, "Caption coordinates", TRUE)
mtext("Both panels show the published regression   y = 0.4032x − 0.4988   (11 animals)",
      side = 1, outer = TRUE, line = 0.4, cex = 0.88)
dev.off()
