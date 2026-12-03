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
# Four source panels: two vole species crossed with absolute/relative volume.
args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', args[grep('^--file=', args)][1])
folder <- dirname(normalizePath(script))
item <- 'Jacobs_etal_1990_Figure1'
d <- figure_read_csv(file.path(folder, paste0(item, '.csv')), check.names = FALSE)
png(file.path(folder, paste0(item, '_replot.png')), width = 920, height = 1120, res = 150)
par(xaxs="i", yaxs="i", las=1, mfrow = c(2, 2), mar = c(4, 4, 2, 1))
species <- c('Meadow Vole', 'Pine Vole')
for (s in species) for (measure in c('absolute', 'relative')) {
  x <- d[d$figure_species_label == s, ]
  x <- x[match(c('Male', 'Female'), x$sex), ]
  if (measure == 'absolute') {
    y <- x$hippocampus_volume_estimate_mm3
    se <- x$hippocampus_volume_SE_estimate_mm3
    lim <- c(20, 40); lab <- 'Hippocampal volume (mm³)'
  } else {
    y <- x$relative_axis_mean_estimate
    se <- x$relative_axis_SE_estimate
    lim <- c(0.04, 0.06); lab <- 'Relative volume (printed axis ×100)'
  }
  plot(1:2, y, xlim = c(0.5, 2.5), ylim = lim, xaxt = 'n', pch = 19,
       xlab = '', ylab = lab, main = paste(LETTERS[(match(s, species)-1)*2 + match(measure, c("absolute","relative"))], s))
  axis(1, at = 1:2, labels = c('Male', 'Female'))
  lines(1:2, y)
  arrows(1:2, y - se, 1:2, y + se, angle = 90, code = 3, length = 0.06)
}
dev.off()
