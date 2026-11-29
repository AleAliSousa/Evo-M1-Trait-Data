args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', grep('^--file=', args, value = TRUE)[1])
dir <- dirname(normalizePath(script))
d <- read.csv(file.path(dir, 'Shultz_Dunbar_2010_Figure1.csv'), stringsAsFactors = FALSE)
png(file.path(dir, 'Shultz_Dunbar_2010_Figure1_replot.png'), width = 1300, height = 820, res = 125)
ss <- unique(d$task_legend)
pch <- setNames(c(18,3,17,16,1,4,25,2),c('Delay','Detour','Displace','LS','Oddity','Reversal','Reverse','String'))
plot(d$log10_hippocampus_digitized,d$ability_digitized,pch=pch[d$task_legend],
     xlab='log10 hippocampus volume (mm3)',ylab='Ability (author plotted scale)',
     main='Shultz & Dunbar 2010, Fig. 1')
legend('bottomright',legend=ss,pch=pch[ss],bty='n',cex=.7)
dev.off()
