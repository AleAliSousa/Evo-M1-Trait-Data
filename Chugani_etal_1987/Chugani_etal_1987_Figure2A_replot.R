# Extracted individual cortical lCMRGlc points, panel A only.
args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', args[grep('^--file=', args)][1])
folder <- dirname(normalizePath(script))
item <- 'Chugani_etal_1987_Figure2A'
d <- read.csv(file.path(folder, paste0(item, '.csv')), check.names = FALSE)
x <- ifelse(d$age_as_printed == 'adult group', 17.3, d$age_years)
symbols <- c(square = 15, circle = 16, open_circle = 1, triangle = 17)
png(file.path(folder, paste0(item, '_replot.png')), width = 1150, height = 750, res = 150)
par(mar = c(5, 5, 2, 1))
plot(NA, xlim = c(0, 18), ylim = c(0, 72), xaxt = 'n',
     xlab = 'Age (years; adult group at right)',
     ylab = 'lCMRGlc (µmol/min/100 g)', main = 'Figure 2A')
axis(1, at = c(seq(0, 16, 2), 17.3), labels = c(seq(0, 16, 2), 'Adult'))
for (s in names(symbols)) {
  j <- d$plot_symbol == s
  points(x[j], d$lCMRGlc.umol_min_100g[j], pch = symbols[s], cex = 0.8)
}
legend('topright', legend = c('Frontal', 'Parietal', 'Temporal', 'Occipital'),
       pch = c(15, 16, 1, 17), bty = 'n', cex = 0.75)
dev.off()
