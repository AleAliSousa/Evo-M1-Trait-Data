## Heffner_Masterton_1980_Figure3_internal_check.R -- the paper checked against itself (build HOWTO sec. 7b)
##
## Compares the digitised letters of Fig. 3 (audiograms of three feral house mice, letters A, B and C; printed p. 1588;
## the item's frozen constructed snapshot) with values stated in the text of the paper, typed below with their locus (constants, not data):
##   - p. 1588: "With thresholds at 16 kHz ranging from -7 to -11 dB SPL" -> lowest and highest letter at 16 kHz;
##   - p. 1588: "Mice A and B responded to 91 kHz at 58 dB SPL" -> letters A and B at 91 kHz;
##   - p. 1588: "mouse C could barely respond reliably to 2 kHz at a level of 70 dB SPL" -> letter C at 2 kHz (the
##     query-marked point).
## The digitised values are readings of a printed figure (about +/-1 dB), so every check has a tolerance (unchanged
## from the former check block of the item reader); observed = digitised, printed = stated in the text.
## Only reads; never writes a snapshot, CSV or TSV; never changes a value. Writes
## internal_checks/Heffner_Masterton_1980_Figure3_internal_check.csv (one row per check).
##
## Outputs of 2026-12-05 were written by a Python mirror of this script (R run 2026-12-05: outputs byte-identical).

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
check_dir <- dirname(.sp)
folder    <- dirname(check_dir)                                          # the paper folder
item_name <- sub("_internal_check$", "", tools::file_path_sans_ext(basename(.sp)))

## ---- 1. Fig. 3 (the item's own snapshot): one row per printed letter ----
snap <- read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), check.names = FALSE, stringsAsFactors = FALSE,
                 colClasses = "character", encoding = "UTF-8")
stopifnot(nrow(snap) == 20L, all(snap$row_type == "data"), !anyDuplicated(snap$point_id))
pts <- data.frame(series_as_printed = snap$series_as_printed, frequency_kHz = as.numeric(snap$frequency_khz_nominal),
                  threshold_dB_SPL = as.numeric(snap$threshold_db_spl), stringsAsFactors = FALSE)
stopifnot(!anyNA(pts$frequency_kHz), !anyNA(pts$threshold_dB_SPL))
pts$data_role <- ifelse(pts$series_as_printed == "W", "secondary", "primary")   # Webster & Webster letters (W)
mean_curve <- aggregate(threshold_dB_SPL ~ frequency_kHz, data = pts[pts$data_role == "primary", ], FUN = mean)
limit60 <- function(mc, side) {
  mc <- mc[order(mc$frequency_kHz), ]
  y <- mc$threshold_dB_SPL; x <- log2(mc$frequency_kHz)
  i <- if (side == "low") which(y[-length(y)] >= 60 & y[-1] < 60)[1] else rev(which(y[-length(y)] < 60 & y[-1] >= 60))[1]
  if (is.na(i)) return(NA_real_)
  2^(x[i] + (60 - y[i]) * (x[i + 1] - x[i]) / (y[i + 1] - y[i]))
}
pick <- function(f, a = NULL) {
  r <- pts[abs(pts$frequency_kHz - f) < 1e-9, ]
  if (!is.null(a)) r <- r[r$series_as_printed %in% a, ]
  r$threshold_dB_SPL
}

## ---- 2. Text of the paper (printed p. 1588) ----
stated_16kHz_lowest  <- -11        # "thresholds at 16 kHz ranging from -7 to -11 dB SPL"
stated_16kHz_highest <- -7
stated_91kHz_dB      <- 58         # "Mice A and B responded to 91 kHz at 58 dB SPL"
stated_2kHz_C_dB     <- 70         # "mouse C could barely respond reliably to 2 kHz at a level of 70 dB SPL"

## ---- 3. Checks (same rule as the former reader block: pass if |digitised - stated| <= tolerance) ----
tc <- list()
add_check <- function(check_id, basis, observed, printed, tolerance, note = "") {
  if (length(observed) != 1L) observed <- NA_real_                       # letter missing or not unique
  tc[[length(tc) + 1L]] <<- data.frame(check_id = check_id, basis = basis, observed = observed, printed = printed,
    difference = round(observed - printed, 6), tolerance = tolerance,
    status = ifelse(is.na(observed), "not_evaluable", ifelse(abs(observed - printed) <= tolerance, "pass", "mismatch")),
    note = note, stringsAsFactors = FALSE)
}
add_check("16 kHz lowest", "16-kHz thresholds lie between -11 and -7 dB SPL: lowest", min(pick(16)), stated_16kHz_lowest, 1,
          "p. 1588: thresholds at 16 kHz ranging from -7 to -11 dB SPL")
add_check("16 kHz highest", "16-kHz thresholds lie between -11 and -7 dB SPL: highest", max(pick(16)), stated_16kHz_highest, 1,
          "p. 1588: thresholds at 16 kHz ranging from -7 to -11 dB SPL")
for (a in c("A", "B"))
  add_check(paste("91 kHz", a), paste0("Mice A and B at 91 kHz (dB SPL): ", a), pick(91, a), stated_91kHz_dB, 2,
            "p. 1588: Mice A and B responded to 91 kHz at 58 dB SPL")
add_check("2 kHz C", "Mouse C at 2 kHz (dB SPL; query-marked point)", pick(2, "C"), stated_2kHz_C_dB, 2,
          "p. 1588: mouse C could barely respond reliably to 2 kHz at a level of 70 dB SPL")

internal_check <- do.call(rbind, tc)
write.csv(internal_check, file.path(check_dir, paste0(item_name, "_internal_check.csv")), row.names = FALSE, na = "",
          fileEncoding = "UTF-8")
if (any(internal_check$status == "mismatch"))
  warning(sum(internal_check$status == "mismatch"), " internal check(s) did not pass -- values kept as printed", call. = FALSE)
message(item_name, " internal check: ", paste(names(table(internal_check$status)), table(internal_check$status),
                                              sep = " = ", collapse = ", "))
