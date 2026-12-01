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
item <- 'Norlén_etal_2019_Figure1'
s <- figure_read_csv(file.path(folder,paste0(item,'_snapshot.csv')),stringsAsFactors=FALSE)
stopifnot(nrow(s)==91L, identical(unique(s$panel),c('Sucrose','Fructose','Glucose','Maltose','Lactose')),
          all(s$series_symbol %in% c('circle','square','triangle')))
out <- data.frame(source_order=seq_len(nrow(s)),Species='Pan troglodytes verus',
                  sugar=s$panel,series_symbol=s$series_symbol,
                  point_order=s$point_order,
                  concentration_mM=round(10^(1+2*(s$source_pixel_x-s$x_at_10mM)/(s$x_at_1000mM-s$x_at_10mM)),1),
                  preference_percent=round(40+60*(s$y_at_40percent-s$source_pixel_y)/(s$y_at_40percent-s$y_at_100percent),1),
                  source_pdf_page=s$source_pdf_page,
                  measurement_note='approximate plotted-point digitization; animal identity not printed',
                  stringsAsFactors=FALSE)
write.csv(out,file.path(folder,paste0(item,'.csv')),row.names=FALSE,na='',fileEncoding='UTF-8')
reg <- readxl::read_excel(file.path(root,'__ReadMe.xlsx'),sheet='Sheet1')
hit <- which(!is.na(reg[['Item name']]) & reg[['Item name']]==item)
stopifnot(length(hit)==1L)
code <- reg[['Item encoded']][hit]
write.table(out,file.path(root,'__Public','comparative-data',paste0(code,'.tsv')),
            sep='\t',row.names=FALSE,na='',fileEncoding='UTF-8')
cat(item,':',nrow(out),'plotted points ->',code,'\n')

# Save the common layout after the source-specific calculations.
format_figure_outputs("Norlén_etal_2019_Figure1")
