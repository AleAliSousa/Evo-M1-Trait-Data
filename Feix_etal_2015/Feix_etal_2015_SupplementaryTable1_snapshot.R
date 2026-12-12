## Capture the published Supplementary Table 1 only; no analysis output here.
## step 42: publisher sources are read through ONE helper (_helpers/source_files.R); see _REPO_BOUNDARY.md
if (!exists("evom1_source_file", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  d <- if (length(a)) dirname(normalizePath(sub("^--file=", "", a[1]), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "source_files.R"))) d <- dirname(d)
  h <- file.path(d, "_helpers", "source_files.R")
  if (file.exists(h)) source(h, local = FALSE) else {   # a lone folder without the repository: the file must sit beside the script
    nm <- function(paper, name) stop("PRIVATE SOURCE NOT MOUNTED: ", paper, "/", name, call. = FALSE)
    assign("evom1_source_file", function(paper, name, ..., must_exist = TRUE) {
      p <- file.path(getwd(), name, ...); if (file.exists(p) || !must_exist) p else nm(paper, name) }, envir = globalenv())
    assign("evom1_source_dir", function(paper, ..., must_exist = TRUE) nm(paper, file.path(...)), envir = globalenv())
    assign("evom1_source_list", function(paper, ..., pattern = NULL, full.names = FALSE, ignore.case = FALSE)
      list.files(getwd(), pattern = pattern, full.names = full.names, ignore.case = ignore.case), envir = globalenv())
  }
})
.sp <- local({
  a <- grep('^--file=',commandArgs(FALSE),value=TRUE)
  if(length(a))return(normalizePath(sub('^--file=','',a[1])))
  for(i in rev(seq_len(sys.nframe()))){p <- sys.frame(i)$ofile;if(!is.null(p))return(normalizePath(p))}
  stop('Run with Rscript or source().')
})
folder <- dirname(.sp)
item_name <- sub('_snapshot$','',tools::file_path_sans_ext(basename(.sp)))
pdf <- evom1_source_file("Feix_etal_2015", "Feix-2015-Estimating-thumb-index-precision-grip.pdf")
tmp <- tempfile(fileext='.txt');on.exit(unlink(tmp),add=TRUE)
status <- system2('pdftotext',c('-f','17','-l','17','-layout',shQuote(pdf),shQuote(tmp)))
stopifnot(status==0L)
lines <- readLines(tmp,warn=FALSE,encoding='UTF-8')
start <- which(grepl('Supplementary Table 1. Position of the peak workspace',lines,fixed=TRUE))[1]
stopifnot(!is.na(start))
pat <- '[[:space:]]+([0-9]+)[[:space:]]+([0-9]+(\\.[0-9]+)?)[[:space:]]+([0-9]+(\\.[0-9]+)?)[[:space:]]+([0-9]+(\\.[0-9]+)?)[[:space:]]*$'
rows <- lapply(lines[(start+1):length(lines)],function(line){
  m <- regexpr(pat,line,perl=TRUE)
  if(m[1]<0L)return(NULL)
  numbers <- strsplit(trimws(regmatches(line,m)),'[[:space:]]+',perl=TRUE)[[1]]
  label <- trimws(substr(line,1,m[1]-1L))
  label <- sub('^Platyrrhini[[:space:]]+','',label)
  c(label,numbers)
})
rows <- rows[!vapply(rows,is.null,logical(1))]
stopifnot(length(rows)==45L,all(lengths(rows)==5L))
out <- as.data.frame(do.call(rbind,rows),stringsAsFactors=FALSE)
names(out) <- c('Species','N','peak workspace','relative object size (R)','real object size R (mm)')
## One species label wraps onto the preceding line in the PDF's text layer.
stopifnot(out$Species[13]=='')
out$Species[13] <- 'Au. afarensis comp (Human)'
group <- rep('',45L)
group[1:6] <- 'Hominoidea';group[7:13] <- 'Fossils';group[14:17] <- 'Cercopithecidae'
group[18:20] <- 'Platyrrhini';group[21:22] <- 'Tarsiidae'
group[23:37] <- 'Lemuriformes';group[38:45] <- 'Lorisiformes'
previous <- group[1]
for (i in 2:length(group)) {
  if (identical(group[i], previous)) group[i] <- ''
  else previous <- group[i]
}
out <- data.frame(Group=group,out,check.names=FALSE,stringsAsFactors=FALSE)
utils::write.table(out,file.path(folder,paste0(item_name,'_snapshot.csv')),
                   sep=',',quote=TRUE,row.names=FALSE,col.names=TRUE,na='',fileEncoding='UTF-8')
cat('Captured',nrow(out),'published model rows\n')
