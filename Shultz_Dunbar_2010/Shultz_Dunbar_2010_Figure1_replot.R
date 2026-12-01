args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', grep('^--file=', args, value = TRUE)[1])
dir <- dirname(normalizePath(script))
d <- read.csv(file.path(dir, 'Shultz_Dunbar_2010_Figure1.csv'), stringsAsFactors = FALSE)
png(file.path(dir, 'Shultz_Dunbar_2010_Figure1_replot.png'), width = 1300, height = 820, res = 125)
ss <- unique(d$task_legend)
pch <- setNames(c(18,3,2,8,1,4,25,16),c('Delay','Detour','Displace','LS','Oddity','Reversal','Reverse','String'))
cols <- ifelse(d$task_legend %in% c('Delay','Reversal'),'grey55','black')
plot(d$log10_hippocampus_digitized,d$ability_digitized,pch=pch[d$task_legend],
     col=cols,bg='black',xlim=c(2.17,3.84),ylim=c(-.08,1.58),
     xlab='log10 hippocampus volume (mm3)',ylab='Ability (author plotted scale)',
     main='Shultz & Dunbar 2010, Fig. 1')
legend('bottomright',legend=ss,pch=pch[ss],bty='n',cex=.7)
dev.off()
