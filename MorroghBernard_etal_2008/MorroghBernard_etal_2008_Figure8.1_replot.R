# Stacked minutes of a standardized 12-hour day in printed site order.
args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', args[grep('^--file=', args)][1])
folder <- dirname(normalizePath(script))
item <- 'MorroghBernard_etal_2008_Figure8.1'
d <- read.csv(file.path(folder, paste0(item, '.csv')), check.names = FALSE)
sites <- unique(d$Site)
cats <- c('Feed', 'Rest', 'Travel', 'Other')
m <- matrix(0, nrow = length(cats), ncol = length(sites),
            dimnames = list(cats, sites))
for (i in seq_len(nrow(d))) m[d$Category[i], d$Site[i]] <- d$Digitized_value[i]
png(file.path(folder, paste0(item, '_replot.png')), width = 1300, height = 850, res = 150)
par(mar = c(9, 5, 2, 1))
barplot(m, ylim = c(0, 720), col = c('black', 'gray45', 'white', 'gray80'),
        border = 'black', las = 2, ylab = 'Minutes of 12-hour day')
legend('topright', legend = cats, fill = c('black', 'gray45', 'white', 'gray80'),
       bty = 'n', cex = 0.8)
dev.off()
