## Bertrand_etal_2021_SupplementaryTable5.R -- frozen printed table -> analysis CSV + public TSV
##
## Bertrand, O. C., P\u00fcschel, H. P., Schwab, J. A., Silcox, M. T., & Brusatte, S. L. (2021). The
## impact of locomotion on the brain evolution of squirrels and close relatives. Communications
## Biology, 4, 460. https://doi.org/10.1038/s42003-021-01887-8
##
## SUPPLEMENTARY TABLE 5 (SI PDF "Supplementary Figures, Tables and Code", p. 11; journal file
## 42003_2021_1887_MOESM2_ESM.pdf): "Dataset based on various studies and new specimens (see
## material and method section for more information)." The caption adds: PEQ from the PGLS equation
## of endocranial volume vs. body mass; newly generated data printed in blue. One printed row per
## taxon: 38 species (13 extinct, 25 extant) from 42 virtual endocasts; endocranial values are
## means for Rapamys atramontis (2 endocasts), Ischyromys typus (3) and Protosciurus rachelae (2).
## 18 printed columns: subfamily/tribe, species, collection number(s), 14 values, locomotion.
##
## SNAPSHOT SOURCE (4 Dec 2026): the text layer of the SI PDF as returned by a web fetch (no PDF
## viewer was available). The text layer runs some neighbouring cells together (e.g. "856.236.43",
## "550.88148.86206.31", "AMNH 179092353.90"); they were split by the printed 2-decimal format and
## by the specimen numbers printed in Supplementary Tables 3-4. Every row passes the in-table checks
## below, and the values reproduce the sums of squares of Supplementary Table 1 and the permutation
## statistics of the article's Table 1. Species keep the printed underscores. The blue colouring
## (newly generated data) is NOT in the text layer: taxon_note gives what the Methods (p. 11) say
## is new; confirm the blue cells on the PDF during the human visual check.
## The SI PDF is not yet in this folder: download it (URL in the registry row) next to this script.
## Read as text and never edited here.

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
item_name <- tools::file_path_sans_ext(basename(.sp))   # "Bertrand_etal_2021_SupplementaryTable5"
base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})
snapshot_csv <- file.path(folder, paste0(item_name, "_snapshot.csv"))
final_csv    <- file.path(folder, paste0(item_name, ".csv"))
checks_csv   <- file.path(folder, "reference_tables", paste0(item_name, "_checks.csv"))
t4_snapshot  <- file.path(folder, "Bertrand_etal_2021_SupplementaryTable4_snapshot.csv")
tsv_dir      <- if (!is.na(base)) file.path(base, "__Public", "comparative-data") else NA
invisible(Sys.setlocale("LC_CTYPE", "en_US.UTF-8"))
if (!file.exists(snapshot_csv)) stop("Frozen manual snapshot missing: re-transcribe Supplementary ",
  "Table 5 (p. 11 of 42003_2021_1887_MOESM2_ESM.pdf, the Supplementary Information PDF).", call. = FALSE)

## 1. PACKAGES ------------------------------------------------------
library(readxl)

## 2. LOAD ----------------------------------------------------------
snap <- read.csv(snapshot_csv, header = FALSE, check.names = FALSE, stringsAsFactors = FALSE,
                 colClasses = "character", encoding = "UTF-8", na.strings = character(0))
printed_header <- c("Subfamily/tribe", "Species", "Collection number", "Body mass (g)",
  "Brain volume (cm3)", "Brain surface (mm2)", "Neocortex surface (mm2)",
  "Petrosal lobule volume (mm3)", "Olfactory bulb volume (mm3)",
  "Neocortex surface area percentage (%)", "Petrosal lobule percentage (%)",
  "Petrosal lobule percentage (%) Body mass", "Olfactory bulb percentage (%)",
  "Olfactory bulb percentage (%) Body mass", "Predicted (Brain vs. Body size)",
  "Residuals (Brain vs. Body size)", "PEQ", "Locomotion")
stopifnot(ncol(snap) == 18L, nrow(snap) == 39L,
          identical(unname(unlist(snap[1, ])), printed_header))
body <- snap[-1, ]
keys <- c("bm", "bv", "bs", "ns", "pl", "ob", "ns_pct", "pl_pct", "pl_pct_bm", "ob_pct",
          "ob_pct_bm", "predicted", "residual", "peq")
names(body) <- c("subfamily_tribe", "species", "collection", keys, "locomotion")
rownames(body) <- NULL
locomotor_modes <- c("Arboreal", "Fossorial", "Glider", "Scansorial", "Terrestrial")
stopifnot(!anyDuplicated(body$species), all(body$locomotion %in% locomotor_modes))

num <- function(x) {                       # "NA" is printed (Petinomys setosus) -> NA
  out <- rep(NA_real_, length(x))
  ok  <- x != "NA"
  out[ok] <- suppressWarnings(as.numeric(x[ok]))
  if (anyNA(out[ok])) stop("Unreadable number(s) in the snapshot: ",
                           paste(x[ok][is.na(out[ok])], collapse = ", "), call. = FALSE)
  out
}
w <- as.data.frame(lapply(body[keys], num))          # numeric copy, one row per taxon
stopifnot(sum(is.na(as.matrix(w))) == 3L, all(is.na(w[body$species == "Petinomys_setosus",
                                                         c("pl", "pl_pct", "pl_pct_bm")])))

## 3. CLEAN (long: one row per printed value) -----------------------
binomial <- sub("_", " ", body$species, fixed = TRUE)
binomial[binomial == "Callosciurus sp"] <- "Callosciurus sp."

## Fossil vs extant: the 13 extinct species named in the Methods (article p. 11); the same split is
## printed as "Status" in Supplementary Table 4 (checked below when that snapshot is present).
extinct <- c("Paramys copei", "Paramys delicatus", "Pseudotomus horribilis", "Pseudotomus oweni",
  "Pseudotomus petersoni", "Pseudotomus hians", "Reithroparamys delicatissimus",
  "Rapamys atramontis", "Ischyromys typus", "Cedromus wilsoni", "Protosciurus rachelae",
  "Mesogaulus paniensis", "Prosciurus relictus")
stopifnot(all(extinct %in% binomial))
status <- ifelse(binomial %in% extinct, "Extinct", "Extant")

## Families as the article groups them (Methods p. 11: ischyromyids; squirrels incl. Cedromus;
## aplodontiids incl. Prosciurus and Mesogaulus)
family_of <- c(Paramyinae = "Ischyromyidae", Reithroparamyinae = "Ischyromyidae",
  Ischyromyinae = "Ischyromyidae", Cedromurinae = "Sciuridae", Sciurini = "Sciuridae",
  Pteromyini = "Sciuridae", Xerinae = "Sciuridae", Callosciurinae = "Sciuridae",
  Ratufinae = "Sciuridae", Aplodontinae = "Aplodontiidae", Mylagaulinae = "Aplodontiidae",
  Prosciurinae = "Aplodontiidae")
stopifnot(all(body$subfamily_tribe %in% names(family_of)))
n_specimens <- lengths(strsplit(body$collection, ";", fixed = TRUE))

## What the Methods (p. 11-13) and the Supplementary Table 4 caption say about single taxa
taxon_note <- c(
  "Paramys copei" = "body mass from the cheek-tooth area equation (all other taxa: cranial length; Methods p. 11)",
  "Pseudotomus petersoni" = "neocortical surface: half surface measured and doubled (limited preservation; Methods p. 11)",
  "Reithroparamys delicatissimus" = paste("rostral endocast re-segmented to measure areas missing in the earlier",
    "reconstruction (Methods p. 11; SI Fig. 3a); neocortical surface: half surface measured and doubled"),
  "Rapamys atramontis" = "endocranial values = mean of 2 endocasts; body mass from the cranial length of AMNH 128706 (Supp. Table 4 caption)",
  "Ischyromys typus" = "endocranial values = mean of 3 endocasts; body mass from the cranial length of ROMV 1007 (Supp. Table 4 caption)",
  "Protosciurus rachelae" = paste("endocranial values = mean of 2 endocasts; body mass from the cranial length of",
    "YPM 14736 (Supp. Table 4 caption); printed 'Protosciurus cf. rachelae' in Supp. Tables 3-4"),
  "Xerus rutilus" = "olfactory bulb and petrosal lobule volumes and neocortical surface obtained for the first time (Methods p. 11)",
  "Marmota marmota" = "endocast presented for the first time (CT at McGill QBIn, 2018; Methods p. 11; SI Fig. 3c)",
  "Cynomys ludovicianus" = "endocast presented for the first time (CT at McGill QBIn, 2018; Methods p. 11; SI Fig. 3b)",
  "Urocitellus richardsonii" = "endocast presented for the first time (CT at McGill QBIn, 2018; Methods p. 11; SI Fig. 3d)",
  "Prosciurus relictus" = "new estimate of the neocortical surface (caudal margin from Prosciurus aff. saskatchewaensis; Methods p. 11)",
  "Petinomys setosus" = "lacks petrosal lobules (Methods p. 13): the three petrosal lobule columns are printed NA",
  "Tamias minimus" = "printed 'Eutamias_minimus' in Supp. Table 6")
stopifnot(all(names(taxon_note) %in% binomial))
new_taxa  <- c("Marmota marmota", "Cynomys ludovicianus", "Urocitellus richardsonii")
data_role <- ifelse(binomial %in% new_taxa, "primary", "both")

## Row-level issues kept as printed and flagged
row_flag <- rep("", nrow(body))
dup <- body$collection == "USNM 294865"
stopifnot(sum(dup) == 2L)
row_flag[dup] <- paste("collection number USNM 294865 is printed for both Funisciurus pyrropus and",
  "Callosciurus sp. (Supp. Tables 3-5; different scan settings in Table 3): one is probably a slip; kept as printed")

measures <- data.frame(
  key = keys,
  measure = c("body mass", "endocranial volume", "endocranial surface area",
    "neocortical surface area", "petrosal lobule volume", "olfactory bulb volume",
    "neocortical surface area, % of endocranial surface area",
    "petrosal lobule volume, % of endocranial volume",
    "petrosal lobule volume, % of body mass",
    "olfactory bulb volume, % of endocranial volume",
    "olfactory bulb volume, % of body mass",
    "predicted value, brain vs. body size regression",
    "residual, brain vs. body size regression",
    "phylogenetic encephalization quotient (PEQ)"),
  unit = c("g", "cm3", "mm2", "mm2", "mm3", "mm3", "%", "%", "%", "%", "%",
           "not stated", "not stated (log scale)", "ratio"),
  value_type = c("estimate", rep("measured", 5), rep("derived", 5), "model output",
                 "model output", "derived"),
  method = c(
    "estimated from cranial length (equation of Bertrand et al. 2016, article ref. 85); Paramys copei from cheek-tooth area",
    "virtual endocast from X-ray CT (Avizo); endocranial cavity filled after closing gaps with the magic wand tool",
    "surface of the virtual endocast (Avizo generate-surface tool)",
    paste("neocortex isolated on the endocast surface: orbitotemporal canal laterally, circular fissure",
          "anteriorly, confluence of the sinuses dorsally; superior sagittal sinus included"),
    "isolated in the segmentation editor; anterior semicircular canals as boundary with the cerebellum (whole paraflocculus)",
    "Avizo volume-edit tool",
    "computed by the authors: 100 x neocortical surface / endocranial surface (checked)",
    "computed by the authors: 100 x petrosal lobule volume (mm3) / endocranial volume (mm3) (checked)",
    "computed by the authors: 100 x petrosal lobule volume (cm3) / body mass (g) (checked)",
    "computed by the authors: 100 x olfactory bulb volume (mm3) / endocranial volume (mm3) (checked)",
    "computed by the authors: 100 x olfactory bulb volume (cm3) / body mass (g) (checked)",
    "authors' regression of endocranial volume on body mass; model and scale not stated; not recomputable from the table",
    "authors' regression of log endocranial volume on body mass (SI Fig. 2a); not recomputable from the table",
    paste("endocranial volume / expected volume from the PGLS of endocranial volume on body mass; the printed",
          "values follow Ec = 0.482 x BM^0.530, not the Methods equation Ec = 0.42 x BM^0.57 (see checks)")),
  stringsAsFactors = FALSE)

long <- do.call(rbind, lapply(seq_len(nrow(measures)), function(m) {
  k <- measures$key[m]
  data.frame(src_row = seq_len(nrow(body)), m = m, key = k,
             measure_as_printed = printed_header[3 + m], measure = measures$measure[m],
             unit = measures$unit[m], value = w[[k]], value_as_printed = body[[k]],
             value_type = measures$value_type[m], method = measures$method[m],
             stringsAsFactors = FALSE)
}))
long <- long[order(long$src_row, long$m), ]
rownames(long) <- NULL
r <- long$src_row
value_flag <- ifelse(long$value_as_printed == "NA",
  "printed NA: Petinomys setosus lacks petrosal lobules (Methods p. 13)", "")
flag <- ifelse(row_flag[r] != "" & value_flag != "", paste(row_flag[r], value_flag, sep = "; "),
               paste0(row_flag[r], value_flag))
note <- unname(taxon_note[binomial[r]])
note[is.na(note)] <- ""

final.dataframe <- data.frame(
  record_id = sprintf("r%04d", seq_len(nrow(long))), row_type = "data",
  species_as_published = body$species[r], Species = binomial[r], status = status[r],
  family = unname(family_of[body$subfamily_tribe[r]]),
  subfamily_tribe_as_published = body$subfamily_tribe[r],
  collection_number_as_published = body$collection[r], n_specimens = n_specimens[r],
  locomotion = body$locomotion[r], measure_as_printed = long$measure_as_printed,
  measure = long$measure, unit = long$unit, value = long$value,
  value_as_printed = long$value_as_printed, value_type = long$value_type, flag = flag,
  taxon_note = note, method = long$method, data_role = data_role[r],
  source_location = "Supplementary Table 5, SI PDF p. 11 (42003_2021_1887_MOESM2_ESM.pdf)",
  stringsAsFactors = FALSE)
stopifnot(nrow(final.dataframe) == 532L)

## 4. CHECKS (printed values are never changed by a check) ----------
ck <- list()
add <- function(id, basis, obs, exp, tol, note = "") ck[[length(ck) + 1]] <<- data.frame(
  check_id = id, basis = basis, observed = round(obs, 6), expected = exp,
  difference = round(obs - exp, 6), tolerance = round(tol, 6),
  status = ifelse(abs(obs - exp) <= tol + 1e-9, "pass", "mismatch"), note = note,
  stringsAsFactors = FALSE)
sp <- body$species

## 4a. printed percentages = component / total x 100 (in-table relations). Tolerance: half a unit
## of the printed last digit (0.005) plus the relative rounding of the two printed inputs.
pct_def <- data.frame(
  key = c("ns_pct", "pl_pct", "pl_pct_bm", "ob_pct", "ob_pct_bm"),
  numer = c("ns", "pl", "pl", "ob", "ob"), denom = c("bs", "bv", "bm", "bv", "bm"),
  scale = c(100, 100 / 1000, 100 / 1000, 100 / 1000, 100 / 1000),
  basis = c("100 x neocortex surface / brain surface vs printed neocortex %",
            "100 x petrosal lobule (mm3) / (1000 x brain volume (cm3)) vs printed petrosal lobule %",
            "100 x petrosal lobule (mm3 / 1000) / body mass (g) vs printed petrosal lobule % body mass",
            "100 x olfactory bulb (mm3) / (1000 x brain volume (cm3)) vs printed olfactory bulb %",
            "100 x olfactory bulb (mm3 / 1000) / body mass (g) vs printed olfactory bulb % body mass"),
  stringsAsFactors = FALSE)
for (j in seq_len(nrow(pct_def))) for (i in seq_len(nrow(w))) {
  x <- w[[pct_def$numer[j]]][i]; den <- w[[pct_def$denom[j]]][i]
  if (is.na(x)) next                       # printed NA (Petinomys setosus petrosal lobules)
  est <- pct_def$scale[j] * x / den
  add(paste(pct_def$key[j], sp[i]), pct_def$basis[j], est, w[[pct_def$key[j]]][i],
      0.005 + est * (0.005 / x + 0.005 / den), "in-table relation; rounding of the printed values")
}

## 4b. PEQ. (i) The Methods equation (article p. 12: Ec = 0.42 x body mass^0.57) does not give the
## printed PEQ; (ii) the printed PEQ follows one power law fitted to the 38 printed rows (row-wise
## internal-consistency check; it would expose a misread PEQ, brain volume or body mass).
peq_tol <- 0.005 + w$peq * 0.005 / w$bv
peq_methods <- w$bv / (0.42 * w$bm^0.57)
dm <- w$peq - peq_methods
add("peq methods equation", "rows where Ec = 0.42 x BM^0.57 (Methods p. 12) reproduces the printed PEQ (rounding)",
    sum(abs(dm) <= peq_tol), nrow(w), 0,
    sprintf(paste("printed PEQ minus Methods-equation PEQ: %.3f to %.3f; the printed PEQ reproduces the",
                  "Table 1 permutation statistic (below), so the printed equation looks inconsistent; values kept"),
            min(dm), max(dm)))
fit <- lm(log10(w$bv / w$peq) ~ log10(w$bm))
pa <- 10^unname(coef(fit)[1]); pb <- unname(coef(fit)[2])
for (i in seq_len(nrow(w)))
  add(paste("peq_powerlaw", sp[i]),
      "brain volume / (a x body mass^b) vs printed PEQ; a, b fitted to the 38 printed rows (internal consistency)",
      w$bv[i] / (pa * w$bm[i]^pb), w$peq[i], peq_tol[i] + 0.001,
      sprintf("fitted Ec = %.4f x BM^%.4f; tolerance = PEQ and brain-volume rounding + 0.001", pa, pb))

## 4c. Supplementary Table 1 (SI p. 7): Type I sums of squares of the six non-phylogenetic models on
## log10 values, recomputed from this table. Tolerance: half a unit of the printed last digit plus
## an allowance for the 2-decimal rounding of the inputs (99.5% range from simulated rounding).
d <- data.frame(lbm = log10(w$bm), lbv = log10(w$bv), lbs = log10(w$bs), lns = log10(w$ns),
                lpl = log10(w$pl), lob = log10(w$ob), loco = factor(body$locomotion))
type1 <- function(fml) { a <- anova(lm(fml, data = d)); s <- a[["Sum Sq"]]; c(s, sum(s)) }
st1 <- list(
  "1.EB" = list(ss = type1(lbv ~ lbm + loco + lbm:loco), allow = 0.007,
    terms = c("Body mass", "Locomotion", "Body mass * Locomotion", "Residuals", "Total"),
    printed = c("3.126", "0.169", "0.1119", "0.1023", "3.509")),
  "1.PB" = list(ss = type1(lpl ~ lbm + loco + lbm:loco), allow = 0.0005,
    terms = c("Body mass", "Locomotion", "Body mass * Locomotion", "Residuals", "Total"),
    printed = c("0.894", "0.812", "0.33514", "0.43719", "2.47851")),
  "2.PE" = list(ss = type1(lpl ~ lbv + loco), allow = 0.0015,
    terms = c("Endocranial volume", "Locomotion", "Residuals", "Total"),
    printed = c("1.401", "0.507", "0.57039", "2.47851")),
  "2.NE" = list(ss = type1(lns ~ lbs + loco), allow = 0.0001,
    terms = c("Endocranial volume", "Locomotion", "Residuals", "Total"),
    printed = c("1.064", "0.145", "0.18525", "1.39425")),
  "1.OB" = list(ss = type1(lob ~ lbm + loco), allow = 0.0005,
    terms = c("Body mass", "Locomotion", "Residuals", "Total"),
    printed = c("3.965", "0.033", "0.512", "4.51")),
  "2.OE" = list(ss = type1(lob ~ lbv + loco), allow = 0.0015,
    terms = c("Endocranial volume", "Locomotion", "Residuals", "Total"),
    printed = c("3.831", "0.208", "0.4713", "4.51")))
for (m in names(st1)) {
  x <- st1[[m]]
  stopifnot(length(x$ss) == length(x$printed))
  for (k in seq_along(x$printed)) {
    half <- 0.5 * 10^-nchar(sub("^[^.]*[.]", "", x$printed[k]))
    add(paste("supp_table1", m, x$terms[k]),
        "Type I sum of squares recomputed from this table (log10 values) vs printed Supplementary Table 1",
        x$ss[k], as.numeric(x$printed[k]), half + x$allow,
        if (m == "2.NE" && k == 1) "printed label 'Endocranial volume'; the 2.NE predictor is endocranial surface area" else "")
  }
}

## 4d. Article Table 1 (p. 4): asymptotic K-sample Fisher-Pitman statistic = (n - 1) x SS between
## locomotor groups / SS total (coin::oneway_test), recomputed from the printed columns.
fp <- function(y, g) {
  ok <- !is.na(y); y <- y[ok]; g <- g[ok]
  (length(y) - 1) * sum(tapply(y, g, function(v) length(v) * (mean(v) - mean(y))^2)) /
    sum((y - mean(y))^2)
}
loco <- factor(body$locomotion)
t1 <- data.frame(var = c("peq", "ns_pct", "pl_pct", "ob_pct"),
                 printed = c(17.166, 19.879, 17.39, 11.424), half = c(5e-4, 5e-4, 5e-3, 5e-4),
                 allow = c(0.42, 0.007, 0.07, 0.04), stringsAsFactors = FALSE)
for (k in seq_len(nrow(t1)))
  add(paste("table1 chi2", t1$var[k]), "Fisher-Pitman chi-squared by locomotion vs article Table 1",
      fp(w[[t1$var[k]]], loco), t1$printed[k], t1$half[k] + t1$allow[k],
      "allowance = central 99% range of the statistic when the 2-decimal printed values are re-rounded (simulated)")

## 4e. Sample statements in the article (Methods p. 11, Fig. 2-3 legends, SI code)
add("n taxa", "printed rows vs 38 species (Abstract; Methods p. 11)", nrow(body), 38, 0)
add("n petrosal lobule", "non-NA petrosal lobule volumes vs n = 37 (Fig. 2-3 legends; Supp. Table 1 total Df 36)",
    sum(!is.na(w$pl)), 37, 0)
add("n endocasts", "sum of collection numbers per row vs 42 endocasts (Methods p. 11)", sum(n_specimens), 42, 0)
add("n ischyromyid endocasts", "collection numbers in Ischyromyidae vs 12 endocasts (Methods p. 11)",
    sum(n_specimens[family_of[body$subfamily_tribe] == "Ischyromyidae"]), 12, 0)
squirrel_extant <- family_of[body$subfamily_tribe] == "Sciuridae" & status == "Extant"
squirrel_modes  <- c(Glider = 7, Arboreal = 7, Scansorial = 4, Terrestrial = 6)
for (mode_ in names(squirrel_modes))
  add(paste("extant squirrels", mode_),
      "extant squirrels per locomotor mode vs Methods p. 11 (7 gliding, 7 arboreal, 4 scansorial, 6 terrestrial)",
      sum(squirrel_extant & body$locomotion == mode_), squirrel_modes[[mode_]], 0)
add("Aplodontia rufa fossorial", "Aplodontia rufa classified fossorial (Methods p. 11)",
    as.numeric(body$locomotion[binomial == "Aplodontia rufa"] == "Fossorial"), 1, 0)
fossil_mode <- c(Paramys = "Scansorial", Reithroparamys = "Scansorial", Rapamys = "Scansorial",
                 Pseudotomus = "Fossorial", Ischyromys = "Fossorial", Mesogaulus = "Fossorial",
                 Cedromus = "Arboreal", Protosciurus = "Arboreal", Prosciurus = "Arboreal")
genus <- sub(" .*", "", binomial)
add("fossil locomotion", "extinct taxa whose locomotion matches the Methods genus categories (p. 11)",
    sum(status == "Extinct" & body$locomotion == fossil_mode[genus], na.rm = TRUE), 13, 0)
extant_sub <- ifelse(body$subfamily_tribe %in% c("Sciurini", "Pteromyini"), "Sciurinae", body$subfamily_tribe)
for (s in c("Sciurinae", "Callosciurinae", "Ratufinae", "Xerinae"))
  add(paste("extant", s), "extant species per subfamily vs Methods p. 11 (10 Sciurinae, 4 Callosciurinae, 1 Ratufinae, 9 Xerinae)",
      sum(status == "Extant" & extant_sub == s),
      c(Sciurinae = 10, Callosciurinae = 4, Ratufinae = 1, Xerinae = 9)[[s]], 0)
code_lists <- list(   # SI code section p. 24: species per locomotor mode used for the PGLS lines
  Arboreal = c("Protoxerus_stangeri", "Heliosciurus_rufobrachium", "Callosciurus_sp",
    "Sciurus_carolinensis", "Sciurus_granatensis", "Tamiasciurus_hudsonicus",
    "Protosciurus_rachelae", "Ratufa_affinis", "Cedromus_wilsoni", "Prosciurus_relictus"),
  Fossorial = c("Aplodontia_rufa", "Mesogaulus_paniensis", "Ischyromys_typus", "Pseudotomus_oweni",
    "Pseudotomus_petersoni", "Pseudotomus_hians", "Pseudotomus_horribilis"),
  Glider = c("Pteromyscus_pulverulentus", "Aeromys_tephromelas", "Pteromys_volans",
    "Petaurista_petaurista", "Hylopetes_spadiceus", "Petinomys_setosus", "Glaucomys_volans"),
  Scansorial = c("Paraxerus_cepapi", "Funisciurus_pyrropus", "Tamias_minimus", "Dremomys_rufigenis",
    "Rapamys_atramontis", "Reithroparamys_delicatissimus", "Paramys_copei", "Paramys_delicatus"),
  Terrestrial = c("Xerus_rutilus", "Cynomys_ludovicianus", "Urocitellus_richardsonii",
    "Marmota_marmota", "Lariscus_insignis", "Rhinosciurus_laticaudatus"))
code_mode <- setNames(rep(names(code_lists), lengths(code_lists)), unlist(code_lists))
add("SI code locomotion lists", "rows whose locomotion matches the species lists in the SI code (p. 24)",
    sum(code_mode[sp] == body$locomotion, na.rm = TRUE), 38, 0)
if (file.exists(t4_snapshot)) {
  t4 <- read.csv(t4_snapshot, header = TRUE, check.names = FALSE, stringsAsFactors = FALSE,
                 colClasses = "character", encoding = "UTF-8", na.strings = character(0))
  t4_bin <- sub("Protosciurus cf. rachelae", "Protosciurus rachelae", t4$Species, fixed = TRUE)
  add("status vs Supp. Table 4", "rows whose Methods-based status equals the printed Status of Supplementary Table 4",
      sum(t4$Status[match(binomial, t4_bin)] == status, na.rm = TRUE), 38, 0)
} else warning("Supplementary Table 4 snapshot not found: status cross-check skipped")

## 4f. Results / Discussion statements tested on the printed values (1 = statement holds)
fos <- body$locomotion == "Fossorial"
for (g in c("Arboreal", "Glider", "Terrestrial")) {
  x <- w$ns_pct[body$locomotion == g]
  add(paste("text neocortex no overlap", g),
      "Results p. 3 (Fig. 2c): arboreal, gliding and terrestrial neocortex % do not overlap fossorial (1 = holds)",
      as.numeric(min(x) > max(w$ns_pct[fos])), 1, 0,
      sprintf("%s minimum %.2f; fossorial maximum %.2f", g, min(x), max(w$ns_pct[fos])))
}
add("text Aplodontia vs Prosciurus", "Discussion p. 7: mountain beaver neocortical ratio lower than Prosciurus (1 = holds)",
    as.numeric(w$ns_pct[binomial == "Aplodontia rufa"] < w$ns_pct[binomial == "Prosciurus relictus"]), 1, 0,
    sprintf("Aplodontia %.2f; Prosciurus %.2f", w$ns_pct[binomial == "Aplodontia rufa"],
            w$ns_pct[binomial == "Prosciurus relictus"]))
pl_rel <- tapply(w$pl_pct, loco, mean, na.rm = TRUE)
pl_abs <- tapply(w$pl, loco, mean, na.rm = TRUE)
add("text fossorial PL relative", "Discussion p. 7: fossorial mean petrosal lobule % lowest of the five modes (1 = holds)",
    as.numeric(names(which.min(pl_rel)) == "Fossorial"), 1, 0,
    paste(sprintf("%s %.2f", names(pl_rel), pl_rel), collapse = "; "))
add("text fossorial PL absolute", "Discussion p. 7: fossorial mean petrosal lobule volume lowest of the five modes (1 = holds)",
    as.numeric(names(which.min(pl_abs)) == "Fossorial"), 1, 0,
    paste("mean mm3:", paste(sprintf("%s %.1f", names(pl_abs), pl_abs), collapse = "; "),
          "- gliders are lower; the statement holds for the relative measure only"))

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
         " -- register it first (Bertrand_etal_2021_registry_rows.csv).", call. = FALSE)
  write.table(final.dataframe, file.path(tsv_dir, paste0(item_encoded, ".tsv")),
              sep = "\t", row.names = FALSE, na = "", fileEncoding = "UTF-8")
} else warning("__Public not mounted; TSV not written -- copy later")
cat("Built", item_name, ":", nrow(final.dataframe), "rows x", ncol(final.dataframe), "cols\n")
