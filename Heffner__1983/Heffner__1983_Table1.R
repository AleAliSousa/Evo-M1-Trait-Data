## Heffner__1983_Table1.R -- build the analysis CSV for Table 1 of Heffner (1983).
##
## Source: Heffner, H. E. (1983). Hearing in large and small dogs: Absolute thresholds and size of the
## tympanic membrane. Behavioral Neuroscience, 97(2), 310-318. DOI 10.1037/0735-7044.97.2.310.
## Table 1 (printed p. 314; PDF p. 5), "Descriptions of the Five Dogs, With Actual and Predicted
## High-Frequency Hearing Cutoffs", gives for each of the five dogs: breed, age (yr), maximum
## interaural time difference (maximum delta t, in microseconds; footnote a: maximum interaural
## distance measured around the head divided by the speed of sound in air), and the high-frequency
## hearing cutoff in kHz, predicted (footnote c: from the relation between interaural distance and
## high-frequency hearing) and actual (footnote b: highest frequency audible at 60 dB SPL).
##
## The table is built WHOLE (no partial tables): one analysis row per dog per printed measure, 20 rows.
## Age, maximum delta t and the actual cutoff are the paper's own measurements/observations on these
## dogs (primary). The predicted cutoff is not a measurement: the author computed it from the
## cross-species interaural-distance relation, so those five rows are carried flagged
## data_role = "derived statistic", following the Latimer__1938 difference-column precedent, and must
## not be pooled with measured cutoffs.
##
## Dog D (Pointer) was tested only for its high-frequency limit (Subjects, printed p. 311) and has no
## audiogram in Fig. 3; its Table 1 row set is its only hearing data in the paper.
##
## One inconsistency inside the paper, kept as printed in each place: the Subjects text (printed
## p. 311) describes the Saint Bernard as a 2-year-old male; Table 1 prints its age as 1. The Age rows
## carry the table's values; the discrepancy is flagged in the item README and in the snapshot.
##
## This reader does NOT transcribe. It consumes the frozen transcription in
## Heffner__1983_Table1_snapshot.csv (the item's frozen source) and emits the tidy analysis CSV
## Heffner__1983_Table1.csv. Table checks stay in this reader as in-memory checks over the frozen
## snapshot values (build HOWTO sec. 7): whole-table shape, monotone increase of maximum delta t with
## dog size order A-E, actual cutoffs inside the 41-47 kHz band the text states (printed p. 313:
## "the high-frequency cutoffs ... ranged from 41 to 47 kHz"), and every predicted cutoff below its
## actual (the paper's point: interaural distance underpredicts these dogs' cutoffs). Checks report
## via message() / warning(); nothing here writes a snapshot or changes a value.
##
## To register the item: add the rows of Heffner__1983_registry_rows.csv to __ReadMe.xlsx, build the
## public TSV with the standard release step, and then validate_dataset_item() against the built files.

.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and Source (save first).", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- sub("[.]R$", "", basename(.sp))
snap_file <- file.path(folder, paste0(item_name, "_snapshot.csv"))
out_file  <- file.path(folder, paste0(item_name, ".csv"))

## The frozen snapshot is a verbatim transcription (title line, header line, five dog rows, three
## footnote lines). Read it raw and pick out the five dog rows.
raw <- readLines(snap_file, warn = FALSE, encoding = "UTF-8")
dog_lines <- grep("^[A-E],", raw, value = TRUE)
stopifnot(length(dog_lines) == 5L)
tab <- read.csv(text = c("Dog,Breed,Age,MaxDeltaT,Predicted,Actual", dog_lines),
                check.names = FALSE, stringsAsFactors = FALSE)
stopifnot(identical(tab$Dog, c("A", "B", "C", "D", "E")))

sex <- c(A = "female", B = "male", C = "male", D = "male", E = "male")  # Subjects, printed p. 311

measures <- list(
  list(code = "AgeAtTesting_years",                     col = "Age",       unit = "years",
       label = "age at testing",                          role = "primary"),
  list(code = "MaxInterauralTimeDifference_usec",       col = "MaxDeltaT", unit = "microseconds",
       label = "maximum interaural time difference (maximum delta t)", role = "primary"),
  list(code = "HighFrequencyHearingCutoffPredicted_kHz", col = "Predicted", unit = "kHz",
       label = "high-frequency hearing cutoff predicted from interaural distance", role = "derived statistic"),
  list(code = "HighFrequencyHearingCutoffActual_kHz",   col = "Actual",    unit = "kHz",
       label = "high-frequency hearing cutoff (highest frequency audible at 60 dB SPL)", role = "primary")
)

rows <- list(); k <- 0L
for (i in seq_len(nrow(tab))) {
  for (m in measures) {
    k <- k + 1L
    rows[[k]] <- data.frame(
      record_id           = sprintf("r%04d", k),
      row_type            = "data",
      species_as_published = "Dog",
      Species             = "Canis lupus familiaris",
      animal_id           = paste("dog", tab$Dog[i]),
      strain_or_breed     = tab$Breed[i],
      sex                 = unname(sex[tab$Dog[i]]),
      measure             = m$code,
      value               = tab[[m$col]][i],
      value_as_printed    = as.character(tab[[m$col]][i]),
      unit                = m$unit,
      data_role           = m$role,
      source_location     = "Table 1, printed p. 314",
      source_page_image   = "printed p. 314 (PDF p. 5)",
      snapshot_record_id  = sprintf("r%04d", i),
      source_title        = "Hearing in large and small dogs: Absolute thresholds and size of the tympanic membrane",
      source_authors      = "Heffner, H. E.",
      source_year         = 1983L,
      source_journal      = "Behavioral Neuroscience",
      source_volume_pages = "97(2), 310-318",
      doi                 = "10.1037/0735-7044.97.2.310",
      dataset_url         = "",
      stringsAsFactors = FALSE, check.names = FALSE
    )
  }
}
out <- do.call(rbind, rows)

## ---- in-memory table checks (frozen snapshot values; HOWTO sec. 7) --------------------------------
if (nrow(out) != 20L) warning(sprintf("check: %d analysis rows, expected 20 (5 dogs x 4 measures)", nrow(out)))
if (any(diff(tab$MaxDeltaT) <= 0))
  warning("check: maximum delta t does not increase monotonically from dog A to dog E")
message(sprintf("check: maximum delta t increases A-E (%s microseconds)", paste(tab$MaxDeltaT, collapse = " < ")))
if (any(tab$Actual < 41 | tab$Actual > 47))
  warning("check: an actual cutoff falls outside the 41-47 kHz band stated in the text (printed p. 313)")
message(sprintf("check: actual cutoffs %s kHz, inside the 41-47 kHz band stated in the text", paste(tab$Actual, collapse = ", ")))
if (any(tab$Predicted >= tab$Actual))
  warning("check: a predicted cutoff is not below its actual cutoff")
message("check: every predicted cutoff is below its actual (interaural distance underpredicts these dogs' high-frequency hearing)")

write.csv(out, out_file, row.names = FALSE)
message(sprintf("%s: wrote %d rows (%d primary, %d derived statistic) to %s",
                item_name, nrow(out), sum(out$data_role == "primary"),
                sum(out$data_role == "derived statistic"), basename(out_file)))
