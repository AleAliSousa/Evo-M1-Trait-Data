# Direct replot of the six Figure 3A Sholl series.
script <- normalizePath(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1]))
folder <- dirname(script)
item <- sub("_replot[.]R$", "", basename(script))
d <- read.csv(file.path(folder, paste0(item, ".csv")), check.names = FALSE)
areas <- c("M2", "S2", "V2L/TeA")
dimensions <- c("3-D", "2-D")
stopifnot(nrow(d) == 36)
png(file.path(folder, paste0(item, "_replot.png")), width = 1450, height = 950, res = 150)
par(mar = c(5, 6, 4, 2))
plot(NA, xlim = c(20, 155), ylim = c(0, 30), xaxs = "i", yaxs = "i",
     xlab = "Distance from soma (micrometres)", ylab = "Number of intersections",
     main = "Ballesteros-Yanez et al. (2006), Figure 3A: Sholl analysis")
symbols <- c(1, 5, 0)
for (j in seq_along(dimensions)) for (i in seq_along(areas)) {
  z <- d[d$area_as_published == areas[i] & d$analysis_dimension == dimensions[j], ]
  z <- z[order(z$distance_from_soma_um), ]
  lines(z$distance_from_soma_um, z$sholl_intersections_mean_approx,
        lty = if (j == 1) 1 else 2, col = c("black", "grey35", "grey65")[i])
  points(z$distance_from_soma_um, z$sholl_intersections_mean_approx,
         pch = if (j == 1) symbols[i] else symbols[i] + 15,
         col = c("black", "grey35", "grey65")[i], cex = 1.1)
}
legend("topright", paste(rep(areas, 2), rep(dimensions, each = 3)),
       lty = rep(c(1, 2), each = 3), col = rep(c("black", "grey35", "grey65"), 2),
       pch = c(symbols, symbols + 15), bty = "n", cex = 0.78)
mtext("Approximate points; source error bars were not extracted.", 3, line = 0.2, cex = 0.75)
dev.off()
