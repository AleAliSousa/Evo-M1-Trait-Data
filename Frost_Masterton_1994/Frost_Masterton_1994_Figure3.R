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
args <- grep('^--file=',commandArgs(FALSE),value=TRUE)
stopifnot(length(args)==1L)
folder <- dirname(normalizePath(sub('^--file=','',args[1])))
root <- dirname(folder)
item <- 'Frost_Masterton_1994_Figure3'
s <- figure_read_csv(file.path(folder,paste0(item,'_snapshot.csv')),stringsAsFactors=FALSE)
stopifnot(nrow(s)==18L,identical(s$source_order,1:18),identical(unique(s$series_code),c('d','e')))
value <- round((s$source_pixel_y_zero-s$source_pixel_y)/(s$source_pixel_y_zero-s$source_pixel_y_90)*90,1)
out <- data.frame(source_order=s$source_order,Species=s$species_as_published,
                  series_code=s$series_code,frequency_kHz=s$frequency_kHz,
                  detection_threshold_dB_SPL=value,note='approximate figure digitization',
                  source_page=s$source_page,stringsAsFactors=FALSE)
write.csv(out,file.path(folder,paste0(item,'.csv')),row.names=FALSE,na='',fileEncoding='UTF-8')
reg <- readxl::read_excel(file.path(root,'__ReadMe.xlsx'),sheet='Sheet1')
hit <- which(!is.na(reg[['Item name']]) & reg[['Item name']]==item)
stopifnot(length(hit)==1L)
code <- reg[['Item encoded']][hit]
write.table(out,file.path(root,'__Public','comparative-data',paste0(code,'.tsv')),
            sep='\t',row.names=FALSE,na='',fileEncoding='UTF-8')
cat(item,':',nrow(out),'points ->',code,'\n')

# Save the common layout after the source-specific calculations.
format_figure_outputs("Frost_Masterton_1994_Figure3")
