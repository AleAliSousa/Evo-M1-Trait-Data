# Locate this reader for Rscript, source() and the repository dataset builder.
expected <- "Norberg_Siesjö_1974_TableIII.R"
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

rows <- which(grepl("\nn = [0-9]+$", s[[1]]))
groups <- sub("\n.*", "", s[[1]][rows])
stopifnot(identical(groups, c("I", "II", "III")))
# The three group descriptions are in the order given in the caption.
caption_groups <- sub(".*normocapnic ", "", s[[1]][1])
caption_groups <- sub(" rats\\..*", "", caption_groups)
group_labels <- strsplit(caption_groups, ", | and ")[[1]]
stopifnot(all(endsWith(group_labels, paste0("(", groups, ")"))))
group_labels <- sub(" \\(.*", "", group_labels)
record <- rep(rows, each = 3L)
cols <- rep(2:4, times = length(rows))
cells <- as.matrix(s)[cbind(record, cols)]
limits <- strsplit(cells, "±", fixed = TRUE)
stopifnot(all(lengths(limits) == 2L))
central <- vapply(limits, `[[`, "", 1L)
primary <- rep(groups != "I", each = 3L)
final.dataframe <- data.frame(
  Species_as_printed = "rats",
  condition = rep(paste(groups, group_labels), each = 3L),
  measure = rep(c("Arteriovenous O₂ difference", "CBF", "CMRO₂"), times = length(rows)),
  value = as.numeric(gsub("*", "", central, fixed = TRUE)), state = "normocapnia",
  unit = rep(c("vol %", "mL/100 g/min", "mL O₂/100 g/min"), times = length(rows)),
  statistic = "group mean", uncertainty = as.numeric(vapply(limits, `[[`, "", 2L)),
  uncertainty_type = "SEM", n = as.integer(sub(".*\nn = ", "", s[[1]][record])),
  source_record = record, source_column = gsub("\n", " / ", as.character(s[2, cols])),
  as_printed = cells, ref_key = ifelse(primary, "", "Eklof1973"),
  data_role = ifelse(primary, "primary", "previously reported group"),
  Species = "Rattus norvegicus", source_column_number = cols,
  study_group = rep(paste("Norberg & Siesjö 1974 group", groups), each = 3L),
  n_basis = "rats", primary_source_locator = ifelse(primary,
    "Norberg & Siesjö 1974, Table III, p. 159",
    "Eklöf et al. 1973, Table I, p. 588, Normocapnic"),
  significance = ifelse(endsWith(central, "**"), "p < 0.01 vs group I",
    ifelse(endsWith(central, "*"), "p < 0.05 vs group I", "")), stringsAsFactors = FALSE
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
