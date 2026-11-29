args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', grep('^--file=', args, value = TRUE)[1])
dir <- dirname(normalizePath(script))
d <- read.csv(file.path(dir, 'Heffner_etal_2014_Figures10-11.csv'), stringsAsFactors = FALSE)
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
