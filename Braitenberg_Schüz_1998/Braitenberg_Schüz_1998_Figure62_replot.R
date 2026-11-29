# Replot the extracted histogram; all bar heights come from the item table.
args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', args[grep('^--file=', args)][1])
folder <- dirname(normalizePath(script))
item <- 'Braitenberg_Schüz_1998_Figure62'
d <- read.csv(file.path(folder, paste0(item, '.csv')), check.names = FALSE)
d <- d[order(d$source_row), ]
png(file.path(folder, paste0(item, '_replot.png')), width = 1200, height = 720, res = 150)
par(mar = c(5, 5, 2, 1))
plot(NA, xlim = c(0, 10), ylim = c(0, max(d$count_digitized) * 1.08),
     xlab = 'Distance from injection site (mm)', ylab = 'Number of neurons',
     xaxt = 'n', yaxt = 'n')
axis(1, at = 0:10)
axis(2, at = c(0, 100, 300, 500, 700), las = 1)
rect(d$bin_start_mm, 0, d$bin_end_mm, d$count_digitized,
     border = 'black', col = 'white', lwd = 0.6)
dev.off()
