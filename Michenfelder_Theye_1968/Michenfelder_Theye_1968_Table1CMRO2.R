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
grid <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), header = FALSE,
                 colClasses = "character", na.strings = NULL, fileEncoding = "UTF-8")
stopifnot(grid[2, 4] == "Brain", startsWith(grid[3, 4], "CMR"), ncol(grid) == 5L)
summaries <- c("Mean", "SD", "SE")
rows <- which(grepl("^[0-9]+$", grid[[1]]) | grid[[1]] %in% summaries)
s <- grid[rows, ]
labels <- s[[1]]
dogs <- grepl("^[0-9]+$", labels)
counts <- sum(dogs)
value <- as.numeric(sub("^±", "", s[[4]]))
stopifnot(!anyNA(value), !anyDuplicated(labels), all(summaries %in% labels))
final.dataframe <- data.frame(
  Species_as_printed = "dogs", condition = labels, measure = "CMRO₂ corrected to 37 °C",
  value = value, state = "", unit = "mL O₂/100 g/min",
  statistic = ifelse(dogs, "individual", labels), uncertainty = NA_real_, uncertainty_type = "",
  n = ifelse(dogs, 1L, counts), source_record = seq_along(rows), source_column = grid[3, 4],
  as_printed = s[[4]], ref_key = "", data_role = "primary", Species = "Canis lupus familiaris",
  source_snapshot_row = rows, source_column_group = grid[2, 4],
  dog_id = ifelse(dogs, labels, ""), observation_level = ifelse(dogs, "dog", "cohort summary"),
  n_unit = "dogs", stringsAsFactors = FALSE)
individual <- value[dogs]
computed <- c(mean(individual), stats::sd(individual), stats::sd(individual)/sqrt(counts))
printed <- value[match(summaries, labels)]
table_checks <- data.frame(check_id=summaries, basis="Dog estimates at 37 °C",
  observed=computed, printed=printed, difference=computed-printed, tolerance=0.005,
  status=ifelse(abs(computed-printed) <= 0.005, "pass", "mismatch"),
  note="Half a unit of the last decimal printed in Table 1.")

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
