# Common figure-matrix fields; retain legacy calculation names internally.
local({
  a <- grep('^--file=',commandArgs(FALSE),value=TRUE)
  p <- if (length(a)) sub('^--file=','',a[1]) else NULL
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { p <- fr$ofile; break }
  if (is.null(p)) stop('Run this saved figure script with Rscript or source().')
  d <- dirname(normalizePath(p))
  while (!file.exists(file.path(d,'_helpers','figure_matrix_format.R')) && dirname(d)!=d) d <- dirname(d)
  source(file.path(d,'_helpers','figure_matrix_format.R'),local=.GlobalEnv)
})
# Stacked minutes of a standardized 12-hour day in printed site order.
args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', args[grep('^--file=', args)][1])
folder <- dirname(normalizePath(script))
item <- 'MorroghBernard_etal_2008_Figure8.1'
d <- figure_read_csv(file.path(folder, paste0(item, '.csv')), check.names = FALSE)
sites <- unique(d$Site)
cats <- c('Feed', 'Rest', 'Travel', 'Other')
m <- matrix(0, nrow = length(cats), ncol = length(sites),
            dimnames = list(cats, sites))
for (i in seq_len(nrow(d))) m[d$Category[i], d$Site[i]] <- d$Digitized_value[i]
png(file.path(folder, paste0(item, '_replot.png')), width = 1300, height = 850, res = 150)
par(mar = c(9, 5, 2, 6))
barplot(m, space=c(rep(.55, 5), 1.4, rep(.55, 3)), ylim = c(0, 720), col = c('black', 'gray45', 'white', 'gray80'),
        border = 'black', las = 2, ylab = 'Minutes of 12-hour day')
legend('topright', inset=c(-.16,0), xpd=NA, legend = cats, fill = c('black', 'gray45', 'white', 'gray80'),
       bty = 'n', cex = 0.8)
dev.off()
