# Three source panels, using the extracted item rows without fitting lines.
args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', args[grep('^--file=', args)][1])
folder <- dirname(normalizePath(script))
item <- 'Carlo_Stevens_2013_Figure2'
d <- read.csv(file.path(folder, paste0(item, '.csv')), check.names = FALSE)
d <- d[order(d$point_id), ]
symbols <- c(mouse = 1, rat = 0, cat = 2, monkey = 5)
cols <- c('cells_per_mm2', 'neurons_per_mm2', 'glia_per_mm2')
titles <- c('A  All cells', 'B  Neurons', 'C  Glia')
png(file.path(folder, paste0(item, '_replot.png')), width = 1050, height = 1380, res = 150)
par(mfrow = c(3, 1), mar = c(4, 5, 2, 1), oma = c(1, 0, 0, 0))
for (i in seq_along(cols)) {
  plot(NA, xlim = c(0, 3), ylim = c(0, 200),
       xlab = 'Cortical thickness (mm)',
       ylab = 'Cells under 1 mm² (thousands)', main = titles[i])
  for (s in names(symbols)) {
    j <- d$species_as_published == s
    points(d$cortical_thickness_mm[j], d[[cols[i]]][j] / 1000,
           pch = symbols[s], cex = 1.15)
  }
  if (i == 1) legend('bottomright', legend = names(symbols), pch = symbols,
                     bty = 'n', cex = 0.8)
}
dev.off()
