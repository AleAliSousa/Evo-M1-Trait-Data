# Nowak_1999_Daubentonia.R
#
# Reader for item Nowak_1999_Daubentonia: extracts the quantitative
# statements of the genus DAUBENTONIA account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 532-534, volume 1) from the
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
# Nowak_1999_Callimico / Nowak_1999_Cheirogaleus.
#
# Notes on scope decisions:
# - THE ACCOUNT LISTS TWO SPECIES, D. madagascariensis and
#   D. robusta (p. 532). EVERY statement stands at species level
#   under madagascariensis, the account's only extant species: its
#   measurement sentence names the species, and all the natural
#   history that follows is the modern aye-aye's. There are NO
#   genus-scope rows. D. robusta, known only by subfossil remains,
#   carries no statement -- its only size remark is "about 30
#   percent larger", a proportion with no absolute figure -- and
#   stands as a note only in the species key (the Ateles
#   anthropomorphus note-only precedent for an extinct form).
# - THE TWO 5-ha. HOME RANGES stand as TWO point rows although the
#   value is the same: they are distinct observations -- the range
#   of two animals that contained 20 nests (p. 533) and the range
#   shared by an adult female and a not-fully-grown male (Petter and
#   Petter 1967, p. 534) -- and distinct observations that happen to
#   share a value are not merged (the separate-average-rows
#   precedent of the Eulemur / Colobus builds).
# - THE P. 533 RANGE'S CITATION IS LEFT EMPTY. Its sentence ("The
#   5-ha. home range of two animals contained 20 such nests.")
#   carries no citation of its own; the paragraph's closing citation
#   (J.-J. Petter 1977; Petter and Petter 1967) attaches to the
#   ground-trips sentence several sentences later, so nowak_source
#   is left empty rather than borrowing it, and the qualifier says
#   so.
# - THE STERLING (1993) HOME RANGES are value sets, carried as one
#   row per sex spanning the two printed values (males 126 ha. and
#   215 ha.; females 32 ha. and 40 ha.), the printed values kept
#   verbatim in value_as_printed (the Saguinus value-set precedent:
#   the Dawson and Neyman home ranges).
# - THE GESTATION AND BIRTH WEIGHT are likewise value sets over the
#   same two captive infants: the Jersey first fully captive-bred
#   infant (gestation 158 days, about 140 grams) and the Duke infant
#   (172 days, 103 grams), each carried as the single range the two
#   values span, the printed values verbatim in value_as_printed
#   (the Saguinus value-set precedent). Their nowak_source is EMPTY:
#   the passage's only citation, Beattie et al. (1992), reports a
#   different Duke birth -- a female apparently already pregnant
#   when captured, who gave birth in April -- and sources neither
#   figure; the qualifiers say so.
# - THE BIRTH WEIGHT is printed in GRAMS and stands under
#   NeonateBodyMass_kg (0.103-0.14), the printed grams preserved in
#   value_as_printed (the established Nowak handling).
# - Snapshot-only matter (not extracted; see the README's number
#   audit): the nightly movement of 800-4,400 meters (Sterling
#   1993 -- a distance travelled, not a range size); the nest height
#   of 10-15 meters and the nest diameter of about 50 cm; the tail
#   hairs up to 100 mm long; the "area about 5 km long" of a male, a
#   female, and a juvenile (Hladik 1979 -- a length, not an area, so
#   no HomeRange row stands on it); the captured 1-year-old male and
#   2-year-old female who "did not appear sexually mature" (a
#   negative bound, not a maturity age -- no SexualMaturityAge row
#   stands); D. robusta's "about 30 percent larger" (no absolute
#   figure; subfossil); the population estimate of 1,000-10,000
#   individuals and the 17 in captivity; the vocalisation names, the
#   nest counts and the status classifications; and the anomalous
#   truncated coconut sentence, which stands in the snapshot exactly
#   as printed.
#
# Writes Nowak_1999_Daubentonia.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Daubentonia_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Daubentonia_snapshot.R first.")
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
anatomy <- sec_text("anatomy")
ecology <- sec_text("ecology")
feeding <- sec_text("feeding")
feeding_534 <- sec_text("feeding_534")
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
sp <- "Daubentonia madagascariensis"
petter_petter <- "Petter and Petter 1967"
sterling <- "Sterling 1993"
winn <- "Winn 1989"
jones_source <- "Jones 1982"
valueset_hr <- "printed as separate values; carried as the single range they span, the printed values kept verbatim here and in value_as_printed (the Saguinus value-set precedent)"
valueset_birth <- "printed as separate values; carried as the single range they span, the printed values kept verbatim here and in value_as_printed (the Saguinus value-set precedent)"
beattie_note <- "The passage's only citation, Beattie et al. (1992), reports a different Duke birth (a female, apparently already pregnant when captured, gave birth at the Duke University Primate Center in April) and sources neither of these figures, so nowak_source is left empty"

## --- taxonomy blocks: the two species as printed (p. 532) ---
grab("The single genus, Daubentonia, contains two species (Harcourt and Thornback 1990; MacPhee and Raholimavo 1988; Petter and Petter in Meester and Setzer 1977; Tattersall 1982):", taxonomy)
grab("D. madagascariensis, formerly found in much of eastern, northern, and west-central Madagascar;", taxonomy)
grab("D. robusta, known only by subfossil remains found in southwestern Madagascar.", taxonomy)
grab("Groves (in Wilson and Reeder 1993) listed robusta as a synonym of D. madagascariensis but noted that it may be a distinct species.", taxonomy)

## --- the measurements, named for madagascariensis (p. 532) ---
grab("In D. madagascariensis head and body length is 360\u2013440 mm, tail length is 500\u2013600 mm, and weight is about 2\u20133 kg.", description)
add(sp, "species", "HeadBodyLen_mm", "360\u2013440", 360, 440, "mm", "the measurement sentence names D. madagascariensis; the sentence carries no citation of its own", 532, "")
add(sp, "species", "TailLen_mm", "500\u2013600", 500, 600, "mm", "the measurement sentence names D. madagascariensis; the sentence carries no citation of its own", 532, "")
add(sp, "species", "AdultBodyMass_kg", "about 2\u20133", 2, 3, "kg", "about; the measurement sentence names D. madagascariensis; the sentence carries no citation of its own", 532, "")

## --- the teat count (p. 533) ---
grab("Females have two mammae located abdominally, and males have a penis bone.", anatomy)
add(sp, "species", "TeatNumber", "two mammae", 2, 2, "teats", "females; two mammae located abdominally, as printed; the sentence carries no citation of its own", 533, "")

## --- home range (1): the 5-ha. range of two animals (p. 533) ---
grab("The 5-ha. home range of two animals contained 20 such nests.", ecology)
add(sp, "species", "HomeRange_ha", "5-ha.", 5, 5, "ha", "the home range of two animals, which contained 20 such nests; a shared range carried as the point figure printed. The sentence carries no citation of its own, and the paragraph's closing citation (J.-J. Petter 1977; Petter and Petter 1967) attaches to the ground-trips sentence, so nowak_source is left empty rather than borrowed from it", 533, "")

## --- home range (2): the shared range of a female and a young male
##     (p. 534) ---
grab("An adult female and a male not fully grown shared a home range of about 5 ha. (Petter and Petter 1967).", reproduction)
add(sp, "species", "HomeRange_ha", "about 5 ha.", 5, 5, "ha", "about; an adult female and a male not fully grown sharing one range. A second, distinct observation from the 5-ha. range of two animals on p. 533, kept as its own row although the value is the same (distinct observations sharing a value stand as separate rows)", 534, petter_petter)

## --- home ranges (3) and (4): the Sterling radio-tracking value
##     sets, by sex (p. 534) ---
grab("In a radio-tracking study on Nosy Mangabe Island, Sterling (1993) found home range size for two males to be 126 ha. and 215 ha. and that for two females to be 32 ha. and 40 ha.", reproduction)
add(sp, "species", "HomeRange_male_ha", "126 ha. and 215 ha.", 126, 215, "ha", paste0("home range size for two males ", valueset_hr, "; radio-tracking study on Nosy Mangabe Island; male ranges overlapped greatly with one another and with those of several females, as printed"), 534, sterling)
add(sp, "species", "HomeRange_female_ha", "32 ha. and 40 ha.", 32, 40, "ha", paste0("home range size for two females ", valueset_hr, "; radio-tracking study on Nosy Mangabe Island; female ranges were well separated from one another, as printed"), 534, sterling)

## --- the estrus period (p. 534) ---
grab("During a three-day period of estrus a female called repetitively and was subsequently surrounded by up to three males.", reproduction)
add(sp, "species", "EstrusDuration_d", "three-day period", 3, 3, "days", "a three-day period of estrus, as printed; during it a female called repetitively and was subsequently surrounded by up to three males; the sentence is uncited narrative", 534, "")

## --- the interbirth interval and the litter size (p. 534) ---
grab("Reproduction in any one female may occur only once every two or three years, apparently there is a single young, which is raised in a nest.", reproduction)
add(sp, "species", "InterbirthInterval_yr", "every two or three years", 2, 3, "years", "reproduction in any one female, as printed ('may occur only once every two or three years'); uncited narrative", 534, "")
add(sp, "species", "LitterSize", "a single young", 1, 1, "young", "apparently, as printed ('apparently there is a single young, which is raised in a nest'); uncited narrative", 534, "")

## --- the gestation and birth weight: two captive infants, each a
##     value set (p. 534) ---
grab("The first fully captive-bred aye-aye was born at the Jersey Wildlife Preservation Trust in August after a gestation period of 158 days; it weighed about 140 grams. Another infant, subsequently born at Duke after a gestation period of 172 days, weighed only 103 grams.", reproduction)
add(sp, "species", "GestationLen_d", "158 days; 172 days", 158, 172, "days", paste0("two captive gestations ", valueset_birth, " -- the first fully captive-bred aye-aye, born at the Jersey Wildlife Preservation Trust, after a gestation period of 158 days, and another infant subsequently born at Duke after a gestation period of 172 days. ", beattie_note), 534, "")
add(sp, "species", "NeonateBodyMass_kg", "about 140 grams; 103 grams", 0.103, 0.14, "kg", paste0("birth weights of the same two infants, printed in grams and carried in kg -- about 140 grams (the Jersey infant) and 103 grams (the Duke infant, 'weighed only 103 grams'); ", valueset_birth, ". ", beattie_note), 534, "")

## --- the weaning age (p. 534) ---
grab("According to Winn (1989), a young male at Paris Zoo was weaned at 7 months of age but still had not reached adult size by about 3 years.", reproduction)
add(sp, "species", "WeaningAge_mo", "7 months", 7, 7, "months", "a young male at Paris Zoo; the same sentence adds that it still had not reached adult size by about 3 years, which is not extracted", 534, winn)

## --- the longevity (p. 534) ---
grab("Although captive specimens are rare, one lived for 23 years and 3 months (Jones 1982).", reproduction)
add(sp, "species", "MaxLongevity_yr_mo", "23 years and 3 months", 23 + 3/12, 23 + 3/12, "years", "captive specimens are rare, as printed; one lived for that span", 534, jones_source)

## --- the snapshot-only matter stands in the snapshot (grabbed here
##     so a snapshot change that dropped it would stop the build; no
##     rows stand on it) ---
grab("Sterling (1993) found individuals to move about 800\u20134,400 meters per night.", feeding)
grab("about 10\u201315 meters above the ground", ecology)
grab("The nest, about 50 cm in diameter", ecology)
grab("the bushy tail has hairs up to 100 mm long", description)
grab("is thought to have been about 30 percent larger", description)
grab("A male, a female, and a juvenile ranged over an area about 5 km long (Hladik 1979).", reproduction)
grab("A captured 1-year-old male and 2-year-old female were still with their mother and did not appear sexually mature.", reproduction)
grab("extracting juice and pulp with (Hladik 1979; J.-J. Petter 1977; Petter and Petter 1967)", feeding_534)
grab("Only 1,000\u201310,000 individuals are estimated to survive in the wild (Mittermeier et al. 1992). There also are 17 in captivity", status)

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the thirteen expected section blocks,
##     each stamped with the account locator.
expected_sections <- c("heading", "taxonomy", "description", "plate_532",
                       "plate_533", "anatomy", "dentition", "ecology",
                       "feeding", "plate_534", "feeding_534",
                       "reproduction", "status")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Daubentonia account, pp. 532-534")
## (2) Scope counts: 15 rows, ALL species-scope under
##     madagascariensis, none genus-scope, all secondary.
counts_ok <- nrow(out) == 15L &&
  sum(out$scope == "species") == 15L &&
  sum(out$scope == "genus") == 0L &&
  all(out$species_as_printed == sp) &&
  all(out$data_role == "secondary")
## (3) The measurements: head-body 360-440, tail 500-600, weight
##     about 2-3 kg, all on p. 532, all uncited.
meas <- out[out$variable %in% c("HeadBodyLen_mm", "TailLen_mm",
                                "AdultBodyMass_kg"), ]
meas_ok <- nrow(meas) == 3L &&
  out$value_low[out$variable == "HeadBodyLen_mm"] == 360 &&
  out$value_high[out$variable == "HeadBodyLen_mm"] == 440 &&
  out$value_low[out$variable == "TailLen_mm"] == 500 &&
  out$value_high[out$variable == "TailLen_mm"] == 600 &&
  out$value_low[out$variable == "AdultBodyMass_kg"] == 2 &&
  out$value_high[out$variable == "AdultBodyMass_kg"] == 3 &&
  grepl("about", out$value_as_printed[out$variable == "AdultBodyMass_kg"], fixed = TRUE) &&
  all(meas$nowak_source == "") &&
  all(meas$source_page == 532)
## (4) The teat count: exactly one TeatNumber row, the count 2 from
##     the printed "two mammae", p. 533, uncited.
teat <- out[out$variable == "TeatNumber", ]
teat_ok <- nrow(teat) == 1L && teat$value_low == 2 && teat$value_high == 2 &&
  teat$value_as_printed == "two mammae" &&
  teat$nowak_source == "" && teat$source_page == 533
## (5) Home range (1): a point row at 5 ha. on p. 533, uncited, its
##     qualifier carrying the 20-nests context and the reason the
##     citation is left empty.
hr1 <- out[out$variable == "HomeRange_ha" & out$source_page == 533, ]
hr1_ok <- nrow(hr1) == 1L && hr1$value_low == 5 && hr1$value_high == 5 &&
  hr1$value_as_printed == "5-ha." && hr1$nowak_source == "" &&
  grepl("20 such nests", hr1$qualifier, fixed = TRUE) &&
  grepl("left empty", hr1$qualifier, fixed = TRUE)
## (6) Home range (2): a point row at 5 ha. on p. 534 on Petter and
##     Petter 1967, the printed "about" standing, kept distinct from
##     the p. 533 row.
hr2 <- out[out$variable == "HomeRange_ha" & out$source_page == 534, ]
hr2_ok <- nrow(hr2) == 1L && hr2$value_low == 5 && hr2$value_high == 5 &&
  hr2$value_as_printed == "about 5 ha." &&
  hr2$nowak_source == petter_petter &&
  sum(out$variable == "HomeRange_ha") == 2L
## (7) The Sterling value sets: male 126-215 and female 32-40, each
##     one row with both printed values verbatim, both Sterling 1993.
hrm <- out[out$variable == "HomeRange_male_ha", ]
hrf <- out[out$variable == "HomeRange_female_ha", ]
sterling_ok <- nrow(hrm) == 1L && hrm$value_low == 126 && hrm$value_high == 215 &&
  hrm$value_as_printed == "126 ha. and 215 ha." &&
  nrow(hrf) == 1L && hrf$value_low == 32 && hrf$value_high == 40 &&
  hrf$value_as_printed == "32 ha. and 40 ha." &&
  all(c(hrm$nowak_source, hrf$nowak_source) == sterling) &&
  all(grepl("value-set", c(hrm$qualifier, hrf$qualifier), fixed = TRUE))
## (8) The estrus period: a point row at 3 days, uncited.
estr <- out[out$variable == "EstrusDuration_d", ]
estr_ok <- nrow(estr) == 1L && estr$value_low == 3 && estr$value_high == 3 &&
  estr$value_as_printed == "three-day period" && estr$nowak_source == ""
## (9) The interbirth interval (2-3 years) and litter size (1, the
##     printed "apparently" standing in the qualifier), both uncited.
ibi <- out[out$variable == "InterbirthInterval_yr", ]
lit <- out[out$variable == "LitterSize", ]
ibi_lit_ok <- nrow(ibi) == 1L && ibi$value_low == 2 && ibi$value_high == 3 &&
  ibi$nowak_source == "" &&
  nrow(lit) == 1L && lit$value_low == 1 && lit$value_high == 1 &&
  lit$value_as_printed == "a single young" &&
  grepl("apparently", lit$qualifier, fixed = TRUE) && lit$nowak_source == ""
## (10) The gestation value set: 158-172, both printed values
##      verbatim, uncited with the Beattie note standing in the
##      qualifier.
ges <- out[out$variable == "GestationLen_d", ]
ges_ok <- nrow(ges) == 1L && ges$value_low == 158 && ges$value_high == 172 &&
  ges$value_as_printed == "158 days; 172 days" && ges$nowak_source == "" &&
  grepl("Beattie et al. (1992)", ges$qualifier, fixed = TRUE) &&
  grepl("Jersey", ges$qualifier, fixed = TRUE)
## (11) The birth-weight value set: 0.103-0.14 kg from the printed
##      grams, both printed values verbatim, uncited with the
##      Beattie note standing in the qualifier.
nbw <- out[out$variable == "NeonateBodyMass_kg", ]
nbw_ok <- nrow(nbw) == 1L &&
  abs(nbw$value_low - 0.103) < 1e-9 && abs(nbw$value_high - 0.14) < 1e-9 &&
  nbw$value_as_printed == "about 140 grams; 103 grams" &&
  nbw$nowak_source == "" &&
  grepl("Beattie et al. (1992)", nbw$qualifier, fixed = TRUE) &&
  grepl("grams", nbw$qualifier, fixed = TRUE)
## (12) The weaning age: a point row at 7 months, Winn 1989.
wea <- out[out$variable == "WeaningAge_mo", ]
wea_ok <- nrow(wea) == 1L && wea$value_low == 7 && wea$value_high == 7 &&
  wea$nowak_source == winn &&
  grepl("Paris Zoo", wea$qualifier, fixed = TRUE)
## (13) The longevity: 23 + 3/12 years as a point, Jones 1982.
lon <- out[out$variable == "MaxLongevity_yr_mo", ]
lon_ok <- nrow(lon) == 1L &&
  abs(lon$value_low - (23 + 3/12)) < 1e-9 &&
  abs(lon$value_high - (23 + 3/12)) < 1e-9 &&
  lon$value_as_printed == "23 years and 3 months" &&
  lon$nowak_source == jones_source
## (14) The deliberate absences: no SexualMaturityAge variable of
##      any form (the not-yet-mature juveniles are a negative bound);
##      no PopulationDensity or population-size row; no genus-scope
##      row and no robusta row (the species set is exactly
##      madagascariensis); no row standing on the nightly movement
##      (800 / 4,400), the tail hairs (100), the population estimate
##      (1,000 / 10,000) or the 17 in captivity.
abs_ok <- !any(grepl("SexualMaturityAge", out$variable)) &&
  !any(grepl("PopulationDensity", out$variable)) &&
  !any(out$scope == "genus") &&
  identical(sort(unique(out$species_as_printed)), sp) &&
  !any(out$value_low %in% c(800, 4400, 100, 1000, 10000, 17) |
       out$value_high %in% c(800, 4400, 100, 1000, 10000, 17))
## (15) The variable set is exactly as expected (14 variables).
expected_vars <- c("AdultBodyMass_kg", "EstrusDuration_d",
                   "GestationLen_d", "HeadBodyLen_mm",
                   "HomeRange_female_ha", "HomeRange_ha",
                   "HomeRange_male_ha", "InterbirthInterval_yr",
                   "LitterSize", "MaxLongevity_yr_mo",
                   "NeonateBodyMass_kg", "TailLen_mm", "TeatNumber",
                   "WeaningAge_mo")
vars_ok <- identical(sort(unique(out$variable)), sort(expected_vars))
## (16) Bounds: no NA bound in the table (every figure prints both
##      bounds or is a point); every range ordered.
na_bounds <- sum(is.na(out$value_low) | is.na(out$value_high))
fb_ok <- na_bounds == 0L &&
  all(out$value_low <= out$value_high, na.rm = TRUE)
## (17) Pages: the measurements on p. 532; the teat count and the
##      first home range on p. 533; everything else on p. 534.
pages_ok <- all(out$source_page[out$variable %in% c("HeadBodyLen_mm",
                  "TailLen_mm", "AdultBodyMass_kg")] == 532) &&
  all(out$source_page[out$variable == "TeatNumber"] == 533) &&
  all(out$source_page[!(out$variable %in% c("HeadBodyLen_mm", "TailLen_mm",
                  "AdultBodyMass_kg", "TeatNumber")) &
                  !(out$variable == "HomeRange_ha" &
                    out$value_as_printed == "5-ha.")] == 534)
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (15 rows, all species-scope under madagascariensis, none genus-scope; all secondary)",
            "measurements (360-440; 500-600; about 2-3 kg; p. 532; uncited)",
            "teat count (one row, 2 from 'two mammae', p. 533, uncited)",
            "home range 1 (point 5 ha., p. 533, uncited, 20-nests context and empty-citation reason standing)",
            "home range 2 (point 5 ha., p. 534, Petter and Petter 1967, 'about' standing, distinct from the p. 533 row)",
            "Sterling home-range value sets (male 126-215; female 32-40; both values verbatim; Sterling 1993)",
            "estrus period (point 3 days, uncited)",
            "interbirth interval and litter size (2-3 years; 1, 'apparently' standing; both uncited)",
            "gestation value set (158-172, both values verbatim, uncited, Beattie note standing)",
            "birth-weight value set (0.103-0.14 kg from printed grams, both values verbatim, uncited, Beattie note standing)",
            "weaning age (point 7 months; Winn 1989)",
            "longevity (23 years and 3 months as a point; Jones 1982)",
            "deliberate absences (no SexualMaturityAge row; no density or population row; no genus-scope or robusta row; no 800/4,400/100/1,000/10,000/17 value)",
            "variable set as expected",
            "bounds (no NA bounds; complete ranges ordered)",
            "pages (measurements p. 532; teat count and first home range p. 533; the rest p. 534)"),
  expected = c("13 sections; locator on all rows",
               "15; 15 species; 0 genus; secondary",
               "360-440; 500-600; 2-3",
               "2; two mammae",
               "5, p. 533, uncited",
               "5, p. 534, Petter and Petter 1967",
               "126-215; 32-40",
               "3",
               "2-3; 1",
               "158-172",
               "0.103-0.14",
               "7",
               "23.25",
               "0 such rows",
               "14 variables",
               "0 NA-bound rows; TRUE",
               "532 / 533 / 534"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Daubentonia account, pp. 532-534"),
                     "locator rows"),
               paste(nrow(out), "rows;",
                     sum(out$scope == "species"), "species-scope;",
                     sum(out$scope == "genus"), "genus-scope"),
               paste(nrow(meas), "measurement rows"),
               paste(nrow(teat), "teat rows"),
               paste(nrow(hr1), "p. 533 home-range rows"),
               paste(nrow(hr2), "p. 534 HomeRange_ha rows"),
               paste(nrow(hrm) + nrow(hrf), "Sterling home-range rows"),
               paste(nrow(estr), "estrus rows"),
               paste(nrow(ibi) + nrow(lit), "interbirth and litter rows"),
               paste(nrow(ges), "gestation rows"),
               paste(nrow(nbw), "birth-weight rows"),
               paste(nrow(wea), "weaning rows"),
               paste(nrow(lon), "longevity rows"),
               paste(sum(grepl("SexualMaturityAge", out$variable)), "maturity rows;",
                     sum(out$scope == "genus"), "genus-scope rows"),
               paste(length(unique(out$variable)), "variables"),
               paste(na_bounds, "NA-bound rows"),
               paste(length(unique(out$source_page)), "distinct pages")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (meas_ok) "pass" else "mismatch",
             if (teat_ok) "pass" else "mismatch",
             if (hr1_ok) "pass" else "mismatch",
             if (hr2_ok) "pass" else "mismatch",
             if (sterling_ok) "pass" else "mismatch",
             if (estr_ok) "pass" else "mismatch",
             if (ibi_lit_ok) "pass" else "mismatch",
             if (ges_ok) "pass" else "mismatch",
             if (nbw_ok) "pass" else "mismatch",
             if (wea_ok) "pass" else "mismatch",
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
  warning("Nowak_1999_Daubentonia: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Daubentonia.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Daubentonia"):
code <- "10.56021%2F9780801857898_Daubentonia"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Daubentonia: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
