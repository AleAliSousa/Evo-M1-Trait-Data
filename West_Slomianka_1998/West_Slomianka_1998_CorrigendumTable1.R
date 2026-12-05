## West_Slomianka_1998_CorrigendumTable1.R -- frozen printed table -> analysis CSV + public TSV
##
## Article: West, M. J., & Slomianka, L. (1998). Total number of neurons in the layers of the
## human entorhinal cortex. Hippocampus, 8(1), 69-82.
## https://doi.org/10.1002/(SICI)1098-1063(1998)8:1<69::AID-HIPO7>3.0.CO;2-2
## Corrigendum: Hippocampus, 8(4), 426 (1998).
## https://doi.org/10.1002/(SICI)1098-1063(1998)8:4<426::AID-HIPO11>3.0.CO;2-2
##
## CORRIGENDUM TABLE 1: "Total Number of Neurons in Layers of Human Entorhinal Cortex (in
## Millions)" -- corrected optical-fractionator estimates for layers II, III, V, VI and their
## total in each of the five male donors (left EC), with group mean, CV and mean CE.
## The corrigendum: a focus correction (Galbraith 1955) was omitted, so the true disector height
## was 16.6 um, not 10 um; the article's estimates (its Table 3) are 1.66 times too large.
## CVs and CEs are unchanged. The corrected values SUPERSEDE the article's Table 3.
##
## SNAPSHOT (4 Dec 2026): transcribed from the text of the Wiley corrigendum PDF as served
## online (the PDF is not yet in this folder). Its text layer lists the table column by column;
## the snapshot lays it out like the article's Table 3 (two header rows, one row per subject,
## then Group mean, CV (group), Mean CE). Compare with the corrigendum PDF at the human check.
## The article's Table 3 (printed p. 80) is kept as a reference snapshot only
## (reference_tables/West_Slomianka_1998_Table3_superseded_snapshot.csv): it is read below to
## check the correction and is never published.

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
item_name <- tools::file_path_sans_ext(basename(.sp))   # "West_Slomianka_1998_CorrigendumTable1"
base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})
snapshot_csv   <- file.path(folder, paste0(item_name, "_snapshot.csv"))
superseded_csv <- file.path(folder, "reference_tables", "West_Slomianka_1998_Table3_superseded_snapshot.csv")
final_csv      <- file.path(folder, paste0(item_name, ".csv"))
checks_csv     <- file.path(folder, "reference_tables", paste0(item_name, "_checks.csv"))
tsv_dir        <- if (!is.na(base)) file.path(base, "__Public", "comparative-data") else NA
invisible(Sys.setlocale("LC_CTYPE", "en_US.UTF-8"))
if (!file.exists(snapshot_csv)) stop("Frozen manual snapshot missing: re-transcribe Table 1 of ",
  "the corrigendum (Hippocampus 8:426).", call. = FALSE)
if (!file.exists(superseded_csv)) stop("Reference snapshot of the article's Table 3 missing: ",
  "re-transcribe it from the PDF in this folder (printed p. 80).", call. = FALSE)
correction_factor <- 1.66   # corrigendum: estimates were 1.66 times too large (16.6 / 10 um)

## 1. PACKAGES ------------------------------------------------------
library(readxl)

## 2. LOAD ----------------------------------------------------------
read_grid <- function(path) {
  g <- read.csv(path, header = FALSE, check.names = FALSE, stringsAsFactors = FALSE,
                colClasses = "character", encoding = "UTF-8")
  stopifnot(ncol(g) == 6L, nrow(g) == 10L, g[1, 1] == "Subject", all(unlist(g[1, -1]) == ""),
            identical(unname(unlist(g[2, ])), c("Layer", "II", "III", "V", "VI", "Total")),
            identical(g[-(1:2), 1], c(as.character(1:5), "Group mean", "CV (group)", "Mean CE")),
            g[10, 6] == "")
  body <- g[-(1:2), ]
  names(body) <- c("row_label", "II", "III", "V", "VI", "Total")
  rownames(body) <- NULL
  body
}
corr <- read_grid(snapshot_csv)
orig <- read_grid(superseded_csv)
layers <- c("II", "III", "V", "VI", "Total")

## 3. CLEAN (long: one row per printed value) -------------------------
row_type <- c(rep("data", 5), "group_mean", "group_cv", "mean_ce")
long <- do.call(rbind, lapply(layers, function(l) data.frame(
  row_label = corr$row_label, row_type = row_type, layer_as_printed = l,
  value_as_printed = corr[[l]], stringsAsFactors = FALSE)))
long <- long[long$value_as_printed != "", ]
long <- long[order(match(long$row_label, corr$row_label), match(long$layer_as_printed, layers)), ]
rownames(long) <- NULL
long$value <- as.numeric(long$value_as_printed)
stopifnot(!anyNA(long$value))
is_count <- long$row_type %in% c("data", "group_mean")
final.dataframe <- data.frame(
  record_id = sprintf("r%04d", seq_len(nrow(long))),
  row_type = ifelse(long$row_type == "data" & long$layer_as_printed == "Total", "subtotal",
                    ifelse(long$row_type == "group_mean" & long$layer_as_printed == "Total",
                           "total", long$row_type)),
  species_as_published = "human", Species = "Homo sapiens",
  subject_as_published = ifelse(long$row_type == "data", long$row_label, ""),
  summary = ifelse(long$row_type == "data", "individual", long$row_label),
  sex = "male", region = "entorhinal cortex (whole, rostral to caudal limits as defined in the article)",
  hemisphere = "left",
  layer = ifelse(long$layer_as_printed == "Total", "II+III+V+VI", long$layer_as_printed),
  layer_as_printed = long$layer_as_printed,
  measure = ifelse(is_count, "total neuron number",
                   ifelse(long$row_type == "group_cv", "coefficient of variation (between subjects)",
                          "mean coefficient of error of the estimates")),
  unit = ifelse(is_count, "neurons", "ratio"),
  value = ifelse(is_count, long$value * 1e6, long$value),
  value_as_printed = long$value_as_printed,
  unit_as_printed = ifelse(is_count, "millions", ""),
  supersedes = ifelse(is_count, "article Table 3 (values 1.66 times too large)", ""),
  method = paste("optical fractionator; 70-um glycolmethacrylate sections, every 8th; optical disectors",
                 "h = 16.6 um (corrected), dry objective; section thickness with an oil objective"),
  data_role = "primary",
  source_location = "Corrigendum Table 1, Hippocampus 8:426",
  stringsAsFactors = FALSE)

## 4. CHECKS (printed values are never changed by a check) ----------
ck <- list()
add <- function(id, basis, obs, exp, tol, note = "") ck[[length(ck) + 1]] <<- data.frame(
  check_id = id, basis = basis, observed = round(obs, 6), expected = exp,
  difference = round(obs - exp, 6), tolerance = tol,
  status = ifelse(abs(obs - exp) <= tol + 1e-9, "pass", "mismatch"), note = note,
  stringsAsFactors = FALSE)
num <- function(g, r, l) as.numeric(g[g$row_label == r, l])
subj <- as.character(1:5)
## 4a. layers add up to the printed Total for each subject (in-table relation)
for (s in subj)
  add(paste("sum subject", s), "II + III + V + VI vs printed Total (in-table relation)",
      sum(sapply(layers[1:4], function(l) num(corr, s, l))), num(corr, s, "Total"), 0.025,
      "half a unit of the last printed digit per summed value")
## 4b. group mean = mean of the five subjects; CV = SD (n - 1) / mean
for (l in layers) {
  x <- sapply(subj, function(s) num(corr, s, l))
  add(paste("mean", l), "mean of 5 subjects vs printed Group mean", mean(x), num(corr, "Group mean", l),
      0.01, "rounding of the subject values and of the printed mean")
  add(paste("cv", l), "SD (n-1) / mean of 5 subjects vs printed CV (group)",
      sd(x) / mean(x), num(corr, "CV (group)", l), 0.006, "rounding")
}
## 4c. the correction: article value / corrigendum value = 1.66 (both printed values rounded).
## For each cell, the ratios consistent with the rounding of both printed values form an
## interval; the check reports the ratio in that interval closest to the stated 1.66, and passes
## when it prints as 1.66 (1.655-1.665).
half_unit <- function(txt) 0.5 * 10^(-nchar(sub("^[^.]*[.]?", "", txt)))
ratio_range <- function(o_txt, c_txt) {
  o <- as.numeric(o_txt); k <- as.numeric(c_txt)
  c((o - half_unit(o_txt)) / (k + half_unit(c_txt)), (o + half_unit(o_txt)) / (k - half_unit(c_txt)))
}
lo <- -Inf; hi <- Inf
for (r in c(subj, "Group mean")) for (l in layers) {
  rr <- ratio_range(orig[orig$row_label == r, l], corr[corr$row_label == r, l])
  if (r %in% subj) { lo <- max(lo, rr[1]); hi <- min(hi, rr[2]) }
  add(paste("correction", r, l),
      "article Table 3 / corrigendum value: ratio within rounding closest to the stated 1.66",
      min(max(correction_factor, rr[1]), rr[2]), correction_factor, 0.005,
      sprintf("ratios %.4f-%.4f fit the rounding of both printed values", rr[1], rr[2]))
}
ck[[length(ck) + 1]] <- data.frame(check_id = "correction common factor",
  basis = "one factor fits all 25 subject cells within rounding (intersection of the ratio ranges)",
  observed = round(hi - lo, 6), expected = 0, difference = round(hi - lo, 6), tolerance = NA,
  status = ifelse(hi >= lo, "pass", "mismatch"),
  note = sprintf("common factor %.4f-%.4f; the corrigendum states 1.66 (16.6 / 10 um)", lo, hi),
  stringsAsFactors = FALSE)
for (r in c("CV (group)", "Mean CE")) for (l in layers) {
  o <- orig[orig$row_label == r, l]; k <- corr[corr$row_label == r, l]
  if (o == "" && k == "") next
  add(paste("unchanged", r, l), "corrigendum: CVs and CEs are not changed", as.numeric(k),
      as.numeric(o), 0)
}
## 4d. the superseded reference snapshot: its own in-table relations (transcription check)
for (s in subj)
  add(paste("article sum subject", s), "article Table 3: II + III + V + VI vs printed Total",
      sum(sapply(layers[1:4], function(l) num(orig, s, l))), num(orig, s, "Total"), 0.07,
      "Total printed to one decimal: 0.05 + 4 x 0.005")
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
         " -- register it first (West_Slomianka_1998_registry_rows.csv).", call. = FALSE)
  write.table(final.dataframe, file.path(tsv_dir, paste0(item_encoded, ".tsv")),
              sep = "\t", row.names = FALSE, na = "", fileEncoding = "UTF-8")
} else warning("__Public not mounted; TSV not written -- copy later")
cat("Built", item_name, ":", nrow(final.dataframe), "rows x", ncol(final.dataframe), "cols\n")
