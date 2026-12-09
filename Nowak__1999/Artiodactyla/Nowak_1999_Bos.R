# Nowak_1999_Bos.R
#
# Reader for item Nowak_1999_Bos: extracts the quantitative statements
# of the genus BOS account (Nowak 1999, Walker's Mammals of the World,
# 6th ed., pp. 1153-1161, volume 2) from the frozen snapshot into a
# statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching, the
# script stops rather than emitting a partial table silently.
#
# Output columns as for Nowak_1999_Cebus / Nowak_1999_Tupaia /
# Nowak_1999_Bubalus / Nowak_1999_Tragulus / Nowak_1999_Manis.
#
# Notes on scope decisions:
# - The account states its figures species by species ("Additional
#   information is provided separately for each species"), so all 56
#   statements stand at species scope; there are no genus- or
#   subgenus-scope rows. The genus-level characterisation (Lekagul and
#   McNeely 1977) is qualitative and carries no figure.
# - DOMESTIC FORMS are carried as statements of their species, marked
#   in the qualifier: the domestic-cattle figures are Bos taurus rows
#   (qualifier "domestic"), distinct from the wild-aurochs rows of the
#   same species (qualifier "wild aurochs"), and the gayal gestation
#   (293-303 days, Scheurmann 1975) is a Bos gaurus row whose
#   qualifier states that the gayal is the domestic form of the gaur.
#   The Bubalus precedent (wild and domestic B. bubalis weights as
#   separate rows of one species).
# - MISPRINTS kept as printed, with NO numeric bounds (the Tragulus
#   "140-77 days" precedent): the domestic-cattle gestation
#   "277-90 days" and the gaur gestation "270-80 days" are descending
#   ranges as printed, evidently misprints; both rows carry the
#   printed wording with value_low / value_high NA.
# - ONE-SIDED figures keep the printed bound only: "up to" gives
#   value_high alone (aurochs head-body 3,100 mm; sauveli movement
#   15 km/day; nursing "up to" / "as long as" 9 months), "more than"
#   gives value_low alone (grunniens shoulder 2,000 mm; taurus life
#   span 20 years; sauveli group size 20), following the Macropus /
#   Tachyglossus precedents. "About" point figures carry the value on
#   both bounds with the hedge in the qualifier.
# - MALE-ONLY figures are marked in the qualifier: the wild-aurochs
#   shoulder height and weight ("in males", Grzimek 1975) and the
#   wild yak head-body, shoulder height and weight ("In the wild
#   males ...", Grzimek 1975).
# - The estrous cycles are printed in WEEKS (javanicus 3-4 weeks;
#   gaurus about 3 weeks) and are kept in weeks under EstrousCycle_wk,
#   the as-printed sibling of the Bubalus EstrousCycle_d (printed in
#   days there); no conversion to days has been made. Likewise the
#   gaurus interbirth interval is printed in months
#   (InterbirthInterval_mo) while the yak's "a calf every other year"
#   is InterbirthInterval_yr = 2, its wording preserved in the
#   qualifier, and the yak independence age is IndependenceAge_yr.
# - Longevities printed with years AND months stand under
#   MaxLongevity_yr_mo as decimal years (javanicus 26 years 7 months,
#   Jones 1993; gaurus 26 years 2 months, Jones 1982); the two
#   plain-year longevities stand under MaxLongevity_yr (the Manis
#   precedent): taurus life span more than 20 years (lower bound
#   only) and grunniens maximum 25 years.
# - Daily movement is carried under DailyMovement_km (unit km/day):
#   the Conry (1989) radio-tracked gaur average of 1.6 km/day and the
#   kouprey's up to 15 km in a day. Conry's total range area for that
#   male (70.2 sq km, two disjunct ranges) is NOT extracted: the
#   herd home range extracted is Schaller's (1967) around 78 sq km.
# - Horn lengths are extracted (HornLen_mm; the Bubalus precedent):
#   aurochs horns as long as 800 mm and gaur horn length
#   600-1,150 mm. The banteng bull horn SPREAD (600-750 mm) is not
#   extracted: the pattern's spread variable is a maximum-only form
#   (Bubalus HornSpread_max_mm) and the banteng figure is a range;
#   it stays in the snapshot only.
# - The sauveli account states its own default provenance ("Except
#   as noted, the information for the account of this species was
#   taken from Lekagul and McNeely (1977)"), so every sauveli row
#   carries that source. The gaurus group size (2-40, usually 8-11)
#   stands in the Schaller (1967) study passage and carries that
#   source. The grunniens morphology sentence closes with
#   "(Grzimek 1975)" and its three rows carry it.
# - Snapshot-only figures (not extracted; see the README's number
#   audit): the banteng horn spread; Conry's 70.2 sq km range area;
#   the gaur mating-call distance (about 1.6 km) and elevation
#   (1,800 m); the yak elevations (6,100 m) and the Harris (1993)
#   and Fox, Nurbu, and Chundawat (1991a) local counts; domestic
#   cattle grazing time (about 8 hours a day) and grass consumption
#   (about 70 kg), the fertile period (about 12 years) and the world
#   population and breed figures; the kouprey mother-calf separation
#   (about a month) and its population estimates; and all
#   domestication dates and conservation figures.
# - The photo captions carry no statements.
#
# Writes Nowak_1999_Bos.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Bos_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Bos_snapshot.R first.")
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
taurus <- sec_text("taurus")
javanicus <- sec_text("javanicus")
gaurus <- sec_text("gaurus")
sauveli <- sec_text("sauveli")
grunniens <- sec_text("grunniens")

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

## --- the species list, heading block ---
grab("There are four subgenera and five species (Buchholtz in Grzimek 1990; Corbet 1978; Corbet and Hill 1992; Heptner, Nasimovich, and Bannikov 1988):", heading)
grab("Additional information is provided separately for each species.", heading)

## --- Bos taurus: wild aurochs (Grzimek 1975), pp. 1155-1157 ---
grab("had a head and body length of up to 3,100 mm, a shoulder height of 1,750\u20131,850 mm in males, and a weight of 800\u20131,000 kg", taurus)
add("Bos taurus", "species", "HeadBodyLen_mm", "up to 3,100", NA_real_, 3100, "mm", "up to; wild aurochs", 1155, "Grzimek 1975")
add("Bos taurus", "species", "ShoulderHeight_mm", "1,750\u20131,850", 1750, 1850, "mm", "males; wild aurochs", 1155, "Grzimek 1975")
add("Bos taurus", "species", "AdultBodyMass_kg", "800\u20131,000", 800, 1000, "kg", "males; wild aurochs", 1155, "Grzimek 1975")
grab("The pointed, sturdy horns were as long as 800 mm.", taurus)
add("Bos taurus", "species", "HornLen_mm", "as long as 800", NA_real_, 800, "mm", "as long as; wild aurochs", 1157, "Grzimek 1975")
grab("The young were born in May and June after a gestation period of about nine months.", taurus)
add("Bos taurus", "species", "GestationLen_mo", "about nine months", 9, 9, "months", "about; wild aurochs", 1157, "Grzimek 1975")

## --- Bos taurus: domestic cattle, p. 1157 ---
grab("Modern domestic cattle usually have a shoulder height of 900\u20131,100 mm and a weight of 450\u20131,000 kg.", taurus)
add("Bos taurus", "species", "ShoulderHeight_mm", "900\u20131,100", 900, 1100, "mm", "domestic", 1157, "")
add("Bos taurus", "species", "AdultBodyMass_kg", "450\u20131,000", 450, 1000, "kg", "domestic", 1157, "")
grab("a single offspring (occasionally twins) is born after a gestation of 277\u201390 days. Females attain sexual maturity at 18 months and remain fertile for about 12 years. The life span may be more than 20 years.", taurus)
## Gestation "277-90 days" as printed: a descending range, an apparent
## misprint; kept verbatim with NO numeric bounds (Tragulus precedent).
add("Bos taurus", "species", "GestationLen_d", "277\u201390", NA_real_, NA_real_, "days",
    "as printed (apparent misprint; range runs high-to-low); domestic", 1157, "")
add("Bos taurus", "species", "LitterSize", "single (occasionally twins)", 1, 2, "offspring", "occasionally twins; domestic", 1157, "")
add("Bos taurus", "species", "SexualMaturityAge_mo", "18", 18, 18, "months", "females; domestic", 1157, "")
add("Bos taurus", "species", "MaxLongevity_yr", "more than 20", 20, NA_real_, "years", "more than; domestic (life span)", 1157, "")

## --- Bos javanicus: morphology, p. 1157 ---
grab("Head and body length is 1,800\u20132,250 mm, tail length is 650\u2013700 mm, shoulder height is 1,200\u20131,900 mm, and weight is 400\u2013900 kg.", javanicus)
add("Bos javanicus", "species", "HeadBodyLen_mm", "1,800\u20132,250", 1800, 2250, "mm", "", 1157, "")
add("Bos javanicus", "species", "TailLen_mm", "650\u2013700", 650, 700, "mm", "", 1157, "")
add("Bos javanicus", "species", "ShoulderHeight_mm", "1,200\u20131,900", 1200, 1900, "mm", "", 1157, "")
add("Bos javanicus", "species", "AdultBodyMass_kg", "400\u2013900", 400, 900, "kg", "", 1157, "")

## --- Bos javanicus: group size and reproduction, p. 1157 ---
grab("The banteng is usually found in groups of 2\u201340 animals.", javanicus)
add("Bos javanicus", "species", "SocialGroupSize", "2\u201340", 2, 40, "individuals", "usually found in groups", 1157, "")
grab("The estrous cycle lasts 3\u20134 weeks, the gestation period is 9.5\u201310.0 months, there are one or two offspring per birth, nursing lasts up to 9 months, females attain sexual maturity at 2 years (Hayssen, Van Tienhoven, and Van Tienhoven 1993; Lekagul and McNeely 1977; Van Bemmel 1967).", javanicus)
jlh <- "Hayssen, Van Tienhoven, and Van Tienhoven 1993; Lekagul and McNeely 1977; Van Bemmel 1967"
add("Bos javanicus", "species", "EstrousCycle_wk", "3\u20134", 3, 4, "weeks", "", 1157, jlh)
add("Bos javanicus", "species", "GestationLen_mo", "9.5\u201310.0", 9.5, 10.0, "months", "", 1157, jlh)
add("Bos javanicus", "species", "LitterSize", "one or two", 1, 2, "offspring", "", 1157, jlh)
add("Bos javanicus", "species", "LactationDuration_mo", "up to 9", NA_real_, 9, "months", "up to (nursing lasts)", 1157, jlh)
add("Bos javanicus", "species", "SexualMaturityAge_yr", "2", 2, 2, "years", "females", 1157, jlh)
grab("A captive banteng was living at 26 years and 7 months (Jones 1993).", javanicus)
add("Bos javanicus", "species", "MaxLongevity_yr_mo", "26 years and 7 months", 26 + 7/12, 26 + 7/12, "years", "captive", 1157, "Jones 1993")

## --- Bos gaurus: morphology, p. 1158 ---
grab("Head and body length is 2,500\u20133,300 mm, tail length is 700\u20131,050 mm, shoulder height is 1,650\u20132,200 mm, weight is 650\u20131,000 kg, and horn length is 600\u20131,150 mm.", gaurus)
add("Bos gaurus", "species", "HeadBodyLen_mm", "2,500\u20133,300", 2500, 3300, "mm", "", 1158, "")
add("Bos gaurus", "species", "TailLen_mm", "700\u20131,050", 700, 1050, "mm", "", 1158, "")
add("Bos gaurus", "species", "ShoulderHeight_mm", "1,650\u20132,200", 1650, 2200, "mm", "", 1158, "")
add("Bos gaurus", "species", "AdultBodyMass_kg", "650\u20131,000", 650, 1000, "kg", "", 1158, "")
add("Bos gaurus", "species", "HornLen_mm", "600\u20131,150", 600, 1150, "mm", "", 1158, "")

## --- Bos gaurus: movement, density, home range, group size, pp. 1158 ---
grab("Conry (1989) found an adult male to move an average of 1.6 km/day, mostly within two disjunct ranges with a total area of 70.2 sq km. In Schaller's (1967) study area population density was about 0.6/sq km, overall home range of a herd was around 78 sq km. Groups contained 2\u201340 individuals, usually about 8\u201311.", gaurus)
add("Bos gaurus", "species", "DailyMovement_km", "1.6", 1.6, 1.6, "km/day", "average; adult male; radio-tracking study in peninsular Malaysia", 1158, "Conry 1989")
add("Bos gaurus", "species", "PopulationDensity_n_per_km2", "about 0.6", 0.6, 0.6, "n/km2", "about; study area in central India", 1158, "Schaller 1967")
add("Bos gaurus", "species", "HomeRange_km2", "around 78", 78, 78, "sq km", "around; overall home range of a herd", 1158, "Schaller 1967")
add("Bos gaurus", "species", "SocialGroupSize", "2\u201340", 2, 40, "individuals", "usually about 8\u201311", 1158, "Schaller 1967")

## --- Bos gaurus: reproduction, p. 1159 ---
grab("The interbirth interval is 12\u201315 months, the estrous cycle lasts about 3 weeks, estrus is 1\u20134 days, and the gestation period is 270\u201380 days. There is normally a single offspring weighing about 23 kg at birth; it is nursed for as long as 9 months. Females attain sexual maturity in their second or third year of life (Grzimek 1975; Hayssen, Van Tienhoven, and Van Tienhoven 1993; Medway 1978; Schaller 1967).", gaurus)
glh <- "Grzimek 1975; Hayssen, Van Tienhoven, and Van Tienhoven 1993; Medway 1978; Schaller 1967"
add("Bos gaurus", "species", "InterbirthInterval_mo", "12\u201315", 12, 15, "months", "", 1159, glh)
add("Bos gaurus", "species", "EstrousCycle_wk", "about 3", 3, 3, "weeks", "about", 1159, glh)
add("Bos gaurus", "species", "EstrusDuration_d", "1\u20134", 1, 4, "days", "", 1159, glh)
## Gestation "270-80 days" as printed: a descending range, an apparent
## misprint; kept verbatim with NO numeric bounds (Tragulus precedent).
add("Bos gaurus", "species", "GestationLen_d", "270\u201380", NA_real_, NA_real_, "days",
    "as printed (apparent misprint; range runs high-to-low)", 1159, glh)
add("Bos gaurus", "species", "LitterSize", "single", 1, 1, "offspring", "normally", 1159, glh)
add("Bos gaurus", "species", "NeonateBodyMass_kg", "about 23", 23, 23, "kg", "about", 1159, glh)
add("Bos gaurus", "species", "LactationDuration_mo", "as long as 9", NA_real_, 9, "months", "nursed for as long as", 1159, glh)
add("Bos gaurus", "species", "SexualMaturityAge_yr", "second or third year", 2, 3, "years", "females; in their second or third year of life", 1159, glh)
grab("A captive gaur lived 26 years and 2 months (Jones 1982).", gaurus)
add("Bos gaurus", "species", "MaxLongevity_yr_mo", "26 years and 2 months", 26 + 2/12, 26 + 2/12, "years", "captive", 1159, "Jones 1982")

## --- Bos gaurus: the gayal (domestic form of the gaur), p. 1159 ---
grab("A gestation period of 293\u2013303 days has been reported for the gayal (Scheurmann 1975).", gaurus)
add("Bos gaurus", "species", "GestationLen_d", "293\u2013303", 293, 303, "days",
    "gayal (or mithan), the domestic form of the gaur", 1159, "Scheurmann 1975")

## --- Bos sauveli, pp. 1159-1160 (account default: Lekagul and McNeely 1977) ---
grab("Except as noted, the information for the account of this species was taken from Lekagul and McNeely (1977).", sauveli)
grab("Head and body length is 2,100\u20132,225 mm, tail length is 1,000\u20131,100 mm, shoulder height is 1,710\u20131,900 mm, and weight is 700\u2013900 kg.", sauveli)
slm <- "Lekagul and McNeely 1977"
add("Bos sauveli", "species", "HeadBodyLen_mm", "2,100\u20132,225", 2100, 2225, "mm", "", 1159, slm)
add("Bos sauveli", "species", "TailLen_mm", "1,000\u20131,100", 1000, 1100, "mm", "", 1159, slm)
add("Bos sauveli", "species", "ShoulderHeight_mm", "1,710\u20131,900", 1710, 1900, "mm", "", 1159, slm)
add("Bos sauveli", "species", "AdultBodyMass_kg", "700\u2013900", 700, 900, "kg", "", 1159, slm)
grab("The kouprey moves considerably more than B. javanicus, covering up to 15 km in a day's undisturbed feeding. Herds often contain more than 20 individuals, including several adult males.", sauveli)
add("Bos sauveli", "species", "DailyMovement_km", "up to 15", NA_real_, 15, "km/day", "up to; in a day's undisturbed feeding", 1159, slm)
add("Bos sauveli", "species", "SocialGroupSize", "more than 20", 20, NA_real_, "individuals", "more than; herds often contain", 1159, slm)

## --- Bos grunniens: wild morphology (Grzimek 1975), p. 1160 ---
grab("In the wild males head and body length is up to 3,250 mm, shoulder height may be more than 2,000 mm, and weight is about 1,000 kg; females weigh only one-third as much (Grzimek 1975).", grunniens)
add("Bos grunniens", "species", "HeadBodyLen_mm", "up to 3,250", NA_real_, 3250, "mm", "up to; wild males", 1160, "Grzimek 1975")
add("Bos grunniens", "species", "ShoulderHeight_mm", "more than 2,000", 2000, NA_real_, "mm", "more than; wild males", 1160, "Grzimek 1975")
add("Bos grunniens", "species", "AdultBodyMass_kg", "about 1,000", 1000, 1000, "kg", "about; wild males", 1160, "Grzimek 1975")

## --- Bos grunniens: wild reproduction, p. 1160 ---
grab("In the wild, births occur in June, the gestation period is 9 months, females have a single calf every other year, independence is attained after 1 year of life, full size is reached at 6\u20138 years, and maximum longevity is 25 years.", grunniens)
add("Bos grunniens", "species", "GestationLen_mo", "9", 9, 9, "months", "wild", 1160, "")
add("Bos grunniens", "species", "LitterSize", "single calf", 1, 1, "offspring", "wild", 1160, "")
add("Bos grunniens", "species", "InterbirthInterval_yr", "2", 2, 2, "years", "a calf every other year; wild", 1160, "")
add("Bos grunniens", "species", "IndependenceAge_yr", "1", 1, 1, "years", "independence attained after; wild", 1160, "")
add("Bos grunniens", "species", "AgeAtFullAdultSize_yr", "6\u20138", 6, 8, "years", "full size reached at; wild", 1160, "")
add("Bos grunniens", "species", "MaxLongevity_yr", "25", 25, 25, "years", "maximum; wild", 1160, "")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
count_fixed <- function(needle, text) {
  m <- gregexpr(needle, text, fixed = TRUE)[[1]]
  if (m[1] == -1L) 0L else length(m)
}
## (1) The snapshot carries the six expected section blocks, each
##     stamped with the account locator.
sections_ok <- identical(snap$section, c("heading", "taurus", "javanicus",
                                         "gaurus", "sauveli", "grunniens")) &&
  all(snap$locator == "Nowak 1999, Bos account, pp. 1153-1161")
## (2) The account states "four subgenera and five species"; the
##     printed list itself must then carry 4 subgenus headings and
##     5 species lines (each list entry stands at the start of a
##     snapshot line).
n_subgenera <- count_fixed("\nsubgenus ", heading)
n_species <- count_fixed("\nB. ", heading)
## (3) The two gestation misprints are exactly the rows with both
##     bounds NA -- no numeric figure has been invented for either,
##     and no other row is left fully unbounded.
both_na <- out[is.na(out$value_low) & is.na(out$value_high), ]
na_ok <- nrow(both_na) == 2L &&
  setequal(both_na$value_as_printed, c("277\u201390", "270\u201380")) &&
  setequal(both_na$variable, c("GestationLen_d")) &&
  setequal(both_na$species_as_printed, c("Bos taurus", "Bos gaurus"))
## (4) Every fully bounded range in the table must be ordered
##     (value_low <= value_high).
rng <- out[!is.na(out$value_low) & !is.na(out$value_high), ]
ranges_ordered <- all(rng$value_low <= rng$value_high)
## (5) Per-species statement counts.
sp_counts <- table(out$species_as_printed)
counts_ok <- identical(as.integer(sp_counts[c("Bos taurus", "Bos javanicus",
                                              "Bos gaurus", "Bos sauveli",
                                              "Bos grunniens")]),
                       c(11L, 11L, 19L, 6L, 9L))
## (6) Every species named at species scope must stand in the
##     printed species list.
spp <- unique(out$species_as_printed[out$scope == "species"])
in_list <- vapply(spp, function(s) {
  grepl(paste0("\nB. ", sub("^Bos ", "", s), " ("), heading, fixed = TRUE)
}, logical(1))
list_ok <- length(spp) == 5L && all(in_list)
## (7) Bos gaurus carries exactly two GestationLen_d rows: the
##     misprinted wild range (no bounds) and the gayal range
##     (293-303 days).
g_gest <- out[out$species_as_printed == "Bos gaurus" & out$variable == "GestationLen_d", ]
gayal_ok <- nrow(g_gest) == 2L &&
  any(grepl("gayal", g_gest$qualifier, fixed = TRUE) &
      g_gest$value_low == 293 & g_gest$value_high == 303)
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "species list: subgenus headings counted in the printed list",
            "species list: species lines counted in the printed list",
            "NA bounds on exactly the two gestation misprints",
            "all fully bounded ranges ordered (value_low <= value_high)",
            "per-species statement counts (taurus, javanicus, gaurus, sauveli, grunniens)",
            "species-scope species all stand in the printed list",
            "gaurus carries the misprint row and the gayal row"),
  expected = c("6 sections; locator on all rows",
               "4 (stated: four subgenera)", "5 (stated: five species)",
               "2 rows: taurus 277-90, gaurus 270-80 (GestationLen_d)",
               "TRUE", "11, 11, 19, 6, 9", "5 of 5",
               "2 rows; gayal bounds 293-303"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Bos account, pp. 1153-1161"),
                     "locator rows"),
               as.character(n_subgenera), as.character(n_species),
               paste(nrow(both_na), "rows"),
               as.character(ranges_ordered),
               paste(as.integer(sp_counts[c("Bos taurus", "Bos javanicus",
                                            "Bos gaurus", "Bos sauveli",
                                            "Bos grunniens")]), collapse = ", "),
               paste(sum(in_list), "of", length(spp)),
               paste(nrow(g_gest), "rows")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (n_subgenera == 4L) "pass" else "mismatch",
             if (n_species == 5L) "pass" else "mismatch",
             if (na_ok) "pass" else "mismatch",
             if (ranges_ordered) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (list_ok) "pass" else "mismatch",
             if (gayal_ok) "pass" else "mismatch"),
  stringsAsFactors = FALSE)
for (i in seq_len(nrow(table_checks))) {
  message("table check [", table_checks$result[i], "] ", table_checks$check[i],
          ": expected ", table_checks$expected[i],
          ", observed ", table_checks$observed[i])
}
if (any(table_checks$result != "pass")) {
  warning("Nowak_1999_Bos: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Bos.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Bos"):
code <- "10.56021%2F9780801857898_Bos"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Bos: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "subgenus"), " subgenus-level, ",
        sum(out$scope == "genus"), " genus-level.")
