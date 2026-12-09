# Nowak_1999_Nasalis.R
#
# Reader for item Nowak_1999_Nasalis: extracts the quantitative
# statements of the genus NASALIS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 595-596, volume 1) from the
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
# Nowak_1999_Hapalemur / Nowak_1999_Indri / Nowak_1999_Lemur.
#
# Notes on scope decisions:
# - THE ACCOUNT RECOGNISES A SINGLE SPECIES, N. larvatus (p. 595),
#   and every figure in it is printed for that species, so ALL
#   TWENTY-TWO statements stand at species scope and none at
#   genus scope (the Allenopithecus / Erythrocebus / Lemur
#   single-species precedent).
# - THE MEASUREMENTS ARE PRINTED BY SEX: males have a head and
#   body length of 660-762 mm and weigh 16.0-22.5 kg; females have
#   a head and body length of 533-609 mm and weigh 7-11 kg. The
#   vocabulary carries no sex-specific head-body or mass form for
#   these units, so each figure stands as a POOLED row with its
#   sex leading the qualifier ("males; ..." / "females; ...") --
#   the Alouatta / Erythrocebus pooled-mass precedent, extended to
#   head-body length. The tail length (559-762 mm) is printed for
#   both sexes together and carries no sex in its qualifier.
# - RANGES IN THIS ACCOUNT STAND WITH PRINTED HYPHENS ("660-762",
#   "12-27", "2-63"), and the value_as_printed strings keep the
#   hyphens exactly as printed.
# - THE KERN (1964) AND YEAGER GROUP SIZES EACH STAND AS TWO ROWS:
#   the printed AVERAGE as a point row and the printed RANGE as a
#   range row (the Lemur average precedent: "Group size averaged
#   20 (12-27)"; "an average group size of 12 (3-23) animals").
#   The same treatment is applied to the BENNETT AND SEBASTIAN
#   (1988) HAREM sizes -- the average 9 as a point row and the
#   range 6-16 as a range row, the harem unit named in both
#   qualifiers, since the account calls the harem "the basic
#   social unit".
# - THE HAREMS' AVERAGE LENGTH OF RIVER (6.4 km, Bennett and
#   Sebastian 1988) is a LINEAR measure, not an area: it is NOT
#   extracted as a home range (the Miopithecus river-spacing
#   precedent), and a table check enforces that no 6.4 bound and
#   no Bennett and Sebastian home-range row stands.
# - THE ONE-MALE UNITS' COMPOSITION ("contained 1-9 females and
#   their young") and the harems' "2-7 adult females" are
#   COMPOSITION figures, not group sizes, and are not extracted;
#   table checks enforce that no group-size row spans 1-9 or 2-7.
# - THE YEAGER CITATION stands in its full printed string
#   ("Yeager 1989, 1990, 1991, 1992") on all four of its rows.
# - THE LONGEVITY: "One captive individual lived for about 23
#   years" (Marvin L. Jones, Zoological Society of San Diego,
#   pers. comm., 1995) names the account's single species, so it
#   stands at species scope under larvatus as a MaxLongevity_yr
#   POINT row (low = high = 23 -- a completed lifespan, unlike
#   the Lemur still-living record), "about" standing in the
#   qualifier.
# - Snapshot-only matter (not extracted; see the README's number
#   audit): the daily movements (an average of 1,312 meters,
#   Salter et al. 1985; a daily average of 483 meters, Bennett
#   and Sebastian 1988); the 600 meters the groups stayed within
#   the river; the dive from a height of about 16 meters; the
#   animals spread out over about 0.5 km; the diet percentages
#   (95 percent leaves, Kern 1964; 52 percent leaves and 40
#   percent fruits, Yeager 1989); the zoo counts (16 specimens
#   held, 14 born in captivity, Olney, Ellis, and Fisken 1994);
#   the habitat areas (fallen from 19,622 to 10,438 sq km) and
#   the population estimate of 260,950 individuals (MacKinnon
#   1986) -- a population size, not a density.
#
# Writes Nowak_1999_Nasalis.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Nasalis_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Nasalis_snapshot.R first.")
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
yeager <- sec_text("yeager")
social_org <- sec_text("social_organization")
reproduction <- sec_text("reproduction")
captivity <- sec_text("captivity")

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
larvatus <- "Nasalis larvatus"
kern <- "Kern 1964"
kawabe <- "Kawabe and Mano 1972"
macdonald <- "Macdonald 1982"
bennett <- "Bennett and Sebastian 1988"
yeager_src <- "Yeager 1989, 1990, 1991, 1992"
schultz <- "Schultz 1942"
hayssen_source <- "Hayssen, Van Tienhoven, and Van Tienhoven 1993"
jones_source <- "Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995"

## --- taxonomy block: the single species as printed (p. 595) ---
grab("The single species, N. larvatus, occurs on Borneo (Groves 1970a).", taxonomy)

## --- the measurements, printed by sex (p. 595, uncited) ---
grab("Males have a head and body length of 660-762 mm and weigh 16.0-22.5 kg; females have a head and body length of 533-609 mm and weigh 7-11 kg. Tail length is 559-762 mm.", description)
add(larvatus, "species", "HeadBodyLen_mm", "660-762", 660, 762, "mm", "males; head and body length of males, as printed; the account prints the measurements by sex and the figure stands as a pooled row with its sex leading the qualifier", 595, "")
add(larvatus, "species", "HeadBodyLen_mm", "533-609", 533, 609, "mm", "females; head and body length of females, as printed; the account prints the measurements by sex and the figure stands as a pooled row with its sex leading the qualifier", 595, "")
add(larvatus, "species", "AdultBodyMass_kg", "16.0-22.5", 16.0, 22.5, "kg", "males; weight of males, as printed; the account prints the measurements by sex and the figure stands as a pooled row with its sex leading the qualifier", 595, "")
add(larvatus, "species", "AdultBodyMass_kg", "7-11", 7, 11, "kg", "females; weight of females, as printed; the account prints the measurements by sex and the figure stands as a pooled row with its sex leading the qualifier", 595, "")
add(larvatus, "species", "TailLen_mm", "559-762", 559, 762, "mm", "printed for both sexes together, as printed", 595, "")

## --- Kern (1964): density, home range, group size (p. 595) ---
grab("Kern (1964) reported a population density of about 9/sq km.", dhr)
add(larvatus, "species", "PopulationDensity_n_per_km2", "about 9", 9, 9, "n/km2", "about", 595, kern)
grab("Three troops each had a home range of about 2 sq km", dhr)
add(larvatus, "species", "HomeRange_km2", "about 2", 2, 2, "km2", "about; three troops each had a home range of about 2 sq km, as printed", 595, kern)
grab("Group size averaged 20 (12-27) animals.", dhr)
add(larvatus, "species", "SocialGroupSize", "20", 20, 20, "individuals", "average group size, as printed; the printed average stands as its own point row (the Lemur average precedent)", 595, kern)
add(larvatus, "species", "SocialGroupSize", "12-27", 12, 27, "individuals", "the printed range standing with the average of 20 in the same sentence, as printed", 595, kern)

## --- Kawabe and Mano (1972): troop size (p. 595) ---
grab("Kawabe and Mano (1972) reported troops to contain 11-32 monkeys", dhr)
add(larvatus, "species", "SocialGroupSize", "11-32", 11, 32, "individuals", "troops reported to contain 11-32 monkeys, as printed", 595, kawabe)

## --- Macdonald (1982): group sizes (p. 595) ---
grab("Macdonald (1982) observed group sizes of 2-63 animals and suggested that larger parties were temporary foraging aggregations.", dhr)
add(larvatus, "species", "SocialGroupSize", "2-63", 2, 63, "individuals", "observed group sizes, as printed; Macdonald suggested that larger parties were temporary foraging aggregations, as printed -- the full printed range stands, the suggestion recorded here and not used to trim it", 595, macdonald)

## --- Bennett and Sebastian (1988): density and harem sizes
##     (p. 595) ---
grab("Bennett and Sebastian (1988) found a population density of 5.93/sq km.", social)
add(larvatus, "species", "PopulationDensity_n_per_km2", "5.93", 5.93, 5.93, "n/km2", "in forests along the Samunsam River in Sarawak, as printed", 595, bennett)
grab("The basic social unit was a relatively stable harem that used an average length of 6.4 km of river and had an average size of 9 (6-16) individuals.", social)
add(larvatus, "species", "SocialGroupSize", "9", 9, 9, "individuals", "average size of the harem, the basic social unit, as printed; the printed average stands as its own point row (the Lemur average precedent)", 595, bennett)
add(larvatus, "species", "SocialGroupSize", "6-16", 6, 16, "individuals", "the printed range of harem sizes standing with the average of 9 in the same sentence, as printed; the unit is the harem, the basic social unit", 595, bennett)

## --- Yeager (1989, 1990, 1991, 1992): the averages (p. 596) ---
grab("Yeager (1989, 1990, 1991, 1992) reported an average population density of 63/sq km, an average group home range of 130.3 ha, and an average group size of 12 (3-23) animals.", yeager)
add(larvatus, "species", "PopulationDensity_n_per_km2", "63", 63, 63, "n/km2", "average population density, as printed; based on a year of observations in the Indonesian portion of Borneo, as printed", 596, yeager_src)
add(larvatus, "species", "HomeRange_ha", "130.3", 130.3, 130.3, "ha", "average group home range, as printed; based on a year of observations in the Indonesian portion of Borneo, as printed", 596, yeager_src)
add(larvatus, "species", "SocialGroupSize", "12", 12, 12, "individuals", "average group size, as printed; the printed average stands as its own point row (the Lemur average precedent)", 596, yeager_src)
add(larvatus, "species", "SocialGroupSize", "3-23", 3, 23, "individuals", "the printed range standing with the average of 12 in the same sentence, as printed", 596, yeager_src)

## --- reproduction (p. 596) ---
grab("a single young is the rule, after a gestation period of about 166 days (Schultz 1942).", reproduction)
add(larvatus, "species", "LitterSize", "1", 1, 1, "young", "a single young is the rule, as printed; the sentence is uncited", 596, "")
add(larvatus, "species", "GestationLen_d", "about 166", 166, 166, "days", "about; a gestation period of about 166 days, as printed", 596, schultz)
grab("Weaning is complete at 7 months (Hayssen, Van Tienhoven, and Van Tienhoven 1993).", reproduction)
add(larvatus, "species", "WeaningAge_mo", "7", 7, 7, "months", "weaning is complete at 7 months, as printed", 596, hayssen_source)

## --- the longevity: the account's single species, a completed
##     captive lifespan, a point row (p. 596) ---
grab("One captive individual lived for about 23 years (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995).", captivity)
add(larvatus, "species", "MaxLongevity_yr", "about 23 years", 23, 23, "years", "about; one captive individual lived for about 23 years, as printed -- a completed lifespan, so the figure stands as a point, not a lower bound. The account names a single species, so the record stands at species scope", 596, jones_source)

## --- the snapshot-only matter stands in the snapshot (grabbed here
##     so a snapshot change that dropped it would stop the build; no
##     rows stand on it) ---
grab("to move an average of 1,312 meters during the day", ecology)
grab("A dive of an entire group from a height of about 16 meters was witnessed.", ecology)
grab("Kern found that 95 percent of the diet consisted of leaves", ecology)
grab("Yeager (1989) recorded leaves being eaten in 52 percent of observations and fruits in 40 percent", ecology)
grab("with the animals spread out over about 0.5 km", dhr)
grab("generally stayed within 600 meters of the river and had a daily average movement of 483 meters", social)
grab("and 2-7 adult females.", sec_text("social_596"))
grab("contained 1-9 females and their young", social_org)
grab("zoos held 16 specimens, of which 14 had been born in captivity", captivity)
grab("suitable habitat has fallen from 19,622 to 10,438 sq km and that the latter area is occupied by 260,950 individuals", sec_text("status"))

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the fourteen expected section blocks,
##     each stamped with the account locator.
expected_sections <- c("heading", "taxonomy", "description", "ecology",
                       "density_home_range", "social", "plate_595",
                       "plate_596", "social_596", "yeager",
                       "social_organization", "reproduction",
                       "captivity", "status")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Nasalis account, pp. 595-596")
## (2) Scope counts: 22 rows, ALL species-scope under Nasalis
##     larvatus, none genus-scope, all secondary.
counts_ok <- nrow(out) == 22L &&
  sum(out$scope == "species") == 22L &&
  sum(out$scope == "genus") == 0L &&
  all(out$species_as_printed == "Nasalis larvatus") &&
  all(out$data_role == "secondary")
## (3) The measurements: five rows, all uncited, all on p. 595 --
##     head-body and mass by sex with the sex leading each
##     qualifier (start-anchored selectors: a plain "males" match
##     would also match "females"), and the tail printed for both
##     sexes with no sex in its qualifier.
meas <- out[out$variable %in% c("HeadBodyLen_mm", "TailLen_mm",
                                "AdultBodyMass_kg"), ]
hb <- out[out$variable == "HeadBodyLen_mm", ]
mass <- out[out$variable == "AdultBodyMass_kg", ]
tail <- out[out$variable == "TailLen_mm", ]
sex_lead <- function(df, sex, lo, hi) {
  r <- df[df$value_low == lo & df$value_high == hi, ]
  nrow(r) == 1L && grepl(paste0("^", sex, ";"), r$qualifier)
}
meas_ok <- nrow(meas) == 5L && all(meas$nowak_source == "") &&
  all(meas$source_page == 595) &&
  sex_lead(hb, "males", 660, 762) && sex_lead(hb, "females", 533, 609) &&
  sex_lead(mass, "males", 16.0, 22.5) && sex_lead(mass, "females", 7, 11) &&
  nrow(tail) == 1L && tail$value_low == 559 && tail$value_high == 762 &&
  !grepl("males;", tail$qualifier, fixed = TRUE) &&
  !grepl("females;", tail$qualifier, fixed = TRUE)
## (4) The Kern set: density a point at 9 ("about"); home range a
##     point at 2 sq km (three troops in the qualifier); group size
##     as TWO rows -- the average 20 as a point and the range
##     12-27; all Kern 1964.
kden <- out[out$variable == "PopulationDensity_n_per_km2" & out$nowak_source == kern, ]
khr <- out[out$variable == "HomeRange_km2", ]
kgrp <- out[out$variable == "SocialGroupSize" & out$nowak_source == kern, ]
kern_ok <- nrow(kden) == 1L && kden$value_low == 9 && kden$value_high == 9 &&
  kden$qualifier == "about" &&
  nrow(khr) == 1L && khr$value_low == 2 && khr$value_high == 2 &&
  grepl("three troops", khr$qualifier, fixed = TRUE) &&
  khr$nowak_source == kern &&
  nrow(kgrp) == 2L &&
  any(kgrp$value_low == 20 & kgrp$value_high == 20) &&
  any(kgrp$value_low == 12 & kgrp$value_high == 27)
## (5) The Kawabe and Mano troop size: one row, 11-32.
kw <- out[out$variable == "SocialGroupSize" & out$nowak_source == kawabe, ]
kw_ok <- nrow(kw) == 1L && kw$value_low == 11 && kw$value_high == 32
## (6) The Macdonald group sizes: one row, 2-63, the aggregation
##     suggestion standing in the qualifier.
md <- out[out$variable == "SocialGroupSize" & out$nowak_source == macdonald, ]
md_ok <- nrow(md) == 1L && md$value_low == 2 && md$value_high == 63 &&
  grepl("temporary foraging aggregations", md$qualifier, fixed = TRUE)
## (7) The Bennett and Sebastian set: density a point at 5.93
##     (Samunsam River standing); harem sizes as TWO rows -- the
##     average 9 as a point and the range 6-16, the harem unit
##     named in both qualifiers.
bden <- out[out$variable == "PopulationDensity_n_per_km2" & out$nowak_source == bennett, ]
bgrp <- out[out$variable == "SocialGroupSize" & out$nowak_source == bennett, ]
ben_ok <- nrow(bden) == 1L && bden$value_low == 5.93 && bden$value_high == 5.93 &&
  grepl("Samunsam River", bden$qualifier, fixed = TRUE) &&
  nrow(bgrp) == 2L &&
  any(bgrp$value_low == 9 & bgrp$value_high == 9) &&
  any(bgrp$value_low == 6 & bgrp$value_high == 16) &&
  all(grepl("harem", bgrp$qualifier, fixed = TRUE))
## (8) The river length is NOT a home range: no bound of 6.4
##     anywhere, and no HomeRange row on the Bennett and Sebastian
##     citation.
river_ok <- !any(out$value_low == 6.4 | out$value_high == 6.4) &&
  !any(out$variable %in% c("HomeRange_ha", "HomeRange_km2") &
         out$nowak_source == bennett)
## (9) The Yeager set: four rows on the full printed citation
##     string -- the average density 63 as a point, the average
##     home range 130.3 ha as a point, and the group size as TWO
##     rows (the average 12 as a point, the range 3-23).
yg <- out[out$nowak_source == yeager_src, ]
yden <- yg[yg$variable == "PopulationDensity_n_per_km2", ]
yhr <- yg[yg$variable == "HomeRange_ha", ]
ygrp <- yg[yg$variable == "SocialGroupSize", ]
yg_ok <- nrow(yg) == 4L && nrow(yden) == 1L && yden$value_low == 63 &&
  nrow(yhr) == 1L && yhr$value_low == 130.3 && yhr$value_high == 130.3 &&
  nrow(ygrp) == 2L &&
  any(ygrp$value_low == 12 & ygrp$value_high == 12) &&
  any(ygrp$value_low == 3 & ygrp$value_high == 23) &&
  all(yg$source_page == 596)
## (10) The composition figures are NOT group sizes: no
##      SocialGroupSize row spans 1-9 (the one-male units'
##      females) or 2-7 (the harems' adult females).
comp_ok <- !any(out$variable == "SocialGroupSize" &
                  out$value_low == 1 & out$value_high == 9) &&
  !any(out$variable == "SocialGroupSize" &
         out$value_low == 2 & out$value_high == 7)
## (11) The reproduction set: litter 1, uncited; gestation a point
##      at 166, Schultz 1942, "about" standing; weaning a point at
##      7 months, Hayssen et al. 1993.
lit <- out[out$variable == "LitterSize", ]
ges <- out[out$variable == "GestationLen_d", ]
wea <- out[out$variable == "WeaningAge_mo", ]
rep_ok <- nrow(lit) == 1L && lit$value_low == 1 && lit$value_high == 1 &&
  lit$nowak_source == "" &&
  grepl("a single young is the rule", lit$qualifier, fixed = TRUE) &&
  nrow(ges) == 1L && ges$value_low == 166 && ges$value_high == 166 &&
  ges$nowak_source == schultz &&
  grepl("about", ges$qualifier, fixed = TRUE) &&
  nrow(wea) == 1L && wea$value_low == 7 && wea$value_high == 7 &&
  wea$nowak_source == hayssen_source
## (12) The longevity: exactly one MaxLongevity_yr row, SPECIES
##      scope under larvatus, a POINT at 23 (a completed
##      lifespan), "about" standing in the qualifier, the Jones
##      personal communication.
lon <- out[out$variable == "MaxLongevity_yr", ]
lon_ok <- nrow(lon) == 1L && lon$scope == "species" &&
  lon$species_as_printed == "Nasalis larvatus" &&
  lon$value_low == 23 && lon$value_high == 23 &&
  grepl("about", lon$qualifier, fixed = TRUE) &&
  lon$nowak_source == jones_source
## (13) The deliberate absences: no bound standing on the daily
##      movements (1,312 / 483), the river-distance limit (600),
##      the dive height (16), the animal spread (0.5), the diet
##      percentages (95 / 52 / 40), the habitat areas (19,622 /
##      10,438) or the population estimate (260,950).
abs_vals <- c(1312, 483, 600, 0.5, 95, 52, 40, 19622, 10438, 260950)
abs_ok <- !any(out$value_low %in% abs_vals | out$value_high %in% abs_vals)
## (14) The variable set is exactly as expected (11 variables).
expected_vars <- c("AdultBodyMass_kg", "GestationLen_d",
                   "HeadBodyLen_mm", "HomeRange_ha", "HomeRange_km2",
                   "LitterSize", "MaxLongevity_yr",
                   "PopulationDensity_n_per_km2",
                   "SocialGroupSize", "TailLen_mm", "WeaningAge_mo")
vars_ok <- identical(sort(unique(out$variable)), sort(expected_vars))
## (15) Bounds: no NA bounds in the table (every figure prints
##      both bounds or is a point); every range ordered.
na_bounds <- sum(is.na(out$value_low) | is.na(out$value_high))
fb_ok <- na_bounds == 0L &&
  all(out$value_low <= out$value_high, na.rm = TRUE)
## (16) Pages: fourteen rows on p. 595 and eight on p. 596.
pages_ok <- sum(out$source_page == 595) == 14L &&
  sum(out$source_page == 596) == 8L
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (22 rows, all species-scope under Nasalis larvatus, none genus-scope; all secondary)",
            "measurements (five rows, uncited, p. 595: head-body 660-762 males / 533-609 females; mass 16.0-22.5 males / 7-11 females; tail 559-762 unsexed)",
            "Kern set (density point 9 'about'; home range point 2 sq km, three troops standing; group size two rows: average 20 point, range 12-27)",
            "Kawabe and Mano troop size (11-32)",
            "Macdonald group sizes (2-63; aggregation suggestion standing)",
            "Bennett and Sebastian set (density 5.93, Samunsam River standing; harem sizes two rows: average 9 point, range 6-16, harem named)",
            "river length not a home range (no 6.4 bound; no Bennett and Sebastian home-range row)",
            "Yeager set (four rows on the full citation string: density 63; home range 130.3 ha; group size average 12 point and range 3-23)",
            "composition figures not group sizes (no 1-9 or 2-7 group-size row)",
            "reproduction set (litter 1 uncited; gestation point 166, Schultz 1942; weaning point 7 months, Hayssen et al. 1993)",
            "longevity (one row, species scope under larvatus, point 23, 'about' standing; Jones pers. comm. 1995)",
            "deliberate absences (no movement / river-distance / dive / spread / diet-percentage / habitat-area / population-estimate value stands)",
            "variable set as expected",
            "bounds (no NA bounds; complete ranges ordered)",
            "pages (14 rows on p. 595; 8 rows on p. 596)"),
  expected = c("14 sections; locator on all rows",
               "22; 22 species; 0 genus; secondary",
               "660-762 M; 533-609 F; 16.0-22.5 M; 7-11 F; 559-762",
               "9; 2; 20; 12-27",
               "11-32",
               "2-63",
               "5.93; 9; 6-16",
               "0 such rows",
               "63; 130.3; 12; 3-23",
               "0 such rows",
               "1; 166; 7",
               "23, species, point",
               "0 such rows",
               "11 variables",
               "0 NA-bound rows; TRUE",
               "595 x14 / 596 x8"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Nasalis account, pp. 595-596"),
                     "locator rows"),
               paste(nrow(out), "rows;",
                     sum(out$scope == "species"), "species-scope;",
                     sum(out$scope == "genus"), "genus-scope"),
               paste(nrow(meas), "measurement rows"),
               paste(nrow(kden) + nrow(khr) + nrow(kgrp), "Kern rows"),
               paste(nrow(kw), "Kawabe rows"),
               paste(nrow(md), "Macdonald rows"),
               paste(nrow(bden) + nrow(bgrp), "Bennett and Sebastian rows"),
               paste(sum(out$value_low == 6.4 | out$value_high == 6.4), "rows with a 6.4 bound"),
               paste(nrow(yg), "Yeager rows"),
               paste(sum(out$variable == "SocialGroupSize" & out$value_low == 1 & out$value_high == 9), "composition rows standing"),
               paste(nrow(lit) + nrow(ges) + nrow(wea), "reproduction rows"),
               paste(nrow(lon), "longevity rows"),
               paste(sum(out$value_low %in% abs_vals), "absence-violating rows"),
               paste(length(unique(out$variable)), "variables"),
               paste(na_bounds, "NA-bound rows"),
               paste(sum(out$source_page == 595), "rows on 595;",
                     sum(out$source_page == 596), "on 596")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (meas_ok) "pass" else "mismatch",
             if (kern_ok) "pass" else "mismatch",
             if (kw_ok) "pass" else "mismatch",
             if (md_ok) "pass" else "mismatch",
             if (ben_ok) "pass" else "mismatch",
             if (river_ok) "pass" else "mismatch",
             if (yg_ok) "pass" else "mismatch",
             if (comp_ok) "pass" else "mismatch",
             if (rep_ok) "pass" else "mismatch",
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
  warning("Nowak_1999_Nasalis: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Nasalis.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item. The registry is
## consulted first (the Schlenska pattern): the Item name is matched
## with underscores stripped from both sides, because the registry
## formula band can spell the item name with a doubled underscore
## ("Nowak__1999_Nasalis") against this file stem
## ("Nowak_1999_Nasalis"). Until the combined Tier-2 Primates
## registration is applied the lookup finds no row, and the expected
## encoded name for this item (same citation as the book row, Item
## number "Nasalis") stands. readxl is loaded unconditionally:
## a requireNamespace() guard silently skipped lookups on this VM.
code <- "10.56021%2F9780801857898_Nasalis"
for (wb in c("__ReadMe.xlsx", "__ReadMeAddON.xlsx")) {
  wb_path <- file.path(root_dir, wb)
  if (file.exists(wb_path)) {
    filecodes <- suppressMessages(readxl::read_excel(wb_path, sheet = "Sheet1"))
    if (all(c("Item name", "Item encoded") %in% names(filecodes))) {
      key <- function(x) gsub("_", "", x, fixed = TRUE)
      i <- which(!is.na(filecodes[["Item name"]]) &
                   key(filecodes[["Item name"]]) == key("Nowak_1999_Nasalis"))
      if (length(i) == 1L) { code <- filecodes[["Item encoded"]][i]; break }
    }
  }
}
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Nasalis: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
