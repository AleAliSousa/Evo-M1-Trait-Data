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
# Replot the 13 extracted relative-volume panels from the active item table.
args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', args[grep('^--file=', args)][1])
folder <- dirname(normalizePath(script))
item <- 'Kochiyama_etal_2018_Figure3A'
d <- figure_read_csv(file.path(folder, paste0(item, '.csv')), check.names = FALSE)
png(file.path(folder, paste0(item, '_replot.png')), width = 1600, height = 1250, res = 150)
par(las = 1, yaxs = 'i', xaxs = 'i', mfrow = c(3, 5), mar = c(3, 3.5, 2, 0.5), oma = c(0, 2, 0, 0))
for (i in seq_len(nrow(d))) {
  vals <- as.numeric(d[i, c('NT_rel', 'EH_rel', 'MH_rel')])
  upper <- as.numeric(d[i, c('NT_upper_1SD_rel', 'EH_upper_1SD_rel', 'MH_upper_1SD_rel')])
  lo <- if (d$Region_code[i] == 'Oc SM') 0.9 else 0.8
  hi <- if (d$Region_code[i] == 'Oc SM') 1.2 else 1.1
  plot(NA, xlim = c(0.5, 3.5), ylim = c(lo, hi), xaxt = 'n',
       xlab = '', ylab = '', main = d$Region_code[i], cex.main = 0.85)
  axis(1, at = 1:3, labels = c('NT', 'EH', 'MH'), cex.axis = 0.75)
  abline(h = 1, lty = 2, col = 'gray55')
  rect(1:3 - 0.18, lo, 1:3 + 0.18, vals, col = 'gray65', border = NA)
  arrows(1:3, vals, 1:3, upper, angle = 90, code = 2, length = 0.025)
}
mtext('Relative volume (MH = 1)', side = 2, outer = TRUE, line = 0.5)
dev.off()
