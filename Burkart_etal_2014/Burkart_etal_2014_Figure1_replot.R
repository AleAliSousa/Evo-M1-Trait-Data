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
# Replot the 15 extracted species means without refitting the source regressions.
args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', args[grep('^--file=', args)][1])
folder <- dirname(normalizePath(script))
item <- 'Burkart_etal_2014_Figure1'
d <- figure_read_csv(file.path(folder, paste0(item, '.csv')), check.names = FALSE)
png(file.path(folder, paste0(item, '_replot.png')), width = 1150, height = 850, res = 150)
par(mar = c(5, 5, 2, 1))
plot(d$allocare_score_plotted_estimate, d$prosociality_estimate_percent,
     xlim = c(0, 4), ylim = c(0, 100), pch = 19, col = 'darkorange3',
     xlab = 'Extent of allomaternal care', ylab = 'Proactive prosociality (%)')
text(d$allocare_score_plotted_estimate, d$prosociality_estimate_percent,
     labels = d$species_as_published, pos = 3, cex = 0.55)
dev.off()
