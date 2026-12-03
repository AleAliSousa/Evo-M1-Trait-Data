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
args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', grep('^--file=', args, value = TRUE)[1])
dir <- dirname(normalizePath(script))
item <- 'Huttenlocher__1979_Figure5'
d <- figure_read_csv(file.path(dir, paste0(item, '.csv')), stringsAsFactors = FALSE)
x <- ifelse(d$age_column == 'Adult', 4.4,
            ifelse(d$age_column == 'Aged (74-90)', 5,
                   ifelse(grepl('NB-2', d$abscissa_segment), d$age_years,
                          2.7 + (d$age_years - 5) * .2)))
y <- d$Synapses_per_neuron.count / 1e4
png(file.path(dir, paste0(item, '_replot.png')), width = 1200, height = 700, res = 130)
par(mar = c(6, 5, 3, 2))
plot(x, y, pch = 2, xlim = c(-.1, 5.25), ylim = c(0, 11), axes = FALSE,
     xlab = '', ylab = expression('Synapses / neuron'~'('*10^4*')'),
     main = 'Huttenlocher 1979, Figure 5')
has_sd <- is.finite(d$lower_SD_endpoint.count) & is.finite(d$upper_SD_endpoint.count)
arrows(x[has_sd], d$lower_SD_endpoint.count[has_sd] / 1e4,
       x[has_sd], d$upper_SD_endpoint.count[has_sd] / 1e4,
       angle = 90, code = 3, length = 0.06)
axis(2, las = 1)
axis(1, at = c(0, .5, 1, 2, 2.7, 3.7, 4.4, 5),
     labels = c('NB', '0.5', '1', '2', '5', '10', 'Adult', 'Aged'))
mtext('Age (years; broken source abscissa)', side = 1, line = 3)
# Breaks mark changes in age scale on the baseline alone.
break_x <- c(2.35, 4.05)
bottom <- par("usr")[3]
h <- diff(par("usr")[3:4]) * 0.015
segments(break_x - .025, bottom - h, break_x + .025, bottom + h, xpd = NA)

dev.off()
