## Piguet_etal_2018_Table2_internal_check.R -- the paper checked against itself (build HOWTO sec. 7b)
##
## Compares Table 2 (printed p. 2124; the item's frozen snapshot Piguet_etal_2018_Table2_snapshot.csv) with
## values the same paper prints elsewhere, typed below with their locus (constants, not data):
##   - Results 3.4.1 "Volumes of different layers and subdivisions" (printed p. 2126): each subdivision's share
##     of the entorhinal volume and the layer I and layer III shares of each subdivision's volume;
##   - Results 3.4.2 "Neuron numbers in different layers and subdivisions" (pp. 2126-2127): each subdivision's
##     share of the neurons, the layer II and layer III shares, the superficial/deep and layer III/II ratios;
##   - Table 3 (p. 2127, row "Monkey EC") and Table 4 (p. 2129, column "Monkey"): the monkey layer II, III,
##     V + VI and all-layer neuron numbers with SDs, and the (II + III)/(V + VI) and III/II ratios.
## The text statements are tested on the printed Table 2 means and percentages (whole % where the text gives
## whole %; a printed range is tested as its midpoint +/- half-range).
## Only reads; never writes a snapshot, CSV or TSV; never changes a value. Writes
## internal_checks/Piguet_etal_2018_Table2_internal_check.csv (one row per check).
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

## ---- 1. Table 2 (the item's frozen snapshot), parsed as in Piguet_etal_2018_Table2.R ----
dash <- "\u2013"                          # en dash = "not estimated" in the printed table
snap <- read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), header = FALSE, check.names = FALSE,
                 stringsAsFactors = FALSE, colClasses = "character", encoding = "UTF-8", na.strings = character(0))
stopifnot(ncol(snap) == 10L, nrow(snap) == 52L,
          identical(unname(unlist(snap[2, ])), c("", "", "Mean", "SD", "%", "Mean", "SD", "%", "Mean", "SD")))
body <- snap[-(1:2), ]
names(body) <- c("subdivision_as_printed", "layer_as_printed", "vol_mean", "vol_sd", "vol_pct",
                 "n_mean", "n_sd", "n_pct", "soma_mean", "soma_sd")
rownames(body) <- NULL
## the label is printed once per block: fill it down, then drop the "All subdivisions" heading row
for (i in seq_len(nrow(body))[-1])
  if (body$subdivision_as_printed[i] == "") body$subdivision_as_printed[i] <- body$subdivision_as_printed[i - 1]
heading <- body$layer_as_printed == ""
stopifnot(sum(heading) == 1L, body$subdivision_as_printed[heading] == "All subdivisions")
body <- body[!heading, ]
subdivision_code <- c(Eo = "Eo", Er = "Er", Ei = "Ei", Elr = "Elr", Elc = "Elc", Ec = "Ec",
                      Ecl = "Ecl", "All subdivisions" = "all")
layer_code <- c(I = "I", II = "II", III = "III", IV = "IV", V = "V", VI = "VI",
                "V-VI" = "V-VI", Total = "all layers")
body$subdivision <- unname(subdivision_code[body$subdivision_as_printed])
body$layer       <- unname(layer_code[body$layer_as_printed])
stopifnot(!anyNA(body$subdivision), !anyNA(body$layer))
not_given <- c("", dash)
num <- function(x) {                       # "40,137" -> 40137; dash and blank -> NA
  out <- rep(NA_real_, length(x))
  ok  <- !(x %in% not_given)
  out[ok] <- suppressWarnings(as.numeric(gsub(",", "", x[ok], fixed = TRUE)))
  if (anyNA(out[ok])) stop("Unreadable number(s) in the snapshot: ",
                           paste(x[ok][is.na(out[ok])], collapse = ", "), call. = FALSE)
  out
}
## one row per printed mean of layer volume ("vol") and neuron number ("n"); soma size is not needed here
long <- do.call(rbind, lapply(c("vol", "n"), function(k) {
  mtxt <- body[[paste0(k, "_mean")]]
  keep <- !(mtxt %in% not_given)
  data.frame(key = k, subdivision = body$subdivision[keep], layer = body$layer[keep],
             mean = num(mtxt[keep]), sd = num(body[[paste0(k, "_sd")]][keep]),
             percent_of_total = num(body[[paste0(k, "_pct")]][keep]), stringsAsFactors = FALSE)
}))
v <- function(s, l, k, what = "mean") {
  x <- long[long$subdivision == s & long$layer == l & long$key == k, what]
  stopifnot(length(x) == 1L)
  x
}

## ---- 2. Values printed elsewhere in the paper (typed here; constants, not data) ----
## Results 3.4.1 "Volumes of different layers and subdivisions", printed p. 2126:
## "Area Eo represents 11% of the entire volume of the entorhinal cortex, Er 15%, Elr 7%, Ei 28%, Elc 6%, Ec 17%,
## and Ecl 16%"; layer I "only 7.5% of the volume of Eo", "9.2% of the volume of Er, but between 14.5% and 18.6%
## of the volume of all other subdivisions"; layer III "67.1% of the volume of Eo, and 50.9% of the volume of Er,
## but between 33.0% and 37.2% of the volume of all other subdivisions".
text_vol_share            <- c(Eo = 11, Er = 15, Elr = 7, Ei = 28, Elc = 6, Ec = 17, Ecl = 16)
text_layer_I_vol          <- c(Eo = 7.5, Er = 9.2)
text_layer_I_vol_others   <- c(mid = 16.55, half = 2.05)    # 14.5-18.6%
text_layer_III_vol        <- c(Eo = 67.1, Er = 50.9)
text_layer_III_vol_others <- c(mid = 35.1, half = 2.1)      # 33.0-37.2%
## Results 3.4.2 "Neuron numbers in different layers and subdivisions", printed p. 2126:
## "about 11% of all entorhinal neurons are located in area Eo, 14% in Er, 6% in Elr, 30% in Ei, 6% in Elc, 16% in
## Ec, and 15% in Elc" (the second "Elc" is Ecl); layer III neurons "represent almost half (46%) of all principal
## neurons"; "significantly higher in the rostral areas Eo (74%) and Er (56%)".
text_n_share              <- c(Eo = 11, Er = 14, Elr = 6, Ei = 30, Elc = 6, Ec = 16, Ecl = 15)
text_layer_III_share_all  <- 46
text_layer_III_share      <- c(Eo = 74, Er = 56)
## Results 3.4.2, printed p. 2127: layer III "between 38% and 42% of the number of neurons in the remaining
## subdivisions"; layer II "only 10% of neurons in areas Eo and Er", "between 13 and 21% in the other subdivisions";
## "about five times more neurons in the superficial layers than in the deep layers" (Eo), "about two times" (Er),
## "on average only about 25% more" (the other subdivisions); layer III vs layer II "about 7.5 times" (Eo), "about
## six times" (Er), "about three times" (Ei), "between 2 and 2.5 times" (the remaining subdivisions).
text_layer_III_share_others <- c(mid = 40, half = 2)        # 38-42%
text_layer_II_share         <- c(Eo = 10, Er = 10)
text_layer_II_share_others  <- c(mid = 17, half = 4)        # 13-21%
text_sup_deep               <- c(Eo = 5, Er = 2, others = 1.25)
text_iii_ii                 <- c(Eo = 7.5, Er = 6, Ei = 3)
text_iii_ii_others          <- c(mid = 2.25, half = 0.25)   # 2-2.5 times
## Table 3 (printed p. 2127), row "Monkey EC": Layer II mean and SD, Layer III mean and SD, Layer V + VI mean,
## All layers mean and SD (Table 4, p. 2129, column "Monkey", repeats the means).
t3_monkey <- c(II = 499784, II_sd = 64505, III = 1621012, III_sd = 102823, V_VI = 1411615,
               total = 3532411, total_sd = 252997)
## Table 4 (printed p. 2129), column "Monkey": rows "(II + III)/(V + VI)" and "III/II"
t4_monkey <- c(sup_deep = 1.50, iii_ii = 3.24)

## ---- 3. Checks ----
tc <- list()
add_check <- function(check_id, basis, observed, printed, tolerance, note = "")
  tc[[length(tc) + 1L]] <<- data.frame(check_id = check_id, basis = basis, observed = round(observed, 6),
    printed = printed, difference = round(observed - printed, 6), tolerance = tolerance,
    status = ifelse(abs(observed - printed) <= tolerance + 1e-9, "pass", "mismatch"), note = note,
    stringsAsFactors = FALSE)

## Results text (whole-% and "about" statements, computed from the table means)
tot_v <- v("all", "all layers", "vol")
tot_n <- v("all", "all layers", "n")
for (s in names(text_vol_share))
  add_check(paste("text vol share", s), "Results: subdivision % of the entorhinal volume (whole %)",
            round(100 * v(s, "all layers", "vol") / tot_v), text_vol_share[[s]], 0)
for (s in names(text_n_share))
  add_check(paste("text neuron share", s), "Results: subdivision % of entorhinal neurons (whole %)",
            round(100 * v(s, "all layers", "n") / tot_n), text_n_share[[s]], 0,
            if (s == "Ecl") "the text prints 'Elc' twice; the second (15%) is Ecl" else "")
add_check("text layer III share all", "Results: layer III holds almost half (46%) of all neurons (whole %)",
          round(100 * v("all", "III", "n") / tot_n), text_layer_III_share_all, 0)
for (s in c("Eo", "Er"))
  add_check(paste("text layer III share", s), "Results: layer III share of neurons, Eo 74% and Er 56% (whole %)",
            round(100 * v(s, "III", "n") / v(s, "all layers", "n")), text_layer_III_share[[s]], 0)
for (s in c("Ei", "Elr", "Elc", "Ec", "Ecl"))
  add_check(paste("text layer III share", s),
            "Results: layer III share 38-42% in the other subdivisions (whole %; midpoint +/- half-range)",
            round(100 * v(s, "III", "n") / v(s, "all layers", "n")), text_layer_III_share_others[["mid"]],
            text_layer_III_share_others[["half"]])
for (s in c("Eo", "Er"))
  add_check(paste("text layer II share", s), "Results: layer II share 10% in Eo and Er (whole %)",
            round(100 * v(s, "II", "n") / v(s, "all layers", "n")), text_layer_II_share[[s]], 0)
for (s in c("Ei", "Elr", "Elc", "Ec", "Ecl"))
  add_check(paste("text layer II share", s),
            "Results: layer II share 13-21% in the other subdivisions (whole %; midpoint +/- half-range)",
            round(100 * v(s, "II", "n") / v(s, "all layers", "n")), text_layer_II_share_others[["mid"]],
            text_layer_II_share_others[["half"]])
add_check("text layer I vol Eo", "Results: layer I is 7.5% of the Eo volume",
          v("Eo", "I", "vol", "percent_of_total"), text_layer_I_vol[["Eo"]], 0)
add_check("text layer I vol Er", "Results: layer I is 9.2% of the Er volume",
          v("Er", "I", "vol", "percent_of_total"), text_layer_I_vol[["Er"]], 0)
for (s in c("Ei", "Elr", "Elc", "Ec", "Ecl"))
  add_check(paste("text layer I vol", s),
            "Results: layer I is 14.5-18.6% of the volume of the other subdivisions (midpoint +/- half-range)",
            v(s, "I", "vol", "percent_of_total"), text_layer_I_vol_others[["mid"]], text_layer_I_vol_others[["half"]])
add_check("text layer III vol Eo", "Results: layer III is 67.1% of the Eo volume",
          v("Eo", "III", "vol", "percent_of_total"), text_layer_III_vol[["Eo"]], 0)
add_check("text layer III vol Er", "Results: layer III is 50.9% of the Er volume",
          v("Er", "III", "vol", "percent_of_total"), text_layer_III_vol[["Er"]], 0)
for (s in c("Ei", "Elr", "Elc", "Ec", "Ecl"))
  add_check(paste("text layer III vol", s),
            "Results: layer III is 33.0-37.2% of the volume of the other subdivisions (midpoint +/- half-range)",
            v(s, "III", "vol", "percent_of_total"), text_layer_III_vol_others[["mid"]],
            text_layer_III_vol_others[["half"]])
sup_deep <- function(s) {                # (II + III) / (V + VI); Eo prints V-VI as one layer
  deep <- if (s == "Eo") v(s, "V-VI", "n") else v(s, "V", "n") + v(s, "VI", "n")
  (v(s, "II", "n") + v(s, "III", "n")) / deep
}
add_check("text sup/deep Eo", "Results: about five times more neurons in layers II-III than in V-VI in Eo",
          sup_deep("Eo"), text_sup_deep[["Eo"]], 0.5)
add_check("text sup/deep Er", "Results: about two times more in Er", sup_deep("Er"), text_sup_deep[["Er"]], 0.5)
add_check("text sup/deep others", "Results: about 25% more on average in the other five subdivisions (mean of the five ratios)",
          mean(sapply(c("Ei", "Elr", "Elc", "Ec", "Ecl"), sup_deep)), text_sup_deep[["others"]], 0.05)
iii_ii <- function(s) v(s, "III", "n") / v(s, "II", "n")
add_check("text III/II Eo", "Results: about 7.5 times more layer III than layer II neurons in Eo",
          iii_ii("Eo"), text_iii_ii[["Eo"]], 0.5)
add_check("text III/II Er", "Results: about six times in Er", iii_ii("Er"), text_iii_ii[["Er"]], 0.5)
add_check("text III/II Ei", "Results: about three times in Ei", iii_ii("Ei"), text_iii_ii[["Ei"]], 0.5)
for (s in c("Elr", "Elc", "Ec", "Ecl"))
  add_check(paste("text III/II", s),
            "Results: between 2 and 2.5 times in the remaining subdivisions (midpoint +/- half-range)",
            iii_ii(s), text_iii_ii_others[["mid"]], text_iii_ii_others[["half"]],
            "ratio of the printed means; the paper's Figure 5b may average per-animal ratios")

## Tables 3 and 4 print the monkey values of this table
deep_all <- v("all", "V", "n") + v("all", "VI", "n")
add_check("t3 monkey II mean", "Table 3/4 monkey layer II", v("all", "II", "n"), t3_monkey[["II"]], 0)
add_check("t3 monkey II sd", "Table 3 monkey layer II SD", v("all", "II", "n", "sd"), t3_monkey[["II_sd"]], 0)
add_check("t3 monkey III mean", "Table 3/4 monkey layer III", v("all", "III", "n"), t3_monkey[["III"]], 0)
add_check("t3 monkey III sd", "Table 3 monkey layer III SD", v("all", "III", "n", "sd"), t3_monkey[["III_sd"]], 0)
add_check("t3 monkey V+VI mean", "Table 3/4 monkey layers V+VI (= V + VI here)", deep_all, t3_monkey[["V_VI"]], 0)
add_check("t3 monkey total mean", "Table 3/4 monkey, all layers", v("all", "all layers", "n"), t3_monkey[["total"]], 0)
add_check("t3 monkey total sd", "Table 3 monkey, all layers SD", v("all", "all layers", "n", "sd"),
          t3_monkey[["total_sd"]], 0)
add_check("t4 monkey (II+III)/(V+VI)", "Table 4 monkey ratio (2 decimals)",
          round((v("all", "II", "n") + v("all", "III", "n")) / deep_all, 2), t4_monkey[["sup_deep"]], 0)
add_check("t4 monkey III/II", "Table 4 monkey ratio (2 decimals)",
          round(v("all", "III", "n") / v("all", "II", "n"), 2), t4_monkey[["iii_ii"]], 0)

internal_check <- do.call(rbind, tc)
write.csv(internal_check, file.path(check_dir, paste0(item_name, "_internal_check.csv")), row.names = FALSE, na = "",
          fileEncoding = "UTF-8")
if (any(internal_check$status == "mismatch"))
  warning(sum(internal_check$status == "mismatch"), " internal check(s) did not pass -- values kept as printed", call. = FALSE)
message(item_name, " internal check: ", paste(names(table(internal_check$status)), table(internal_check$status),
                                              sep = " = ", collapse = ", "))
