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
# Replot extracted left/right cerebellar volumes by printed group and region.
args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', args[grep('^--file=', args)][1])
folder <- dirname(normalizePath(script))
item <- 'Kochiyama_etal_2018_Figure3B'
d <- figure_read_csv(file.path(folder, paste0(item, '.csv')), check.names = FALSE)
regions <- unique(d$Region_code)
png(file.path(folder, paste0(item, '_replot.png')), width = 1100, height = 680, res = 150)
par(mfrow = c(1, 2), mar = c(5, 4, 2, 1))
for (region in regions) {
  x <- d[d$Region_code == region, ]
  groups <- c('NT', 'EH', 'MH')
  x <- x[order(match(x$Group_printed, groups), match(x$Hemisphere, c('Left', 'Right'))), ]
  baseline <- if (region == 'Ce A') 5.2 else 40
  top <- if (region == 'Ce A') 6.8 else 65
  plot(NA, xlim = c(0.4, 6.6), ylim = c(baseline, top), xaxt = 'n',
       xlab = 'Group and hemisphere', ylab = 'Volume (cc)', main = region)
  axis(1, at = 1:6, labels = paste(x$Group_printed, substr(x$Hemisphere, 1, 1)),
       las = 2, cex.axis = 0.75)
  rect(1:6 - 0.34, baseline, 1:6 + 0.34, x$Volume_cc,
       col = rep(c('gray65', 'black'), 3), border = NA)
  arrows(1:6, x$Volume_cc, 1:6, x$Upper_1SD_cc,
         angle = 90, code = 2, length = 0.035)
}
dev.off()
