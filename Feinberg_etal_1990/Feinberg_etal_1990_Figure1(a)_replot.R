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
# Secondary Huttenlocher observations as printed on Feinberg's linear age axis.
args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', args[grep('^--file=', args)][1])
folder <- dirname(normalizePath(script))
item <- 'Feinberg_etal_1990_Figure1(a)'
d <- figure_read_csv(file.path(folder, paste0(item, '.csv')), check.names = FALSE)
png(file.path(folder, paste0(item, '_replot.png')), width = 680, height = 850, res = 150)
par(xaxs = "i", yaxs = "i", las = 1, mar = c(5, 5, 2, 1))
plot(d$age_years, d$Synaptic_density.synapses_mm3 / 1e8,
     xlim = c(0, 35), ylim = c(0, 25), pch = 1,
     xlab = 'Age (years)', ylab = 'Synapses/mm³ (×10^8)', main = '')
legend('topright', '(a)', bty = 'n')
dev.off()
