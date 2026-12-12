# Read-only comparison with the related Benavides-Piccione 2006 author supplement.
# Original Figure3A values/endpoints and uncertainty labels are never rewritten.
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
a <- grep('^--file=', commandArgs(FALSE), value=TRUE)
stopifnot(length(a)==1L)
folder <- dirname(normalizePath(sub('^--file=', '', a)))
ref <- file.path(folder,'reference_tables')
item <- 'BallesterosYáñez_etal_2006_Figure3A'
suppressPackageStartupMessages(library(readxl))
prefix <- 'BenavidesPiccione_etal_2006_'
member <- 'bhj041supptab1.xls'
archive <- evom1_source_file('BallesterosYáñez_etal_2006', 'reference_tables', paste0(prefix, 'Supplementary_Data.zip'))
workbook <- utils::unzip(archive, files=member, exdir=tempdir())
manifest <- jsonlite::fromJSON(file.path(ref, paste0(prefix, 'supplement_source.json')))
manifest_entry <- endsWith(names(manifest$source_files), paste0('/', prefix, member))
stopifnot(sum(manifest_entry)==1L)
expected <- manifest$source_files[manifest_entry][[1L]]$sha256
stopifnot(identical(digest::digest(workbook, algo='sha256', file=TRUE), expected))
raw <- suppressMessages(read_excel(workbook,
                                   sheet='Hoja1', col_types='list', .name_repair='unique'))
# Readxl list cells preserve numeric/text source cell types, including the repeated header.
cell_value <- function(x) if (length(x)==0L) NA else x[[1L]]
ids <- vapply(raw[[1]], function(x) as.character(cell_value(x)), character(1))
keep <- which(ids %in% as.character(1:90))
stopifnot(length(keep)==90L, !anyDuplicated(ids[keep]))
meta <- jsonlite::fromJSON(file.path(ref,'BenavidesPiccione_etal_2006_NeuroMorpho_90_metadata.json'))
m <- meta$`_embedded`$neuronResources
stopifnot(nrow(m)==90L, all(vapply(m$reference_doi,function(x) identical(x,'10.1093/cercor/bhj041'),logical(1))))
area <- vapply(m$brain_region,function(x) {
  if ('secondary motor' %in% x) 'M2' else if ('secondary somatosensory' %in% x) 'S2' else if ('lateral visual' %in% x) 'V2L/TeA' else stop('Unresolved source region')
},character(1))
region <- area[match(ids[keep],m$neuron_name)]
stopifnot(!anyNA(region), all(table(region)==30L))
# Source key calls the S2 block "temporal"; retain that label, with external mapping explicit.
source_label <- c(M2='frontal',S2='temporal','V2L/TeA'='visual')
fig <- read.csv(file.path(folder,paste0(item,'.csv')),check.names=FALSE)
fig <- fig[fig$analysis_dimension=='3-D',]
cols <- grep('^Intersections ',names(raw))
stopifnot(length(cols)==6L)
checks <- list()
for (ar in c('M2','S2','V2L/TeA')) for (col in cols) {
  radius <- as.numeric(sub('^Intersections ([0-9]+).*','\\1',names(raw)[col]))
  ii <- keep[region==ar]
  v <- vapply(raw[[col]][ii],function(x) as.numeric(cell_value(x)),numeric(1))
  stopifnot(length(v)==30L,all(is.finite(v)),all(v>=0),all(v==round(v)))
  f <- fig[fig$area_as_published==ar & fig$distance_from_soma_um==radius,]
  stopifnot(nrow(f)==1L)
  si <- which(ids==source_label[ar]);stopifnot(length(si)==1L)
  author_mean <- as.numeric(cell_value(raw[[col]][[si]]))
  stopifnot(abs(mean(v)-author_mean)<1e-10)
  checks[[length(checks)+1L]] <- data.frame(record_id=sprintf('r%04d',length(checks)+1L),
    row_type='related_source_check',panel='A',series_as_printed=ar,analysis_dimension='3-D',
    distance_from_soma_um=radius,figure_mean_approx=f$sholl_intersections_mean_approx,
    companion_mean=mean(v),companion_cell_sd=sd(v),companion_cell_sem=sd(v)/sqrt(length(v)),
    figure_minus_companion_mean=f$sholl_intersections_mean_approx-mean(v),
    author_summary_mean=author_mean,source_cell_count=length(v),source_key_label=source_label[ar],
    source_header_as_printed=names(raw)[col],source_sheet='Hoja1',
    region_mapping_basis='NeuroMorpho article-linked cell metadata; workbook key label retained',
    unit_basis='25um steps from primary Methods and supplementary PDF; XLS 25mm header retained verbatim',
    uncertainty_scope='SEM calculated over companion cells; not animal-level uncertainty or an original Figure3A label',
    comparison_limit='Related-source consistency only; exact original-figure cell identity not established',
    human_visual_signoff='pending',check.names=FALSE)
}
out <- do.call(rbind,checks)
write.csv(out,file.path(ref,paste0(item,'_supplement_mean_checks.csv')),row.names=FALSE,na='',fileEncoding='UTF-8')
reading <- read.csv(file.path(ref,paste0(item,'_uncertainty_readings.csv')),check.names=FALSE)
reading <- reading[grepl('_3D$',reading$series_as_snapshot),]
caps <- list()
for (i in seq_len(nrow(reading))) for (direction in c('upper','lower')) {
  py <- reading[[paste0(direction,'_cap_y_px')]][i]
  if (is.na(py)) next
  ar <- sub('_3D$','',reading$series_as_snapshot[i])
  if (ar=='V2L_TeA') ar <- 'V2L/TeA'
  row <- out[out$series_as_printed==ar & out$distance_from_soma_um==reading$distance_um[i],]
  stopifnot(nrow(row)==1L)
  unit_per_pixel <- reading$axis_upper_value[i]/(reading$axis_zero_y_px[i]-reading$axis_30_y_px[i])
  observed <- (reading$axis_zero_y_px[i]-py)*unit_per_pixel
  predicted <- row$companion_mean + if (direction=='upper') row$companion_cell_sem else -row$companion_cell_sem
  caps[[length(caps)+1L]] <- data.frame(record_id=sprintf('r%04d',length(caps)+1L),row_type='related_source_check',
    panel='A',series_as_printed=ar,distance_from_soma_um=row$distance_from_soma_um,direction=direction,
    figure_endpoint_as_extracted=observed,companion_mean_plus_minus_cell_sem=predicted,
    endpoint_minus_prediction=observed-predicted,residual_in_native_pixels=(observed-predicted)/unit_per_pixel,
    original_uncertainty_type_as_published='unspecified',
    interpretation='Numeric SEM consistency diagnostic; no missing endpoint or original statistic assigned',
    human_visual_signoff='pending',check.names=FALSE)
}
cap <- do.call(rbind,caps)
stopifnot(nrow(out)==18L,nrow(cap)==7L)
write.csv(cap,file.path(ref,paste0(item,'_supplement_cap_checks.csv')),row.names=FALSE,na='',fileEncoding='UTF-8')
cat('18 mean comparisons; all author summary means reproduced; 7 existing 3D cap comparisons.\n')
cat('Largest mean difference:',max(abs(out$figure_minus_companion_mean)),'intersections\n')
cat('Largest cap residual:',max(abs(cap$endpoint_minus_prediction)),'intersections; ',max(abs(cap$residual_in_native_pixels)),'native pixels\n')
