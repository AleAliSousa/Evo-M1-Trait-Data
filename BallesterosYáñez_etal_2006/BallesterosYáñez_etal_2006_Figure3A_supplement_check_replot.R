# Comparison view only. Read the saved check table; do not recalculate or extract data.
a <- grep('^--file=',commandArgs(FALSE),value=TRUE)
stopifnot(length(a)==1L)
folder <- dirname(normalizePath(sub('^--file=','',a)))
item <- 'BallesterosYáñez_etal_2006_Figure3A_supplement_check'
d <- read.csv(file.path(folder,'reference_tables','BallesterosYáñez_etal_2006_Figure3A_supplement_mean_checks.csv'),check.names=FALSE)
png(file.path(folder,paste0(item,'_replot.png')),width=1500,height=600,res=150)
par(mfrow=c(1,3),mar=c(4,4,3,1),oma=c(2,0,1,0))
for (area in c('M2','S2','V2L/TeA')) {
  z <- d[d$series_as_printed==area,]
  plot(z$distance_from_soma_um,z$companion_mean,type='b',pch=16,xaxt='n',ylim=c(0,30),xlim=c(25,150),
       xlab='Distance from soma (µm)',ylab='Sholl intersections',main=paste(area,'3-D'))
  axis(1,at=z$distance_from_soma_um)
  arrows(z$distance_from_soma_um,z$companion_mean-z$companion_cell_sem,
         z$distance_from_soma_um,z$companion_mean+z$companion_cell_sem,
         angle=90,code=3,length=0.035)
  points(z$distance_from_soma_um,z$figure_mean_approx,pch=1,col='firebrick',cex=1.3)
  if (area=='M2') legend('topright',legend=c('Companion mean ± cell SEM','Original approximate means'),
                         col=c('black','firebrick'),pch=c(16,1),bty='n',cex=.7)
}
mtext('Related-source comparison: original Figure 3A uncertainty remains unspecified; 2-D observations omitted.',side=1,outer=TRUE,cex=.75)
dev.off()
