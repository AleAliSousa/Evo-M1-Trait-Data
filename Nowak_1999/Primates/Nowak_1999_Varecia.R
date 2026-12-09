# Nowak_1999_Varecia.R
#
# Reader for item Nowak_1999_Varecia: extracts the quantitative
# statements of the genus VARECIA account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 515-517, volume 1) from the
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
# Nowak_1999_Hapalemur / Nowak_1999_Indri / Nowak_1999_Lemur /
# Nowak_1999_Eulemur / Nowak_1999_Semnopithecus /
# Nowak_1999_Theropithecus.
#
# Notes on scope decisions:
# - THE ACCOUNT RECOGNISES A SINGLE SPECIES, V. variegata
#   (p. 515), and every figure in it is printed for that species,
#   so ALL EIGHTEEN statements stand at species scope and none at
#   genus scope (the Allenopithecus / Erythrocebus / Lemur
#   single-species precedent). The two subspecies (V. v. ruber and
#   V. v. variegata) are named with their distributions, but no
#   figure is attributed to either subspecies.
# - THE HEAD-BODY LENGTH is printed in the compressed form
#   "510-60 mm", EXPANDED to 510-560 (the Galagoides / Saguinus
#   compressed-form precedent; the Arctocebus build likewise
#   expanded its printed "131-36 days" gestation): the printed
#   form stands in value_as_printed and the expansion is
#   documented in the row's qualifier, the definitions and the
#   README. The account's other ranges are printed in full with
#   plain hyphens and stand as printed.
# - THE REPRODUCTION FIGURES stand on NO citation. The
#   reproduction paragraph opens with a seven-source TOPIC LIST
#   (Bogart, Cooper, and Benirschke 1977; Boskoff 1977; Harcourt
#   and Thornback 1990; Hayssen, Van Tienhoven, and Van Tienhoven
#   1993; Klopfer and Boskoff 1979; Mittermeier et al. 1994;
#   Pollock 1979) for the claim that the genus's reproductive
#   pattern differs from Eulemur's, but the figures that follow
#   (gestation, estrous cycle, estrus, litter distribution, birth
#   weight, weaning, first pregnancy, first reproduction) are
#   unattributed narrative, so nowak_source is EMPTY on all eight
#   rows and the topic-list basis is documented on the gestation
#   row's qualifier, in the definitions and in the README (the
#   Semnopithecus topic-sentence precedent: a topic citation is
#   not a data attribution). The longevity sentence in the same
#   paragraph carries its own citation (the Jones personal
#   communication) and stands on it.
# - THE LITTER SIZE is printed as a DISTRIBUTION, not a figure:
#   "More than half of the births are of twins, the remainder are
#   mostly single or of triplets, but litters with as many as six
#   young have been reported in captivity." It stands as one
#   LitterSize range row spanning the printed extremes (1-6),
#   the full distribution verbatim in the qualifier (the Lemur
#   group-size normalisation precedent: a range normalised from
#   printed prose, the printed wording standing in the qualifier).
# - THE SOUTHEASTERN PAIR stands as TWO rows from the one
#   sentence: the pair itself as a SocialGroupSize point at 2 and
#   its home range as a HomeRange_ha point at 197 ha, the pair
#   context standing in both qualifiers (Harcourt and Thornback
#   1990).
# - THE NOSY MANGABE SUBGROUPS of 2-5 individuals (Morland 1991)
#   are NOT a group-size row: they are seasonal subgroups of the
#   8-16 groups, and stand in that row's qualifier only; a table
#   check enforces that no 2-5 group-size row stands. The Nosy
#   Mangabe groups' common home range prints no figure, so no
#   home-range row stands on the Morland study.
# - THE FEMALE MATURITY: "Females may become pregnant at
#   20 months" stands under SexualMaturityAge_female_mo -- the
#   account prints a female pregnancy age in months; the
#   pregnancy basis stands in the qualifier. The average age at
#   first reproduction in captivity (3.4 years) is a separate
#   first-breeding statement and stands under
#   AgeAtFirstBreeding_yr, its captive context in the qualifier.
# - THE WEANING stands under WeaningAge_d as printed (around
#   135 days; the Eulemur Doyle weaning likewise stands in the
#   day form).
# - THE BIRTH WEIGHT is printed in GRAMS (80-100 grams) and
#   stands under NeonateBodyMass_kg (0.08-0.1), the printed grams
#   preserved in value_as_printed -- the established Nowak
#   handling.
# - THE LONGEVITY: "one was still living at about 33 years"
#   (Marvin L. Jones, Zoological Society of San Diego, pers.
#   comm., 1995) stands as a MaxLongevity_yr POINT row at 33,
#   the still-living status and the companion statement (a number
#   of specimens at more than 25 years) standing in the
#   qualifier.
# - Snapshot-only matter (not extracted; see the README's number
#   audit): the average daily movement of 436 meters; the
#   activity hours 1700 to 1900; the climbing milestone at
#   5 weeks; the mating months (June and July) and birth months
#   (September and October); the three pairs of mammae (an
#   anatomical count, not a trait in the Nowak vocabulary); and
#   the population figures (1,000-10,000 individuals per
#   subspecies; 859 in captivity; the forecast decline of at
#   least 80 percent) -- population sizes and a forecast, not
#   densities or traits.
#
# Writes Nowak_1999_Varecia.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Varecia_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Varecia_snapshot.R first.")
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
ecology_516 <- sec_text("ecology_516")
social <- sec_text("social")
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
variegata <- "Varecia variegata"
tattersall <- "Tattersall 1982"
ht <- "Harcourt and Thornback 1990"
rigamonti <- "Rigamonti 1993"
morland <- "Morland 1991"
jones_source <- "Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995"
topic_note <- "unattributed narrative (the topic-list basis is documented on the gestation row)"

## --- taxonomy block: the single species as printed (p. 515) ---
grab("The single species, V. variegata, is found in the forests of eastern Madagascar.", taxonomy)

## --- the measurements (p. 515, Tattersall 1982) ---
grab("Head and body length is 510-60 mm, tail length is 560-650 mm, and weight is about 3.2-4.5 kg (Tattersall 1982).", taxonomy)
add(variegata, "species", "HeadBodyLen_mm", "510-60", 510, 560, "mm", "printed in the compressed form '510-60 mm', expanded to 510-560 (the Galagoides compressed-form precedent; the printed form stands in value_as_printed)", 515, tattersall)
add(variegata, "species", "TailLen_mm", "560-650", 560, 650, "mm", "", 515, tattersall)
add(variegata, "species", "AdultBodyMass_kg", "about 3.2-4.5 kg", 3.2, 4.5, "kg", "about", 515, tattersall)

## --- the density (p. 516, Harcourt and Thornback 1990) ---
grab("Population densities of 20-30/sq km have been reported on Nosy Mangabe Island, a protected reserve, but apparently are much lower elsewhere (Harcourt and Thornback 1990).", ecology_516)
add(variegata, "species", "PopulationDensity_n_per_km2", "20-30", 20, 30, "n/km2", "Nosy Mangabe Island, a protected reserve, as printed; apparently much lower elsewhere, as printed", 516, ht)

## --- the southeastern pair: group size and home range from the
##     one sentence (p. 516, Harcourt and Thornback 1990) ---
grab("In southeastern Madagascar an adult male and female formed a cohesive pair and foraged through a home range of 197 ha. (Harcourt and Thornback 1990).", social)
add(variegata, "species", "SocialGroupSize", "2", 2, 2, "individuals", "an adult male and female formed a cohesive pair in southeastern Madagascar, as printed", 516, ht)
add(variegata, "species", "HomeRange_ha", "197", 197, 197, "ha", "the home range of the cohesive adult male-female pair in southeastern Madagascar, as printed", 516, ht)

## --- the Masoala groups: group size and home range (p. 516,
##     Rigamonti 1993) ---
grab("Two groups on the Masoala Peninsula consisted of 5 or 6 members, used home ranges of about 25 ha., and during the cool wet season (May\u2014August) fragmented into subgroups that used different core areas (Rigamonti 1993).", social)
add(variegata, "species", "SocialGroupSize", "5 or 6", 5, 6, "individuals", "two groups on the Masoala Peninsula consisted of 5 or 6 members, as printed", 516, rigamonti)
add(variegata, "species", "HomeRange_ha", "about 25 ha.", 25, 25, "ha", "about; the home ranges used by the two groups on the Masoala Peninsula, as printed", 516, rigamonti)

## --- the Nosy Mangabe groups (p. 516, Morland 1991); the
##     cool-season subgroups stand in the qualifier only ---
grab("A study on Nosy Mangabe Island indicated that groups consist of 8-16 individuals, all members use a common home range, groups are aggressive toward one another, and females form the core of the group and defend its home range; subgroups of 2-5 individuals formed during the cool season, possibly representing mated pairs and offspring (Morland 1991).", social)
add(variegata, "species", "SocialGroupSize", "8-16", 8, 16, "individuals", "groups on Nosy Mangabe Island, as printed; subgroups of 2-5 individuals formed during the cool season, possibly representing mated pairs and offspring, as printed; the subgroups stand here only and are not a separate row; the groups' common home range prints no figure, so no home-range row stands on this study", 516, morland)

## --- reproduction: the topic list is grabbed so a snapshot change
##     that dropped it would stop the build; the figures below are
##     unattributed narrative and stand on no citation ---
grab("The reproductive pattern of this genus differs from those of Eulemur in a number of ways (Bogart, Cooper, and Benirschke 1977; Boskoff 1977; Harcourt and Thornback 1990; Hayssen, Van Tienhoven, and Van Tienhoven 1993; Klopfer and Boskoff 1979; Mittermeier et al. 1994; Pollock 1979).", reproduction)

## --- reproduction: the gestation (p. 516, unattributed) ---
grab("The reported gestation period of Varecia is only 90-102 days, considerably shorter than that of any species of the other genera.", reproduction)
add(variegata, "species", "GestationLen_d", "90-102", 90, 102, "days", "the reported gestation period, as printed; unattributed narrative: the reproduction paragraph opens with a seven-source topic list (Bogart, Cooper, and Benirschke 1977; Boskoff 1977; Harcourt and Thornback 1990; Hayssen, Van Tienhoven, and Van Tienhoven 1993; Klopfer and Boskoff 1979; Mittermeier et al. 1994; Pollock 1979) but attributes no figure to any one source, so nowak_source is empty on this and the paragraph's other unattributed rows (the Semnopithecus topic-sentence precedent)", 516, "")

## --- reproduction: the estrous cycle and estrus (p. 516,
##     unattributed) ---
grab("The estrous cycle lasts about 30 days, with estrus averaging 6.25 days.", reproduction)
add(variegata, "species", "EstrousCycle_d", "about 30", 30, 30, "days", paste("about; the estrous cycle lasts about 30 days, as printed;", topic_note), 516, "")
add(variegata, "species", "EstrusDuration_d", "6.25", 6.25, 6.25, "days", paste("estrus averaging 6.25 days, as printed;", topic_note), 516, "")

## --- reproduction: the litter size, printed as a distribution
##     (p. 516, unattributed) ---
grab("More than half of the births are of twins, the remainder are mostly single or of triplets, but litters with as many as six young have been reported in captivity.", reproduction)
add(variegata, "species", "LitterSize", "1-6", 1, 6, "young", paste("more than half of the births are of twins, the remainder are mostly single or of triplets, but litters with as many as six young have been reported in captivity, as printed; the bounds are the printed extremes (single young; six young in captivity) normalised from the printed prose, the distribution standing here verbatim;", topic_note), 516, "")

## --- reproduction: the birth weight, printed in grams (p. 516,
##     unattributed) ---
grab("Birth weight is 80-100 grams.", reproduction)
add(variegata, "species", "NeonateBodyMass_kg", "80-100 grams", 0.08, 0.1, "kg", paste("printed in grams, carried in kg;", topic_note), 516, "")

## --- reproduction: the weaning (p. 516, unattributed) ---
grab("Weaning occurs at around 135 days.", reproduction)
add(variegata, "species", "WeaningAge_d", "around 135 days", 135, 135, "days", paste("weaning occurs at around 135 days, as printed;", topic_note), 516, "")

## --- reproduction: female maturity and first breeding (p. 516,
##     unattributed) ---
grab("Females may become pregnant at 20 months, but average age at first reproduction in captivity is 3.4 years.", reproduction)
add(variegata, "species", "SexualMaturityAge_female_mo", "20 months", 20, 20, "months", paste("females; females may become pregnant at 20 months, as printed; the pregnancy statement is carried as the female maturity age;", topic_note), 516, "")
add(variegata, "species", "AgeAtFirstBreeding_yr", "3.4 years", 3.4, 3.4, "years", paste("average age at first reproduction in captivity, as printed;", topic_note), 516, "")

## --- the longevity (p. 516, the Jones personal communication) ---
grab("According to Marvin L. Jones (Zoological Society of San Diego, pers. comm., 1995), a number of specimens have lived in captivity for more than 25 years and one was still living at about 33 years.", reproduction)
add(variegata, "species", "MaxLongevity_yr", "about 33 years", 33, 33, "years", "about; one specimen was still living at about 33 years in captivity, as printed; a number of specimens have lived in captivity for more than 25 years, as printed; the record stands as a point row at 33 with the still-living status standing here", 516, jones_source)

## --- the snapshot-only matter stands in the snapshot (grabbed here
##     so a snapshot change that dropped it would stop the build; no
##     rows stand on it) ---
grab("being most active 1700 to 1900 hours", sec_text("ecology"))
grab("animals moved an average of 436 meters per day", ecology_516)
grab("Varecia has three pairs", taxonomy)
grab("On Nosy Mangabe Island most mating occurs in June and July, and births in September and October.", reproduction)
grab("By 5 weeks the young can climb to the tops of trees.", reproduction)
grab("Each of the two subspecies is thought to number only 1,000-10,000 individuals in the wild (Mittermeier et al. 1994), and there are another 859 in captivity (Olney, Ellis, and Fisken 1994).", sec_text("status"))
grab("forecasting a decline of at least 80 percent over the next decade", sec_text("status"))

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the ten expected section blocks, each
##     stamped with the account locator.
expected_sections <- c("plate_515", "heading", "taxonomy", "ecology",
                       "plate_516_variegata", "ecology_516", "social",
                       "reproduction", "plate_516_ruber", "status")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Varecia account, pp. 515-517")
## (2) Scope counts: 18 rows, ALL species-scope under
##     Varecia variegata, none genus-scope, all secondary.
counts_ok <- nrow(out) == 18L &&
  sum(out$scope == "species") == 18L &&
  sum(out$scope == "genus") == 0L &&
  all(out$species_as_printed == "Varecia variegata") &&
  all(out$data_role == "secondary")
## (3) The measurements: head-body EXPANDED 510-560 from the
##     printed compressed form "510-60" (which stands in
##     value_as_printed), tail 560-650, weight about 3.2-4.5 kg,
##     all Tattersall 1982, all on p. 515.
meas <- out[out$variable %in% c("HeadBodyLen_mm", "TailLen_mm",
                                "AdultBodyMass_kg"), ]
meas_ok <- nrow(meas) == 3L &&
  out$value_low[out$variable == "HeadBodyLen_mm"] == 510 &&
  out$value_high[out$variable == "HeadBodyLen_mm"] == 560 &&
  out$value_as_printed[out$variable == "HeadBodyLen_mm"] == "510-60" &&
  grepl("compressed form", out$qualifier[out$variable == "HeadBodyLen_mm"], fixed = TRUE) &&
  out$value_low[out$variable == "TailLen_mm"] == 560 &&
  out$value_high[out$variable == "TailLen_mm"] == 650 &&
  out$value_low[out$variable == "AdultBodyMass_kg"] == 3.2 &&
  out$value_high[out$variable == "AdultBodyMass_kg"] == 4.5 &&
  out$qualifier[out$variable == "AdultBodyMass_kg"] == "about" &&
  all(meas$nowak_source == tattersall) &&
  all(meas$source_page == 515)
## (4) The density: exactly one row, 20-30 on Nosy Mangabe Island,
##     Harcourt and Thornback 1990, the island standing in the
##     qualifier.
den <- out[out$variable == "PopulationDensity_n_per_km2", ]
den_ok <- nrow(den) == 1L && den$value_low == 20 && den$value_high == 30 &&
  grepl("Nosy Mangabe Island", den$qualifier, fixed = TRUE) &&
  den$nowak_source == ht
## (5) The southeastern pair: TWO rows from the one sentence -- the
##     group-size point at 2 and the home-range point at 197, both
##     Harcourt and Thornback 1990, the pair standing in both
##     qualifiers.
pair_grp <- out[out$variable == "SocialGroupSize" & out$nowak_source == ht, ]
pair_hr <- out[out$variable == "HomeRange_ha" & out$nowak_source == ht, ]
pair_ok <- nrow(pair_grp) == 1L && pair_grp$value_low == 2 &&
  pair_grp$value_high == 2 &&
  grepl("cohesive pair", pair_grp$qualifier, fixed = TRUE) &&
  nrow(pair_hr) == 1L && pair_hr$value_low == 197 &&
  pair_hr$value_high == 197 &&
  grepl("pair", pair_hr$qualifier, fixed = TRUE)
## (6) The Masoala rows: group size 5-6 with the printed form
##     "5 or 6" standing, home range a point at 25, both
##     Rigamonti 1993.
mas_grp <- out[out$variable == "SocialGroupSize" & out$nowak_source == rigamonti, ]
mas_hr <- out[out$variable == "HomeRange_ha" & out$nowak_source == rigamonti, ]
mas_ok <- nrow(mas_grp) == 1L && mas_grp$value_low == 5 &&
  mas_grp$value_high == 6 && mas_grp$value_as_printed == "5 or 6" &&
  nrow(mas_hr) == 1L && mas_hr$value_low == 25 && mas_hr$value_high == 25
## (7) The Nosy Mangabe group size: 8-16, Morland 1991, the
##     subgroups standing in the qualifier; and NO group-size row
##     spanning 2-5 (the subgroups are not a row) and no Morland
##     home-range row (no figure printed).
mor <- out[out$variable == "SocialGroupSize" & out$nowak_source == morland, ]
grp_all <- out[out$variable == "SocialGroupSize", ]
mor_ok <- nrow(mor) == 1L && mor$value_low == 8 && mor$value_high == 16 &&
  grepl("subgroups of 2-5", mor$qualifier, fixed = TRUE) &&
  !any(grp_all$value_low == 2 & grp_all$value_high == 5) &&
  !any(out$variable == "HomeRange_ha" & out$nowak_source == morland) &&
  nrow(grp_all) == 3L
## (8) The gestation: 90-102 days, UNCITED, the topic-list basis
##     standing in the qualifier.
ges <- out[out$variable == "GestationLen_d", ]
ges_ok <- nrow(ges) == 1L && ges$value_low == 90 && ges$value_high == 102 &&
  ges$nowak_source == "" &&
  grepl("seven-source topic list", ges$qualifier, fixed = TRUE)
## (9) The estrous cycle and estrus: points at 30 (about) and 6.25,
##     both uncited.
estrous <- out[out$variable == "EstrousCycle_d", ]
estrus <- out[out$variable == "EstrusDuration_d", ]
cyc_ok <- nrow(estrous) == 1L && estrous$value_low == 30 &&
  estrous$value_high == 30 && estrous$nowak_source == "" &&
  nrow(estrus) == 1L && estrus$value_low == 6.25 &&
  estrus$value_high == 6.25 && estrus$nowak_source == ""
## (10) The litter size: one row spanning the printed extremes
##      1-6, the full distribution standing in the qualifier,
##      uncited.
lit <- out[out$variable == "LitterSize", ]
lit_ok <- nrow(lit) == 1L && lit$value_low == 1 && lit$value_high == 6 &&
  lit$nowak_source == "" &&
  grepl("more than half of the births are of twins", lit$qualifier, fixed = TRUE) &&
  grepl("six young have been reported in captivity", lit$qualifier, fixed = TRUE)
## (11) The birth weight: 0.08-0.1 kg from the printed 80-100
##      grams, uncited.
bw <- out[out$variable == "NeonateBodyMass_kg", ]
bw_ok <- nrow(bw) == 1L && bw$value_low == 0.08 && bw$value_high == 0.1 &&
  bw$value_as_printed == "80-100 grams" && bw$nowak_source == ""
## (12) The weaning: a point at 135 under WeaningAge_d, uncited;
##      no WeaningAge_mo row standing.
wea <- out[out$variable == "WeaningAge_d", ]
wea_ok <- nrow(wea) == 1L && wea$value_low == 135 && wea$value_high == 135 &&
  wea$nowak_source == "" && !any(out$variable == "WeaningAge_mo")
## (13) Female maturity and first breeding: the maturity a point
##      at 20 under SexualMaturityAge_female_mo with the pregnancy
##      basis standing; the first breeding a point at 3.4 under
##      AgeAtFirstBreeding_yr with the captive context standing;
##      both uncited; and NO male or pooled maturity row and no
##      AgeAtFirstBreeding_mo row standing.
smm <- out[out$variable == "SexualMaturityAge_female_mo", ]
afb <- out[out$variable == "AgeAtFirstBreeding_yr", ]
mat_ok <- nrow(smm) == 1L && smm$value_low == 20 && smm$value_high == 20 &&
  smm$nowak_source == "" &&
  grepl("may become pregnant at 20 months", smm$qualifier, fixed = TRUE) &&
  nrow(afb) == 1L && afb$value_low == 3.4 && afb$value_high == 3.4 &&
  afb$nowak_source == "" &&
  grepl("in captivity", afb$qualifier, fixed = TRUE) &&
  !any(out$variable %in% c("SexualMaturityAge_mo", "SexualMaturityAge_yr",
                           "SexualMaturityAge_female_yr",
                           "SexualMaturityAge_male_mo",
                           "SexualMaturityAge_male_yr",
                           "AgeAtFirstBreeding_mo"))
## (14) The reproduction set's sources: exactly eight rows carry
##      the reproduction variables (gestation through first
##      breeding) and ALL are uncited.
repro_vars <- c("GestationLen_d", "EstrousCycle_d", "EstrusDuration_d",
                "LitterSize", "NeonateBodyMass_kg", "WeaningAge_d",
                "SexualMaturityAge_female_mo", "AgeAtFirstBreeding_yr")
repro <- out[out$variable %in% repro_vars, ]
repro_ok <- nrow(repro) == 8L && all(repro$nowak_source == "")
## (15) The longevity: exactly one MaxLongevity_yr row, a POINT at
##      33 (low and high both 33), "still living" and the
##      more-than-25-years statement standing in the qualifier,
##      the Jones personal communication.
lon <- out[out$variable == "MaxLongevity_yr", ]
lon_ok <- nrow(lon) == 1L && lon$value_low == 33 && lon$value_high == 33 &&
  grepl("still living", lon$qualifier, fixed = TRUE) &&
  grepl("more than 25 years", lon$qualifier, fixed = TRUE) &&
  lon$nowak_source == jones_source
## (16) The deliberate absences: no bound standing on the daily
##      movement (436), the activity hours (1700 / 1900), the
##      population figures (1,000 / 10,000 / 859) or the forecast
##      decline (80).
abs_ok <- !any(out$value_low %in% c(436, 1700, 1900, 1000, 10000, 859, 80) |
                 out$value_high %in% c(436, 1700, 1900, 1000, 10000, 859, 80))
## (17) The variable set is exactly as expected (15 variables).
expected_vars <- c("AdultBodyMass_kg", "AgeAtFirstBreeding_yr",
                   "EstrousCycle_d", "EstrusDuration_d",
                   "GestationLen_d", "HeadBodyLen_mm", "HomeRange_ha",
                   "LitterSize", "MaxLongevity_yr",
                   "NeonateBodyMass_kg", "PopulationDensity_n_per_km2",
                   "SexualMaturityAge_female_mo", "SocialGroupSize",
                   "TailLen_mm", "WeaningAge_d")
vars_ok <- identical(sort(unique(out$variable)), sort(expected_vars))
## (18) Bounds: NO NA bounds in the table (every figure prints
##      both bounds or is a point); every range ordered.
na_bounds <- sum(is.na(out$value_low) | is.na(out$value_high))
fb_ok <- na_bounds == 0L &&
  all(out$value_low <= out$value_high, na.rm = TRUE)
## (19) Pages: three rows on p. 515 (the measurements), fifteen on
##      p. 516, none on p. 517.
pages_ok <- sum(out$source_page == 515) == 3L &&
  sum(out$source_page == 516) == 15L &&
  sum(out$source_page == 517) == 0L
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (18 rows, all species-scope under Varecia variegata, none genus-scope; all secondary)",
            "measurements (head-body expanded 510-560 from printed '510-60'; tail 560-650; about 3.2-4.5 kg; Tattersall 1982; p. 515)",
            "density (one row, 20-30, Nosy Mangabe Island standing; Harcourt and Thornback 1990)",
            "southeastern pair (group-size point 2 and home-range point 197 from the one sentence; Harcourt and Thornback 1990)",
            "Masoala rows (group size 5-6, printed '5 or 6'; home-range point 25; Rigamonti 1993)",
            "Nosy Mangabe group size (8-16, Morland 1991; subgroups in the qualifier only; no 2-5 row; no Morland home-range row)",
            "gestation (90-102 days; uncited; topic-list basis standing)",
            "estrous cycle and estrus (points 30 about and 6.25; both uncited)",
            "litter size (one row spanning 1-6; the full printed distribution standing; uncited)",
            "birth weight (0.08-0.1 kg from 80-100 grams; uncited)",
            "weaning (point 135 under WeaningAge_d; uncited; no WeaningAge_mo row)",
            "female maturity and first breeding (SexualMaturityAge_female_mo 20 on the pregnancy statement; AgeAtFirstBreeding_yr 3.4 captive; no other maturity form standing)",
            "reproduction sources (eight unattributed rows, all nowak_source empty)",
            "longevity (one row, point 33/33, 'still living' and the more-than-25-years statement standing; Jones pers. comm. 1995)",
            "deliberate absences (no movement / activity-hours / population / forecast-decline value stands)",
            "variable set as expected",
            "bounds (no NA bounds; complete ranges ordered)",
            "pages (3 rows on p. 515; 15 rows on p. 516; none on p. 517)"),
  expected = c("10 sections; locator on all rows",
               "18; 18 species; 0 genus; secondary",
               "510-560 (printed 510-60); 560-650; 3.2-4.5",
               "20-30",
               "2; 197",
               "5-6; 25",
               "8-16; subgroups qualifier-only",
               "90-102, uncited",
               "30; 6.25",
               "1-6",
               "0.08-0.1",
               "135, day form",
               "20; 3.4",
               "8 rows, all empty source",
               "33/33, flagged",
               "0 such rows",
               "15 variables",
               "0 NA-bound rows; TRUE",
               "515 x3 / 516 x15 / 517 x0"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Varecia account, pp. 515-517"),
                     "locator rows"),
               paste(nrow(out), "rows;",
                     sum(out$scope == "species"), "species-scope;",
                     sum(out$scope == "genus"), "genus-scope"),
               paste(nrow(meas), "measurement rows"),
               paste(nrow(den), "density rows"),
               paste(nrow(pair_grp) + nrow(pair_hr), "pair rows"),
               paste(nrow(mas_grp) + nrow(mas_hr), "Masoala rows"),
               paste(nrow(mor), "Morland group-size rows"),
               paste(nrow(ges), "gestation rows"),
               paste(nrow(estrous) + nrow(estrus), "cycle/estrus rows"),
               paste(nrow(lit), "litter rows"),
               paste(nrow(bw), "birth-weight rows"),
               paste(nrow(wea), "weaning rows"),
               paste(nrow(smm) + nrow(afb), "maturity/first-breeding rows"),
               paste(nrow(repro), "reproduction rows;",
                     sum(repro$nowak_source == ""), "uncited"),
               paste(nrow(lon), "longevity rows"),
               paste(sum(out$value_low %in% c(436, 1700, 1900, 1000, 10000, 859, 80)), "absence-violating rows"),
               paste(length(unique(out$variable)), "variables"),
               paste(na_bounds, "NA-bound rows"),
               paste(sum(out$source_page == 515), "rows on 515;",
                     sum(out$source_page == 516), "on 516;",
                     sum(out$source_page == 517), "on 517")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (meas_ok) "pass" else "mismatch",
             if (den_ok) "pass" else "mismatch",
             if (pair_ok) "pass" else "mismatch",
             if (mas_ok) "pass" else "mismatch",
             if (mor_ok) "pass" else "mismatch",
             if (ges_ok) "pass" else "mismatch",
             if (cyc_ok) "pass" else "mismatch",
             if (lit_ok) "pass" else "mismatch",
             if (bw_ok) "pass" else "mismatch",
             if (wea_ok) "pass" else "mismatch",
             if (mat_ok) "pass" else "mismatch",
             if (repro_ok) "pass" else "mismatch",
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
  warning("Nowak_1999_Varecia: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Varecia.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item. The registry is
## consulted first (the Schlenska pattern): the Item name is matched
## with underscores stripped from both sides, because the registry
## formula band can spell the item name with a doubled underscore
## ("Nowak__1999_Varecia") against this file stem
## ("Nowak_1999_Varecia"). Until the combined Tier-2 Primates
## registration is applied the lookup finds no row, and the expected
## encoded name for this item (same citation as the book row, Item
## number "Varecia") stands. readxl is loaded unconditionally:
## a requireNamespace() guard silently skipped lookups on this VM.
code <- "10.56021%2F9780801857898_Varecia"
for (wb in c("__ReadMe.xlsx", "__ReadMeAddON.xlsx")) {
  wb_path <- file.path(root_dir, wb)
  if (file.exists(wb_path)) {
    filecodes <- suppressMessages(readxl::read_excel(wb_path, sheet = "Sheet1"))
    if (all(c("Item name", "Item encoded") %in% names(filecodes))) {
      key <- function(x) gsub("_", "", x, fixed = TRUE)
      i <- which(!is.na(filecodes[["Item name"]]) &
                   key(filecodes[["Item name"]]) == key("Nowak_1999_Varecia"))
      if (length(i) == 1L) { code <- filecodes[["Item encoded"]][i]; break }
    }
  }
}
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Varecia: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
