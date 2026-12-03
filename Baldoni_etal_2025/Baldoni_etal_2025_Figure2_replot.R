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
## Replot exact deposited individual counts plus separately digitized posterior summaries.
me <- "Baldoni_etal_2025_Figure2_replot.R"
a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
if (!length(a) || basename(sub("^--file=", "", a[1])) != me) stop("Run with Rscript")
folder <- dirname(normalizePath(sub("^--file=", "", a[1])))
base <- sub("_replot\\.R$", "", me)
d <- figure_read_csv(file.path(folder, paste0(base, ".csv")), check.names = FALSE)
p <- figure_read_csv(file.path(folder, "reference_tables", paste0(base, "_posterior_digitized.csv")), check.names = FALSE)
stopifnot(nrow(d) == 98L, nrow(p) == 28L)
d <- d[d$figure2_plotted, , drop = FALSE]
regions <- unique(d$Structure_as_published)
cols <- c("#fa8072", "#c99a00", "#4cae2d", "#16b992", "#00b6df", "#a08bf0", "#ed57cf")
png(file.path(folder, paste0(base, "_replot.png")), width = 1500, height = 2000, res = 140)
layout(matrix(c(1:7, 0, 0, 8:14, 0, 0), ncol = 3, byrow = TRUE))
par(mar = c(2, 4.5, 2, 0.5), mgp = c(2.8, 0.6, 0), cex = 0.82)
for (panel in c("A", "B")) {
  field <- if (panel == "A") "AllCells.n" else "Neurons.n"
  for (j in seq_along(regions)) {
    region <- regions[j]
    z <- d[d$Structure_as_published == region, , drop = FALSE]
    q <- p[p$source_panel == panel & p$Structure_as_published == region, , drop = FALSE]
    stopifnot(nrow(z) == 10L, nrow(q) == 2L)
    ymin <- min(z[[field]], q$CredibleInterval95_Lower_Cells.n, q$AxisLowTick_Cells.n)
    ymax <- max(z[[field]], q$CredibleInterval95_Upper_Cells.n, q$AxisHighTick_Cells.n)
    pad <- 0.03 * (ymax - ymin)
    plot(NA, xlim = c(0.5, 2.5), ylim = c(ymin - pad, ymax + pad), xaxt = "n",
         xlab = "", ylab = if (panel == "A") "Total cell count" else "Neuron count", main = q$source_facet[1], las = 1)
    abline(h = axTicks(2), col = "grey91")
    axis(1, at = 1:2, labels = c("Summer", "Winter"))
    for (k in 1:2) {
      season <- c("Summer", "Winter")[k]
      v <- z[[field]][z$season == season]
      stopifnot(length(v) == 5L)
      points(k + seq(-0.16, 0.16, length.out = length(v)), v, pch = 16, cex = 0.75, col = cols[j])
      s <- q[q$season == season, , drop = FALSE]
      segments(k, s$CredibleInterval95_Lower_Cells.n, k, s$CredibleInterval95_Upper_Cells.n,
               col = cols[j], lwd = 2)
      segments(k - 0.16, s$CredibleInterval95_Lower_Cells.n, k + 0.16, s$CredibleInterval95_Lower_Cells.n,
               col = cols[j], lwd = 2)
      segments(k - 0.16, s$CredibleInterval95_Upper_Cells.n, k + 0.16, s$CredibleInterval95_Upper_Cells.n,
               col = cols[j], lwd = 2)
      points(k, s$PosteriorMean_Cells.n, pch = 16, cex = 1.2, col = cols[j])
    }
  }
}
dev.off()
