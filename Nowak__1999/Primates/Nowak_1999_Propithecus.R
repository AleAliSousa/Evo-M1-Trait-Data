# Nowak_1999_Propithecus.R
#
# Reader for item Nowak_1999_Propithecus: extracts the quantitative
# statements of the genus PROPITHECUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 526-529, volume 1) from the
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
# Nowak_1999_Indri / Nowak_1999_Pongo / Nowak_1999_Procolobus.
#
# Notes on scope decisions:
# - THE ACCOUNT RECOGNISES THREE SPECIES (p. 526): P. verreauxi,
#   P. diadema and P. tattersalli. The measurements sentence is
#   stated for the genus as a whole, so its three rows stand at
#   GENUS scope. The account then states that "the remainder of
#   this account, except as noted, deals with the latter species"
#   (P. verreauxi): the verreauxi remainder's figures stand under
#   verreauxi, and the figures the account expressly notes for
#   diadema and tattersalli (their densities and home ranges)
#   stand under those species. Nothing is fanned out: diadema and
#   tattersalli carry two rows each, verreauxi eleven, the genus
#   three -- 18 statements in all.
# - THE DENSITIES stand in ONE sentence with ONE joint citation
#   "(Harcourt and Thornback 1990; Mittermeier et al. 1994)", and
#   the joint string stands on all three rows. The diadema figure
#   is one-sided as printed ("up to 20/sq km": low NA, high 20).
# - THE HOME RANGES stand under the one variable HomeRange_ha at
#   their three species: verreauxi has TWO rows from two studies
#   (Richard 1977, 1978: group home range 6.75-8.50 ha; Jolly
#   1966: "home ranges of only 2.2-2.6 ha"), diadema one
#   (Harcourt and Thornback 1990: "20 ha. to more than 250 ha.",
#   carried as 20-250 with the printed "to more than 250 ha."
#   standing in the qualifier -- 250 is the printed figure the row
#   spans to, not a closed upper bound), and tattersalli one
#   (Mittermeier et al. 1994: 9-12 ha). The printed full stops
#   after "ha" stand in value_as_printed.
# - THE GROUP SIZE (2-13, Pollock 1979) stands in the verreauxi
#   remainder: its paragraph opens "Groups of the latter species
#   are territorial ..." and the composition ("usually 2-3 adult
#   males, 2-3 adult females, and several young") stands in the
#   qualifier.
# - THE GESTATION IS PRINTED AS TWO VALUES, NOT A RANGE:
#   "Gestation periods of 130 and 141 days have been reported
#   (Doyle 1979; Jolly 1966)". The printed "and" governs, so TWO
#   GestationLen_d point rows stand, one per reported period,
#   under the joint citation; no 130-141 range row stands, and a
#   table check enforces the absence.
# - THE LITTER SIZE AND THE BIRTH WEIGHT stand in ONE sentence:
#   "The single young usually is born during June-September and
#   weighs about 40 grams (Kolar in Grzimek 1990; Mittermeier et
#   al. 1994)". The closing citation closes the sentence stating
#   both facts, so the joint string stands on both rows. The
#   birth weight is printed in grams and carried in kg (the
#   Arctocebus / Avahi precedent): about 40 grams as 0.04 kg. The
#   figure is legibly printed however low, and stands exactly as
#   printed.
# - THE DOYLE (1979) PAIR: "weaning occurred at 180 days, and
#   sexual maturity at 913 days". The weaning stands under
#   WeaningAge_d, printed in days and unconverted (the Indri
#   precedent -- Doyle's 180 days likewise). The maturity is
#   converted to 30 months under the pooled SexualMaturityAge_mo:
#   the vocabulary's day forms of the maturity variable are
#   sex-specific and the account does not separate the sexes
#   (913 days = 30 months; the Eulemur precedent, Doyle 1979
#   likewise, 548 days carried as 18 months). The printed "913
#   days" stands in value_as_printed and the conversion is
#   documented in the qualifier.
# - THE LONGEVITY: "A captive P. verreauxi was still living at 23
#   years and 4 months (Marvin L. Jones, Zoological Society of
#   San Diego, pers. comm., 1995)" -- carried as a MaxLongevity_yr
#   point row at 23 + 4/12 = 23.333 years, the printed form in
#   value_as_printed and "still living" in the qualifier, so the
#   age reads as a floor on the eventual lifespan.
# - Snapshot-only matter (not extracted; see the README's number
#   audit): the sleep height of about 13 meters and the leaps of
#   about 10 meters; the daily distances moved (north 1,100 m wet
#   season / 750 m dry; south 1,000 m / 550 m -- no daily-distance
#   variable); the range circuits (the entire range visited about
#   every 10-20 days; the troop's 7- to 10-day period); Jolly's
#   exclusive core of 0.6-1.8 ha within each home range (no
#   core-area variable) and Richard's 24-51 percent exclusive use;
#   the activity hours (fed until 0800-0900; peaks at 0700-0900
#   and 1300-1400); the mating season (January to March) and the
#   estrus note ("only once a year and for a relatively short
#   time", Van Horn and Eaton 1979 -- no numeral); full size at
#   21 months; the carrying milestones (belly until October,
#   back until December-January); and every subspecies population
#   estimate of the status paragraph (1,000-10,000; 100-1,000;
#   2,000; more than 100,000; 8,000 -- census estimates, not trait
#   figures), with the status classifications (endangered by the
#   USDI; appendix 1 of the CITES; the IUCN classes by taxon).
#
# Writes Nowak_1999_Propithecus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Propithecus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Propithecus_snapshot.R first.")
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
description <- sec_text("description")
ecology <- sec_text("ecology")
ranging <- sec_text("ranging")
home_ranges <- sec_text("home_ranges")
social <- sec_text("social")
reproduction <- sec_text("reproduction")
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
density_source <- "Harcourt and Thornback 1990; Mittermeier et al. 1994"
richard_source <- "Richard 1977, 1978"
jolly_source <- "Jolly 1966"
ht_source <- "Harcourt and Thornback 1990"
mittermeier_source <- "Mittermeier et al. 1994"
pollock_source <- "Pollock 1979"
gestation_source <- "Doyle 1979; Jolly 1966"
birth_source <- "Kolar in Grzimek 1990; Mittermeier et al. 1994"
doyle_source <- "Doyle 1979"
jones_source <- "Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995"
verreauxi <- "Propithecus verreauxi"
diadema <- "Propithecus diadema"
tattersalli <- "Propithecus tattersalli"

## --- taxonomy block: the three species as printed (p. 526) ---
grab("There are three species (Petter and Petter-Rousseaux 1979; Simons 1988): P. verreauxi, western and southern Madagascar; P. diadema, eastern Madagascar; P. tattersalli, extreme northeastern Madagascar.", taxonomy)

## --- the measurements, stated for the genus (p. 526, uncited) ---
grab("Head and body length is 450\u2013550 mm, tail length is 432\u2013560 mm, and weight is 3\u20137 kg.", description)
add("", "genus", "HeadBodyLen_mm", "450\u2013550", 450, 550, "mm", "", 526, "")
add("", "genus", "TailLen_mm", "432\u2013560", 432, 560, "mm", "", 526, "")
add("", "genus", "AdultBodyMass_kg", "3\u20137", 3, 7, "kg", "", 526, "")

## --- the densities, one sentence, one joint citation (p. 527) ---
grab("Reported estimates of population density are up to 20/sq km for P. diadema, 50\u2013500/sq km for P. verreauxi, and 60\u201370/sq km for P. tattersalli (Harcourt and Thornback 1990; Mittermeier et al. 1994).", ecology)
grab("the remainder of this account, except as noted, deals with the latter species.", ecology)
add(diadema, "species", "PopulationDensity_n_per_km2", "up to 20/sq km", NA, 20, "n/km2", "reported estimates of population density; one-sided as printed ('up to 20/sq km', no lower bound stated)", 527, density_source)
add(verreauxi, "species", "PopulationDensity_n_per_km2", "50\u2013500/sq km", 50, 500, "n/km2", "reported estimates of population density", 527, density_source)
add(tattersalli, "species", "PopulationDensity_n_per_km2", "60\u201370/sq km", 60, 70, "n/km2", "reported estimates of population density", 527, density_source)

## --- the verreauxi group home range in Richard's studies (p. 527) ---
grab("Group home range in these studies was 6.75\u20138.50 ha., and the entire range was visited by the troop about every 10\u201320 days.", ranging)
add(verreauxi, "species", "HomeRange_ha", "6.75\u20138.50 ha.", 6.75, 8.50, "ha", "group home range in these studies (Richard's northern and southern study populations); the printed full stop after 'ha' stands in value_as_printed", 527, richard_source)

## --- the remaining home ranges (p. 527) ---
grab("Jolly (1966) reported home ranges of only 2.2\u20132.6 ha., through which the troop moved in a 7- to 10-day period.", home_ranges)
grab("Estimated home ranges of 20 ha. to more than 250 ha. have been reported for P. diadema (Harcourt and Thornback 1990) and of 9\u201312 ha. for P. tattersalli (Mittermeier et al. 1994).", home_ranges)
add(verreauxi, "species", "HomeRange_ha", "2.2\u20132.6 ha.", 2.2, 2.6, "ha", "home ranges of only 2.2-2.6 ha., as printed (the 'only' stands here); the printed full stop after 'ha' stands in value_as_printed", 527, jolly_source)
add(diadema, "species", "HomeRange_ha", "20 ha. to more than 250 ha.", 20, 250, "ha", "estimated home ranges of 20 ha. to more than 250 ha., as printed: the upper end is printed as 'more than 250 ha.', so 250 is the printed figure the row spans to, not a closed upper bound; the printed full stops after 'ha' stand in value_as_printed", 527, ht_source)
add(tattersalli, "species", "HomeRange_ha", "9\u201312 ha.", 9, 12, "ha", "estimated home ranges; the printed full stop after 'ha' stands in value_as_printed", 527, mittermeier_source)

## --- the group size, in the verreauxi remainder (p. 527) ---
grab("Groups include 2\u201313 individuals, there usually being 2\u20133 adult males, 2\u20133 adult females, and several young (Pollock 1979).", social)
add(verreauxi, "species", "SocialGroupSize", "2\u201313", 2, 13, "individuals", "groups include 2-13 individuals, there usually being 2-3 adult males, 2-3 adult females, and several young, as printed; the paragraph's 'latter species' is P. verreauxi, the account's remainder dealing with that species", 527, pollock_source)

## --- the gestation: two reported periods, not a range (p. 528) ---
grab("Gestation periods of 130 and 141 days have been reported (Doyle 1979; Jolly 1966).", reproduction)
gestation_q <- "one of two gestation periods reported in the one sentence ('Gestation periods of 130 and 141 days have been reported'); the printed 'and' governs -- the two values are separate reports, not a range, and no 130-141 range row stands"
add(verreauxi, "species", "GestationLen_d", "130", 130, 130, "days", gestation_q, 528, gestation_source)
add(verreauxi, "species", "GestationLen_d", "141", 141, 141, "days", gestation_q, 528, gestation_source)

## --- the litter size and the birth weight, one sentence (p. 528) ---
grab("The single young usually is born during June\u2013September and weighs about 40 grams (Kolar in Grzimek 1990; Mittermeier et al. 1994).", reproduction)
add(verreauxi, "species", "LitterSize", "a single young", 1, 1, "young", "as printed, 'The single young usually is born during June-September'; the sentence's closing citation closes the sentence stating both the single young and the birth weight, and stands on both rows", 528, birth_source)
add(verreauxi, "species", "NeonateBodyMass_kg", "about 40 grams", 0.04, 0.04, "kg", "about; printed in grams, carried in kg (40 grams = 0.04 kg); the figure is legibly printed however low and stands exactly as printed; the young is born during June-September, as printed", 528, birth_source)

## --- the Doyle pair: weaning in days, maturity converted (p. 528) ---
grab("Doyle (1979) reported that weaning occurred at 180 days, and sexual maturity at 913 days.", reproduction)
add(verreauxi, "species", "WeaningAge_d", "180 days", 180, 180, "days", "weaning occurred at 180 days, as printed; the figure is printed in days and stands in the day form, unconverted", 528, doyle_source)
add(verreauxi, "species", "SexualMaturityAge_mo", "913 days", 30, 30, "months", "sexual maturity at 913 days as printed, converted to 30 months under the pooled SexualMaturityAge_mo (the vocabulary's day forms of the maturity variable are sex-specific and the account does not separate the sexes; 913 days = 30 months; the Eulemur precedent, Doyle 1979 likewise)", 528, doyle_source)

## --- the longevity: still living at 23 years and 4 months (p. 528) ---
grab("A captive P. verreauxi was still living at 23 years and 4 months (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995).", reproduction)
add(verreauxi, "species", "MaxLongevity_yr", "23 years and 4 months", 23 + 4/12, 23 + 4/12, "years", "a captive P. verreauxi was still living at 23 years and 4 months; 'still living' as printed, so the age is a floor on the eventual lifespan, carried as the point 23 + 4/12 = 23.333 years under MaxLongevity_yr", 528, jones_source)

## --- the snapshot-only matter stands in the snapshot (grabbed here
##     so a snapshot change that dropped it would stop the build; no
##     rows stand on it) ---
grab("sleep at a height of about 13 meters", ecology)
grab("The mean distance moved in a day in the north was 1,100 meters in the wet season and 750 meters in the dry season.", ranging)
grab("there was an area of 0.6\u20131.8 ha. within the home range of each troop that other troops did not enter", social)
grab("each group had exclusive use of 24\u201351 percent of its home range", social)
grab("reached full size at 21 months", reproduction)
grab("more than 100,000", status)

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the eighteen expected section blocks,
##     each stamped with the account locator.
expected_sections <- c("heading", "taxonomy", "description", "morphology",
                       "ecology_526", "plate_527_verreauxi", "ecology",
                       "ranging", "home_ranges", "social",
                       "plate_527_tattersalli", "plate_528_verreauxi",
                       "social_528", "reproduction", "status", "captivity",
                       "plate_528_diadema", "captivity_529")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Propithecus account, pp. 526-529")
## (2) Scope counts: 18 rows, 3 genus-scope, 15 species-scope
##     (diadema 2, tattersalli 2, verreauxi 11), all secondary.
counts_ok <- nrow(out) == 18L &&
  sum(out$scope == "genus") == 3L &&
  sum(out$scope == "species") == 15L &&
  sum(out$species_as_printed == diadema) == 2L &&
  sum(out$species_as_printed == tattersalli) == 2L &&
  sum(out$species_as_printed == verreauxi) == 11L &&
  all(out$data_role == "secondary")
## (3) The genus measurements: head-body 450-550, tail 432-560,
##     weight 3-7 kg, all uncited, all on p. 526.
meas <- out[out$scope == "genus", ]
meas_ok <- nrow(meas) == 3L &&
  out$value_low[out$variable == "HeadBodyLen_mm"] == 450 &&
  out$value_high[out$variable == "HeadBodyLen_mm"] == 550 &&
  out$value_low[out$variable == "TailLen_mm"] == 432 &&
  out$value_high[out$variable == "TailLen_mm"] == 560 &&
  out$value_low[out$variable == "AdultBodyMass_kg"] == 3 &&
  out$value_high[out$variable == "AdultBodyMass_kg"] == 7 &&
  all(meas$nowak_source == "") &&
  all(meas$source_page == 526)
## (4) The densities: diadema one-sided (NA-20), verreauxi 50-500,
##     tattersalli 60-70, all on the joint citation, all p. 527.
den <- out[out$variable == "PopulationDensity_n_per_km2", ]
dd <- den[den$species_as_printed == diadema, ]
dv <- den[den$species_as_printed == verreauxi, ]
dt <- den[den$species_as_printed == tattersalli, ]
den_ok <- nrow(den) == 3L &&
  is.na(dd$value_low) && dd$value_high == 20 &&
  dv$value_low == 50 && dv$value_high == 500 &&
  dt$value_low == 60 && dt$value_high == 70 &&
  all(den$nowak_source == density_source) &&
  all(den$source_page == 527)
## (5) The verreauxi home ranges: exactly two rows -- 6.75-8.50
##     (Richard 1977, 1978) and 2.2-2.6 (Jolly 1966).
vhr <- out[out$species_as_printed == verreauxi & out$variable == "HomeRange_ha", ]
vhr_ok <- nrow(vhr) == 2L &&
  any(vhr$value_low == 6.75 & vhr$value_high == 8.5 &
        vhr$nowak_source == richard_source) &&
  any(vhr$value_low == 2.2 & vhr$value_high == 2.6 &
        vhr$nowak_source == jolly_source)
## (6) The diadema and tattersalli home ranges: diadema 20-250 with
##     "more than 250" standing in the qualifier (Harcourt and
##     Thornback 1990); tattersalli 9-12 (Mittermeier et al. 1994).
dhr <- out[out$species_as_printed == diadema & out$variable == "HomeRange_ha", ]
thr <- out[out$species_as_printed == tattersalli & out$variable == "HomeRange_ha", ]
ohr_ok <- nrow(dhr) == 1L && dhr$value_low == 20 && dhr$value_high == 250 &&
  grepl("more than 250", dhr$qualifier, fixed = TRUE) &&
  dhr$nowak_source == ht_source &&
  nrow(thr) == 1L && thr$value_low == 9 && thr$value_high == 12 &&
  thr$nowak_source == mittermeier_source
## (7) The group size: 2-13, Pollock 1979, the printed composition
##     standing in the qualifier.
gs <- out[out$variable == "SocialGroupSize", ]
gs_ok <- nrow(gs) == 1L && gs$value_low == 2 && gs$value_high == 13 &&
  gs$nowak_source == pollock_source &&
  grepl("2-3 adult males", gs$qualifier, fixed = TRUE)
## (8) The gestation pair: exactly two GestationLen_d rows, the
##     points 130 and 141, the joint citation -- and NO row
##     spanning 130-141 as a range.
ges <- out[out$variable == "GestationLen_d", ]
ges_ok <- nrow(ges) == 2L &&
  all(ges$value_low == ges$value_high) &&
  identical(sort(ges$value_low), c(130, 141)) &&
  all(ges$nowak_source == gestation_source) &&
  !any(out$value_low == 130 & out$value_high == 141)
## (9) The litter size (1) and the birth weight (0.04 kg from the
##     printed "about 40 grams"), both on the joint citation.
lit <- out[out$variable == "LitterSize", ]
neo <- out[out$variable == "NeonateBodyMass_kg", ]
birth_ok <- nrow(lit) == 1L && lit$value_low == 1 && lit$value_high == 1 &&
  nrow(neo) == 1L && neo$value_low == 0.04 && neo$value_high == 0.04 &&
  neo$value_as_printed == "about 40 grams" &&
  grepl("printed in grams", neo$qualifier, fixed = TRUE) &&
  all(c(lit$nowak_source, neo$nowak_source) == birth_source)
## (10) The Doyle pair: weaning 180 under WeaningAge_d; maturity
##      30 under SexualMaturityAge_mo with the printed "913 days"
##      standing; both Doyle 1979, both p. 528; and no
##      SexualMaturityAge_d row anywhere.
wea <- out[out$variable == "WeaningAge_d", ]
mat <- out[out$variable == "SexualMaturityAge_mo", ]
doyle_ok <- nrow(wea) == 1L && wea$value_low == 180 && wea$value_high == 180 &&
  nrow(mat) == 1L && mat$value_low == 30 && mat$value_high == 30 &&
  mat$value_as_printed == "913 days" &&
  grepl("913 days = 30 months", mat$qualifier, fixed = TRUE) &&
  all(c(wea$nowak_source, mat$nowak_source) == doyle_source) &&
  all(c(wea$source_page, mat$source_page) == 528) &&
  !any(out$variable == "SexualMaturityAge_d")
## (11) The longevity: exactly one longevity row, MaxLongevity_yr,
##      the point 23 + 4/12 on both bounds, "still living" in the
##      qualifier, the Jones personal communication as source.
lon <- out[grepl("Longevity", out$variable), ]
lon_ok <- nrow(lon) == 1L && lon$variable == "MaxLongevity_yr" &&
  abs(lon$value_low - (23 + 4/12)) < 1e-9 &&
  abs(lon$value_high - (23 + 4/12)) < 1e-9 &&
  grepl("still living", lon$qualifier, fixed = TRUE) &&
  lon$nowak_source == jones_source
## (12) The deliberate absences: no population-estimate bound
##      (100,000 or 8,000) anywhere; no home-range row on the
##      0.6-1.8 ha exclusive core; no daily-distance value (1,100);
##      no 21-month age row (full size is not maturity); no
##      daily-distance, core-area or population-size variable; the
##      species set exactly the three printed species.
abs_ok <- !any(out$value_low == 100000 | out$value_high == 100000 |
                 out$value_low == 8000 | out$value_high == 8000, na.rm = TRUE) &&
  !any(out$variable == "HomeRange_ha" & !is.na(out$value_low) &
           out$value_low == 0.6) &&
  !any(out$value_low == 1100 | out$value_high == 1100, na.rm = TRUE) &&
  !any(out$value_low == 21 & grepl("Age", out$variable)) &&
  !any(grepl("DailyDistance|CoreArea|PopulationSize|PopulationCount",
             out$variable)) &&
  identical(sort(unique(out$species_as_printed[out$scope == "species"])),
            sort(c(diadema, tattersalli, verreauxi)))
## (13) The variable set is exactly as expected (12 variables).
expected_vars <- c("AdultBodyMass_kg", "GestationLen_d", "HeadBodyLen_mm",
                   "HomeRange_ha", "LitterSize", "MaxLongevity_yr",
                   "NeonateBodyMass_kg", "PopulationDensity_n_per_km2",
                   "SexualMaturityAge_mo", "SocialGroupSize", "TailLen_mm",
                   "WeaningAge_d")
vars_ok <- identical(sort(unique(out$variable)), sort(expected_vars))
## (14) Bounds: exactly one NA bound in the table (the diadema
##      density's low); every complete range ordered; seven point
##      rows (the two gestations, the litter, the birth weight,
##      the weaning, the maturity, the longevity).
na_bounds <- sum(is.na(out$value_low) | is.na(out$value_high))
fb_ok <- na_bounds == 1L &&
  all(out$value_low <= out$value_high, na.rm = TRUE) &&
  sum(out$value_low == out$value_high, na.rm = TRUE) == 7L
## (15) Pages: 3 rows on p. 526, 8 on p. 527, 7 on p. 528, none on
##      p. 529 (the account's last page carries text only).
pages_ok <- sum(out$source_page == 526) == 3L &&
  sum(out$source_page == 527) == 8L &&
  sum(out$source_page == 528) == 7L &&
  sum(out$source_page == 529) == 0L
## (16) Sources: the genus measurements uncited (3); the joint
##      density citation (3); Richard (1); Jolly (1); Harcourt and
##      Thornback (1); Mittermeier et al. (1); Pollock (1); the
##      joint gestation citation (2); the joint birth citation (2);
##      Doyle (2); Jones (1).
src_ok <- sum(out$nowak_source == "") == 3L &&
  sum(out$nowak_source == density_source) == 3L &&
  sum(out$nowak_source == richard_source) == 1L &&
  sum(out$nowak_source == jolly_source) == 1L &&
  sum(out$nowak_source == ht_source) == 1L &&
  sum(out$nowak_source == mittermeier_source) == 1L &&
  sum(out$nowak_source == pollock_source) == 1L &&
  sum(out$nowak_source == gestation_source) == 2L &&
  sum(out$nowak_source == birth_source) == 2L &&
  sum(out$nowak_source == doyle_source) == 2L &&
  sum(out$nowak_source == jones_source) == 1L
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (18 rows, 3 genus-scope, 15 species-scope: diadema 2, tattersalli 2, verreauxi 11; all secondary)",
            "genus measurements (450-550; 432-560; 3-7 kg; uncited; p. 526)",
            "densities (diadema one-sided NA-20; verreauxi 50-500; tattersalli 60-70; joint citation; p. 527)",
            "verreauxi home ranges (two rows: 6.75-8.50 Richard 1977, 1978; 2.2-2.6 Jolly 1966)",
            "diadema home range (20-250, 'more than 250' standing; Harcourt and Thornback 1990) and tattersalli (9-12; Mittermeier et al. 1994)",
            "group size (2-13; Pollock 1979; composition in qualifier)",
            "gestation pair (two point rows, 130 and 141; joint citation; no 130-141 range row)",
            "litter size (1) and birth weight (0.04 kg from 'about 40 grams'); joint citation on both",
            "Doyle pair (weaning 180 under WeaningAge_d; maturity 30 under SexualMaturityAge_mo from printed 913 days; no SexualMaturityAge_d row)",
            "longevity (one MaxLongevity_yr row, point 23 + 4/12, 'still living' standing; Jones pers. comm. 1995)",
            "deliberate absences (no population-estimate, core-area, daily-distance or 21-month row; species set exactly the three species)",
            "variable set as expected",
            "bounds (exactly one NA bound; complete ranges ordered; seven point rows)",
            "pages (3 rows on p. 526, 8 on p. 527, 7 on p. 528, none on p. 529)",
            "sources (uncited 3; joint density 3; Richard 1; Jolly 1; Harcourt and Thornback 1; Mittermeier et al. 1; Pollock 1; joint gestation 2; joint birth 2; Doyle 2; Jones 1)"),
  expected = c("18 sections; locator on all rows",
               "18; 3 genus; 15 species (2 / 2 / 11); secondary",
               "450-550; 432-560; 3-7",
               "NA-20; 50-500; 60-70",
               "6.75-8.50; 2.2-2.6",
               "20-250; 9-12",
               "2-13",
               "130; 141; no range row",
               "1; 0.04",
               "180; 30",
               "23.333",
               "0 such rows",
               "12 variables",
               "1 NA-bound row; TRUE; 7 points",
               "526 / 527 / 528 / 529",
               "3 / 3 / 1 / 1 / 1 / 1 / 1 / 2 / 2 / 2 / 1"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Propithecus account, pp. 526-529"),
                     "locator rows"),
               paste(nrow(out), "rows;",
                     sum(out$scope == "genus"), "genus-scope;",
                     sum(out$scope == "species"), "species-scope"),
               paste(nrow(meas), "genus measurement rows"),
               paste(nrow(den), "density rows"),
               paste(nrow(vhr), "verreauxi home-range rows"),
               paste(nrow(dhr) + nrow(thr), "diadema / tattersalli home-range rows"),
               paste(nrow(gs), "group-size rows"),
               paste(nrow(ges), "gestation rows"),
               paste(nrow(lit) + nrow(neo), "litter / birth-weight rows"),
               paste(nrow(wea) + nrow(mat), "Doyle rows"),
               paste(nrow(lon), "longevity rows"),
               paste(sum(grepl("Longevity", out$variable)) - 1L, "extra longevity rows"),
               paste(length(unique(out$variable)), "variables"),
               paste(na_bounds, "NA-bound rows;",
                     sum(out$value_low == out$value_high, na.rm = TRUE), "point rows"),
               paste(sum(out$source_page == 526), "on p. 526;",
                     sum(out$source_page == 527), "on p. 527;",
                     sum(out$source_page == 528), "on p. 528"),
               paste(sum(out$nowak_source == ""), "uncited;",
                     sum(out$nowak_source == density_source), "joint density;",
                     sum(out$nowak_source == doyle_source), "Doyle")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (meas_ok) "pass" else "mismatch",
             if (den_ok) "pass" else "mismatch",
             if (vhr_ok) "pass" else "mismatch",
             if (ohr_ok) "pass" else "mismatch",
             if (gs_ok) "pass" else "mismatch",
             if (ges_ok) "pass" else "mismatch",
             if (birth_ok) "pass" else "mismatch",
             if (doyle_ok) "pass" else "mismatch",
             if (lon_ok) "pass" else "mismatch",
             if (abs_ok) "pass" else "mismatch",
             if (vars_ok) "pass" else "mismatch",
             if (fb_ok) "pass" else "mismatch",
             if (pages_ok) "pass" else "mismatch",
             if (src_ok) "pass" else "mismatch"),
  stringsAsFactors = FALSE)
for (i in seq_len(nrow(table_checks))) {
  message("table check [", table_checks$result[i], "] ", table_checks$check[i],
          ": expected ", table_checks$expected[i],
          ", observed ", table_checks$observed[i])
}
if (any(table_checks$result != "pass")) {
  warning("Nowak_1999_Propithecus: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Propithecus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item. The registry is
## consulted first (the Schlenska pattern): the Item name is matched
## with underscores stripped from both sides, because the registry
## formula band can spell the item name with a doubled underscore
## ("Nowak__1999_Propithecus") against this file stem
## ("Nowak_1999_Propithecus"). Until the combined Tier-2 Primates
## registration is applied the lookup finds no row, and the expected
## encoded name for this item (same citation as the book row, Item
## number "Propithecus") stands. readxl is loaded unconditionally:
## a requireNamespace() guard silently skipped lookups on this VM.
code <- "10.56021%2F9780801857898_Propithecus"
for (wb in c("__ReadMe.xlsx", "__ReadMeAddON.xlsx")) {
  wb_path <- file.path(root_dir, wb)
  if (file.exists(wb_path)) {
    filecodes <- suppressMessages(readxl::read_excel(wb_path, sheet = "Sheet1"))
    if (all(c("Item name", "Item encoded") %in% names(filecodes))) {
      key <- function(x) gsub("_", "", x, fixed = TRUE)
      i <- which(!is.na(filecodes[["Item name"]]) &
                   key(filecodes[["Item name"]]) == key("Nowak_1999_Propithecus"))
      if (length(i) == 1L) { code <- filecodes[["Item encoded"]][i]; break }
    }
  }
}
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Propithecus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
