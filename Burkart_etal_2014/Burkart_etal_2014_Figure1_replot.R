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
# Replot the 15 extracted species means without refitting the source regressions.
args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', args[grep('^--file=', args)][1])
folder <- dirname(normalizePath(script))
item <- 'Burkart_etal_2014_Figure1'
d <- figure_read_csv(file.path(folder, paste0(item, '.csv')), check.names = FALSE)
png(file.path(folder, paste0(item, '_replot.png')), width = 1150, height = 850, res = 150)
par(bty = "l", xaxs = "i", yaxs = "i", las = 1, mar = c(5, 5, 2, 1))
plot(d$allocare_score_plotted_estimate, d$prosociality_estimate_percent,
     xlim = c(0, 4), ylim = c(0, 100), pch = 19, col = 'darkorange3',
     xlab = 'Extent of allomaternal care', ylab = 'Proactive prosociality (%)')
# Approximate published line read from the page; see pixel anchors beside the item.
source(file.path(folder, "..", "_helpers", "figure_reference_lines.R"))
draw_figure_reference_lines(file.path(folder, "reference_tables",
                                      "Burkart_etal_2014_Figure1_reference_lines.csv"), lty=c(1, 3))
points(d$allocare_score_plotted_estimate, d$prosociality_estimate_percent, pch = 19, col = 'darkorange3')
x <- d$allocare_score_plotted_estimate
y <- d$prosociality_estimate_percent
# These are label positions (not observations), keyed to the caption species.
layout <- data.frame(
  species = c("Lemur catta", "Varecia variegata", "Ateles geoffroyi", "Pithecia pithecia",
              "Saimiri sciureus", "Callithrix jacchus", "Saguinus oedipus",
              "Leontopithecus chrysomelas", "Cebus apella", "Macaca fuscata",
              "Macaca silenus", "Hylobates syndactylus", "Hylobates lar",
              "Pan troglodytes", "Homo sapiens"),
  x = c(.32,1.56,1.22,1.86,1.92,3.29,3.01,3.27,1.92,.34,.31,2.33,1.17,.47,3.65),
  y = c(14,1.9,9,61,25,53,89,97,5.4,8,2.7,72,14.8,21,92))
layout <- layout[match(d$species_as_published, layout$species), ]
stopifnot(!anyNA(layout))
segments(x, y, layout$x, layout$y, col="grey68", lwd=.7)
text(layout$x, layout$y, layout$species, font=3, cex=.65)
legend("topleft", c("Excluding humans", "Including humans"), lty=c(1,3), bty="n", cex=.74)
dev.off()
