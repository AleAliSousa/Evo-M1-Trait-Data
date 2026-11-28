args <- grep('^--file=', commandArgs(FALSE), value=TRUE)
stopifnot(length(args) == 1L)
folder <- dirname(normalizePath(sub('^--file=', '', args[1])))
root <- dirname(folder)
item <- 'Terborgh__1983_Chapter7Tables'

read_grid <- function(number) {
  x <- read.csv(file.path(folder, paste0('Terborgh__1983_Table', number, '_snapshot.csv')),
                check.names=FALSE, colClasses='character', na.strings=NULL)
  x[is.na(x)] <- ''
  x
}
g71 <- read_grid('7.1'); g72 <- read_grid('7.2'); g73 <- read_grid('7.3')
g74 <- read_grid('7.4'); g75 <- read_grid('7.5')
stopifnot(nrow(g71)==14L, nrow(g72)==22L, nrow(g73)==23L,
          nrow(g74)==9L, nrow(g75)==26L)

records <- list()
add <- function(table, page, species, sample, measure, unit, printed, note,
                reference='Terborgh 1983', role='primary_study_summary') {
  records[[length(records)+1L]] <<- data.frame(
    source_order=length(records)+1L, table_number=table, source_print_page=page,
    Species=species, sample_as_printed=sample, measure_as_printed=measure,
    unit_as_printed=unit, value_as_printed=printed,
    source_role=role, source_note=note,
    source_reference=reference, stringsAsFactors=FALSE)
}

m71 <- c('mean_troop_size','population_density','biomass','home_range_size',
         'home_range_per_individual','area_per_individual','overlap_index')
u71 <- c('individuals','individuals/km2','kg/ha','ha','ha/individual',
         'ha/individual','ratio')
for (i in 3:7) for (j in seq_along(m71)) {
  census <- j==2L
  derived_census <- j %in% c(6L,7L)
  note <- if(census) 'Density from Janson 1975 strip census; parenthesized Saguinus estimates use the 1974 census (Table 7.1 footnotes a, f).' else
    if(derived_census) 'Derived from density or area per individual; Table 7.1 footnotes d, e. Underlying density from Janson 1975.' else
    'Inequalities and printed precision retained.'
  add('7.1',131L,g71[i,1],'study summary',m71[j],u71[j],g71[i,j+1],
      note, if(census || derived_census) 'Janson 1975; Terborgh 1983 Table 7.1' else 'Terborgh 1983',
      if(census) 'secondary_census' else if(derived_census) 'derived_from_secondary_census' else 'primary_study_summary')
}

for (i in 3:20) {
  species <- g72[i,1]
  sample <- sub(' \\[b\\]$', '', g72[i,2])
  note <- if(sample=='Mean') 'Published mean across samples; do not pool with months' else 'Complete tracked days'
  if(nzchar(g72[i,3])) add('7.2',137L,species,sample,'complete_days','days',g72[i,3],note)
  add('7.2',137L,species,sample,'daily_travel_mean','m/day',g72[i,4],note)
  add('7.2',137L,species,sample,'daily_travel_sd','m/day',g72[i,5],note)
}

for (i in 3:19) {
  sample <- sub(' \\[.*$', '', g73[i,2])
  paired <- g73[i,3] %in% c('30,21','30,24')
  note <- if(paired) 'Paired territory areas for August 1975 and April–July 1977, respectively (footnote d)' else
    'Area within envelope of extreme points'
  add('7.3',142L,g73[i,1],sample,'space_used','ha',g73[i,3],note)
}

m74 <- c('area_covered','fruit_trees_used','feeding_time_per_day','mean_crown_diameter')
u74 <- c('ha','trees','min/day','m')
for (j in seq_along(m74)) {
  i <- j+3L
  for (k in 2:5) {
    species <- if(k %% 2L == 0L) 'Cebus apella' else 'Cebus albifrons'
    sample <- if(k<=3L) 'maximum fruit abundance (November–January)' else 'minimum fruit abundance (June)'
    add('7.4',146L,species,sample,m74[j],u74[j],g74[i,k],
        'Parenthesized value is the source ratio to the corresponding maximum-abundance period; fruit trees exclude palms.')
  }
}

m75 <- c('adult_body_weight','home_range_area','mean_group_size','population_density',
         'biomass','diet_leaves_flowers','diet_fruits_seeds','diet_prey')
u75 <- c('kg','ha','individuals','individuals/km2','kg/km2','% time','% time','% time')
for (i in 5:8) for (j in seq_along(m75))
  add('7.5',151L,g75[i,1],'study summary',m75[j],u75[j],g75[i,j+1],
      if(j==4L) 'Printed Ref. is “This study”; density repeats or aggregates the Janson 1975 census cited in Table 7.1.' else
        'New World study row; group, density and range repeat Table 7.1; diet is proportion of time, not weight/volume.',
      if(j==4L) 'This study [printed]; Janson 1975 census' else 'This study',
      if(j==4L) 'secondary_census_reused' else 'primary_study_summary')

out <- do.call(rbind, records)
stopifnot(nrow(out)==150L,
          identical(as.integer(table(out$table_number)),c(35L,50L,17L,16L,32L)))
plain_number <- function(x) {
  x <- sub(' \\[[a-z]\\]$', '', x)
  grouped <- grepl('^[0-9]{1,3}(,[0-9]{3})+(\\.[0-9]+)?$',x)
  plain <- grepl('^[0-9]+(\\.[0-9]+)?$',x)
  z <- x; z[grouped] <- gsub(',','',z[grouped],fixed=TRUE)
  result <- rep(NA_real_,length(x))
  result[grouped | plain] <- as.numeric(z[grouped | plain])
  result
}
out$value_numeric <- plain_number(out$value_as_printed)
out$value_numeric_second <- NA_real_
out$value_second_context <- ''
paired <- out$table_number=='7.3' & out$value_as_printed %in% c('30,21','30,24')
out$value_numeric[paired] <- 30
out$value_numeric_second[paired] <- as.numeric(sub('^30,','',out$value_as_printed[paired]))
out$value_second_context[paired] <- 'April–July 1977; first value August 1975'
write.csv(out, file.path(folder, paste0(item, '.csv')),
          row.names=FALSE, na='', fileEncoding='UTF-8')
reg <- readxl::read_excel(file.path(root, '__ReadMe.xlsx'), sheet='Sheet1')
hit <- which(!is.na(reg[['Item name']]) & reg[['Item name']] == item)
stopifnot(length(hit) == 1L)
code <- reg[['Item encoded']][hit]
write.table(out, file.path(root, '__Public', 'comparative-data', paste0(code, '.tsv')),
            sep='\t', row.names=FALSE, na='', fileEncoding='UTF-8')
cat(item, ':', nrow(out), 'source measurements ->', code, '\n')
