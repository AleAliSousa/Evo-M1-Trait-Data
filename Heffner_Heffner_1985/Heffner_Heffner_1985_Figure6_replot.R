args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', grep('^--file=', args, value = TRUE)[1])
dir <- dirname(normalizePath(script))
d <- read.csv(file.path(dir, 'Heffner_Heffner_1985_Figure6.csv'), stringsAsFactors = FALSE)
png(file.path(dir, 'Heffner_Heffner_1985_Figure6_replot.png'), width = 1300, height = 820, res = 125)
hi <- d[d$measure=='audible_freq_high_60dB_khz',]
lo <- d[d$measure=='audible_freq_low_60dB_khz',]
j <- match(hi$label_as_printed,lo$label_as_printed)
plot(hi$value_khz,lo$value_khz[j],log='xy',xlab='High-frequency limit (kHz)',ylab='Low-frequency limit (kHz)',pch=NA,main='Heffner & Heffner 1985, Fig. 6')
text(hi$value_khz,lo$value_khz[j],labels=hi$label_as_printed,cex=.65)
dev.off()
