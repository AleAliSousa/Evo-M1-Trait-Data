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
# Direct replot of the three Figure 3B spine-density series.
script <- normalizePath(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1]))
folder <- dirname(script)
item <- sub("_replot[.]R$", "", basename(script))
d <- figure_read_csv(file.path(folder, paste0(item, ".csv")), check.names = FALSE)
areas <- c("M2", "S2", "V2L/TeA")
stopifnot(nrow(d) == 48)
png(file.path(folder, paste0(item, "_replot.png")), width = 1450, height = 950, res = 150)
par(bty = 'l', las = 1, mar = c(5, 6, 4, 2))
plot(NA, xaxt = "n", xlim = c(5, 195), ylim = c(0, 25), xaxs = "i", yaxs = "i",
     xlab = "Distance from soma (micrometres)",
     ylab = "Spines per 10 micrometres",
     main = "B   Density of the spines")
axis(1, at = seq(10, 190, 20))
for (i in seq_along(areas)) {
  z <- d[d$area_as_published == areas[i], ]
  z <- z[order(z$distance_from_soma_um), ]
  lines(z$distance_from_soma_um, z$spines_per_10um_approx,
        col = "black")
  points(z$distance_from_soma_um, z$spines_per_10um_approx,
         pch = c(16, 5, 15)[i], col = c("black", "grey35", "grey65")[i], cex = 1.1)
}
legend("topright", areas, pch = c(16, 5, 15),
       col = c("black", "grey35", "grey65"), lty = 1, bty = "n")
mtext("Approximate points; missing distal values are not zero.", 3, line = 0.2, cex = 0.75)
dev.off()
