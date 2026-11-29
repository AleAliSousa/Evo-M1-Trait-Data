# Panels B-D, preserving the source panel and region symbols.
args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', args[grep('^--file=', args)][1])
folder <- dirname(normalizePath(script))
item <- 'Chugani_etal_1987_Figure2B-D'
d <- read.csv(file.path(folder, paste0(item, '.csv')), check.names = FALSE)
d$x_replot <- ifelse(d$age_as_printed == 'adult group', 17.3, d$age_years)
symbols <- c(square = 15, circle = 16, open_circle = 1, triangle = 17)
png(file.path(folder, paste0(item, '_replot.png')), width = 1100, height = 1500, res = 150)
par(mfrow = c(3, 1), mar = c(4, 5, 2, 1))
for (panel in c('B', 'C', 'D')) {
  z <- d[d$panel == panel, ]
  plot(NA, xlim = c(0, 18), ylim = c(0, 72), xaxt = 'n',
       xlab = 'Age (years; adult group at right)',
       ylab = 'lCMRGlc (µmol/min/100 g)', main = paste('Figure 2', panel))
  axis(1, at = c(seq(0, 16, 2), 17.3), labels = c(seq(0, 16, 2), 'Adult'))
  for (s in names(symbols)) {
    j <- z$plot_symbol == s
    points(z$x_replot[j], z$lCMRGlc.umol_min_100g[j], pch = symbols[s], cex = 0.7)
  }
  legend('topright', legend = unique(z$structure_as_printed),
         pch = symbols[z$plot_symbol[match(unique(z$structure_as_printed), z$structure_as_printed)]],
         bty = 'n', cex = 0.64)
}
dev.off()
