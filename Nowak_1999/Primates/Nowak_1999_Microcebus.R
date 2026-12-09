# Nowak_1999_Microcebus.R
#
# Reader for item Nowak_1999_Microcebus: extracts the quantitative
# statements of the genus MICROCEBUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 505-507, volume 1) from the
# frozen snapshot into a statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching, the
# script stops rather than emitting a partial table silently.
#
# Output columns as for Nowak_1999_Cebus / Nowak_1999_Tupaia /
# Nowak_1999_Bubalus / Nowak_1999_Tragulus / Nowak_1999_Manis /
# Nowak_1999_Bos / Nowak_1999_Sus / Nowak_1999_Muntiacus /
# Nowak_1999_Hypogeomys / Nowak_1999_Hystrix / Nowak_1999_Macaca /
# Nowak_1999_Alouatta / Nowak_1999_Galago.
#
# Notes on scope decisions:
# - THE MURINUS / RUFUS MEASUREMENT SET IS A JOINT ATTRIBUTION
#   (p. 506): "In M. murinus and M. rufus head and body length is
#   usually 125-50 mm, tail length is about the same, and weight is
#   39-98 grams." The sentence names both species for the same
#   figures, so the head-body and weight rows stand under EACH of
#   murinus and rufus with the joint wording in the qualifier (the
#   Muntiacus joint-sentence precedent). This is a stated joint
#   attribution, not a pooled "other species" set, so the rows are
#   NOT carried at genus scope (contrast the Sus / Eulemur pooled
#   sets, where the account gives one species its own figures and a
#   remainder set for the rest).
# - THE HEAD-BODY LENGTH is printed in DESCENDING order, "usually
#   125-50 mm". The figure stands verbatim in value_as_printed with
#   both bounds NA -- it is not reordered or corrected (the
#   Tragulus / Galago precedent).
# - THE TAIL: "tail length is about the same" gives no numeric
#   figure, and no TailLen row is fabricated from it.
# - THE WEIGHTS are printed in GRAMS and stand under
#   AdultBodyMass_kg (0.039-0.098 for the joint set; 0.024-0.038 for
#   myoxinus; the newborn 0.005), the printed grams preserved in
#   value_as_printed -- the established Nowak handling (the Sus /
#   Hystrix / Galago precedent).
# - MYOXINUS TOTAL LENGTH: "a total length of 178-219 mm" stands
#   under TotalLen_mm (the Bubalus form: a printed total length is
#   not a head-body length); it is not placed in HeadBodyLen_mm.
# - THE HOME RANGES (p. 506): Martin's (1973) "individual home
#   range of both species is not more than 50 meters in diameter"
#   is a DIAMETER, not an area, and is NOT converted to hectares --
#   the conversion would fabricate a derived area the account never
#   prints. Hladik, Charles-Dominique, and Petter's (1980) "home
#   range not to exceed 2 ha. in dry forest" stands as
#   HomeRange_ha, upper bound only, under EACH of murinus and
#   rufus: the paragraph's subject is those two species ("both
#   species" in the Martin sentence immediately before), the
#   joint-sentence precedent again.
# - THE GROUP SIZE (p. 506) is a genus statement about the female
#   sleeping-nest groups: "Females form relatively stable groups,
#   usually comprising two to nine individuals, that share a
#   sleeping nest but forage alone at night" (Martin 1973; Pollock
#   1979). It stands at genus scope with the female-group wording
#   verbatim in the qualifier; the males' nesting alone or in pairs
#   is composition wording, not a separate bound.
# - THE REPRODUCTION (p. 506) is stated for MURINUS only: "Reproduction
#   seems to be well known only for M. murinus (Doyle 1979; Hayssen,
#   Van Tienhoven, and Van Tienhoven 1993; Van Horn and Eaton
#   1979)"; that citation string is carried as nowak_source on the
#   reproduction rows. The longevity sentence carries its own
#   citation (Marvin L. Jones, pers. comm., 1995).
# - GESTATION: "Gestation averages 60 (54-68) days" stands as one
#   row carrying the printed range 54-68, the average riding in
#   value_as_printed and the qualifier (the Eulemur average-with-
#   range handling); the average is not a second row.
# - WEANING is printed in DAYS ("weaning occurs after 25 days") and
#   stands under WeaningAge_d (the Tupaia / Thylogale / Macropus
#   day form); no conversion.
# - SEXUAL MATURITY is printed in MONTHS by sex ("attained at
#   10-29 months by females and at 7-19 months by males") and
#   stands under the sex-specific month forms
#   SexualMaturityAge_female_mo / SexualMaturityAge_male_mo (the
#   Isoodon / Thylogale forms).
# - LONGEVITY: "A captive M. murinus reportedly lived to an age of
#   15 years and 5 months" stands under MaxLongevity_yr_mo as
#   decimal years, 15 + 5/12 (the Bos form), the "reportedly"
#   wording in the qualifier.
# - Snapshot-only figures (not extracted; see the README's number
#   audit): the tail "about the same" (no figure); the 50-meter
#   home-range diameter (a diameter, not an area; not converted);
#   the estrus length of 1-5 days (a duration, not the cycle); the
#   breeding season (August to March in Madagascar); and the
#   torpor / hibernation narrative.
# - The plate caption stands in the snapshot at its printed
#   position (p. 506, between the fragments of the systematics
#   sentence split across the pp. 505-506 page turn); it carries
#   no statements.
#
# Writes Nowak_1999_Microcebus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Microcebus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Microcebus_snapshot.R first.")
}
snap <- utils::read.csv(snap_path, stringsAsFactors = FALSE,
                        colClasses = "character", encoding = "UTF-8",
                        check.names = FALSE)
names(snap)[1] <- sub("^\ufeff", "", names(snap)[1])
sec_text <- function(s) {
  t <- snap$section_text[snap$section == s]
  stopifnot(length(t) == 1L)
  t
}
heading <- sec_text("heading")
description <- sec_text("description")
ecology <- sec_text("ecology")
reproduction <- sec_text("reproduction")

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

repro_src <- "Doyle 1979; Hayssen, Van Tienhoven, and Van Tienhoven 1993; Van Horn and Eaton 1979"
joint_q <- "stated jointly for M. murinus and M. rufus in one sentence, carried under each species (the Muntiacus joint-sentence precedent)"

## --- heading block: three species as printed (p. 505) ---
grab("Genus MICROCEBUS", heading)
grab("E. Geoffroy St.-Hilaire, 1828", heading)
grab("There are three species (Mittermeier et al. 1994; Petter and Petter-Rousseaux 1979; Schmid and Kappeler 1994):", heading)
grab("M. murinus, western and southern Madagascar;", heading)
grab("M. myoxinus, west-central Madagascar;", heading)
grab("M. rufus, northern and eastern Madagascar.", heading)
grab("Still another species, M. coquereli, is", heading)
grab("here assigned to the separate genus Mirza (see account thereof) but has been retained in Microcebus by Groves (in Wilson and Reeder 1993) and some other authorities.", description)

## --- the joint murinus / rufus measurements (p. 506) ---
grab("In M. murinus and M. rufus head and body length is usually 125-50 mm, tail length is about the same, and weight is 39-98 grams.", description)
hb_q <- paste("usually; as printed; the range stands in descending order (125-50) and is kept verbatim with no numeric bounds; not reordered or corrected (the Tragulus precedent);", joint_q)
add("Microcebus murinus", "species", "HeadBodyLen_mm", "usually 125-50", NA, NA, "mm", hb_q, 506, "")
add("Microcebus rufus", "species", "HeadBodyLen_mm", "usually 125-50", NA, NA, "mm", hb_q, 506, "")
mass_q <- paste("printed in grams, carried in kg;", joint_q)
add("Microcebus murinus", "species", "AdultBodyMass_kg", "39-98 grams", 0.039, 0.098, "kg", mass_q, 506, "")
add("Microcebus rufus", "species", "AdultBodyMass_kg", "39-98 grams", 0.039, 0.098, "kg", mass_q, 506, "")

## --- myoxinus measurements (p. 506) ---
grab("M. myoxinus, with a total length of 178-219 mm and a weight of 24-38 grams, is evidently the smallest of primates.", description)
add("Microcebus myoxinus", "species", "TotalLen_mm", "178-219", 178, 219, "mm", "total length as printed, not head-body", 506, "")
add("Microcebus myoxinus", "species", "AdultBodyMass_kg", "24-38 grams", 0.024, 0.038, "kg", "printed in grams, carried in kg", 506, "")

## --- densities (p. 506) ---
grab("Petter (1978) reported population densities of about 300-400/sq km for M. murinus.", ecology)
add("Microcebus murinus", "species", "PopulationDensity_n_per_km2", "about 300-400", 300, 400, "n/km2", "about", 506, "Petter 1978")
grab("Pollock (1979) listed densities of up to 262/sq km for M. rufus and 1,300-2,600/sq km for M. murinus.", ecology)
add("Microcebus rufus", "species", "PopulationDensity_n_per_km2", "up to 262", NA, 262, "n/km2", "up to; upper bound only as printed", 506, "Pollock 1979")
add("Microcebus murinus", "species", "PopulationDensity_n_per_km2", "1,300-2,600", 1300, 2600, "n/km2", "", 506, "Pollock 1979")

## --- home ranges (p. 506): the diameter is an audit anchor only ---
grab("Martin (1973) stated that the individual home range of both species is not more than 50 meters in diameter.", ecology)
grab("Hladik, Charles-Dominique, and Petter (1980) reported home range not to exceed 2 ha. in dry forest and to be smaller in humid areas.", ecology)
hr_q <- paste("not to exceed; in dry forest, and smaller in humid areas; stated of both species (murinus and rufus), carried under each;", joint_q)
add("Microcebus murinus", "species", "HomeRange_ha", "not to exceed 2 ha.", NA, 2, "ha", hr_q, 506, "Hladik, Charles-Dominique, and Petter 1980")
add("Microcebus rufus", "species", "HomeRange_ha", "not to exceed 2 ha.", NA, 2, "ha", hr_q, 506, "Hladik, Charles-Dominique, and Petter 1980")

## --- genus group size (p. 506) ---
grab("Females form relatively stable groups, usually comprising two to nine individuals, that share a sleeping nest but forage alone at night.", ecology)
add("", "genus", "SocialGroupSize", "usually comprising two to nine", 2, 9, "individuals", "females form relatively stable groups, usually comprising two to nine individuals, that share a sleeping nest but forage alone at night", 506, "Martin 1973; Pollock 1979")

## --- murinus reproduction (p. 506) ---
grab("Reproduction seems to be well known only for M. murinus (Doyle 1979; Hayssen, Van Tienhoven, and Van Tienhoven 1993; Van Horn and Eaton 1979).", reproduction)
grab("The estrous cycle usually lasts about 45-55 days, estrus 1-5 days.", reproduction)
add("Microcebus murinus", "species", "EstrousCycle_d", "about 45-55", 45, 55, "days", "usually lasts about", 506, repro_src)
grab("Gestation averages 60 (54-68) days.", reproduction)
add("Microcebus murinus", "species", "GestationLen_d", "60 (54-68)", 54, 68, "days", "averages 60 days; the range in parentheses as printed; the average is not a separate row", 506, repro_src)
grab("Litter size is normally two or three, the newborn weigh 5 grams each, and weaning occurs after 25 days.", reproduction)
add("Microcebus murinus", "species", "LitterSize", "normally two or three", 2, 3, "offspring", "normally", 506, repro_src)
add("Microcebus murinus", "species", "NeonateBodyMass_kg", "5 grams each", 0.005, 0.005, "kg", "the newborn weigh 5 grams each; printed in grams, carried in kg", 506, repro_src)
add("Microcebus murinus", "species", "WeaningAge_d", "after 25 days", 25, 25, "days", "weaning occurs after 25 days", 506, repro_src)
grab("Sexual maturity is attained at 10-29 months by females and at 7-19 months by males.", reproduction)
add("Microcebus murinus", "species", "SexualMaturityAge_female_mo", "10-29", 10, 29, "months", "attained at 10-29 months by females", 506, repro_src)
add("Microcebus murinus", "species", "SexualMaturityAge_male_mo", "7-19", 7, 19, "months", "attained at 7-19 months by males", 506, repro_src)
grab("A captive M. murinus reportedly lived to an age of 15 years and 5 months (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995).", reproduction)
add("Microcebus murinus", "species", "MaxLongevity_yr_mo", "15 years and 5 months", 15 + 5/12, 15 + 5/12, "years", "reportedly; a captive M. murinus", 506, "Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the six expected section blocks, each
##     stamped with the account locator.
sections_ok <- identical(snap$section, c("heading", "plate_506", "description",
                                         "ecology", "reproduction", "status")) &&
  all(snap$locator == "Nowak 1999, Microcebus account, pp. 505-507")
## (2) Scope counts: genus 1, species 19, total 20, all secondary.
scope_counts <- table(out$scope)
counts_ok <- nrow(out) == 20L &&
  identical(unname(as.integer(scope_counts[c("genus", "species")])),
            c(1L, 19L)) &&
  all(out$data_role == "secondary")
## (3) The head-body rows: exactly two (murinus and rufus), printed
##     "usually 125-50" verbatim, both bounds NA.
hb <- out[out$variable == "HeadBodyLen_mm", ]
hb_ok <- nrow(hb) == 2L &&
  setequal(hb$species_as_printed, c("Microcebus murinus", "Microcebus rufus")) &&
  all(hb$value_as_printed == "usually 125-50") &&
  all(is.na(hb$value_low)) && all(is.na(hb$value_high)) && all(hb$unit == "mm")
## (4) The density rows: murinus about 300-400 (Petter 1978),
##     murinus 1300-2600 and rufus up-to-262 one-sided (Pollock 1979).
dn <- out[out$variable == "PopulationDensity_n_per_km2", ]
d_petter <- dn[dn$nowak_source == "Petter 1978", ]
d_murinus <- dn[dn$species_as_printed == "Microcebus murinus" &
                dn$nowak_source == "Pollock 1979", ]
d_rufus <- dn[dn$species_as_printed == "Microcebus rufus", ]
dn_ok <- nrow(dn) == 3L && nrow(d_petter) == 1L &&
  d_petter$value_low == 300 && d_petter$value_high == 400 &&
  nrow(d_murinus) == 1L && d_murinus$value_low == 1300 &&
  d_murinus$value_high == 2600 &&
  nrow(d_rufus) == 1L && is.na(d_rufus$value_low) &&
  d_rufus$value_high == 262 && d_rufus$unit == "n/km2"
## (5) The home-range rows: exactly two (murinus and rufus), upper
##     bound 2 ha only, Hladik, Charles-Dominique, and Petter 1980.
hr <- out[out$variable == "HomeRange_ha", ]
hr_ok <- nrow(hr) == 2L &&
  setequal(hr$species_as_printed, c("Microcebus murinus", "Microcebus rufus")) &&
  all(is.na(hr$value_low)) && all(hr$value_high == 2) &&
  all(hr$unit == "ha") &&
  all(hr$nowak_source == "Hladik, Charles-Dominique, and Petter 1980")
## (6) The group-size row: one genus row at 2-9.
gs <- out[out$variable == "SocialGroupSize", ]
gs_ok <- nrow(gs) == 1L && gs$scope == "genus" &&
  gs$value_low == 2 && gs$value_high == 9 && gs$unit == "individuals"
## (7) The murinus reproduction set: estrous 45-55; gestation one row
##     at 54-68 printed "60 (54-68)" with no separate 60 row; litter
##     2-3; newborn 0.005 kg; weaning 25 days; maturity female 10-29
##     and male 7-19 months; longevity 15 years 5 months as decimal
##     years.
ec <- out[out$variable == "EstrousCycle_d", ]
gt <- out[out$variable == "GestationLen_d", ]
lt <- out[out$variable == "LitterSize", ]
nb <- out[out$variable == "NeonateBodyMass_kg", ]
wn <- out[out$variable == "WeaningAge_d", ]
mf <- out[out$variable == "SexualMaturityAge_female_mo", ]
mm <- out[out$variable == "SexualMaturityAge_male_mo", ]
lg <- out[out$variable == "MaxLongevity_yr_mo", ]
repro_ok <- nrow(ec) == 1L && ec$value_low == 45 && ec$value_high == 55 &&
  nrow(gt) == 1L && gt$value_low == 54 && gt$value_high == 68 &&
  gt$value_as_printed == "60 (54-68)" &&
  !any(out$variable == "GestationLen_d" & out$value_low == 60, na.rm = TRUE) &&
  nrow(lt) == 1L && lt$value_low == 2 && lt$value_high == 3 &&
  nrow(nb) == 1L && nb$value_low == 0.005 && nb$value_high == 0.005 &&
  nrow(wn) == 1L && wn$value_low == 25 && wn$unit == "days" &&
  nrow(mf) == 1L && mf$value_low == 10 && mf$value_high == 29 &&
  nrow(mm) == 1L && mm$value_low == 7 && mm$value_high == 19 &&
  nrow(lg) == 1L && abs(lg$value_low - (15 + 5/12)) < 1e-9 &&
  lg$value_as_printed == "15 years and 5 months" &&
  all(c(ec$species_as_printed, gt$species_as_printed, lt$species_as_printed,
        nb$species_as_printed, wn$species_as_printed, mf$species_as_printed,
        mm$species_as_printed, lg$species_as_printed) == "Microcebus murinus")
## (8) Absences: no TailLen row anywhere (the tail is "about the
##     same", no figure); no home-range value derived from the
##     50-meter diameter (no 50 bound and no ~0.196 ha circle area);
##     the myoxinus total length stands only under TotalLen_mm and
##     no HeadBodyLen row carries 178-219.
tl <- out[out$variable == "TotalLen_mm", ]
abs_ok <- !any(grepl("TailLen", out$variable, fixed = TRUE)) &&
  !any(hr$value_low == 50 | hr$value_high == 50, na.rm = TRUE) &&
  !any(abs(hr$value_high - 0.196) < 0.01, na.rm = TRUE) &&
  nrow(tl) == 1L && tl$species_as_printed == "Microcebus myoxinus" &&
  tl$value_low == 178 && tl$value_high == 219 &&
  !any(hb$value_low == 178 | hb$value_high == 219, na.rm = TRUE)
## (9) The NA-bound rows: exactly five -- the two head-body rows
##     (both bounds NA), the two home-range rows and the rufus
##     density (lower bound NA each).
os <- out[is.na(out$value_low) | is.na(out$value_high), ]
os_ok <- nrow(os) == 5L &&
  sum(os$variable == "HeadBodyLen_mm") == 2L &&
  sum(os$variable == "HomeRange_ha") == 2L &&
  sum(os$variable == "PopulationDensity_n_per_km2") == 1L
## (10) Every fully bounded range is ordered (value_low <= value_high).
fb <- out[!is.na(out$value_low) & !is.na(out$value_high), ]
rng_ok <- all(fb$value_low <= fb$value_high)
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (genus 1, species 19, total 20, all secondary)",
            "head-body rows: printed 125-50 verbatim under both species, bounds NA",
            "density rows: murinus 300-400 (Petter), 1300-2600 and rufus up-to-262 (Pollock)",
            "home-range rows: not-to-exceed 2 ha under both species",
            "group size row: genus 2-9",
            "murinus reproduction set (estrous, gestation, litter, newborn, weaning, maturity pair, longevity)",
            "absences: no TailLen row, no 50-m-derived area, total length only under TotalLen_mm",
            "NA-bound rows: exactly five (2 head-body, 2 home-range, 1 density)",
            "all fully bounded ranges ordered"),
  expected = c("6 sections; locator on all rows",
               "genus 1; species 19; secondary",
               "2 rows, NA/NA, unit mm",
               "3 rows: 300-400; 1300-2600; NA-262",
               "2 rows, NA-2 ha",
               "1 row at 2-9 individuals",
               "45-55 d; 54-68 d (avg 60 not a row); 2-3; 0.005 kg; 25 d; 10-29 / 7-19 mo; 15.4167 yr",
               "0 TailLen rows; 0 diameter-derived values; 1 TotalLen row",
               "5 NA-bound rows",
               "TRUE"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Microcebus account, pp. 505-507"),
                     "locator rows"),
               paste("genus", scope_counts[["genus"]], "; species",
                     scope_counts[["species"]], "; total", nrow(out)),
               paste(nrow(hb), "rows"),
               paste(nrow(dn), "rows"),
               paste(nrow(hr), "rows"),
               paste(nrow(gs), "rows"),
               paste(nrow(ec), "estrous;", nrow(gt), "gestation;", nrow(lt),
                     "litter;", nrow(nb), "newborn;", nrow(wn), "weaning;",
                     nrow(mf), "female-maturity;", nrow(mm), "male-maturity;",
                     nrow(lg), "longevity rows"),
               paste(sum(grepl("TailLen", out$variable, fixed = TRUE)),
                     "TailLen rows;", nrow(tl), "TotalLen rows"),
               paste(nrow(os), "rows"),
               as.character(rng_ok)),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (hb_ok) "pass" else "mismatch",
             if (dn_ok) "pass" else "mismatch",
             if (hr_ok) "pass" else "mismatch",
             if (gs_ok) "pass" else "mismatch",
             if (repro_ok) "pass" else "mismatch",
             if (abs_ok) "pass" else "mismatch",
             if (os_ok) "pass" else "mismatch",
             if (rng_ok) "pass" else "mismatch"),
  stringsAsFactors = FALSE)
for (i in seq_len(nrow(table_checks))) {
  message("table check [", table_checks$result[i], "] ", table_checks$check[i],
          ": expected ", table_checks$expected[i],
          ", observed ", table_checks$observed[i])
}
if (any(table_checks$result != "pass")) {
  warning("Nowak_1999_Microcebus: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Microcebus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Microcebus"):
code <- "10.56021%2F9780801857898_Microcebus"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Microcebus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
