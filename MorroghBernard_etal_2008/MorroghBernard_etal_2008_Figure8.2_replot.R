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
# Source-ordered monthly diet stacks for both printed sites.
args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', args[grep('^--file=', args)][1])
folder <- dirname(normalizePath(script))
item <- 'MorroghBernard_etal_2008_Figure8.2'
d <- figure_read_csv(file.path(folder, paste0(item, '.csv')), check.names = FALSE)
cats <- c('Fruit', 'Flowers', 'Leaves', 'Bark', 'Invertebrates')
cols <- c('gray20', 'gray45', 'gray65', 'white', 'gray85')
png(file.path(folder, paste0(item, '_replot.png')), width = 1600, height = 1200, res = 150)
par(mfrow = c(2, 1), mar = c(6, 5, 2, 9))
for (site in c('Ulu Segama', 'Sabangau')) {
  z <- d[d$Site == site, ]
  months <- unique(z$Month_index)
  m <- matrix(0, nrow = length(cats), ncol = length(months),
              dimnames = list(cats, z$Month[match(months, z$Month_index)]))
  for (i in seq_len(nrow(z))) m[z$Category[i], match(z$Month_index[i], months)] <- z$Digitized_value[i]
  barplot(m, ylim = c(0, 100), col = cols, border = 'black', las = 2,
          ylab = '% of total feeding time', main = site)
  legend('topright', inset=c(-.23,0), xpd=NA, legend = rev(cats), fill = rev(cols), bty = 'n', cex = 0.7)
}
dev.off()
