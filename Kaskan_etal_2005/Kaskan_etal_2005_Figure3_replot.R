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
# Replot source Figure 3a,b point clouds, retaining day/night and monotreme codes.
args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', args[grep('^--file=', args)][1])
folder <- dirname(normalizePath(script))
item <- 'Kaskan_etal_2005_Figure3'
d <- figure_read_csv(file.path(folder, paste0(item, '.csv')), check.names = FALSE)
symbols <- c(nocturnal = 15, diurnal = 1, Monotremata = 3)
png(file.path(folder, paste0(item, '_replot.png')), width = 1100, height = 650, res = 150)
par(mfrow = c(1, 2), mar = c(5, 4.5, 2, 1))
for (panel in c('a', 'b')) {
  x <- d[d$panel == panel, ]
  plot(NA, xlim = c(-0.5, 5), ylim = c(-1, if (panel == 'a') 4.2 else 5), yaxt = 'n', xaxt = 'n',
       xlab = 'log total neocortex',
       ylab = if (panel == 'a') 'log V1' else 'log total visual cortex',
       main = paste('Figure 3', panel))
  axis(2, at = -1:4)
  axis(1, at = seq(-0.5, 4.5, 1))
  for (g in unique(x$group)) {
    j <- x$group == g
    pch <- if (grepl('monotrem', g, ignore.case = TRUE)) 3 else symbols[g]
    points(x$log_total_neocortex[j], x$log_y_value[j], pch = pch)
  }
  if (panel == 'a') legend('topleft', legend = c('nocturnal', 'diurnal', 'monotreme'),
                          pch = c(15, 1, 3), bty = 'n', cex = 0.7)
}
dev.off()
