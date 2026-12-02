# Locate this reader for Rscript, source() and the repository dataset builder.
expected <- "Barbas__1988_Connectivity.R"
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
item_name <- stringi::stri_trans_nfc(tools::file_path_sans_ext(basename(script)))
source(file.path(root, "_tools", "dataset_builder", "read_cortical_projection_records.R"), local = TRUE)
final.dataframe <- read_cortical_projection_records(folder, item_name)

# Keep case percentages and detection limits distinct from laminar classifications.
tab <- utils::read.csv(file.path(folder, "reference_tables", "Barbas__1988_Table2_snapshot.csv"),
                       header = FALSE, colClasses = "character", na.strings = NULL)
case_ids <- sub("^Case: ", "", as.character(unlist(tab[5L, -1L], use.names = FALSE)))
stopifnot(identical(case_ids, as.character(seq_len(8L))))
body <- tab[6L:19L, ]
case_values <- do.call(rbind, lapply(seq_along(case_ids), function(j) {
  raw <- body[[j + 1L]]
  data.frame(source_row = body[[1L]], case_id = case_ids[j], area_injected = sub("^Area: ", "", tab[4L, j + 1L]),
             percent_as_printed = raw, percent = suppressWarnings(as.numeric(raw)),
             detection = ifelse(raw == "*", "<0.1%", ifelse(raw == "—", "no labeled neurons", "reported percentage")),
             row_type = ifelse(body[[1L]] == "Total", "printed total", "source region"))
}))
utils::write.csv(case_values, file.path(folder, "reference_tables", "Barbas__1988_Table2_case_percentages.csv"),
                 row.names = FALSE, na = "", fileEncoding = "UTF-8")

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
