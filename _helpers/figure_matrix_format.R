# Formatting adapter for constructed figure matrices. No extraction or fitting.
# New code can read the canonical CSV directly. Legacy readers use the recorded
# header mapping so published variable codes and positional calculations survive.
.figure_matrix_root <- local({
  p <- NULL
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile) && grepl('figure_matrix_format[.]R$', fr$ofile)) { p <- fr$ofile; break }
  if (is.null(p)) stop('Source the saved figure_matrix_format.R helper.')
  dirname(dirname(normalizePath(p)))
})
.figure_matrix_config <- jsonlite::fromJSON(file.path(.figure_matrix_root, '_keys', 'figure_matrix_layout.json'), simplifyVector=FALSE)
.figure_schema <- function(file) {
  if (!is.character(file) || length(file)!=1L || !file.exists(file)) return(NULL)
  nfc <- function(x) stringi::stri_trans_nfc(enc2utf8(x))
  p <- nfc(normalizePath(file, winslash='/', mustWork=TRUE))
  for (rel in names(.figure_matrix_config$schemas)) {
    s <- .figure_matrix_config$schemas[[rel]]
    if (p==nfc(file.path(.figure_matrix_root, rel)) || (!is.null(s$public_tsv) && p==nfc(file.path(.figure_matrix_root,s$public_tsv)))) return(s)
  }
  NULL
}
.figure_legacy_text <- function(file, schema) {
  sep <- if (grepl('[.]tsv$',file)) '\t' else ','
  d <- utils::read.table(file, header=TRUE, sep=sep, quote='"', comment.char='',
                         check.names=FALSE, colClasses='character', na.strings=NULL,
                         stringsAsFactors=FALSE, fileEncoding='UTF-8')
  if ('record_id' %in% names(d)) stopifnot(identical(d$record_id,sprintf('r%04d',seq_len(nrow(d)))))
  for (m in schema$missing_value_cells) if (d[m$row+1L,m$column]=='') d[m$row+1L,m$column] <- m$legacy
  fields <- unlist(schema$mapping, use.names=FALSE)
  if (!all(fields %in% names(d))) stop('Figure matrix is missing mapped fields: ', file)
  d <- d[,fields,drop=FALSE]; names(d) <- unlist(schema$legacy_headers)
  encode <- function(cells) paste0('"',gsub('"','""',cells,fixed=TRUE),'"',collapse=',')
  out <- encode(names(d))
  lengths <- if (is.null(schema$legacy_row_lengths)) rep(ncol(d),nrow(d)) else unlist(schema$legacy_row_lengths)
  for (i in seq_len(nrow(d))) out <- c(out,if (lengths[i]==0L) '' else encode(unlist(d[i,seq_len(lengths[i]),drop=FALSE],use.names=FALSE)))
  paste0(schema$legacy_prefix,paste(out,collapse='\n'),'\n')
}
figure_read_csv <- function(file, ...) {
  schema <- .figure_schema(file)
  if (is.null(schema)) return(utils::read.csv(file,...))
  utils::read.csv(text=.figure_legacy_text(file,schema),...)
}
figure_read_delim <- function(file, ...) {
  schema <- .figure_schema(file)
  if (is.null(schema)) return(utils::read.delim(file,...))
  utils::read.csv(text=.figure_legacy_text(file,schema),...)
}
figure_readr_csv <- function(file, ...) {
  schema <- .figure_schema(file)
  if (is.null(schema)) return(readr::read_csv(file,...))
  readr::read_csv(I(.figure_legacy_text(file,schema)),...)
}
format_figure_outputs <- function(item) {
  candidates <- Filter(function(s) identical(s$item,item) && identical(s$kind,'analysis'), .figure_matrix_config$schemas)
  stopifnot(length(candidates)==1L)
  schema <- candidates[[1L]]; rel <- names(candidates)[1L]
  path <- file.path(.figure_matrix_root,rel)
  d <- utils::read.csv(path,check.names=FALSE,colClasses='character',na.strings=NULL,fileEncoding='UTF-8')
  stopifnot(nrow(d)==schema$rows)
  old <- unlist(schema$legacy_headers); new <- unlist(schema$mapping,use.names=FALSE)
  if (all(old %in% names(d))) names(d)[match(old,names(d))] <- new
  stopifnot(all(new %in% names(d)))
  for (m in schema$missing_value_cells) if (d[m$row+1L,m$column]==m$legacy) d[m$row+1L,m$column] <- ''
  d$record_id <- sprintf('r%04d',seq_len(nrow(d)))
  if (!'row_type' %in% names(d)) d$row_type <- 'data'
  # Explicitly reviewed caption/note records are context, not observations.
  # Overrides affect the added bookkeeping role only, never source cell text.
  for (id in names(schema$row_type_overrides)) {
    stopifnot(sum(d$record_id == id) == 1L)
    d$row_type[d$record_id == id] <- schema$row_type_overrides[[id]]
  }
  d <- d[,unlist(schema$canonical_headers),drop=FALSE]
  utils::write.csv(d,path,row.names=FALSE,na='',fileEncoding='UTF-8')
  utils::write.table(d,file.path(.figure_matrix_root,schema$public_tsv),sep='\t',row.names=FALSE,na='',quote=TRUE,qmethod='double',fileEncoding='UTF-8')
  # Common formatting fields supplement the existing item dictionary.
  defs <- file.path(dirname(path),'reference_tables',paste0(item,'_definitions.csv'))
  if (file.exists(defs)) {
    dd <- utils::read.csv(defs,check.names=FALSE,colClasses='character',na.strings=NULL,fileEncoding='UTF-8')
    key <- intersect(c('Code','variable','Variable'),names(dd))[1L]
    dd[[key]] <- vapply(dd[[key]],function(k) if (k %in% names(schema$mapping)) schema$mapping[[k]] else k,character(1))
    definition <- intersect(c('Definition','definition'),names(dd))[1L]
    stopifnot(!is.na(key),!is.na(definition))
    for (field in c('record_id','row_type')) if (!field %in% dd[[key]]) {
      row <- as.list(setNames(rep('',ncol(dd)),names(dd)))
      row[[key]] <- field
      row[[definition]] <- if (field=='record_id') 'Formatting row identifier in retained item order; not a patient, specimen or taxon identity.' else 'Record role. Data denotes an extracted data record; source-specific role fields remain authoritative.'
      if ('role' %in% names(row)) row$role <- 'info'
      if ('Reference' %in% names(row)) row$Reference <- item
      if ('Item name' %in% names(row)) row[['Item name']] <- item
      note <- intersect(c('Note','notes','N.B.'),names(row))[1L]
      if (!is.na(note)) row[[note]] <- 'Common figure-matrix layout; see _keys/README_figure_matrix_format.md.'
      if ('units' %in% names(row)) row$units <- 'text'
      dd <- rbind(dd,as.data.frame(row,stringsAsFactors=FALSE,check.names=FALSE))
    }
    utils::write.csv(dd,defs,row.names=FALSE,na='',fileEncoding='UTF-8')
  }
  invisible(d)
}
