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

species <- carry(s[[1]])
for (i in seq_len(nrow(s))) {
  id <- s[[2]][i]
  level <- if (id == "Mean") "species mean" else "retinal observation"
  emit(i, 4, species[i], id, "Foveal cone density", numeric_cell(s[i, 4]), "cones/mm²", level)
  if (nzchar(s[i, 3])) emit(i, 3, species[i], id, "Tissue shrinkage", s[i, 3], "%", level)
  if (nzchar(s[i, 5])) {
    spacing <- strsplit(gsub("[()]", "", s[i, 5]), " ")[[1]]
    emit(i, 5, species[i], "square packing", "Cone separation", spacing[1], "µm", level)
    emit(i, 5, species[i], "hexagonal packing", "Cone separation", spacing[2], "µm", level)
  }
}
final.dataframe <- do.call(rbind, observations)
species_names <- c("M. mulatta"="Macaca mulatta", "M. fascicularis"="Macaca fascicularis",
                   "C. aethiops"="Cercopithecus aethiops")
final.dataframe$Species <- unname(species_names[final.dataframe$Species_as_printed])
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
