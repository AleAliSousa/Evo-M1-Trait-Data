# Locate this reader for Rscript, source() and the repository dataset builder.
expected <- "Michenfelder_Theye_1968_Table1CMRO2.R"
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
numeric_cell <- function(x) as.numeric(gsub("[,*†‡±]", "", x))

for (i in seq_len(nrow(s))) {
  id <- s[i,1]
  level <- if (id %in% c("Mean","SD","SE")) id else "individual"
  emit(i, 2, "dogs", id, "CMRO₂ corrected to 37 °C", numeric_cell(s[i,2]), "mL O₂/100 g/min", level)
}
individual <- as.numeric(s[!s[[1]] %in% c("Mean","SD","SE"),2])
summaries <- c("Mean", "SD", "SE")
computed <- c(mean(individual), stats::sd(individual), stats::sd(individual)/sqrt(length(individual)))
printed <- numeric_cell(s[match(summaries, s[[1]]), 2])
table_checks <- data.frame(check_id=summaries, basis="Ten dog estimates at 37 °C",
  observed=computed, printed=printed, difference=computed-printed, tolerance=0.005,
  status=ifelse(abs(computed-printed) <= 0.005, "pass", "mismatch"),
  note="Half a unit of the last decimal printed in Table 1.")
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
