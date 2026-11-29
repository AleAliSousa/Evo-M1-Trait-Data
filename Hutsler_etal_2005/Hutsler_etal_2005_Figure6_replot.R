# Nine source bars per panel; source SEM whiskers were not extracted.
args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', args[grep('^--file=', args)][1])
folder <- dirname(normalizePath(script))
item <- 'Hutsler_etal_2005_Figure6'
d <- read.csv(file.path(folder, paste0(item, '.csv')), check.names = FALSE)
orders <- c('Primate', 'Carnivore', 'Rodent')
regions <- c('Motor', 'Premotor', 'Sensory')
make_matrix <- function(col) {
  m <- matrix(NA_real_, nrow = length(regions), ncol = length(orders),
              dimnames = list(regions, orders))
  for (i in seq_len(nrow(d))) m[d$region_printed[i], d$order_printed[i]] <- d[[col]][i]
  stopifnot(!anyNA(m))
  m
}
png(file.path(folder, paste0(item, '_replot.png')), width = 1100, height = 900, res = 150)
par(mfrow = c(2, 1), mar = c(4, 5, 2, 1))
barplot(make_matrix('absolute_thickness_um'), beside = TRUE, ylim = c(0, 1600),
        col = c('gray35', 'gray65', 'white'), border = 'black',
        ylab = 'Absolute thickness (µm)', main = 'A  Supragranular II/III')
legend('topright', legend = regions, fill = c('gray35', 'gray65', 'white'), bty = 'n', cex = 0.8)
barplot(make_matrix('proportional_thickness') * 100, beside = TRUE, ylim = c(0, 60),
        col = c('gray35', 'gray65', 'white'), border = 'black',
        ylab = 'Proportional thickness (%)', main = 'B  Supragranular II/III')
dev.off()
