# Locate this reader for Rscript, source() and the repository dataset builder.
expected <- "Perry_Cowey_1985_Table1.R"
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
headings <- unlist(grid[2, ], use.names = FALSE)
stopifnot(identical(headings, c("Species", "Shrinkage (%)", "", "Density (cones/mm²)", "Cone separation (µm)")))
body <- grid[-(1:2), ]
group_heading <- nzchar(body[[1]]) & !nzchar(body[[4]])
groups <- unique(body[[1]][group_heading])
stopifnot(length(groups) == 3L, group_heading[1])
species <- groups[cumsum(group_heading)][!group_heading]
rows <- which(!group_heading) + 2L
s <- grid[rows, ]
mean_row <- s[[3]] == "Mean"
retina_count <- table(species[!mean_row])
stopifnot(all(nzchar(s[[4]])), all(nzchar(s[[1]]) == !mean_row))

emit <- function(i, col, condition, measure, number, unit) {
  data.frame(Species_as_printed = species[i], condition = condition, measure = measure,
             value = as.numeric(number), state = "", unit = unit,
             statistic = if (mean_row[i]) "species mean" else "retinal observation",
             uncertainty = NA_real_, uncertainty_type = "",
             n = if (mean_row[i]) unname(retina_count[species[i]]) else 1L,
             source_record = i, source_column = headings[col], as_printed = s[i, col],
             ref_key = "", data_role = "primary", source_snapshot_row = rows[i],
             retina_as_printed = s[i, 1], n_unit = "retinal entries", stringsAsFactors = FALSE)
}
observations <- list()
for (i in seq_len(nrow(s))) {
  id <- if (mean_row[i]) s[i, 3] else s[i, 1]
  records <- list(emit(i, 4, id, "Foveal cone density", gsub(",", "", s[i, 4]), "cones/mm²"))
  if (nzchar(s[i, 2])) records <- c(records, list(emit(i, 2, id, "Tissue shrinkage", s[i, 2], "%")))
  if (nzchar(s[i, 5])) {
    spacing <- utils::strcapture("^([0-9.]+) [(]([0-9.]+)[)]$", s[i, 5],
                          proto = list(square = numeric(), hexagonal = numeric()))
    stopifnot(mean_row[i], !anyNA(spacing))
    records <- c(records, list(emit(i, 5, "square packing", "Cone separation", spacing$square, "µm"),
                               emit(i, 5, "hexagonal packing", "Cone separation", spacing$hexagonal, "µm")))
  }
  observations <- c(observations, records)
}
final.dataframe <- do.call(rbind, observations)
species_names <- c("M. mulatta"="Macaca mulatta", "M. fascicularis"="Macaca fascicularis",
                   "C. aethiops"="Cercopithecus aethiops")
final.dataframe$Species <- unname(species_names[final.dataframe$Species_as_printed])
stopifnot(!anyNA(final.dataframe$Species), all(is.finite(final.dataframe$value)))
density <- final.dataframe[final.dataframe$measure == "Foveal cone density", ]
means <- density[density$statistic == "species mean", ]
retina <- density[density$statistic == "retinal observation", ]
computed <- vapply(means$Species, function(x) mean(retina$value[retina$Species == x]), numeric(1))
table_checks <- data.frame(check_id=means$Species, basis="Retinal density observations by species",
  observed=unname(computed), printed=means$value, difference=unname(computed)-means$value,
  tolerance=50, status=ifelse(abs(computed-means$value) <= 50, "pass", "mismatch"),
  note="Species mean reported to the nearest 100 cones/mm².")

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
