# Run from any directory; inputs are read from the public paper folder.
args <- grep('^--file=', commandArgs(FALSE), value=TRUE)
if (length(args)!=1L) stop('Run with Rscript <this-file>.')
check_dir <- dirname(normalizePath(sub('^--file=', '', args[1]), mustWork=TRUE))
public_root <- normalizePath(file.path(check_dir, '..', '..'), mustWork=TRUE)
pub <- function(rel) file.path(public_root, rel)

# Cross-item source consistency check. It never changes the source snapshots or item outputs.
a <- read.csv(pub('Schenker__2007/Schenker__2007_Table3_1a_snapshot.csv'),
              check.names=FALSE,colClasses='character',na.strings=NULL)
b <- read.csv(pub('Schenker__2007/Schenker__2007_Table3_1b_snapshot.csv'),
              check.names=FALSE,colClasses='character',na.strings=NULL)
n <- read.csv(pub('Schenker__2007/Schenker__2007_Table3_2_snapshot.csv'),
              check.names=FALSE,colClasses='character',na.strings=NULL)
stopifnot(identical(a[['Specimen ID']],b[['Specimen ID']]),
          identical(a[['Specimen ID']],n[['Specimen ID']]))
num <- function(z) suppressWarnings(as.numeric(z))
parts <- list()
for(i in seq_len(nrow(a))) for(side in c('L','R')) for(area in c('44','45')) {
  raw <- num(a[[paste('Area',area,side,'(mm3)')]][i])
  corrected <- num(b[[paste('Area',area,side,'(mm3)')]][i])
  if(is.na(raw)||is.na(corrected))next
  cf <- num(sub('[ab]$','',b$CF[i]))
  ud <- num(n[[paste('Area',area,'Uncorrected Density',side,'(1000s/mm3)')]][i])
  cd <- num(n[[paste('Area',area,'Corrected Density',side,'(1000s/mm3)')]][i])
  count <- num(n[[paste('Area',area,'Count',side,'(x10^6)')]][i])
  implied <- corrected/raw
  parts[[length(parts)+1L]] <- data.frame(
    specimen=a[['Specimen ID']][i],hemisphere=side,area=paste0('BA',area),
    uncorrected_volume_mm3=raw,corrected_volume_mm3_as_printed=corrected,
    specimen_CF_as_printed=b$CF[i],specimen_CF_numeric=cf,
    implied_CF_from_BA_volumes=implied,
    BA_volume_CF_matches_specimen_CF=abs(implied-cf)<=0.015,
    implied_CF_from_density=if(!is.na(ud)&&!is.na(cd))ud/cd else NA_real_,
    count_millions_as_printed=count,
    count_from_uncorrected_density_and_volume_millions=if(!is.na(ud))ud*raw/1000 else NA_real_)
}
out <- do.call(rbind,parts)
stopifnot(nrow(out)==54L)
write.csv(out,file.path(check_dir, 'Schenker__2007_Table3_1b_internal_check.csv'),
          row.names=FALSE,na='')
cat('BA corrected-volume CF mismatches: ',sum(!out$BA_volume_CF_matches_specimen_CF),
    '/',nrow(out),'\n',sep='')
