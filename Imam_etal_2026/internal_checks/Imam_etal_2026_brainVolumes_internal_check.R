## Imam_etal_2026_brainVolumes_internal_check.R -- the five brainVolumes items against the article text and figures
##
## Imam, N., Kielo, M., Trude, B. M., & Finlay, B. L. (2026). Dual computational systems in the development and
##   evolution of mammalian brains. Sci Adv, 12(17), eaec6112. https://doi.org/10.1126/sciadv.aec6112
##
## The five items Imam_etal_2026_brainVolumes{Stephan91Insectivora, Stephan81, Reep07, Finlay2011, Baron96} are
## the five sheets of one frozen workbook (brainVolumes.xlsx, Zenodo deposit 10.5281/zenodo.18158106). The article
## analyses them together, so this one check covers all five. It compares the sheets with what the article prints:
##   - Results and the Fig. 1A and Fig. 2 legends: "182 mammalian species across 10 taxonomic groups"; Fig. 2
##     legend: "Amygdala volumes were available separately from the olfactory system for 102 of the 182 species
##     analyzed"; Methods: the source of each group (refs. 15, 16, 21-23) and "We omitted an outlier insectivore
##     species (Geogale aurita)".
##   - Fig. 1A/1B and Fig. 2B/2C statistics. Methods: ordinary least squares of ln(structure volume) on ln(core),
##     core = medulla + mesencephalon + diencephalon + striatum; the olfactory system = "olfactory bulb, olfactory
##     cortex, olfactory tubercle including other medial forebrain nuclei, and the amygdala". Per sheet that is
##     Bulbus Olfactorius + Paleocortex + Amygdala (stephan91insectivora), Bulbus olfactorius + Bulbus olfactorius
##     accessorius + Lobus piriformis (stephan81; the lobus piriformis holds the amygdala), Paleocortex + Amygdala
##     (reep07, which has no olfactory bulb column), obulb + paleo (finlay2011, no amygdala column) and
##     MOB + PAL + AMY (baron96). A second variant, with reep07 contributing Paleocortex only, is also tested.
## The printed values are typed below as constants with their locus (they are not data). A statistic passes when it
## rounds to the printed value (tolerance: half a unit of the printed last decimal).
## Only reads; never writes a snapshot, CSV or TSV; never changes a value. Writes
## internal_checks/Imam_etal_2026_brainVolumes_internal_check.csv (one row per check).
##
## Outputs of 2026-12-08 were written by a Python mirror of this script: R NOT RUN (Python parity).

options(scipen = 999)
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
check_dir <- dirname(.sp)                                     # <Paper>/internal_checks
folder    <- dirname(check_dir)                               # the paper folder
item_name <- sub("_internal_check$", "", tools::file_path_sans_ext(basename(.sp)))   # Imam_etal_2026_brainVolumes
frozen <- file.path(folder, "brainVolumes.xlsx")
if (!file.exists(frozen)) stop("Frozen workbook missing: ", frozen, call. = FALSE)
library(readxl)

## ---- 1. Read the five sheets (the readers guard the layouts; rows and columns are fixed here) ----
rd <- function(sheet) suppressMessages(readxl::read_excel(frozen, sheet = sheet, col_names = FALSE, col_types = "list"))
tx <- function(raw, rows, j) vapply(rows, function(r) { v <- raw[[j]][[r]]
  if (length(v) == 0L || is.na(v)) NA_character_ else trimws(gsub("[[:space:]]+", " ", gsub("\u00a0", " ", as.character(v), fixed = TRUE))) },
  character(1), USE.NAMES = FALSE)
nm <- function(raw, rows, j) vapply(rows, function(r) { v <- raw[[j]][[r]]
  if (length(v) == 0L || !is.numeric(v) || is.na(v)) stop("non-numeric cell: row ", r, ", column ", j, call. = FALSE)
  as.numeric(v) }, numeric(1), USE.NAMES = FALSE)
carry <- function(x) { for (i in seq_along(x)[-1]) if (is.na(x[i])) x[i] <- x[i - 1L]; x }

s91 <- rd("stephan91insectivora"); r91 <- 3:28
s81 <- rd("stephan81");            r81 <- setdiff(3:80, c(31L, 53L))
r07 <- rd("reep07");               rr7 <- 2:30
f11 <- rd("finlay2011");           rf1 <- 2:5
b96 <- rd("baron96");              rb6 <- 3:49
stopifnot(identical(tx(s91, 1L, 2L), "Medulla oblongata"), identical(tx(s81, 1L, 3L), "Total brain"),
          identical(tx(r07, 1L, 4L), "Medulla"), identical(tx(f11, 1L, 2L), "mes"), identical(tx(b96, 1L, 2L), "OBL"),
          !anyNA(tx(s81, r81, 2L)), identical(tx(s81, c(31L, 53L), 1L), c("Prosimians", "Simians")))
g81  <- carry(vapply(2:80, function(r) if (is.na(tx(s81, r, 2L))) tx(s81, r, 1L) else NA_character_, character(1)))[match(r81, 2:80)]
ord7 <- carry(tx(r07, 1:30, 1L))[rr7]
fam7 <- carry(tx(r07, 1:30, 2L))[rr7]
grp7 <- ifelse(ord7 == "Order Carnivora" & fam7 %in% c("Family Otariidae", "Family Phocidae"), "pinnipeds",
        ifelse(ord7 == "Order Carnivora", "carnivores",
        ifelse(ord7 %in% c("Order Artiodactyla", "Order Perissodactyla"), "ungulates",
        ifelse(ord7 == "Order Xenarthra", "xenarthrans", ifelse(ord7 == "Order Sirenia", "sirenians (manatee)", NA_character_)))))
d <- rbind(
  data.frame(sheet = "stephan91insectivora", group = "insectivores", label = tx(s91, r91, 1L),
             core = nm(s91, r91, 2L) + nm(s91, r91, 3L) + nm(s91, r91, 5L) + nm(s91, r91, 9L), neo = nm(s91, r91, 14L),
             hip = nm(s91, r91, 12L), olf = nm(s91, r91, 7L) + nm(s91, r91, 8L) + nm(s91, r91, 11L),
             olf_alt = nm(s91, r91, 7L) + nm(s91, r91, 8L) + nm(s91, r91, 11L), amygdala = TRUE, stringsAsFactors = FALSE),
  data.frame(sheet = "stephan81", group = tolower(g81), label = tx(s81, r81, 2L),
             core = nm(s81, r81, 4L) + nm(s81, r81, 5L) + nm(s81, r81, 6L) + nm(s81, r81, 7L), neo = nm(s81, r81, 14L),
             hip = nm(s81, r81, 11L), olf = nm(s81, r81, 8L) + nm(s81, r81, 9L) + nm(s81, r81, 10L),
             olf_alt = nm(s81, r81, 8L) + nm(s81, r81, 9L) + nm(s81, r81, 10L), amygdala = FALSE, stringsAsFactors = FALSE),
  data.frame(sheet = "reep07", group = grp7, label = tx(r07, rr7, 3L),
             core = nm(r07, rr7, 4L) + nm(r07, rr7, 6L) + nm(r07, rr7, 7L) + nm(r07, rr7, 8L), neo = nm(r07, rr7, 14L),
             hip = nm(r07, rr7, 12L), olf = nm(r07, rr7, 11L) + nm(r07, rr7, 10L), olf_alt = nm(r07, rr7, 11L),
             amygdala = TRUE, stringsAsFactors = FALSE),
  data.frame(sheet = "finlay2011", group = "mouse (Mus musculus)", label = tx(f11, rf1, 1L),
             core = nm(f11, rf1, 5L) + nm(f11, rf1, 2L) + nm(f11, rf1, 3L) + nm(f11, rf1, 9L), neo = nm(f11, rf1, 12L),
             hip = nm(f11, rf1, 11L), olf = nm(f11, rf1, 10L) + nm(f11, rf1, 13L), olf_alt = nm(f11, rf1, 10L) + nm(f11, rf1, 13L),
             amygdala = FALSE, stringsAsFactors = FALSE),
  data.frame(sheet = "baron96", group = "megachiropterans", label = tx(b96, rb6, 1L),
             core = nm(b96, rb6, 2L) + nm(b96, rb6, 3L) + nm(b96, rb6, 5L) + nm(b96, rb6, 9L), neo = nm(b96, rb6, 14L),
             hip = nm(b96, rb6, 12L), olf = nm(b96, rb6, 7L) + nm(b96, rb6, 8L) + nm(b96, rb6, 11L),
             olf_alt = nm(b96, rb6, 7L) + nm(b96, rb6, 8L) + nm(b96, rb6, 11L), amygdala = TRUE, stringsAsFactors = FALSE))
if (anyNA(d$group)) stop("unmapped reep07 order or family", call. = FALSE)

## ---- 2. Checks ----
ck <- list()
add <- function(check_id, basis, observed, printed, difference, tolerance, ok, note = "")
  ck[[length(ck) + 1L]] <<- data.frame(check_id = check_id, basis = basis, observed = observed, printed = printed,
    difference = difference, tolerance = tolerance, status = ifelse(is.na(ok), "not_evaluable", ifelse(ok, "pass", "mismatch")),
    note = note, stringsAsFactors = FALSE)
f4 <- function(x) sprintf("%.4f", x)
count_check <- function(id, basis, obs, prn, note = "")
  add(id, basis, as.character(obs), as.character(prn), obs - prn, 0, obs == prn, note)

count_check("text_rows_182", "rows across the five sheets vs '182 mammalian species' (Results; Fig. 1A and Fig. 2 legends)",
            nrow(d), 182L, paste0("per sheet: ", paste(names(table(factor(d$sheet, unique(d$sheet)))),
            table(factor(d$sheet, unique(d$sheet))), sep = " ", collapse = ", "),
            "; the 4 finlay2011 rows are mouse strains, and two tenrecs appear in two sheets (Microgale dobsoni and M. talazaci in stephan91insectivora, Nesogale dobsoni and N. talazaci in stephan81)"))
count_check("text_groups_10", "taxonomic groups vs '10 taxonomic groups' (Results; Fig. 1A legend)", length(unique(d$group)), 10L,
            paste0("groups as in Methods: ", paste(unique(d$group), collapse = ", "),
                   "; reep07 rows are grouped by their printed order and family (Otariidae and Phocidae = pinnipeds)"))
count_check("text_amygdala_102", "rows with an Amygdala column vs 'available separately ... for 102 of the 182 species' (Fig. 2 legend)",
            sum(d$amygdala), 102L, "stephan91insectivora 26 + reep07 29 + baron96 47; stephan81 prints the amygdala inside Lobus piriformis, finlay2011 has none")
count_check("text_geogale_omitted", "labels naming Geogale vs 'We omitted an outlier insectivore species (Geogale aurita)' (Methods)",
            sum(grepl("Geogale", d$label, fixed = TRUE)), 0L, "")

notes <- c(stephan91insectivora = tx(s91, 31L, 1L), stephan81 = tx(s81, 83L, 1L), reep07 = tx(r07, 33L, 1L),
           finlay2011 = tx(f11, 8L, 1L), baron96 = tx(b96, 52L, 1L))
refs <- c(stephan91insectivora = "ref. 21: H. Stephan, G. Baron, H. D. Frahm, Insectivora: With a Stereotaxic Atlas of the Hedgehog Brain (Springer, 2012), vol. 1.",
          stephan81 = "ref. 22: H. Stephan, H. Frahm, G. Baron, New and revised data on volumes of brain structures in insectivores and primates. Folia Primatol. 35, 1-29 (1981).",
          reep07 = "ref. 15: R. Reep, B. Finlay, R. Darlington, The limbic system in mammalian brain evolution.",
          finlay2011 = "ref. 16: B. L. Finlay, F. Hinz, R. B. Darlington, Mapping behavioural evolution onto brain evolution: The strategic roles of conserved organization in individuals and species. Philos. Trans. R. Soc. Lond. B Biol. Sci. 366, 2111-2123 (2011).",
          baron96 = "ref. 23: G. Baron, H. Stephan, H. D. Frahm, Comparative Neurobiology in Chiroptera (Birkhauser Verlag, Basel, 1996), vol. 1.")
keys <- c(stephan91insectivora = "insectivora: with a stereotaxic atlas of the hedgehog brain",
          stephan81 = "new and revised data on volumes of brain structures in insectivores and primates",
          reep07 = "the limbic system in mammalian brain evolution",
          finlay2011 = "mapping behavioural evolution onto brain evolution",
          baron96 = "comparative neurobiology in chiroptera")
for (s in names(keys)) {
  ok <- grepl(keys[[s]], tolower(notes[[s]]), fixed = TRUE) && grepl(keys[[s]], tolower(refs[[s]]), fixed = TRUE)
  add(paste0("text_source_", s), paste0("sheet '", s, "' note names the work the Methods cite for this group"),
      notes[[s]], refs[[s]], NA_real_, NA_real_, ok,
      if (s == "baron96") "the sheet note gives 'Vol. 3' (Brain characteristics in functional systems ...); the reference list gives vol. 1" else "")
}

ols <- function(y) {
  f <- stats::lm(log(y) ~ log(d$core)); ci <- stats::confint(f)[2, ]
  list(slope = unname(stats::coef(f)[2]), lo = unname(ci[1]), hi = unname(ci[2]), r = stats::cor(log(d$core), log(y)),
       res = unname(stats::resid(f)))
}
stat_check <- function(id, basis, x, printed, note = "") {
  p <- as.numeric(printed)
  add(id, basis, f4(x), printed, round(x - p, 4), 0.005, abs(x - p) < 0.005 + 1e-9, note)
}
neo <- ols(d$neo); hip <- ols(d$hip); olf <- ols(d$olf); alt <- ols(d$olf_alt)
loc1 <- "Fig. 1A legend"; loc2 <- "Fig. 2B legend"
stat_check("fig1a_neocortex_slope", paste0("neocortex: slope of ln(volume) on ln(core) vs 'beta = 1.40' (", loc1, ")"), neo$slope, "1.40")
stat_check("fig1a_neocortex_ci_low", paste0("neocortex: lower 95% CI of the slope vs '1.37' (", loc1, ")"), neo$lo, "1.37")
stat_check("fig1a_neocortex_ci_high", paste0("neocortex: upper 95% CI of the slope vs '1.43' (", loc1, ")"), neo$hi, "1.43")
stat_check("fig1a_neocortex_r", paste0("neocortex: Pearson r of ln(volume) and ln(core) vs 'r = 0.99' (", loc1, ")"), neo$r, "0.99")
for (v in c("methods", "reep07_paleocortex_only")) {
  o <- if (v == "methods") olf else alt
  nt <- if (v == "methods") "olfactory system as in Methods; reep07 = Paleocortex + Amygdala" else
        "variant: reep07 contributes Paleocortex only (its Amygdala left out); other sheets as in Methods"
  stat_check(paste0("fig1a_olfactory_slope_", v), paste0("olfactory system: slope vs 'beta = 0.66' (", loc1, "; repeated in ", loc2, ")"), o$slope, "0.66", nt)
  stat_check(paste0("fig1a_olfactory_ci_low_", v), paste0("olfactory system: lower 95% CI vs '0.63' (", loc1, ")"), o$lo, "0.63", nt)
  stat_check(paste0("fig1a_olfactory_ci_high_", v), paste0("olfactory system: upper 95% CI vs '0.69' (", loc1, ")"), o$hi, "0.69", nt)
  stat_check(paste0("fig1a_olfactory_r_", v), paste0("olfactory system: Pearson r vs 'r = 0.95' (", loc1, ")"), o$r, "0.95", nt)
  stat_check(paste0("fig1b_residual_r_olfactory_neocortex_", v),
             "correlation of the olfactory and neocortex residuals vs 'r = -0.63' (Fig. 1B legend)", stats::cor(o$res, neo$res), "-0.63", nt)
  stat_check(paste0("fig2c_residual_r_olfactory_hippocampus_", v),
             "correlation of the olfactory and hippocampus residuals vs 'r = 0.46' (Fig. 2C legend)", stats::cor(o$res, hip$res), "0.46", nt)
}
stat_check("fig2b_hippocampus_slope", paste0("hippocampus: slope vs 'beta = 0.83' (", loc2, ")"), hip$slope, "0.83")
stat_check("fig2b_hippocampus_ci_low", paste0("hippocampus: lower 95% CI vs '0.81' (", loc2, ")"), hip$lo, "0.81")
stat_check("fig2b_hippocampus_ci_high", paste0("hippocampus: upper 95% CI vs '0.85' (", loc2, ")"), hip$hi, "0.85")
stat_check("fig2b_hippocampus_r", paste0("hippocampus: Pearson r vs 'r = 0.99' (", loc2, ")"), hip$r, "0.99")

internal_checks <- do.call(rbind, ck)
write.csv(internal_checks, file.path(check_dir, paste0(item_name, "_internal_check.csv")), row.names = FALSE, na = "",
          fileEncoding = "UTF-8")
if (any(internal_checks$status == "mismatch"))
  warning(sum(internal_checks$status == "mismatch"), " internal check(s) did not pass -- values kept as printed", call. = FALSE)
message(item_name, " internal check: ", paste(names(table(internal_checks$status)), table(internal_checks$status),
                                              sep = " = ", collapse = ", "))
