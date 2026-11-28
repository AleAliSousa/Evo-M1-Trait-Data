a <- grep('^--file=',commandArgs(FALSE),value=TRUE)
if (!length(a)) stop('Run with Rscript')
folder <- dirname(normalizePath(sub('^--file=','',a[1])))
item_name <- tools::file_path_sans_ext(basename(sub('^--file=','',a[1])))
root <- dirname(folder)
grid <- utils::read.csv(file.path(folder,paste0(item_name,'_snapshot.csv')),
                        header=FALSE,fill=TRUE,check.names=FALSE,
                        colClasses='character',na.strings=NULL,fileEncoding='UTF-8')
stopifnot(nrow(grid)==16L,ncol(grid)==5L,startsWith(grid[[1]][1],'TABLE 4.'))
s <- grid[3:16,,drop=FALSE]
names(s) <- c('Lamina','A','B','C','D')
pair <- function(x,part) vapply(strsplit(x,' ± ',fixed=TRUE),`[`,character(1),part)
for (code in c('A','B','C','D')) {
  s[[paste0(code,'_mean')]] <- pair(s[[code]],1L)
  s[[paste0(code,'_SD')]] <- pair(s[[code]],2L)
}
num <- function(x) as.numeric(gsub(',','',x,fixed=TRUE))
final.dataframe <- data.frame(source_order=seq_len(nrow(s)),lamina=s$Lamina,source_species='Macaca fascicularis; Macaca mulatta',Species=NA_character_,neurons_per_mm3=num(s$A_mean)*1e3,neurons_per_mm3_SD=num(s$A_SD)*1e3,neurons_under_1mm2=num(s$B_mean)*1e3,neurons_under_1mm2_SD=num(s$B_SD)*1e3,neurons_under_25x25um=num(s$C_mean),neurons_under_25x25um_SD=num(s$C_SD),area17_hemisphere_neurons=num(s$D_mean)*1e6,area17_hemisphere_neurons_SD=num(s$D_SD)*1e6,stringsAsFactors=FALSE)
stopifnot(nrow(final.dataframe)==14L,sum(final.dataframe$area17_hemisphere_neurons[1:13])==final.dataframe$area17_hemisphere_neurons[14],abs(sum(final.dataframe$neurons_under_1mm2[1:13])-final.dataframe$neurons_under_1mm2[14])<=100)
utils::write.csv(final.dataframe,file.path(folder,paste0(item_name,'.csv')),row.names=FALSE,na='',fileEncoding='UTF-8')
reg <- readxl::read_excel(file.path(root,'__ReadMe.xlsx'),sheet='Sheet1')
hit <- which(reg[['Item name']]==item_name)
if(length(hit)!=1L) stop('Expected one registry row')
encoded <- as.character(reg[['Item encoded']][hit])
utils::write.table(final.dataframe,file.path(root,'__Public','comparative-data',paste0(encoded,'.tsv')),sep='	',row.names=FALSE,na='',fileEncoding='UTF-8')
cat(item_name,': ',nrow(final.dataframe),' rows
',sep='')
