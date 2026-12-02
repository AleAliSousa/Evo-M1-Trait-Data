# Read the located passages preserved in a primary cortical projection item.
read_cortical_projection_records <- function(folder, item_name) {
  input <- file.path(folder, paste0(item_name, "_snapshot.csv"))
  evidence <- utils::read.csv(input, colClasses = "character", na.strings = NULL,
                              check.names = FALSE, fileEncoding = "UTF-8")
  required <- c("source_record", "source_url", "source_locator", "source_wording",
                "source_from", "source_to", "feature", "observed", "sample", "study_taxa")
  stopifnot(identical(names(evidence), required), nrow(evidence) > 0L,
            !anyDuplicated(evidence$source_record),
            all(nzchar(evidence$source_wording)), all(nzchar(evidence$source_locator)))
  data.frame(observation_id = paste(item_name, evidence$source_record, sep = ":"),
             source_record = evidence$source_record, data_role = "primary",
             study_taxa = evidence$study_taxa, from_as_reported = evidence$source_from,
             to_as_reported = evidence$source_to, measure = evidence$feature,
             value_as_reported = evidence$observed, sample_and_observation_level = evidence$sample,
             source_wording = evidence$source_wording, source_location = evidence$source_locator,
             source_url = evidence$source_url, stringsAsFactors = FALSE)
}
