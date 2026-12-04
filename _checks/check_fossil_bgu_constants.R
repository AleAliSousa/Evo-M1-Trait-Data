# =============================================================================
# _checks/check_fossil_bgu_constants.R  --  the constants of the Fossil brain glucose map rows
#
# The six Fossil_BGU labels (__compiled/item_columns.csv, step 25) are project estimates computed by map
# expressions over two registered items (Seymour_etal_2017_TableS1, Kochiyama_etal_2018_FossilSpecimensText).
# Their constants are listed with their provenance in __compiled/derived_constants.csv. This check recomputes
# every fitted or derived constant from the items it comes from and stops if the file or the map differs:
#   - boyer_*: least squares ln BGU = b0 + b1 ln ACA + b2 ln ECV on Boyer & Harrington 2018 Table 2
#     (Boyer_Harrington_2018/Boyer_Harrington_2018_Table2.csv), Duan smearing;
#   - s4_*: Heiss et al. 2004 Table 1 rCMRGlc x Kochiyama et al. 2018 modern-human region volumes (Figure 3
#     legend) x 1.036 / 100 x group shape (Figure 3A), per cm3 of the modern-human cerebrum (1097) or
#     cerebellum (149) (Kochiyama group means).
# Run from the repository root:  Rscript _checks/check_fossil_bgu_constants.R
# =============================================================================
args <- commandArgs(TRUE); repo <- if (length(args)) args[1] else "."
reg <- suppressWarnings(readxl::read_excel(file.path(repo, "__ReadMe.xlsx"), sheet = 1))
enc <- setNames(as.character(reg[["Item encoded"]]), as.character(reg[["Item name"]]))
tsv <- function(it) read.delim(file.path(repo, "__Public", "comparative-data", paste0(sub("\\.tsv$", "", enc[[it]]), ".tsv")),
                               check.names = FALSE, stringsAsFactors = FALSE, encoding = "UTF-8")
rd <- function(p) read.csv(file.path(repo, p), check.names = FALSE, stringsAsFactors = FALSE, encoding = "UTF-8")
dc <- rd("__compiled/derived_constants.csv"); val <- setNames(dc$value, dc$constant)
num <- function(k) as.numeric(val[[k]])
fail <- character(0)
same <- function(k, x) if (abs(num(k) - x) > 1e-12 * max(1, abs(x))) fail <<- c(fail, sprintf("%s: file %s, recomputed %.17g", k, val[[k]], x))

## Boyer & Harrington 2018 Table 2 fit
cal <- rd("Boyer_Harrington_2018/Boyer_Harrington_2018_Table2.csv")
fit <- lm(log(BGU_umol_min) ~ log(ACA_mm2) + log(ECV_cc), data = cal)
same("boyer_b0", unname(coef(fit)[1])); same("boyer_b1", unname(coef(fit)[2])); same("boyer_b2", unname(coef(fit)[3]))
same("boyer_smearing", mean(exp(residuals(fit))))
if (cal$BGU_umol_min[cal$species == "Homo sapiens"] != num("bgu_modern_human")) fail <- c(fail, "bgu_modern_human differs from Table 2")
if (cal$ACA_mm2[cal$species == "Homo sapiens"] != num("aca_modern_human")) fail <- c(fail, "aca_modern_human differs from Table 2")

## Seymour's reference row
sey <- tsv("Seymour_etal_2017_TableS1"); as8 <- sey[sey$Specimen == "AS8078", ]
if (nrow(as8) != 1L || as.numeric(as8$Total_QICA_cm3_s) != 7.34 || as.numeric(as8$Foramen_radius_cm) != 0.302 ||
    as.numeric(as8$Brain_volume_cm3) != 1493) fail <- c(fail, "Seymour_etal_2017_TableS1: the AS8078 row is not 7.34 / 0.302 / 1493")

## s4 coefficients
h <- tsv("Heiss_etal_2004_TABLE1"); f3a <- tsv("Kochiyama_etal_2018_Figure3A"); leg <- tsv("Kochiyama_etal_2018_Figure3legend")
gm <- rd("Kochiyama_etal_2018/Kochiyama_etal_2018_FossilSpecimensText_groupmeans.csv")
if (gm$Cerebrum_mean_cc[gm$Group == "MH"] != num("kochiyama_MH_cerebrum") || gm$Cerebellum_mean_cc[gm$Group == "MH"] != num("kochiyama_MH_cerebellum"))
  fail <- c(fail, "Kochiyama MH group means differ from 1097 / 149")
rate <- setNames(as.numeric(h[["Both hemispheres Mean"]]), h$Region)
cw <- data.frame(reg = c(rep("Frontal lobe", 4), rep("Parietal lobe", 3), rep("Temporal lobe", 2), rep("Occipital lobe", 2),
                         rep("Cerebellar cortex", 2), "Vermis"),
                 code = c("Fr SM","Fr I","Fr O","Sm","Sm","Pa SI","Pa TP","Te SM","Te I","Oc SM","Oc I","Ce A","Ce P","Ce V"),
                 w = c(1,1,1,0.5,0.5,1,1,1,1,1,1,1,1,1), stringsAsFactors = FALSE)
mhv <- setNames(as.numeric(leg[["MH_mean_Vol.cc"]]), leg$Region_code); dens <- num("brain_density")
cbl <- c("Cerebellar cortex", "Vermis")
for (g in c("NT", "EH", "MH")) {
  rel <- setNames(as.numeric(f3a[[paste0(g, "_rel")]]), f3a$Region_code); a <- b <- ref <- 0
  for (r in unique(cw$reg)) {
    s <- cw[cw$reg == r, ]; vol <- sum(mhv[s$code] * s$w); base <- rate[[r]] * vol * dens / 100
    sh <- sum(mhv[s$code] * s$w * rel[s$code]) / vol; ref <- ref + base
    if (r %in% cbl) b <- b + base * sh / num("kochiyama_MH_cerebellum") else a <- a + base * sh / num("kochiyama_MH_cerebrum")
  }
  if (g %in% c("NT", "EH")) { same(paste0("s4_a_", g), a); same(paste0("s4_b_", g), b) } else same("s4_reference_MH", ref)
}

## every fitted or derived constant is the one written in the map's Fossil brain glucose rows
map <- rd("__compiled/item_columns.csv"); fx <- paste(map$value_col[map$dataset == "Fossil brain glucose"], collapse = " ")
for (k in dc$constant[dc$kind %in% c("fitted", "derived")])
  if (!grepl(val[[k]], fx, fixed = TRUE)) fail <- c(fail, paste0(k, " (", val[[k]], ") is not in the Fossil brain glucose map rows"))
if (length(fail)) stop("check_fossil_bgu_constants: ", length(fail), " failure(s):\n  ", paste(fail, collapse = "\n  "), call. = FALSE)
cat(sprintf("check_fossil_bgu_constants: %d constants recomputed and found in the map; OK\n", sum(dc$kind %in% c("fitted", "derived"))))
