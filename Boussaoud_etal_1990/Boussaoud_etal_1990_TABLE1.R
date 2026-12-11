# Original macaque tracer results from Table 1 (p. 465) and one located passage.
# Split from the former combined Tables 1-2 item on 2026-12-10: Table 1 (strength
# of label) and Table 2 (laminar distribution) are separate items. The two grids
# share case rows and area columns; the correspondence checks that used to join
# them are preserved in git history of the combined reader.
item_name <- "Boussaoud_etal_1990_TABLE1"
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
strength_grid <- read_grid(file.path(folder, paste0(item_name, "_snapshot.csv")))
headers <- as.character(strength_grid[3, -1])
group_rows <- grep(" Cases$", strength_grid[, 1])
case_rows <- grep("^[0-9]+-[A-Za-z]+$", strength_grid[, 1])
stopifnot(length(headers) == 26L, !anyDuplicated(headers), length(case_rows) == 14L)
r <- rep(case_rows, each = length(headers))
j <- rep(seq_along(headers) + 1L, times = length(case_rows))
source_case <- strength_grid[r, 1]
tracer <- sub("^[0-9]+-", "", source_case)
animal <- sub("-.*", "", source_case)
direction <- unname(c(FB = "retro", DY = "retro", WGAr = "retro",
                      AA = "antero", WGAa = "antero")[tracer])
injection <- sub(" Cases$", "", strength_grid[group_rows[findInterval(r, group_rows)], 1])
remote <- headers[j - 1L]
strength <- strength_grid[cbind(r, j)]
state <- c("no label reported", "indeterminate (infarct)", "intrinsic label",
           "detected", "detected", "detected")[match(strength, c("", "*", "—", "+", "++", "+++"))]
stopifnot(!anyNA(direction), !anyNA(state))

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
  strength_as_printed = strength, state = state,
  source_locator = paste0("p. 465, Table 1, ", injection, " Cases, ", source_case, ", ", remote),
  snapshot_row = as.character(r), snapshot_column = as.character(j),
  source_wording = "", observed = "", sample = "",
  stringsAsFactors = FALSE
)
# The one text record belonging to Table 1: the inferred MSTc return projection
# to TEO (p. 489), which explains Table 1's blank TEO cell in the anterograde case.
passages <- utils::read.csv(file.path(refs, "Boussaoud_etal_1990_additional_results.csv"),
                            colClasses = "character", na.strings = NULL, fileEncoding = "UTF-8")
passages <- passages[passages$source_record == "MSTc-TEO-inferred", , drop = FALSE]
stopifnot(nrow(passages) == 1L, all(nzchar(passages$source_wording)))
text_rows <- table_rows[rep(1L, nrow(passages)), , drop = FALSE]
for (name in names(text_rows)) text_rows[[name]] <- rep("", nrow(passages))
for (name in intersect(names(text_rows), names(passages))) text_rows[[name]] <- passages[[name]]
text_rows$observation_id <- passages$source_record
text_rows$Species <- text_rows$Species_as_printed <- "Macaca fascicularis"
text_rows$data_role <- "primary"
text_rows$evidence_type <- ifelse(startsWith(text_rows$state, "inferred"),
                                  "author inference", "case-level tracer result")
final.dataframe <- rbind(table_rows, text_rows)
stopifnot(nrow(final.dataframe) == 365L, !anyDuplicated(final.dataframe$observation_id),
          all(nzchar(final.dataframe$source_record)))
utils::write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")),
                 row.names = FALSE, na = "", fileEncoding = "UTF-8")
registry <- readxl::read_excel(file.path(root, "__ReadMe.xlsx"), sheet = "Sheet1",
                              col_types = "text", .name_repair = "minimal")
row <- which(registry[["Item name"]] == item_name)
stopifnot(length(row) <= 1L)
if (length(row)) {
  key <- registry[["Item encoded"]][row]
  stopifnot(!is.na(key), nzchar(key))
  utils::write.table(final.dataframe, file.path(root, "__Public", "comparative-data", paste0(key, ".tsv")),
                     sep = "\t", row.names = FALSE, quote = TRUE, na = "", fileEncoding = "UTF-8")
}
