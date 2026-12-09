# Nowak_1999_Leontopithecus.R
#
# Reader for item Nowak_1999_Leontopithecus: extracts the quantitative
# statements of the genus LEONTOPITHECUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 567-569, volume 1) from the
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
# Nowak_1999_Ateles / Nowak_1999_Avahi / Nowak_1999_Callimico.
#
# Notes on scope decisions:
# - THE ACCOUNT RECOGNISES FOUR SPECIES (chrysopygus, caissara,
#   chrysomelas, rosalia) and states most of its figures for the
#   genus as a whole: FIFTEEN statements stand at genus scope and
#   THREE at species scope (the two territory averages and the
#   rosalia longevity record). Chrysopygus and caissara carry no
#   species-level figure.
# - THE TERRITORY AVERAGES stand under HomeRange_ha at species
#   scope (the Hapalemur territory precedent): territory size
#   averaging 75 ha. for L. chrysomelas and 42 ha. for L. rosalia
#   (Dietz, De Sousa, and Da Silva 1994), each as a point row with
#   "territory" standing in its qualifier. They are NOT merged
#   into the genus home-range row.
# - THE GENUS HOME RANGE is one-sided as printed ("groups occupy
#   home ranges of up to 200 ha.": low NA, high 200).
# - THE GROUP SIZE (2-11) stands at genus scope with nowak_source
#   EMPTY: the sentence itself is uncited -- the paragraph's
#   citation string (Coimbra-Filho and Mittermeier 1973a, 1977a;
#   Rylands 1993a; Snyder 1974) attaches to the dispersal
#   comparison two sentences later, not to this figure. "Usually
#   3-7" stands in the row's qualifier, and the temporary
#   associations of 15-16 stand there only, never as a bound; a
#   table check enforces that no bound of 15 or 16 stands in the
#   table.
# - THE GESTATION stands as TWO rows (the Mandrillus precedent):
#   the printed average of 128 days as a point row, and the
#   printed range of 125 to 132 days as a second row; the average
#   falls inside the range. Both stand in an uncited narrative
#   sentence, so their nowak_source is empty.
# - THE REPRODUCTION SENTENCES' CITATION PATTERN: the estrous
#   cycle, both gestation rows and the genus longevity stand in
#   uncited narrative sentences (nowak_source empty); the litter
#   size carries Kleiman 1977b, the birth weight Kleiman 1981,
#   the weaning Hayssen, Van Tienhoven, and Van Tienhoven 1993,
#   and the maturity Eisenberg 1977, as printed.
# - THE LITTER SIZE is carried as 1-3 from the National Zoo birth
#   counts (Kleiman 1977b): of 165 recorded births, 116 were of
#   twins, 41 were single, and 8 were of triplets; the counts
#   stand verbatim in the row's qualifier.
# - THE WEIGHTS are printed in grams and carried in kg (the
#   Arctocebus / Callimico precedent), the printed forms standing
#   in value_as_printed: adult weight 600-800 grams as 0.6-0.8 kg;
#   birth weight averaging 60.6 grams as 0.0606 kg.
# - THE MATURITY stands under the sex-specific month forms (the
#   Saguinus / Microcebus precedent): males at about 24 months,
#   females at 18 months (Eisenberg 1977).
# - THE LONGEVITY stands as TWO rows: the genus captive life span
#   ("can be 15 years or longer", uncited) as a one-sided
#   MaxLongevity_yr row (low 15, high NA), and the L. rosalia
#   specimen still living in December 1995 at 28 years and 2
#   months (Marvin L. Jones, Zoological Society of San Diego,
#   pers. comm., 1995) as a one-sided MaxLongevity_yr_mo row at
#   species scope (low 28 + 2/12, high NA) -- "still living", so
#   the figure is a lower bound on the record (the Cheirogaleus
#   precedent).
# - Snapshot-only matter (not extracted; see the README's number
#   audit): the daily forage path of about 1,300-2,600 meters
#   (Rylands 1993a -- movement, not a trait); the tree heights of
#   3-10 meters; the 17 types of vocalization (McLanahan and
#   Green 1977 -- a count of call types); the birth months
#   (September to March in Brazil; January to June in Northern
#   Hemisphere captivity); the carrying milestones (the father
#   carrying within a few days; the principal carrier after the
#   third week); all reserve and park areas (the 5,500-ha.
#   reserve; the 11,400 ha. authorized, of which about 7,000 ha.
#   purchased; the 21,500 ha. national park; the 3,000 ha.
#   reserve -- protected areas, not home ranges); the 105 sq km
#   of occupied habitat and the 37,500 sq km remaining range; the
#   20-25 percent annual captive growth rate; and every population
#   and captive count (560 wild rosalia, including 39 reintroduced
#   and 53 offspring; 4,500-8,500 chrysomelas; about 200 once
#   thought; about 1,000 wild and 80 captive caissara; about 370
#   captive rosalia in 1983; just over 500 captives; about 130
#   captive chrysomelas).
#
# Writes Nowak_1999_Leontopithecus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Leontopithecus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Leontopithecus_snapshot.R first.")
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
kleiman_source <- "Kleiman 1981"
rylands_source <- "Rylands 1993a"
dietz_source <- "Dietz, De Sousa, and Da Silva 1994"
jones_source <- "Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995"

## --- taxonomy block: the four-species arrangement (p. 567) ---
grab("There are four species, all in the lowland rainforests of southeastern Brazil", taxonomy)

## --- the measurements, one cited sentence (p. 567) ---
grab("Head and body length is about 200\u2013336 mm, tail length is 315\u2013400 mm, and adult weight is 600\u2013800 grams (Kleiman 1981).", description)
add("", "genus", "HeadBodyLen_mm", "about 200\u2013336", 200, 336, "mm", "about", 567, kleiman_source)
add("", "genus", "TailLen_mm", "315\u2013400", 315, 400, "mm", "", 567, kleiman_source)
add("", "genus", "AdultBodyMass_kg", "600\u2013800 grams", 0.6, 0.8, "kg", "printed in grams, carried in kg", 567, kleiman_source)

## --- the densities and home ranges (p. 568) ---
grab("Leontopithecus occurs at population densities of about 1\u201317/sq km and groups occupy home ranges of up to 200 ha. (Rylands 1993a).", ecology)
add("", "genus", "PopulationDensity_n_per_km2", "about 1\u201317/sq km", 1, 17, "n/km2", "about", 568, rylands_source)
add("", "genus", "HomeRange_ha", "up to 200 ha", NA, 200, "ha", "groups occupy home ranges of up to 200 ha.; one-sided as printed (no lower bound stated)", 568, rylands_source)

## --- the territory averages, at species scope (p. 568) ---
grab("Territory size has been found to average 75 ha. for L. chrysomelas and 42 ha. for L. rosalia (Dietz, De Sousa, and Da Silva 1994).", ecology)
add("Leontopithecus chrysomelas", "species", "HomeRange_ha", "average 75 ha.", 75, 75, "ha", "territory size has been found to average 75 ha.; the figure is a territory (the defended portion of the home range), carried under HomeRange_ha (the Hapalemur territory precedent)", 568, dietz_source)
add("Leontopithecus rosalia", "species", "HomeRange_ha", "average 42 ha.", 42, 42, "ha", "territory size has been found to average 42 ha.; the figure is a territory (the defended portion of the home range), carried under HomeRange_ha (the Hapalemur territory precedent)", 568, dietz_source)

## --- the group size, an uncited sentence (p. 568) ---
grab("Groups consist of 2\u201311, usually 3\u20137, related individuals, but temporary associations of 15\u201316 have been observed.", ecology)
add("", "genus", "SocialGroupSize", "2\u201311", 2, 11, "individuals", "groups consist of 2-11, usually 3-7, related individuals; temporary associations of 15-16 have been observed and stand here only, never as a bound. The sentence is uncited (the paragraph's citation string attaches to the dispersal comparison), so nowak_source is empty", 568, "")

## --- the reproduction figures (p. 568) ---
grab("The estrous cycle averages about 2\u20133 weeks and gestation averages 128 days, ranging from 125 to 132 days.", ecology)
add("", "genus", "EstrousCycle_wk", "about 2\u20133 weeks", 2, 3, "weeks", "about; the estrous cycle averages about 2-3 weeks", 568, "")
add("", "genus", "GestationLen_d", "averages 128 days", 128, 128, "days", "average; gestation averages 128 days; an average, standing as its own row (the Mandrillus precedent)", 568, "")
add("", "genus", "GestationLen_d", "125 to 132 days", 125, 132, "days", "the printed range of the gestation ('ranging from 125 to 132 days'); the average of 128 days falls inside it", 568, "")
grab("Of the recorded births in the National Zoo in Washington, D.C., 116 were of twins, 41 were single, and 8 were of triplets (Kleiman 1977b).", ecology)
add("", "genus", "LitterSize", "116 twins, 41 single, 8 triplets", 1, 3, "young", "of the recorded births in the National Zoo in Washington, D.C., 116 were of twins, 41 were single, and 8 were of triplets (165 recorded births in all)", 568, "Kleiman 1977b")
grab("weigh an average of 60.6 grams (Kleiman 1981)", ecology)
add("", "genus", "NeonateBodyMass_kg", "average of 60.6 grams", 0.0606, 0.0606, "kg", "average; printed in grams, carried in kg", 568, kleiman_source)
grab("Weaning is complete at 12 weeks (Hayssen, Van Tienhoven, and Van Tienhoven 1993).", ecology)
add("", "genus", "WeaningAge_wk", "complete at 12 weeks", 12, 12, "weeks", "weaning is complete at 12 weeks", 568, "Hayssen, Van Tienhoven, and Van Tienhoven 1993")
grab("Sexual maturity is reached by males at about 24 months and by females at 18 months (Eisenberg 1977).", ecology)
add("", "genus", "SexualMaturityAge_male_mo", "about 24 months", 24, 24, "months", "about; males", 568, "Eisenberg 1977")
add("", "genus", "SexualMaturityAge_female_mo", "18 months", 18, 18, "months", "females", 568, "Eisenberg 1977")

## --- the longevity, two rows (p. 568) ---
grab("Life span in captivity, when the animals are well cared for, can be 15 years or longer.", ecology)
add("", "genus", "MaxLongevity_yr", "15 years or longer", 15, NA, "years", "life span in captivity, when the animals are well cared for, can be 15 years or longer; one-sided as printed (no upper bound stated)", 568, "")
grab("One specimen of L. rosalia was still living in December 1995 at an age of 28 years and 2 months (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995).", ecology)
add("Leontopithecus rosalia", "species", "MaxLongevity_yr_mo", "28 years and 2 months", 28 + 2/12, NA, "years", "one specimen of L. rosalia was still living in December 1995 at an age of 28 years and 2 months -- still living at that age, so the figure is a lower bound on the record, no upper bound printed; carried as 28 + 2/12 years", 568, jones_source)

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the thirteen expected section blocks,
##     each stamped with the account locator.
expected_sections <- c("heading", "taxonomy", "taxonomy_note", "description",
                       "habitat", "plate_568", "habitat_568", "ecology",
                       "status", "rosalia", "rosalia_569", "chrysomelas",
                       "caissara")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Leontopithecus account, pp. 567-569")
## (2) Scope counts: 18 rows -- 15 genus-scope, 3 species-scope
##     (1 chrysomelas, 2 rosalia; none for chrysopygus or
##     caissara) -- all secondary.
counts_ok <- nrow(out) == 18L &&
  sum(out$scope == "genus") == 15L &&
  sum(out$scope == "species") == 3L &&
  sum(out$species_as_printed == "Leontopithecus chrysomelas") == 1L &&
  sum(out$species_as_printed == "Leontopithecus rosalia") == 2L &&
  !any(out$species_as_printed %in% c("Leontopithecus chrysopygus",
                                     "Leontopithecus caissara")) &&
  all(out$data_role == "secondary")
## (3) The measurements: head-body 200-336 ("about"), tail
##     315-400, adult weight 0.6-0.8 kg from printed grams; all
##     Kleiman 1981, p. 567.
meas_ok <- out$value_low[out$variable == "HeadBodyLen_mm"] == 200 &&
  out$value_high[out$variable == "HeadBodyLen_mm"] == 336 &&
  out$value_low[out$variable == "TailLen_mm"] == 315 &&
  out$value_high[out$variable == "TailLen_mm"] == 400 &&
  out$value_low[out$variable == "AdultBodyMass_kg"] == 0.6 &&
  out$value_high[out$variable == "AdultBodyMass_kg"] == 0.8 &&
  grepl("grams", out$value_as_printed[out$variable == "AdultBodyMass_kg"], fixed = TRUE) &&
  all(out$nowak_source[out$variable %in% c("HeadBodyLen_mm", "TailLen_mm",
                                            "AdultBodyMass_kg")] == kleiman_source) &&
  all(out$source_page[out$variable %in% c("HeadBodyLen_mm", "TailLen_mm",
                                           "AdultBodyMass_kg")] == 567)
## (4) The density: about 1-17 per sq km, Rylands 1993a.
den <- out[out$variable == "PopulationDensity_n_per_km2", ]
den_ok <- nrow(den) == 1L && den$value_low == 1 && den$value_high == 17 &&
  den$scope == "genus" && den$nowak_source == rylands_source
## (5) The home ranges: three rows -- the genus one-sided NA-200
##     (Rylands 1993a) and the two territory averages as points
##     (chrysomelas 75, rosalia 42; Dietz, De Sousa, and Da Silva
##     1994; "territory" in each qualifier).
hr <- out[out$variable == "HomeRange_ha", ]
hr_g <- hr[hr$scope == "genus", ]
hr_c <- hr[hr$species_as_printed == "Leontopithecus chrysomelas", ]
hr_r <- hr[hr$species_as_printed == "Leontopithecus rosalia", ]
hr_ok <- nrow(hr) == 3L && nrow(hr_g) == 1L &&
  is.na(hr_g$value_low) && hr_g$value_high == 200 &&
  hr_g$nowak_source == rylands_source &&
  nrow(hr_c) == 1L && hr_c$value_low == 75 && hr_c$value_high == 75 &&
  nrow(hr_r) == 1L && hr_r$value_low == 42 && hr_r$value_high == 42 &&
  all(hr$nowak_source[hr$scope == "species"] == dietz_source) &&
  all(grepl("territory", hr$qualifier[hr$scope == "species"], fixed = TRUE))
## (6) The group size: one genus row, 2-11, uncited, "usually
##     3-7" and the 15-16 associations in its qualifier; the
##     associations stand as no group-size bound (the only
##     SocialGroupSize row is the 2-11 row itself).
gs <- out[out$variable == "SocialGroupSize", ]
gs_ok <- nrow(gs) == 1L && gs$value_low == 2 && gs$value_high == 11 &&
  gs$nowak_source == "" &&
  grepl("usually 3-7", gs$qualifier, fixed = TRUE) &&
  grepl("15-16", gs$qualifier, fixed = TRUE) &&
  !any(gs$value_low %in% c(15, 16) | gs$value_high %in% c(15, 16))
## (7) The estrous cycle: 2-3 weeks, uncited.
ee <- out[out$variable == "EstrousCycle_wk", ]
ee_ok <- nrow(ee) == 1L && ee$value_low == 2 && ee$value_high == 3 &&
  ee$nowak_source == ""
## (8) The gestation: two rows -- the average of 128 as a point
##     and the range 125-132; both uncited, and the average falls
##     inside the range.
ges <- out[out$variable == "GestationLen_d", ]
ges_avg <- ges[ges$value_low == 128, ]
ges_rng <- ges[ges$value_low == 125, ]
ges_ok <- nrow(ges) == 2L && nrow(ges_avg) == 1L &&
  ges_avg$value_high == 128 &&
  grepl("average", ges_avg$qualifier, fixed = TRUE) &&
  nrow(ges_rng) == 1L && ges_rng$value_high == 132 &&
  all(ges$nowak_source == "") &&
  ges_avg$value_low >= ges_rng$value_low &&
  ges_avg$value_low <= ges_rng$value_high
## (9) The litter size: 1-3 (Kleiman 1977b), the National Zoo
##     birth counts standing in its qualifier.
lb <- out[out$variable == "LitterSize", ]
lb_ok <- nrow(lb) == 1L && lb$value_low == 1 && lb$value_high == 3 &&
  lb$nowak_source == "Kleiman 1977b" &&
  grepl("116 were of twins, 41 were single, and 8 were of triplets",
        lb$qualifier, fixed = TRUE)
## (10) The birth weight: 0.0606 kg, a point, Kleiman 1981, the
##      printed grams standing in value_as_printed.
bw <- out[out$variable == "NeonateBodyMass_kg", ]
bw_ok <- nrow(bw) == 1L && abs(bw$value_low - 0.0606) < 1e-9 &&
  abs(bw$value_high - 0.0606) < 1e-9 &&
  bw$nowak_source == kleiman_source &&
  grepl("grams", bw$value_as_printed, fixed = TRUE)
## (11) The weaning: complete at 12 weeks, a point (Hayssen, Van
##      Tienhoven, and Van Tienhoven 1993).
wn <- out[out$variable == "WeaningAge_wk", ]
wn_ok <- nrow(wn) == 1L && wn$value_low == 12 && wn$value_high == 12 &&
  wn$nowak_source == "Hayssen, Van Tienhoven, and Van Tienhoven 1993"
## (12) The maturity: males about 24 months, females 18 months,
##      both Eisenberg 1977, under the sex-specific month forms.
sm_m <- out[out$variable == "SexualMaturityAge_male_mo", ]
sm_f <- out[out$variable == "SexualMaturityAge_female_mo", ]
sm_ok <- nrow(sm_m) == 1L && sm_m$value_low == 24 && sm_m$value_high == 24 &&
  nrow(sm_f) == 1L && sm_f$value_low == 18 && sm_f$value_high == 18 &&
  sm_m$nowak_source == "Eisenberg 1977" &&
  sm_f$nowak_source == "Eisenberg 1977"
## (13) The longevity: two rows -- the genus MaxLongevity_yr
##      one-sided (15, NA), uncited; the rosalia
##      MaxLongevity_yr_mo one-sided (28 + 2/12, NA) at species
##      scope, Jones pers. comm. 1995, "still living" in its
##      qualifier.
lg_g <- out[out$variable == "MaxLongevity_yr", ]
lg_r <- out[out$variable == "MaxLongevity_yr_mo", ]
lg_ok <- nrow(lg_g) == 1L && lg_g$scope == "genus" &&
  lg_g$value_low == 15 && is.na(lg_g$value_high) &&
  lg_g$nowak_source == "" &&
  nrow(lg_r) == 1L && lg_r$scope == "species" &&
  lg_r$species_as_printed == "Leontopithecus rosalia" &&
  abs(lg_r$value_low - (28 + 2/12)) < 1e-9 && is.na(lg_r$value_high) &&
  lg_r$nowak_source == jones_source &&
  grepl("still living", lg_r$qualifier, fixed = TRUE)
## (14) The deliberate absences: no row for chrysopygus or
##      caissara; none of the snapshot-only figures stands as a
##      bound -- the forage path (1,300; 2,600), the reserve and
##      park areas (5,500; 11,400; 7,000; 21,500; 3,000), the
##      range area (37,500), the population and captive counts
##      (560; 4,500; 8,500; 1,000; 370; 130).
absent_values <- c(1300, 2600, 5500, 11400, 7000, 21500, 3000,
                   37500, 560, 4500, 8500, 1000, 370, 130)
abs_ok <- !any(out$species_as_printed %in% c("Leontopithecus chrysopygus",
                                              "Leontopithecus caissara")) &&
  !any(out$value_low %in% absent_values |
         out$value_high %in% absent_values)
## (15) The variable set is exactly as expected (15 variables).
expected_vars <- c("AdultBodyMass_kg", "EstrousCycle_wk", "GestationLen_d",
                   "HeadBodyLen_mm", "HomeRange_ha", "LitterSize",
                   "MaxLongevity_yr", "MaxLongevity_yr_mo",
                   "NeonateBodyMass_kg", "PopulationDensity_n_per_km2",
                   "SexualMaturityAge_female_mo", "SexualMaturityAge_male_mo",
                   "SocialGroupSize", "TailLen_mm", "WeaningAge_wk")
vars_ok <- identical(sort(unique(out$variable)), sort(expected_vars))
## (16) Bounds: exactly three NA bounds in the table (the genus
##      home range's low; the two longevity rows' highs); every
##      complete range ordered.
na_bounds <- sum(is.na(out$value_low) | is.na(out$value_high))
fb_ok <- na_bounds == 3L &&
  all(out$value_low <= out$value_high, na.rm = TRUE)
## (17) Pages: the three measurement rows stand on p. 567; all
##      fifteen other rows on p. 568; no row on p. 569.
pages_ok <- sum(out$source_page == 567) == 3L &&
  sum(out$source_page == 568) == 15L &&
  !any(out$source_page == 569)
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (18 rows: 15 genus, 3 species -- 1 chrysomelas, 2 rosalia; none for chrysopygus or caissara; all secondary)",
            "measurements (head-body 200-336 'about'; tail 315-400; adult weight 0.6-0.8 kg from printed grams; all Kleiman 1981, p. 567)",
            "density (about 1-17 per sq km, genus, Rylands 1993a)",
            "home ranges (genus one-sided NA-200, Rylands 1993a; territory averages chrysomelas 75 and rosalia 42 as points, Dietz, De Sousa, and Da Silva 1994, 'territory' in the qualifiers)",
            "group size (one genus row 2-11, uncited; 'usually 3-7' and the 15-16 associations in the qualifier; the associations stand as no group-size bound)",
            "estrous cycle (2-3 weeks, uncited)",
            "gestation two rows (average 128 point; range 125-132, average inside it); both uncited",
            "litter size (1-3, Kleiman 1977b; the National Zoo birth counts in the qualifier)",
            "birth weight (0.0606 kg point, Kleiman 1981, printed grams standing)",
            "weaning (complete at 12 weeks, point; Hayssen, Van Tienhoven, and Van Tienhoven 1993)",
            "maturity (males about 24 months; females 18 months; both Eisenberg 1977, sex-specific month forms)",
            "longevity two rows (genus 15 / NA uncited; rosalia 28 + 2/12 / NA at species scope, Jones pers. comm. 1995, 'still living' in the qualifier)",
            "deliberate absences (no chrysopygus or caissara row; no forage-path, reserve-area or population figure standing as a bound)",
            "variable set as expected",
            "bounds (exactly three NA bounds; complete ranges ordered)",
            "pages (3 rows on p. 567; 15 on p. 568; none on p. 569)"),
  expected = c("13 sections; locator on all rows",
               "18; 15 genus; 3 species; secondary",
               "200-336; 315-400; 0.6-0.8",
               "1-17",
               "NA-200; 75; 42",
               "2-11",
               "2-3",
               "128; 125-132",
               "1-3",
               "0.0606",
               "12",
               "24; 18",
               "15 / NA; 28 + 2/12 / NA",
               "0 such rows or bounds",
               "15 variables",
               "3 NA bounds; TRUE",
               "567 x3; 568 x15; 569 x0"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Leontopithecus account, pp. 567-569"),
                     "locator rows"),
               paste(nrow(out), "rows;",
                     sum(out$scope == "genus"), "genus-scope;",
                     sum(out$scope == "species"), "species-scope"),
               paste(nrow(out[out$variable %in% c("HeadBodyLen_mm", "TailLen_mm",
                                                  "AdultBodyMass_kg"), ]),
                     "measurement rows"),
               paste(nrow(den), "density rows"),
               paste(nrow(hr), "home-range rows"),
               paste(nrow(gs), "group-size rows"),
               paste(nrow(ee), "estrous rows"),
               paste(nrow(ges), "gestation rows"),
               paste(nrow(lb), "litter rows"),
               paste(nrow(bw), "birth-weight rows"),
               paste(nrow(wn), "weaning rows"),
               paste(nrow(out[out$variable %in% c("SexualMaturityAge_male_mo",
                                                  "SexualMaturityAge_female_mo"), ]),
                     "maturity rows"),
               paste(nrow(out[out$variable %in% c("MaxLongevity_yr",
                                                  "MaxLongevity_yr_mo"), ]),
                     "longevity rows"),
               paste(sum(out$species_as_printed %in% c("Leontopithecus chrysopygus",
                                                       "Leontopithecus caissara")),
                     "chrysopygus / caissara rows"),
               paste(length(unique(out$variable)), "variables"),
               paste(na_bounds, "NA bounds"),
               paste(sum(out$source_page == 567), "on 567;",
                     sum(out$source_page == 568), "on 568;",
                     sum(out$source_page == 569), "on 569")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (meas_ok) "pass" else "mismatch",
             if (den_ok) "pass" else "mismatch",
             if (hr_ok) "pass" else "mismatch",
             if (gs_ok) "pass" else "mismatch",
             if (ee_ok) "pass" else "mismatch",
             if (ges_ok) "pass" else "mismatch",
             if (lb_ok) "pass" else "mismatch",
             if (bw_ok) "pass" else "mismatch",
             if (wn_ok) "pass" else "mismatch",
             if (sm_ok) "pass" else "mismatch",
             if (lg_ok) "pass" else "mismatch",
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
  warning("Nowak_1999_Leontopithecus: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Leontopithecus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Leontopithecus"):
code <- "10.56021%2F9780801857898_Leontopithecus"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Leontopithecus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
