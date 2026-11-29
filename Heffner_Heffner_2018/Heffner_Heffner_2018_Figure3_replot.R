# Secondary source scatter, using the piecewise calibrated extracted values.
args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', args[grep('^--file=', args)][1])
folder <- dirname(normalizePath(script))
item <- 'Heffner_Heffner_2018_Figure3'
d <- read.csv(file.path(folder, paste0(item, '.csv')), check.names = FALSE)
png(file.path(folder, paste0(item, '_replot.png')), width = 1050, height = 750, res = 150)
par(mar = c(5, 5, 2, 1))
plot(d$width_field_best_vision_deg, d$sound_localization_threshold_deg,
     log = 'xy', xlim = c(0.6, 220), ylim = c(0.8, 40), pch = 1,
     xlab = 'Width of field of best vision (degrees)',
     ylab = 'Sound-localization threshold (degrees)')
text(d$width_field_best_vision_deg, d$sound_localization_threshold_deg,
     labels = d$label_as_printed, pos = 3, cex = 0.55)
dev.off()
