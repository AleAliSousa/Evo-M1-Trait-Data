## Piguet_etal_2018_Table2.R -- frozen printed table -> analysis CSV + public TSV
##
## Piguet, O., Chareyron, L. J., Banta Lavenex, P., Amaral, D. G., & Lavenex, P. (2018).
## Stereological analysis of the rhesus monkey entorhinal cortex. Journal of Comparative
## Neurology, 526(13), 2115-2132. https://doi.org/10.1002/cne.24496
##
## TABLE 2: "Volume, neuron number and neuron soma size in the different layers of the seven
## subdivisions of the rhesus monkey entorhinal cortex". Mean, SD and % of 4 adult rhesus
## monkeys (2 male, 2 female; 5.3-9.4 years). Unilateral estimates: left hemisphere in two
## animals, right in the other two (Methods).
##
## SOURCE: the Wiley journal PDF in this folder ('Piguet-2018-Stereological analysis of the
## rhes.pdf', added by the owner 4 Dec 2026), Table 2 on printed p. 2124 (PDF p. 10).
## SNAPSHOT (4 Dec 2026): transcribed from that page's text layer, each cell placed by its printed
## column (word x-positions), in the printed layout: two header rows, the subdivision label once
## per block, the "All subdivisions" label on its own row, en dashes and blank cells as printed,
## thousands separators kept. Read as text; never edited here.
## The NIH author manuscript (PMC7304525) was read first; it differs only in typography and slips
## ("1" for layer I, "Eel" for Ecl, hyphens for dashes, a dash for Ec layer I neuron %): the
## journal version is the one transcribed.
## Kept as printed and handled below, each flagged:
##   * Elr layer II soma size is printed "1.915" (both versions): read as 1,915 um3 (corrections);
##   * Elc layer II neuron-number SD "593" (CV 1.6%) is kept as printed and flagged.
## Tables 3-4 relay rat and human numbers from other papers (secondary; not built). Their
## monkey values repeat this table and are used below as cross-checks.

## 0. PATHS --------------------------------------------------------
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or source() the saved file.", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))   # "Piguet_etal_2018_Table2"
base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})
snapshot_csv <- file.path(folder, paste0(item_name, "_snapshot.csv"))
final_csv    <- file.path(folder, paste0(item_name, ".csv"))
checks_csv   <- file.path(folder, "reference_tables", paste0(item_name, "_checks.csv"))
tsv_dir      <- if (!is.na(base)) file.path(base, "__Public", "comparative-data") else NA
invisible(Sys.setlocale("LC_CTYPE", "en_US.UTF-8"))
if (!file.exists(snapshot_csv)) stop("Frozen snapshot missing: re-transcribe Table 2 from the ",
  "journal PDF in this folder (printed p. 2124).", call. = FALSE)
dash <- "\u2013"                          # en dash = "not estimated" in the printed table

## 1. PACKAGES ------------------------------------------------------
library(readxl)

## 2. LOAD ----------------------------------------------------------
snap <- read.csv(snapshot_csv, header = FALSE, check.names = FALSE, stringsAsFactors = FALSE,
                 colClasses = "character", encoding = "UTF-8", na.strings = character(0))
stopifnot(ncol(snap) == 10L, nrow(snap) == 52L,
          identical(unname(unlist(snap[1, -9])),
                    c("", "", "Volume (mm3)", "", "", "Neuron number", "", "", "")),
          startsWith(snap[1, 9], "Neuron soma size ("),
          identical(unname(unlist(snap[2, ])),
                    c("", "", "Mean", "SD", "%", "Mean", "SD", "%", "Mean", "SD")))
body <- snap[-(1:2), ]
names(body) <- c("subdivision_as_printed", "layer_as_printed", "vol_mean", "vol_sd", "vol_pct",
                 "n_mean", "n_sd", "n_pct", "soma_mean", "soma_sd")
rownames(body) <- NULL

## the label is printed once per block: fill it down, then drop the "All subdivisions" heading row
for (i in seq_len(nrow(body))[-1])
  if (body$subdivision_as_printed[i] == "") body$subdivision_as_printed[i] <- body$subdivision_as_printed[i - 1]
heading <- body$layer_as_printed == ""
stopifnot(sum(heading) == 1L, body$subdivision_as_printed[heading] == "All subdivisions",
          all(unlist(body[heading, 3:10]) == ""))
body <- body[!heading, ]
block_layers <- list(
  Eo  = c("I", "II", "III", "V-VI", "Total"),
  Er  = c("I", "II", "III", "V", "VI", "Total"),
  Ei  = c("I", "II", "III", "IV", "V", "VI", "Total"),
  Elr = c("I", "II", "III", "V", "VI", "Total"),
  Elc = c("I", "II", "III", "V", "VI", "Total"),
  Ec  = c("I", "II", "III", "V", "VI", "Total"),
  Ecl = c("I", "II", "III", "V", "VI", "Total"),
  "All subdivisions" = c("I", "II", "III", "IV", "V", "VI", "Total"))
stopifnot(identical(unique(body$subdivision_as_printed), names(block_layers)),
          identical(unname(split(body$layer_as_printed,
                                 factor(body$subdivision_as_printed, levels = names(block_layers)))),
                    unname(block_layers)))

subdivision_code <- c(Eo = "Eo", Er = "Er", Ei = "Ei", Elr = "Elr", Elc = "Elc", Ec = "Ec",
                      Ecl = "Ecl", "All subdivisions" = "all")
subdivision_name <- c(Eo = "olfactory field", Er = "rostral field", Ei = "intermediate field",
                      Elr = "lateral rostral field", Elc = "lateral caudal field",
                      Ec = "caudal field", Ecl = "caudal limiting field",
                      all = "entorhinal cortex, all seven subdivisions")
layer_code <- c(I = "I", II = "II", III = "III", IV = "IV", V = "V", VI = "VI",
                "V-VI" = "V-VI", Total = "all layers")
body$subdivision <- unname(subdivision_code[body$subdivision_as_printed])
body$layer       <- unname(layer_code[body$layer_as_printed])
body$src_row     <- seq_len(nrow(body))

not_given <- c("", dash)
num <- function(x) {                       # "40,137" -> 40137; dash and blank -> NA
  out <- rep(NA_real_, length(x))
  ok  <- !(x %in% not_given)
  out[ok] <- suppressWarnings(as.numeric(gsub(",", "", x[ok], fixed = TRUE)))
  if (anyNA(out[ok])) stop("Unreadable number(s) in the snapshot: ",
                           paste(x[ok][is.na(out[ok])], collapse = ", "), call. = FALSE)
  out
}

## 3. CLEAN (long: one row per printed mean) ------------------------
measures <- data.frame(
  key     = c("vol", "n", "soma"),
  measure = c("layer volume", "neuron number", "neuron soma volume"),
  unit    = c("mm3", "neurons", "um3"),
  method  = c(paste("Cavalieri: summed traced areas x 240 um section interval (one 60-um Nissl",
                    "section per 240 um); StereoInvestigator 9.0"),
              paste("optical fractionator on 60-um Nissl sections 240 um apart; 40 x 40 um frame,",
                    "5 um disector, 2 um guard zones, x100 oil; CE about 0.11 (Table 1)"),
              paste("nucleator (3 rays); about 291 neurons per layer per subdivision, sampled at",
                    "the fractionator counting sites")),
  stringsAsFactors = FALSE)

long <- do.call(rbind, lapply(seq_len(nrow(measures)), function(m) {
  k    <- measures$key[m]
  mtxt <- body[[paste0(k, "_mean")]]
  stxt <- body[[paste0(k, "_sd")]]
  ptxt <- if (k == "soma") rep("", nrow(body)) else body[[paste0(k, "_pct")]]
  keep <- !(mtxt %in% not_given)
  data.frame(src_row = body$src_row[keep], key = k,
             subdivision_as_printed = body$subdivision_as_printed[keep],
             subdivision = body$subdivision[keep],
             layer_as_printed = body$layer_as_printed[keep], layer = body$layer[keep],
             measure = measures$measure[m], unit = measures$unit[m],
             mean_as_printed = mtxt[keep], sd_as_printed = stxt[keep],
             percent_as_printed = ptxt[keep], method = measures$method[m],
             stringsAsFactors = FALSE)
}))
long <- long[order(long$src_row, match(long$key, measures$key)), ]
rownames(long) <- NULL
long$mean <- num(long$mean_as_printed)
long$sd   <- num(long$sd_as_printed)
long$percent_of_total <- num(long$percent_as_printed)
long$flag <- ""

## flagged correction: the snapshot and mean_as_printed keep the printed text
corrections <- data.frame(subdivision = "Elr", layer = "II", key = "soma", printed = "1.915",
  value = 1915, flag = paste("soma size printed '1.915' (journal version and PMC manuscript):",
  "decimal point for the thousands separator; read as 1,915 um3 (neighbouring Elr values 1,642-2,134)"),
  stringsAsFactors = FALSE)
for (i in seq_len(nrow(corrections))) {
  hit <- which(long$subdivision == corrections$subdivision[i] & long$layer == corrections$layer[i] &
               long$key == corrections$key[i])
  stopifnot(length(hit) == 1L, long$mean_as_printed[hit] == corrections$printed[i])
  long$mean[hit] <- corrections$value[i]
  long$flag[hit] <- corrections$flag[i]
}
## kept as printed, flagged only
watch <- data.frame(subdivision = "Elc", layer = "II", key = "n", sd_printed = "593",
  flag = paste("SD printed 593 in both versions (CV 1.6%; 9.9-24.0% in the other layer rows of",
  "the seven subdivisions); kept as printed"), stringsAsFactors = FALSE)
for (i in seq_len(nrow(watch))) {
  hit <- which(long$subdivision == watch$subdivision[i] & long$layer == watch$layer[i] &
               long$key == watch$key[i])
  stopifnot(length(hit) == 1L, long$sd_as_printed[hit] == watch$sd_printed[i])
  long$flag[hit] <- watch$flag[i]
}
long$row_type <- ifelse(long$subdivision == "all",
                        ifelse(long$layer == "all layers", "total", "layer_total"),
                        ifelse(long$layer == "all layers", "subtotal", "data"))

final.dataframe <- data.frame(
  record_id = sprintf("r%04d", seq_len(nrow(long))), row_type = long$row_type,
  species_as_published = "Macaca mulatta", Species = "Macaca mulatta",
  n_animals = 4L, sex = "2 male, 2 female", age_years = "5.3-9.4",
  hemisphere = "one per animal (left in 2, right in 2); unilateral values",
  region = "entorhinal cortex",
  subdivision_as_printed = long$subdivision_as_printed, subdivision = long$subdivision,
  subdivision_name = unname(subdivision_name[long$subdivision]),
  layer_as_printed = long$layer_as_printed, layer = long$layer,
  measure = long$measure, unit = long$unit, summary = "mean and SD of 4 animals",
  mean = long$mean, sd = long$sd, percent_of_total = long$percent_of_total,
  mean_as_printed = long$mean_as_printed, sd_as_printed = long$sd_as_printed,
  percent_as_printed = long$percent_as_printed, flag = long$flag, method = long$method,
  data_role = "primary", source_location = "Table 2, printed p. 2124",
  stringsAsFactors = FALSE)

## 4. CHECKS (printed values are never changed by a check) ----------
ck <- list()
add <- function(id, basis, obs, exp, tol, note = "") ck[[length(ck) + 1]] <<- data.frame(
  check_id = id, basis = basis, observed = round(obs, 6), expected = exp,
  difference = round(obs - exp, 6), tolerance = tol,
  status = ifelse(abs(obs - exp) <= tol + 1e-9, "pass", "mismatch"), note = note,
  stringsAsFactors = FALSE)
v <- function(s, l, k, what = "mean") {
  x <- long[long$subdivision == s & long$layer == l & long$key == k, what]
  stopifnot(length(x) == 1L)
  x
}
subs   <- c("Eo", "Er", "Ei", "Elr", "Elc", "Ec", "Ecl")
blocks <- c(subs, "all")

## 4a. layers add up to the printed Total (volume, neuron number)
for (s in blocks) for (k in c("vol", "n")) {
  x   <- long[long$subdivision == s & long$key == k & long$layer != "all layers", ]
  tol <- if (k == "vol") 0.005 * (nrow(x) + 1) else 0.5 * (nrow(x) + 1)
  add(paste("sum", k, s), "layers vs printed Total (in-table relation)", sum(x$mean),
      v(s, "all layers", k), tol, "half a unit of the last printed digit per summed value")
}
## 4b. printed % = 100 x layer / Total, and the % column adds up to 100
for (s in blocks) for (k in c("vol", "n")) {
  x   <- long[long$subdivision == s & long$key == k & long$layer != "all layers", ]
  tot <- v(s, "all layers", k)
  for (j in seq_len(nrow(x)))
    add(paste("pct", k, s, x$layer[j]), "printed % vs 100 x mean / Total (in-table relation)",
        x$percent_of_total[j], round(100 * x$mean[j] / tot, 1), 0.25,
        "the printed % may average per-animal percentages")
  add(paste("pct_sum", k, s), "printed % column adds up to 100", sum(x$percent_of_total), 100,
      0.05 * nrow(x) + 0.001, "rounding of the printed %")
}
## 4c. "All subdivisions" = sum of the seven subdivisions (Eo V-VI counted under V)
for (k in c("vol", "n")) {
  for (l in unique(long$layer[long$subdivision == "all" & long$key == k])) {
    x   <- long[long$subdivision %in% subs & long$key == k &
                long$layer %in% (if (l == "V") c("V", "V-VI") else l), ]
    tol <- if (k == "vol") 0.005 * (nrow(x) + 1) else 0.5 * (nrow(x) + 1)
    add(paste("all", k, l), "sum over the 7 subdivisions vs printed All subdivisions",
        sum(x$mean), v("all", l, k), tol,
        if (l == "V") "Eo prints V-VI as one layer; counted under V, as the printed All row does" else "")
  }
}
## 4d. Results text (whole-% and "about" statements, computed from the table means)
tot_v <- v("all", "all layers", "vol")
tot_n <- v("all", "all layers", "n")
text_vol_share <- c(Eo = 11, Er = 15, Elr = 7, Ei = 28, Elc = 6, Ec = 17, Ecl = 16)
for (s in names(text_vol_share))
  add(paste("text vol share", s), "Results: subdivision % of the entorhinal volume (whole %)",
      round(100 * v(s, "all layers", "vol") / tot_v), text_vol_share[[s]], 0)
text_n_share <- c(Eo = 11, Er = 14, Elr = 6, Ei = 30, Elc = 6, Ec = 16, Ecl = 15)
for (s in names(text_n_share))
  add(paste("text neuron share", s), "Results: subdivision % of entorhinal neurons (whole %)",
      round(100 * v(s, "all layers", "n") / tot_n), text_n_share[[s]], 0,
      if (s == "Ecl") "the text prints 'Elc' twice; the second (15%) is Ecl" else "")
add("text layer III share all", "Results: layer III holds almost half (46%) of all neurons (whole %)",
    round(100 * v("all", "III", "n") / tot_n), 46, 0)
for (s in c("Eo", "Er"))
  add(paste("text layer III share", s), "Results: layer III share of neurons, Eo 74% and Er 56% (whole %)",
      round(100 * v(s, "III", "n") / v(s, "all layers", "n")), c(Eo = 74, Er = 56)[[s]], 0)
for (s in c("Ei", "Elr", "Elc", "Ec", "Ecl"))
  add(paste("text layer III share", s),
      "Results: layer III share 38-42% in the other subdivisions (whole %; midpoint +/- half-range)",
      round(100 * v(s, "III", "n") / v(s, "all layers", "n")), 40, 2)
for (s in c("Eo", "Er"))
  add(paste("text layer II share", s), "Results: layer II share 10% in Eo and Er (whole %)",
      round(100 * v(s, "II", "n") / v(s, "all layers", "n")), 10, 0)
for (s in c("Ei", "Elr", "Elc", "Ec", "Ecl"))
  add(paste("text layer II share", s),
      "Results: layer II share 13-21% in the other subdivisions (whole %; midpoint +/- half-range)",
      round(100 * v(s, "II", "n") / v(s, "all layers", "n")), 17, 4)
add("text layer I vol Eo", "Results: layer I is 7.5% of the Eo volume",
    v("Eo", "I", "vol", "percent_of_total"), 7.5, 0)
add("text layer I vol Er", "Results: layer I is 9.2% of the Er volume",
    v("Er", "I", "vol", "percent_of_total"), 9.2, 0)
for (s in c("Ei", "Elr", "Elc", "Ec", "Ecl"))
  add(paste("text layer I vol", s),
      "Results: layer I is 14.5-18.6% of the volume of the other subdivisions (midpoint +/- half-range)",
      v(s, "I", "vol", "percent_of_total"), 16.55, 2.05)
add("text layer III vol Eo", "Results: layer III is 67.1% of the Eo volume",
    v("Eo", "III", "vol", "percent_of_total"), 67.1, 0)
add("text layer III vol Er", "Results: layer III is 50.9% of the Er volume",
    v("Er", "III", "vol", "percent_of_total"), 50.9, 0)
for (s in c("Ei", "Elr", "Elc", "Ec", "Ecl"))
  add(paste("text layer III vol", s),
      "Results: layer III is 33.0-37.2% of the volume of the other subdivisions (midpoint +/- half-range)",
      v(s, "III", "vol", "percent_of_total"), 35.1, 2.1)
sup_deep <- function(s) {                # (II + III) / (V + VI); Eo prints V-VI as one layer
  deep <- if (s == "Eo") v(s, "V-VI", "n") else v(s, "V", "n") + v(s, "VI", "n")
  (v(s, "II", "n") + v(s, "III", "n")) / deep
}
add("text sup/deep Eo", "Results: about five times more neurons in layers II-III than in V-VI in Eo",
    sup_deep("Eo"), 5, 0.5)
add("text sup/deep Er", "Results: about two times more in Er", sup_deep("Er"), 2, 0.5)
add("text sup/deep others", "Results: about 25% more on average in the other five subdivisions (mean of the five ratios)",
    mean(sapply(c("Ei", "Elr", "Elc", "Ec", "Ecl"), sup_deep)), 1.25, 0.05)
iii_ii <- function(s) v(s, "III", "n") / v(s, "II", "n")
add("text III/II Eo", "Results: about 7.5 times more layer III than layer II neurons in Eo",
    iii_ii("Eo"), 7.5, 0.5)
add("text III/II Er", "Results: about six times in Er", iii_ii("Er"), 6, 0.5)
add("text III/II Ei", "Results: about three times in Ei", iii_ii("Ei"), 3, 0.5)
for (s in c("Elr", "Elc", "Ec", "Ecl"))
  add(paste("text III/II", s),
      "Results: between 2 and 2.5 times in the remaining subdivisions (midpoint +/- half-range)",
      iii_ii(s), 2.25, 0.25,
      "ratio of the printed means; the paper's Figure 5b may average per-animal ratios")
## 4e. Tables 3 and 4 print the monkey values of this table
deep_all <- v("all", "V", "n") + v("all", "VI", "n")
add("t3 monkey II mean", "Table 3/4 monkey layer II", v("all", "II", "n"), 499784, 0)
add("t3 monkey II sd", "Table 3 monkey layer II SD", v("all", "II", "n", "sd"), 64505, 0)
add("t3 monkey III mean", "Table 3/4 monkey layer III", v("all", "III", "n"), 1621012, 0)
add("t3 monkey III sd", "Table 3 monkey layer III SD", v("all", "III", "n", "sd"), 102823, 0)
add("t3 monkey V+VI mean", "Table 3/4 monkey layers V+VI (= V + VI here)", deep_all, 1411615, 0)
add("t3 monkey total mean", "Table 3/4 monkey, all layers", v("all", "all layers", "n"), 3532411, 0)
add("t3 monkey total sd", "Table 3 monkey, all layers SD", v("all", "all layers", "n", "sd"), 252997, 0)
add("t4 monkey (II+III)/(V+VI)", "Table 4 monkey ratio (2 decimals)",
    round((v("all", "II", "n") + v("all", "III", "n")) / deep_all, 2), 1.50, 0)
add("t4 monkey III/II", "Table 4 monkey ratio (2 decimals)",
    round(v("all", "III", "n") / v("all", "II", "n"), 2), 3.24, 0)
checks <- do.call(rbind, ck)
if (any(checks$status != "pass")) warning(sum(checks$status != "pass"),
  " check(s) mismatch; printed values kept (see ", basename(checks_csv), ").", call. = FALSE)
cat("Checks:", sum(checks$status == "pass"), "pass /", nrow(checks), "\n")

## 5. WRITE CSV + CHECKS + PUBLIC TSV ----------------------------------
write.csv(final.dataframe, final_csv, row.names = FALSE, na = "", fileEncoding = "UTF-8")
dir.create(dirname(checks_csv), showWarnings = FALSE)
write.csv(checks, checks_csv, row.names = FALSE, na = "", fileEncoding = "UTF-8")
if (!is.na(tsv_dir) && dir.exists(tsv_dir)) {
  filecodes    <- read_excel(file.path(base, "__ReadMe.xlsx"), sheet = "Sheet1")
  item_encoded <- filecodes$`Item encoded`[match(item_name, filecodes$`Item name`)]
  if (length(item_encoded) != 1L || is.na(item_encoded) || !nzchar(item_encoded) ||
      grepl("_$|\\s", item_encoded))
    stop("No usable 'Item encoded' in __ReadMe.xlsx for ", item_name,
         " -- register it first (Piguet_etal_2018_registry_rows.csv).", call. = FALSE)
  write.table(final.dataframe, file.path(tsv_dir, paste0(item_encoded, ".tsv")),
              sep = "\t", row.names = FALSE, na = "", fileEncoding = "UTF-8")
} else warning("__Public not mounted; TSV not written -- copy later")
cat("Built", item_name, ":", nrow(final.dataframe), "rows x", ncol(final.dataframe), "cols\n")
