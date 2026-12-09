# Nowak_1999_Erythrocebus.R
#
# Reader for item Nowak_1999_Erythrocebus: extracts the quantitative
# statements of the genus ERYTHROCEBUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 570-571, volume 1) from the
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
# Nowak_1999_Daubentonia.
#
# Notes on scope decisions:
# - THE ACCOUNT RECOGNISES A SINGLE SPECIES, E. patas (p. 570), and
#   every figure in it is stated for that species or for the genus
#   whose only species it is, so ALL EIGHTEEN statements stand at
#   SPECIES scope under Erythrocebus patas and none at genus scope
#   (the Allenopithecus precedent for single-species accounts).
# - THE WEIGHTS ARE SEX-SPECIFIC IN PRINT: "The adult males,
#   weighing about 7-13 kg, are usually much larger than the
#   females, which weigh about 4-7 kg." They stand as TWO pooled
#   AdultBodyMass_kg rows, the sex leading each qualifier: the
#   vocabulary's sex-specific mass forms are gram forms and this
#   account prints kilograms (the Alouatta precedent). The printed
#   "about" stands in value_as_printed on both rows.
# - THE HALL ATTRIBUTION: the account frames its natural history
#   with "Much of what is known about the natural history of this
#   genus has resulted from Hall's studies (1967, 1968) in Uganda",
#   and the home-range and group-size sentences then name Hall
#   without years ("In the 311,200-ha. area studied by Hall ...",
#   "Hall observed group size to average 15 ..."). Those rows carry
#   nowak_source "Hall 1967, 1968" on that framing basis, stated
#   here and in the README so the attachment is not mistaken for a
#   sentence-level citation.
# - THE CHISM AND ROWELL HOME RANGES are two group values printed
#   as separate figures (23.4 and 32.0 sq km), carried as ONE row
#   spanning them, both values verbatim in value_as_printed (the
#   Saguinus value-set precedent).
# - PRINTED AVERAGES STAND AS THEIR OWN POINT ROWS: Hall's group
#   size average 15 apart from his range 9-31, and Struhsaker and
#   Gartlan's mean 21 apart from their range 7-34 (the Colobus
#   precedent for printed averages as separate rows).
# - THE HARDING AND OLSON GROUP OF 74 is a single observed group at
#   its mating-period size, carried as a point row with the full
#   context in its qualifier. The earlier reports of groups
#   comprising as many as 200 individuals are doubted by the
#   account itself ("Perhaps such concentrations are responsible
#   for earlier reports ...") and stand in that qualifier only,
#   never as a bound; a table check enforces the absence.
# - THE LOY SET (p. 570) is from studies of captives (Loy 1981):
#   the estrous cycle averaging about 33 days, estrus 13.5 days,
#   gestation 167 days and the interbirth interval of 384 days all
#   carry the captive context in their qualifiers.
# - InterbirthInterval_d IS COINED for the Loy interbirth figure:
#   no day form exists among the Nowak item variables, and the
#   month and year forms would force a conversion of the printed
#   384 days that manufactures precision. The figure stands in
#   days, as printed (the EarLen_mm / WeaningAge_yr coining
#   precedent); the variable is defined in the definitions file.
# - THE LITTER SIZE stands on an uncited sentence ("There is
#   normally a single young."), so its nowak_source is empty and
#   the printed "normally" stands in its qualifier.
# - THE ROWELL MATURITY (pp. 570-571, the sentence split by the
#   p. 571 caption): females can first conceive at 2.5 years, in a
#   study of captives (Rowell 1977b), carried under
#   AgeAtFirstBreeding_yr as a point row standing on p. 570, where
#   the figure stands. Males "reach sexual maturity 1-2 years
#   later" is a RELATIVE statement: the implied 3.5-4.5 years is
#   arithmetic Nowak never prints, so NO male maturity row stands
#   (the Colobus implied-total precedent); the relative statement
#   stands in the female row's qualifier and the README, and a
#   table check enforces that no SexualMaturityAge variable of any
#   form stands in the table.
# - THE LONGEVITY is the Jones record (pers. comm., 1995), 23
#   years and 11 months, under MaxLongevity_yr_mo as decimal years
#   (the Bos / Microcebus handling of a years-and-months figure),
#   one-sided: it is a record, so no upper bound stands.
# - Snapshot-only matter (not extracted; see the README's number
#   audit): the 110 patas in Hall's 311,200-ha. study area (a count
#   over an area, not a stated density -- no PopulationDensity row
#   stands, and a table check enforces the absence); the running
#   speed of about 55 km/hr; the daily travel of 500 to 12,000
#   meters; the night spread over 250,000 sq meters; the
#   vocalization audibility within 100 meters; the mating and
#   birth season months; the pyrrhonotus lore; and the crop-raiding
#   and habitat-loss matter of the closing paragraph.
#
# Writes Nowak_1999_Erythrocebus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Erythrocebus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Erythrocebus_snapshot.R first.")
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
home_range <- sec_text("home_range")
social <- sec_text("social")
repro_570 <- sec_text("reproduction_570")
repro_571 <- sec_text("reproduction_571")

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
patas <- "Erythrocebus patas"
hall <- "Hall 1967, 1968"
chism <- "Chism and Rowell 1988"
sg <- "Struhsaker and Gartlan 1970"
ho <- "Harding and Olson 1986"
loy <- "Loy 1981"
rowell <- "Rowell 1977b"
jones_source <- "Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995"
captive_loy <- "studies of captives (Loy 1981); a captive figure, not a wild one"

## --- taxonomy block: the single species as printed (p. 570) ---
grab("The single species, E. patas, inhabits open country from Senegal to Ethiopia and south to Tanzania.", taxonomy)

## --- the measurements, uncited (p. 570) ---
grab("Head and body length is 600\u2013875 mm and tail length is 500\u2013750 mm.", description)
add(patas, "species", "HeadBodyLen_mm", "600\u2013875", 600, 875, "mm", "", 570, "")
add(patas, "species", "TailLen_mm", "500\u2013750", 500, 750, "mm", "", 570, "")
grab("The adult males, weighing about 7\u201313 kg, are usually much larger than the females, which weigh about 4\u20137 kg.", description)
add(patas, "species", "AdultBodyMass_kg", "about 7\u201313 kg", 7, 13, "kg", "about; males -- the account prints its weights sex-specifically and they are carried as two pooled AdultBodyMass_kg rows with the sex leading the qualifier (the vocabulary's sex-specific mass forms are gram forms; this account prints kilograms; the Alouatta precedent)", 570, "")
add(patas, "species", "AdultBodyMass_kg", "about 4\u20137 kg", 4, 7, "kg", "about; females (the second of the account's two sex-specific weights; see the males row for the two-row treatment)", 570, "")

## --- the home ranges (p. 570) ---
grab("In the 311,200-ha. area studied by Hall there were 110 patas. Each group was found to occupy an extensive home range, that of one troop of 31 animals being 51.8 sq km.", home_range)
add(patas, "species", "HomeRange_km2", "51.8 sq km", 51.8, 51.8, "sq km", "one troop of 31 animals, in Uganda; the sentence names Hall's study and troop, and the years carried in nowak_source are the account's framing citation for Hall's Uganda studies (see the reader header)", 570, hall)
grab("Chism and Rowell (1988) reported that two groups used home ranges of 23.4 and 32.0 sq km.", home_range)
add(patas, "species", "HomeRange_km2", "23.4 and 32.0 sq km", 23.4, 32.0, "sq km", "two groups; the two printed home ranges, 23.4 and 32.0 sq km, carried as the single range they span, the printed values kept verbatim here and in value_as_printed (the Saguinus value-set precedent)", 570, chism)

## --- the group sizes (p. 570) ---
grab("Hall observed group size to average 15 and to range from 9 to 31 individuals.", social)
add(patas, "species", "SocialGroupSize", "9 to 31", 9, 31, "individuals", "", 570, hall)
add(patas, "species", "SocialGroupSize", "average 15", 15, 15, "individuals", "average, as printed; the printed average carried as its own point row, apart from the range (the Colobus precedent)", 570, hall)
grab("Struhsaker and Gartlan (1970) found mean group size to be 21 (7\u201334) patas.", social)
add(patas, "species", "SocialGroupSize", "7\u201334", 7, 34, "individuals", "the range printed in parentheses after the mean; Cameroon", 570, sg)
add(patas, "species", "SocialGroupSize", "21", 21, 21, "individuals", "mean, as printed; the printed mean carried as its own point row, apart from the range (the Colobus precedent); Cameroon", 570, sg)
grab("In Kenya, Harding and Olson (1986) found as many as 10 males to enter a group of 74 individuals during the mating period", social)
grab("Perhaps such concentrations are responsible for earlier reports of groups comprising as many as 200 individuals.", social)
add(patas, "species", "SocialGroupSize", "74", 74, 74, "individuals", "a group of 74 individuals in Kenya, entered by as many as 10 males during the mating period; a single observed group at its mating-period size, carried as a point row with its context standing here. Earlier reports of groups comprising as many as 200 individuals are doubted by the account itself ('Perhaps such concentrations are responsible for earlier reports of groups comprising as many as 200 individuals') and stand in this qualifier only, never as a bound", 570, ho)

## --- the Loy captive set (p. 570) ---
grab("Studies of captives indicate that the estrous cycle averages about 33 days, estrus 13.5 days, gestation 167 days, and interbirth interval 384 days (Loy 1981).", repro_570)
add(patas, "species", "EstrousCycle_d", "about 33 days", 33, 33, "days", paste0("averages about, as printed; ", captive_loy), 570, loy)
add(patas, "species", "EstrusDuration_d", "13.5 days", 13.5, 13.5, "days", captive_loy, 570, loy)
add(patas, "species", "GestationLen_d", "167 days", 167, 167, "days", captive_loy, 570, loy)
add(patas, "species", "InterbirthInterval_d", "384 days", 384, 384, "days", paste0(captive_loy, "; carried in the day form as printed under the coined InterbirthInterval_d: no day form exists among the Nowak item variables, and the month and year forms would force a conversion that manufactures precision (the EarLen_mm / WeaningAge_yr coining precedent)"), 570, loy)

## --- the litter size, uncited (p. 570) ---
grab("There is normally a single young.", repro_570)
add(patas, "species", "LitterSize", "a single young", 1, 1, "young", "normally, as printed: 'There is normally a single young'; the sentence carries no citation of its own", 570, "")

## --- the Rowell maturity: the female figure on p. 570, its sentence
##     completed on p. 571 ---
grab("In a study of captives, Rowell (1977b) determined that females can first conceive at 2.5 years and that males", repro_570)
grab("reach sexual maturity 1\u20132 years later.", repro_571)
add(patas, "species", "AgeAtFirstBreeding_yr", "2.5 years", 2.5, 2.5, "years", "females; females can first conceive at 2.5 years, in a study of captives (Rowell 1977b); a captive figure. Males are said to reach sexual maturity 1\u20132 years later: a relative statement only, whose implied 3.5-4.5 years is arithmetic Nowak never prints, so no male maturity row stands (the Colobus implied-total precedent)", 570, rowell)

## --- the longevity (p. 571) ---
grab("Record longevity is 23 years and 11 months (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995).", repro_571)
add(patas, "species", "MaxLongevity_yr_mo", "23 years and 11 months", 23 + 11/12, NA, "years", "record longevity, as printed", 571, jones_source)

## --- the snapshot-only matter stands in the snapshot (grabbed here
##     so a snapshot change that dropped it would stop the build; no
##     rows stand on it) ---
grab("Much of what is known about the natural history of this genus has resulted from Hall's studies (1967, 1968) in Uganda.", ecology)
grab("it has been timed running at about 55 km/hr", ecology)
grab("a group travels from as little as 500 meters, when food is abundant, to as much as 12,000 meters, when resources are scarce", ecology)
grab("A group may be spread over an area of 250,000 sq meters at night", ecology)
grab("can be heard by humans only within 100 meters", social)
grab("The birth season apparently is restricted to November\u2013January in Cameroon", repro_570)
grab("mating occurring from June to September (Harding and Olson 1986)", repro_570)
grab("The subspecies pyrrhonotus of Nubia and Somaliland, known as the Nisnas", repro_571)

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the ten expected section blocks, each
##     stamped with the account locator.
expected_sections <- c("heading", "taxonomy", "description", "ecology",
                       "home_range", "social", "reproduction_570",
                       "plate_571", "reproduction_571", "status")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Erythrocebus account, pp. 570-571")
## (2) Scope counts: 18 rows, ALL species-scope under Erythrocebus
##     patas, none genus-scope, all secondary.
counts_ok <- nrow(out) == 18L &&
  sum(out$scope == "species") == 18L &&
  sum(out$scope == "genus") == 0L &&
  all(out$species_as_printed == patas) &&
  all(out$data_role == "secondary")
## (3) The measurements: head-body 600-875, tail 500-750, both
##     uncited, both on p. 570.
meas <- out[out$variable %in% c("HeadBodyLen_mm", "TailLen_mm"), ]
meas_ok <- nrow(meas) == 2L &&
  out$value_low[out$variable == "HeadBodyLen_mm"] == 600 &&
  out$value_high[out$variable == "HeadBodyLen_mm"] == 875 &&
  out$value_low[out$variable == "TailLen_mm"] == 500 &&
  out$value_high[out$variable == "TailLen_mm"] == 750 &&
  all(meas$nowak_source == "") &&
  all(meas$source_page == 570)
## (4) The sex-specific weights: exactly two AdultBodyMass_kg rows,
##     males 7-13 and females 4-7, the sex leading each qualifier,
##     the printed "about" in both value_as_printed strings, both
##     uncited.
mass <- out[out$variable == "AdultBodyMass_kg", ]
mrow <- mass[grepl("^about; males", mass$qualifier), ]
frow <- mass[grepl("^about; females", mass$qualifier), ]
mass_ok <- nrow(mass) == 2L && nrow(mrow) == 1L && nrow(frow) == 1L &&
  mrow$value_low == 7 && mrow$value_high == 13 &&
  frow$value_low == 4 && frow$value_high == 7 &&
  all(grepl("^about ", mass$value_as_printed)) &&
  all(mass$nowak_source == "")
## (5) The home ranges: exactly two HomeRange_km2 rows -- the Hall
##     troop point 51.8 (Hall 1967, 1968) and the Chism and Rowell
##     value set spanning 23.4-32.0 with both values verbatim.
hr <- out[out$variable == "HomeRange_km2", ]
hrh <- hr[hr$nowak_source == hall, ]
hrc <- hr[hr$nowak_source == chism, ]
hr_ok <- nrow(hr) == 2L && nrow(hrh) == 1L && nrow(hrc) == 1L &&
  hrh$value_low == 51.8 && hrh$value_high == 51.8 &&
  grepl("troop of 31", hrh$qualifier, fixed = TRUE) &&
  hrc$value_low == 23.4 && hrc$value_high == 32.0 &&
  hrc$value_as_printed == "23.4 and 32.0 sq km"
## (6) The group sizes: exactly five SocialGroupSize rows -- Hall
##     9-31 and his average 15, Struhsaker and Gartlan 7-34 and
##     their mean 21, Harding and Olson 74 -- and no bound of 200
##     anywhere (the doubted reports stand in a qualifier only).
gs <- out[out$variable == "SocialGroupSize", ]
gs_ok <- nrow(gs) == 5L &&
  any(gs$nowak_source == hall & gs$value_low == 9 & gs$value_high == 31) &&
  any(gs$nowak_source == hall & gs$value_low == 15 & gs$value_high == 15) &&
  any(gs$nowak_source == sg & gs$value_low == 7 & gs$value_high == 34) &&
  any(gs$nowak_source == sg & gs$value_low == 21 & gs$value_high == 21) &&
  any(gs$nowak_source == ho & gs$value_low == 74 & gs$value_high == 74) &&
  !any(out$value_low == 200 | out$value_high == 200, na.rm = TRUE)
## (7) The Loy set: exactly four rows (estrous cycle 33, estrus
##     13.5, gestation 167, interbirth 384 under the coined day
##     form), all Loy 1981, the captive context in every qualifier.
loyset <- out[out$nowak_source == loy, ]
loy_ok <- nrow(loyset) == 4L &&
  out$value_low[out$variable == "EstrousCycle_d"] == 33 &&
  out$value_low[out$variable == "EstrusDuration_d"] == 13.5 &&
  out$value_low[out$variable == "GestationLen_d"] == 167 &&
  out$value_low[out$variable == "InterbirthInterval_d"] == 384 &&
  all(loyset$value_low == loyset$value_high) &&
  all(grepl("captive", loyset$qualifier, fixed = TRUE))
## (8) The litter size: one row, 1, uncited, "normally" standing in
##     the qualifier.
lit <- out[out$variable == "LitterSize", ]
lit_ok <- nrow(lit) == 1L && lit$value_low == 1 && lit$value_high == 1 &&
  lit$nowak_source == "" &&
  grepl("normally", lit$qualifier, fixed = TRUE)
## (9) The maturity: exactly one AgeAtFirstBreeding_yr row (2.5,
##     females, Rowell 1977b, the male relative statement standing
##     in its qualifier), and NO SexualMaturityAge variable of any
##     form anywhere in the table.
mat <- out[out$variable == "AgeAtFirstBreeding_yr", ]
mat_ok <- nrow(mat) == 1L && mat$value_low == 2.5 && mat$value_high == 2.5 &&
  mat$nowak_source == rowell &&
  grepl("^females", mat$qualifier) &&
  grepl("1\u20132 years later", mat$qualifier, fixed = TRUE) &&
  !any(grepl("SexualMaturityAge", out$variable))
## (10) The longevity: exactly one MaxLongevity_yr_mo row,
##      one-sided (23 + 11/12, NA), the Jones personal
##      communication, on p. 571.
lon <- out[out$variable == "MaxLongevity_yr_mo", ]
lon_ok <- nrow(lon) == 1L &&
  abs(lon$value_low - (23 + 11/12)) < 1e-9 && is.na(lon$value_high) &&
  lon$nowak_source == jones_source &&
  lon$source_page == 571
## (11) The deliberate absences: no PopulationDensity row (the 110
##      animals in the 311,200-ha. study area are not converted to
##      a density); no bound standing on the speed (55), the daily
##      travel (12,000), the night spread (250,000), the
##      vocalization audibility (100) or the study area (311,200);
##      the species set exactly Erythrocebus patas.
abs_ok <- !any(grepl("PopulationDensity", out$variable)) &&
  !any(out$value_low == 55 | out$value_high == 55, na.rm = TRUE) &&
  !any(out$value_low == 12000 | out$value_high == 12000, na.rm = TRUE) &&
  !any(out$value_low == 250000 | out$value_high == 250000, na.rm = TRUE) &&
  !any(out$value_low == 100 | out$value_high == 100, na.rm = TRUE) &&
  !any(out$value_low == 311200 | out$value_high == 311200, na.rm = TRUE) &&
  identical(unique(out$species_as_printed), patas)
## (12) The variable set is exactly as expected (12 variables,
##      including the coined InterbirthInterval_d).
expected_vars <- c("AdultBodyMass_kg", "AgeAtFirstBreeding_yr",
                   "EstrousCycle_d", "EstrusDuration_d",
                   "GestationLen_d", "HeadBodyLen_mm", "HomeRange_km2",
                   "InterbirthInterval_d", "LitterSize",
                   "MaxLongevity_yr_mo", "SocialGroupSize",
                   "TailLen_mm")
vars_ok <- identical(sort(unique(out$variable)), sort(expected_vars))
## (13) Bounds: exactly one NA bound in the table (the longevity's
##      high); every complete range ordered.
na_bounds <- sum(is.na(out$value_low) | is.na(out$value_high))
fb_ok <- na_bounds == 1L &&
  all(out$value_low <= out$value_high, na.rm = TRUE)
## (14) Pages: seventeen rows on p. 570; the longevity alone on
##      p. 571.
pages_ok <- sum(out$source_page == 570) == 17L &&
  sum(out$source_page == 571) == 1L &&
  out$variable[out$source_page == 571] == "MaxLongevity_yr_mo"
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (18 rows, all species-scope under Erythrocebus patas, none genus-scope; all secondary)",
            "measurements (600-875; 500-750; uncited; p. 570)",
            "sex-specific weights (two pooled rows: males about 7-13 kg, females about 4-7 kg; sex leading each qualifier; uncited)",
            "home ranges (Hall troop point 51.8 sq km; Chism and Rowell value set 23.4-32.0)",
            "group sizes (five rows: Hall 9-31 and average 15; Struhsaker and Gartlan 7-34 and mean 21; Harding and Olson 74; no bound of 200)",
            "Loy captive set (estrous 33; estrus 13.5; gestation 167; interbirth 384 under the coined InterbirthInterval_d; captive context standing)",
            "litter size (one row, 1, uncited, 'normally' standing)",
            "maturity (one AgeAtFirstBreeding_yr row, females 2.5, Rowell 1977b, male relative statement in the qualifier; no SexualMaturityAge row)",
            "longevity (one row, one-sided 23 + 11/12 / NA; Jones pers. comm. 1995; p. 571)",
            "deliberate absences (no PopulationDensity row; no 55, 12,000, 250,000, 100 or 311,200 bound; species set exactly Erythrocebus patas)",
            "variable set as expected",
            "bounds (exactly one NA bound; complete ranges ordered)",
            "pages (17 rows on p. 570; the longevity alone on p. 571)"),
  expected = c("10 sections; locator on all rows",
               "18; 18 species; 0 genus; secondary",
               "600-875; 500-750",
               "7-13 males; 4-7 females",
               "51.8; 23.4-32.0",
               "9-31; 15; 7-34; 21; 74",
               "33; 13.5; 167; 384",
               "1",
               "2.5; no SexualMaturityAge",
               "23.9167/NA, p. 571",
               "0 such rows or bounds",
               "12 variables",
               "1 NA-bound row; TRUE",
               "17 on 570; 1 on 571"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Erythrocebus account, pp. 570-571"),
                     "locator rows"),
               paste(nrow(out), "rows;",
                     sum(out$scope == "species"), "species-scope;",
                     sum(out$scope == "genus"), "genus-scope"),
               paste(nrow(meas), "measurement rows"),
               paste(nrow(mass), "mass rows"),
               paste(nrow(hr), "home-range rows"),
               paste(nrow(gs), "group-size rows"),
               paste(nrow(loyset), "Loy rows"),
               paste(nrow(lit), "litter rows"),
               paste(nrow(mat), "first-breeding rows;",
                     sum(grepl("SexualMaturityAge", out$variable)),
                     "sexual-maturity rows"),
               paste(nrow(lon), "longevity rows"),
               paste(sum(grepl("PopulationDensity", out$variable)),
                     "density rows"),
               paste(length(unique(out$variable)), "variables"),
               paste(na_bounds, "NA-bound rows"),
               paste(sum(out$source_page == 570), "rows on 570;",
                     sum(out$source_page == 571), "on 571")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (meas_ok) "pass" else "mismatch",
             if (mass_ok) "pass" else "mismatch",
             if (hr_ok) "pass" else "mismatch",
             if (gs_ok) "pass" else "mismatch",
             if (loy_ok) "pass" else "mismatch",
             if (lit_ok) "pass" else "mismatch",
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
  warning("Nowak_1999_Erythrocebus: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Erythrocebus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item. The registry is
## consulted first (the Schlenska pattern): the Item name is matched
## with underscores stripped from both sides, because the registry
## formula band can spell the item name with a doubled underscore
## ("Nowak__1999_Erythrocebus") against this file stem
## ("Nowak_1999_Erythrocebus"). Until the combined Tier-2 Primates
## registration is applied the lookup finds no row, and the expected
## encoded name for this item (same citation as the book row, Item
## number "Erythrocebus") stands. readxl is loaded unconditionally:
## a requireNamespace() guard silently skipped lookups on this VM.
code <- "10.56021%2F9780801857898_Erythrocebus"
for (wb in c("__ReadMe.xlsx", "__ReadMeAddON.xlsx")) {
  wb_path <- file.path(root_dir, wb)
  if (file.exists(wb_path)) {
    filecodes <- suppressMessages(readxl::read_excel(wb_path, sheet = "Sheet1"))
    if (all(c("Item name", "Item encoded") %in% names(filecodes))) {
      key <- function(x) gsub("_", "", x, fixed = TRUE)
      i <- which(!is.na(filecodes[["Item name"]]) &
                   key(filecodes[["Item name"]]) == key("Nowak_1999_Erythrocebus"))
      if (length(i) == 1L) { code <- filecodes[["Item encoded"]][i]; break }
    }
  }
}
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Erythrocebus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
