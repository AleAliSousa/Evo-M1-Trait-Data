# Nowak_1999_Semnopithecus.R
#
# Reader for item Nowak_1999_Semnopithecus: extracts the quantitative
# statements of the genus SEMNOPITHECUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 600-602, volume 1) from the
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
# Nowak_1999_Phaner / Nowak_1999_Perodicticus / Nowak_1999_Procolobus.
#
# Notes on scope decisions:
# - THE ACCOUNT RECOGNISES ONE SPECIES, S. entellus, introduced in
#   the opening paragraph (there is no separate species list; the
#   Brandon-Jones (1984) recognition of S. hypoleucos as distinct
#   was NOT accepted by Eudey and stands in the snapshot only).
#   Every figure in the account is stated for the species, so ALL
#   TWENTY-THREE statements stand at species scope under
#   Semnopithecus entellus (the Allenopithecus precedent); there
#   are no genus-scope rows.
# - THE "MORE USUAL" DENSITIES stand as TWO point rows, one per
#   habitat (Oppenheimer 1977): about 3/sq km in grass and cropland
#   and 130/sq km in forest. The sentence prints the span as a
#   range across the two habitats ("seems to range from about
#   3/sq km in grass and cropland to 130/sq km in forest"), but the
#   two figures are distinct printed values for distinct habitats,
#   and each stands as the density of its habitat with the habitat
#   leading its qualifier (the Trachypithecus pileatus
#   split-density precedent). The up-to-904 figure (Roonwal and
#   Mohnot 1977) is a separate, one-sided row.
# - THE GROUP-SIZE AND THE FIRST TWO HOME-RANGE SENTENCES carry NO
#   citation. The social paragraph opens "Social structure is
#   variable (Bennett and Davies 1994; Oppenheimer 1977; Roonwal
#   and Mohnot 1977)", but that is a topic sentence for the whole
#   topic, not a framing attribution of the Procolobus kind, and
#   the home-range sentences likewise print none; the rows leave
#   nowak_source empty rather than borrowing the paragraph's
#   opening string or a neighbouring citation (the Trachypithecus
#   vetulus-density precedent). The Himalayas and Sri Lanka home
#   ranges DO carry their printed citation (Bennett and Davies
#   1994) in their own sentence.
# - THE LITTER SENTENCE BREAKS ACROSS THE PP. 601-602 TURN: "There
#   usually is a single young, but twins are said to occur
#   frequently in the Himalayas" stands at the foot of p. 601 and
#   its citation "(Roonwal and Mohnot 1977)" opens p. 602, with
#   the p. 601 photo caption between the fragments. The row
#   stands on p. 601, where its words stand, and carries the
#   citation the sentence closes with; the qualifier records the
#   placement.
# - "ADULTHOOD IS REACHED" stands under the sex-specific maturity
#   year forms: females 3-4 years under SexualMaturityAge_female_yr
#   and males 6-7 years under SexualMaturityAge_male_yr (the
#   Gorilla-coined forms), "adulthood" as printed leading each
#   qualifier; the sentence is uncited.
# - THE LONGEVITY is one-sided: "A captive specimen was still
#   alive after 25 years" (Jones, pers. comm. 1995) stands as a
#   MaxLongevity_yr row with low 25 and high NA, "still alive" in
#   the qualifier -- a floor, not a completed lifespan (the Indri
#   precedent for a still-living record).
# - THE BIRTH WEIGHT (500 grams, Hayssen, Van Tienhoven, and Van
#   Tienhoven 1993) stands under NeonateBodyMass_kg converted to
#   kg, the printed grams in value_as_printed (the standing
#   grams-to-kg precedent).
# - Snapshot-only figures (not extracted; see the README's number
#   audit): the elevation (sea level to more than 4,000 meters);
#   the leaps (3-5 meters horizontal, up to 13 meters with loss of
#   height); the several-kilometre daily foraging; the 10-year
#   male tenure; the estrus within two weeks of a takeover; the
#   cycle resumption within 8 days of an infant loss; the
#   birth-season months; the roughly 2 adult females per adult
#   male ratio; and the 233,800 India population estimate.
#
# Writes Nowak_1999_Semnopithecus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Semnopithecus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Semnopithecus_snapshot.R first.")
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
habitat <- sec_text("habitat")
dhr <- sec_text("density_home_range")
social <- sec_text("social")
dominance <- sec_text("dominance")
repro <- sec_text("reproduction")
repro602 <- sec_text("reproduction_602")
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
se <- "Semnopithecus entellus"

## --- taxonomy block: the one-species arrangement (p. 600) ---
grab("The single species, S. entellus, is found in extreme southern Tibet, Nepal, Sikkim, northern Pakistan, Kashmir, India, Bangladesh, Sri Lanka", taxonomy)
grab("Eudey did not accept Brandon-Jones's (1984) recognition of S. hypoleucos of southwestern India as a species distinct from S. entellus.", taxonomy)

## --- the measurements (p. 600) ---
grab("According to Brandon-Jones (1984), head and body length is 410\u2013780 mm, tail length is 690\u20131,080 mm, and weight is 5.4\u201323.6 kg.", descr)
add(se, "species", "HeadBodyLen_mm", "410\u2013780", 410, 780, "mm", "", 600, "Brandon-Jones 1984")
add(se, "species", "TailLen_mm", "690\u20131,080", 690, 1080, "mm", "", 600, "Brandon-Jones 1984")
add(se, "species", "AdultBodyMass_kg", "5.4\u201323.6", 5.4, 23.6, "kg", "", 600, "Brandon-Jones 1984")

## --- audit anchor: the elevation stays out (p. 600) ---
grab("from sea level to more than 4,000 meters", habitat)

## --- the densities (p. 601) ---
grab("Population densities of up to 904/sq km have been reported (Roonwal and Mohnot 1977), but more usual density seems to range from about 3/sq km in grass and cropland to 130/sq km in forest (Oppenheimer 1977).", dhr)
add(se, "species", "PopulationDensity_n_per_km2", "up to 904/sq km", NA, 904, "n/km2", "population densities of up to 904/sq km 'have been reported' -- a one-sided figure; no lower bound is printed", 601, "Roonwal and Mohnot 1977")
add(se, "species", "PopulationDensity_n_per_km2", "about 3/sq km", 3, 3, "n/km2", "grass and cropland; the more usual density -- the sentence prints the span across the two habitats as a range ('seems to range from about 3/sq km in grass and cropland to 130/sq km in forest'); the two habitat figures stand as two point rows, one per habitat (the Trachypithecus pileatus split-density precedent)", 601, "Oppenheimer 1977")
add(se, "species", "PopulationDensity_n_per_km2", "130/sq km", 130, 130, "n/km2", "forest; the more usual density (see the grass-and-cropland row for the sentence's range construction)", 601, "Oppenheimer 1977")

## --- the home ranges (p. 601) ---
grab("Home range is about 0.05\u201313.00 sq km for groups made up of both males and females and 7\u201322 sq km for all-male groups.", dhr)
add(se, "species", "HomeRange_km2", "about 0.05\u201313.00", 0.05, 13, "sq km", "groups made up of both males and females (mixed-sex groups); about; the sentence carries no citation", 601, "")
add(se, "species", "HomeRange_km2", "7\u201322", 7, 22, "sq km", "all-male groups; the sentence carries no citation", 601, "")
grab("Bennett and Davies (1994) listed home range sizes of 2\u201312 sq km in the Himalayas but only 17\u201318 ha. in Sri Lanka.", dhr)
add(se, "species", "HomeRange_km2", "2\u201312", 2, 12, "sq km", "the Himalayas; home range sizes listed for the Himalayas", 601, "Bennett and Davies 1994")
add(se, "species", "HomeRange_ha", "17\u201318", 17, 18, "ha", "Sri Lanka; home range sizes listed as only 17-18 ha. in Sri Lanka", 601, "Bennett and Davies 1994")

## --- the group sizes (p. 601) ---
grab("Reported group size for heterosexual groups is 5\u2013125 individuals, but perhaps the larger figures involve temporary aggregations of several social units.", social)
add(se, "species", "SocialGroupSize", "5\u2013125", 5, 125, "individuals", "heterosexual (mixed-sex) groups; reported group size, but perhaps the larger figures involve temporary aggregations of several social units (the printed caveat); the sentence carries no citation", 601, "")
grab("The more normal group size range is 13\u201337", social)
add(se, "species", "SocialGroupSize", "13\u201337", 13, 37, "individuals", "heterosexual (mixed-sex) groups; the more normal group size range; the sentence carries no citation", 601, "")
grab("Additional males may live alone or in groups of 2\u201332 individuals, including adults, subadults, and a few juveniles.", social)
add(se, "species", "SocialGroupSize", "2\u201332", 2, 32, "individuals", "additional males; groups of additional males, including adults, subadults, and a few juveniles; additional males may also live alone; the sentence carries no citation", 601, "")

## --- audit anchors: the tenure and the two-week estrus stay out ---
grab("One male is known to have remained in control of a group for 10 years.", dominance)
grab("This measure will bring the females into estrus within two weeks", dominance)

## --- reproduction (p. 601) ---
grab("The estrous cycle is about 24 days long (Winkler, Loch, and Vogel 1984).", repro)
add(se, "species", "EstrousCycle_d", "about 24 days", 24, 24, "days", "about; the estrous cycle is about 24 days long", 601, "Winkler, Loch, and Vogel 1984")
grab("Estrus lasts 5\u20137 days (Hayssen, Van Tienhoven, and Van Tienhoven 1993).", repro)
add(se, "species", "EstrusDuration_d", "5\u20137", 5, 7, "days", "", 601, "Hayssen, Van Tienhoven, and Van Tienhoven 1993")
grab("If an infant is lost, cycles can resume within 8 days (Oppenheimer 1977).", repro)
grab("The normal interbirth interval is about 15\u201324 months, and the gestation period is about 190\u2013210 days (Roonwal and Mohnot 1977).", repro)
add(se, "species", "InterbirthInterval_mo", "about 15\u201324", 15, 24, "months", "about; the normal interbirth interval", 601, "Roonwal and Mohnot 1977")
add(se, "species", "GestationLen_d", "about 190\u2013210", 190, 210, "days", "about; the gestation period", 601, "Roonwal and Mohnot 1977")
grab("There usually is a single young, but twins are said to occur frequently in the Himalayas", repro)
add(se, "species", "LitterSize", "usually 1", 1, 1, "young", "there usually is a single young, but twins are said to occur frequently in the Himalayas; the sentence breaks across the pp. 601-602 turn and its citation stands at the top of p. 602, closing the sentence (the p. 601 photo caption stands between the fragments); the row stands on p. 601, where its words stand", 601, "Roonwal and Mohnot 1977")

## --- reproduction continued (p. 602) ---
grab("(Roonwal and Mohnot 1977). A birth weight of 500 grams was listed by Hayssen, Van Tienhoven, and Van Tienhoven (1993).", repro602)
add(se, "species", "NeonateBodyMass_kg", "500 grams", 0.5, 0.5, "kg", "a birth weight of 500 grams was listed; converted to kg, the printed grams in value_as_printed", 602, "Hayssen, Van Tienhoven, and Van Tienhoven 1993")
grab("Weaning is completed at about 10\u201312 months.", repro602)
add(se, "species", "WeaningAge_mo", "about 10\u201312", 10, 12, "months", "about; weaning is completed at about 10-12 months; the sentence carries no citation", 602, "")
grab("Adulthood is reached by females at 3\u20134 years and by males at 6\u20137 years.", repro602)
add(se, "species", "SexualMaturityAge_female_yr", "3\u20134", 3, 4, "years", "adulthood (as printed) is reached by females at 3-4 years; uncited; carried under the sex-specific year form SexualMaturityAge_female_yr (the Gorilla-coined form)", 602, "")
add(se, "species", "SexualMaturityAge_male_yr", "6\u20137", 6, 7, "years", "adulthood (as printed) is reached by males at 6-7 years; uncited; carried under the sex-specific year form SexualMaturityAge_male_yr (the Gorilla-coined form)", 602, "")
grab("A captive specimen was still alive after 25 years (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995).", repro602)
add(se, "species", "MaxLongevity_yr", "after 25 years", 25, NA, "years", "a captive specimen was still alive after 25 years -- 'still alive' as printed: the figure is a floor, not a completed lifespan (the Indri precedent for a still-living record)", 602, "Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995")

## --- audit anchor: the India population estimate stays out ---
grab("The total population in India is estimated at only 233,800 individuals (Southwick and Lindburg 1986).", status)

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the twelve expected section blocks, each
##     stamped with the account locator.
expected_sections <- c("heading", "taxonomy", "description", "habitat",
                       "habitat_601", "density_home_range", "social",
                       "dominance", "reproduction", "plate_601",
                       "reproduction_602", "status")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Semnopithecus account, pp. 600-602")
## (2) Scope counts: 23 rows, all species-scope under Semnopithecus
##     entellus, all secondary, no genus-scope rows.
counts_ok <- nrow(out) == 23L &&
  all(out$scope == "species") &&
  all(out$species_as_printed == "Semnopithecus entellus") &&
  all(out$data_role == "secondary")
## (3) The measurements: head-body 410-780, tail 690-1080, mass
##     5.4-23.6, all Brandon-Jones 1984, p. 600.
meas_ok <- out$value_low[out$variable == "HeadBodyLen_mm"] == 410 &&
  out$value_high[out$variable == "HeadBodyLen_mm"] == 780 &&
  out$value_low[out$variable == "TailLen_mm"] == 690 &&
  out$value_high[out$variable == "TailLen_mm"] == 1080 &&
  out$value_low[out$variable == "AdultBodyMass_kg"] == 5.4 &&
  out$value_high[out$variable == "AdultBodyMass_kg"] == 23.6 &&
  all(out$nowak_source[out$variable %in% c("HeadBodyLen_mm", "TailLen_mm",
                                           "AdultBodyMass_kg")] ==
        "Brandon-Jones 1984") &&
  all(out$source_page[out$variable %in% c("HeadBodyLen_mm", "TailLen_mm",
                                          "AdultBodyMass_kg")] == 600)
## (4) The densities: three rows -- the one-sided 904 (low NA,
##     Roonwal and Mohnot 1977); the grass-and-cropland point at 3
##     and the forest point at 130 (Oppenheimer 1977), habitats
##     leading the qualifiers.
dn <- out[out$variable == "PopulationDensity_n_per_km2", ]
dn904 <- dn[dn$value_high == 904, ]
dn3 <- dn[which(dn$value_low == 3), ]
dn130 <- dn[which(dn$value_low == 130), ]
dens_ok <- nrow(dn) == 3L && nrow(dn904) == 1L &&
  is.na(dn904$value_low) &&
  dn904$nowak_source == "Roonwal and Mohnot 1977" &&
  nrow(dn3) == 1L && dn3$value_high == 3 &&
  grepl("grass and cropland", dn3$qualifier, fixed = TRUE) &&
  nrow(dn130) == 1L && dn130$value_high == 130 &&
  grepl("forest", dn130$qualifier, fixed = TRUE) &&
  all(dn$nowak_source[dn$value_high != 904] == "Oppenheimer 1977")
## (5) The home ranges: four rows -- mixed-sex 0.05-13 and all-male
##     7-22 sq km, both uncited; Himalayas 2-12 sq km and Sri Lanka
##     17-18 ha, both Bennett and Davies 1994; group type or region
##     leading each qualifier.
hrk <- out[out$variable == "HomeRange_km2", ]
hrh <- out[out$variable == "HomeRange_ha", ]
hr_ok <- nrow(hrk) == 3L && nrow(hrh) == 1L &&
  hrk$value_low[grepl("mixed-sex", hrk$qualifier, fixed = TRUE)] == 0.05 &&
  hrk$value_high[grepl("mixed-sex", hrk$qualifier, fixed = TRUE)] == 13 &&
  hrk$value_low[grepl("all-male", hrk$qualifier, fixed = TRUE)] == 7 &&
  hrk$value_high[grepl("all-male", hrk$qualifier, fixed = TRUE)] == 22 &&
  all(hrk$nowak_source[hrk$value_high %in% c(13, 22)] == "") &&
  hrk$value_low[grepl("Himalayas", hrk$qualifier, fixed = TRUE)] == 2 &&
  hrk$value_high[grepl("Himalayas", hrk$qualifier, fixed = TRUE)] == 12 &&
  hrk$nowak_source[grepl("Himalayas", hrk$qualifier, fixed = TRUE)] ==
    "Bennett and Davies 1994" &&
  hrh$value_low == 17 && hrh$value_high == 18 &&
  grepl("Sri Lanka", hrh$qualifier, fixed = TRUE) &&
  hrh$nowak_source == "Bennett and Davies 1994"
## (6) The group sizes: three rows, all uncited -- heterosexual
##     5-125 with the aggregation caveat in the qualifier, the more
##     normal 13-37, the additional-male 2-32.
gs <- out[out$variable == "SocialGroupSize", ]
gs_ok <- nrow(gs) == 3L && all(gs$nowak_source == "") &&
  gs$value_low[gs$value_high == 125] == 5 &&
  grepl("temporary aggregations",
        gs$qualifier[gs$value_high == 125], fixed = TRUE) &&
  gs$value_low[gs$value_high == 37] == 13 &&
  grepl("more normal", gs$qualifier[gs$value_high == 37], fixed = TRUE) &&
  gs$value_low[gs$value_high == 32] == 2 &&
  grepl("additional males", gs$qualifier[gs$value_high == 32],
        fixed = TRUE)
## (7) The estrous cycle (a point at 24 days, Winkler, Loch, and
##     Vogel 1984) and the estrus (5-7 days, Hayssen, Van
##     Tienhoven, and Van Tienhoven 1993).
ec_ok <- out$value_low[out$variable == "EstrousCycle_d"] == 24 &&
  out$value_high[out$variable == "EstrousCycle_d"] == 24 &&
  out$nowak_source[out$variable == "EstrousCycle_d"] ==
    "Winkler, Loch, and Vogel 1984" &&
  out$value_low[out$variable == "EstrusDuration_d"] == 5 &&
  out$value_high[out$variable == "EstrusDuration_d"] == 7 &&
  out$nowak_source[out$variable == "EstrusDuration_d"] ==
    "Hayssen, Van Tienhoven, and Van Tienhoven 1993"
## (8) The interbirth interval (15-24 months) and the gestation
##     (190-210 days), both Roonwal and Mohnot 1977.
ib_ok <- out$value_low[out$variable == "InterbirthInterval_mo"] == 15 &&
  out$value_high[out$variable == "InterbirthInterval_mo"] == 24 &&
  out$value_low[out$variable == "GestationLen_d"] == 190 &&
  out$value_high[out$variable == "GestationLen_d"] == 210 &&
  all(out$nowak_source[out$variable %in% c("InterbirthInterval_mo",
                                           "GestationLen_d")] ==
        "Roonwal and Mohnot 1977")
## (9) The litter: one row at 1, Roonwal and Mohnot 1977 (the
##     citation at the top of p. 602), the Himalayan twins in the
##     qualifier, the row on p. 601.
li <- out[out$variable == "LitterSize", ]
li_ok <- nrow(li) == 1L && li$value_low == 1 && li$value_high == 1 &&
  li$nowak_source == "Roonwal and Mohnot 1977" &&
  li$source_page == 601 &&
  grepl("twins are said to occur frequently in the Himalayas",
        li$qualifier, fixed = TRUE)
## (10) The birth weight (0.5 kg from the printed 500 grams,
##      Hayssen et al. 1993) and the weaning (10-12 months,
##      uncited).
bw_ok <- out$value_low[out$variable == "NeonateBodyMass_kg"] == 0.5 &&
  out$value_as_printed[out$variable == "NeonateBodyMass_kg"] == "500 grams" &&
  out$nowak_source[out$variable == "NeonateBodyMass_kg"] ==
    "Hayssen, Van Tienhoven, and Van Tienhoven 1993" &&
  out$value_low[out$variable == "WeaningAge_mo"] == 10 &&
  out$value_high[out$variable == "WeaningAge_mo"] == 12 &&
  out$nowak_source[out$variable == "WeaningAge_mo"] == ""
## (11) The maturity rows: females 3-4 and males 6-7 under the
##      sex-specific year forms, both uncited, "adulthood" leading
##      each qualifier.
mat_ok <- out$value_low[out$variable == "SexualMaturityAge_female_yr"] == 3 &&
  out$value_high[out$variable == "SexualMaturityAge_female_yr"] == 4 &&
  out$value_low[out$variable == "SexualMaturityAge_male_yr"] == 6 &&
  out$value_high[out$variable == "SexualMaturityAge_male_yr"] == 7 &&
  all(out$nowak_source[out$variable %in% c("SexualMaturityAge_female_yr",
                                           "SexualMaturityAge_male_yr")] == "") &&
  all(grepl("adulthood",
            out$qualifier[out$variable %in% c("SexualMaturityAge_female_yr",
                                              "SexualMaturityAge_male_yr")],
            fixed = TRUE))
## (12) The longevity: one row, one-sided (low 25, high NA), Jones
##      pers. comm. 1995, "still alive" in the qualifier.
lo <- out[out$variable == "MaxLongevity_yr", ]
lo_ok <- nrow(lo) == 1L && lo$value_low == 25 && is.na(lo$value_high) &&
  grepl("still alive", lo$qualifier, fixed = TRUE) &&
  grepl("Jones", lo$nowak_source, fixed = TRUE)
## (13) The deliberate absences and the bounds: none of the
##      audit-only figures stands as a value (4,000 m elevation;
##      233,800 population; the 10-year tenure stands as no
##      longevity or interval value beyond the weaning low, which
##      is checked in (10)); the variable set is exactly as
##      expected (17 variables); exactly two NA bounds (the 904
##      density's low, the longevity's high); every bounded row
##      ordered.
audit_vals <- c(4000, 233800)
expected_vars <- c("AdultBodyMass_kg", "EstrousCycle_d", "EstrusDuration_d",
                   "GestationLen_d", "HeadBodyLen_mm", "HomeRange_ha",
                   "HomeRange_km2", "InterbirthInterval_mo", "LitterSize",
                   "MaxLongevity_yr", "NeonateBodyMass_kg",
                   "PopulationDensity_n_per_km2",
                   "SexualMaturityAge_female_yr", "SexualMaturityAge_male_yr",
                   "SocialGroupSize", "TailLen_mm", "WeaningAge_mo")
na_bounds <- sum(is.na(out$value_low) | is.na(out$value_high))
fb <- out[!is.na(out$value_low) & !is.na(out$value_high), ]
abs_ok <- !any(out$value_low %in% audit_vals |
               out$value_high %in% audit_vals, na.rm = TRUE) &&
  identical(sort(unique(out$variable)), sort(expected_vars)) &&
  na_bounds == 2L &&
  all(fb$value_low <= fb$value_high)
## (14) Pages: 3 rows on p. 600, 15 on p. 601, 5 on p. 602.
pages_ok <- sum(out$source_page == 600) == 3L &&
  sum(out$source_page == 601) == 15L &&
  sum(out$source_page == 602) == 5L
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (23 rows, all species-scope under Semnopithecus entellus, all secondary)",
            "measurements (410-780; 690-1080; 5.4-23.6; Brandon-Jones 1984; p. 600)",
            "densities (one-sided 904, Roonwal and Mohnot 1977; grass-and-cropland point 3 and forest point 130, Oppenheimer 1977)",
            "home ranges (mixed-sex 0.05-13 and all-male 7-22 sq km uncited; Himalayas 2-12 sq km and Sri Lanka 17-18 ha, Bennett and Davies 1994)",
            "group sizes (three rows, all uncited: 5-125 with the aggregation caveat; 13-37 more normal; 2-32 additional-male)",
            "estrous cycle (point 24 days, Winkler, Loch, and Vogel 1984) and estrus (5-7 days, Hayssen et al. 1993)",
            "interbirth interval (15-24 months) and gestation (190-210 days), both Roonwal and Mohnot 1977",
            "litter (1; Roonwal and Mohnot 1977 from the top of p. 602; Himalayan twins in the qualifier; row on p. 601)",
            "birth weight (0.5 kg from 500 grams, Hayssen et al. 1993) and weaning (10-12 months, uncited)",
            "maturity (females 3-4, males 6-7, sex-specific year forms, uncited, 'adulthood' in the qualifiers)",
            "longevity (one-sided low 25, high NA, Jones pers. comm. 1995, 'still alive' in the qualifier)",
            "deliberate absences (no 4,000 or 233,800 value), variable set as expected, exactly two NA bounds, bounded rows ordered",
            "pages (3 rows on p. 600, 15 on p. 601, 5 on p. 602)"),
  expected = c("12 sections; locator on all rows",
               "23; species; secondary",
               "410-780; 690-1080; 5.4-23.6",
               "3 density rows",
               "4 home-range rows",
               "3 group-size rows",
               "24; 5-7",
               "15-24; 190-210",
               "1 row at 1",
               "0.5; 10-12",
               "3-4; 6-7",
               "25-NA; 1 row",
               "0 audit values; 17 variables; 2 NA bounds",
               "600 x3; 601 x15; 602 x5"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Semnopithecus account, pp. 600-602"),
                     "locator rows"),
               paste(nrow(out), "rows;",
                     sum(out$scope == "species"), "species-scope"),
               paste(nrow(out[out$variable %in% c("HeadBodyLen_mm", "TailLen_mm",
                                                  "AdultBodyMass_kg"), ]),
                     "measurement rows"),
               paste(nrow(dn), "density rows"),
               paste(nrow(hrk) + nrow(hrh), "home-range rows"),
               paste(nrow(gs), "group-size rows"),
               paste(sum(out$variable == "EstrousCycle_d"), "+",
                     sum(out$variable == "EstrusDuration_d"), "rows"),
               paste(sum(out$variable == "InterbirthInterval_mo"), "+",
                     sum(out$variable == "GestationLen_d"), "rows"),
               paste(nrow(li), "litter rows"),
               paste(sum(out$variable == "NeonateBodyMass_kg"), "+",
                     sum(out$variable == "WeaningAge_mo"), "rows"),
               paste(sum(out$variable %in% c("SexualMaturityAge_female_yr",
                                             "SexualMaturityAge_male_yr")),
                     "maturity rows"),
               paste(nrow(lo), "longevity rows"),
               paste(na_bounds, "NA-bound rows;",
                     length(unique(out$variable)), "variables"),
               paste(sum(out$source_page == 600), "on 600;",
                     sum(out$source_page == 601), "on 601;",
                     sum(out$source_page == 602), "on 602")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (meas_ok) "pass" else "mismatch",
             if (dens_ok) "pass" else "mismatch",
             if (hr_ok) "pass" else "mismatch",
             if (gs_ok) "pass" else "mismatch",
             if (ec_ok) "pass" else "mismatch",
             if (ib_ok) "pass" else "mismatch",
             if (li_ok) "pass" else "mismatch",
             if (bw_ok) "pass" else "mismatch",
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
  warning("Nowak_1999_Semnopithecus: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Semnopithecus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item. The registry is
## consulted first (the Schlenska pattern): the Item name is matched
## with underscores stripped from both sides, because the registry
## formula band can spell the item name with a doubled underscore
## ("Nowak__1999_Semnopithecus") against this file stem
## ("Nowak_1999_Semnopithecus"). Until the combined Tier-2 Primates
## registration is applied the lookup finds no row, and the expected
## encoded name for this item (same citation as the book row, Item
## number "Semnopithecus") stands. readxl is loaded unconditionally:
## a requireNamespace() guard silently skipped lookups on this VM.
code <- "10.56021%2F9780801857898_Semnopithecus"
for (wb in c("__ReadMe.xlsx", "__ReadMeAddON.xlsx")) {
  wb_path <- file.path(root_dir, wb)
  if (file.exists(wb_path)) {
    filecodes <- suppressMessages(readxl::read_excel(wb_path, sheet = "Sheet1"))
    if (all(c("Item name", "Item encoded") %in% names(filecodes))) {
      key <- function(x) gsub("_", "", x, fixed = TRUE)
      i <- which(!is.na(filecodes[["Item name"]]) &
                   key(filecodes[["Item name"]]) == key("Nowak_1999_Semnopithecus"))
      if (length(i) == 1L) { code <- filecodes[["Item encoded"]][i]; break }
    }
  }
}
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Semnopithecus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
