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
read_grid <- function(path) utils::read.csv(path, header = FALSE, colClasses = "character",
                                    na.strings = NULL, fileEncoding = "UTF-8")
grid <- read_grid(file.path(folder, paste0(item_name, "_snapshot.csv")))
design <- read_grid(file.path(folder, "reference_tables", "Table1_groups.csv"))
stopifnot(ncol(grid) == 12L, startsWith(grid[2, 3], "CMR"), grid[3, 3] == "Mean",
          grid[3, 4] == "SE", design[2, 3] == "Number of Dogs")
rows <- which(grepl("^[0-9]+$", grid[[2]]))
s <- grid[rows, ]
starts <- nzchar(s[[1]])
stopifnot(starts[1])
groups <- s[[1]][starts][cumsum(starts)]
design_row <- match(groups, design[[1]])
stopifnot(!anyNA(design_row), !anyDuplicated(paste(groups, s[[2]])))

# The two footnote symbols can accompany the same printed group mean.
symbols <- c("†", "‡")
notes <- vapply(symbols, function(mark) {
  footnote <- grid[[1]][startsWith(grid[[1]], mark)]
  stopifnot(length(footnote) == 1L)
  substring(footnote, 3L)
}, character(1))
comparison <- vapply(s[[3]], function(cell) {
  found <- vapply(symbols, function(mark) grepl(mark, cell, fixed = TRUE), logical(1))
  paste(unname(notes[found]), collapse = " ")
}, character(1))
final.dataframe <- data.frame(
  Species_as_printed = "dogs", condition = paste(groups, s[[2]], "min"), measure = "CMRO₂",
  value = as.numeric(sub("[†‡]+$", "", s[[3]])), state = "", unit = "mL O₂/100 g/min",
  statistic = "repeated group mean", uncertainty = as.numeric(s[[4]]), uncertainty_type = grid[3, 4],
  n = as.integer(design[design_row, 3]), source_record = seq_along(rows),
  source_column = paste(grid[2, 3], grid[3, 3]), as_printed = s[[3]], ref_key = "",
  data_role = "primary", Species = "Canis lupus familiaris", source_snapshot_row = rows,
  treatment_group = groups, time_min = as.numeric(s[[2]]), n_unit = "dogs",
  treatment_schedule = design[design_row, 2], design_snapshot_row = design_row,
  significance_as_published = comparison, stringsAsFactors = FALSE)
stopifnot(all(is.finite(final.dataframe$value)), all(is.finite(final.dataframe$uncertainty)))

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
