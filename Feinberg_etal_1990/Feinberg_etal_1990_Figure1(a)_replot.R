# Secondary Huttenlocher observations as printed on Feinberg's linear age axis.
args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', args[grep('^--file=', args)][1])
folder <- dirname(normalizePath(script))
item <- 'Feinberg_etal_1990_Figure1(a)'
d <- read.csv(file.path(folder, paste0(item, '.csv')), check.names = FALSE)
png(file.path(folder, paste0(item, '_replot.png')), width = 1000, height = 750, res = 150)
par(mar = c(5, 5, 2, 1))
plot(d$age_years, d$Synaptic_density.synapses_mm3 / 1e8,
     xlim = c(0, 35), ylim = c(0, 25), pch = 1,
     xlab = 'Age (years)', ylab = 'Synapses/mm³ (×10^8)', main = 'Figure 1(a)')
dev.off()
