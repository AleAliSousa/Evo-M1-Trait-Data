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
## Replot the extracted forest-plot table; CI type is only specified as "CI" in source.
me <- "Titova_etal_2013_Figure2_replot.R"
a <- grep("^--file=", commandArgs(FALSE), value=TRUE)
if (!length(a) || basename(sub("^--file=", "", a[1])) != me) stop("Run with Rscript")
folder <- dirname(normalizePath(sub("^--file=", "", a[1])))
base <- sub("_replot\\.R$", "", me)
d <- figure_read_csv(file.path(folder, paste0(base, ".csv")), check.names=FALSE)
stopifnot(nrow(d)==9L)
y <- rev(seq_len(nrow(d)))
png(file.path(folder, paste0(base,"_replot.png")), width=1100, height=700)
par(mar=c(5,18,3,2))
plot(NA, xlim=c(-3,2), ylim=c(0.5,9.5), xlab="Cohen's D (anorexia nervosa vs controls)", ylab="", yaxt="n", main="Global white matter")
study <- d$series_role == "study"
pooled <- d$series_role == "pooled"
stopifnot(sum(pooled) == 1L)
abline(v=0, col="lightsteelblue")
segments(d$CohenD[pooled], min(y), d$CohenD[pooled], max(y)+.4, col="orangered3", lwd=2)
segments(d$CI_lower[study], y[study], d$CI_upper[study], y[study], col="navy", lwd=1.4)
points(d$CohenD[study], y[study], pch=22, bg="steelblue3", col="steelblue4",
       cex=1.75*sqrt(d$Study_weight_pct[study]/max(d$Study_weight_pct[study])))
m <- d$CohenD[pooled]
polygon(c(d$CI_lower[pooled], m, d$CI_upper[pooled], m), y[pooled]+c(0,.20,0,-.20),
        border="orangered3", col="white", lwd=2)
axis(2, at=y, labels=d$source_study, las=2, tick=FALSE)
dev.off()
