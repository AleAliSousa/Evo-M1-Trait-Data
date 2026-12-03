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
par(yaxs = "i", las = 1, mfrow = c(1, 2), mar = c(5, 4, 2, 1))
for (region in regions) {
  x <- d[d$Region_code == region, ]
  groups <- c('NT', 'EH', 'MH')
  x <- x[order(match(x$Group_printed, groups), match(x$Hemisphere, c('Left', 'Right'))), ]
  baseline <- if (region == 'Ce A') 5.2 else 40
  top <- if (region == 'Ce A') 6.8 else 65
  plot(NA, xlim = c(0.4, 6.6), ylim = c(baseline, top), xaxt = 'n',
       xlab = 'Group and hemisphere', ylab = 'Volume (cc)', main = region)
  at <- c(.85, 1.55, 3.15, 3.85, 5.45, 6.15)
  axis(1, at = c(1.2, 3.5, 5.8), labels = groups)
  rect(at - 0.34, baseline, at + 0.34, x$Volume_cc,
       col = rep(c('gray65', 'black'), 3), border = NA)
  text(at, baseline + .03*(top-baseline), substr(x$Hemisphere, 1, 1),
       col=rep(c("black","white"),3), cex=.75)
  arrows(at, x$Volume_cc, at, x$Upper_1SD_cc,
         angle = 90, code = 2, length = 0.035)
}
dev.off()
