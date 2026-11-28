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
restore_analysis_columns <- function(raw) {
  group <- result <- ""
  selected <- list()
  for (i in seq_len(nrow(raw))) {
    label <- trimws(raw[i, 1])
    section <- trimws(raw[i, 4])
    if (section %in% c("Positive self-recognition", "Negative self-recognition", "Ambiguous self-recognition")) {
      group <- sub(" self-recognition$", "", section)
    } else if (label %in% c("Passed", "Not passed")) {
      result <- label
    } else if (i > 6L && nzchar(label) && label != "M" && !startsWith(label, "Note.")) {
      stopifnot(nzchar(group), nzchar(result))
      selected[[length(selected) + 1L]] <- c(group, result, unlist(raw[i, 1:8], use.names=FALSE), i)
    }
  }
  out <- as.data.frame(do.call(rbind, selected), stringsAsFactors=FALSE)
  names(out) <- c("prior_SR_group", "mark_test_result", "subject",
                  "Control_T_plus_R", "Control_T", "Mirror_T_plus_R", "Mirror_T",
                  "Nonmirror_T_plus_R", "Nonmirror_T",
                  "time_since_exposure_months_days", "source_row")
  out$source_row <- as.integer(out$source_row)
  out
}
final.dataframe <- build_source_table(folder,item_name,base,raw_transform=restore_analysis_columns)
