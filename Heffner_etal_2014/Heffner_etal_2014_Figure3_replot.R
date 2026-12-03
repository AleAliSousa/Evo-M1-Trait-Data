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
# Three individuals and the extracted mean, on the printed logarithmic x axis.
args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', args[grep('^--file=', args)][1])
folder <- dirname(normalizePath(script))
item <- 'Heffner_etal_2014_Figure3'
d <- figure_read_csv(file.path(folder, paste0(item, '.csv')), check.names = FALSE)
freq <- unique(d$frequency_kHz)
mean_y <- vapply(freq, function(f) d$mean_threshold_dB_SPL_3_animals[match(f, d$frequency_kHz)], 0.0)
png(file.path(folder, paste0(item, '_replot.png')), width = 1100, height = 760, res = 150)
par(bty = "l", las = 1, mar = c(5, 5, 2, 1))
plot(NA, xlim = c(0.025, 40), ylim = c(-5, 85), log = 'x', xaxt = 'n',
     xlab = 'Frequency (kHz)', ylab = 'Threshold (dB SPL)')
ticks <- c(0.032, 0.062, 0.125, 0.25, 0.5, 1, 2, 4, 8, 16, 32)
axis(1, at = ticks, labels = as.character(ticks), cex.axis = 0.76)
abline(h = c(0, 60), col = 'gray75', lty = 2)
lines(freq, mean_y, lwd = 1.8)
for (i in seq_along(c('A', 'B', 'C'))) {
  x <- d[d$individual == c('A', 'B', 'C')[i], ]
  text(x$frequency_kHz, x$threshold_dB_SPL, labels = c('A', 'B', 'C')[i],
       cex = 0.65)
}
dev.off()
