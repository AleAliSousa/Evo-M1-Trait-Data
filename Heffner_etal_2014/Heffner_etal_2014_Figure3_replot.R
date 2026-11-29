# Three individuals and the extracted mean, on the printed logarithmic x axis.
args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', args[grep('^--file=', args)][1])
folder <- dirname(normalizePath(script))
item <- 'Heffner_etal_2014_Figure3'
d <- read.csv(file.path(folder, paste0(item, '.csv')), check.names = FALSE)
freq <- unique(d$frequency_kHz)
mean_y <- vapply(freq, function(f) d$mean_threshold_dB_SPL_3_animals[match(f, d$frequency_kHz)], 0.0)
png(file.path(folder, paste0(item, '_replot.png')), width = 1100, height = 760, res = 150)
par(mar = c(5, 5, 2, 1))
plot(NA, xlim = c(0.025, 40), ylim = c(-5, 85), log = 'x',
     xlab = 'Frequency (kHz)', ylab = 'Threshold (dB SPL)')
abline(h = c(0, 60), col = 'gray75', lty = 2)
lines(freq, mean_y, lwd = 1.8)
for (i in seq_along(c('A', 'B', 'C'))) {
  x <- d[d$individual == c('A', 'B', 'C')[i], ]
  text(x$frequency_kHz, x$threshold_dB_SPL, labels = c('A', 'B', 'C')[i],
       cex = 0.65, pos = 3 + (i %% 2))
}
dev.off()
