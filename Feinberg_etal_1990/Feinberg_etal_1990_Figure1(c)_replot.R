# Secondary Chugani frontal-cortex observations; published fitted curve omitted.
args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', args[grep('^--file=', args)][1])
folder <- dirname(normalizePath(script))
item <- 'Feinberg_etal_1990_Figure1(c)'
d <- read.csv(file.path(folder, paste0(item, '.csv')), check.names = FALSE)
png(file.path(folder, paste0(item, '_replot.png')), width = 1000, height = 750, res = 150)
par(mar = c(5, 5, 2, 1))
plot(d$age_years, d$lCMRGlc.umol_min_100g,
     xlim = c(0, 35), ylim = c(0, 100), pch = 1,
     xlab = 'Age (years)', ylab = 'lCMRGlc (µmol/min/100 g)', main = 'Figure 1(c)')
dev.off()
