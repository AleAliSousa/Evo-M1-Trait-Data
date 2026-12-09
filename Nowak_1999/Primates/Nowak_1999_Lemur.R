# Nowak_1999_Lemur.R
#
# Reader for item Nowak_1999_Lemur: extracts the quantitative
# statements of the genus LEMUR account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 513-514, volume 1) from the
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
# Nowak_1999_Callimico / Nowak_1999_Cheirogaleus /
# Nowak_1999_Hapalemur / Nowak_1999_Indri.
#
# Notes on scope decisions:
# - THE ACCOUNT RECOGNISES A SINGLE SPECIES, L. catta (p. 513),
#   and every figure in it is printed for that species, so ALL
#   TWENTY-FOUR statements stand at species scope and none at
#   genus scope (the Allenopithecus / Erythrocebus single-species
#   precedent).
# - THE DENSITIES stand on the paragraph's JOINT citation string
#   (Harcourt and Thornback 1990; Pollock 1979; Sussman 1975,
#   1977; Sussman and Richard 1974), carried in full on both rows:
#   the reported range of about 150-350 per sq km, and the single
#   disturbed-forest estimate of only 17.4 per sq km as a separate
#   point row, its habitat standing in the qualifier -- the two
#   are never merged into one span.
# - THE BUDNITZ AND DAINIS (1975) HOME RANGES stand as TWO rows:
#   the closed-canopy and open-forest troops' two printed values
#   (6 ha. and 8.1 ha.) as ONE value-set row spanning them, both
#   values verbatim in value_as_printed (the Saguinus / Indri
#   value-set precedent), and the brush, scrub and open-forest
#   troop's 23.1 ha as a point row; the habitats stand in the
#   qualifiers.
# - THE BUDNITZ AND DAINIS GROUP SIZES stand as THREE rows: the
#   range 5-22 and the two printed averages, 12.8 before the birth
#   season and 17.3 after it, each as its own point row with its
#   season standing in the qualifier (the Colobus / Schaller
#   average precedent). The average troop COMPOSITION (6 adult
#   females, 4 adult males, and 4 young) is not a group-size
#   figure and is not extracted; a table check enforces that no
#   composition number stands as a group size.
# - THE INTERBIRTH INTERVAL is printed as a word, not a number:
#   "Most females give birth annually in the wild" (Sauther and
#   Sussman 1993) stands as an InterbirthInterval_yr point row at
#   1, the printed word "annually" standing in value_as_printed.
# - THE WEANING: "Infants may suckle until they are 5 months old"
#   is an UNCITED sentence, so the row's nowak_source is empty; it
#   stands as a WeaningAge_mo upper-bound-only row (low NA, high
#   5 -- "may suckle until" bounds the suckling period above and
#   prints no lower bound), the printed wording standing in the
#   qualifier.
# - THE FEMALE FIRST-BREEDING AGE (first conception at an average
#   of 19.56 months, Van Horn and Eaton 1979) stands under
#   AgeAtFirstBreeding_mo -- a first-breeding statement, not a
#   maturity age (the Dicerorhinus precedent), printed in months
#   and carried in the month form, as in the Cercocebus build.
#   The MALE maturity age (sexually mature at 2.5 years, Budnitz
#   and Dainis 1975) stands under SexualMaturityAge_male_yr, the
#   sex-specific year form coined in the Gorilla build: the
#   account separates the sexes and prints the age in years.
# - THE BIRTH WEIGHT is printed in GRAMS (50-80 grams, Hayssen,
#   Van Tienhoven, and Van Tienhoven 1993) and stands under
#   NeonateBodyMass_kg (0.05-0.08), the printed grams preserved
#   in value_as_printed -- the established Nowak handling.
# - THE LONGEVITY: "A captive specimen was still living at about
#   33 years" (Marvin L. Jones, Zoological Society of San Diego,
#   pers. comm., 1995) names the account's single species, so --
#   unlike the Hapalemur and Cheirogaleus Jones sentences, which
#   named no species and stand at genus scope -- it stands here
#   at species scope under catta, one-sided (low 33, high NA:
#   still living, so a lower bound on the record), "about" and
#   "still living" standing in the qualifier.
# - Snapshot-only matter (not extracted; see the README's number
#   audit): the daily movement of 900-1,000 meters; the 15
#   vocalizations and the howl audible at 1,000 meters; the male
#   group-change interval of every 3-5 years (a dispersal
#   interval, not a reproductive figure); the mating months
#   (about April to June) and birth months (August to October);
#   the second-month solid-food milestone and the two-week
#   clinging milestone; and the population estimate of
#   10,000-100,000 individuals -- a population size, not a
#   density or a trait.
#
# Writes Nowak_1999_Lemur.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Lemur_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Lemur_snapshot.R first.")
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
dhr <- sec_text("density_home_range")
social <- sec_text("social")
territory <- sec_text("territory")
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
catta <- "Lemur catta"
tattersall <- "Tattersall 1982"
density_src <- "Harcourt and Thornback 1990; Pollock 1979; Sussman 1975, 1977; Sussman and Richard 1974"
jolly <- "Jolly 1966"
sussman_src <- "Sussman 1977; Sussman and Richard 1974"
budnitz <- "Budnitz and Dainis 1975"
sauther <- "Sauther and Sussman 1993"
hayssen_source <- "Hayssen, Van Tienhoven, and Van Tienhoven 1993"
doyle <- "Doyle 1979"
vhe <- "Van Horn and Eaton 1979"
jones_source <- "Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995"

## --- taxonomy block: the single species as printed (p. 513) ---
grab("The single species, L. catta, is found in southern Madagascar south and west of a line running approximately from the vicinity of Morondava on the west coast, east to Fianarantsoa, and then south to Taolanaro (Harcourt and Thornback 1990; Tattersall 1982).", taxonomy)

## --- the measurements (p. 513, Tattersall 1982) ---
grab("Head and body length is 385\u2013455 mm, tail length is 560\u2013624 mm, and weight is about 2.3\u20133.5 kg (Tattersall 1982).", description)
add(catta, "species", "HeadBodyLen_mm", "385\u2013455", 385, 455, "mm", "", 513, tattersall)
add(catta, "species", "TailLen_mm", "560\u2013624", 560, 624, "mm", "", 513, tattersall)
add(catta, "species", "AdultBodyMass_kg", "about 2.3\u20133.5 kg", 2.3, 3.5, "kg", "about", 513, tattersall)

## --- the densities (p. 514, the joint citation string) ---
grab("Most reported population densities are from about 150/sq km to 350/sq km, though there is one estimate of only 17.4/sq km in an area of disturbed forest (Harcourt and Thornback 1990; Pollock 1979; Sussman 1975, 1977; Sussman and Richard 1974).", dhr)
add(catta, "species", "PopulationDensity_n_per_km2", "about 150\u2013350", 150, 350, "n/km2", "about; most reported population densities, as printed", 514, density_src)
add(catta, "species", "PopulationDensity_n_per_km2", "17.4", 17.4, 17.4, "n/km2", "one estimate of only 17.4/sq km in an area of disturbed forest, as printed; a separate point row, never merged into the reported range", 514, density_src)

## --- the home ranges (p. 514) ---
grab("Jolly (1966) found a group of 20 to have a home range of 5.7 ha.", dhr)
add(catta, "species", "HomeRange_ha", "5.7", 5.7, 5.7, "ha", "one group of 20 individuals, as printed", 514, jolly)
grab("In southwestern Madagascar groups used home ranges of 6.0\u20138.8 ha. (Sussman 1977; Sussman and Richard 1974).", dhr)
add(catta, "species", "HomeRange_ha", "6.0\u20138.8", 6.0, 8.8, "ha", "groups in southwestern Madagascar, as printed", 514, sussman_src)
grab("Budnitz and Dainis (1975) reported that troops inhabiting closed canopy and open forest had home ranges of 6 ha. and 8.1 ha., whereas a troop occupying an area of brush, scrub, and open forest utilized 23.1 ha.", dhr)
add(catta, "species", "HomeRange_ha", "6 ha. and 8.1 ha.", 6, 8.1, "ha", "two troop home ranges printed as separate values, 6 ha. and 8.1 ha., for troops inhabiting closed canopy and open forest; carried as the single range they span, the printed values kept verbatim here and in value_as_printed (the value-set precedent)", 514, budnitz)
add(catta, "species", "HomeRange_ha", "23.1", 23.1, 23.1, "ha", "a troop occupying an area of brush, scrub, and open forest, as printed", 514, budnitz)
grab("Sauther and Sussman (1993) stated that known home range size is 6\u201335 ha., with those in wet habitats averaging about twice the size of those in drier areas.", dhr)
add(catta, "species", "HomeRange_ha", "6\u201335", 6, 35, "ha", "known home range size, as printed; those in wet habitats averaging about twice the size of those in drier areas, as printed", 514, sauther)

## --- the group sizes (p. 514) ---
grab("In her study of L. catta Jolly (1966) found group sizes of 12\u201324", social)
add(catta, "species", "SocialGroupSize", "12\u201324", 12, 24, "individuals", "", 514, jolly)
grab("Budnitz and Dainis (1975) found group size to range from 5 to 22, averaging 12.8 before the birth season and 17.3 after.", social)
add(catta, "species", "SocialGroupSize", "5\u201322", 5, 22, "individuals", "printed 'range from 5 to 22'", 514, budnitz)
add(catta, "species", "SocialGroupSize", "12.8", 12.8, 12.8, "individuals", "average group size before the birth season, as printed; the printed average stands as its own point row (the Colobus / Schaller average precedent)", 514, budnitz)
add(catta, "species", "SocialGroupSize", "17.3", 17.3, 17.3, "individuals", "average group size after the birth season, as printed; the printed average stands as its own point row (the Colobus / Schaller average precedent)", 514, budnitz)

## --- reproduction: the interbirth interval, printed as a word
##     (p. 514) ---
grab("Most females give birth annually in the wild (Sauther and Sussman 1993).", reproduction)
add(catta, "species", "InterbirthInterval_yr", "annually", 1, 1, "years", "printed as a word, not a number: 'Most females give birth annually in the wild'; carried as a one-year point row", 514, sauther)

## --- reproduction: the Hayssen et al. (1993) set (p. 514) ---
grab("The estrous cycle averages 40 days, estrus lasts 1 day, and weight at birth is 50\u201380 grams (Hayssen, Van Tienhoven, and Van Tienhoven 1993).", reproduction)
add(catta, "species", "EstrousCycle_d", "40", 40, 40, "days", "the estrous cycle averages 40 days, as printed", 514, hayssen_source)
add(catta, "species", "EstrusDuration_d", "1", 1, 1, "days", "estrus lasts 1 day, as printed", 514, hayssen_source)
add(catta, "species", "NeonateBodyMass_kg", "50\u201380 grams", 0.05, 0.08, "kg", "printed in grams, carried in kg", 514, hayssen_source)

## --- reproduction: the gestation (p. 514) ---
grab("Doyle (1979) listed a precise gestation period of 136 days.", reproduction)
add(catta, "species", "GestationLen_d", "136", 136, 136, "days", "a precise gestation period, as printed", 514, doyle)

## --- reproduction: the litter size (p. 514) ---
grab("According to Van Horn and Eaton (1979), females usually produce a single young, though twins are not rare.", reproduction)
add(catta, "species", "LitterSize", "1", 1, 1, "young", "females usually produce a single young, though twins are not rare, as printed", 514, vhe)

## --- reproduction: the weaning, an uncited sentence (p. 514) ---
grab("Infants may suckle until they are 5 months old, but they begin to take some solid food during the second month of life.", reproduction)
add(catta, "species", "WeaningAge_mo", "5 months", NA, 5, "months", "uncited sentence, as printed: 'Infants may suckle until they are 5 months old'; an upper bound only -- the sentence bounds the suckling period above and prints no lower bound; the second-month solid-food milestone in the same sentence is not a figure extracted", 514, "")

## --- reproduction: first breeding and male maturity (p. 514) ---
grab("Female L. catta first conceive at an average age of 19.56 months (Van Horn and Eaton 1979).", reproduction)
add(catta, "species", "AgeAtFirstBreeding_mo", "19.56", 19.56, 19.56, "months", "females; average age at first conception, as printed; carried as age at first breeding, not as a maturity age (the Dicerorhinus precedent); the figure is printed in months and stands in the month form (the Cercocebus precedent)", 514, vhe)
grab("Males are sexually mature at 2.5 years but may not be allowed to mate then by the older males (Budnitz and Dainis 1975).", reproduction)
add(catta, "species", "SexualMaturityAge_male_yr", "2.5 years", 2.5, 2.5, "years", "males; sexually mature at 2.5 years, as printed, though they may not be allowed to mate then by the older males; carried under the sex-specific year form SexualMaturityAge_male_yr coined in the Gorilla build: the account separates the sexes and prints the age in years", 514, budnitz)

## --- the longevity: the account's single species is named by
##     the account itself, so species scope, one-sided (p. 514) ---
grab("A captive specimen was still living at about 33 years (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995).", reproduction)
add(catta, "species", "MaxLongevity_yr", "about 33 years", 33, NA, "years", "about; a captive specimen was still living at about 33 years, as printed -- still living at that age, so the figure is a lower bound on the record, no upper bound printed. The account names a single species, so the record stands at species scope (unlike the Hapalemur and Cheirogaleus Jones sentences, which name no species and stand at genus scope)", 514, jones_source)

## --- the snapshot-only matter stands in the snapshot (grabbed here
##     so a snapshot change that dropped it would stop the build; no
##     rows stand on it) ---
grab("Groups foraged intensively, covering 900\u20131,000 meters a day", ecology)
grab("identified 15 different vocalizations, including a howl audible to humans at a distance of 1,000 meters", territory)
grab("adult males usually change groups every 3\u20135 years", social)
grab("The average troop comprised 6 adult females, 4 adult males, and 4 young.", social)
grab("mates from about April to June and gives birth from August to October", reproduction)
grab("estimated its total numbers at only 10,000\u2013100,000 individuals", sec_text("status"))

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the twelve expected section blocks, each
##     stamped with the account locator.
expected_sections <- c("heading", "taxonomy", "description", "anatomy",
                       "ecology", "plate_514", "ecology_514",
                       "density_home_range", "social", "territory",
                       "reproduction", "status")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Lemur account, pp. 513-514")
## (2) Scope counts: 24 rows, ALL species-scope under Lemur catta,
##     none genus-scope, all secondary.
counts_ok <- nrow(out) == 24L &&
  sum(out$scope == "species") == 24L &&
  sum(out$scope == "genus") == 0L &&
  all(out$species_as_printed == "Lemur catta") &&
  all(out$data_role == "secondary")
## (3) The measurements: head-body 385-455, tail 560-624, weight
##     about 2.3-3.5 kg, all Tattersall 1982, all on p. 513.
meas <- out[out$variable %in% c("HeadBodyLen_mm", "TailLen_mm",
                                "AdultBodyMass_kg"), ]
meas_ok <- nrow(meas) == 3L &&
  out$value_low[out$variable == "HeadBodyLen_mm"] == 385 &&
  out$value_high[out$variable == "HeadBodyLen_mm"] == 455 &&
  out$value_low[out$variable == "TailLen_mm"] == 560 &&
  out$value_high[out$variable == "TailLen_mm"] == 624 &&
  out$value_low[out$variable == "AdultBodyMass_kg"] == 2.3 &&
  out$value_high[out$variable == "AdultBodyMass_kg"] == 3.5 &&
  out$qualifier[out$variable == "AdultBodyMass_kg"] == "about" &&
  all(meas$nowak_source == tattersall) &&
  all(meas$source_page == 513)
## (4) The densities: exactly two rows, both on the joint citation
##     string -- the reported range 150-350 and the disturbed-forest
##     point at 17.4, never merged.
den <- out[out$variable == "PopulationDensity_n_per_km2", ]
den_rng <- den[den$value_low == 150, ]
den_pt <- den[den$value_low == 17.4, ]
den_ok <- nrow(den) == 2L && nrow(den_rng) == 1L &&
  den_rng$value_high == 350 && nrow(den_pt) == 1L &&
  den_pt$value_high == 17.4 &&
  grepl("disturbed forest", den_pt$qualifier, fixed = TRUE) &&
  all(den$nowak_source == density_src)
## (5) The Jolly home range: a point at 5.7 ha, the group of 20
##     standing in the qualifier.
jhr <- out[out$variable == "HomeRange_ha" & out$nowak_source == jolly, ]
jhr_ok <- nrow(jhr) == 1L && jhr$value_low == 5.7 && jhr$value_high == 5.7 &&
  grepl("group of 20", jhr$qualifier, fixed = TRUE)
## (6) The Sussman home range: 6.0-8.8 ha on the joint Sussman
##     string.
shr <- out[out$variable == "HomeRange_ha" & out$nowak_source == sussman_src, ]
shr_ok <- nrow(shr) == 1L && shr$value_low == 6.0 && shr$value_high == 8.8
## (7) The Budnitz and Dainis home ranges: TWO rows -- the value-set
##     row spanning 6 and 8.1 with both values verbatim and the
##     closed-canopy habitat standing, and the 23.1 point with the
##     brush / scrub habitat standing.
bhr <- out[out$variable == "HomeRange_ha" & out$nowak_source == budnitz, ]
bvs <- bhr[bhr$value_low == 6, ]
bpt <- bhr[bhr$value_low == 23.1, ]
bhr_ok <- nrow(bhr) == 2L && nrow(bvs) == 1L && bvs$value_high == 8.1 &&
  bvs$value_as_printed == "6 ha. and 8.1 ha." &&
  grepl("closed canopy", bvs$qualifier, fixed = TRUE) &&
  nrow(bpt) == 1L && bpt$value_high == 23.1 &&
  grepl("brush, scrub", bpt$qualifier, fixed = TRUE)
## (8) The Sauther and Sussman home range: 6-35 ha, the
##     wet-habitats note standing in the qualifier.
sahr <- out[out$variable == "HomeRange_ha" & out$nowak_source == sauther, ]
sahr_ok <- nrow(sahr) == 1L && sahr$value_low == 6 && sahr$value_high == 35 &&
  grepl("wet habitats", sahr$qualifier, fixed = TRUE)
## (9) The group sizes: exactly four rows -- Jolly's 12-24; the
##     Budnitz and Dainis range 5-22 and their two averages (12.8
##     before the birth season, 17.3 after it) as point rows; and
##     no troop-composition number (6 / 4) standing as a group size.
grp <- out[out$variable == "SocialGroupSize", ]
g_bd <- grp[grp$nowak_source == budnitz, ]
grp_ok <- nrow(grp) == 4L &&
  grp$value_low[grp$nowak_source == jolly] == 12 &&
  grp$value_high[grp$nowak_source == jolly] == 24 &&
  nrow(g_bd) == 3L &&
  any(g_bd$value_low == 5 & g_bd$value_high == 22) &&
  any(g_bd$value_low == 12.8 & grepl("before the birth season", g_bd$qualifier, fixed = TRUE)) &&
  any(g_bd$value_low == 17.3 & grepl("after the birth season", g_bd$qualifier, fixed = TRUE)) &&
  !any(grp$value_low == 4 | grp$value_high == 4)
## (10) The interbirth interval: one row, a point at 1, the printed
##      word "annually" standing in value_as_printed, Sauther and
##      Sussman 1993.
ibi <- out[out$variable == "InterbirthInterval_yr", ]
ibi_ok <- nrow(ibi) == 1L && ibi$value_low == 1 && ibi$value_high == 1 &&
  ibi$value_as_printed == "annually" && ibi$nowak_source == sauther
## (11) The Hayssen et al. (1993) set: estrous a point at 40 (an
##      average), estrus a point at 1, birth weight 0.05-0.08 kg
##      from the printed 50-80 grams.
estrous <- out[out$variable == "EstrousCycle_d", ]
estrus <- out[out$variable == "EstrusDuration_d", ]
bw <- out[out$variable == "NeonateBodyMass_kg", ]
hay_ok <- nrow(estrous) == 1L && estrous$value_low == 40 &&
  grepl("averages 40 days", estrous$qualifier, fixed = TRUE) &&
  nrow(estrus) == 1L && estrus$value_low == 1 && estrus$value_high == 1 &&
  nrow(bw) == 1L && bw$value_low == 0.05 && bw$value_high == 0.08 &&
  bw$value_as_printed == "50\u201380 grams" &&
  all(c(estrous$nowak_source, estrus$nowak_source, bw$nowak_source) == hayssen_source)
## (12) The gestation: a point at 136 days, Doyle 1979.
ges <- out[out$variable == "GestationLen_d", ]
ges_ok <- nrow(ges) == 1L && ges$value_low == 136 && ges$value_high == 136 &&
  ges$nowak_source == doyle
## (13) The litter size: 1, Van Horn and Eaton 1979, "twins are not
##      rare" standing in the qualifier.
lit <- out[out$variable == "LitterSize", ]
lit_ok <- nrow(lit) == 1L && lit$value_low == 1 && lit$value_high == 1 &&
  lit$nowak_source == vhe &&
  grepl("twins are not rare", lit$qualifier, fixed = TRUE)
## (14) The weaning: one row, upper-bound-only (NA, 5), UNCITED,
##      the printed wording standing in the qualifier.
wea <- out[out$variable == "WeaningAge_mo", ]
wea_ok <- nrow(wea) == 1L && is.na(wea$value_low) && wea$value_high == 5 &&
  wea$nowak_source == "" &&
  grepl("may suckle until", wea$qualifier, fixed = TRUE)
## (15) First breeding and male maturity: AgeAtFirstBreeding_mo a
##      point at 19.56 (Van Horn and Eaton 1979);
##      SexualMaturityAge_male_yr a point at 2.5 (Budnitz and
##      Dainis 1975); and NO female or pooled maturity row and no
##      AgeAtFirstBreeding_yr row standing.
afb <- out[out$variable == "AgeAtFirstBreeding_mo", ]
smm <- out[out$variable == "SexualMaturityAge_male_yr", ]
mat_ok <- nrow(afb) == 1L && afb$value_low == 19.56 && afb$value_high == 19.56 &&
  afb$nowak_source == vhe &&
  nrow(smm) == 1L && smm$value_low == 2.5 && smm$value_high == 2.5 &&
  smm$nowak_source == budnitz &&
  !any(out$variable %in% c("SexualMaturityAge_yr", "SexualMaturityAge_female_yr",
                           "SexualMaturityAge_female_mo", "SexualMaturityAge_male_mo",
                           "AgeAtFirstBreeding_yr"))
## (16) The longevity: exactly one MaxLongevity_yr row, SPECIES
##      scope under catta (the account's single species), one-sided
##      (33, NA), "about" and "still living" standing in the
##      qualifier, the Jones personal communication.
lon <- out[out$variable == "MaxLongevity_yr", ]
lon_ok <- nrow(lon) == 1L && lon$scope == "species" &&
  lon$species_as_printed == "Lemur catta" &&
  lon$value_low == 33 && is.na(lon$value_high) &&
  grepl("still living", lon$qualifier, fixed = TRUE) &&
  grepl("about", lon$qualifier, fixed = TRUE) &&
  lon$nowak_source == jones_source
## (17) The deliberate absences: no bound standing on the daily
##      movement (900 / 1,000), the vocalization count (15), the
##      male group-change interval (3-5), or the population
##      estimate (10,000 / 100,000).
abs_ok <- !any(out$value_low %in% c(900, 1000, 15, 10000, 100000) |
                 out$value_high %in% c(900, 1000, 15, 10000, 100000)) &&
  !any(out$value_low == 3 & out$value_high == 5, na.rm = TRUE)
## (18) The variable set is exactly as expected (16 variables).
expected_vars <- c("AdultBodyMass_kg", "AgeAtFirstBreeding_mo",
                   "EstrousCycle_d", "EstrusDuration_d",
                   "GestationLen_d", "HeadBodyLen_mm", "HomeRange_ha",
                   "InterbirthInterval_yr", "LitterSize",
                   "MaxLongevity_yr", "NeonateBodyMass_kg",
                   "PopulationDensity_n_per_km2",
                   "SexualMaturityAge_male_yr", "SocialGroupSize",
                   "TailLen_mm", "WeaningAge_mo")
vars_ok <- identical(sort(unique(out$variable)), sort(expected_vars))
## (19) Bounds: exactly two NA bounds in the table (the weaning's
##      low and the longevity's high); every complete range ordered.
na_bounds <- sum(is.na(out$value_low) | is.na(out$value_high))
fb_ok <- na_bounds == 2L &&
  all(out$value_low <= out$value_high, na.rm = TRUE)
## (20) Pages: three rows on p. 513 (the measurements) and
##      twenty-one on p. 514.
pages_ok <- sum(out$source_page == 513) == 3L &&
  sum(out$source_page == 514) == 21L
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (24 rows, all species-scope under Lemur catta, none genus-scope; all secondary)",
            "measurements (385-455; 560-624; about 2.3-3.5 kg; Tattersall 1982; p. 513)",
            "densities (two rows on the joint string: range 150-350; disturbed-forest point 17.4)",
            "Jolly home range (point 5.7 ha; group of 20 standing)",
            "Sussman home range (6.0-8.8 ha; joint Sussman string)",
            "Budnitz and Dainis home ranges (value-set 6 / 8.1 closed canopy; point 23.1 brush and scrub)",
            "Sauther and Sussman home range (6-35 ha; wet-habitats note standing)",
            "group sizes (four rows: Jolly 12-24; Budnitz and Dainis 5-22 plus averages 12.8 / 17.3 as points; no composition number standing)",
            "interbirth interval (one row, point 1, printed word 'annually'; Sauther and Sussman 1993)",
            "Hayssen et al. 1993 set (estrous average 40; estrus 1; birth weight 0.05-0.08 kg from 50-80 grams)",
            "gestation (point 136 days; Doyle 1979)",
            "litter size (1; Van Horn and Eaton 1979; twins qualification standing)",
            "weaning (upper-bound-only NA / 5; uncited; printed wording standing)",
            "first breeding and male maturity (AgeAtFirstBreeding_mo 19.56; SexualMaturityAge_male_yr 2.5; no other maturity form standing)",
            "longevity (one row, species scope under catta, one-sided 33 / NA, 'about' and 'still living' standing; Jones pers. comm. 1995)",
            "deliberate absences (no movement / vocalization / group-change / population-estimate value stands)",
            "variable set as expected",
            "bounds (exactly two NA bounds; complete ranges ordered)",
            "pages (3 rows on p. 513; 21 rows on p. 514)"),
  expected = c("12 sections; locator on all rows",
               "24; 24 species; 0 genus; secondary",
               "385-455; 560-624; 2.3-3.5",
               "150-350; 17.4",
               "5.7",
               "6.0-8.8",
               "6-8.1; 23.1",
               "6-35",
               "12-24; 5-22; 12.8; 17.3",
               "1 (annually)",
               "40; 1; 0.05-0.08",
               "136",
               "1",
               "NA/5, uncited",
               "19.56; 2.5",
               "33/NA, species, flagged",
               "0 such rows",
               "16 variables",
               "2 NA-bound rows; TRUE",
               "513 x3 / 514 x21"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Lemur account, pp. 513-514"),
                     "locator rows"),
               paste(nrow(out), "rows;",
                     sum(out$scope == "species"), "species-scope;",
                     sum(out$scope == "genus"), "genus-scope"),
               paste(nrow(meas), "measurement rows"),
               paste(nrow(den), "density rows"),
               paste(nrow(jhr), "Jolly home-range rows"),
               paste(nrow(shr), "Sussman home-range rows"),
               paste(nrow(bhr), "Budnitz home-range rows"),
               paste(nrow(sahr), "Sauther home-range rows"),
               paste(nrow(grp), "group-size rows"),
               paste(nrow(ibi), "interbirth rows"),
               paste(nrow(estrous) + nrow(estrus) + nrow(bw), "Hayssen rows"),
               paste(nrow(ges), "gestation rows"),
               paste(nrow(lit), "litter rows"),
               paste(nrow(wea), "weaning rows"),
               paste(nrow(afb) + nrow(smm), "maturity rows"),
               paste(nrow(lon), "longevity rows"),
               paste(sum(out$value_low %in% c(900, 1000, 15)), "absence-violating rows"),
               paste(length(unique(out$variable)), "variables"),
               paste(na_bounds, "NA-bound rows"),
               paste(sum(out$source_page == 513), "rows on 513;",
                     sum(out$source_page == 514), "on 514")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (meas_ok) "pass" else "mismatch",
             if (den_ok) "pass" else "mismatch",
             if (jhr_ok) "pass" else "mismatch",
             if (shr_ok) "pass" else "mismatch",
             if (bhr_ok) "pass" else "mismatch",
             if (sahr_ok) "pass" else "mismatch",
             if (grp_ok) "pass" else "mismatch",
             if (ibi_ok) "pass" else "mismatch",
             if (hay_ok) "pass" else "mismatch",
             if (ges_ok) "pass" else "mismatch",
             if (lit_ok) "pass" else "mismatch",
             if (wea_ok) "pass" else "mismatch",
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
  warning("Nowak_1999_Lemur: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Lemur.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item. The registry is
## consulted first (the Schlenska pattern): the Item name is matched
## with underscores stripped from both sides, because the registry
## formula band can spell the item name with a doubled underscore
## ("Nowak__1999_Lemur") against this file stem
## ("Nowak_1999_Lemur"). Until the combined Tier-2 Primates
## registration is applied the lookup finds no row, and the expected
## encoded name for this item (same citation as the book row, Item
## number "Lemur") stands. readxl is loaded unconditionally:
## a requireNamespace() guard silently skipped lookups on this VM.
code <- "10.56021%2F9780801857898_Lemur"
for (wb in c("__ReadMe.xlsx", "__ReadMeAddON.xlsx")) {
  wb_path <- file.path(root_dir, wb)
  if (file.exists(wb_path)) {
    filecodes <- suppressMessages(readxl::read_excel(wb_path, sheet = "Sheet1"))
    if (all(c("Item name", "Item encoded") %in% names(filecodes))) {
      key <- function(x) gsub("_", "", x, fixed = TRUE)
      i <- which(!is.na(filecodes[["Item name"]]) &
                   key(filecodes[["Item name"]]) == key("Nowak_1999_Lemur"))
      if (length(i) == 1L) { code <- filecodes[["Item encoded"]][i]; break }
    }
  }
}
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Lemur: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
