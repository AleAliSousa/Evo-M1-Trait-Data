## Frozen publication snapshot -> analysis CSV -> registry-authoritative public TSV.
##
## Latimer, H. B. (1938). The weights of the brain and of its parts, of the
## spinal cord and of the eyeballs in the adult cat. Journal of Comparative
## Neurology, 68(3), 395-404. https://doi.org/10.1002/cne.900680307
##
## TABLE 1 (printed p. 397, landscape): "Weights of the brain and of its parts,
## the spinal cord and the eyeballs in the adult cat" -- for fifty-two males and
## fifty-two females separately: part A, the average weights in gm. of the brain,
## spinal cord, eyeballs (both weighed together) and the four divisions of the
## brain (prosencephalon, mesencephalon, cerebellum and medulla, the pons left
## with the medulla); part B, the weights of the brain, spinal cord and eyeballs
## as percentages of the body weight; part C, the four divisions as percentages
## of the brain weight. Every average and every coefficient of variation carries
## a printed +/- value, and the last printed column gives the difference between
## the sex means divided by the probable error of the difference. SOURCE: the
## Wiley publisher PDF in this folder ('Latimer-1938-The weights of the brain
## and of i.pdf', 10 pp. = printed pp. 395-404, complete; the PDF's own download
## stamp carries the DOI above). The snapshot was transcribed by hand from the
## rendered page image (300 dpi, table page rotated upright); no OCR/text layer
## was used as numerical authority.
##
## The +/- values are never named beside the values in the paper. They are
## probable errors: the paper states its statistical formulae are those of Dunn
## (1929), the last column is expressly defined (printed p. 398) as the
## difference between the means divided by the probable error of the difference,
## and the printed +/- values recompute as probable errors from the printed
## means and coefficients of variation (27 of 28 average +/- values and 26 of
## 28 CV +/- values agree within rounding; see the in-reader checks below and
## the item README). They are carried as printed.
##
## Provenance (author provenance at data-point level): the 104 adult cats (52
## males, 52 females) were dissected and weighed fresh for this study -- the
## same material as the body-weight paper (Latimer, 1936), but the nervous-
## system weights are first published here, so the 28 sex-specific rows are
## data_role = "primary". The 14 rows for the printed DIFFERENCE / P.E. DIFF.
## column are data_role = "derived statistic": Latimer computed them from
## this table's male and female averages and their probable errors (the
## definition is printed on p. 398); they are not measurements.
##
## AMENDMENT (2026-12-09, owner's decision): as first registered (PR #186,
## registry row 1490) this item kept the difference column in the snapshot
## only, verified by the recomputation check (5) below. The owner then
## decided the 14 printed difference values are carried as analysis rows,
## flagged "derived statistic", bringing the item to 42 analysis rows. The
## snapshot is unchanged by the amendment. Two downstream re-reports are
## documented in the folder README,
## not here: Latimer (1956), Table 2, re-reports the male means for the cat in
## mg (brain stem 2980 = mesencephalon + medulla, prosencephalon 20610,
## cerebellum 3960), and a compilation already in the dataset carries the male
## brain mean (27.56 gm.) attributed to Latimer 1938. Tables 2 (correlations)
## and 3 (relative proportions, fetal columns from Latimer 1938, J. Comp.
## Neur. 68:381-394) of this paper were NOT built.
##
## PRINTED ANOMALY, kept as printed: in part C the males' Medulla coefficient
## of variation is printed as 6.74 +/- 0.04, digit for digit the females'
## Medulla average (6.74 +/- 0.04). The text (p. 398) states the part C male
## average coefficient of variation is 6.72%, which the four printed male CVs
## average 5.95 against; and the males' Medulla average +/- of 0.06 implies a
## CV of about 9.8. A CV of 9.84 in place of 6.74 satisfies both checks
## exactly. A suspected compositor's duplication of the neighbouring cell;
## the printed value stands and the checks below warn on it.
options(scipen = 999)
.sp <- local({
  for (fr in rev(sys.frames())) {
    p <- fr$ofile; if (is.null(p)) p <- fr$file
    if (is.character(p) && length(p) == 1L && grepl("\\.R$", p) && file.exists(p)) return(normalizePath(p))
  }
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1L])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run the saved item script with Rscript, source(), or RStudio Source.")
})
folder <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))
base <- folder
while (dirname(base) != base && !file.exists(file.path(base, "__ReadMe.xlsx"))) base <- dirname(base)

num <- function(x) {
  x <- trimws(x)
  x[x == "–" | x == "-"] <- NA_character_
  x <- gsub("[, ]", "", x)
  suppressWarnings(as.numeric(x))
}

raw <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), skip = 1L,
                       check.names = FALSE, colClasses = "character", na.strings = "",
                       stringsAsFactors = FALSE)
names(raw) <- c("Structure", "M_avg", "M_pm", "M_cv", "M_cvpm",
                "F_avg", "F_pm", "F_cv", "F_cvpm", "Diff")

## Walk the printed layout: part headings (A. / B. / C.) set the current part;
## rows with a numeric males average are data; anything else is a footnote.
part_measure <- c(A = "mass (gm.)", B = "percentage of body weight",
                  C = "percentage of brain weight")
dat <- list(); part <- NA_character_
for (i in seq_len(nrow(raw))) {
  s <- trimws(raw$Structure[i])
  if (grepl("^[ABC]\\.", s)) { part <- substr(s, 1L, 1L); next }
  if (is.na(num(raw$M_avg[i]))) next  # footnote row
  stopifnot(!is.na(part))
  dat[[length(dat) + 1L]] <- data.frame(
    table_part = part, structure = s,
    M_avg = num(raw$M_avg[i]), M_pm = num(raw$M_pm[i]),
    M_cv = num(raw$M_cv[i]), M_cvpm = num(raw$M_cvpm[i]),
    F_avg = num(raw$F_avg[i]), F_pm = num(raw$F_pm[i]),
    F_cv = num(raw$F_cv[i]), F_cvpm = num(raw$F_cvpm[i]),
    Diff = num(raw$Diff[i]), stringsAsFactors = FALSE)
}
dat <- do.call(rbind, dat)
stopifnot(nrow(dat) == 14L)

prov_extra <- c(
  "Medulla"  = "; medulla as printed includes the pons (left with the medulla in dissection)",
  "Eyeballs" = "; both eyeballs weighed together, as printed")
rows <- list()
for (i in seq_len(nrow(dat))) {
  for (sx in c("male", "female")) {
    pre <- if (sx == "male") "M" else "F"
    prov <- paste0("weighed fresh for this study (104 adult cats, 52 males and 52 females); ",
                   "first published here")
    if (dat$structure[i] %in% names(prov_extra)) prov <- paste0(prov, prov_extra[[dat$structure[i]]])
    rows[[length(rows) + 1L]] <- data.frame(
      species_as_published = "cat", species = "Felis catus", common_name = "Cat",
      strain = "", sex = sx, age_class = "adult", n_specimens = 52L,
      table_part = dat$table_part[i], structure = dat$structure[i],
      measure = unname(part_measure[dat$table_part[i]]),
      value_mean = dat[[paste0(pre, "_avg")]][i],
      value_dispersion_printed = dat[[paste0(pre, "_pm")]][i],
      coefficient_of_variation_pct = dat[[paste0(pre, "_cv")]][i],
      cv_dispersion_printed = dat[[paste0(pre, "_cvpm")]][i],
      dispersion_measure = "probable error (not named beside the +/- values in the paper; identified arithmetically, see README)",
      data_role = "primary", provenance = prov,
      source = item_name, stringsAsFactors = FALSE)
  }
  ## The printed DIFFERENCE / P.E. DIFF. column: one derived-statistic row per
  ## printed row (owner's decision, 2026-12-09). sex follows the registered
  ## Latimer_Sawin_1955 items' label for sex-comparison rows.
  dprov <- paste0("derived statistic computed by Latimer from this table's male and female ",
                  "averages and their probable errors (printed p. 398: the difference between ",
                  "the means divided by the probable error of the difference); not a measurement; ",
                  "the male and female averages it derives from are the two rows above it in this item")
  if (dat$structure[i] %in% names(prov_extra)) dprov <- paste0(dprov, prov_extra[[dat$structure[i]]])
  rows[[length(rows) + 1L]] <- data.frame(
    species_as_published = "cat", species = "Felis catus", common_name = "Cat",
    strain = "", sex = "male vs female", age_class = "adult", n_specimens = 104L,
    table_part = dat$table_part[i], structure = dat$structure[i],
    measure = "difference between the sex means / probable error of the difference",
    value_mean = dat$Diff[i],
    value_dispersion_printed = NA_real_,
    coefficient_of_variation_pct = NA_real_,
    cv_dispersion_printed = NA_real_,
    dispersion_measure = "not applicable: the value is itself the ratio of the sex-mean difference to its probable error; no +/- is printed for this column",
    data_role = "derived statistic", provenance = dprov,
    source = item_name, stringsAsFactors = FALSE)
}
final.dataframe <- do.call(rbind, rows)

## In-memory table checks (never written to a file). Mismatches warn; values
## stay as printed and are explained in the item README.
prim <- final.dataframe[final.dataframe$data_role == "primary", ]
diffs <- final.dataframe[final.dataframe$data_role == "derived statistic", ]
stopifnot(nrow(final.dataframe) == 42L, nrow(prim) == 28L, nrow(diffs) == 14L,
          all(prim$value_mean > 0),
          all(prim$value_dispersion_printed > 0),
          all(prim$coefficient_of_variation_pct > 0),
          all(prim$cv_dispersion_printed > 0),
          !anyNA(diffs$value_mean), all(diffs$value_mean >= 0),
          all(is.na(diffs$value_dispersion_printed)),
          all(is.na(diffs$coefficient_of_variation_pct)))
getv <- function(part, structure, sex, col = "value_mean") {
  v <- final.dataframe[[col]][final.dataframe$table_part == part &
                              final.dataframe$structure == structure &
                              final.dataframe$sex == sex]
  if (length(v)) v else NA_real_
}

## (1) Part A: the four divisions sum to the whole brain (rounding tolerance).
for (sx in c("male", "female")) {
  parts <- sum(sapply(c("Prosencephalon", "Mesencephalon", "Cerebellum", "Medulla"),
                      function(st) getv("A", st, sx)))
  brain <- getv("A", "Brain", sx)
  message(item_name, ": part A divisions sum to ", parts, " vs brain ", brain,
          " (", sx, "s; difference ", round(abs(parts - brain), 2), " gm.)")
  if (abs(parts - brain) > 0.02)
    warning(item_name, ": part A divisions do not sum to the brain weight for ", sx, "s")
}

## (2) Part C: the four percentages sum to about 100 (means of individual
## percentages; the printed male sum is 99.82 in both Table 1 and Table 3).
for (sx in c("male", "female")) {
  s <- sum(sapply(c("Prosencephalon", "Mesencephalon", "Cerebellum", "Medulla"),
                  function(st) getv("C", st, sx)))
  message(item_name, ": part C percentages sum to ", round(s, 2), " (", sx, "s)")
  if (abs(s - 100) > 0.25)
    warning(item_name, ": part C percentages sum to ", round(s, 2), " for ", sx, "s")
}

## (3) The text's stated average coefficients of variation (pp. 396-398)
## recomputed from the printed CVs. Seven of the eight reproduce exactly; the
## part C males average does not, because of the printed Medulla CV anomaly.
text_avg <- list(
  list(part = "A", structs = c("Brain", "Spinal cord", "Eyeballs"), male = 12.08, female = 10.08),
  list(part = "A", structs = c("Prosencephalon", "Mesencephalon", "Cerebellum", "Medulla"), male = 11.07, female = 10.32),
  list(part = "B", structs = c("Brain", "Spinal cord", "Eyeballs"), male = 19.32, female = 17.27),
  list(part = "C", structs = c("Prosencephalon", "Mesencephalon", "Cerebellum", "Medulla"), male = 6.72, female = 6.02))
n_avg_ok <- 0L
for (g in text_avg) {
  for (sx in c("male", "female")) {
    m <- mean(sapply(g$structs, function(st) getv(g$part, st, sx, "coefficient_of_variation_pct")))
    if (abs(m - g[[sx]]) <= 0.011) {
      n_avg_ok <- n_avg_ok + 1L
    } else {
      warning(item_name, ": text average CV for part ", g$part, " (", sx,
              "s) is ", g[[sx]], " but the printed CVs average ", round(m, 2),
              " -- the printed part C males Medulla CV (6.74) is a suspected ",
              "compositor's error for 9.84; kept as printed (see README)")
    }
  }
}
message(item_name, ": text average-CV checks reproduced: ", n_avg_ok, "/8")

## (4) Probable-error consistency of the printed CV +/- values:
## PE(CV) = 0.6745 * CV / sqrt(2N), N = 52. 26 of 28 agree within 0.10; the
## two exceptions are the part C males Medulla cell (the anomaly above) and
## the part A females Eyeballs CV +/- (printed 0.79, recomputed 0.63).
pe_cv <- function(cv) 0.6745 * cv / sqrt(2 * 52)
n_pe_ok <- 0L; pe_bad <- character()
for (i in seq_len(nrow(prim))) {
  rec <- pe_cv(prim$coefficient_of_variation_pct[i])
  if (abs(rec - prim$cv_dispersion_printed[i]) <= 0.10) {
    n_pe_ok <- n_pe_ok + 1L
  } else {
    pe_bad <- c(pe_bad, paste0(prim$table_part[i], " ", prim$structure[i],
                               " (", prim$sex[i], "s): printed +/- ",
                               prim$cv_dispersion_printed[i],
                               ", recomputed ", round(rec, 2)))
  }
}
message(item_name, ": CV +/- probable-error consistency: ", n_pe_ok, "/", nrow(prim))
if (length(pe_bad)) warning(item_name, ": CV +/- values failing the probable-error ",
                            "recomputation (kept as printed, see README): ",
                            paste(pe_bad, collapse = "; "))

## (5) The printed DIFFERENCE / P.E. DIFF. column recomputed from the printed
## averages and their +/- values: |M - F| / sqrt(PE_M^2 + PE_F^2). All 14
## agree within 0.6; the largest deviation (part C Mesencephalon, 0.50) is
## the rounding of its printed +/- 0.03 probable errors.
n_diff_ok <- 0L; max_delta <- 0
for (i in seq_len(nrow(dat))) {
  rec <- abs(dat$M_avg[i] - dat$F_avg[i]) / sqrt(dat$M_pm[i]^2 + dat$F_pm[i]^2)
  max_delta <- max(max_delta, abs(rec - dat$Diff[i]))
  if (abs(rec - dat$Diff[i]) <= 0.6) n_diff_ok <- n_diff_ok + 1L
}
message(item_name, ": difference / P.E. diff. recomputation: ", n_diff_ok,
        "/14 within 0.6 (largest deviation ", round(max_delta, 2), ")")
if (n_diff_ok < 14L) warning(item_name, ": a printed difference ratio does not recompute")

## (6) Cross-check against Table 3 (printed p. 401), whose adult columns
## re-state the part B averages (rounded to 2 dp) and the part C averages:
## all 14 adult values agree, including the part C males Medulla 6.57.
t3 <- list("B" = list("Brain" = c(1.03, 1.13), "Spinal cord" = c(0.29, 0.32),
                      "Eyeballs" = c(0.36, 0.41)),
           "C" = list("Prosencephalon" = c(74.79, 74.77), "Mesencephalon" = c(4.07, 4.23),
                      "Cerebellum" = c(14.39, 14.27), "Medulla" = c(6.57, 6.74)))
n_t3 <- 0L
for (p in c("B", "C")) for (st in names(t3[[p]])) for (k in 1:2) {
  sx <- c("male", "female")[k]
  if (isTRUE(all.equal(round(getv(p, st, sx), 2), t3[[p]][[st]][k]))) n_t3 <- n_t3 + 1L
}
message(item_name, ": Table 3 adult-column cross-check: ", n_t3, "/14")
if (n_t3 < 14L) warning(item_name, ": a part B/C average disagrees with Table 3")
message(item_name, ": table checks done (42 analysis rows from 14 printed rows: ",
        "28 primary sex-specific averages + 14 derived difference statistics)")

utils::write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")),
                 row.names = FALSE, na = "NA")
item_encoded <- NA_character_
key <- function(x) gsub("_", "", x, fixed = TRUE)
## Deviation from the West 1990 readers (documented, as in the Lange 1975
## reader): this VM has no readxl installed, so the registry lookup is
## attempted only when the package is present. The built CSV and the checks
## above do not depend on it; when the item is unregistered the outcome is
## the same either way (TSV withheld).
if (requireNamespace("readxl", quietly = TRUE)) {
  for (wb in c("__ReadMe.xlsx", "__ReadMeAddON.xlsx")) {
    f <- file.path(base, wb)
    if (is.na(item_encoded) && file.exists(f)) {
      filecodes <- readxl::read_excel(f, sheet = "Sheet1")
      i <- which(!is.na(filecodes[["Item name"]]) & key(filecodes[["Item name"]]) == key(item_name))
      if (length(i) == 1L) item_encoded <- filecodes[["Item encoded"]][i]
    }
  }
}
if (length(item_encoded) == 1L && !is.na(item_encoded) && nzchar(item_encoded) && !grepl("_$", item_encoded)) {
  out <- file.path(base, "__Public", "comparative-data")
  dir.create(out, recursive = TRUE, showWarnings = FALSE)
  utils::write.table(final.dataframe, file.path(out, paste0(item_encoded, ".tsv")),
                     sep = "\t", row.names = FALSE, quote = TRUE, na = "NA")
} else warning("Analysis CSV built; public TSV withheld until owner registration and Item encoded recalculation. No proposed identifier is treated as registry authority.")
message(item_name, ": ", nrow(final.dataframe), " analysis rows")
