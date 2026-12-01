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
d <- figure_read_csv(file.path(dir, 'Heffner_etal_2014_Figures10-11.csv'), stringsAsFactors = FALSE)
png(file.path(dir, 'Heffner_etal_2014_Figures10-11_replot.png'), width = 1300, height = 820, res = 125)
par(mfrow=c(1,2),mar=c(5,4,3,1))
left <- grepl('both',d$cue_group)
draw_scale <- function(v,lim,log_axis,title,ylab) {
  plot(NA,xlim=c(0,1),ylim=lim,log=log_axis,xaxt='n',xlab='',ylab=ylab,main=title)
  segments(.5,min(lim),.5,max(lim))
  segments(.47,v,.53,v)
  text(ifelse(left,.44,.56),v,labels=d$species_as_published,
       adj=ifelse(left,1,0),cex=.4)
}
draw_scale(d$sound_localization_threshold_deg,c(0,35),'','Figure 10','Localization threshold (degrees)')
draw_scale(d$functional_interaural_distance_us,c(40,4000),'y','Figure 11','Interaural distance (microseconds)')
dev.off()
