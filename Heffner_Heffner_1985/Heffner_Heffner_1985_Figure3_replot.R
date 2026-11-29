args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', grep('^--file=', args, value = TRUE)[1])
dir <- dirname(normalizePath(script))
d <- read.csv(file.path(dir, 'Heffner_Heffner_1985_Figure3.csv'), stringsAsFactors = FALSE)
png(file.path(dir, 'Heffner_Heffner_1985_Figure3_replot.png'), width = 1300, height = 820, res = 125)
d <- subset(d, is.finite(frequency_khz) & is.finite(value_db_spl))
freq <- ifelse(grepl('digitised', d$frequency_basis),
               d$frequency_khz_digitised, d$frequency_khz)
ss <- unique(d$series_as_printed)
col <- setNames(c('black','steelblue4','firebrick3','grey55'), ss)
plot(NA, xlim=range(freq), ylim=range(d$value_db_spl), log='x', xlab='Frequency (kHz)', ylab='Threshold / noise (dB SPL)', main='Heffner & Heffner 1985, Fig. 3')
for (s in ss) {z <- d$series_as_printed==s; points(freq[z],d$value_db_spl[z],pch=if(s=='background noise (dots)') 20 else 16,col=col[s],cex=if(s=='background noise (dots)') .5 else .8)}
legend('topright',legend=ss,col=col,pch=16,bty='n',cex=.8)
dev.off()
