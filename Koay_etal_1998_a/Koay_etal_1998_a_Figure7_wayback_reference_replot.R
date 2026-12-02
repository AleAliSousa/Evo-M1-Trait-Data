# Compare the two approximate figure readings with the cited audiogram limits.
a <- grep('^--file=',commandArgs(FALSE),value=TRUE)
stopifnot(length(a)==1L)
folder <- dirname(normalizePath(sub('^--file=','',a)))
item <- 'Koay_etal_1998_a_Figure7_wayback_reference'
d <- read.csv(file.path(folder,'reference_tables',paste0(item,'.csv')),check.names=FALSE)
png(file.path(folder,paste0(item,'_replot.png')),width=1000,height=600,res=150)
par(mar=c(5,5,4,1))
plot(NA,xlim=range(c(d$figure_high_limit_khz,d$reported_high_limit_khz))*c(.998,1.002),
     ylim=range(c(d$figure_low_limit_khz,d$reported_low_limit_khz))*c(.97,1.05),log='xy',
     xlab='High-frequency limit at60dB SPL(kHz)',ylab='Low-frequency limit at60dB SPL(kHz)',
     main='Koay Figure 7 and reported audiogram limits')
points(d$figure_high_limit_khz,d$figure_low_limit_khz,pch=1,col=c('steelblue4','firebrick'))
points(d$reported_high_limit_khz,d$reported_low_limit_khz,pch=4,col=c('steelblue4','firebrick'))
text(d$figure_high_limit_khz,d$figure_low_limit_khz,labels=paste('Figure',d$figure_id),pos=2,cex=.75)
text(d$reported_high_limit_khz,d$reported_low_limit_khz,labels=d$species_as_published,pos=2,cex=.75)
legend('topright',c('Approximate figure reading','Reported source value'),pch=c(1,4),bty='n',cex=.7)
mtext('Figure label assignments are provisional. The reported kangaroo-rat low limit is extrapolated.',side=1,line=3.7,cex=.7)
dev.off()
