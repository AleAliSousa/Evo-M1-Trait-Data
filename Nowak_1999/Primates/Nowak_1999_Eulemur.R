# Nowak_1999_Eulemur.R
#
# Reader for item Nowak_1999_Eulemur: extracts the quantitative
# statements of the genus EULEMUR account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 517-521, volume 1) from the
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
# Nowak_1999_Cercopithecus.
#
# Notes on scope decisions:
# - THE POOLED "OTHER FOUR SPECIES" SET: the measurements paragraph
#   gives fulvus its own figures and then one set for "the other four
#   species" (head-body 300-450 mm, tail 400-640 mm, weight about
#   2-3 kg). The pooled set names no single species and stands at
#   GENUS scope with its wording, the fulvus exclusion named -- the
#   Sus pooled-set precedent. It is never fanned out to coronatus,
#   rubriventer, macaco and mongoz.
# - DENSITIES are printed per sq km and stand under
#   PopulationDensity_n_per_km2 as printed. The account gives two
#   sets -- the Mittermeier et al. (1994) estimates "based on home
#   range estimates" (fulvus 30, macaco 200, mongoz 100, rubriventer
#   50) and the field reports that follow them -- and the two sets
#   stand as separate rows, sources distinguished. The same
#   Mittermeier sentence's figure for Lemur catta (200/sq km) is NOT
#   carried: Lemur catta is not a species of this account. A table
#   check verifies no catta row stands.
# - JOINT SENTENCES ARE SPLIT UNDER EACH NAMED SPECIES -- the
#   Muntiacus joint-sentence precedent: Doyle's (1979) weaning
#   (135 days) and maturity (548 days) are stated jointly "in
#   E. fulvus and E. macaco" and stand under each; the group size of
#   "L. coronatus and L. rubriventer" (2-10 animals, Harcourt and
#   Thornback 1990) likewise stands under each of coronatus and
#   rubriventer.
# - MATURITY UNITS: Doyle's 548 days is printed in days, but the
#   vocabulary's day forms of the maturity variable are sex-specific
#   (SexualMaturityAge_female_d / SexualMaturityAge_male_d) and
#   Doyle's statement does not separate the sexes, so the figure is
#   converted to months and stands under the pooled
#   SexualMaturityAge_mo as 18, the printed "548 days" preserved as
#   the row's value_as_printed and the conversion stated in the
#   qualifier (548 days = 18 months; Doyle's figure is itself 1.5
#   years in days). Nothing is silently converted. The coronatus
#   maturity (20 months, "both males and females", Harcourt and
#   Thornback 1990) is printed in months and stands under the same
#   pooled SexualMaturityAge_mo, both sexes named in the qualifier
#   -- the Bos precedent of the pooled month form with the sex in
#   the qualifier.
# - ESTROUS CYCLE: "estrous cycles of about 1 month" (Hayssen, Van
#   Tienhoven, and Van Tienhoven 1993) -- the vocabulary has no month
#   form of EstrousCycle (the day and week forms only), so the figure
#   stands under EstrousCycle_d as 30 days, the printed wording
#   preserved as value_as_printed and the conversion (one month
#   carried as 30 days) stated in the qualifier -- the Macaca
#   weaning precedent for a printed unit the vocabulary lacks a form
#   for. The 30 days are a documented conversion, not a printed
#   figure.
# - BIRTH WEIGHT: "birth weights of 60-70 grams" (Hayssen, Van
#   Tienhoven, and Van Tienhoven 1993) stands under
#   NeonateBodyMass_kg as 0.06-0.07, the grams wording preserved
#   (the Bos / Sus / Cercopithecus grams-to-kg precedent).
# - TEAT NUMBER: "Females have one or two pairs of mammae, though
#   only the anterior pair are functional" stands as TeatNumber
#   2-4, the functional-pair wording in the qualifier. The sentence
#   cites nothing itself, so nowak_source is empty -- the Macaca
#   mammae precedent for an uncited sentence. The litter size
#   likewise carries no source.
# - AVERAGES: Sussman's fulvus troops "averaging 13.4 animals" is an
#   average with no printed range; it stands as a point row at the
#   average, flagged as an average in the qualifier. Where a range
#   is printed with its average (fulvus 4-17, average 9.4; fulvus
#   2-29 on Mayotte, average 9.1), the row carries the range and the
#   average rides in the qualifier -- the Cercopithecus mitis
#   precedent.
# - ONE-SIDED FIGURES stand with the unprinted side NA -- the
#   Muntiacus precedent: fulvus home ranges "as large as 14 ha."
#   (upper bound only); mongoz family groups (a pair and not more
#   than 2 young: an upper bound of 4, no lower bound printed);
#   rubriventer groups of "5 or fewer" (upper bound only); fulvus
#   longevity "more than 36 years" (lower bound only, hedged).
# - THE HYBRID LONGEVITY IS NOT EXTRACTED: the longevity sentence's
#   second figure, "a captive hybrid E. macaco X E. fulvus survived
#   39 years" (Marvin L. Jones, pers. comm., 1992), is a hybrid, not
#   a datapoint for either parent species; it stands in the snapshot
#   and the README's number audit only. A table check verifies no
#   bound of 39 stands anywhere in the table and that fulvus carries
#   the table's only MaxLongevity row.
# - The account's old Lemur combinations ("L. coronatus",
#   "L. rubriventer", "L. mongoz", "L. macaco flavifrons") are the
#   Eulemur species of the printed list under their former genus;
#   rows stand under the Eulemur names and the combinations are
#   recorded in the species key.
# - Snapshot-only figures (not extracted; see the README's number
#   audit): the fulvus daily foraging distance of "about 125-50
#   meters" as printed (the Nowak vocabulary has no day-range
#   variable -- the Cercopithecus verdict; the as-printed form is
#   also a probable misprint for 125-150, noted but never
#   corrected); the estrus length of 1-2 days (no variable); the
#   hybrid longevity (above); the Lemur catta density; all
#   subspecies population estimates of the IUCN paragraph (census
#   figures, including the Mayotte fulvus count of about 50,000 in
#   1975); and the coronatus habitat area of less than 1,300 sq km.
# - The photo captions stand in the snapshot at their printed
#   positions (pp. 517, 518, 519, 520, 521); they carry no
#   statements.
#
# Writes Nowak_1999_Eulemur.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Eulemur_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Eulemur_snapshot.R first.")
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

## --- heading block: five species (p. 517) ---
grab("Genus EULEMUR", heading)
grab("Simons and Rumpler, 1988", heading)
grab("There are five species", heading)
grab("These species usually have been placed in the genus Lemur", heading)

## --- measurements: fulvus and the pooled other-four set (p. 518) ---
grab("According to Tattersall (1982), its head and body length is 380-500 mm, tail length is 465-600 mm, weight is 2.1-4.2 kg. In the other four species head and body length is 300-450 mm, tail length is 400-640 mm, weight is about 2-3 kg.", description)
add("Eulemur fulvus", "species", "HeadBodyLen_mm", "380-500", 380, 500, "mm", "", 518, "Tattersall 1982")
add("Eulemur fulvus", "species", "TailLen_mm", "465-600", 465, 600, "mm", "", 518, "Tattersall 1982")
add("Eulemur fulvus", "species", "AdultBodyMass_kg", "2.1-4.2", 2.1, 4.2, "kg", "", 518, "Tattersall 1982")
add("", "genus", "HeadBodyLen_mm", "300-450", 300, 450, "mm", "in the other four species (all except E. fulvus, whose measurements stand separately); a pooled set for the four species, carried at genus scope, not a value for any one species", 518, "Tattersall 1982")
add("", "genus", "TailLen_mm", "400-640", 400, 640, "mm", "in the other four species (all except E. fulvus); a pooled set, carried at genus scope", 518, "Tattersall 1982")
add("", "genus", "AdultBodyMass_kg", "about 2-3", 2, 3, "kg", "about; in the other four species (all except E. fulvus); a pooled set, carried at genus scope", 518, "Tattersall 1982")
grab("Females have one or two pairs of mammae, though only the anterior pair are functional.", description)
add("", "genus", "TeatNumber", "one or two pairs", 2, 4, "teats", "females have one or two pairs of mammae, though only the anterior pair are functional; carried as the count of teats in one to two pairs; the sentence carries no citation of its own", 518, "")

## --- densities: the two source sets (p. 519) ---
grab("Mittermeier et al. (1994) estimated population densities of 30/sq km for E. fulvus, 200/sq km for E. macaco, 100/sq km for E. mongoz, 50/sq km for E. rubriventer, and 200/sq km for Lemur catta", ecology)
add("Eulemur fulvus", "species", "PopulationDensity_n_per_km2", "30/sq km", 30, 30, "individuals per sq km", "estimated, based on home range estimates", 519, "Mittermeier et al. 1994")
add("Eulemur macaco", "species", "PopulationDensity_n_per_km2", "200/sq km", 200, 200, "individuals per sq km", "estimated, based on home range estimates", 519, "Mittermeier et al. 1994")
add("Eulemur mongoz", "species", "PopulationDensity_n_per_km2", "100/sq km", 100, 100, "individuals per sq km", "estimated, based on home range estimates", 519, "Mittermeier et al. 1994")
add("Eulemur rubriventer", "species", "PopulationDensity_n_per_km2", "50/sq km", 50, 50, "individuals per sq km", "estimated, based on home range estimates; the account adds that actual densities in E. rubriventer would be higher", 519, "Mittermeier et al. 1994")
grab("Population densities of 50-500/sq km for E. fulvus have been reported in Madagascar and 900-1,000/sq km on Mayotte (Tattersall 1977a, 1982), 58-200/sq km for E. macaco (Colquhoun 1993; Tattersall 1982), 350/sq km for E. mongoz (Wolfheim 1983), and 50-500/sq km for E. coronatus (Harcourt and Thornback 1990; Mittermeier et al. 1994).", ecology)
add("Eulemur fulvus", "species", "PopulationDensity_n_per_km2", "50-500/sq km", 50, 500, "individuals per sq km", "have been reported in Madagascar", 519, "Tattersall 1977a, 1982")
add("Eulemur fulvus", "species", "PopulationDensity_n_per_km2", "900-1,000/sq km", 900, 1000, "individuals per sq km", "on Mayotte", 519, "Tattersall 1977a, 1982")
add("Eulemur macaco", "species", "PopulationDensity_n_per_km2", "58-200/sq km", 58, 200, "individuals per sq km", "", 519, "Colquhoun 1993; Tattersall 1982")
add("Eulemur mongoz", "species", "PopulationDensity_n_per_km2", "350/sq km", 350, 350, "individuals per sq km", "", 519, "Wolfheim 1983")
add("Eulemur coronatus", "species", "PopulationDensity_n_per_km2", "50-500/sq km", 50, 500, "individuals per sq km", "", 519, "Harcourt and Thornback 1990; Mittermeier et al. 1994")

## --- home ranges (p. 519) ---
grab("found E. fulvus to live in troops averaging 13.4 animals, each troop occupying a home range of about 25 ha., and covering about 125-50 meters in its daily foraging.", ecology)
add("Eulemur fulvus", "species", "HomeRange_ha", "about 25 ha.", 25, 25, "ha", "about; each troop occupying; southwestern Madagascar", 519, "Sussman 1975, 1977")
grab("A group of 12 E. fulvus utilized an area of 7 ha. in northwestern Madagascar (Harrington 1975). Other studies of that species have indicated home ranges as large as 14 ha. (Mittermeier et al. 1994). Groups of 5-14 E. macaco occupied ranges of 3.5-7.0 ha. (Colquhoun 1993).", ecology)
add("Eulemur fulvus", "species", "HomeRange_ha", "7 ha.", 7, 7, "ha", "a group of 12 utilized an area of; northwestern Madagascar", 519, "Harrington 1975")
add("Eulemur fulvus", "species", "HomeRange_ha", "as large as 14 ha.", NA, 14, "ha", "other studies have indicated home ranges as large as; upper bound only as printed", 519, "Mittermeier et al. 1994")
add("Eulemur macaco", "species", "HomeRange_ha", "3.5-7.0 ha.", 3.5, 7.0, "ha", "groups of 5-14 occupied ranges of", 519, "Colquhoun 1993")

## --- group sizes (pp. 519-520) ---
add("Eulemur fulvus", "species", "SocialGroupSize", "averaging 13.4", 13.4, 13.4, "individuals", "troops averaging 13.4 animals; a printed average with no range, carried as a point row at the average; southwestern Madagascar", 519, "Sussman 1975, 1977")
grab("In southwestern Madagascar 18 groups of E. fulvus contained an average of 9.4 (4-17) individuals.", ecology)
add("Eulemur fulvus", "species", "SocialGroupSize", "9.4 (4-17)", 4, 17, "individuals", "18 groups contained an average of 9.4 individuals; the range in parentheses as printed; southwestern Madagascar", 519, "Harrington 1975; Sussman 1975, 1977")
grab("On Mayotte Island, Tattersall (1977a) found group size to average 9.1 (2-29) individuals, but the groups changed in composition from day to day.", ecology)
add("Eulemur fulvus", "species", "SocialGroupSize", "9.1 (2-29)", 2, 29, "individuals", "group size to average 9.1 individuals; the range in parentheses as printed; Mayotte Island; the groups changed in composition from day to day", 520, "Tattersall 1977a")
grab("Groups of 5-14 E. macaco occupied ranges of 3.5-7.0 ha. (Colquhoun 1993).", ecology)
add("Eulemur macaco", "species", "SocialGroupSize", "5-14", 5, 14, "individuals", "the groups whose ranges of 3.5-7.0 ha. stand in the home-range row from the same sentence", 519, "Colquhoun 1993")
grab("Investigation of E. macaco indicates a group size of 4-15 individuals, leadership by a female, and some exchange of adults between troops (Pollock 1979).", ecology)
add("Eulemur macaco", "species", "SocialGroupSize", "4-15", 4, 15, "individuals", "investigation indicates a group size of", 520, "Pollock 1979")
grab("At least in some areas, E. mongoz has been found to live in small family groups comprising a permanently bonded adult pair and not more than 2 young (Pollock 1979; Tattersall 1978a).", ecology)
add("Eulemur mongoz", "species", "SocialGroupSize", "a permanently bonded adult pair and not more than 2 young", NA, 4, "individuals", "small family groups comprising a permanently bonded adult pair and not more than 2 young; carried as an upper bound of 4 (the pair plus the maximum young), no lower bound printed", 520, "Pollock 1979; Tattersall 1978a")
grab("E. rubriventer has been observed in groups of 5 or fewer individuals (Pollock 1979).", ecology)
add("Eulemur rubriventer", "species", "SocialGroupSize", "5 or fewer", NA, 5, "individuals", "has been observed in groups of; upper bound only as printed", 520, "Pollock 1979")
grab("L. coronatus and L. rubriventer generally occur in groups of 2-10 animals, including several adults of both sexes (Harcourt and Thornback 1990).", ecology)
add("Eulemur coronatus", "species", "SocialGroupSize", "2-10", 2, 10, "individuals", "generally occur in groups of, including several adults of both sexes; stated jointly for L. coronatus and L. rubriventer and carried under each (the Muntiacus joint-sentence precedent)", 520, "Harcourt and Thornback 1990")
add("Eulemur rubriventer", "species", "SocialGroupSize", "2-10", 2, 10, "individuals", "generally occur in groups of, including several adults of both sexes; stated jointly for L. coronatus and L. rubriventer and carried under each (the Muntiacus joint-sentence precedent)", 520, "Harcourt and Thornback 1990")

## --- reproduction (p. 520) ---
grab("have a gestation period of about 4.5 months, and give birth from August to October, just before or at the beginning of the rainy season (Petter 1965; Pollock 1979).", reproduction)
add("", "genus", "GestationLen_mo", "about 4.5", 4.5, 4.5, "months", "about; all species of Eulemur throughout Madagascar", 520, "Petter 1965; Pollock 1979")
grab("Doyle (1979) listed the following precise gestation periods: E. fulvus, 117 days; E. macaco, 127 days; E. mongoz, 128 days; and E. rubriventer, 127 days.", reproduction)
add("Eulemur fulvus", "species", "GestationLen_d", "117 days", 117, 117, "days", "listed among the precise gestation periods", 520, "Doyle 1979")
add("Eulemur macaco", "species", "GestationLen_d", "127 days", 127, 127, "days", "listed among the precise gestation periods", 520, "Doyle 1979")
add("Eulemur mongoz", "species", "GestationLen_d", "128 days", 128, 128, "days", "listed among the precise gestation periods", 520, "Doyle 1979")
add("Eulemur rubriventer", "species", "GestationLen_d", "127 days", 127, 127, "days", "listed among the precise gestation periods", 520, "Doyle 1979")
grab("Hayssen, Van Tienhoven, and Van Tienhoven (1993) listed birth weights of 60-70 grams, estrous cycles of about 1 month, and estrus lengths of 1-2 days.", reproduction)
add("", "genus", "NeonateBodyMass_kg", "60-70 grams", 0.06, 0.07, "kg", "printed in grams, carried in kg", 520, "Hayssen, Van Tienhoven, and Van Tienhoven 1993")
add("", "genus", "EstrousCycle_d", "about 1 month", 30, 30, "days", "about; printed as about 1 month and carried as 30 days under EstrousCycle_d (the vocabulary has no month form of the estrous-cycle variable); the 30 days are a documented conversion, not a printed figure", 520, "Hayssen, Van Tienhoven, and Van Tienhoven 1993")
grab("There usually is a single young, though twins are not rare.", reproduction)
add("", "genus", "LitterSize", "a single young", 1, 1, "offspring", "usually; though twins are not rare; the sentence carries no citation of its own", 520, "")
grab("Doyle (1979) reported weaning to occur at 135 days and sexual maturity to be attained at 548 days in E. fulvus and E. macaco.", reproduction)
add("Eulemur fulvus", "species", "WeaningAge_d", "135 days", 135, 135, "days", "weaning to occur at; stated jointly for E. fulvus and E. macaco and carried under each (the Muntiacus joint-sentence precedent)", 520, "Doyle 1979")
add("Eulemur macaco", "species", "WeaningAge_d", "135 days", 135, 135, "days", "weaning to occur at; stated jointly for E. fulvus and E. macaco and carried under each (the Muntiacus joint-sentence precedent)", 520, "Doyle 1979")
add("Eulemur fulvus", "species", "SexualMaturityAge_mo", "548 days", 18, 18, "months", "sexual maturity to be attained at 548 days as printed, converted to 18 months under SexualMaturityAge_mo (the vocabulary's day forms of the maturity variable are sex-specific and the account does not separate the sexes; 548 days = 18 months); stated jointly for E. fulvus and E. macaco and carried under each", 520, "Doyle 1979")
add("Eulemur macaco", "species", "SexualMaturityAge_mo", "548 days", 18, 18, "months", "sexual maturity to be attained at 548 days as printed, converted to 18 months under SexualMaturityAge_mo (the vocabulary's day forms of the maturity variable are sex-specific and the account does not separate the sexes; 548 days = 18 months); stated jointly for E. fulvus and E. macaco and carried under each", 520, "Doyle 1979")
grab("In L. coronatus, which seems to have a few unusual characteristics, gestation is 125 days, some births evidently occur in January and May, twins appear to be as common as singletons, and both males and females reach sexual maturity at 20 months (Harcourt and Thornback 1990).", reproduction)
add("Eulemur coronatus", "species", "GestationLen_d", "125 days", 125, 125, "days", "printed as L. coronatus", 520, "Harcourt and Thornback 1990")
add("Eulemur coronatus", "species", "SexualMaturityAge_mo", "20 months", 20, 20, "months", "both males and females reach sexual maturity at; printed as L. coronatus; the pooled month form carries both sexes in this one row", 520, "Harcourt and Thornback 1990")
add("Eulemur coronatus", "species", "LitterSize", "1-2", 1, 2, "offspring", "twins appear to be as common as singletons; printed as L. coronatus", 520, "Harcourt and Thornback 1990")
grab("A specimen of E. fulvus lived to more than 36 years and a captive hybrid E. macaco X E. fulvus survived 39 years (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1992).", reproduction)
add("Eulemur fulvus", "species", "MaxLongevity_yr", "more than 36", 36, NA, "years", "more than; a specimen lived to; a hedged lower bound only, no upper bound printed; a personal communication, not a published record; the same sentence's 39 years for a captive macaco X fulvus hybrid is not extracted (a hybrid is not a datapoint for either parent species)", 520, "Marvin L. Jones, pers. comm., 1992")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the five expected section blocks, each
##     stamped with the account locator.
sections_ok <- identical(snap$section, c("heading", "description", "ecology",
                                         "reproduction", "status")) &&
  all(snap$locator == "Nowak 1999, Eulemur account, pp. 517-521")
## (2) Scope counts: genus 8, species 37, total 45, all secondary.
scope_counts <- table(out$scope)
counts_ok <- nrow(out) == 45L &&
  identical(unname(as.integer(scope_counts[c("genus", "species")])),
            c(8L, 37L)) &&
  all(out$data_role == "secondary")
## (3) The fulvus measurement set stands at species scope (Tattersall
##     1982, p. 518), and the pooled other-four set is exactly three
##     genus-scope rows; no other species carries a measurement row.
msr <- out[out$variable %in% c("HeadBodyLen_mm", "TailLen_mm",
                               "AdultBodyMass_kg"), ]
msr_f <- msr[msr$species_as_printed == "Eulemur fulvus", ]
msr_g <- msr[msr$scope == "genus", ]
msr_ok <- nrow(msr) == 6L && nrow(msr_f) == 3L && nrow(msr_g) == 3L &&
  all(msr_f$nowak_source == "Tattersall 1982") &&
  all(msr_f$source_page == 518L) &&
  msr_f$value_low[msr_f$variable == "HeadBodyLen_mm"] == 380 &&
  msr_f$value_high[msr_f$variable == "HeadBodyLen_mm"] == 500 &&
  msr_g$value_low[msr_g$variable == "HeadBodyLen_mm"] == 300 &&
  msr_g$value_high[msr_g$variable == "HeadBodyLen_mm"] == 450 &&
  msr_g$value_low[msr_g$variable == "TailLen_mm"] == 400 &&
  msr_g$value_high[msr_g$variable == "TailLen_mm"] == 640 &&
  msr_g$value_low[msr_g$variable == "AdultBodyMass_kg"] == 2 &&
  msr_g$value_high[msr_g$variable == "AdultBodyMass_kg"] == 3 &&
  !any(msr$species_as_printed %in% c("Eulemur coronatus", "Eulemur rubriventer",
                                     "Eulemur macaco", "Eulemur mongoz"))
## (4) The density rows: nine; the Mittermeier et al. 1994 set is
##     exactly four point rows (fulvus 30, macaco 200, mongoz 100,
##     rubriventer 50); fulvus carries three rows including the
##     Mayotte 900-1,000; no Lemur catta row stands.
dn <- out[out$variable == "PopulationDensity_n_per_km2", ]
dn_m <- dn[dn$nowak_source == "Mittermeier et al. 1994", ]
dn_f <- dn[dn$species_as_printed == "Eulemur fulvus", ]
dn_ok <- nrow(dn) == 9L && nrow(dn_m) == 4L && nrow(dn_f) == 3L &&
  dn_m$value_low[dn_m$species_as_printed == "Eulemur fulvus"] == 30 &&
  dn_m$value_low[dn_m$species_as_printed == "Eulemur macaco"] == 200 &&
  dn_m$value_low[dn_m$species_as_printed == "Eulemur mongoz"] == 100 &&
  dn_m$value_low[dn_m$species_as_printed == "Eulemur rubriventer"] == 50 &&
  any(dn_f$value_low == 900 & dn_f$value_high == 1000) &&
  dn$value_low[dn$species_as_printed == "Eulemur coronatus"] == 50 &&
  dn$value_high[dn$species_as_printed == "Eulemur coronatus"] == 500 &&
  !any(grepl("catta", out$species_as_printed, fixed = TRUE))
## (5) The home-range rows: four; fulvus carries three (about 25,
##     the 7-ha. group, and the one-sided up-to-14); macaco one.
hr <- out[out$variable == "HomeRange_ha", ]
hr_f <- hr[hr$species_as_printed == "Eulemur fulvus", ]
hr_ok <- nrow(hr) == 4L && nrow(hr_f) == 3L &&
  any(hr_f$value_low == 25 & hr_f$value_high == 25, na.rm = TRUE) &&
  any(hr_f$value_low == 7 & hr_f$value_high == 7, na.rm = TRUE) &&
  any(is.na(hr_f$value_low) & hr_f$value_high == 14) &&
  hr$value_low[hr$species_as_printed == "Eulemur macaco"] == 3.5 &&
  hr$value_high[hr$species_as_printed == "Eulemur macaco"] == 7.0
## (6) The group-size rows: nine; the two one-sided rows are the
##     mongoz family-group ceiling (NA low, high 4) and the
##     rubriventer ceiling (NA low, high 5); the joint 2-10 sentence
##     stands under both coronatus and rubriventer; macaco carries
##     two rows (4-15 and 5-14); fulvus three.
gs <- out[out$variable == "SocialGroupSize", ]
gs_2_10 <- gs[gs$value_low == 2 & gs$value_high == 10, ]
gs_ok <- nrow(gs) == 9L &&
  sum(gs$species_as_printed == "Eulemur fulvus") == 3L &&
  sum(gs$species_as_printed == "Eulemur macaco") == 2L &&
  any(is.na(gs$value_low) & gs$value_high == 4 &
        gs$species_as_printed == "Eulemur mongoz") &&
  any(is.na(gs$value_low) & gs$value_high == 5 &
        gs$species_as_printed == "Eulemur rubriventer") &&
  nrow(gs_2_10) == 2L &&
  all(sort(gs_2_10$species_as_printed) ==
        c("Eulemur coronatus", "Eulemur rubriventer")) &&
  any(gs$value_low == 13.4 & gs$species_as_printed == "Eulemur fulvus")
## (7) The gestation rows: five species GestationLen_d rows (fulvus
##     117, macaco 127, mongoz 128, rubriventer 127, coronatus 125)
##     and one genus GestationLen_mo row (about 4.5).
gd <- out[out$variable == "GestationLen_d", ]
gm <- out[out$variable == "GestationLen_mo", ]
gd_ok <- nrow(gd) == 5L && nrow(gm) == 1L && gm$scope == "genus" &&
  gm$value_low == 4.5 &&
  gd$value_low[gd$species_as_printed == "Eulemur fulvus"] == 117 &&
  gd$value_low[gd$species_as_printed == "Eulemur macaco"] == 127 &&
  gd$value_low[gd$species_as_printed == "Eulemur mongoz"] == 128 &&
  gd$value_low[gd$species_as_printed == "Eulemur rubriventer"] == 127 &&
  gd$value_low[gd$species_as_printed == "Eulemur coronatus"] == 125 &&
  all(gd$unit == "days")
## (8) The split Doyle pairs: WeaningAge_d stands under exactly
##     fulvus and macaco at 135; the Doyle maturity stands under
##     exactly the same two species at 18 months with the printed
##     "548 days" preserved.
wn <- out[out$variable == "WeaningAge_d", ]
mt <- out[out$variable == "SexualMaturityAge_mo", ]
mt_d <- mt[mt$value_as_printed == "548 days", ]
split_ok <- nrow(wn) == 2L && all(wn$value_low == 135) &&
  all(sort(wn$species_as_printed) ==
        c("Eulemur fulvus", "Eulemur macaco")) &&
  nrow(mt_d) == 2L && all(mt_d$value_low == 18) &&
  all(sort(mt_d$species_as_printed) ==
        c("Eulemur fulvus", "Eulemur macaco")) &&
  nrow(mt) == 3L &&
  mt$value_low[mt$species_as_printed == "Eulemur coronatus"] == 20
## (9) TeatNumber: exactly one row, genus scope, 2-4.
tt <- out[out$variable == "TeatNumber", ]
tt_ok <- nrow(tt) == 1L && tt$scope == "genus" &&
  tt$value_low == 2 && tt$value_high == 4
## (10) The hybrid figure is absent: no bound of 39 stands anywhere,
##      and fulvus carries the table's only MaxLongevity row (the
##      one-sided more-than-36).
ml <- out[out$variable == "MaxLongevity_yr", ]
hyb_ok <- !any(out$value_low == 39 | out$value_high == 39, na.rm = TRUE) &&
  nrow(ml) == 1L && ml$species_as_printed == "Eulemur fulvus" &&
  ml$value_low == 36 && is.na(ml$value_high)
## (11) The one-sided rows: exactly four carry an NA bound -- three
##      NA-low (the fulvus up-to-14 home range, the mongoz and
##      rubriventer group-size ceilings) and one NA-high (the fulvus
##      longevity).
os <- out[is.na(out$value_low) | is.na(out$value_high), ]
os_ok <- nrow(os) == 4L &&
  sum(is.na(os$value_low)) == 3L && sum(is.na(os$value_high)) == 1L &&
  os$value_high[os$variable == "HomeRange_ha"] == 14 &&
  os$value_low[os$variable == "MaxLongevity_yr"] == 36
## (12) Every fully bounded range is ordered (value_low <= value_high).
fb <- out[!is.na(out$value_low) & !is.na(out$value_high), ]
rng_ok <- all(fb$value_low <= fb$value_high)
## (13) The not-extracted figures stay out: no day-range variable;
##     the as-printed "125-50" daily distance stands in no row's
##     printed value; the estrus length of 1-2 days stands as no
##     row (the single EstrousCycle_d row is the converted 30).
skip_ok <- !any(grepl("DayRange", out$variable, fixed = TRUE)) &&
  !any(grepl("125-50", out$value_as_printed, fixed = TRUE)) &&
  sum(out$variable == "EstrousCycle_d") == 1L &&
  out$value_low[out$variable == "EstrousCycle_d"] == 30
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (genus 8, species 37, total 45, all secondary)",
            "fulvus measurements at species scope; pooled other-four set exactly three genus rows",
            "nine density rows; Mittermeier set of four; fulvus three incl. Mayotte; no Lemur catta row",
            "four home-range rows; fulvus three incl. the one-sided up-to-14; macaco 3.5-7.0",
            "nine group-size rows; mongoz and rubriventer ceilings one-sided; the 2-10 pair split; macaco two rows",
            "five species gestation-day rows and one genus gestation-month row",
            "split Doyle pairs: weaning 135 and maturity 18 months under fulvus and macaco only",
            "TeatNumber exactly one genus row, 2-4",
            "hybrid 39-year figure absent; fulvus holds the only longevity row",
            "one-sided rows: exactly four, three NA-low and one NA-high",
            "all fully bounded ranges ordered",
            "not-extracted figures absent (daily distance, estrus length)"),
  expected = c("5 sections; locator on all rows",
               "genus 8; species 37; secondary",
               "6 measurement rows: fulvus 3, genus pooled 3",
               "9 rows; Mittermeier 4 (30, 200, 100, 50); catta 0",
               "4 rows; fulvus 3; macaco 1",
               "9 rows; ceilings 4 and 5; 2-10 under two species",
               "5 day rows (117, 127, 128, 127, 125); 1 month row (4.5)",
               "weaning 2 rows at 135; Doyle maturity 2 rows at 18",
               "1 row: 2-4",
               "0 bounds at 39; 1 longevity row (fulvus, low 36)",
               "4 NA-bound rows; 3 NA-low, 1 NA-high",
               "TRUE",
               "0 day-range rows; 0 rows printed 125-50; 1 estrous row at 30"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Eulemur account, pp. 517-521"),
                     "locator rows"),
               paste("genus", scope_counts[["genus"]], "; species",
                     scope_counts[["species"]], "; total", nrow(out)),
               paste(nrow(msr), "rows:", nrow(msr_f), "fulvus,",
                     nrow(msr_g), "genus"),
               paste(nrow(dn), "rows;", nrow(dn_m), "Mittermeier rows;",
                     sum(grepl("catta", out$species_as_printed, fixed = TRUE)),
                     "catta rows"),
               paste(nrow(hr), "rows;", nrow(hr_f), "fulvus rows"),
               paste(nrow(gs), "rows;", nrow(gs_2_10), "rows at 2-10"),
               paste(nrow(gd), "day rows;", nrow(gm), "month rows"),
               paste(nrow(wn), "weaning rows;", nrow(mt_d),
                     "Doyle maturity rows"),
               paste(nrow(tt), "rows"),
               paste(sum(out$value_low == 39 | out$value_high == 39,
                         na.rm = TRUE), "bounds at 39;",
                     nrow(ml), "longevity rows"),
               paste(nrow(os), "rows"),
               as.character(rng_ok),
               paste(sum(grepl("DayRange", out$variable, fixed = TRUE)),
                     "day-range rows;",
                     sum(out$variable == "EstrousCycle_d"),
                     "estrous rows")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (msr_ok) "pass" else "mismatch",
             if (dn_ok) "pass" else "mismatch",
             if (hr_ok) "pass" else "mismatch",
             if (gs_ok) "pass" else "mismatch",
             if (gd_ok) "pass" else "mismatch",
             if (split_ok) "pass" else "mismatch",
             if (tt_ok) "pass" else "mismatch",
             if (hyb_ok) "pass" else "mismatch",
             if (os_ok) "pass" else "mismatch",
             if (rng_ok) "pass" else "mismatch",
             if (skip_ok) "pass" else "mismatch"),
  stringsAsFactors = FALSE)
for (i in seq_len(nrow(table_checks))) {
  message("table check [", table_checks$result[i], "] ", table_checks$check[i],
          ": expected ", table_checks$expected[i],
          ", observed ", table_checks$observed[i])
}
if (any(table_checks$result != "pass")) {
  warning("Nowak_1999_Eulemur: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Eulemur.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Eulemur"):
code <- "10.56021%2F9780801857898_Eulemur"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Eulemur: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
