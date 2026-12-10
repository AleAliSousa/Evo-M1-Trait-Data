## Heffner__1983_audiogram.R -- build the analysis CSV for the audiograms of Heffner (1983), Fig. 3.
##
## Source: Heffner, H. E. (1983). Hearing in large and small dogs: Absolute thresholds and size of the
## tympanic membrane. Behavioral Neuroscience, 97(2), 310-318. DOI 10.1037/0735-7044.97.2.310.
## Figure 3 (printed p. 314; PDF p. 5) plots the behavioural audiograms of four individual domestic
## dogs as letter glyphs joined by lines: A, a 2-year-old female Chihuahua; B, a 4-year-old male
## Dachshund; C, a 2-year-old male Poodle; E, a Saint Bernard (2-year-old male in the Subjects text,
## printed p. 311; Table 1 gives its age as 1). A fifth dog, D (a 1-year-old male Pointer), was tested
## only for its high-frequency limit and has no audiogram; it appears in Heffner__1983_Table1 only.
## Thresholds are absolute thresholds for 500-ms tones in a two-choice procedure (printed pp. 311-313).
##
## This reader does NOT digitise. It consumes the frozen, hand-checked digitisation in
## Heffner__1983_audiogram_snapshot.csv (the item's frozen source; see the item README for the
## calibration, the glyph-location method and the digitisation-check image) and emits the tidy
## analysis CSV Heffner__1983_audiogram.csv. Provenance is per glyph: every point is this paper's own
## measurement on that dog, so every row is primary. Species-level dog hearing limits are also held
## second-hand in Heffner__1998_Table1 (Dog: 67 Hz-44 kHz, best sensitivity -1 dB at 8 kHz) and as
## single points sourced to this paper in Heffner_Heffner_1985_Figure6 and Koay_etal_1998_a_Figure6/7;
## those are summaries of these same curves, not duplicates of any row here (see the item README).
##
## Table checks stay in this reader as in-memory checks over the frozen snapshot values (build HOWTO
## sec. 7): point counts per dog, thresholds inside the plotted axis range, each dog's minimum in the
## 4-8 kHz best-sensitivity band, and the 60-dB high-frequency crossings against the actual cutoffs the
## paper prints in its Table 1 (typed in the check below as constants with their locus). The fuller
## comparison against the paper's text (the 67 Hz-45 kHz range statement and the Heffner 1998 averages)
## lives in internal_checks/Heffner__1983_audiogram_internal_check.R. Checks report via message() /
## warning(); nothing here writes a snapshot or changes a value.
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

snap <- read.csv(snap_file, check.names = FALSE, stringsAsFactors = FALSE)
stopifnot(all(snap$row_type == "data"), nrow(snap) == 46L)

dog_info <- list(
  A = list(breed = "Chihuahua",  sex = "female"),
  B = list(breed = "Dachshund",  sex = "male"),
  C = list(breed = "Poodle",     sex = "male"),
  E = list(breed = "St. Bernard", sex = "male")
)

## Reading precision per point, from the frozen digitisation (local curve slope at the glyph, with a
## 2 dB floor for touching glyphs and off-tick points; see the definitions file). Keyed by point_id.
precision <- c(
  P01 = 2, P02 = 2, P03 = 1, P04 = 2, P05 = 2, P06 = 1, P07 = 1, P08 = 1, P09 = 1, P10 = 2, P11 = 2,
  P12 = 2, P13 = 1, P14 = 1, P15 = 2, P16 = 2, P17 = 1, P18 = 1, P19 = 1, P20 = 1, P21 = 1, P22 = 2,
  P23 = 2, P24 = 1, P25 = 1, P26 = 1, P27 = 1, P28 = 1, P29 = 1, P30 = 1, P31 = 1, P32 = 1, P33 = 2,
  P34 = 2, P35 = 2, P36 = 1, P37 = 2, P38 = 1, P39 = 1, P40 = 2, P41 = 1, P42 = 1, P43 = 1, P44 = 1,
  P45 = 2, P46 = 2
)

rows <- vector("list", nrow(snap))
for (i in seq_len(nrow(snap))) {
  s <- snap[i, ]
  dog <- s$series_as_printed
  rows[[i]] <- data.frame(
    record_id              = sprintf("r%04d", i),
    row_type               = "data",
    species_as_published    = s$species_as_published,
    Species                = "Canis lupus familiaris",
    animal_id              = paste("dog", dog),
    strain_or_breed        = dog_info[[dog]]$breed,
    sex                    = dog_info[[dog]]$sex,
    frequency_kHz          = s$frequency_khz_nominal,
    frequency_Hz           = s$frequency_khz_nominal * 1000,
    frequency_basis        = s$frequency_basis,
    threshold_dB_SPL       = s$threshold_db_spl,
    threshold_as_digitised = s$threshold_db_spl,
    data_origin            = "digitised from published figure (primary)",
    reading_precision_dB   = unname(precision[s$point_id]),
    measure                = "auditory threshold (behavioural audiogram)",
    data_role              = "primary",
    source_location        = "Figure 3, printed p. 314",
    source_page_image      = "printed p. 314 (PDF p. 5)",
    snapshot_record_id     = s$record_id,
    source_title           = "Hearing in large and small dogs: Absolute thresholds and size of the tympanic membrane",
    source_authors         = "Heffner, H. E.",
    source_year            = 1983L,
    source_journal         = "Behavioral Neuroscience",
    source_volume_pages    = "97(2), 310-318",
    doi                    = "10.1037/0735-7044.97.2.310",
    dataset_url            = "",
    stringsAsFactors = FALSE, check.names = FALSE
  )
}
out <- do.call(rbind, rows)

## ---- in-memory table checks (frozen snapshot values; HOWTO sec. 7) --------------------------------
expected_n <- c(A = 11L, B = 11L, C = 12L, E = 12L)
for (d in names(expected_n)) {
  n_d <- sum(out$animal_id == paste("dog", d))
  if (n_d != expected_n[[d]])
    warning(sprintf("check: dog %s contributes %d points, expected %d", d, n_d, expected_n[[d]]))
}
message(sprintf("check: point counts per dog: %s",
                paste(sprintf("%s %d", names(expected_n),
                              sapply(names(expected_n), function(d) sum(out$animal_id == paste("dog", d)))),
                      collapse = ", ")))

if (any(out$threshold_dB_SPL < -10 | out$threshold_dB_SPL > 80))
  warning("check: a threshold falls outside the plotted axis range (-10 to 80 dB SPL)")

for (d in names(expected_n)) {
  dd <- out[out$animal_id == paste("dog", d), ]
  fmin <- dd$frequency_kHz[which.min(dd$threshold_dB_SPL)]
  if (!fmin %in% c(4, 8))
    warning(sprintf("check: dog %s minimum threshold is at %g kHz, outside the 4-8 kHz best-sensitivity band", d, fmin))
}
message("check: every dog's digitised minimum lies in the 4-8 kHz band (text, printed p. 313: best sensitivity at about 8 kHz)")

## 60-dB high-frequency crossings of the digitised curves (linear interpolation in log2 frequency on
## the last segment) against the actual cutoffs printed in Table 1 (printed p. 314): A 47, B 41,
## C 46, E 47 kHz. The author read the crossings from the drawn curves, so a few kHz of slack is
## expected; tolerance 3 kHz.
actual <- c(A = 47, B = 41, C = 46, E = 47)
for (d in names(actual)) {
  dd <- out[out$animal_id == paste("dog", d), ]
  dd <- dd[order(dd$frequency_kHz), ]
  n <- nrow(dd)
  x0 <- log2(dd$frequency_kHz[n - 1]); x1 <- log2(dd$frequency_kHz[n])
  y0 <- dd$threshold_dB_SPL[n - 1];     y1 <- dd$threshold_dB_SPL[n]
  cross <- 2^(x0 + (60 - y0) * (x1 - x0) / (y1 - y0))
  if (abs(cross - actual[[d]]) > 3)
    warning(sprintf("check: dog %s digitised 60-dB crossing %.1f kHz vs Table 1 actual %g kHz (tolerance 3)", d, cross, actual[[d]]))
  message(sprintf("check: dog %s digitised 60-dB high-frequency crossing %.1f kHz vs Table 1 actual %g kHz", d, cross, actual[[d]]))
}

write.csv(out, out_file, row.names = FALSE)
message(sprintf("%s: wrote %d rows (%d primary) to %s",
                item_name, nrow(out), sum(out$data_role == "primary"), basename(out_file)))
