## Campi_Krubitzer_2010_Table3_internal_check.R -- the paper checked against itself (build HOWTO sec. 7b)
##
## Compares Table 3 ("Cortical Area Percentages by Hemisphere and Case", printed p. 4498; the item's frozen
## snapshot Campi_Krubitzer_2010_Table3_snapshot.csv) with values the same paper prints elsewhere, typed below
## with their locus (constants, not data):
##   - Materials and Methods (printed p. 4493): hemispheres and animals per group (12/6, 12/6, 9/5, 8/4);
##   - Table 4 (printed p. 4499): df and F of the 13 one-way ANOVAs over hemispheres (areas and area sums);
##   - Results (printed pp. 4500-4507): means +/- SEM quoted for single areas and for sums of areas, and the
##     S1 ordering of the four groups (p. 4504).
## Checks: hemisphere rows and case numbers vs the Methods; hemispheres with every area of a measure vs the
## Table 4 df, and F recomputed from the hemisphere values; the text means and SEMs vs the printed Table 3 Mean
## and SEM (single areas) or vs the mean and SEM of the per-hemisphere sums (sums of areas, complete cases).
## Only reads; never writes a snapshot, CSV or TSV; never changes a value. Writes
## internal_checks/Campi_Krubitzer_2010_Table3_internal_check.csv (one row per check).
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

## ---- 1. Table 3 (the item's frozen snapshot), parsed as in Campi_Krubitzer_2010_Table3.R ----
dash <- "\u2013"                          # en dash inside the printed case numbers ("07-16")
snap <- read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), header = FALSE, check.names = FALSE,
                 stringsAsFactors = FALSE, colClasses = "character", encoding = "UTF-8", na.strings = character(0))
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
stopifnot(!anyNA(body$kind))
grp <- data.frame(group_as_printed = heads,
                  group = c("laboratory Norway rat (Long Evans)", "wild-caught Norway rat",
                            "California ground squirrel", "Eastern gray squirrel"), stringsAsFactors = FALSE)
area <- c("17", "18", "19", "TP", "M1", "S1", "S2/PV", "A1+AAF(R)", "TA")
num <- function(x) {                       # "7.11" -> 7.11; "N/A" and "" -> NA
  out <- rep(NA_real_, length(x))
  ok  <- !(x %in% c("", "N/A"))
  out[ok] <- suppressWarnings(as.numeric(x[ok]))
  if (anyNA(out[ok])) stop("Unreadable number(s) in the snapshot: ",
                           paste(x[ok][is.na(out[ok])], collapse = ", "), call. = FALSE)
  out
}
## long: one row per printed cell; the Mean row carries its SEM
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
    if (m == "") next
    rows[[length(rows) + 1]] <- data.frame(gi = gi, aj = j, row_type = "group_mean",
      case_as_printed = "", hemi_as_printed = "", value_as_printed = m, sem_as_printed = s,
      stringsAsFactors = FALSE)
  }
}
long <- do.call(rbind, rows)
rownames(long) <- NULL
long$group   <- grp$group[long$gi]
long$area    <- area[long$aj]
long$case_id <- gsub(dash, "-", long$case_as_printed, fixed = TRUE)
long$value   <- num(long$value_as_printed)
long$sem     <- num(long$sem_as_printed)
## the reader's flagged correction (06-134 LM 19 (OT) printed 0.00, read as not measured), applied here in memory
## so that these checks see the values the reader publishes
corrections <- data.frame(group = "California ground squirrel", case = "06-134", hemi = "LM",
  area = "19", printed = "0.00", value = NA_real_, stringsAsFactors = FALSE)
for (i in seq_len(nrow(corrections))) {
  hit <- which(long$row_type == "data" & long$group == corrections$group[i] &
               long$case_id == corrections$case[i] & long$hemi_as_printed == corrections$hemi[i] &
               long$area == corrections$area[i])
  stopifnot(length(hit) == 1L, long$value_as_printed[hit] == corrections$printed[i])
  long$value[hit] <- corrections$value[i]
}
dat <- long[long$row_type == "data", ]

## ---- 2. Values printed elsewhere in the paper (typed here; constants, not data) ----
## Materials and Methods (printed p. 4493): "12 hemispheres from six (three male) Norway rats (laboratory ...),
## 12 hemispheres from six (three male) Norway rats (wild-caught ...), nine hemispheres from five (two male)
## wild-caught California ground squirrels ..., and eight hemispheres from four (one male) wild-caught Eastern gray
## squirrels"; in the order of the Table 3 blocks:
methods_n_hemispheres <- c(12L, 12L, 9L, 8L)
methods_n_animals     <- c(6L, 6L, 5L, 4L)
## Table 4 (printed p. 4499): df and F of the one-way ANOVAs; parts = Table 3 area columns summed per hemisphere
t4 <- data.frame(
  label = c("17", "18", "OT (19)", "TP", "Visual cortex (17 and 18)", "Visual cortex (17, 18, OT, TP)",
            "M1", "S1", "S2/PV", "Somatosensory cortex", "A1 + AAF", "TA", "Auditory Cortex"),
  parts = c("1", "2", "3", "4", "1 2", "1 2 3 4", "5", "6", "7", "6 7", "8", "9", "8 9"),
  df1 = c(3, 3, 1, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3),
  df2 = c(37, 37, 7, 37, 37, 29, 37, 37, 34, 34, 35, 35, 35),
  F = c(34.618, 70.639, 6.256, 87.184, 67.626, 151.095, 21.671, 67.643, 28.202, 101.449,
        31.874, 2.388, 18.079),
  stringsAsFactors = FALSE)
## Results (printed pp. 4500-4507): mean +/- SEM (%) quoted for single areas and for sums of areas, as printed;
## parts = Table 3 area columns, gi = Table 3 block, page = printed page of the statement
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
## Results (printed p. 4504): the share of S1 decreases from laboratory rat to wild rat to ground squirrel to tree
## squirrel (tested on the printed S1 Means, in the order of the Table 3 blocks)

## ---- 3. Checks ----
tc <- list()
add_check <- function(check_id, basis, observed, printed, tolerance, note = "")
  tc[[length(tc) + 1L]] <<- data.frame(check_id = check_id, basis = basis, observed = round(observed, 6),
    printed = printed, difference = round(observed - printed, 6), tolerance = round(tolerance, 6),
    status = ifelse(abs(observed - printed) <= tolerance + 1e-9, "pass", "mismatch"), note = note,
    stringsAsFactors = FALSE)
half_unit <- function(s)                   # half a unit of the last printed digit of "2.3", "0.10"
  0.5 * 10^(-ifelse(grepl(".", s, fixed = TRUE), nchar(sub("^[^.]*[.]", "", s)), 0))

## sample size: hemisphere rows and case numbers per block vs the Methods (p. 4493)
for (gi in seq_len(nrow(grp))) {
  h <- body[body$group_as_printed == grp$group_as_printed[gi] & body$kind == "hemisphere", ]
  add_check(paste("n_hemispheres", grp$group[gi]), "hemisphere rows vs Methods (hemispheres per group)",
            nrow(h), methods_n_hemispheres[gi], 0)
  add_check(paste("n_animals", grp$group[gi]), "distinct case numbers vs Methods (animals per group)",
            length(unique(h$case_as_printed)), methods_n_animals[gi], 0)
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

## Table 4: df give the hemispheres behind each ANOVA; F recomputed
for (i in seq_len(nrow(t4))) {
  parts <- as.integer(strsplit(t4$parts[i], " ", fixed = TRUE)[[1]])
  gs <- lapply(seq_len(nrow(grp)), function(gi) hemi_sums(gi, parts))
  gs <- gs[lengths(gs) > 0]
  add_check(paste("t4 df", t4$label[i]), "hemispheres with every area of the measure vs Table 4 df (df1 + df2 + 1)",
            sum(lengths(gs)), t4$df1[i] + t4$df2[i] + 1, 0,
            paste0(length(gs), " groups (df1 + 1 = ", t4$df1[i] + 1, "); hemispheres per group ",
                   paste(lengths(gs), collapse = "/")))
  add_check(paste("t4 F", t4$label[i]),
            "one-way ANOVA F recomputed from the hemisphere values vs printed Table 4 F (cross-check)",
            anova_F(gs), t4$F[i], 0.01 * t4$F[i],
            "1% of F: the hemisphere values are rounded to 0.01, which moves F by a few tenths of a percent")
}

## Results text: mean +/- SEM quoted for single areas (vs the printed Mean and SEM) and for
## sums of areas (vs the mean and SEM of the per-hemisphere sums, complete cases)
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
    add_check(paste("text mean", lab), paste(basis, "(mean) vs printed Table 3 Mean"), m$value, tm,
              half_unit(txt$mean[i]), "half a unit of the text's last digit")
    add_check(paste("text sem", lab), paste(basis, "(SEM) vs printed Table 3 SEM"), m$sem, ts,
              half_unit(txt$sem[i]), "half a unit of the text's last digit")
  } else {
    s <- hemi_sums(gi, parts)
    n <- length(s)
    k <- length(unique(dat$aj[dat$gi == gi & dat$aj %in% parts]))
    nt <- paste0(txt_note[[txt$label[i]]], "; n = ", n, ", ", k, " areas")
    add_check(paste("text mean", lab), paste(basis, "(mean) vs mean of per-hemisphere sums"), mean(s), tm,
              half_unit(txt$mean[i]) + 0.005 * k,
              paste0(nt, "; tolerance = half a unit of the text's last digit + 0.005 per summed area"))
    add_check(paste("text sem", lab), paste(basis, "(SEM) vs SEM of per-hemisphere sums"), sd(s) / sqrt(n), ts,
              half_unit(txt$sem[i]) + 0.005 * k / sqrt(n - 1),
              paste0(nt, "; tolerance = half a unit of the text's last digit + 0.005 x areas / sqrt(n - 1)"))
  }
}
s1 <- long$value[long$row_type == "group_mean" & long$aj == 6L]
add_check("text order S1", "Results p. 4504: S1 share lab rat > wild rat > ground squirrel > tree squirrel (1 = order holds)",
          as.numeric(all(diff(s1) < 0)), 1, 0,
          paste("printed S1 means", paste(long$value_as_printed[long$row_type == "group_mean" & long$aj == 6L], collapse = " > ")))

internal_check <- do.call(rbind, tc)
write.csv(internal_check, file.path(check_dir, paste0(item_name, "_internal_check.csv")), row.names = FALSE, na = "",
          fileEncoding = "UTF-8")
if (any(internal_check$status == "mismatch"))
  warning(sum(internal_check$status == "mismatch"), " internal check(s) did not pass -- values kept as printed", call. = FALSE)
message(item_name, " internal check: ", paste(names(table(internal_check$status)), table(internal_check$status),
                                              sep = " = ", collapse = ", "))
