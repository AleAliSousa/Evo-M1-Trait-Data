# Behavioral polyline vertices and inferior-colliculus markers from the item CSV.
args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', args[grep('^--file=', args)][1])
folder <- dirname(normalizePath(script))
item <- 'Koay_etal_2002_Figure3'
d <- read.csv(file.path(folder, paste0(item, '.csv')), check.names = FALSE)
series <- unique(d$series_as_printed)
png(file.path(folder, paste0(item, '_replot.png')), width = 1100, height = 760, res = 150)
par(mar = c(5, 5, 2, 1))
plot(NA, xlim = c(1, 110), ylim = c(0, 90), log = 'x',
     xlab = 'Frequency (kHz)', ylab = 'Threshold (dB SPL)')
for (i in seq_along(series)) {
  x <- d[d$series_as_printed == series[i], ]
  x <- x[order(x$frequency_kHz), ]
  lines(x$frequency_kHz, x$threshold_dB_SPL, lwd = if (i == 1) 2.2 else 1)
  if (i == 2) points(x$frequency_kHz, x$threshold_dB_SPL, pch = 19, cex = 0.6)
}
legend('topright', legend = series, lwd = c(2.2, 1), pch = c(NA, 19),
       bty = 'n', cex = 0.8)
dev.off()
