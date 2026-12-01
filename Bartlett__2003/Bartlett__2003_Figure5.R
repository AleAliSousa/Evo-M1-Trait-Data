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
# Frozen source → analysis CSV → DOI-coded public TSV.
.sp <- local({
 a <- grep("^--file=",commandArgs(FALSE),value=TRUE)
 if(length(a)) return(normalizePath(sub("^--file=","",a[1])))
 for(f in rev(sys.frames())) if(!is.null(f$ofile)) return(normalizePath(f$ofile))
 stop("Run with Rscript or source()")
})
folder <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))
base <- dirname(folder)
source(file.path(base,"_helpers","build_source_table.R"))
final.dataframe <- build_source_table(folder,item_name,base)

# Save the common layout after the source-specific calculations.
format_figure_outputs("Bartlett__2003_Figure5")
