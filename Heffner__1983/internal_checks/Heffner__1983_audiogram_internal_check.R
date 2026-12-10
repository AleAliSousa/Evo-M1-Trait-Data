## Heffner__1983_audiogram_internal_check.R -- the paper checked against itself (build HOWTO sec. 7b)
##
## Compares the digitised audiograms of Fig. 3 (printed p. 314; the item's frozen constructed snapshot,
## via the built analysis CSV) with values stated in the text of the paper, typed below with their
## locus (constants, not data):
##   - printed p. 313, Results: "at a level of 60 dB (SPL) the audiograms range from 67 Hz to 45 kHz" ->
##     (a) the 60-dB low-frequency crossing of the MEAN audiogram (mean of the four dogs at each shared
##     tick frequency, interpolated linearly in log2 frequency) against 67 Hz;
##     (b) the mean of the four dogs' individual 60-dB high-frequency crossings (each interpolated on
##     its last segment) against 45 kHz;
##   - printed p. 313: the audiograms reach their "best sensitivity at about 8 kHz" -> the frequency of
##     the mean audiogram's minimum.
## The digitised values are readings of a printed figure (1-2 dB), so every check has a tolerance;
## observed = digitised, printed = stated in the text. The per-dog 60-dB crossings are also checked
## against Table 1's printed actual cutoffs inside the item reader itself.
## Only reads; never writes a snapshot, CSV or TSV; never changes a value. Writes
## internal_checks/Heffner__1983_audiogram_internal_check.csv (one row per check).

.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
  stop("Run with Rscript file.R, or source() the saved file.", call. = FALSE)
})
check_dir <- dirname(.sp)
folder    <- dirname(check_dir)                                          # the paper folder
item_name <- sub("_internal_check$", "", tools::file_path_sans_ext(basename(.sp)))
d <- read.csv(file.path(folder, paste0(item_name, ".csv")), check.names = FALSE, stringsAsFactors = FALSE)
stopifnot(nrow(d) == 46L)

cross60 <- function(freq, thr, level = 60) {
  ## first 60-dB crossing from the low end and from the high end, linear in log2 frequency
  o <- order(freq); freq <- freq[o]; thr <- thr[o]
  seg <- function(i) if (length(i) == 0 || is.na(i)) NA_real_ else freq[i] * 2^((level - thr[i]) * log2(freq[i + 1] / freq[i]) / (thr[i + 1] - thr[i]))
  low_c  <- which(thr[-length(thr)] > level & thr[-1] <= level)
  high_c <- which(thr[-length(thr)] < level & thr[-1] >= level)
  c(low = seg(if (length(low_c)) low_c[1] else NA_integer_),
    high = seg(if (length(high_c)) max(high_c) else NA_integer_))
}

## mean audiogram over the shared tick frequencies
ticks <- c(0.063, 0.125, 0.25, 0.5, 1, 2, 4, 8, 16, 32)
mean_thr <- sapply(ticks, function(f) mean(d$threshold_dB_SPL[d$frequency_kHz == f]))
mean_low <- cross60(ticks, mean_thr)["low"] * 1000          # Hz

## individual high-frequency crossings, then their mean
dogs <- c("dog A", "dog B", "dog C", "dog E")
highs <- sapply(dogs, function(dg) {
  dd <- d[d$animal_id == dg, ]
  unname(cross60(dd$frequency_kHz, dd$threshold_dB_SPL)["high"])
})
mean_high <- mean(highs)                                    # kHz

best_f <- ticks[which.min(mean_thr)]                        # kHz

checks <- data.frame(
  check_id = c("60-dB low limit of mean audiogram (Hz)",
               "60-dB high limit, mean of the four dogs (kHz)",
               "Frequency of best sensitivity of mean audiogram (kHz)"),
  basis = c("60-dB low-frequency limit of the mean audiogram (Hz)",
            "mean of the four individual 60-dB high-frequency crossings (kHz)",
            "frequency at which the mean audiogram reaches its minimum threshold (kHz)"),
  observed = c(round(unname(mean_low), 1), round(mean_high, 2), best_f * 1000),
  printed  = c(67, 45, 8000),
  tolerance = c(10, 2, 1),
  note = c("printed p. 313, Results: at 60 dB (SPL) the audiograms range from 67 Hz",
           "printed p. 313, Results: to 45 kHz",
           "printed p. 313: best sensitivity at about 8 kHz (observed and printed in Hz for this row)"),
  stringsAsFactors = FALSE, check.names = FALSE
)
checks$difference <- round(checks$observed - checks$printed, 2)
checks$status <- ifelse(abs(checks$difference) <= checks$tolerance, "pass", "FAIL")
checks <- checks[, c("check_id", "basis", "observed", "printed", "difference", "tolerance", "status", "note")]
write.csv(checks, file.path(check_dir, paste0(item_name, "_internal_check.csv")), row.names = FALSE)
print(checks)
if (any(checks$status != "pass")) warning("an internal check failed; see the check CSV")
message(sprintf("%s internal check: %d of %d pass", item_name, sum(checks$status == "pass"), nrow(checks)))
