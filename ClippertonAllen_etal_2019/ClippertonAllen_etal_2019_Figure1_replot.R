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
## Replot the extracted source bars with their panel-specific axis scales and SEM.
me <- "ClippertonAllen_etal_2019_Figure1_replot.R"
a <- grep("^--file=", commandArgs(FALSE), value=TRUE)
if (!length(a) || basename(sub("^--file=", "", a[1])) != me) stop("Run with Rscript")
folder <- dirname(normalizePath(sub("^--file=", "", a[1])))
base <- sub("_replot\\.R$", "", me)
d <- figure_read_csv(file.path(folder, paste0(base,".csv")), check.names=FALSE)
key <- paste(d$source_panel,d$age,d$Structure_as_published,sep="|")
groups <- unique(key)
png(file.path(folder,paste0(base,"_replot.png")),width=1800,height=560)
par(xaxs="i", yaxs="i", las=1, mfrow=c(1,length(groups)),mar=c(5,4,4,1))
for (g in groups) {
 z <- d[key==g,]
 stopifnot(nrow(z)==2L)
 ymin <- z$Axis_min.mm3[1]; ymax <- z$Axis_max.mm3[1]
 plot(NA,xlim=c(0.5,2.5),ylim=c(ymin,ymax),xlab="",ylab="Volume (mm³)",xaxt="n",main=paste(z$source_panel[1],z$age[1],z$Structure_as_published[1]))
 axis(1,at=1:2,labels=z$genotype,las=2)
 rect(1:2-0.3,ymin,1:2+0.3,z$Volume.mm3,col=c("white","black"),border="black")
 upper <- z$Volume.mm3 + z$SEM_approx.mm3
 segments(1:2, z$Volume.mm3, 1:2, upper)
 segments(1:2-0.08, upper, 1:2+0.08, upper)
}
dev.off()
