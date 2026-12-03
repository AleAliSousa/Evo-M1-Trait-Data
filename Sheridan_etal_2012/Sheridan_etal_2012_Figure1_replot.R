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
## Directly replot the extracted Fig. 1 item; no extraction is rerun here.
a <- grep("^--file=", commandArgs(FALSE), value=TRUE)
sp <- normalizePath(sub("^--file=", "", a[1]))
folder <- dirname(sp)
item <- sub("_replot\\.R$", "", basename(sp))
d <- figure_read_csv(file.path(folder,paste0(item,".csv")),stringsAsFactors=FALSE)
stopifnot(identical(d$group_as_printed,c("CAU","FCG","NIG")))
png(file.path(folder,paste0(item,"_replot.png")),width=900,height=700,res=120)
par(mar=c(5,6,3,1))
plot(1:3,d$volume_cc,type="n",xlim=c(0.45,3.55),ylim=c(400,606),
     xaxs="i", yaxs="i", xaxt="n",yaxt="n",xlab="",ylab="Average total cortical grey matter volume (cc)",
     main="Total Cortical Grey Matter",las=1)
rect(par("usr")[1], par("usr")[3], par("usr")[2], par("usr")[4], col="grey94", border=NA)
box()
axis(1,at=1:3,labels=d$group_as_printed)
axis(2,at=c(400,450,500,550,600),las=1)
rect((1:3)-0.35,400,(1:3)+0.35,d$volume_cc,col="#292929",border="#292929")
arrows(1:3,d$lower_SEM_cap_cc,1:3,d$upper_SEM_cap_cc,
       angle=90,code=3,length=0.08,lwd=2)
# Group contrasts printed above the bars in Figure 1.
for (j in 1:2) {
  h <- c(592, 580)[j]
  lines(c(j,j,3,3), c(h-6,h,h,h-6))
  text((j+3)/2, h, c("*", "*")[j], pos=3, offset=.1)
}
dev.off()
