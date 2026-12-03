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
# Three stacked audiograms, preserving the additional Eptesicus dashed series.
args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', args[grep('^--file=', args)][1])
folder <- dirname(normalizePath(script))
item <- 'Wenstrup__1984_Figure8'
d <- figure_read_csv(file.path(folder, paste0(item, '.csv')), check.names = FALSE)
species <- c('Rhinolophus ferrumequinum', 'Eptesicus fuscus', 'Noctilio leporinus')
png(file.path(folder, paste0(item, '_replot.png')), width = 1050, height = 1250, res = 150)
par(mfrow = c(3, 1), mar = c(3.5, 5, 2, 1), oma = c(2, 0, 0, 0))
for (s in species) {
  plot(NA, xlim = c(0.5, 150), ylim = c(-10, 100), log = 'x',
       xlab = '', ylab = 'Intensity (dB SPL)', main = s)
  abline(h = 0, col = 'gray75', lwd = 0.7)
  x <- d[d$binomial_as_printed == s, ]
  for (style in unique(x$series_as_printed)) {
    z <- x[x$series_as_printed == style, ]
    z <- z[order(z$frequency_kHz), ]
    dashed <- grepl('dashed', style)
    lines(z$frequency_kHz, z$threshold_dB_SPL, lty = if (dashed) 2 else 1, lwd = 1.5)
    if (dashed) points(z$frequency_kHz, z$threshold_dB_SPL, pch = 1, cex = 0.65)
  }
}
mtext('Frequency (kHz)', side=1, outer=TRUE, line=.4)
dev.off()
