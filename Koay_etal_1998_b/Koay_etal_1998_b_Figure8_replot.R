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
plot(NA,xlim=c(1,200),ylim=c(0,1),log='x',yaxt='n',xlab='Azimuthal localization threshold (degrees)',ylab='',main='Koay et al. 1998, Fig. 8')
abline(h=.5)
segments(x,.46,x,.54,col=ifelse(d$stimulus_over_100ms,'grey40','black'),lty=ifelse(d$stimulus_over_100ms,2,1))
y <- ifelse(d$position_in_figure=='above',.67,.31)
text(x,y,labels=d$label_as_printed,srt=90,adj=0,cex=.47,xpd=NA)
dev.off()
