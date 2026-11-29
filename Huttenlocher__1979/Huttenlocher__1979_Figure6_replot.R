args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', grep('^--file=', args, value = TRUE)[1])
dir <- dirname(normalizePath(script))
item <- 'Huttenlocher__1979_Figure6'
d <- read.csv(file.path(dir, paste0(item, '.csv')), stringsAsFactors = FALSE)
x <- ifelse(d$age_column == 'Adult', 4.4,
            ifelse(d$age_column == 'Aged (74-90)', 5,
                   ifelse(grepl('NB-2', d$abscissa_segment), d$age_years,
                          2.7 + (d$age_years - 5) * .2)))
y <- d$Brain_mass.mg / 1000
png(file.path(dir, paste0(item, '_replot.png')), width = 1200, height = 700, res = 130)
par(mar = c(6, 5, 3, 2))
plot(x, y, pch = 1, xlim = c(-.1, 5.25), ylim = c(0, 1500), axes = FALSE,
     xlab = '', ylab = 'Brain weight (g)',
     main = 'Huttenlocher 1979, Figure 6')
axis(2, las = 1)
axis(1, at = c(0, .5, 1, 2, 2.7, 3.7, 4.4, 5),
     labels = c('NB', '0.5', '1', '2', '5', '10', 'Adult', 'Aged'))
mtext('Age (years; broken source abscissa)', side = 1, line = 3)
abline(v = c(2.35, 4.05), col = 'grey80', lty = 3)
box()
dev.off()
