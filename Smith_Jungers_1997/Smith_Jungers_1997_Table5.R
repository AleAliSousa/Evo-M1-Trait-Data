args <- grep('^--file=',commandArgs(FALSE),value=TRUE)
stopifnot(length(args)==1L)
folder <- dirname(normalizePath(sub('^--file=','',args[1])))
root <- dirname(folder)
item <- 'Smith_Jungers_1997_Table5'
grid <- read.csv(file.path(folder,paste0(item,'_snapshot.csv')),header=FALSE,
                 stringsAsFactors=FALSE,check.names=FALSE,colClasses='character',
                 na.strings=character(0),fill=TRUE,blank.lines.skip=FALSE)
map <- read.csv(file.path(folder,'reference_tables',paste0(item,'_row_map.csv')),
                stringsAsFactors=FALSE,check.names=FALSE,colClasses='character',
                na.strings=character(0))
family_heading <- grepl('idae$',grid[[1]]) & apply(grid[-1],1,function(x) all(!nzchar(x)))
family_at <- rep('',nrow(grid))
family <- ''
for (i in seq_len(nrow(grid))) {
  if (family_heading[i]) family <- grid[[1]][i]
  family_at[i] <- family
}
source_cells <- grid[as.integer(map$grid_row),,drop=FALSE]
species <- source_cells[[1]]
for (i in seq_along(species)) if (!nzchar(species[i]) && i>1L) species[i] <- species[i-1L]
s <- data.frame(source_row=as.integer(map$source_row),
                source_pdf_page=as.integer(map$source_pdf_page),
                source_line_on_page=as.integer(map$source_line_on_page),
                family_as_published=family_at[as.integer(map$grid_row)],
                species_as_published=species,
                species_label_printed_this_row=source_cells[[1]],
                male_sample_size_as_printed=source_cells[[2]],
                female_sample_size_as_printed=source_cells[[3]],
                male_body_mass_kg_as_printed=source_cells[[4]],
                female_body_mass_kg_as_printed=source_cells[[5]],
                raw_source_line=map$raw_source_line,
                parser_overflow_tokens=map$parser_overflow_tokens,
                stringsAsFactors=FALSE)
stopifnot(nrow(s)==317L,length(unique(s$species_as_published))==249L,
          sum(!nzchar(s$male_body_mass_kg_as_printed) & !nzchar(s$female_body_mass_kg_as_printed))==18L)
exact_numeric <- function(x) {
  x <- gsub('·','.',x,fixed=TRUE)
  y <- suppressWarnings(as.numeric(x))
  y[!grepl('^[0-9]+(\\.[0-9]+)?$',x)] <- NA_real_
  y
}
out <- data.frame(source_row=s$source_row,
                  Species=s$species_as_published,
                  family_as_published=s$family_as_published,
                  male_n=exact_numeric(s$male_sample_size_as_printed),
                  female_n=exact_numeric(s$female_sample_size_as_printed),
                  male_body_mass_kg=exact_numeric(s$male_body_mass_kg_as_printed),
                  female_body_mass_kg=exact_numeric(s$female_body_mass_kg_as_printed),
                  male_n_as_printed=s$male_sample_size_as_printed,
                  female_n_as_printed=s$female_sample_size_as_printed,
                  male_body_mass_kg_as_printed=s$male_body_mass_kg_as_printed,
                  female_body_mass_kg_as_printed=s$female_body_mass_kg_as_printed,
                  raw_source_line=s$raw_source_line,
                  source_pdf_page=s$source_pdf_page,
                  source_line_on_page=s$source_line_on_page,
                  stringsAsFactors=FALSE)
write.csv(out,file.path(folder,paste0(item,'.csv')),row.names=FALSE,na='',fileEncoding='UTF-8')
reg <- readxl::read_excel(file.path(root,'__ReadMe.xlsx'),sheet='Sheet1')
hit <- which(!is.na(reg[['Item name']]) & reg[['Item name']]==item)
stopifnot(length(hit)==1L)
code <- reg[['Item encoded']][hit]
write.table(out,file.path(root,'__Public','comparative-data',paste0(code,'.tsv')),
            sep='\t',row.names=FALSE,na='',fileEncoding='UTF-8')
cat(item,':',nrow(out),'source-layout rows ->',code,'\n')
