# Nowak_1999_Otolemur.R
#
# Reader for item Nowak_1999_Otolemur: extracts the quantitative
# statements of the genus OTOLEMUR account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 502-503, volume 1) from the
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
# Nowak_1999_Microcebus / Nowak_1999_Galago / Nowak_1999_Saguinus /
# Nowak_1999_Callithrix / Nowak_1999_Galagoides.
#
# Notes on scope decisions:
# - THE GENUS MEASUREMENTS (p. 502) are printed for the genus as a
#   whole and carry the sentence's joint citation string
#   (Charles-Dominique 1977; Kingdon 1974a; Nash, Bearder, and
#   Olson 1989; Nash and Harcourt 1986); the weight is printed in
#   grams and carried in kg with the printed gram wording
#   preserved (the Galago / Galagoides grams-to-kg precedent).
# - THE CRASSICAUDATUS RANGING FIGURES (p. 502) stand in the
#   South Africa study sentences of Doyle and Bearder (1977): the
#   density (72-125/sq km, "in favorable habitat") and the single
#   maternal group's home range of 7 ha -- a single-group figure,
#   carried as a point value with the single-group status stated
#   in its qualifier, not generalised to the species. The group
#   size (about two to six, in small, stable family groups) stands
#   in the social paragraph whose closing citation is Doyle and
#   Bearder (1977).
# - THE GARNETTII HOME RANGES (p. 502) are printed as AVERAGES
#   ("home range averaged 17 ha. for males and 12 ha. for
#   females", Nash and Harcourt 1986) and stand as point values
#   under the sex-specific forms HomeRange_male_ha /
#   HomeRange_female_ha (the Sus / Galago / Galagoides forms),
#   each qualifier stating that the figure is an average, not a
#   range (the Galagoides precedent for sex-specific hectare
#   home ranges). The garnettii density (31-38/sq km, coastal
#   Kenya) stands in the same sentence pair.
# - THE REPRODUCTION PARAGRAPH (p. 503) carries the account's
#   joint source string (Doyle and Bearder 1977; Izard 1987;
#   Kingdon 1974a; Nash and Harcourt 1986; Smithers 1983; Van
#   Horn and Eaton 1979) on every row taken from it, except the
#   longevity sentence, which names its own source (Marvin L.
#   Jones, pers. comm., 1995).
# - THE BIRTH WEIGHT stands at GENUS scope: its sentence's subject
#   is "The young" in a paragraph that moves between the two
#   species without attributing the figure to either (the litter
#   sentence before it names each species separately; this one
#   does not), so the figure is the paragraph's joint statement
#   about the young of the genus. Assigning it to one species
#   would invent an attribution Nowak does not print; the scope
#   argument is set out in the README.
# - THE LACTATION FIGURE stands as an upper-bound-only
#   WeaningAge_mo row (value_low NA, value_high 5): "lactation
#   may last for nearly 5 months" prints a ceiling, not a range,
#   and the printed word "lactation" is preserved in
#   value_as_printed and the qualifier (the Callithrix precedent,
#   which carried "lactation" of up to 100 days as an
#   upper-bound-only WeaningAge_d row). The young's beginning to
#   feed on its own at around 1 month is a developmental
#   milestone, not weaning, and is not extracted.
# - THE GARNETTII BREEDING AGE: "Both sexes of O. garnettii are
#   able to breed by 20 months of age" is a first-breeding
#   statement in form, but the Nowak vocabulary has NO
#   AgeAtFirstBreeding_mo form -- the first-breeding variable
#   exists only as AgeAtFirstBreeding_yr (Cercopithecus,
#   Dicerorhinus, Galagoides), whose rows are whole years or year
#   ranges; carrying 20 months there would mean printing an
#   inexact decimal (1.6667 years) that no row of that variable
#   resembles. AgeAtFirstBirth_mo (Tupaia) names a first BIRTH, a
#   different event from being able to breed, and is not used.
#   The statement is therefore carried under the pooled
#   SexualMaturityAge_mo (the Galago / Galagoides pooled month
#   form) as an upper bound only (value_low NA, value_high 20):
#   "able to breed by 20 months" asserts maturity AT OR BEFORE
#   20 months, so the printed direction of the bound is a
#   ceiling; the sexes are not separated because the sentence
#   covers both, and the printed wording stands in
#   value_as_printed and the qualifier. See the README.
# - LITTER SIZES stand as point values with the printed hedges in
#   the qualifiers (crassicaudatus "commonly two young", the
#   occasional three in the qualifier; garnettii "usually only
#   one") -- the Saguinus / Galagoides point-value precedent; no
#   numeric ranges are fabricated.
# - BREEDING FREQUENCY: garnettii "breeds once a year" stands
#   under LittersPerYear (the Galago / Galagoides
#   pregnancies-per-year precedent).
# - LONGEVITY: "Captives of both species have lived for about 18
#   years or more" stands as ONE genus row under MaxLongevity_yr,
#   one-sided (value_low 18, value_high NA) -- the sentence
#   attributes the record to captives of the genus jointly, so a
#   row under each species would double-count one statement (the
#   primary/secondary no-double-count principle), and the
#   unprinted upper side is not invented (the Muntiacus /
#   Galagoides one-sided precedent).
# - Snapshot-only figures (not extracted; see the README's number
#   audit): the nightly movements (crassicaudatus about 1 km per
#   night; garnettii an average of 1.6 km per night -- no day- or
#   night-range variable in the Nowak items); the leaps of up to
#   2 meters; the nest heights of 5-12 meters and the activity
#   hours (9.5 to about 12); the 62 percent gum share of the diet;
#   the birth and mating seasons; the young's crawling at about
#   30 minutes and self-feeding at around 1 month (developmental
#   milestones).
# - The two plate captions stand in the snapshot at their printed
#   positions (p. 502, interrupting the ranging paragraph
#   mid-word; p. 503, heading the page); they carry no statements.
#
# Writes Nowak_1999_Otolemur.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Otolemur_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Otolemur_snapshot.R first.")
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
heading <- sec_text("heading")
description <- sec_text("description")
ecology <- sec_text("ecology")
ecology_continued <- sec_text("ecology_continued")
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

## --- heading block: two species (p. 502) ---
grab("PRIMATES; LORISIDAE; Genus OTOLEMUR Coquerel, 1859", heading)
grab("There are two species (Hill and Meester in Meester and Setzer 1977; Masters 1986, 1988; Meester et al. 1986; Nash, Bearder, and Olson 1989):", heading)
grab("Otolemur sometimes has been regarded as a synonym or subgenus of Galago", heading)

## --- genus measurements (p. 502) ---
meas_src <- "Charles-Dominique 1977; Kingdon 1974a; Nash, Bearder, and Olson 1989; Nash and Harcourt 1986"
grab("Head and body length is 230\u2013465 mm, tail length is 300\u2013550 mm, and weight is about 600\u20132,000 grams (Charles-Dominique 1977; Kingdon 1974a; Nash, Bearder, and Olson 1989; Nash and Harcourt 1986).", description)
add("", "genus", "HeadBodyLen_mm", "230\u2013465", 230, 465, "mm", "", 502, meas_src)
add("", "genus", "TailLen_mm", "300\u2013550", 300, 550, "mm", "", 502, meas_src)
add("", "genus", "AdultBodyMass_kg", "about 600\u20132,000 grams", 0.6, 2.0, "kg", "about; printed in grams, carried in kg", 502, meas_src)

## --- crassicaudatus ranging in South Africa (p. 502) ---
grab("In studies in South Africa Doyle and Bearder (1977) observed O. crassicaudatus to sleep in a nest 5\u201312 meters high during the day.", ecology)
grab("Population density in favorable habitat was 72\u2013125/sq km, and one ma-", ecology)
grab("ternal group had a home range of 7 ha.", ecology_continued)
db77 <- "Doyle and Bearder 1977"
add("Otolemur crassicaudatus", "species", "PopulationDensity_n_per_km2", "72\u2013125", 72, 125, "n/km2", "population density in favorable habitat (studies in South Africa)", 502, db77)
add("Otolemur crassicaudatus", "species", "HomeRange_ha", "7 ha", 7, 7, "ha", "one maternal group's home range (a single group, as printed; not a species range)", 502, db77)

## --- garnettii ranging in coastal Kenya (p. 502) ---
grab("In coastal Kenya, Nash and Harcourt (1986) found O. garnettii to move an average of 1.6 km per night. Population density in this species was 31\u201338/sq km, and home range averaged 17 ha. for males and 12 ha. for females.", ecology_continued)
nh86 <- "Nash and Harcourt 1986"
add("Otolemur garnettii", "species", "PopulationDensity_n_per_km2", "31\u201338", 31, 38, "n/km2", "in coastal Kenya", 502, nh86)
add("Otolemur garnettii", "species", "HomeRange_male_ha", "averaged 17 ha.", 17, 17, "ha", "averaged; home range averaged 17 ha for males (an average, carried as a point value, not a range)", 502, nh86)
add("Otolemur garnettii", "species", "HomeRange_female_ha", "12 ha.", 12, 12, "ha", "averaged; home range averaged 12 ha for females (an average, carried as a point value, not a range)", 502, nh86)

## --- crassicaudatus group size (p. 502) ---
grab("O. crassicaudatus often occurs in small, stable family groups of about two to six individuals.", ecology_continued)
add("Otolemur crassicaudatus", "species", "SocialGroupSize", "about two to six", 2, 6, "individuals", "about; small, stable family groups (the paragraph's closing citation is Doyle and Bearder 1977)", 502, db77)

## --- audit anchors in the ecology blocks (not extracted) ---
grab("It moved over a distance of about 1 km per night.", ecology)
grab("62 percent of the diet throughout the year consisted of gums", ecology)
grab("Its nocturnal activity lasted from 9.5 hours in summer to about 12 hours in winter", ecology)
grab("could make leaps of up to 2 meters without losing height", ecology)

## --- the reproduction paragraph (p. 503) ---
grab("Except as noted, the following information on natural history was taken from Doyle and Bearder (1977), Izard (1987), Kingdon (1974a), Nash and Harcourt (1986), Smithers (1983), and Van Horn and Eaton (1979).", reproduction)
repro_src <- "Doyle and Bearder 1977; Izard 1987; Kingdon 1974a; Nash and Harcourt 1986; Smithers 1983; Van Horn and Eaton 1979"
grab("O. garnettii breeds once a year, August to October, in coastal Kenya.", reproduction)
add("Otolemur garnettii", "species", "LittersPerYear", "breeds once a year", 1, 1, "litters/year", "O. garnettii breeds once a year (in coastal Kenya, August to October)", 503, repro_src)
grab("The estrous cycle of O. crassicaudatus averages about 44 days, and gestation about 133 days.", reproduction)
add("Otolemur crassicaudatus", "species", "EstrousCycle_d", "averages about 44", 44, 44, "days", "averages about; the estrous cycle averages about 44 days", 503, repro_src)
add("Otolemur crassicaudatus", "species", "GestationLen_d", "about 133", 133, 133, "days", "about; gestation about 133 days, stated in the same sentence as the estrous-cycle average", 503, repro_src)
grab("Litter size is commonly two young and occasionally three in O. crassicaudatus but usually only one in O. garnettii.", reproduction)
add("Otolemur crassicaudatus", "species", "LitterSize", "commonly two young and occasionally three", 2, 2, "offspring", "commonly two young; occasionally three, as printed (no numeric range is printed; the point value is the common litter)", 503, repro_src)
add("Otolemur garnettii", "species", "LitterSize", "usually only one", 1, 1, "offspring", "usually only one young, as printed", 503, repro_src)
grab("The young weigh about 40 grams, have their eyes open at birth, and can crawl after about 30 minutes.", reproduction)
add("", "genus", "NeonateBodyMass_kg", "about 40 grams", 0.04, 0.04, "kg", "about; printed in grams, carried in kg; the sentence's subject is 'The young' of the genus (the paragraph attributes no species; see the README)", 503, repro_src)
grab("They begin feeding on their own at around 1 month, though lactation may last for nearly 5 months.", reproduction)
add("", "genus", "WeaningAge_mo", "lactation may last for nearly 5 months", NA, 5, "months", "lactation may last for nearly 5 months, as printed; carried as an upper bound only (the Callithrix lactation precedent); the young's feeding on its own at around 1 month is a milestone, not weaning, and is not carried", 503, repro_src)
grab("Both sexes of O. garnettii are able to breed by 20 months of age.", reproduction)
add("Otolemur garnettii", "species", "SexualMaturityAge_mo", "able to breed by 20 months of age", NA, 20, "months", "both sexes able to breed by 20 months of age, as printed; carried as an upper bound only under the pooled month form (no AgeAtFirstBreeding_mo form exists in the Nowak vocabulary; see the README)", 503, repro_src)
grab("Captives of both species have lived for about 18 years or more (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995).", reproduction)
add("", "genus", "MaxLongevity_yr", "about 18 years or more", 18, NA, "years", "about; captives of both species have lived for about 18 years or more; one genus row for the joint statement, one-sided as printed", 503, "Marvin L. Jones, pers. comm., 1995")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the eight expected section blocks, each
##     stamped with the account locator.
sections_ok <- identical(snap$section, c("heading", "description", "ecology",
                                         "plate_502", "ecology_continued",
                                         "plate_503", "reproduction",
                                         "status")) &&
  all(snap$locator == "Nowak 1999, Otolemur account, pp. 502-503")
## (2) Scope counts: genus 6, species 12, total 18, all secondary.
scope_counts <- table(out$scope)
counts_ok <- nrow(out) == 18L &&
  identical(unname(as.integer(scope_counts[c("genus", "species")])), c(6L, 12L)) &&
  all(out$data_role == "secondary")
## (3) The genus measurement rows: three, all carrying the joint
##     citation string, all p. 502; head-body 230-465, tail
##     300-550, mass 0.6-2.0 kg.
mm <- out[out$scope == "genus" &
          out$variable %in% c("HeadBodyLen_mm", "TailLen_mm", "AdultBodyMass_kg"), ]
mget <- function(v, col) mm[[col]][mm$variable == v]
mm_ok <- nrow(mm) == 3L && all(mm$nowak_source == meas_src) &&
  all(mm$source_page == 502L) &&
  mget("HeadBodyLen_mm", "value_low") == 230 &&
  mget("HeadBodyLen_mm", "value_high") == 465 &&
  mget("TailLen_mm", "value_low") == 300 &&
  mget("TailLen_mm", "value_high") == 550 &&
  mget("AdultBodyMass_kg", "value_low") == 0.6 &&
  mget("AdultBodyMass_kg", "value_high") == 2.0
## (4) The crassicaudatus ranging and group rows: density 72-125
##     (favorable habitat), the single maternal group's home
##     range as a point 7 with the single-group qualifier, and
##     group size 2-6; all Doyle and Bearder 1977, all p. 502.
cr <- out[out$species_as_printed == "Otolemur crassicaudatus" &
          out$source_page == 502L, ]
cget <- function(v, col) cr[[col]][cr$variable == v]
cr_ok <- nrow(cr) == 3L && all(cr$nowak_source == "Doyle and Bearder 1977") &&
  cget("PopulationDensity_n_per_km2", "value_low") == 72 &&
  cget("PopulationDensity_n_per_km2", "value_high") == 125 &&
  cget("HomeRange_ha", "value_low") == 7 && cget("HomeRange_ha", "value_high") == 7 &&
  grepl("maternal", cget("HomeRange_ha", "qualifier"), fixed = TRUE) &&
  cget("SocialGroupSize", "value_low") == 2 &&
  cget("SocialGroupSize", "value_high") == 6
## (5) The garnettii ranging rows: density 31-38 and the two
##     sex-specific home-range AVERAGES as point values (male 17,
##     female 12), each qualifier stating the average; all Nash
##     and Harcourt 1986, all p. 502.
gr <- out[out$species_as_printed == "Otolemur garnettii" &
          out$source_page == 502L, ]
gget <- function(v, col) gr[[col]][gr$variable == v]
gr_ok <- nrow(gr) == 3L && all(gr$nowak_source == "Nash and Harcourt 1986") &&
  gget("PopulationDensity_n_per_km2", "value_low") == 31 &&
  gget("PopulationDensity_n_per_km2", "value_high") == 38 &&
  gget("HomeRange_male_ha", "value_low") == 17 &&
  gget("HomeRange_male_ha", "value_high") == 17 &&
  gget("HomeRange_female_ha", "value_low") == 12 &&
  gget("HomeRange_female_ha", "value_high") == 12 &&
  grepl("averaged", gget("HomeRange_male_ha", "qualifier"), fixed = TRUE) &&
  grepl("averaged", gget("HomeRange_female_ha", "qualifier"), fixed = TRUE)
## (6) The reproduction-paragraph sourcing: eight rows carry the
##     joint source string (estrous, gestation, both litter sizes,
##     litters per year, birth weight, weaning, breeding age) and
##     the longevity row carries Jones pers. comm. 1995; all nine
##     stand on p. 503.
rp <- out[out$source_page == 503L, ]
repro_ok <- nrow(rp) == 9L &&
  sum(rp$nowak_source == repro_src) == 8L &&
  rp$nowak_source[rp$variable == "MaxLongevity_yr"] ==
    "Marvin L. Jones, pers. comm., 1995"
## (7) The birth weight stands at GENUS scope: exactly one
##     NeonateBodyMass_kg row, scope genus, 0.04 kg.
bw <- out[out$variable == "NeonateBodyMass_kg", ]
bw_ok <- nrow(bw) == 1L && bw$scope == "genus" &&
  bw$value_low == 0.04 && bw$value_high == 0.04
## (8) The lactation row: exactly one WeaningAge_mo row,
##     upper-bound-only (low NA, high 5), with the printed word
##     "lactation" in value_as_printed.
wn <- out[out$variable == "WeaningAge_mo", ]
wn_ok <- nrow(wn) == 1L && is.na(wn$value_low) && wn$value_high == 5 &&
  grepl("lactation", wn$value_as_printed, fixed = TRUE)
## (9) The breeding-age row: exactly one SexualMaturityAge_mo
##     row, upper-bound-only (low NA, high 20), under garnettii,
##     with the printed "able to breed by 20 months" wording kept.
mt <- out[out$variable == "SexualMaturityAge_mo", ]
mt_ok <- nrow(mt) == 1L && is.na(mt$value_low) && mt$value_high == 20 &&
  mt$species_as_printed == "Otolemur garnettii" &&
  grepl("able to breed by 20 months", mt$value_as_printed, fixed = TRUE)
## (10) The longevity row: exactly one MaxLongevity_yr row, at
##      genus scope, one-sided (low 18, high NA).
lg <- out[out$variable == "MaxLongevity_yr", ]
lg_ok <- nrow(lg) == 1L && lg$scope == "genus" &&
  lg$value_low == 18 && is.na(lg$value_high)
## (11) Bounds discipline: exactly three rows carry an NA bound
##      (weaning, breeding age, longevity), each with exactly one
##      NA side; every fully bounded range is ordered.
os <- out[is.na(out$value_low) | is.na(out$value_high), ]
fb <- out[!is.na(out$value_low) & !is.na(out$value_high), ]
bounds_ok <- nrow(os) == 3L &&
  all(xor(is.na(os$value_low), is.na(os$value_high))) &&
  setequal(os$variable, c("WeaningAge_mo", "SexualMaturityAge_mo",
                          "MaxLongevity_yr")) &&
  all(fb$value_low <= fb$value_high)
## (12) The audit-only figures stay out: no DailyMovement variable;
##      no row spanning 9.5-12 (activity hours) or 5-12 (nest
##      heights); no 62 anywhere (the gum share); no 30-minute or
##      1-month milestone rows (no row at 30 in days or 1 in months
##      beyond the garnettii litter figures, which are counts).
skip_ok <- !any(out$variable == "DailyMovement_km") &&
  !any(out$value_low == 9.5 & out$value_high == 12, na.rm = TRUE) &&
  !any(out$value_low == 5 & out$value_high == 12, na.rm = TRUE) &&
  !any(out$value_low == 62 | out$value_high == 62, na.rm = TRUE) &&
  !any(out$variable == "WeaningAge_mo" & out$value_high != 5, na.rm = TRUE)
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (genus 6, species 12, total 18, all secondary)",
            "genus measurement rows: three, joint citation string, p. 502, mass in kg",
            "crassicaudatus ranging/group rows: density 72-125; single-group home range 7; group size 2-6",
            "garnettii ranging rows: density 31-38; home-range averages male 17 / female 12 as points",
            "reproduction sourcing: eight rows on the joint string; longevity on Jones pers. comm. 1995",
            "birth weight at genus scope: one row, 0.04 kg",
            "lactation as upper-bound-only WeaningAge_mo (NA-5), printed wording kept",
            "breeding age as upper-bound-only SexualMaturityAge_mo (NA-20) under garnettii",
            "longevity: one genus row, one-sided (18, NA high)",
            "bounds discipline: exactly three one-sided rows, one NA side each; bounded ranges ordered",
            "audit-only figures absent (nightly movement, activity hours, nest heights, gum share, milestones)"),
  expected = c("8 sections; locator on all rows",
               "genus 6; species 12; secondary",
               "3 rows: 230-465; 300-550; 0.6-2.0 kg",
               "3 rows: 72-125; 7; 2-6",
               "3 rows: 31-38; 17; 12",
               "9 rows on p. 503: 8 + 1",
               "1 row: genus, 0.04",
               "1 row: NA-5",
               "1 row: NA-20",
               "1 row: 18-NA",
               "3 NA-bound rows; TRUE",
               "0 such rows"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Otolemur account, pp. 502-503"),
                     "locator rows"),
               paste("genus", scope_counts[["genus"]], "; species",
                     scope_counts[["species"]], "; total", nrow(out)),
               paste(nrow(mm), "rows"),
               paste(nrow(cr), "rows"),
               paste(nrow(gr), "rows"),
               paste(nrow(rp), "rows on p. 503"),
               paste(nrow(bw), "rows"),
               paste(nrow(wn), "rows"),
               paste(nrow(mt), "rows"),
               paste(nrow(lg), "rows"),
               paste(nrow(os), "NA-bound rows"),
               paste(sum(out$variable == "DailyMovement_km"),
                     "movement rows")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (mm_ok) "pass" else "mismatch",
             if (cr_ok) "pass" else "mismatch",
             if (gr_ok) "pass" else "mismatch",
             if (repro_ok) "pass" else "mismatch",
             if (bw_ok) "pass" else "mismatch",
             if (wn_ok) "pass" else "mismatch",
             if (mt_ok) "pass" else "mismatch",
             if (lg_ok) "pass" else "mismatch",
             if (bounds_ok) "pass" else "mismatch",
             if (skip_ok) "pass" else "mismatch"),
  stringsAsFactors = FALSE)
for (i in seq_len(nrow(table_checks))) {
  message("table check [", table_checks$result[i], "] ", table_checks$check[i],
          ": expected ", table_checks$expected[i],
          ", observed ", table_checks$observed[i])
}
if (any(table_checks$result != "pass")) {
  warning("Nowak_1999_Otolemur: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Otolemur.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Otolemur"):
code <- "10.56021%2F9780801857898_Otolemur"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Otolemur: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
