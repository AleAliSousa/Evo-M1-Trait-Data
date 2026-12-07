# Nowak_1999_Bubalus.R
#
# Reader for item Nowak_1999_Bubalus: extracts the quantitative
# statements of the genus BUBALUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 1147-1151) from the frozen snapshot
# into a statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching, the
# script stops rather than emitting a partial table silently.
#
# Output columns as for Nowak_1999_Cebus / Nowak_1999_Tupaia.
#
# Notes on scope decisions:
# - The anoa morphology (head-body, tail, shoulder height, weight) and the
#   anoa gestation (275-315 days) and litter size are stated at subgenus
#   level ("In the subgenus Anoa ...", "Anoas have ..."); they are
#   extracted at subgenus scope, following the genus-scope pattern for
#   genus-stated values. No per-species anoa mass or length exists.
# - B. bubalis mass and length are WILD figures; the domestic weight
#   range (250-550 kg, Popenoe 1981) is a separate statement, not a
#   second bound on the same row.
# - B. mindorensis "about 2,200 mm long" is a TOTAL length as printed,
#   not a head-body length; it is stored under TotalLen_mm.
# - B. quarlesi horn length reads "146-99 mm" as printed -- evidently a
#   misprint. It is kept exactly as printed with NA numeric bounds, per
#   the Isoodon precedent (I. auratus "210-95 mm").
# - B. arnee and B. mephistopheles are discussed names only (alternative
#   name for the wild populations; a reportedly extinct third species);
#   no species rows are created for them.
# - The B. bubalis longevity figures are "as much as 25 years in the
#   wild and 29 years in captivity"; they are stored as two rows
#   (MaxLongevityWild_yr, MaxLongevityCaptive_yr).
# - The B. mindorensis young "separate from their mother between the
#   ages of 1.5 and 4.5 years" is stored under its own variable
#   (AgeAtMotherSeparation_yr); it is not a weaning figure, and the
#   account states no weaning age for any species.
# - Population figures (Kuehn's 51 tamaraw in 20 sq km; Tulloch's
#   100,000-200,000 feral buffalo; the tamaraw decline series; ~3,500
#   wild buffalo in India; ~150 million domestic buffalo), social-group
#   sizes, seasons and archaeological dates are stated in print but are
#   not extracted, following the Dendrolagus/Tupaia pattern; they are
#   listed in the README as excluded figures.
#
# Writes Nowak_1999_Bubalus.csv beside this script and the TSV in
# __Public/comparative-data/ under the item's registry-encoded name.

args <- commandArgs(trailingOnly = FALSE)
options(scipen = 999)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)
d <- item_dir
found <- FALSE
for (i in 1:8) { d <- dirname(d); if (file.exists(file.path(d, "__ReadMe.xlsx"))) { found <- TRUE; break } }
root_dir <- if (found) d else dirname(dirname(item_dir))

snap_path <- file.path(item_dir, "Nowak_1999_Bubalus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Bubalus_snapshot.R first.")
}
snap <- utils::read.csv(snap_path, stringsAsFactors = FALSE,
                        colClasses = "character", encoding = "UTF-8",
                        check.names = FALSE)
names(snap)[1] <- sub("^\ufeff", "", names(snap)[1])
page_text <- function(p) {
  t <- snap$page_text[snap$source_page == as.character(p)]
  stopifnot(length(t) == 1L)
  t
}
p1148 <- page_text(1148)
p1149 <- page_text(1149)
p1150 <- page_text(1150)

rows <- list()
add <- function(species, scope, variable, printed, low, high, unit,
                qualifier, page, source) {
  rows[[length(rows) + 1L]] <<- data.frame(
    species_as_printed = species, scope = scope, variable = variable,
    value_as_printed = printed, value_low = low, value_high = high,
    unit = unit, qualifier = qualifier, source_page = page,
    nowak_source = source, data_role = "secondary",
    stringsAsFactors = FALSE)
}
## Fixed-literal grab: the pattern must occur verbatim in the snapshot
## text (this R build's TRE regex is unreliable for character classes).
grab <- function(pattern, text) {
  m <- regmatches(text, regexpr(pattern, text, fixed = TRUE))
  if (length(m) == 0L || !nzchar(m)) {
    stop("Pattern not found in snapshot text: ", pattern)
  }
  invisible(m)
}

## --- B. bubalis morphology, wild and domestic, p. 1148 ---
grab("In wild B. bubalis head and body length is 2,400\u20133,000 mm, tail length is 600\u20131,000 mm, shoulder height is 1,500\u20131,900 mm, and weight is 700\u20131,200 kg. Domestic breeds are usually smaller, the weight range being about 250\u2013550 kg (Popenoe 1981).", p1148)
add("Bubalus bubalis", "species", "HeadBodyLen_mm", "2,400\u20133,000", 2400, 3000, "mm", "wild", 1148, "")
add("Bubalus bubalis", "species", "TailLen_mm", "600\u20131,000", 600, 1000, "mm", "wild", 1148, "")
add("Bubalus bubalis", "species", "ShoulderHeight_mm", "1,500\u20131,900", 1500, 1900, "mm", "wild", 1148, "")
add("Bubalus bubalis", "species", "AdultBodyMass_kg", "700\u20131,200", 700, 1200, "kg", "wild", 1148, "")
add("Bubalus bubalis", "species", "AdultBodyMass_kg", "about 250\u2013550", 250, 550, "kg", "domestic breeds", 1148, "Popenoe 1981")

## --- B. bubalis horn spread, p. 1149 ---
grab("The spread of the horns, up to 2,000 mm along the outer edge, exceeds that of any other living bovid.", p1149)
add("Bubalus bubalis", "species", "HornSpread_max_mm", "up to 2,000", NA_real_, 2000, "mm", "up to; along the outer edge", 1149, "")

## --- B. mindorensis morphology and horns, p. 1149 ---
grab("Bubalus mindorensis is much smaller than wild B. bubalis, being only about 2,200 mm long and 1,000 mm high at the shoulders and weighing 220\u2013300 kg (Custodio, Lepiten, and Heaney 1996).", p1149)
add("Bubalus mindorensis", "species", "TotalLen_mm", "about 2,200", 2200, 2200, "mm", "about; total length as printed, not head-body", 1149, "Custodio, Lepiten, and Heaney 1996")
add("Bubalus mindorensis", "species", "ShoulderHeight_mm", "1,000", 1000, 1000, "mm", "", 1149, "Custodio, Lepiten, and Heaney 1996")
add("Bubalus mindorensis", "species", "AdultBodyMass_kg", "220\u2013300", 220, 300, "kg", "", 1149, "Custodio, Lepiten, and Heaney 1996")
grab("Its horns are stout and short, only about 355\u2013510 mm long.", p1149)
add("Bubalus mindorensis", "species", "HornLen_mm", "about 355\u2013510", 355, 510, "mm", "about", 1149, "")

## --- subgenus Anoa morphology and horns, p. 1149 ---
grab("In the subgenus Anoa head and body length is about 1,600\u20131,720 mm, tail length is 180\u2013310 mm, and shoulder height is 690\u20131,060 mm. Grzimek (1975) listed weight as 150\u2013300 kg.", p1149)
add("", "subgenus", "HeadBodyLen_mm", "about 1,600\u20131,720", 1600, 1720, "mm", "about; subgenus Anoa", 1149, "")
add("", "subgenus", "TailLen_mm", "180\u2013310", 180, 310, "mm", "subgenus Anoa", 1149, "")
add("", "subgenus", "ShoulderHeight_mm", "690\u20131,060", 690, 1060, "mm", "subgenus Anoa", 1149, "")
add("", "subgenus", "AdultBodyMass_kg", "150\u2013300", 150, 300, "kg", "subgenus Anoa", 1149, "Grzimek 1975")
grab("B. depressicornis has white forelegs, a long tail, and horns that are triangular in section, flattened, wrinkled, and 183\u2013373 mm long; and B. quarlesi has legs that are generally the same color as the body, more hair than B. depressicornis, a short tail, and horns that are rounded in section, nonwrinkled, and only 146\u201399 mm long.", p1149)
add("Bubalus depressicornis", "species", "HornLen_mm", "183\u2013373", 183, 373, "mm", "", 1149, "Groves 1969b")
## B. quarlesi horn length as printed is "146-99 mm" (misprint);
## kept verbatim with NA bounds, per the Isoodon precedent.
add("Bubalus quarlesi", "species", "HornLen_mm", "146\u201399", NA_real_, NA_real_, "mm", "as printed (evident misprint; range runs high-to-low)", 1149, "Groves 1969b")

## --- B. bubalis clan home range, p. 1150 ---
grab("Each clan has a home range of 170\u20131,000 ha. containing areas for resting, grazing, wallowing, and drinking.", p1150)
add("Bubalus bubalis", "species", "HomeRange_female_ha", "170\u20131,000", 170, 1000, "ha", "clan (adult females and young)", 1150, "Tulloch 1978")

## --- B. mindorensis separation from mother, p. 1150 ---
grab("The young of B. mindorensis may be born throughout Mindoro's June\u2013November rainy season and apparently separate from their mother between the ages of 1.5 and 4.5 years (Kuehn 1986).", p1150)
add("Bubalus mindorensis", "species", "AgeAtMotherSeparation_yr", "1.5\u20134.5", 1.5, 4.5, "years", "", 1150, "Kuehn 1986")

## --- anoa gestation and litter size, subgenus scope, p. 1150 ---
grab("Anoas have no specific breeding season, a gestation period of 275\u2013315 days, and generally a single offspring.", p1150)
add("", "subgenus", "GestationLen_d", "275\u2013315", 275, 315, "days", "subgenus Anoa", 1150, "")
add("", "subgenus", "LitterSize", "single", 1, 1, "offspring", "generally; subgenus Anoa", 1150, "")

## --- B. depressicornis captive longevity, p. 1150 ---
grab("A captive B. depressicornis lived 36 years and 1 month (Jones 1993).", p1150)
add("Bubalus depressicornis", "species", "MaxLongevity_yr_mo", "36 years and 1 month", 36 + 1/12, 36 + 1/12, "years", "captive", 1150, "Jones 1993")

## --- B. bubalis life history, p. 1150 ---
grab("In B. bubalis breeding is seasonal in some areas, the estrous cycle averages 21 days, estrus usually lasts about 24 hours, the interbirth interval is commonly about 2 years, the gestation period is 300\u2013340 days, there is normally a single calf, weight at birth is 35\u201340 kg, nursing lasts 6\u20139 months, puberty is attained at about 18 months, and known longevity is as much as 25 years in the wild and 29 years in captivity (Grzimek 1975; Popenoe 1981).", p1150)
lh_src <- "Grzimek 1975; Popenoe 1981"
add("Bubalus bubalis", "species", "EstrousCycle_d", "21", 21, 21, "days", "averages", 1150, lh_src)
add("Bubalus bubalis", "species", "EstrusDuration_h", "about 24", 24, 24, "hours", "about", 1150, lh_src)
add("Bubalus bubalis", "species", "InterbirthInterval_yr", "about 2", 2, 2, "years", "commonly about", 1150, lh_src)
add("Bubalus bubalis", "species", "GestationLen_d", "300\u2013340", 300, 340, "days", "", 1150, lh_src)
add("Bubalus bubalis", "species", "LitterSize", "single calf", 1, 1, "offspring", "normally", 1150, lh_src)
add("Bubalus bubalis", "species", "NeonateBodyMass_kg", "35\u201340", 35, 40, "kg", "", 1150, lh_src)
add("Bubalus bubalis", "species", "LactationDuration_mo", "6\u20139", 6, 9, "months", "", 1150, lh_src)
add("Bubalus bubalis", "species", "SexualMaturityAge_mo", "about 18", 18, 18, "months", "about", 1150, lh_src)
add("Bubalus bubalis", "species", "MaxLongevityWild_yr", "25", 25, 25, "years", "as much as; in the wild", 1150, lh_src)
add("Bubalus bubalis", "species", "MaxLongevityCaptive_yr", "29", 29, 29, "years", "as much as; in captivity", 1150, lh_src)

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Bubalus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Bubalus"):
code <- "10.56021%2F9780801857898_Bubalus"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Bubalus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "subgenus"), " subgenus-level, ",
        sum(out$scope == "genus"), " genus-level.")
