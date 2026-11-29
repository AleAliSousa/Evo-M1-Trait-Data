args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', grep('^--file=', args, value = TRUE)[1])
dir <- dirname(normalizePath(script))
item <- 'Huttenlocher__1979_Figure3'
d <- read.csv(file.path(dir, paste0(item, '.csv')), stringsAsFactors = FALSE)

# Display positions preserve the three differently scaled source-age segments.
x <- ifelse(grepl('NB-1', d$abscissa_segment), d$age_years,
            ifelse(grepl('5-20', d$abscissa_segment), 1.7 + (d$age_years - 5) * 0.12,
                   4.2 + (d$age_years - 40) * 0.03))
y <- d$Synaptic_density.synapses_mm3 / 1e8
png(file.path(dir, paste0(item, '_replot.png')), width = 1200, height = 700, res = 130)
par(mar = c(6, 5, 3, 2))
plot(x, y, pch = 16, xlim = c(-0.1, 6.15), ylim = c(5, 20), axes = FALSE,
     xlab = '', ylab = expression('Synapses / mm'^3~'('*10^8*')'),
     main = 'Huttenlocher 1979, Figure 3')
axis(2, las = 1)
axis(1, at = c(0, .5, 1, 1.7, 2.3, 2.9, 3.5, 4.2, 4.8, 5.4, 6),
     labels = c('NB', '0.5', '1', '5', '10', '15', '20', '40', '60', '80', '100'))
mtext('Age (years; broken source abscissa)', side = 1, line = 3)
abline(v = c(1.35, 3.85), col = 'grey80', lty = 3)
box()
dev.off()
