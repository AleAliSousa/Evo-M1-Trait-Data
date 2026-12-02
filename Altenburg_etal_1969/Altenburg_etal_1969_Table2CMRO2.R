# Locate this reader for Rscript, source() and the repository dataset builder.
expected <- "Altenburg_etal_1969_Table2CMRO2.R"
script <- sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value=TRUE)[1])
for (frame in rev(sys.frames())) {
  candidates <- c(character(), if (is.character(frame$ofile)) frame$ofile, if (is.character(frame$file)) frame$file)
  paths <- candidates[stringi::stri_trans_nfc(basename(candidates)) == expected]
  if (length(paths)) {
    script <- paths[1]
    break
  }
}
script <- normalizePath(script, mustWork = TRUE)
folder <- dirname(script)
root <- dirname(folder)
item_name <- tools::file_path_sans_ext(basename(script))
s <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), check.names=FALSE,
              colClasses="character", na.strings=NULL, fileEncoding="UTF-8")
observations <- list()
emit <- function(i, j, species, condition, measure, value, unit, statistic,
                 error=NA_real_, error_type="", n=NA_integer_, state="", ref="") {
  observations[[length(observations)+1L]] <<- data.frame(
    Species_as_printed=species, condition=condition, measure=measure,
    value=as.numeric(value), state=state, unit=unit, statistic=statistic,
    uncertainty=as.numeric(error), uncertainty_type=error_type, n=as.integer(n),
    source_record=i, source_column=names(s)[j], as_printed=s[i,j], ref_key=ref,
    data_role="primary", stringsAsFactors=FALSE)
}
carry <- function(x) {
  for (i in seq_along(x)) if (i > 1 && !nzchar(x[i])) x[i] <- x[i-1]
  x
}
numeric_cell <- function(x) as.numeric(gsub("[,*†‡±]", "", x))
design <- utils::read.csv(file.path(folder, "reference_tables", "Table1_groups.csv"), fileEncoding="UTF-8")

groups <- carry(s[[1]])
for (i in seq_len(nrow(s))) emit(i, 3, "dogs", paste(groups[i], s[i,2], "min"), "CMRO₂", numeric_cell(s[i,3]), "mL O₂/100 g/min", "repeated group mean", s[i,4], "SE", n=design$n[match(groups[i], design$group)])
final.dataframe <- do.call(rbind, observations)
final.dataframe$Species <- "Canis lupus familiaris"
registry <- readxl::read_excel(file.path(root, "__ReadMe.xlsx"), sheet="Sheet1",
                              col_types="text", .name_repair="minimal")
matches <- which(stringi::stri_trans_nfc(registry[["Item name"]]) == stringi::stri_trans_nfc(item_name))
stopifnot(length(matches) == 1L)
item_encoded <- registry[["Item encoded"]][matches]
stopifnot(!is.na(item_encoded), nzchar(item_encoded))
utils::write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")),
          row.names=FALSE, na="", fileEncoding="UTF-8")
utils::write.table(final.dataframe, file.path(root, "__Public", "comparative-data", paste0(item_encoded, ".tsv")),
            sep="\t", row.names=FALSE, quote=TRUE, na="", fileEncoding="UTF-8")
