# Three printed audiogram curves, reconstructed from the extracted item rows.
args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', args[grep('^--file=', args)][1])
folder <- dirname(normalizePath(script))
item <- 'Heffner_etal_2003_Figure4'
d <- read.csv(file.path(folder, paste0(item, '.csv')), check.names = FALSE)
species <- unique(d$species_as_published)
png(file.path(folder, paste0(item, '_replot.png')), width = 1100, height = 750, res = 150)
par(mar = c(5, 5, 2, 1))
plot(NA, xlim = c(1, 160), ylim = c(0, 90), log = 'x',
     xlab = 'Frequency (kHz)', ylab = 'Threshold (dB SPL)')
abline(h = 60, col = 'gray70', lwd = 0.7)
for (i in seq_along(species)) {
  x <- d[d$species_as_published == species[i], ]
  x <- x[order(x$vertex_index), ]
  lines(x$frequency_kHz, x$threshold_dB_SPL, lty = i, lwd = if (i == 2) 2 else 1.4)
}
legend('topleft', legend = species, lty = seq_along(species),
       lwd = c(1.4, 2, 1.4), bty = 'n', cex = 0.8)
dev.off()
