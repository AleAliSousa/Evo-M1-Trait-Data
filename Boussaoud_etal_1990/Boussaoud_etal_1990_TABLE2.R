# Original macaque tracer results from Table 2 (p. 465) and two located passages.
# Split from the former combined Tables 1-2 item on 2026-12-10: Table 1 (strength
# of label) and Table 2 (laminar distribution) are separate items with parallel
# structure — same 14 case rows, same 26 remote areas, same record keys.
item_name <- "Boussaoud_etal_1990_TABLE2"
expected <- paste0(item_name, ".R")
script <- sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1])
for (frame in rev(sys.frames())) {
  paths <- c(character(), if (is.character(frame$ofile)) frame$ofile,
                         if (is.character(frame$file)) frame$file)
  matches <- paths[basename(paths) == expected]
  if (length(matches)) {
    script <- matches[1]
    break
  }
}
folder <- dirname(normalizePath(script, mustWork = TRUE))
root <- dirname(folder)
refs <- file.path(folder, "reference_tables")

read_grid <- function(path) {
  as.matrix(utils::read.csv(path, header = FALSE, colClasses = "character",
                            na.strings = NULL, fileEncoding = "UTF-8"))
}
layer_grid <- read_grid(file.path(folder, paste0(item_name, "_snapshot.csv")))
headers <- as.character(layer_grid[3, -1])
group_rows <- grep(" Cases$", layer_grid[, 1])
case_rows <- grep("^[0-9]+-[A-Za-z]+$", layer_grid[, 1])
stopifnot(length(headers) == 26L, !anyDuplicated(headers), length(case_rows) == 14L)
r <- rep(case_rows, each = length(headers))
j <- rep(seq_along(headers) + 1L, times = length(case_rows))
source_case <- layer_grid[r, 1]
tracer <- sub("^[0-9]+-", "", source_case)
animal <- sub("-.*", "", source_case)
direction <- unname(c(FB = "retro", DY = "retro", WGAr = "retro",
                      AA = "antero", WGAa = "antero")[tracer])
injection <- sub(" Cases$", "", layer_grid[group_rows[findInterval(r, group_rows)], 1])
remote <- headers[j - 1L]
layer <- layer_grid[cbind(r, j)]
state <- ifelse(layer == "", "no label reported",
         ifelse(layer == "*", "indeterminate (infarct)",
         ifelse(layer == "—", "intrinsic label", "detected")))
stopifnot(!anyNA(direction),
          all(layer[direction == "retro"] %in% c("", "*", "—", "s", "i", "=", "IVB")),
          all(layer[direction == "antero"] %in% c("", "*", "—", "B", "F", "I", "I/B", "I/F", "F/B")))

table_rows <- data.frame(
  source_record = paste(injection, direction, remote, sep = "-"),
  observation_id = paste(injection, source_case, remote, sep = "-"),
  Species = "Macaca fascicularis", Species_as_printed = "Macaca fascicularis",
  observation_level = "one case/tracer row by remote area", data_role = "primary",
  evidence_type = "case-level tracer result",
  animal_id = animal, case_as_printed = source_case, tracer = tracer,
  injection_site = injection, transport_direction = direction, remote_area = remote,
  source_from = ifelse(direction == "retro", remote, injection),
  source_to = ifelse(direction == "retro", injection, remote),
  feature = ifelse(direction == "retro", "origin", "termination"),
  laminar_code_as_printed = layer, state = state,
  source_locator = paste0("p. 465, Table 2, ", injection, " Cases, ", source_case, ", ", remote),
  snapshot_row = as.character(r), snapshot_column = as.character(j),
  source_wording = "", observed = "", sample = "",
  stringsAsFactors = FALSE
)
# The two text records belonging to Table 2 are laminar findings from case 8
# (label distributed equally across layers; label in both upper and lower layers).
passages <- utils::read.csv(file.path(refs, "Boussaoud_etal_1990_additional_results.csv"),
                            colClasses = "character", na.strings = NULL, fileEncoding = "UTF-8")
passages <- passages[passages$source_record %in% c("8-LIP-FST", "8-IPG-MST"), , drop = FALSE]
stopifnot(nrow(passages) == 2L, all(nzchar(passages$source_wording)))
text_rows <- table_rows[rep(1L, nrow(passages)), , drop = FALSE]
for (name in names(text_rows)) text_rows[[name]] <- rep("", nrow(passages))
for (name in intersect(names(text_rows), names(passages))) text_rows[[name]] <- passages[[name]]
text_rows$observation_id <- passages$source_record
text_rows$Species <- text_rows$Species_as_printed <- "Macaca fascicularis"
text_rows$data_role <- "primary"
text_rows$evidence_type <- ifelse(startsWith(text_rows$state, "inferred"),
                                  "author inference", "case-level tracer result")
final.dataframe <- rbind(table_rows, text_rows)
stopifnot(nrow(final.dataframe) == 366L, !anyDuplicated(final.dataframe$observation_id),
          all(nzchar(final.dataframe$source_record)))
utils::write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")),
                 row.names = FALSE, na = "", fileEncoding = "UTF-8")
## Registry lookup: Sheet1 first, then the AddON register (new lines live there).
ie <- NA_character_
for (book in c("__ReadMe.xlsx", "__ReadMeAddON.xlsx")) {
  if (is.na(ie)) {
    registry <- readxl::read_excel(file.path(root, book), sheet = "Sheet1",
                                   col_types = "text", .name_repair = "minimal")
    row <- which(registry[["Item name"]] == item_name)
    if (length(row) == 1L) {
      key <- registry[["Item encoded"]][row]
      if (!is.na(key) && nzchar(key)) ie <- key
    }
  }
}
if (!is.na(ie)) {
  utils::write.table(final.dataframe, file.path(root, "__Public", "comparative-data", paste0(ie, ".tsv")),
                     sep = "\t", row.names = FALSE, quote = TRUE, na = "", fileEncoding = "UTF-8")
} else {
  message("No registry row yet for ", item_name, " — CSV written, TSV skipped.")
}
