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
# Source Figure 2 pure-tone and noise-band lines; no new curve fitting.
args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', args[grep('^--file=', args)][1])
folder <- dirname(normalizePath(script))
item <- 'Heffner_etal_2013_Figure2'
d <- figure_read_csv(file.path(folder, paste0(item, '.csv')), check.names = FALSE)
series <- unique(d$series_as_printed)
png(file.path(folder, paste0(item, '_replot.png')), width = 1100, height = 760, res = 150)
par(bty = "l", las = 1, mar = c(5, 5, 2, 1))
plot(NA, xlim = c(0.5, 116), ylim = c(-5, 80), log = 'x', xaxt = 'n',
     xlab = 'Frequency (kHz)', ylab = 'Threshold (dB SPL)')
ticks <- c(0.5, 1, 2, 4, 8, 16, 32, 64, 100)
axis(1, at = ticks, labels = format(ticks, trim = TRUE, scientific = FALSE), cex.axis = 0.76)
abline(h = 60, col = 'gray70', lty = 2)
for (i in seq_along(series)) {
  x <- d[d$series_as_printed == series[i], ]
  x <- x[order(x$frequency_kHz), ]
  lines(x$frequency_kHz, x$threshold_dB_SPL, col = c('black', 'gray55')[i], lwd = 1.8)
  points(x$frequency_kHz, x$threshold_dB_SPL, pch = if (i == 1) 19 else 1,
         col = c('black', 'gray55')[i], cex = 0.6)
}
legend('top', legend = series, col = c('black', 'gray55'),
       lty = 1, pch = c(19, 1), bty = 'n', cex = 0.8)
dev.off()
