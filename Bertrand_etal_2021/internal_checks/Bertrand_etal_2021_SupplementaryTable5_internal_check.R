## Bertrand_etal_2021_SupplementaryTable5_internal_check.R -- the paper checked against itself (build HOWTO sec. 7b)
##
## Compares Supplementary Table 5 (SI PDF p. 11; the item's frozen snapshot
## Bertrand_etal_2021_SupplementaryTable5_snapshot.csv) with the rest of the paper:
##   - the sibling snapshot Bertrand_etal_2021_SupplementaryTable4_snapshot.csv (Supplementary Table 4, SI p. 10):
##     its printed Status vs the Extinct/Extant split taken from the Methods;
##   - values printed elsewhere, typed below with their locus (constants, not data): the Methods PEQ equation
##     (article p. 12); the Type I sums of squares of Supplementary Table 1 (SI p. 7), recomputed from this table;
##     the Fisher-Pitman chi-squared of the article's Table 1 (p. 4), recomputed from this table; sample statements
##     of the Abstract (p. 1), the Methods "Dataset" section (p. 11), the Fig. 2-3 legends (pp. 3, 6) and the
##     species lists per locomotor mode in the SI code (SI p. 24); statements of the Results (p. 3, Fig. 2c) and
##     the Discussion (p. 7) tested on the printed values (1 = statement holds).
## Only reads; never writes a snapshot, CSV or TSV; never changes a value. Writes
## internal_checks/Bertrand_etal_2021_SupplementaryTable5_internal_check.csv (one row per check).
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

## ---- 1. Supplementary Table 5 (the item's frozen snapshot), parsed as in Bertrand_etal_2021_SupplementaryTable5.R ----
snap <- read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), header = FALSE, check.names = FALSE,
                 stringsAsFactors = FALSE, colClasses = "character", encoding = "UTF-8", na.strings = character(0))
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
num <- function(x) {                       # "NA" is printed (Petinomys setosus) -> NA
  out <- rep(NA_real_, length(x))
  ok  <- x != "NA"
  out[ok] <- suppressWarnings(as.numeric(x[ok]))
  if (anyNA(out[ok])) stop("Unreadable number(s) in the snapshot: ",
                           paste(x[ok][is.na(out[ok])], collapse = ", "), call. = FALSE)
  out
}
w <- as.data.frame(lapply(body[keys], num))          # numeric copy, one row per taxon
binomial <- sub("_", " ", body$species, fixed = TRUE)
binomial[binomial == "Callosciurus sp"] <- "Callosciurus sp."
family_of <- c(Paramyinae = "Ischyromyidae", Reithroparamyinae = "Ischyromyidae",
  Ischyromyinae = "Ischyromyidae", Cedromurinae = "Sciuridae", Sciurini = "Sciuridae",
  Pteromyini = "Sciuridae", Xerinae = "Sciuridae", Callosciurinae = "Sciuridae",
  Ratufinae = "Sciuridae", Aplodontinae = "Aplodontiidae", Mylagaulinae = "Aplodontiidae",
  Prosciurinae = "Aplodontiidae")
stopifnot(all(body$subfamily_tribe %in% names(family_of)))
n_specimens <- lengths(strsplit(body$collection, ";", fixed = TRUE))
sp <- body$species

## ---- 2. Values printed elsewhere in the paper (typed here; constants, not data) ----
## Methods, "Dataset" (article p. 11): the 13 extinct species (the reader takes the Extinct/Extant split from this list)
extinct <- c("Paramys copei", "Paramys delicatus", "Pseudotomus horribilis", "Pseudotomus oweni",
  "Pseudotomus petersoni", "Pseudotomus hians", "Reithroparamys delicatissimus",
  "Rapamys atramontis", "Ischyromys typus", "Cedromus wilsoni", "Protosciurus rachelae",
  "Mesogaulus paniensis", "Prosciurus relictus")
stopifnot(all(extinct %in% binomial))
status <- ifelse(binomial %in% extinct, "Extinct", "Extant")
## Methods (article p. 12): "our Ec, which is equal to: 0.42 (Body mass)^0.57"
methods_ec <- c(a = 0.42, b = 0.57)
## Supplementary Table 1 (SI p. 7): Type I sums of squares of the six non-phylogenetic models, as printed
st1_printed <- list(
  "1.EB" = c("3.126", "0.169", "0.1119", "0.1023", "3.509"),
  "1.PB" = c("0.894", "0.812", "0.33514", "0.43719", "2.47851"),
  "2.PE" = c("1.401", "0.507", "0.57039", "2.47851"),
  "2.NE" = c("1.064", "0.145", "0.18525", "1.39425"),
  "1.OB" = c("3.965", "0.033", "0.512", "4.51"),
  "2.OE" = c("3.831", "0.208", "0.4713", "4.51"))
## Article Table 1 (p. 4): permutation test chi-squared by locomotion (PEQ, neocortex %, petrosal lobule %,
## olfactory bulb %), as printed
t1_printed <- c(peq = 17.166, ns_pct = 19.879, pl_pct = 17.39, ob_pct = 11.424)
## Abstract (p. 1): "38 extinct and extant rodent species"; Methods, "Dataset" (p. 11): "42 virtual cranial endocasts",
## "12 endocasts of well-preserved crania of ischyromyids", "7 gliding, 7 arboreal, 4 scansorial, and 6 terrestrial
## species for squirrels; Aplodontia rufa was classified as fossorial", the locomotor category of each fossil genus,
## "10 Sciurinae ..., 4 Callosciurinae ..., 1 Ratufinae ..., and 9 Xerinae"; Fig. 2 and Fig. 3 legends (pp. 3, 6):
## "n = 37" for the petrosal lobule panels.
methods_n_taxa        <- 38
methods_n_pl          <- 37
methods_n_endocasts   <- 42
methods_n_ischyromyid <- 12
squirrel_modes <- c(Glider = 7, Arboreal = 7, Scansorial = 4, Terrestrial = 6)
fossil_mode <- c(Paramys = "Scansorial", Reithroparamys = "Scansorial", Rapamys = "Scansorial",
                 Pseudotomus = "Fossorial", Ischyromys = "Fossorial", Mesogaulus = "Fossorial",
                 Cedromus = "Arboreal", Protosciurus = "Arboreal", Prosciurus = "Arboreal")
extant_subfamily <- c(Sciurinae = 10, Callosciurinae = 4, Ratufinae = 1, Xerinae = 9)
## SI code section (SI p. 24): species per locomotor mode used for the PGLS lines
code_lists <- list(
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
## Results (p. 3, Fig. 2c): arboreal, gliding and terrestrial neocortex % do not overlap the fossorial range;
## Discussion (p. 7): the mountain beaver's neocortical ratio is lower than Prosciurus's; fossorial rodents have "on
## average absolutely and relatively smaller petrosal lobules compared to any other locomotor mode".

## ---- 3. Checks ----
tc <- list()
add_check <- function(check_id, basis, observed, printed, tolerance, note = "")
  tc[[length(tc) + 1L]] <<- data.frame(check_id = check_id, basis = basis, observed = round(observed, 6),
    printed = printed, difference = round(observed - printed, 6), tolerance = round(tolerance, 6),
    status = ifelse(abs(observed - printed) <= tolerance + 1e-9, "pass", "mismatch"), note = note,
    stringsAsFactors = FALSE)

## PEQ: the Methods equation does not give the printed PEQ (rounding tolerance as in the reader's power-law check)
peq_tol <- 0.005 + w$peq * 0.005 / w$bv
peq_methods <- w$bv / (methods_ec[["a"]] * w$bm^methods_ec[["b"]])
dm <- w$peq - peq_methods
add_check("peq methods equation", "rows where Ec = 0.42 x BM^0.57 (Methods p. 12) reproduces the printed PEQ (rounding)",
          sum(abs(dm) <= peq_tol), nrow(w), 0,
          sprintf(paste("printed PEQ minus Methods-equation PEQ: %.3f to %.3f; the printed PEQ reproduces the",
                        "Table 1 permutation statistic (below), so the printed equation looks inconsistent; values kept"),
                  min(dm), max(dm)))

## Supplementary Table 1: Type I sums of squares of the six non-phylogenetic models on
## log10 values, recomputed from this table. Tolerance: half a unit of the printed last digit plus
## an allowance for the 2-decimal rounding of the inputs (99.5% range from simulated rounding).
d <- data.frame(lbm = log10(w$bm), lbv = log10(w$bv), lbs = log10(w$bs), lns = log10(w$ns),
                lpl = log10(w$pl), lob = log10(w$ob), loco = factor(body$locomotion))
type1 <- function(fml) { a <- anova(lm(fml, data = d)); s <- a[["Sum Sq"]]; c(s, sum(s)) }
st1 <- list(
  "1.EB" = list(ss = type1(lbv ~ lbm + loco + lbm:loco), allow = 0.007,
    terms = c("Body mass", "Locomotion", "Body mass * Locomotion", "Residuals", "Total")),
  "1.PB" = list(ss = type1(lpl ~ lbm + loco + lbm:loco), allow = 0.0005,
    terms = c("Body mass", "Locomotion", "Body mass * Locomotion", "Residuals", "Total")),
  "2.PE" = list(ss = type1(lpl ~ lbv + loco), allow = 0.0015,
    terms = c("Endocranial volume", "Locomotion", "Residuals", "Total")),
  "2.NE" = list(ss = type1(lns ~ lbs + loco), allow = 0.0001,
    terms = c("Endocranial volume", "Locomotion", "Residuals", "Total")),
  "1.OB" = list(ss = type1(lob ~ lbm + loco), allow = 0.0005,
    terms = c("Body mass", "Locomotion", "Residuals", "Total")),
  "2.OE" = list(ss = type1(lob ~ lbv + loco), allow = 0.0015,
    terms = c("Endocranial volume", "Locomotion", "Residuals", "Total")))
for (m in names(st1)) {
  x <- st1[[m]]
  x$printed <- st1_printed[[m]]
  stopifnot(length(x$ss) == length(x$printed))
  for (k in seq_along(x$printed)) {
    half <- 0.5 * 10^-nchar(sub("^[^.]*[.]", "", x$printed[k]))
    add_check(paste("supp_table1", m, x$terms[k]),
              "Type I sum of squares recomputed from this table (log10 values) vs printed Supplementary Table 1",
              x$ss[k], as.numeric(x$printed[k]), half + x$allow,
              if (m == "2.NE" && k == 1) "printed label 'Endocranial volume'; the 2.NE predictor is endocranial surface area" else "")
  }
}

## Article Table 1: asymptotic K-sample Fisher-Pitman statistic = (n - 1) x SS between
## locomotor groups / SS total (coin::oneway_test), recomputed from the printed columns.
fp <- function(y, g) {
  ok <- !is.na(y); y <- y[ok]; g <- g[ok]
  (length(y) - 1) * sum(tapply(y, g, function(v) length(v) * (mean(v) - mean(y))^2)) /
    sum((y - mean(y))^2)
}
loco <- factor(body$locomotion)
t1 <- data.frame(var = names(t1_printed), printed = unname(t1_printed), half = c(5e-4, 5e-4, 5e-3, 5e-4),
                 allow = c(0.42, 0.007, 0.07, 0.04), stringsAsFactors = FALSE)
for (k in seq_len(nrow(t1)))
  add_check(paste("table1 chi2", t1$var[k]), "Fisher-Pitman chi-squared by locomotion vs article Table 1",
            fp(w[[t1$var[k]]], loco), t1$printed[k], t1$half[k] + t1$allow[k],
            "allowance = central 99% range of the statistic when the 2-decimal printed values are re-rounded (simulated)")

## Sample statements in the article (Methods p. 11, Fig. 2-3 legends, SI code)
add_check("n taxa", "printed rows vs 38 species (Abstract; Methods p. 11)", nrow(body), methods_n_taxa, 0)
add_check("n petrosal lobule", "non-NA petrosal lobule volumes vs n = 37 (Fig. 2-3 legends; Supp. Table 1 total Df 36)",
          sum(!is.na(w$pl)), methods_n_pl, 0)
add_check("n endocasts", "sum of collection numbers per row vs 42 endocasts (Methods p. 11)", sum(n_specimens),
          methods_n_endocasts, 0)
add_check("n ischyromyid endocasts", "collection numbers in Ischyromyidae vs 12 endocasts (Methods p. 11)",
          sum(n_specimens[family_of[body$subfamily_tribe] == "Ischyromyidae"]), methods_n_ischyromyid, 0)
squirrel_extant <- family_of[body$subfamily_tribe] == "Sciuridae" & status == "Extant"
for (mode_ in names(squirrel_modes))
  add_check(paste("extant squirrels", mode_),
            "extant squirrels per locomotor mode vs Methods p. 11 (7 gliding, 7 arboreal, 4 scansorial, 6 terrestrial)",
            sum(squirrel_extant & body$locomotion == mode_), squirrel_modes[[mode_]], 0)
add_check("Aplodontia rufa fossorial", "Aplodontia rufa classified fossorial (Methods p. 11)",
          as.numeric(body$locomotion[binomial == "Aplodontia rufa"] == "Fossorial"), 1, 0)
genus <- sub(" .*", "", binomial)
add_check("fossil locomotion", "extinct taxa whose locomotion matches the Methods genus categories (p. 11)",
          sum(status == "Extinct" & body$locomotion == fossil_mode[genus], na.rm = TRUE), length(extinct), 0)
extant_sub <- ifelse(body$subfamily_tribe %in% c("Sciurini", "Pteromyini"), "Sciurinae", body$subfamily_tribe)
for (s in names(extant_subfamily))
  add_check(paste("extant", s), "extant species per subfamily vs Methods p. 11 (10 Sciurinae, 4 Callosciurinae, 1 Ratufinae, 9 Xerinae)",
            sum(status == "Extant" & extant_sub == s), extant_subfamily[[s]], 0)
code_mode <- setNames(rep(names(code_lists), lengths(code_lists)), unlist(code_lists))
add_check("SI code locomotion lists", "rows whose locomotion matches the species lists in the SI code (p. 24)",
          sum(code_mode[sp] == body$locomotion, na.rm = TRUE), methods_n_taxa, 0)
t4_snapshot <- file.path(folder, "Bertrand_etal_2021_SupplementaryTable4_snapshot.csv")
if (file.exists(t4_snapshot)) {
  t4 <- read.csv(t4_snapshot, header = TRUE, check.names = FALSE, stringsAsFactors = FALSE,
                 colClasses = "character", encoding = "UTF-8", na.strings = character(0))
  t4_bin <- sub("Protosciurus cf. rachelae", "Protosciurus rachelae", t4$Species, fixed = TRUE)
  add_check("status vs Supp. Table 4", "rows whose Methods-based status equals the printed Status of Supplementary Table 4",
            sum(t4$Status[match(binomial, t4_bin)] == status, na.rm = TRUE), methods_n_taxa, 0)
} else warning("Supplementary Table 4 snapshot not found: status cross-check skipped")

## Results / Discussion statements tested on the printed values (1 = statement holds)
fos <- body$locomotion == "Fossorial"
for (g in c("Arboreal", "Glider", "Terrestrial")) {
  x <- w$ns_pct[body$locomotion == g]
  add_check(paste("text neocortex no overlap", g),
            "Results p. 3 (Fig. 2c): arboreal, gliding and terrestrial neocortex % do not overlap fossorial (1 = holds)",
            as.numeric(min(x) > max(w$ns_pct[fos])), 1, 0,
            sprintf("%s minimum %.2f; fossorial maximum %.2f", g, min(x), max(w$ns_pct[fos])))
}
add_check("text Aplodontia vs Prosciurus", "Discussion p. 7: mountain beaver neocortical ratio lower than Prosciurus (1 = holds)",
          as.numeric(w$ns_pct[binomial == "Aplodontia rufa"] < w$ns_pct[binomial == "Prosciurus relictus"]), 1, 0,
          sprintf("Aplodontia %.2f; Prosciurus %.2f", w$ns_pct[binomial == "Aplodontia rufa"],
                  w$ns_pct[binomial == "Prosciurus relictus"]))
pl_rel <- tapply(w$pl_pct, loco, mean, na.rm = TRUE)
pl_abs <- tapply(w$pl, loco, mean, na.rm = TRUE)
add_check("text fossorial PL relative", "Discussion p. 7: fossorial mean petrosal lobule % lowest of the five modes (1 = holds)",
          as.numeric(names(which.min(pl_rel)) == "Fossorial"), 1, 0,
          paste(sprintf("%s %.2f", names(pl_rel), pl_rel), collapse = "; "))
add_check("text fossorial PL absolute", "Discussion p. 7: fossorial mean petrosal lobule volume lowest of the five modes (1 = holds)",
          as.numeric(names(which.min(pl_abs)) == "Fossorial"), 1, 0,
          paste("mean mm3:", paste(sprintf("%s %.1f", names(pl_abs), pl_abs), collapse = "; "),
                "- gliders are lower; the statement holds for the relative measure only"))

internal_check <- do.call(rbind, tc)
write.csv(internal_check, file.path(check_dir, paste0(item_name, "_internal_check.csv")), row.names = FALSE, na = "",
          fileEncoding = "UTF-8")
if (any(internal_check$status == "mismatch"))
  warning(sum(internal_check$status == "mismatch"), " internal check(s) did not pass -- values kept as printed", call. = FALSE)
message(item_name, " internal check: ", paste(names(table(internal_check$status)), table(internal_check$status),
                                              sep = " = ", collapse = ", "))
