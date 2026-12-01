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
d <- figure_read_csv(file.path(dir, 'Heffner_etal_2014_Figure9.csv'), stringsAsFactors = FALSE)
png(file.path(dir, 'Heffner_etal_2014_Figure9_replot.png'), width = 1300, height = 820, res = 125)
x <- d$localization_threshold_deg
plot(NA,xlim=c(0,1),ylim=c(1,200),log='y',xaxt='n',xlab='',ylab='Localization threshold (degrees)',main='Heffner et al. 2014, Fig. 9')
segments(.5,1,.5,180)
segments(.47,x,.53,x)
left <- grepl('left',d$scale_side)
text(ifelse(left,.45,.55),x,labels=d$label_as_printed,adj=ifelse(left,1,0),cex=.48)
dev.off()
