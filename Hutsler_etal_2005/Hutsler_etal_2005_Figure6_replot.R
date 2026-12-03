# Common figure-matrix fields; retain legacy calculation names internally.
local({
  a <- grep('^--file=',commandArgs(FALSE),value=TRUE)
  p <- if (length(a)) sub('^--file=','',a[1]) else NULL
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { p <- fr$ofile; break }
  if (is.null(p)) stop('Run this saved figure script with Rscript or source().')
  d <- dirname(normalizePath(p))
  while (!file.exists(file.path(d,'_helpers','figure_matrix_format.R')) && dirname(d)!=d) d <- dirname(d)
  source(file.path(d,'_helpers','figure_matrix_format.R'),local=.GlobalEnv)
})
# Nine source bars per panel with source upper whisker endpoints. Figure 6
# does not identify the whisker statistic; keep its type unspecified.
args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', args[grep('^--file=', args)][1])
folder <- dirname(normalizePath(script))
item <- 'Hutsler_etal_2005_Figure6'
d <- figure_read_csv(file.path(folder, paste0(item, '.csv')), check.names = FALSE)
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
mean_a <- make_matrix('absolute_thickness_um')
cap_a <- make_matrix('upper_whisker_endpoint_um')
mid_a <- barplot(mean_a, beside = TRUE, ylim = c(0, 1600),
                 col = c('gray35', 'gray65', 'white'), border = 'black',
                 ylab = 'Absolute thickness (µm)', main = 'A  Supragranular II/III')
box()
abline(h=seq(200,1600,200), col="grey88", lwd=.65)
mid_a <- barplot(mean_a, beside=TRUE, add=TRUE, axes=FALSE, axisnames=FALSE,
                 col=c("gray35","gray65","white"), border="black")
segments(mid_a, mean_a, mid_a, cap_a)
segments(mid_a - 0.08, cap_a, mid_a + 0.08, cap_a)
legend('topright', legend = regions, fill = c('gray35', 'gray65', 'white'), bty = 'n', cex = 0.8)
mean_b <- make_matrix('proportional_thickness') * 100
cap_b <- make_matrix('upper_whisker_endpoint_proportion') * 100
mid_b <- barplot(mean_b, beside = TRUE, ylim = c(0, 60),
                 col = c('gray35', 'gray65', 'white'), border = 'black',
                 ylab = 'Proportional thickness (%)', main = 'B  Supragranular II/III')
box()
abline(h=seq(10,60,10), col="grey88", lwd=.65)
mid_b <- barplot(mean_b, beside=TRUE, add=TRUE, axes=FALSE, axisnames=FALSE,
                 col=c("gray35","gray65","white"), border="black")
segments(mid_b, mean_b, mid_b, cap_b)
segments(mid_b - 0.08, cap_b, mid_b + 0.08, cap_b)
dev.off()
