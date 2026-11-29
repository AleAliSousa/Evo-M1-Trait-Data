args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', grep('^--file=', args, value = TRUE)[1])
dir <- dirname(normalizePath(script))
d <- read.csv(file.path(dir, 'Heffner_etal_2003_Figure5.csv'), stringsAsFactors = FALSE)
png(file.path(dir, 'Heffner_etal_2003_Figure5_replot.png'), width = 1300, height = 820, res = 125)
symbol <- ifelse(d$marker_type=='open circle',1,
                 ifelse(d$marker_type=='open triangle',2,16))
plot(d$functional_interaural_distance_us,d$highest_audible_frequency_60dB_kHz,
     log='xy',pch=symbol,xlab='Functional interaural distance (microseconds)',
     ylab='Highest audible frequency at 60 dB SPL (kHz)',main='Heffner et al. 2003, Fig. 5')
dev.off()
