## Kojima__1990_audiogram_internal_check.R — digitised values vs text-stated
## facts from Kojima 1990.
##
## Checks the built analysis CSV against the five quantitative statements in
## the paper's text (pp. 66-67). Writes
## Kojima__1990_audiogram_internal_check.csv next to this script.
## Run from the item folder:
##   source("internal_checks/Kojima__1990_audiogram_internal_check.R")
##   Kojima__1990_audiogram_internal_check(dir = ".")

Kojima__1990_audiogram_internal_check <- function(dir = ".") {
  csv_file <- file.path(dir, "Kojima__1990_audiogram.csv")
  out_file <- file.path(dir, "internal_checks",
                        "Kojima__1990_audiogram_internal_check.csv")
  d <- read.csv(csv_file, stringsAsFactors = FALSE)

  checks <- list()

  ## 1. Best frequency is 8 kHz for both chimpanzees (p. 66).
  for (subj in c("Pen", "Popo")) {
    sub <- d[d$series_as_printed == subj, ]
    best <- sub$frequency_kHz[which.min(sub$threshold_dB_SPL)]
    checks[[length(checks) + 1L]] <- data.frame(
      check = paste0("best frequency, ", subj),
      text_stated = "best frequency is 8 kHz (p. 66)",
      digitised = paste0("minimum ", min(sub$threshold_dB_SPL),
                         " dB at ", best, " kHz"),
      tolerance = "exact",
      result = if (best == 8) "pass" else "FAIL",
      stringsAsFactors = FALSE)
  }

  ## 2. 32-kHz tones were detected at 90 dB (p. 66): the digitised
  ##    thresholds must sit below that maximum stimulus.
  th32 <- d[d$frequency_kHz == 32, ]
  checks[[length(checks) + 1L]] <- data.frame(
    check = "32-kHz detection at 90 dB",
    text_stated = "chimpanzees could detect 32-kHz tones at 90 dB (p. 66); 90 dB was the maximum stimulus",
    digitised = paste0("digitised thresholds Pen ",
                       th32$threshold_dB_SPL[th32$series_as_printed == "Pen"],
                       " dB, Popo ",
                       th32$threshold_dB_SPL[th32$series_as_printed == "Popo"],
                       " dB, both below 90 dB"),
    tolerance = "digitised < 90 dB",
    result = if (all(th32$threshold_dB_SPL < 90)) "pass" else "FAIL",
    stringsAsFactors = FALSE)

  ## 3. 2-4 kHz loss of 10-20 dB (p. 66), measured against the 1-kHz
  ##    threshold; the text's range is a rounded summary, so +/-5 dB.
  for (subj in c("Pen", "Popo")) {
    sub <- d[d$series_as_printed == subj, ]
    t1 <- sub$threshold_dB_SPL[sub$frequency_kHz == 1]
    t2 <- sub$threshold_dB_SPL[sub$frequency_kHz == 2]
    t4 <- sub$threshold_dB_SPL[sub$frequency_kHz == 4]
    loss <- c(t2, t4) - t1
    checks[[length(checks) + 1L]] <- data.frame(
      check = paste0("2-4 kHz loss, ", subj),
      text_stated = "10- to 20-dB loss in auditory sensitivity to 2- to 4-kHz tones (p. 66)",
      digitised = paste0("elevations above the 1-kHz threshold: ",
                         round(loss[1], 1), " dB at 2 kHz, ",
                         round(loss[2], 1), " dB at 4 kHz"),
      tolerance = "10-20 dB +/- 5 dB (text is a rounded summary)",
      result = if (all(loss >= 5 & loss <= 25)) "pass" else "FAIL",
      stringsAsFactors = FALSE)
  }

  ## 4. Human most sensitive at 0.5-4 kHz, flat at about 3 dB (p. 66).
  sk <- d[d$series_as_printed == "S.K.", ]
  band <- sk[sk$frequency_kHz >= 0.5 & sk$frequency_kHz <= 4, ]
  checks[[length(checks) + 1L]] <- data.frame(
    check = "human most sensitive 0.5-4 kHz",
    text_stated = "the human subject was most sensitive to 0.5- to 4-kHz tones (p. 66)",
    digitised = paste0("minimum ", min(sk$threshold_dB_SPL),
                       " dB, in the 0.5-4 kHz band; band range ",
                       min(band$threshold_dB_SPL), "-",
                       max(band$threshold_dB_SPL), " dB"),
    tolerance = "minimum inside the band; band flat within 2 dB",
    result = if (min(sk$threshold_dB_SPL) == min(band$threshold_dB_SPL) &&
                max(band$threshold_dB_SPL) - min(band$threshold_dB_SPL) <= 2) "pass" else "FAIL",
    stringsAsFactors = FALSE)

  ## 5. Chimpanzees more sensitive than the human above 8 kHz and less
  ##    sensitive below 250 Hz (p. 66).
  hi <- d[d$frequency_kHz == 16, ]
  lo <- d[d$frequency_kHz == 0.125, ]
  checks[[length(checks) + 1L]] <- data.frame(
    check = "chimps more sensitive above 8 kHz",
    text_stated = "chimpanzees were more sensitive than the human to frequencies above 8 kHz (p. 66)",
    digitised = paste0("at 16 kHz: Pen ", hi$threshold_dB_SPL[hi$series_as_printed == "Pen"],
                       ", Popo ", hi$threshold_dB_SPL[hi$series_as_printed == "Popo"],
                       " vs S.K. ", hi$threshold_dB_SPL[hi$series_as_printed == "S.K."], " dB"),
    tolerance = "both chimp thresholds below the human threshold",
    result = if (all(hi$threshold_dB_SPL[hi$Species == "Pan troglodytes"] <
                     hi$threshold_dB_SPL[hi$Species == "Homo sapiens"])) "pass" else "FAIL",
    stringsAsFactors = FALSE)
  checks[[length(checks) + 1L]] <- data.frame(
    check = "chimps less sensitive below 250 Hz",
    text_stated = "chimpanzees were less sensitive than the human to frequencies below 250 Hz (p. 66)",
    digitised = paste0("at 0.125 kHz: Pen ", lo$threshold_dB_SPL[lo$series_as_printed == "Pen"],
                       ", Popo ", lo$threshold_dB_SPL[lo$series_as_printed == "Popo"],
                       " vs S.K. ", lo$threshold_dB_SPL[lo$series_as_printed == "S.K."], " dB"),
    tolerance = "both chimp thresholds above the human threshold",
    result = if (all(lo$threshold_dB_SPL[lo$Species == "Pan troglodytes"] >
                     lo$threshold_dB_SPL[lo$Species == "Homo sapiens"])) "pass" else "FAIL",
    stringsAsFactors = FALSE)

  res <- do.call(rbind, checks)
  dir.create(dirname(out_file), showWarnings = FALSE, recursive = TRUE)
  write.csv(res, out_file, row.names = FALSE, na = "")
  message("internal checks: ", sum(res$result == "pass"), " pass, ",
          sum(res$result != "pass"), " fail (of ", nrow(res), ")")
  print(res)
  invisible(res)
}
