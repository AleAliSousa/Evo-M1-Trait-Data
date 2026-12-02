# Locate this reader for Rscript, source() and the repository dataset builder.
expected <- "Douglas_etal_2005_OptomotorAcuity.R"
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
passages <- utils::read.csv(file.path(folder, "reference_tables",
  paste0(item_name, "_source_passages.csv")), colClasses = "character", fileEncoding = "UTF-8")
stopifnot(!anyDuplicated(passages$passage_id), !anyDuplicated(s$source_id),
          all(unlist(strsplit(s$passage_ids, "|", fixed = TRUE)) %in% passages$passage_id))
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

for (i in seq_len(nrow(s))) emit(i, 3, s[i,1], "head tracking", "Optomotor acuity", s[i,3], "cycles/degree", "group estimate", s[i,4], "printed ± term")
final.dataframe <- do.call(rbind, observations)
final.dataframe$Species <- ifelse(final.dataframe$Species_as_printed == "C57BL/6 mice", "Mus musculus", "Rattus norvegicus")
rows <- final.dataframe$source_record
final.dataframe$source_id <- s$source_id[rows]
final.dataframe$source_locator <- s$source_locator[rows]
final.dataframe$passage_ids <- s$passage_ids[rows]
final.dataframe$n <- as.integer(s[["Study cohort n"]][rows])
final.dataframe$observation_level <- "strain-specific group estimate"
final.dataframe$uncertainty_type <- "printed ± term, type unspecified in the Results sentence"
final.dataframe$preparation <- "virtual optokinetic stimuli, maximum spatial frequency eliciting head tracking"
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
