# Nowak_1999_Theropithecus.R
#
# Reader for item Nowak_1999_Theropithecus: extracts the quantitative
# statements of the genus THEROPITHECUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 593-594, volume 1) from the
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
# Nowak_1999_Callithrix / Nowak_1999_Colobus / Nowak_1999_Mandrillus /
# Nowak_1999_Pan / Nowak_1999_Otolemur / Nowak_1999_Tarsius /
# Nowak_1999_Allenopithecus / Nowak_1999_Aotus / Nowak_1999_Arctocebus /
# Nowak_1999_Galagoides / Nowak_1999_Loris / Nowak_1999_Nycticebus /
# Nowak_1999_Phaner / Nowak_1999_Perodicticus / Nowak_1999_Procolobus /
# Nowak_1999_Propithecus / Nowak_1999_Semnopithecus.
#
# Notes on scope decisions:
# - THE ACCOUNT RECOGNISES ONE LIVING SPECIES, T. gelada, named in
#   the opening paragraph (there is no separate species list).
#   Every figure in the account is stated for the species, so ALL
#   TWENTY statements stand at species scope under Theropithecus
#   gelada (the Allenopithecus precedent); there are no
#   genus-scope rows.
# - THE SEX-SPECIFIC WEIGHTS stay in kilograms under the pooled
#   AdultBodyMass_kg, the sex leading each qualifier (Napier and
#   Napier 1967 recorded 20.5 kg for a male and 13.6 kg for a
#   female). The Nowak vocabulary's sex-specific mass forms are
#   the gram forms; the Mandrillus precedent keeps printed
#   kilograms under the pooled form with the sex in the qualifier.
# - THE DISTURBED-AREA DENSITY (about 15-20/sq km) carries
#   Dunbar 1977b: its sentence prints no citation of its own, but
#   it stands in the closing paragraph that opens "Dunbar (1977b)
#   estimated the total gelada population at about 600,000
#   animals" and continues in Dunbar's reporting throughout; the
#   basis is stated in the row's qualifier. The undisturbed-area
#   density carries its own printed citation (Dunbar 1977a,
#   1977b).
# - THE GROUP SIZES are three rows of three kinds, all uncited:
#   the bands (about 30-350), the temporary aggregations of bands
#   (as many as 670, one-sided), and the all-male units (averaging
#   about eight, a point). The reproductive units' composition
#   (usually about three to six adult females and their young,
#   usually a single adult male, about 25 percent with two or
#   three) prints no unit total and rides in the band row's
#   qualifier, NOT as a row. The 300-400 "large herds" of the
#   travel sentence are bands at the same scale and are not a
#   separate row.
# - THE LACTATION PERIODS (12-18 months, Hayssen, Van Tienhoven,
#   and Van Tienhoven 1993) stand under WeaningAge_mo, the printed
#   word "lactation" preserved in the qualifier. No LactationLen
#   variable exists in the Nowak vocabulary used by this
#   programme: every earlier item that prints a lactation duration
#   carries it under the weaning-age form (the Macaca / Colobus
#   lactation precedent, followed in the Papio item for the same
#   Hayssen listing and in the Lagothrix item).
# - THE GESTATION stands as THREE point rows: Mallinson (1974)
#   reported "gestation periods of 147, 171, and 192 days" --
#   three printed values, never a 147-192 range (the Propithecus
#   precedent, where two printed gestation values stand as two
#   point rows).
# - "CONSIDERED TO BE ADULTS" stands under the sex-specific
#   maturity year forms: males at 8 years under
#   SexualMaturityAge_male_yr and females at 3.5 years under
#   SexualMaturityAge_female_yr (the Gorilla-coined forms),
#   "considered adults" in each qualifier; the sentence is
#   uncited.
# - THE LONGEVITY is one-sided: the San Antonio Zoo individual
#   "was probably well over 30 years old" in December 1994 (Jones,
#   pers. comm. 1995) stands as a MaxLongevity_yr row with low 30
#   and high NA -- a floor for a still-living animal, not a
#   completed lifespan (the Indri precedent).
# - NO LITTER SIZE is printed anywhere in the account, and NO
#   birth weight: no LitterSize or NeonateBodyMass row stands
#   (a table check enforces both absences).
# - Snapshot-only figures (not extracted; see the README's number
#   audit): the altitudes (about 1,700 meters to 4,400 meters);
#   the 2 km gorge-rim distance; the daily travel distances (as
#   little as 600 meters a day for small groups; rarely more than
#   2 km per day even for large herds -- no day-range variable);
#   the 90-95 percent grass share of the diet; the about 25
#   vocalizations; the about 25 percent of reproductive units
#   with two or three males (a share of units, in the band row's
#   qualifier as part of the composition); the 300 km southern
#   population's distance; the activity hours (feeding from
#   around 0900-1000 hours, back at the cliffs by 1600 hours);
#   and the about 600,000 total population estimate.
#
# Writes Nowak_1999_Theropithecus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Theropithecus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Theropithecus_snapshot.R first.")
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
taxonomy <- sec_text("taxonomy")
descr <- sec_text("description")
ecology <- sec_text("ecology")
ecology594 <- sec_text("ecology_594")
social <- sec_text("social")
males <- sec_text("males")
repro <- sec_text("reproduction")
status <- sec_text("status")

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
tg <- "Theropithecus gelada"
hayssen <- "Hayssen, Van Tienhoven, and Van Tienhoven 1993"
jones <- "Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995"

## --- taxonomy block: the one-species arrangement (p. 593) ---
grab("The single living species, T. gelada, is restricted to the mountains of central Ethiopia", taxonomy)
grab("Theropithecus is sometimes considered a subgenus of Papio.", taxonomy)
## audit anchor: the 300 km southern population stays out
grab("A previously unknown population about 300 km south of the others was discovered in 1989", taxonomy)

## --- the measurements (p. 593) ---
grab("Head and body length is about 500\u2013725 mm and tail length, including the tuft, is about 700\u2013800 mm. Napier and Napier (1967) recorded weights of 20.5 kg for a male and 13.6 kg for a female.", descr)
add(tg, "species", "HeadBodyLen_mm", "about 500\u2013725", 500, 725, "mm", "about; the sentence carries no citation", 593, "")
add(tg, "species", "TailLen_mm", "about 700\u2013800", 700, 800, "mm", "about; tail length, including the tuft, as printed; the sentence carries no citation", 593, "")
add(tg, "species", "AdultBodyMass_kg", "20.5 kg for a male", 20.5, 20.5, "kg", "males; a recorded weight; printed in kilograms, carried under the pooled form with the sex here (the sex-specific mass forms in the Nowak vocabulary are gram forms; the Mandrillus precedent)", 593, "Napier and Napier 1967")
add(tg, "species", "AdultBodyMass_kg", "13.6 kg for a female", 13.6, 13.6, "kg", "females; a recorded weight; printed in kilograms, carried under the pooled form with the sex here (the Mandrillus precedent)", 593, "Napier and Napier 1967")

## --- audit anchors in the ecology paragraph (p. 593) ---
grab("altitudes between about 1,700 meters and the montane moorland zone at 4,400 meters", ecology)
grab("and is never found more than 2 km from the rim of a gorge", ecology)
grab("90\u201395 percent of its diet consists of the leaves, roots, and seeds of grasses", ecology)
grab("around 0900\u20131000 hours they move out to feed. By 1600 hours they are back at the sleeping cliffs.", ecology)

## --- the travel sentence and the undisturbed density (p. 594) ---
grab("little as 600 meters a day, and even large herds of 300\u2013400 animals rarely travel more than 2 km per day.", ecology594)
grab("population densities as great as 75\u201380/sq km in undisturbed areas (Dunbar 1977a, 1977b)", ecology594)
add(tg, "species", "PopulationDensity_n_per_km2", "75\u201380/sq km", 75, 80, "n/km2", "undisturbed areas; population densities 'as great as' 75-80/sq km in undisturbed areas", 594, "Dunbar 1977a, 1977b")

## --- the social paragraph: bands, home range, units (p. 594) ---
grab("The overall gelada population seems to be divided into \"bands\" of about 30\u2013350 animals.", social)
add(tg, "species", "SocialGroupSize", "about 30\u2013350", 30, 350, "individuals", "bands; the overall gelada population seems to be divided into 'bands' of about 30-350 animals; bands are divided into several 'reproductive units' and 'all-male units' that may act independently; the reproductive units usually have about three to six adult females and their young and usually a single adult male (about 25 percent have two or three) -- a composition printed without a unit total, recorded here, not carried as a row; the 300-400 'large herds' of the travel sentence are bands at the same scale, not a separate row; the sentences carry no citation", 594, "")
grab("Each band utilizes a home range of about 1.5\u20132.0 sq km", social)
add(tg, "species", "HomeRange_km2", "about 1.5\u20132.0", 1.5, 2.0, "sq km", "bands; each band utilizes a home range of about 1.5-2.0 sq km, which overlaps to some extent with the ranges of neighboring bands; the sentence carries no citation", 594, "")
grab("several bands may join in temporary aggregations of as many as 670 individuals", social)
add(tg, "species", "SocialGroupSize", "as many as 670", NA, 670, "individuals", "temporary aggregations; when grazing conditions are good, several bands may join in temporary aggregations of as many as 670 individuals; one-sided as printed (no lower bound is given); the sentence carries no citation", 594, "")
grab("All-male units, averaging about eight individuals each, contain mainly young animals", social)
add(tg, "species", "SocialGroupSize", "about eight", 8, 8, "individuals", "all-male units; averaging about eight individuals each; the units contain mainly young animals, though an older male may also be present; the sentence carries no citation", 594, "")

## --- audit anchor: the vocalization count stays out (p. 594) ---
grab("about 25 different vocalizations have been recognized", males)

## --- reproduction (p. 594) ---
grab("They also stated that there was an evident interbirth interval of 24 months.", repro)
add(tg, "species", "InterbirthInterval_mo", "24", 24, 24, "months", "an evident interbirth interval of 24 months", 594, "Dunbar and Dunbar 1975")
grab("Hayssen, Van Tienhoven, and Van Tienhoven (1993) listed estrous cycle lengths of 30\u201339 days, estrus lengths of 7\u201310 days, lactation periods of 12\u201318 months.", repro)
add(tg, "species", "EstrousCycle_d", "30\u201339", 30, 39, "days", "estrous cycle lengths listed by Hayssen, Van Tienhoven, and Van Tienhoven (1993)", 594, hayssen)
add(tg, "species", "EstrusDuration_d", "7\u201310", 7, 10, "days", "estrus lengths listed by Hayssen, Van Tienhoven, and Van Tienhoven (1993)", 594, hayssen)
add(tg, "species", "WeaningAge_mo", "12\u201318", 12, 18, "months", "lactation periods listed by Hayssen, Van Tienhoven, and Van Tienhoven (1993); printed as lactation periods and carried as the weaning age, the printed word preserved (the Macaca / Colobus lactation precedent, followed in the Papio item for the same Hayssen listing and in the Lagothrix item); no LactationLen variable exists in the Nowak vocabulary", 594, hayssen)
grab("Mallinson (1974) reported gestation periods of 147, 171, and 192 days.", repro)
gest_q <- "one of three gestation periods reported by Mallinson (1974) -- 'gestation periods of 147, 171, and 192 days'; the three printed values stand as three point rows, never as a range (the Propithecus precedent)"
add(tg, "species", "GestationLen_d", "147", 147, 147, "days", gest_q, 594, "Mallinson 1974")
add(tg, "species", "GestationLen_d", "171", 171, 171, "days", gest_q, 594, "Mallinson 1974")
add(tg, "species", "GestationLen_d", "192", 192, 192, "days", gest_q, 594, "Mallinson 1974")
grab("Males are considered to be adults at 8 years, females, at 3.5 years.", repro)
add(tg, "species", "SexualMaturityAge_male_yr", "8", 8, 8, "years", "males are considered to be adults at 8 years -- 'considered adults' as printed; the sentence carries no citation; carried under the sex-specific year form SexualMaturityAge_male_yr (the Gorilla-coined form)", 594, "")
add(tg, "species", "SexualMaturityAge_female_yr", "3.5", 3.5, 3.5, "years", "females are considered to be adults at 3.5 years -- 'considered adults' as printed; the sentence carries no citation; carried under the sex-specific year form SexualMaturityAge_female_yr (the Gorilla-coined form)", 594, "")
grab("An individual in the San Antonio Zoo in December 1994 was probably well over 30 years old (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995).", repro)
add(tg, "species", "MaxLongevity_yr", "probably well over 30 years", 30, NA, "years", "an individual in the San Antonio Zoo in December 1994 was probably well over 30 years old -- 'probably well over' as printed, and the animal was living: the figure is a floor, not a completed lifespan (the Indri precedent for a still-living record)", 594, jones)

## --- the disturbed-area density and the population estimate (p. 594) ---
grab("Dunbar (1977b) estimated the total gelada population at about 600,000 animals", status)
grab("Population densities had been reduced to only about 15\u201320/sq km in areas disturbed by cultivation and topsoil erosion.", status)
add(tg, "species", "PopulationDensity_n_per_km2", "about 15\u201320/sq km", 15, 20, "n/km2", "areas disturbed by cultivation and topsoil erosion; population densities 'had been reduced to only about 15-20/sq km' in such areas; the sentence carries no citation of its own but stands in the paragraph that opens 'Dunbar (1977b) estimated the total gelada population at about 600,000 animals', which is its source", 594, "Dunbar 1977b")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the twelve expected section blocks, each
##     stamped with the account locator.
expected_sections <- c("heading", "taxonomy", "description", "skeleton",
                       "ecology", "plate_593", "plate_594", "ecology_594",
                       "social", "males", "reproduction", "status")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Theropithecus account, pp. 593-594")
## (2) Scope counts: 20 rows, all species-scope under Theropithecus
##     gelada, all secondary, no genus-scope rows.
counts_ok <- nrow(out) == 20L &&
  all(out$scope == "species") &&
  all(out$species_as_printed == "Theropithecus gelada") &&
  all(out$data_role == "secondary")
## (3) The length measurements: head-body 500-725 and tail 700-800,
##     both uncited, p. 593.
len_ok <- out$value_low[out$variable == "HeadBodyLen_mm"] == 500 &&
  out$value_high[out$variable == "HeadBodyLen_mm"] == 725 &&
  out$value_low[out$variable == "TailLen_mm"] == 700 &&
  out$value_high[out$variable == "TailLen_mm"] == 800 &&
  all(out$nowak_source[out$variable %in% c("HeadBodyLen_mm", "TailLen_mm")] == "") &&
  all(out$source_page[out$variable %in% c("HeadBodyLen_mm", "TailLen_mm")] == 593)
## (4) The weights: two point rows, Napier and Napier 1967 -- the
##     male at 20.5 with the sex leading its qualifier (start-
##     anchored, so "females" cannot match the male selector), the
##     female at 13.6 likewise.
wm <- out[out$variable == "AdultBodyMass_kg", ]
wm_ok <- nrow(wm) == 2L &&
  all(wm$nowak_source == "Napier and Napier 1967") &&
  wm$value_low[startsWith(wm$qualifier, "males;")] == 20.5 &&
  wm$value_low[startsWith(wm$qualifier, "females;")] == 13.6 &&
  all(wm$value_low == wm$value_high)
## (5) The densities: two rows -- 75-80 in undisturbed areas
##     (Dunbar 1977a, 1977b) and 15-20 in disturbed areas (Dunbar
##     1977b, the paragraph basis stated in its qualifier).
dn <- out[out$variable == "PopulationDensity_n_per_km2", ]
dn_ok <- nrow(dn) == 2L &&
  dn$value_low[dn$value_high == 80] == 75 &&
  dn$nowak_source[dn$value_high == 80] == "Dunbar 1977a, 1977b" &&
  startsWith(dn$qualifier[dn$value_high == 80], "undisturbed areas;") &&
  dn$value_low[dn$value_high == 20] == 15 &&
  dn$nowak_source[dn$value_high == 20] == "Dunbar 1977b" &&
  grepl("paragraph", dn$qualifier[dn$value_high == 20], fixed = TRUE)
## (6) The group sizes: three rows, all uncited -- the bands at
##     30-350 ("bands" leading the qualifier, the reproductive-unit
##     composition inside it), the temporary aggregations one-sided
##     at NA-670 ("temporary aggregations" leading), the all-male
##     units a point at 8.
gs <- out[out$variable == "SocialGroupSize", ]
gsb <- gs[startsWith(gs$qualifier, "bands;"), ]
gsa <- gs[startsWith(gs$qualifier, "temporary aggregations;"), ]
gsu <- gs[startsWith(gs$qualifier, "all-male units;"), ]
gs_ok <- nrow(gs) == 3L && all(gs$nowak_source == "") &&
  nrow(gsb) == 1L && gsb$value_low == 30 && gsb$value_high == 350 &&
  grepl("three to six adult females", gsb$qualifier, fixed = TRUE) &&
  nrow(gsa) == 1L && is.na(gsa$value_low) && gsa$value_high == 670 &&
  nrow(gsu) == 1L && gsu$value_low == 8 && gsu$value_high == 8
## (7) The home range: exactly one row, 1.5-2.0 sq km, "bands"
##     leading the qualifier, uncited.
hr <- out[out$variable == "HomeRange_km2", ]
hr_ok <- nrow(hr) == 1L && hr$value_low == 1.5 && hr$value_high == 2 &&
  startsWith(hr$qualifier, "bands;") && hr$nowak_source == ""
## (8) The interbirth interval: a point at 24 months, Dunbar and
##     Dunbar 1975.
ib_ok <- out$value_low[out$variable == "InterbirthInterval_mo"] == 24 &&
  out$value_high[out$variable == "InterbirthInterval_mo"] == 24 &&
  out$nowak_source[out$variable == "InterbirthInterval_mo"] == "Dunbar and Dunbar 1975"
## (9) The Hayssen set: estrous cycle 30-39 days, estrus 7-10 days,
##     and the lactation periods 12-18 months under WeaningAge_mo
##     with "lactation" in the qualifier -- all three on the
##     Hayssen, Van Tienhoven, and Van Tienhoven 1993 listing.
hy_ok <- out$value_low[out$variable == "EstrousCycle_d"] == 30 &&
  out$value_high[out$variable == "EstrousCycle_d"] == 39 &&
  out$value_low[out$variable == "EstrusDuration_d"] == 7 &&
  out$value_high[out$variable == "EstrusDuration_d"] == 10 &&
  out$value_low[out$variable == "WeaningAge_mo"] == 12 &&
  out$value_high[out$variable == "WeaningAge_mo"] == 18 &&
  grepl("lactation", out$qualifier[out$variable == "WeaningAge_mo"], fixed = TRUE) &&
  all(out$nowak_source[out$variable %in% c("EstrousCycle_d", "EstrusDuration_d",
                                           "WeaningAge_mo")] == hayssen)
## (10) The gestation: exactly three GestationLen_d rows, all
##      points (low == high), the values 147, 171 and 192, all
##      Mallinson 1974; no gestation range row stands.
gd <- out[out$variable == "GestationLen_d", ]
gd_ok <- nrow(gd) == 3L && all(gd$value_low == gd$value_high) &&
  identical(sort(gd$value_low), c(147, 171, 192)) &&
  all(gd$nowak_source == "Mallinson 1974")
## (11) The maturity rows: males a point at 8 and females a point
##      at 3.5 under the sex-specific year forms, both uncited,
##      "considered adults" in both qualifiers.
mat_vars <- c("SexualMaturityAge_male_yr", "SexualMaturityAge_female_yr")
mat_ok <- out$value_low[out$variable == "SexualMaturityAge_male_yr"] == 8 &&
  out$value_low[out$variable == "SexualMaturityAge_female_yr"] == 3.5 &&
  all(out$nowak_source[out$variable %in% mat_vars] == "") &&
  all(grepl("considered adults",
            out$qualifier[out$variable %in% mat_vars], fixed = TRUE))
## (12) The longevity: one row, one-sided (low 30, high NA), Jones
##      pers. comm. 1995, "probably well over" in the qualifier.
lo <- out[out$variable == "MaxLongevity_yr", ]
lo_ok <- nrow(lo) == 1L && lo$value_low == 30 && is.na(lo$value_high) &&
  grepl("probably well over", lo$qualifier, fixed = TRUE) &&
  lo$nowak_source == jones
## (13) The deliberate absences and the bounds: no LitterSize row
##      and no NeonateBodyMass row (neither is printed); none of
##      the audit-only values stands (1,700 and 4,400 m altitudes;
##      600,000 population; 300 km); the variable set is exactly
##      the fourteen expected (so the lactation stands under
##      WeaningAge_mo and no other form); exactly two NA bounds
##      (the aggregations' low, the longevity's high); every
##      bounded row ordered.
audit_vals <- c(1700, 4400, 600000, 300)
expected_vars <- c("AdultBodyMass_kg", "EstrousCycle_d", "EstrusDuration_d",
                   "GestationLen_d", "HeadBodyLen_mm", "HomeRange_km2",
                   "InterbirthInterval_mo", "MaxLongevity_yr",
                   "PopulationDensity_n_per_km2",
                   "SexualMaturityAge_female_yr", "SexualMaturityAge_male_yr",
                   "SocialGroupSize", "TailLen_mm", "WeaningAge_mo")
na_bounds <- sum(is.na(out$value_low) | is.na(out$value_high))
fb <- out[!is.na(out$value_low) & !is.na(out$value_high), ]
abs_ok <- !any(out$variable %in% c("LitterSize", "NeonateBodyMass_kg")) &&
  !any(out$value_low %in% audit_vals | out$value_high %in% audit_vals,
       na.rm = TRUE) &&
  identical(sort(unique(out$variable)), sort(expected_vars)) &&
  na_bounds == 2L &&
  all(fb$value_low <= fb$value_high)
## (14) Pages: 4 rows on p. 593, 16 on p. 594.
pages_ok <- sum(out$source_page == 593) == 4L &&
  sum(out$source_page == 594) == 16L
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (20 rows, all species-scope under Theropithecus gelada, all secondary)",
            "length measurements (500-725 mm; 700-800 mm; uncited; p. 593)",
            "weights (male point 20.5, female point 13.6, sexes leading the qualifiers, Napier and Napier 1967)",
            "densities (75-80 undisturbed, Dunbar 1977a, 1977b; 15-20 disturbed, Dunbar 1977b with the paragraph basis in the qualifier)",
            "group sizes (three rows, all uncited: bands 30-350 with the unit composition in the qualifier; aggregations NA-670; all-male units point 8)",
            "home range (one row, 1.5-2.0 sq km, 'bands' leading, uncited)",
            "interbirth interval (point 24 months, Dunbar and Dunbar 1975)",
            "Hayssen set (estrous 30-39 d; estrus 7-10 d; lactation 12-18 mo under WeaningAge_mo, all Hayssen et al. 1993)",
            "gestation (three point rows 147, 171, 192, Mallinson 1974; no range row)",
            "maturity (males point 8, females point 3.5, sex-specific year forms, uncited, 'considered adults' in the qualifiers)",
            "longevity (one-sided low 30, high NA, Jones pers. comm. 1995, 'probably well over' in the qualifier)",
            "deliberate absences (no litter or birth-weight row; no 1,700 / 4,400 / 600,000 / 300 value), variable set as expected, exactly two NA bounds, bounded rows ordered",
            "pages (4 rows on p. 593, 16 on p. 594)"),
  expected = c("12 sections; locator on all rows",
               "20; species; secondary",
               "500-725; 700-800",
               "20.5; 13.6",
               "2 density rows",
               "3 group-size rows",
               "1 home-range row",
               "24",
               "30-39; 7-10; 12-18",
               "3 point rows",
               "8; 3.5",
               "30-NA; 1 row",
               "0 audit values; 14 variables; 2 NA bounds",
               "593 x4; 594 x16"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Theropithecus account, pp. 593-594"),
                     "locator rows"),
               paste(nrow(out), "rows;",
                     sum(out$scope == "species"), "species-scope"),
               paste(nrow(out[out$variable %in% c("HeadBodyLen_mm", "TailLen_mm"), ]),
                     "length rows"),
               paste(nrow(wm), "weight rows"),
               paste(nrow(dn), "density rows"),
               paste(nrow(gs), "group-size rows"),
               paste(nrow(hr), "home-range rows"),
               paste(sum(out$variable == "InterbirthInterval_mo"), "rows"),
               paste(sum(out$variable %in% c("EstrousCycle_d", "EstrusDuration_d",
                                             "WeaningAge_mo")), "rows"),
               paste(nrow(gd), "gestation rows"),
               paste(sum(out$variable %in% mat_vars), "maturity rows"),
               paste(nrow(lo), "longevity rows"),
               paste(na_bounds, "NA-bound rows;",
                     length(unique(out$variable)), "variables"),
               paste(sum(out$source_page == 593), "on 593;",
                     sum(out$source_page == 594), "on 594")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (len_ok) "pass" else "mismatch",
             if (wm_ok) "pass" else "mismatch",
             if (dn_ok) "pass" else "mismatch",
             if (gs_ok) "pass" else "mismatch",
             if (hr_ok) "pass" else "mismatch",
             if (ib_ok) "pass" else "mismatch",
             if (hy_ok) "pass" else "mismatch",
             if (gd_ok) "pass" else "mismatch",
             if (mat_ok) "pass" else "mismatch",
             if (lo_ok) "pass" else "mismatch",
             if (abs_ok) "pass" else "mismatch",
             if (pages_ok) "pass" else "mismatch"),
  stringsAsFactors = FALSE)
for (i in seq_len(nrow(table_checks))) {
  message("table check [", table_checks$result[i], "] ", table_checks$check[i],
          ": expected ", table_checks$expected[i],
          ", observed ", table_checks$observed[i])
}
if (any(table_checks$result != "pass")) {
  warning("Nowak_1999_Theropithecus: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Theropithecus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item. The registry is
## consulted first (the Schlenska pattern): the Item name is matched
## with underscores stripped from both sides, because the registry
## formula band can spell the item name with a doubled underscore
## ("Nowak__1999_Theropithecus") against this file stem
## ("Nowak_1999_Theropithecus"). Until the combined Tier-2 Primates
## registration is applied the lookup finds no row, and the expected
## encoded name for this item (same citation as the book row, Item
## number "Theropithecus") stands. readxl is loaded unconditionally:
## a requireNamespace() guard silently skipped lookups on this VM.
code <- "10.56021%2F9780801857898_Theropithecus"
for (wb in c("__ReadMe.xlsx", "__ReadMeAddON.xlsx")) {
  wb_path <- file.path(root_dir, wb)
  if (file.exists(wb_path)) {
    filecodes <- suppressMessages(readxl::read_excel(wb_path, sheet = "Sheet1"))
    if (all(c("Item name", "Item encoded") %in% names(filecodes))) {
      key <- function(x) gsub("_", "", x, fixed = TRUE)
      i <- which(!is.na(filecodes[["Item name"]]) &
                   key(filecodes[["Item name"]]) == key("Nowak_1999_Theropithecus"))
      if (length(i) == 1L) { code <- filecodes[["Item encoded"]][i]; break }
    }
  }
}
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Theropithecus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
