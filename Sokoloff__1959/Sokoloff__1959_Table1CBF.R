# Locate this reader for Rscript, source() and the repository dataset builder.
expected <- "Sokoloff__1959_Table1CBF.R"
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
# The snapshot is a rectangular printed grid, including its caption, headers and notes.
s <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), header = FALSE,
                     colClasses = "character", na.strings = NULL, fileEncoding = "UTF-8")

flow <- which(startsWith(as.character(s[2, ]), "Cerebral Blood Flow"))
refs <- which(s[2, ] == "References")
rows <- which(s[[3]] == "Young normals")
stopifnot(length(flow) == 1L, length(refs) == 1L,
          identical(as.character(s[3, flow + 0:1]), c("C", "E")))
# The condition is printed once alongside all rows in its group.
condition_rows <- which(s[[1]] != "" & seq_len(nrow(s)) >= 4L)
condition <- gsub("\n", ", ", s[[1]][condition_rows[findInterval(rows, condition_rows)]])
primaries <- utils::read.csv(file.path(folder, "reference_tables",
  paste0(item_name, "_primary_comparisons.csv")), colClasses = "character", na.strings = NULL)
idx <- match(rows, primaries$snapshot_record)
stopifnot(!anyNA(idx), nrow(primaries) == length(rows), !anyDuplicated(primaries$snapshot_record))
primaries <- primaries[idx, ]
stopifnot(all(primaries$ref_key == s[[refs]][rows]),
          all(primaries$inspired_air == s[[2]][rows]),
          all(primaries$control == s[[flow]][rows]),
          all(primaries$experimental == sub("\\*$", "", s[[flow + 1L]][rows])))
record <- rep(rows, each = 2L)
cols <- rep(flow + 0:1, times = length(rows))
cells <- as.matrix(s)[cbind(record, cols)]
period <- rep(c("control", "experimental"), times = length(rows))
clinical_state <- s[[3]][record]
final.dataframe <- data.frame(
  Species_as_printed = "man",
  condition = paste(clinical_state, rep(condition, each = 2L), s[[2]][record], period, sep = " / "),
  measure = "Cerebral blood flow", value = as.numeric(sub("\\*$", "", cells)),
  state = period, unit = "mL/100 g/min", statistic = "group mean",
  uncertainty = NA_real_, uncertainty_type = "", n = rep(as.integer(primaries$n), each = 2L),
  source_record = record, source_column = paste(s[[flow]][2], as.character(s[3, flow + 0:1]), sep = " / "),
  as_printed = cells, ref_key = s[[refs]][record], data_role = "secondary", Species = "Homo sapiens",
  source_column_number = cols, study_group = rep(primaries$study_group, each = 2L),
  n_basis = rep(primaries$n_basis, each = 2L),
  primary_source_locator = rep(primaries$primary_source_locator, each = 2L),
  significance = ifelse(endsWith(cells, "*"), "p < 0.05 (review marker on experimental value)", ""),
  stringsAsFactors = FALSE
)
# Compare each reviewed value to the identified original study's mean.
original_values <- as.numeric(t(as.matrix(primaries[c("control", "experimental")])))
table_checks <- data.frame(
  check_id = paste("primary CBF", record, period, sep = " / "),
  basis = rep(primaries$primary_source_locator, each = 2L),
  observed = final.dataframe$value, printed = original_values,
  difference = final.dataframe$value - original_values, tolerance = 0,
  status = ifelse(final.dataframe$value == original_values, "pass", "mismatch"),
  note = "Review value compared to the corresponding original publication."
)
stopifnot(!anyNA(final.dataframe$value), !anyNA(final.dataframe$n))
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
