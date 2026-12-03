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
args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', grep('^--file=', args, value = TRUE)[1])
dir <- dirname(normalizePath(script))
d <- figure_read_csv(file.path(dir, 'Koay_etal_1998_b_Figure8.csv'), stringsAsFactors = FALSE)
png(file.path(dir, 'Koay_etal_1998_b_Figure8_replot.png'), width = 1300, height = 820, res = 125)
x <- d$sound_localization_threshold_deg
par(mar=c(2,2,2,2))
plot(NA, xlim=c(.7,250), ylim=c(0,1), log='x', axes=FALSE, xlab='', ylab='',
     main='Azimuthal localization threshold')
rect(.8, .47, 200, .53, col='grey89', border=NA)
ticks <- c(1,2,5,10,20,50,100,180)
text(ticks, .5, paste0(ticks, '°'), cex=.8)
above <- d$position_in_figure == 'above'
for (i in seq_along(x)) {
  base <- if (above[i]) .53 else .47
  tip <- if (above[i]) .59 else .41
  segments(x[i], base, x[i], tip, lty=if (d$stimulus_over_100ms[i]) 2 else 1)
  text(x[i], tip, d$label_as_printed[i], srt=48, adj=if (above[i]) 0 else 1,
       cex=.71, xpd=NA)
}
dev.off()
