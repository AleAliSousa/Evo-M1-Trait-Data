# Caption coordinates are already logarithms; the hypothetical human is off plot.
args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', args[grep('^--file=', args)][1])
folder <- dirname(normalizePath(script))
item <- 'Changizi__2001_Figure3'
d <- read.csv(file.path(folder, paste0(item, '.csv')), check.names = FALSE)
plotted <- d$common_name != 'human'
png(file.path(folder, paste0(item, '_replot.png')), width = 1050, height = 750, res = 150)
par(mar = c(5, 5, 2, 1))
plot(d$log_brain_volume[plotted], d$log_n_areas[plotted],
     xlim = c(2.5, 5.5), ylim = c(0, 2), pch = 18,
     xlab = 'log10 brain volume (mm³)', ylab = 'log10 number of areas')
abline(h = 1, col = 'gray70', lwd = 0.7)
text(d$log_brain_volume[plotted], d$log_n_areas[plotted],
     labels = d$common_name[plotted], pos = 3, cex = 0.65)
dev.off()
