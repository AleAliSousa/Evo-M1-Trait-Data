# Nowak_1999_Gorilla.R
#
# Reader for item Nowak_1999_Gorilla: extracts the quantitative
# statements of the genus GORILLA account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 618-622, volume 1) from the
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
# Nowak_1999_Microcebus / Nowak_1999_Callithrix / Nowak_1999_Colobus /
# Nowak_1999_Mandrillus / Nowak_1999_Pan / Nowak_1999_Otolemur /
# Nowak_1999_Tarsius / Nowak_1999_Allenopithecus / Nowak_1999_Aotus /
# Nowak_1999_Arctocebus / Nowak_1999_Ateles / Nowak_1999_Avahi /
# Nowak_1999_Brachyteles / Nowak_1999_Cacajao / Nowak_1999_Callicebus /
# Nowak_1999_Callimico / Nowak_1999_Cercocebus /
# Nowak_1999_Cheirogaleus / Nowak_1999_Chiropotes /
# Nowak_1999_Daubentonia / Nowak_1999_Erythrocebus.
#
# Notes on scope decisions:
# - THE ACCOUNT RECOGNISES A SINGLE SPECIES, G. gorilla (p. 618),
#   so ALL TWENTY-EIGHT statements stand at SPECIES scope under
#   Gorilla gorilla and none at genus scope (the Allenopithecus /
#   Erythrocebus precedent for single-species accounts). The three
#   printed subspecies (G. g. gorilla, G. g. graueri, G. g. beringei)
#   are context in qualifiers and in the species key, never
#   separate rows.
# - THE TAIL: the description states plainly "There is no tail",
#   carried as TailLen_mm 0 with low = high = 0 (the Hylobates /
#   Pan precedent).
# - THE WEIGHTS ARE SEX-SPECIFIC IN PRINT (Grzimek 1975): females
#   70-140 kg and males 135-275 kg stand as TWO pooled
#   AdultBodyMass_kg rows, the sex leading each qualifier (the
#   Erythrocebus precedent: the vocabulary's sex-specific mass
#   forms are gram forms and this account prints kilograms). The
#   captive extreme ("occasionally it reaches 350 kg in
#   individuals that become fat in captivity") stands as a third,
#   separate point row with the captive context in its qualifier.
# - THE STANDING HEIGHT (1.25-1.75 meters), ARM SPAN (about
#   2.00-2.75 meters), CHEST BREADTH (508 mm) and MALE CHEST
#   CIRCUMFERENCE (1.25-1.75 meters) are NOT extracted: no such
#   variables exist in the Nowak vocabulary (the Cercocebus
#   seated-height precedent); they stand in the snapshot only and
#   a table check enforces that none of their figures stands as a
#   bound.
# - THE DENSITY MAXIMUM is conditional in print: "if unfavorable
#   habitat within such areas is not considered, maximum density
#   would be nearly 1/sq km". It stands as a point row at 1 with
#   the condition and the printed "nearly" in its qualifier, apart
#   from the recorded 0.35-0.75 range.
# - THE HOME RANGES stand as four rows on their own bases: the
#   annual range 4-25 sq km and its printed average of about 8 as
#   a separate point row (Fossey 1974; Fossey and Harcourt 1977;
#   the Colobus precedent for printed averages); A. G. Goodall's
#   (1977) single group at 34 sq km; and Casimir and
#   Butenandt's (1973) 40-50 sq km, whose multi-year basis ("over
#   a period of years") stands in its qualifier -- a cumulative
#   range, not an annual one.
# - THE GROUP SIZES stand as four rows: Schaller's (1963) Virunga
#   range 2-30 and his average 16.9 as a separate point row, its
#   composition figures standing in the average row's qualifier;
#   Goodall and Groves' (1977) 6-13, flagged in its qualifier as
#   a range of regional AVERAGES, not of group sizes; and
#   Dixson's (1981) 4-8 for the western lowland subspecies,
#   carried at species scope with the subspecies attribution in
#   its qualifier (the Cercocebus atys precedent). The median
#   group composition (1 silverback, 1 blackback, 3 adult
#   females, 2 or 3 immatures) is NOT a group-size figure and is
#   not extracted.
# - THE INTERBIRTH INTERVAL ("Females give birth every 3.5-4.5
#   years unless the infant dies") stands with nowak_source
#   EMPTY: the sentence is uncited narrative, and the Schaller
#   (1963) citation at the head of the passage attaches to the
#   preceding breeding-season sentence, not to this figure.
# - THE GESTATION stands as TWO rows: the estimates range
#   251-295 days, whose sentence's only citation (Dixson 1981)
#   attaches to the average, so its nowak_source is empty; and
#   Dixson's average of 257.6 days as a separate point row (the
#   Mandrillus average precedent).
# - THE WEANING stands under WeaningAge_yr, the year form the Pan
#   build coined: the account prints weaning in years (Watts
#   1991).
# - THE PHYSIOLOGICAL MATURITY stands under the sex-specific
#   YEAR forms SexualMaturityAge_female_yr (about 6-8 years) and
#   SexualMaturityAge_male_yr (10 years), coined here on the
#   pattern of the sex-specific month forms: the account
#   separates the sexes and prints the ages in years, and the
#   year forms stand beside the pooled SexualMaturityAge_yr
#   rather than forcing a years-to-months conversion. (The
#   Ateles build, whose account likewise prints years by sex,
#   converted to the month forms; the difference is recorded
#   here and in the README so the two treatments are not
#   mistaken for one another.) The sentence is uncited, so both
#   rows' nowak_source is empty.
# - THE FIRST BREEDING IN THE WILD stands under the pooled
#   AgeAtFirstBreeding_yr as TWO rows, the sex leading each
#   qualifier: females 9-10 years, males 15 years as a point row
#   (the Cacajao precedent). The sentence is uncited.
# - THE LONGEVITY stands as TWO rows (the Pan precedent): the
#   wild life span, hedged ("may be up to 50 years"), as a
#   one-sided row with no lower bound printed, uncited; and the
#   captive record of exactly 54 years (Washington Post,
#   1 January 1985) as a point row.
# - Snapshot-only matter (not extracted; see the README's number
#   audit): the standing height, arm span and chest measures
#   above; every daily-movement figure (Schaller's 90-1,800
#   meters per day; the usual 400-1,000 meters; the seasonal
#   averages of 596 and 1,240 meters); the feeding heights (40
#   meters; the largest male at 20 meters); the diet percentages
#   (85.8 percent of the beringei diet; about 45 percent of the
#   day spent feeding); the vocalization counts (16 identified
#   by Fossey 1972; 22 described by Schaller 1963) and the hoot
#   audibility of 1 km; the chest-beating counts of 2-20; the
#   mortality percentages (42 percent of immatures; 5 percent of
#   adults); the 2-3 surviving young per female lifetime; the
#   zoo counts (362 of 633 bred in captivity); and every
#   population estimate in the status paragraphs.
#
# Writes Nowak_1999_Gorilla.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Gorilla_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Gorilla_snapshot.R first.")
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
description <- sec_text("description")
ecology <- sec_text("ecology")
ecology_621 <- sec_text("ecology_621")
community <- sec_text("community")
social <- sec_text("social")
vocalizations <- sec_text("vocalizations")
reproduction <- sec_text("reproduction")
status <- sec_text("status")
status_622 <- sec_text("status_622")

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
gorilla <- "Gorilla gorilla"
grzimek <- "Grzimek 1975"
hfsp <- "Harcourt, Fossey, and Sabater Pi 1981"
fossey_hr <- "Fossey 1974; Fossey and Harcourt 1977"
goodall77 <- "A. G. Goodall 1977"
casimir <- "Casimir and Butenandt 1973"
schaller <- "Schaller 1963"
gg77 <- "Goodall and Groves 1977"
dixson <- "Dixson 1981"
hsf_watts <- "Harcourt, Stewart, and Fossey 1981; Watts 1991"
watts <- "Watts 1991"
washpost <- "Washington Post, 1 January 1985"

## --- the tail, stated plainly (p. 620) ---
grab("There is no tail.", description)
add(gorilla, "species", "TailLen_mm", "no tail", 0, 0, "mm",
    "'There is no tail', stated plainly in the description; carried as zero (the Hylobates / Pan precedent)", 620, "")

## --- the weights, sex-specific in print (Grzimek 1975; p. 620) ---
grab("According to Grzimek (1975), the weight is 70\u2013140 kg in females and 135\u2013275 kg in males, but occasionally it reaches 350 kg in individuals that become fat in captivity.", description)
add(gorilla, "species", "AdultBodyMass_kg", "70\u2013140 kg", 70, 140, "kg",
    "females -- the account prints its weights sex-specifically and they are carried as two pooled AdultBodyMass_kg rows with the sex leading the qualifier (the vocabulary's sex-specific mass forms are gram forms; this account prints kilograms; the Erythrocebus precedent)", 620, grzimek)
add(gorilla, "species", "AdultBodyMass_kg", "135\u2013275 kg", 135, 275, "kg",
    "males (the second of the account's two sex-specific weights; see the females row for the two-row treatment)", 620, grzimek)
add(gorilla, "species", "AdultBodyMass_kg", "350 kg", 350, 350, "kg",
    "occasionally reached in individuals that become fat in captivity; a captive extreme standing as its own point row, apart from the two sex ranges", 620, grzimek)

## --- the densities (p. 621) ---
grab("Population densities of 0.35\u20130.75/sq km have been recorded in various parts of Africa where gorillas occupy areas of at least 100 sq km; if unfavorable habitat within such areas is not considered, maximum density would be nearly 1/sq km (Harcourt, Fossey, and Sabater Pi 1981).", community)
add(gorilla, "species", "PopulationDensity_n_per_km2", "0.35\u20130.75/sq km", 0.35, 0.75, "n per sq km",
    "recorded in various parts of Africa where gorillas occupy areas of at least 100 sq km", 621, hfsp)
add(gorilla, "species", "PopulationDensity_n_per_km2", "nearly 1/sq km", 1, 1, "n per sq km",
    "maximum density, conditional as printed: 'if unfavorable habitat within such areas is not considered, maximum density would be nearly 1/sq km'; the printed 'nearly' stands here", 621, hfsp)

## --- the home ranges (p. 621) ---
grab("Annual group home range probably varies from 4 sq km to 25 sq km and averages about 8 sq km (Fossey 1974; Fossey and Harcourt 1977).", community)
add(gorilla, "species", "HomeRange_km2", "4 sq km to 25 sq km", 4, 25, "sq km",
    "annual group home range, 'probably varies' as printed", 621, fossey_hr)
add(gorilla, "species", "HomeRange_km2", "about 8 sq km", 8, 8, "sq km",
    "average annual group home range, as printed; the printed average carried as its own point row, apart from the range (the Colobus precedent)", 621, fossey_hr)
grab("A. G. Goodall (1977), however, reported the home range of a group to be 34 sq km", community)
add(gorilla, "species", "HomeRange_km2", "34 sq km", 34, 34, "sq km",
    "the home range of a single group (A. G. Goodall 1977), standing as its own point row", 621, goodall77)
grab("Casimir and Butenandt (1973) stated that over a period of years 40\u201350 sq km probably would be used by one group.", community)
add(gorilla, "species", "HomeRange_km2", "40\u201350 sq km", 40, 50, "sq km",
    "the area one group probably would use over a period of years -- a multi-year cumulative range, not an annual one; 'probably' as printed", 621, casimir)

## --- the group sizes (p. 621) ---
grab("In his study area in the Virunga Volcanoes region group size ranged from 2 to 30 individuals.", social)
grab("On the average there were 16.9 animals, including 1.7 fully adult males (silverbacks), 1.5 subadult males (blackbacks), 6.2 adult or subadult females, 2.9 juveniles (3\u20136 years old), and 4.6 infants (under 3 years).", social)
add(gorilla, "species", "SocialGroupSize", "2 to 30", 2, 30, "individuals",
    "Virunga Volcanoes region (Schaller 1963)", 621, schaller)
add(gorilla, "species", "SocialGroupSize", "16.9", 16.9, 16.9, "individuals",
    "average, as printed; the printed average carried as its own point row, apart from the range (the Colobus precedent). Composition on the average: 1.7 fully adult males (silverbacks), 1.5 subadult males (blackbacks), 6.2 adult or subadult females, 2.9 juveniles (3-6 years old) and 4.6 infants (under 3 years); Virunga Volcanoes region", 621, schaller)
grab("In other regions average group size has varied from 6 to 13 (Goodall and Groves 1977).", social)
add(gorilla, "species", "SocialGroupSize", "6 to 13", 6, 13, "individuals",
    "a range of regional averages, as printed ('In other regions average group size has varied from 6 to 13') -- the bounds are averages of regions, not group sizes", 621, gg77)
grab("The smallest groups, averaging 4\u20138 members, are found in the western lowland subspecies (Dixson 1981).", social)
add(gorilla, "species", "SocialGroupSize", "4\u20138", 4, 8, "individuals",
    "the smallest groups, averaging 4-8 members, in the western lowland subspecies (G. g. gorilla); carried at species scope with the subspecies attribution standing here (the Cercocebus atys precedent); a range of averages, as printed", 621, dixson)
grab("Median group composition throughout the range of Gorilla is 1 silverback, 1 blackback, 3 adult females, and 2 or 3 immatures (Harcourt, Fossey, and Sabater Pi 1981).", social)

## --- the reproduction passage (p. 621) ---
grab("Females give birth every 3.5\u20134.5 years unless the infant dies.", reproduction)
add(gorilla, "species", "InterbirthInterval_yr", "3.5\u20134.5 years", 3.5, 4.5, "years",
    "'Females give birth every 3.5-4.5 years unless the infant dies'; the sentence is uncited narrative -- the Schaller (1963) citation at the head of the passage attaches to the preceding breeding-season sentence, not to this figure, so nowak_source is empty", 621, "")
grab("The estrous cycle lasts about 27\u201328 days, and estrus 1\u20133 days (Harcourt, Stewart, and Fossey 1981; Watts 1991).", reproduction)
add(gorilla, "species", "EstrousCycle_d", "about 27\u201328 days", 27, 28, "days",
    "about, as printed", 621, hsf_watts)
add(gorilla, "species", "EstrusDuration_d", "1\u20133 days", 1, 3, "days",
    "", 621, hsf_watts)
grab("Estimates of gestation range from 251 to 295 days, though Dixson (1981) gave the average as precisely 257.6 days.", reproduction)
add(gorilla, "species", "GestationLen_d", "251 to 295 days", 251, 295, "days",
    "'Estimates of gestation range from 251 to 295 days'; the sentence's only citation (Dixson 1981) attaches to the average that follows, carried on its own row, so this row's nowak_source is empty", 621, "")
add(gorilla, "species", "GestationLen_d", "257.6 days", 257.6, 257.6, "days",
    "average, 'given as precisely 257.6 days' (Dixson 1981); the printed average carried as its own point row, apart from the estimates range (the Mandrillus precedent)", 621, dixson)
grab("There is normally a single young, but twins occur rarely.", reproduction)
add(gorilla, "species", "LitterSize", "a single young", 1, 1, "young",
    "normally, as printed: 'There is normally a single young, but twins occur rarely'; the sentence carries no citation of its own", 621, "")
grab("The weight at birth is about 2 kg.", reproduction)
add(gorilla, "species", "NeonateBodyMass_kg", "about 2 kg", 2, 2, "kg",
    "about, as printed; the sentence carries no citation of its own", 621, "")
grab("Young are weaned at 3\u20134 years (Watts 1991).", reproduction)
add(gorilla, "species", "WeaningAge_yr", "3\u20134 years", 3, 4, "years",
    "the year form of the weaning variable (the Pan precedent): the account prints weaning in years", 621, watts)
grab("The age of physiological sexual maturity is about 6\u20138 years in females and 10 years in males, but breeding in the wild normally does not begin until females are 9\u201310 and males 15 years old, about the time when emigration occurs.", reproduction)
add(gorilla, "species", "SexualMaturityAge_female_yr", "about 6\u20138 years", 6, 8, "years",
    "about; females; the age of physiological sexual maturity; uncited. Carried under the sex-specific year form SexualMaturityAge_female_yr, coined here on the pattern of the sex-specific month forms: the account separates the sexes and prints the ages in years (see the reader header)", 621, "")
add(gorilla, "species", "SexualMaturityAge_male_yr", "10 years", 10, 10, "years",
    "males; the age of physiological sexual maturity; uncited; the sex-specific year form SexualMaturityAge_male_yr (see the females row)", 621, "")
add(gorilla, "species", "AgeAtFirstBreeding_yr", "9\u201310 years", 9, 10, "years",
    "females; breeding in the wild normally does not begin until females are 9-10 years old, about the time when emigration occurs; uncited", 621, "")
add(gorilla, "species", "AgeAtFirstBreeding_yr", "15 years", 15, 15, "years",
    "males; breeding in the wild normally does not begin until males are 15 years old; uncited", 621, "")

## --- the longevity, two rows (p. 621) ---
grab("Life span in the wild may be up to 50 years.", reproduction)
add(gorilla, "species", "MaxLongevity_yr", "up to 50 years", NA, 50, "years",
    "life span in the wild, hedged as printed ('may be up to 50 years'): a one-sided upper bound with no lower bound printed; uncited", 621, "")
grab("A captive gorilla lived for exactly 54 years (Washington Post, 1 January 1985).", reproduction)
add(gorilla, "species", "MaxLongevity_yr", "54 years", 54, 54, "years",
    "a captive gorilla lived for exactly 54 years; a captive record standing as its own point row, apart from the hedged wild figure (the Pan precedent)", 621, washpost)

## --- the snapshot-only matter stands in the snapshot (grabbed here
##     so a snapshot change that dropped it would stop the build; no
##     rows stand on it) ---
grab("When standing on two feet the gorilla has a height of 1.25\u20131.75 meters", description)
grab("The span of the outstretched arms, about 2.00\u20132.75 meters, is far greater than the standing height.", description)
grab("the chest is as much as 508 mm across", description)
grab("The circumference of the chest of the male is 1.25\u20131.75 meters.", description)
grab("Groups observed by Schaller moved 90\u20131,800 meters per day.", ecology)
grab("suggest that daily movement is usually about 400\u20131,000 meters", ecology)
grab("groups moved an average of 596 meters per day", ecology_621)
grab("they covered 1,240 meters per day", ecology_621)
grab("determined that the mountain gorilla spends about 45 percent of the day feeding", ecology_621)
grab("85.8 percent of the diet of G. g. beringei consisted of leaves, shoots, and stems", ecology_621)
grab("Fossey (1972) identified 16 vocalizations emitted by Gorilla, and Schaller (1963) described 22.", vocalizations)
grab("loud hoots that can be heard 1 km away by people", vocalizations)
grab("slaps its chest with slightly cupped hands, first one, then the other, 2\u201320 times", vocalizations)
grab("Mortality in stable populations is 42 percent for immatures, mostly in the first year of life, and 5 percent for adults.", reproduction)
grab("Females generally give birth to only 2\u20133 surviving young during their reproductive life", reproduction)
grab("Olney, Ellis, and Fisken (1994) indicated that 362 of the 633 individuals held by the world's zoos had been bred in captivity.", status)
grab("Vedder (1987) estimated total numbers of G. g. beringei as 370\u2013440.", status_622)
grab("The western subspecies has been estimated to number 40,000 animals (A. H. Harcourt 1986)", status_622)

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the fourteen expected section blocks,
##     each stamped with the account locator.
expected_sections <- c("heading", "taxonomy", "plate_619", "plate_620",
                       "taxonomy_620", "description", "ecology",
                       "ecology_621", "community", "social",
                       "vocalizations", "reproduction", "status",
                       "status_622")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Gorilla account, pp. 618-622")
## (2) Scope counts: 28 rows, ALL species-scope under Gorilla
##     gorilla, none genus-scope, all secondary.
counts_ok <- nrow(out) == 28L &&
  sum(out$scope == "species") == 28L &&
  sum(out$scope == "genus") == 0L &&
  all(out$species_as_printed == gorilla) &&
  all(out$data_role == "secondary")
## (3) The tail: exactly one TailLen_mm row, 0/0, uncited, p. 620.
tail_row <- out[out$variable == "TailLen_mm", ]
tail_ok <- nrow(tail_row) == 1L && tail_row$value_low == 0 &&
  tail_row$value_high == 0 && tail_row$nowak_source == "" &&
  tail_row$source_page == 620
## (4) The weights: exactly three AdultBodyMass_kg rows -- females
##     70-140 and males 135-275 (the sex leading each qualifier)
##     and the captive point 350 -- all Grzimek 1975, all p. 620.
mass <- out[out$variable == "AdultBodyMass_kg", ]
mrow <- mass[grepl("^males", mass$qualifier), ]
frow <- mass[grepl("^females", mass$qualifier), ]
crow <- mass[grepl("captivity", mass$qualifier), ]
mass_ok <- nrow(mass) == 3L && nrow(mrow) == 1L && nrow(frow) == 1L &&
  nrow(crow) == 1L &&
  frow$value_low == 70 && frow$value_high == 140 &&
  mrow$value_low == 135 && mrow$value_high == 275 &&
  crow$value_low == 350 && crow$value_high == 350 &&
  all(mass$nowak_source == grzimek) &&
  all(mass$source_page == 620)
## (5) The densities: exactly two rows -- the recorded 0.35-0.75
##     range and the conditional maximum point 1 -- both Harcourt,
##     Fossey, and Sabater Pi 1981.
dens <- out[out$variable == "PopulationDensity_n_per_km2", ]
dens_ok <- nrow(dens) == 2L &&
  any(dens$value_low == 0.35 & dens$value_high == 0.75) &&
  any(dens$value_low == 1 & dens$value_high == 1) &&
  all(dens$nowak_source == hfsp) &&
  grepl("nearly", dens$qualifier[dens$value_low == 1], fixed = TRUE) &&
  grepl("unfavorable habitat", dens$qualifier[dens$value_low == 1], fixed = TRUE)
## (6) The home ranges: exactly four rows -- 4-25 and the average
##     8 (Fossey 1974; Fossey and Harcourt 1977), the Goodall group
##     at 34, and the Casimir and Butenandt 40-50 with its
##     multi-year basis standing in the qualifier.
hr <- out[out$variable == "HomeRange_km2", ]
hr_ok <- nrow(hr) == 4L &&
  any(hr$value_low == 4 & hr$value_high == 25 & hr$nowak_source == fossey_hr) &&
  any(hr$value_low == 8 & hr$value_high == 8 & hr$nowak_source == fossey_hr) &&
  any(hr$value_low == 34 & hr$value_high == 34 & hr$nowak_source == goodall77) &&
  any(hr$value_low == 40 & hr$value_high == 50 & hr$nowak_source == casimir) &&
  grepl("period of years", hr$qualifier[hr$value_low == 40], fixed = TRUE)
## (7) The group sizes: exactly four rows -- Schaller 2-30 and his
##     average 16.9, the Goodall and Groves range of averages
##     6-13, and the Dixson western lowland 4-8 -- so the median
##     group composition stands on no row.
gs <- out[out$variable == "SocialGroupSize", ]
gs_ok <- nrow(gs) == 4L &&
  any(gs$value_low == 2 & gs$value_high == 30 & gs$nowak_source == schaller) &&
  any(gs$value_low == 16.9 & gs$value_high == 16.9 & gs$nowak_source == schaller) &&
  any(gs$value_low == 6 & gs$value_high == 13 & gs$nowak_source == gg77) &&
  any(gs$value_low == 4 & gs$value_high == 8 & gs$nowak_source == dixson) &&
  grepl("range of regional averages", gs$qualifier[gs$value_low == 6], fixed = TRUE) &&
  grepl("western lowland", gs$qualifier[gs$value_low == 4], fixed = TRUE)
## (8) The interbirth interval: one row, 3.5-4.5 years, uncited.
ibi <- out[out$variable == "InterbirthInterval_yr", ]
ibi_ok <- nrow(ibi) == 1L && ibi$value_low == 3.5 && ibi$value_high == 4.5 &&
  ibi$nowak_source == ""
## (9) The gestation pair: the estimates range 251-295 (uncited)
##     and Dixson's average 257.6 as a point row inside it.
gest <- out[out$variable == "GestationLen_d", ]
gest_ok <- nrow(gest) == 2L &&
  any(gest$value_low == 251 & gest$value_high == 295 & gest$nowak_source == "") &&
  any(gest$value_low == 257.6 & gest$value_high == 257.6 & gest$nowak_source == dixson) &&
  257.6 > 251 && 257.6 < 295
## (10) The rest of the reproduction set: estrous cycle 27-28 and
##      estrus 1-3 (Harcourt, Stewart, and Fossey 1981; Watts
##      1991); litter size 1 and birth weight about 2 kg, both
##      uncited; weaning 3-4 under WeaningAge_yr (Watts 1991).
repro_ok <-
  out$value_low[out$variable == "EstrousCycle_d"] == 27 &&
  out$value_high[out$variable == "EstrousCycle_d"] == 28 &&
  out$nowak_source[out$variable == "EstrousCycle_d"] == hsf_watts &&
  out$value_low[out$variable == "EstrusDuration_d"] == 1 &&
  out$value_high[out$variable == "EstrusDuration_d"] == 3 &&
  out$nowak_source[out$variable == "EstrusDuration_d"] == hsf_watts &&
  out$value_low[out$variable == "LitterSize"] == 1 &&
  out$nowak_source[out$variable == "LitterSize"] == "" &&
  out$value_low[out$variable == "NeonateBodyMass_kg"] == 2 &&
  out$nowak_source[out$variable == "NeonateBodyMass_kg"] == "" &&
  out$value_low[out$variable == "WeaningAge_yr"] == 3 &&
  out$value_high[out$variable == "WeaningAge_yr"] == 4 &&
  out$nowak_source[out$variable == "WeaningAge_yr"] == watts
## (11) The maturity and first breeding: the sex-specific year
##      forms (female 6-8; male point 10) and two pooled
##      AgeAtFirstBreeding_yr rows (females 9-10; males point 15,
##      the sex leading each qualifier), all uncited.
matf <- out[out$variable == "SexualMaturityAge_female_yr", ]
matm <- out[out$variable == "SexualMaturityAge_male_yr", ]
afb <- out[out$variable == "AgeAtFirstBreeding_yr", ]
mat_ok <- nrow(matf) == 1L && matf$value_low == 6 && matf$value_high == 8 &&
  nrow(matm) == 1L && matm$value_low == 10 && matm$value_high == 10 &&
  nrow(afb) == 2L &&
  any(afb$value_low == 9 & afb$value_high == 10 &
        grepl("^females", afb$qualifier)) &&
  any(afb$value_low == 15 & afb$value_high == 15 &
        grepl("^males", afb$qualifier)) &&
  all(c(matf$nowak_source, matm$nowak_source, afb$nowak_source) == "")
## (12) The longevity: exactly two MaxLongevity_yr rows -- the
##      hedged wild figure, one-sided (NA, 50), uncited; and the
##      captive record 54 (Washington Post, 1 January 1985).
lon <- out[out$variable == "MaxLongevity_yr", ]
lon_ok <- nrow(lon) == 2L &&
  any(is.na(lon$value_low) & lon$value_high == 50 & lon$nowak_source == "") &&
  any(lon$value_low == 54 & lon$value_high == 54 & lon$nowak_source == washpost)
## (13) The deliberate absences: no bound standing on the standing
##      height (1.25, 1.75), the arm span (2.75), the chest
##      breadth (508), the daily movements (596, 1,240, 1,800),
##      the diet percentage (85.8), the mortality percentages
##      (42, 5 as bounds on a longevity row are excluded by the
##      variable checks), the zoo counts (362, 633), the
##      at-least-200-kg climbing male (200), or the population
##      estimates (40,000; 370; 440); the species set exactly
##      Gorilla gorilla.
abs_ok <- !any(out$value_low %in% c(508, 2.75, 1.25, 1.75, 596, 1240, 1800,
                                    85.8, 362, 633, 200, 40000, 370, 440)) &&
  !any(out$value_high %in% c(508, 2.75, 596, 1240, 1800, 85.8, 362, 633,
                             200, 40000, 370, 440)) &&
  identical(unique(out$species_as_printed), gorilla)
## (14) The variable set is exactly as expected (16 variables,
##      including the coined sex-specific year maturity forms and
##      the Pan build's WeaningAge_yr).
expected_vars <- c("AdultBodyMass_kg", "AgeAtFirstBreeding_yr",
                   "EstrousCycle_d", "EstrusDuration_d",
                   "GestationLen_d", "HomeRange_km2",
                   "InterbirthInterval_yr", "LitterSize",
                   "MaxLongevity_yr", "NeonateBodyMass_kg",
                   "PopulationDensity_n_per_km2",
                   "SexualMaturityAge_female_yr",
                   "SexualMaturityAge_male_yr", "SocialGroupSize",
                   "TailLen_mm", "WeaningAge_yr")
vars_ok <- identical(sort(unique(out$variable)), sort(expected_vars))
## (15) Bounds: exactly one NA bound in the table (the wild
##      longevity's low); every complete range ordered.
na_bounds <- sum(is.na(out$value_low) | is.na(out$value_high))
fb_ok <- na_bounds == 1L &&
  all(out$value_low <= out$value_high, na.rm = TRUE)
## (16) Pages: four rows on p. 620 (the tail and the three
##      weights); twenty-four on p. 621.
pages_ok <- sum(out$source_page == 620) == 4L &&
  sum(out$source_page == 621) == 24L
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (28 rows, all species-scope under Gorilla gorilla, none genus-scope; all secondary)",
            "tail (one row, 0/0, uncited, p. 620)",
            "weights (three pooled rows: females 70-140 kg, males 135-275 kg, captive point 350 kg; sex leading the range qualifiers; Grzimek 1975; p. 620)",
            "densities (two rows: recorded 0.35-0.75 and the conditional maximum point 1 with its condition standing)",
            "home ranges (four rows: annual 4-25 and average 8; Goodall group 34; Casimir and Butenandt 40-50 with the multi-year basis standing)",
            "group sizes (four rows: Schaller 2-30 and average 16.9; Goodall and Groves range of averages 6-13; Dixson western lowland 4-8; no row on the median composition)",
            "interbirth interval (one row, 3.5-4.5 years, uncited)",
            "gestation pair (estimates 251-295 uncited; Dixson average 257.6 as a point row inside the range)",
            "reproduction set (estrous 27-28 and estrus 1-3; litter 1 and birth weight 2 kg uncited; weaning 3-4 under WeaningAge_yr)",
            "maturity and first breeding (SexualMaturityAge_female_yr 6-8; SexualMaturityAge_male_yr 10; AgeAtFirstBreeding_yr females 9-10 and males 15; all uncited)",
            "longevity (two rows: hedged wild one-sided NA-50, uncited; captive record 54, Washington Post)",
            "deliberate absences (no bound on the height, span, chest, movement, diet, mortality, zoo-count or population figures; species set exactly Gorilla gorilla)",
            "variable set as expected",
            "bounds (exactly one NA bound; complete ranges ordered)",
            "pages (4 rows on p. 620; 24 on p. 621)"),
  expected = c("14 sections; locator on all rows",
               "28; 28 species; 0 genus; secondary",
               "0/0",
               "70-140 females; 135-275 males; 350 captive",
               "0.35-0.75; 1",
               "4-25; 8; 34; 40-50",
               "2-30; 16.9; 6-13; 4-8",
               "3.5-4.5, uncited",
               "251-295; 257.6",
               "27-28; 1-3; 1; 2; 3-4",
               "6-8; 10; 9-10; 15",
               "NA-50; 54",
               "0 such bounds",
               "16 variables",
               "1 NA-bound row; TRUE",
               "4 on 620; 24 on 621"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Gorilla account, pp. 618-622"),
                     "locator rows"),
               paste(nrow(out), "rows;",
                     sum(out$scope == "species"), "species-scope;",
                     sum(out$scope == "genus"), "genus-scope"),
               paste(nrow(tail_row), "tail rows"),
               paste(nrow(mass), "mass rows"),
               paste(nrow(dens), "density rows"),
               paste(nrow(hr), "home-range rows"),
               paste(nrow(gs), "group-size rows"),
               paste(nrow(ibi), "interbirth rows"),
               paste(nrow(gest), "gestation rows"),
               paste(sum(out$variable %in% c("EstrousCycle_d", "EstrusDuration_d",
                                             "LitterSize", "NeonateBodyMass_kg",
                                             "WeaningAge_yr")),
                     "reproduction-set rows"),
               paste(nrow(matf) + nrow(matm) + nrow(afb), "maturity rows"),
               paste(nrow(lon), "longevity rows"),
               paste(sum(out$value_low %in% c(508, 2.75, 1.25, 1.75, 596, 1240,
                                              1800, 85.8, 362, 633, 200, 40000,
                                              370, 440), na.rm = TRUE),
                     "such low bounds"),
               paste(length(unique(out$variable)), "variables"),
               paste(na_bounds, "NA-bound rows"),
               paste(sum(out$source_page == 620), "rows on 620;",
                     sum(out$source_page == 621), "on 621")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (tail_ok) "pass" else "mismatch",
             if (mass_ok) "pass" else "mismatch",
             if (dens_ok) "pass" else "mismatch",
             if (hr_ok) "pass" else "mismatch",
             if (gs_ok) "pass" else "mismatch",
             if (ibi_ok) "pass" else "mismatch",
             if (gest_ok) "pass" else "mismatch",
             if (repro_ok) "pass" else "mismatch",
             if (mat_ok) "pass" else "mismatch",
             if (lon_ok) "pass" else "mismatch",
             if (abs_ok) "pass" else "mismatch",
             if (vars_ok) "pass" else "mismatch",
             if (fb_ok) "pass" else "mismatch",
             if (pages_ok) "pass" else "mismatch"),
  stringsAsFactors = FALSE)
for (i in seq_len(nrow(table_checks))) {
  message("table check [", table_checks$result[i], "] ", table_checks$check[i],
          ": expected ", table_checks$expected[i],
          ", observed ", table_checks$observed[i])
}
if (any(table_checks$result != "pass")) {
  warning("Nowak_1999_Gorilla: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Gorilla.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item. The registry is
## consulted first (the Schlenska pattern): the Item name is matched
## with underscores stripped from both sides, because the registry
## formula band can spell the item name with a doubled underscore
## ("Nowak__1999_Gorilla") against this file stem
## ("Nowak_1999_Gorilla"). Until the combined Tier-2 Primates
## registration is applied the lookup finds no row, and the expected
## encoded name for this item (same citation as the book row, Item
## number "Gorilla") stands. readxl is loaded unconditionally:
## a requireNamespace() guard silently skipped lookups on this VM.
code <- "10.56021%2F9780801857898_Gorilla"
for (wb in c("__ReadMe.xlsx", "__ReadMeAddON.xlsx")) {
  wb_path <- file.path(root_dir, wb)
  if (file.exists(wb_path)) {
    filecodes <- suppressMessages(readxl::read_excel(wb_path, sheet = "Sheet1"))
    if (all(c("Item name", "Item encoded") %in% names(filecodes))) {
      key <- function(x) gsub("_", "", x, fixed = TRUE)
      i <- which(!is.na(filecodes[["Item name"]]) &
                   key(filecodes[["Item name"]]) == key("Nowak_1999_Gorilla"))
      if (length(i) == 1L) { code <- filecodes[["Item encoded"]][i]; break }
    }
  }
}
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Gorilla: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
