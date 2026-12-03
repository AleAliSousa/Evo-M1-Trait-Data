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
args <- grep('^--file=', commandArgs(FALSE), value=TRUE)
stopifnot(length(args)==1L)
folder <- dirname(normalizePath(sub('^--file=', '', args[1])))
d <- figure_read_csv(file.path(folder,'Westergaard_Hyatt_1994_Figure1.csv'),stringsAsFactors=FALSE)
stopifnot(identical(d$source_order,1:6))
png(file.path(folder,'Westergaard_Hyatt_1994_Figure1_replot.png'),width=900,height=650,res=120)
par(mar=c(10,6,3,1))
bp <- barplot(d$adjusted_frequency_difference_score,names.arg=d$behavior_as_published,
              las=2,ylim=c(-5,20),ylab='Adjusted frequency score difference',
              space=0, main='Bonobo mirror-on minus mirror-off: Figure 1',col=c('black','black','grey55','grey40','white','grey20'),
              density=c(NA,24,NA,18,NA,NA),border='black')
box()
abline(h=0,lwd=1.2)
text(bp[d$significant_p_lt_0.05],d$adjusted_frequency_difference_score[d$significant_p_lt_0.05]+0.6,'*')
dev.off()
