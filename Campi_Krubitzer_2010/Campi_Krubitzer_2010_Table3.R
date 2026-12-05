## Campi_Krubitzer_2010_Table3.R -- frozen printed table -> analysis CSV + public TSV
##
## Campi, K. L., & Krubitzer, L. (2010). Comparative studies of diurnal and nocturnal rodents:
## Differences in lifestyle result in alterations in cortical field size and number. Journal of
## Comparative Neurology, 518(22), 4491-4512. https://doi.org/10.1002/cne.22466
##
## TABLE 3 (printed p. 4498, PDF p. 8): "Cortical Area Percentages by Hemisphere and Case".
## Size of each cortical field as a percentage of the dorsolateral cortex, one row per flattened
## hemisphere, with the printed group Mean and SEM. Areas: 17, 18/18a, 19 (OT; squirrels only),
## TP, M1, S1, S2/PV, A1 + AAF (A1 + R in squirrels) and TA. Groups (Methods, p. 4493): 12
## hemispheres of 6 laboratory Norway rats (Long Evans; Rattus norvegicus), 12 of 6 wild-caught
## Norway rats (Rattus norvegicus), 9 of 5 California ground squirrels (Spermophilus beecheyi) and
## 8 of 4 Eastern gray squirrels (Sciurus carolinensis). Left and right did not differ (paired
## t-tests), so hemispheres were pooled; Table 4 ANOVAs treat hemispheres as the unit.
##
## SOURCE: the Wiley journal PDF 'Campi-2010-Comparative studies.pdf' (owner's copy, dropped at the
## repo root on 4 Dec 2026; to be moved into this folder). Open copy PMC3432265 (not compared).
## SNAPSHOT (4 Dec 2026): transcribed from the text layer of PDF p. 8, each cell placed by its
## printed column (word x-positions), then re-read by OCR of the rendered page: 49 of 49 value rows
## identical. Printed layout kept: one header row, a centred group heading row before each block,
## "Mean %" (first block) or "Mean", then "SEM", after each block, case numbers with en dashes,
## "N/A" and blank cells as printed (rats have no 19 (OT) values). Read as text; never edited here.
## Handled below, each flagged:
##   * California ground squirrel 06-134 LM prints 19 (OT) = "0.00". The printed group mean (4.81),
##     SEM (0.44) and the Table 4 df (1,7) all leave it out: read as not measured (NA).
##   * Wild rat TP mean 1.65 is quoted as 1.8% +/- 0.10% in the Results (flag only; table kept).
## Table 4 (one-way ANOVA) is not built; its df and F values are used below as cross-checks, as are
## the means and SEMs quoted in the Results.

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
item_name <- tools::file_path_sans_ext(basename(.sp))   # "Campi_Krubitzer_2010_Table3"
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
if (!file.exists(snapshot_csv)) stop("Frozen snapshot missing: re-transcribe Table 3 from the ",
  "journal PDF 'Campi-2010-Comparative studies.pdf' (printed p. 4498, PDF p. 8).", call. = FALSE)
dash <- "\u2013"                          # en dash inside the printed case numbers ("07-16")

## 1. PACKAGES ------------------------------------------------------
library(readxl)

## 2. LOAD ----------------------------------------------------------
snap <- read.csv(snapshot_csv, header = FALSE, check.names = FALSE, stringsAsFactors = FALSE,
                 colClasses = "character", encoding = "UTF-8", na.strings = character(0))
area_cols <- c("17", "18/18a", "19 (OT)", "TP", "M1", "S1", "S2/PV", "A1 + AAF", "TA")
heads <- c("Laboratory Rats (Long Evans)", "Wild Rats (Rattus norvegicus)",
           "California Ground Squirrels (Spermophilus beecheyi)",
           "Eastern Gray Squirrel (Sciurus carolinensis)")
stopifnot(ncol(snap) == 11L, nrow(snap) == 54L,
          identical(unname(unlist(snap[1, ])), c("Case #", "Hemi", area_cols)))
body <- snap[-1, ]
names(body) <- c("case_as_printed", "hemi_as_printed", paste0("v", seq_along(area_cols)))
rownames(body) <- NULL

## a centred heading row opens each block: carry it down as the group label, then drop it
is_head <- body$hemi_as_printed == "" & !(body$case_as_printed %in% c("Mean %", "Mean", "SEM"))
stopifnot(identical(body$case_as_printed[is_head], heads), all(unlist(body[is_head, -1]) == ""))
body$group_as_printed <- heads[cumsum(is_head)]
body <- body[!is_head, ]
body$kind <- ifelse(body$hemi_as_printed %in% c("LM", "RM"), "hemisphere",
             ifelse(body$case_as_printed %in% c("Mean %", "Mean") & body$hemi_as_printed == "", "mean",
             ifelse(body$case_as_printed == "SEM" & body$hemi_as_printed == "", "sem", NA)))
stopifnot(!anyNA(body$kind),
          all(grepl(paste0("^[0-9]{2}", dash, "[0-9]{2,3}$"),
                    body$case_as_printed[body$kind == "hemisphere"])))
for (g in heads) {                        # each block: hemisphere rows, then Mean, then SEM
  k <- body$kind[body$group_as_printed == g]
  stopifnot(length(k) > 2L, all(head(k, -2L) == "hemisphere"), identical(tail(k, 2L), c("mean", "sem")))
}

## group facts from the Methods (p. 4493); binomials as the paper gives them
grp <- data.frame(
  group_as_printed = heads,
  group = c("laboratory Norway rat (Long Evans)", "wild-caught Norway rat",
            "California ground squirrel", "Eastern gray squirrel"),
  species_as_published = c("Rattus norvegicus", "Rattus norvegicus", "Spermophilus beecheyi",
                           "Sciurus carolinensis"),
  common_name = c("Norway rat", "Norway rat", "California ground squirrel", "Eastern gray squirrel"),
  population = c("laboratory (Long Evans strain)", "wild-caught", "wild-caught", "wild-caught"),
  n_animals = c(6L, 6L, 5L, 4L),
  n_hemispheres = c(12L, 12L, 9L, 8L),
  males_in_group = c("3 of 6", "3 of 6", "2 of 5", "1 of 4"),
  age = c("3-4 months", rep("adult (age unknown; judged from weight and size)", 3)),
  stringsAsFactors = FALSE)
ar <- data.frame(
  area_as_printed = area_cols,
  area = c("17", "18", "19", "TP", "M1", "S1", "S2/PV", "A1+AAF(R)", "TA"),
  area_name = c("area 17, primary visual area (V1)",
                "area 18, second visual area (V2), the strip lateral to area 17 (area 18a in rats)",
                "area 19, occipitotemporal area OT (rostral and caudal parts together); squirrels only",
                "temporal posterior area (visual)",
                "primary motor area",
                "primary somatosensory area (area 3b)",
                "second somatosensory area and parietal ventral area, combined per hemisphere",
                "core auditory cortex: A1 + anterior auditory field AAF (rats) or rostral field R (squirrels)",
                "temporal anterior area (auditory)"),
  modality = c("visual", "visual", "visual", "visual", "motor", "somatosensory", "somatosensory",
               "auditory", "auditory"),
  stringsAsFactors = FALSE)
method_txt <- paste("myelin (Gallyas) and cytochrome oxidase series of flattened cortex cut tangentially",
  "at 40 um; architectonic borders drawn from every section (camera lucida or projection microscope)",
  "and combined into one summary display per hemisphere; field areas measured in Adobe Illustrator",
  "from the scanned displays and expressed as % of the whole dorsolateral cortical surface",
  "(pyriform cortex, olfactory bulb and medial wall excluded; medial wall not reflected)")

num <- function(x) {                       # "7.11" -> 7.11; "N/A" and "" -> NA
  out <- rep(NA_real_, length(x))
  ok  <- !(x %in% c("", "N/A"))
  out[ok] <- suppressWarnings(as.numeric(x[ok]))
  if (anyNA(out[ok])) stop("Unreadable number(s) in the snapshot: ",
                           paste(x[ok][is.na(out[ok])], collapse = ", "), call. = FALSE)
  out
}

## 3. CLEAN (long: one row per printed cell; the Mean row carries its SEM) ----
rows <- list()
for (gi in seq_len(nrow(grp))) {
  b  <- body[body$group_as_printed == grp$group_as_printed[gi], ]
  hs <- b[b$kind == "hemisphere", ]
  mr <- b[b$kind == "mean", ]
  sr <- b[b$kind == "sem", ]
  for (i in seq_len(nrow(hs))) for (j in seq_along(area_cols)) {
    cell <- hs[[paste0("v", j)]][i]
    if (cell == "") next                   # blank = no such area (19 (OT) in rats)
    rows[[length(rows) + 1]] <- data.frame(gi = gi, aj = j, row_type = "data",
      case_as_printed = hs$case_as_printed[i], hemi_as_printed = hs$hemi_as_printed[i],
      value_as_printed = cell, sem_as_printed = "", stringsAsFactors = FALSE)
  }
  for (j in seq_along(area_cols)) {
    m <- mr[[paste0("v", j)]]
    s <- sr[[paste0("v", j)]]
    stopifnot((m == "") == (s == ""), m != "N/A", s != "N/A")
    if (m == "") next
    rows[[length(rows) + 1]] <- data.frame(gi = gi, aj = j, row_type = "group_mean",
      case_as_printed = "", hemi_as_printed = "", value_as_printed = m, sem_as_printed = s,
      stringsAsFactors = FALSE)
  }
}
long <- do.call(rbind, rows)
rownames(long) <- NULL
long$group   <- grp$group[long$gi]
long$area    <- ar$area[long$aj]
long$case_id <- gsub(dash, "-", long$case_as_printed, fixed = TRUE)
long$value   <- num(long$value_as_printed)
long$sem     <- num(long$sem_as_printed)
long$flag    <- ""

## flagged correction: the snapshot and value_as_printed keep the printed text
corrections <- data.frame(group = "California ground squirrel", case = "06-134", hemi = "LM",
  area = "19", printed = "0.00", value = NA_real_,
  flag = paste("printed 0.00; read as not measured (NA): the printed group mean 4.81 and SEM 0.44",
               "are those of the other 5 hemispheres, and Table 4 df (1,7) count 5 + 4 squirrel",
               "hemispheres for OT"), stringsAsFactors = FALSE)
for (i in seq_len(nrow(corrections))) {
  hit <- which(long$row_type == "data" & long$group == corrections$group[i] &
               long$case_id == corrections$case[i] & long$hemi_as_printed == corrections$hemi[i] &
               long$area == corrections$area[i])
  stopifnot(length(hit) == 1L, long$value_as_printed[hit] == corrections$printed[i])
  long$value[hit] <- corrections$value[i]
  long$flag[hit]  <- corrections$flag[i]
}
## kept as printed, flagged only
watch <- data.frame(group = c("California ground squirrel", "wild-caught Norway rat"),
  area = c("19", "TP"), printed = c("4.81", "1.65"),
  flag = c("mean of 5 hemispheres: 06-134 LM (printed 0.00) is left out, as the printed SEM and Table 4 df confirm",
           paste("the Results (p. 4502) quote wild-rat TP as 1.8% +/- 0.10% (1.84 is the area 18 mean);",
                 "the 12 hemisphere values give 1.65 as printed")),
  stringsAsFactors = FALSE)
for (i in seq_len(nrow(watch))) {
  hit <- which(long$row_type == "group_mean" & long$group == watch$group[i] & long$area == watch$area[i])
  stopifnot(length(hit) == 1L, long$value_as_printed[hit] == watch$printed[i])
  long$flag[hit] <- watch$flag[i]
}
## hemispheres behind each value: 1 per data row with a value; the non-missing count for a Mean
long$n_hemispheres <- as.integer(!is.na(long$value))
for (i in which(long$row_type == "group_mean"))
  long$n_hemispheres[i] <- sum(long$row_type == "data" & long$gi == long$gi[i] &
                               long$aj == long$aj[i] & !is.na(long$value))

g <- grp[long$gi, ]
a <- ar[long$aj, ]
final.dataframe <- data.frame(
  record_id = sprintf("r%04d", seq_len(nrow(long))), row_type = long$row_type,
  species_as_published = g$species_as_published, Species = g$species_as_published,
  common_name = g$common_name, group_as_printed = g$group_as_printed, group = g$group,
  population = g$population, n_animals = g$n_animals, males_in_group = g$males_in_group,
  age = g$age, case_as_printed = long$case_as_printed, case_id = long$case_id,
  hemi_as_printed = long$hemi_as_printed,
  hemisphere = ifelse(long$row_type == "group_mean", "left and right pooled",
                      ifelse(substr(long$hemi_as_printed, 1, 1) == "L", "left", "right")),
  area_as_printed = a$area_as_printed, area = a$area, area_name = a$area_name,
  modality = a$modality,
  measure = "cortical field size as a percentage of the dorsolateral cortex",
  unit = "% of dorsolateral cortex",
  summary = ifelse(long$row_type == "group_mean", "mean and SEM over hemispheres", "one hemisphere"),
  value = long$value, sem = long$sem, n_hemispheres = long$n_hemispheres,
  value_as_printed = long$value_as_printed, sem_as_printed = long$sem_as_printed,
  flag = long$flag, method = method_txt, data_role = "primary",
  source_location = "Table 3, printed p. 4498 (PDF p. 8)",
  stringsAsFactors = FALSE)
rownames(final.dataframe) <- NULL

## 4. CHECKS (printed values are never changed by a check) ----------
ck <- list()
add <- function(id, basis, obs, exp, tol, note = "") ck[[length(ck) + 1]] <<- data.frame(
  check_id = id, basis = basis, observed = round(obs, 6), expected = exp,
  difference = round(obs - exp, 6), tolerance = round(tol, 6),
  status = ifelse(abs(obs - exp) <= tol + 1e-9, "pass", "mismatch"), note = note,
  stringsAsFactors = FALSE)
half_unit <- function(s)                   # half a unit of the last printed digit of "2.3", "0.10"
  0.5 * 10^(-ifelse(grepl(".", s, fixed = TRUE), nchar(sub("^[^.]*[.]", "", s)), 0))
dat <- long[long$row_type == "data", ]

## 4a. sample size: hemisphere rows and case numbers per block vs the Methods (p. 4493)
for (gi in seq_len(nrow(grp))) {
  h <- body[body$group_as_printed == grp$group_as_printed[gi] & body$kind == "hemisphere", ]
  add(paste("n_hemispheres", grp$group[gi]), "hemisphere rows vs Methods (hemispheres per group)",
      nrow(h), grp$n_hemispheres[gi], 0)
  add(paste("n_animals", grp$group[gi]), "distinct case numbers vs Methods (animals per group)",
      length(unique(h$case_as_printed)), grp$n_animals[gi], 0)
}
## 4b. printed Mean and SEM vs the hemisphere values of the same block
for (i in which(long$row_type == "group_mean")) {
  sel <- dat$gi == long$gi[i] & dat$aj == long$aj[i]
  v   <- dat$value[sel]
  v   <- v[!is.na(v)]
  n   <- length(v)
  lab <- paste(long$group[i], long$area[i])
  extra <- ""
  if (any(dat$flag[sel] != "")) {          # show what the corrected cell would have done
    v0 <- num(dat$value_as_printed[sel])
    v0 <- v0[!is.na(v0)]
    extra <- sprintf("; with the printed 0.00 kept: mean %.3f, SEM %.3f (n = %d)",
                     mean(v0), sd(v0) / sqrt(length(v0)), length(v0))
  }
  add(paste("mean", lab), "printed Mean vs mean of the block's hemisphere values (in-table relation)",
      mean(v), long$value[i], 0.01,
      paste0("n = ", n, "; half a unit of the last digit on the averaged values (0.005) and on the printed mean (0.005)", extra))
  add(paste("sem", lab), "printed SEM vs SD / sqrt(n) of the block's hemisphere values (in-table relation)",
      sd(v) / sqrt(n), long$sem[i], 0.005 + 0.005 / sqrt(n - 1),
      paste0("n = ", n, "; half a unit on the printed SEM + rounding of the values (0.005 / sqrt(n - 1))", extra))
}

## per-hemisphere sums over the areas of a measure that the group has (rats have no 19);
## hemispheres missing any of those areas are left out (complete cases)
hemi_sums <- function(gi, parts) {
  d <- dat[dat$gi == gi & dat$aj %in% parts, ]
  present <- unique(d$aj)
  if (!length(present)) return(numeric(0))
  key <- factor(paste(d$case_id, d$hemi_as_printed), levels = unique(paste(d$case_id, d$hemi_as_printed)))
  s <- vapply(split(d$value, key), function(x)
    if (anyNA(x) || length(x) != length(present)) NA_real_ else sum(x), numeric(1))
  unname(s[!is.na(s)])
}
anova_F <- function(gs) {                  # one-way ANOVA F over the groups in the list
  allv <- unlist(gs)
  N <- length(allv)
  k <- length(gs)
  gm  <- mean(allv)
  ssb <- sum(vapply(gs, function(x) length(x) * (mean(x) - gm)^2, numeric(1)))
  ssw <- sum(vapply(gs, function(x) sum((x - mean(x))^2), numeric(1)))
  (ssb / (k - 1)) / (ssw / (N - k))
}

## 4c. Table 4 (printed p. 4499): df give the hemispheres behind each ANOVA; F recomputed
t4 <- data.frame(
  label = c("17", "18", "OT (19)", "TP", "Visual cortex (17 and 18)", "Visual cortex (17, 18, OT, TP)",
            "M1", "S1", "S2/PV", "Somatosensory cortex", "A1 + AAF", "TA", "Auditory Cortex"),
  parts = c("1", "2", "3", "4", "1 2", "1 2 3 4", "5", "6", "7", "6 7", "8", "9", "8 9"),
  df1 = c(3, 3, 1, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3),
  df2 = c(37, 37, 7, 37, 37, 29, 37, 37, 34, 34, 35, 35, 35),
  F = c(34.618, 70.639, 6.256, 87.184, 67.626, 151.095, 21.671, 67.643, 28.202, 101.449,
        31.874, 2.388, 18.079),
  stringsAsFactors = FALSE)
for (i in seq_len(nrow(t4))) {
  parts <- as.integer(strsplit(t4$parts[i], " ", fixed = TRUE)[[1]])
  gs <- lapply(seq_len(nrow(grp)), function(gi) hemi_sums(gi, parts))
  gs <- gs[lengths(gs) > 0]
  add(paste("t4 df", t4$label[i]), "hemispheres with every area of the measure vs Table 4 df (df1 + df2 + 1)",
      sum(lengths(gs)), t4$df1[i] + t4$df2[i] + 1, 0,
      paste0(length(gs), " groups (df1 + 1 = ", t4$df1[i] + 1, "); hemispheres per group ",
             paste(lengths(gs), collapse = "/")))
  add(paste("t4 F", t4$label[i]),
      "one-way ANOVA F recomputed from the hemisphere values vs printed Table 4 F (cross-check)",
      anova_F(gs), t4$F[i], 0.01 * t4$F[i],
      "1% of F: the hemisphere values are rounded to 0.01, which moves F by a few tenths of a percent")
}

## 4d. Results text: mean +/- SEM quoted for single areas (vs the printed Mean and SEM) and for
## sums of areas (vs the mean and SEM of the per-hemisphere sums, complete cases)
txt <- read.csv(text = "
label,parts,gi,mean,sem,page
17,1,4,12.73,0.42,4500
17,1,3,11.01,0.57,4500
18,2,1,2.3,0.11,4500
18,2,2,1.8,0.10,4500
18,2,3,5.3,0.35,4500
18,2,4,6.1,0.46,4500
TP,4,1,1.5,0.14,4502
TP,4,2,1.8,0.10,4502
TP,4,3,5.6,0.23,4502
TP,4,4,4.4,0.42,4502
19,3,4,6.4,0.43,4502
19,3,3,4.8,0.44,4502
17+18,1 2,1,10.2,0.45,4502
17+18,1 2,2,9.7,0.38,4502
17+18,1 2,3,16.3,0.88,4502
17+18,1 2,4,18.9,0.99,4502
17+18+19+TP,1 2 3 4,1,11.7,0.45,4502
17+18+19+TP,1 2 3 4,2,11.3,0.38,4502
17+18+19+TP,1 2 3 4,3,27.0,1.24,4502
17+18+19+TP,1 2 3 4,4,30.4,1.96,4502
S1+S2/PV,6 7,1,33.7,0.53,4505
S1+S2/PV,6 7,2,30.7,0.83,4505
S1+S2/PV,6 7,3,21.7,0.98,4505
S1+S2/PV,6 7,4,17.5,0.50,4505
M1,5,1,8.0,0.33,4505
M1,5,2,9.2,0.55,4505
M1,5,3,5.3,0.64,4505
M1,5,4,4.3,0.21,4505
A1+AAF(R),8,1,4.4,0.25,4506
A1+AAF(R),8,2,3.2,0.26,4506
A1+AAF(R),8,3,1.3,0.08,4506
A1+AAF(R),8,4,2.1,0.24,4506
A1+AAF(R)+TA,8 9,1,7.2,0.72,4506
A1+AAF(R)+TA,8 9,2,7.1,0.26,4506
A1+AAF(R)+TA,8 9,3,5.6,0.27,4506
A1+AAF(R)+TA,8 9,4,5.6,0.22,4506
sensory/motor,1 2 4 5 6 7 8 9,1,61.39,1.18,4507
sensory/motor,1 2 4 5 6 7 8 9,2,58.32,1.06,4507
sensory/motor,1 2 4 5 6 7 8 9,3,53.99,1.0,4507
sensory/motor,1 2 4 5 6 7 8 9,4,50.72,2.1,4507
", colClasses = "character", stringsAsFactors = FALSE)
txt_note <- c(
  "17+18" = "per-hemisphere sums of areas 17 and 18",
  "17+18+19+TP" = "per-hemisphere sums of 17, 18, 19 (OT) and TP (rats: 17, 18, TP); 0.00 and N/A hemispheres left out",
  "S1+S2/PV" = "per-hemisphere sums of S1 and S2/PV",
  "A1+AAF(R)+TA" = "per-hemisphere sums of A1 + AAF (R) and TA ('auditory cortex')",
  "sensory/motor" = paste("per-hemisphere sums of the 8 Table 3 areas other than 19 (OT); the text lists",
                          "17, 18, 19, TP, S1, S2/PV, M1, 3a, A1 + AAF (R) and TA, but 3a is not in Table 3",
                          "and the printed means are those of the sums without 19"))
for (i in seq_len(nrow(txt))) {
  gi    <- as.integer(txt$gi[i])
  parts <- as.integer(strsplit(txt$parts[i], " ", fixed = TRUE)[[1]])
  tm <- as.numeric(txt$mean[i])
  ts <- as.numeric(txt$sem[i])
  lab <- paste(grp$group[gi], txt$label[i])
  basis <- paste0("Results p. ", txt$page[i], ": ", txt$label[i], " ", txt$mean[i], "% +/- ", txt$sem[i], "%")
  if (length(parts) == 1L) {
    m <- long[long$row_type == "group_mean" & long$gi == gi & long$aj == parts, ]
    stopifnot(nrow(m) == 1L)
    add(paste("text mean", lab), paste(basis, "(mean) vs printed Table 3 Mean"), m$value, tm,
        half_unit(txt$mean[i]), "half a unit of the text's last digit")
    add(paste("text sem", lab), paste(basis, "(SEM) vs printed Table 3 SEM"), m$sem, ts,
        half_unit(txt$sem[i]), "half a unit of the text's last digit")
  } else {
    s <- hemi_sums(gi, parts)
    n <- length(s)
    k <- length(unique(dat$aj[dat$gi == gi & dat$aj %in% parts]))
    nt <- paste0(txt_note[[txt$label[i]]], "; n = ", n, ", ", k, " areas")
    add(paste("text mean", lab), paste(basis, "(mean) vs mean of per-hemisphere sums"), mean(s), tm,
        half_unit(txt$mean[i]) + 0.005 * k,
        paste0(nt, "; tolerance = half a unit of the text's last digit + 0.005 per summed area"))
    add(paste("text sem", lab), paste(basis, "(SEM) vs SEM of per-hemisphere sums"), sd(s) / sqrt(n), ts,
        half_unit(txt$sem[i]) + 0.005 * k / sqrt(n - 1),
        paste0(nt, "; tolerance = half a unit of the text's last digit + 0.005 x areas / sqrt(n - 1)"))
  }
}
s1 <- long$value[long$row_type == "group_mean" & long$aj == 6L]
add("text order S1", "Results p. 4504: S1 share lab rat > wild rat > ground squirrel > tree squirrel (1 = order holds)",
    as.numeric(all(diff(s1) < 0)), 1, 0, paste("printed S1 means", paste(long$value_as_printed[long$row_type == "group_mean" & long$aj == 6L], collapse = " > ")))

checks <- do.call(rbind, ck)
core <- grepl("^(n_|mean |sem |t4 df)", checks$check_id)
if (any(checks$status[core] != "pass")) warning(sum(checks$status[core] != "pass"),
  " in-table/sample-size check(s) mismatch; printed values kept (see ", basename(checks_csv), ").", call. = FALSE)
cat("In-table and sample-size checks:", sum(checks$status[core] == "pass"), "pass /", sum(core),
    "; Results text and Table 4 F cross-checks:", sum(checks$status[!core] == "pass"), "pass /",
    sum(!core), "\n")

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
         " -- register it first (Campi_Krubitzer_2010_registry_rows.csv).", call. = FALSE)
  write.table(final.dataframe, file.path(tsv_dir, paste0(item_encoded, ".tsv")),
              sep = "\t", row.names = FALSE, na = "", fileEncoding = "UTF-8")
} else warning("__Public not mounted; TSV not written -- copy later")
cat("Built", item_name, ":", nrow(final.dataframe), "rows x", ncol(final.dataframe), "cols\n")
