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
# Direct replot of the six Figure 3A Sholl series.
script <- normalizePath(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1]))
folder <- dirname(script)
item <- sub("_replot[.]R$", "", basename(script))
d <- figure_read_csv(file.path(folder, paste0(item, ".csv")), check.names = FALSE)
areas <- c("M2", "S2", "V2L/TeA")
dimensions <- c("3-D", "2-D")
stopifnot(nrow(d) == 36)
png(file.path(folder, paste0(item, "_replot.png")), width = 1450, height = 950, res = 150)
par(mar = c(5, 6, 4, 2))
plot(NA, xlim = c(20, 155), ylim = c(0, 30), xaxs = "i", yaxs = "i", xaxt = "n",
     xlab = "Distance from soma (micrometres)", ylab = "Number of intersections",
     main = "Ballesteros-Yanez et al. (2006), Figure 3A: Sholl analysis")
axis(1, at = sort(unique(d$distance_from_soma_um)))
symbols <- c(1, 5, 0)
for (j in seq_along(dimensions)) for (i in seq_along(areas)) {
  z <- d[d$area_as_published == areas[i] & d$analysis_dimension == dimensions[j], ]
  z <- z[order(z$distance_from_soma_um), ]
  lines(z$distance_from_soma_um, z$sholl_intersections_mean_approx,
        lty = if (j == 1) 1 else 2, col = c("black", "grey35", "grey65")[i])
  ok <- !is.na(z$source_uncertainty_lower_endpoint_approx) & !is.na(z$source_uncertainty_upper_endpoint_approx)
  if (any(ok)) arrows(z$distance_from_soma_um[ok], z$source_uncertainty_lower_endpoint_approx[ok],
                       z$distance_from_soma_um[ok], z$source_uncertainty_upper_endpoint_approx[ok],
                       code=3, angle=90, length=0.05, col=c("black", "grey35", "grey65")[i])
  for (side in c("lower", "upper")) {
    endpoint <- z[[paste0("source_uncertainty_", side, "_endpoint_approx")]]
    single <- !ok & !is.na(endpoint)
    if (any(single)) {
      segments(z$distance_from_soma_um[single], z$sholl_intersections_mean_approx[single],
               z$distance_from_soma_um[single], endpoint[single], col=c("black", "grey35", "grey65")[i])
      segments(z$distance_from_soma_um[single]-1.2, endpoint[single],
               z$distance_from_soma_um[single]+1.2, endpoint[single], col=c("black", "grey35", "grey65")[i])
    }
  }
  points(z$distance_from_soma_um, z$sholl_intersections_mean_approx,
         pch = if (j == 1) symbols[i] else c(16, 18, 15)[i],
         col = c("black", "grey35", "grey65")[i], cex = 1.1)
}
legend("topright", paste(rep(areas, 2), rep(dimensions, each = 3)),
       lty = rep(c(1, 2), each = 3), col = rep(c("black", "grey35", "grey65"), 2),
       pch = c(symbols, 16, 18, 15), bty = "n", cex = 0.78)
tip_count <- sum(!is.na(d$source_uncertainty_lower_endpoint_approx)) +
             sum(!is.na(d$source_uncertainty_upper_endpoint_approx))
mtext(sprintf("%d error-bar tips are visible in the source. The caption leaves their statistic unspecified.", tip_count),
      3, line = 0.2, cex = 0.75)
dev.off()
