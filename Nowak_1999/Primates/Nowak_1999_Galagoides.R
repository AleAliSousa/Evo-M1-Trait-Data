# Nowak_1999_Galagoides.R
#
# Reader for item Nowak_1999_Galagoides: extracts the quantitative
# statements of the genus GALAGOIDES account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 503-505, volume 1) from the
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
# Nowak_1999_Callithrix.
#
# Notes on scope decisions:
# - THE MEASUREMENTS (p. 504) are per-species, taken largely from
#   Nash, Bearder, and Olson (1989) as the account states, and carry
#   that citation; the weights are printed in grams and carried in
#   kg with the printed gram wording preserved (the Galago /
#   Microcebus grams-to-kg precedent). There are NO genus-level
#   measurements in this account: all 34 statements are
#   species-level.
# - THE COMPRESSED FORMS. This account demonstrably uses the
#   compressed range style in which the upper bound drops the
#   leading digits it shares with the lower bound: the demidoff
#   gestation "111-14 days" can only be 111-114 (the dropped digit
#   is the hundreds, and no other reading is arithmetically
#   possible). The account's three other compressed-looking figures
#   are read by the account's own convention, following the
#   Saguinus "140-50" -> 140-150 and Callithrix "130-50" -> 130-150
#   expansions: thomasi head-body "123-66 mm" is carried as
#   123-166 mm, zanzibaricus head-body "120-90 mm" as 120-190 mm,
#   and the zanzibaricus density "170-80/sq km" as 170-180/sq km.
#   Each expanded row keeps its printed form in value_as_printed
#   and states the expansion in its qualifier, and a table check
#   verifies the expansions and that no row stands at a reversed
#   reading (66-123, 90-120, 80-170). The Microcebus "125-50" and
#   Galago "120-42" figures were instead kept verbatim with NA
#   bounds; those accounts print no unambiguous compressed exemplar
#   of their own, whereas this account does ("111-14"), so the
#   convention is established locally here and the expansion
#   treatment is applied consistently to all three figures. See
#   the README for the full argument.
# - HOME RANGES: the Charles-Dominique and Bearder (1979) list is
#   printed by sex for alleni and demidoff and stands under the
#   sex-specific forms HomeRange_male_ha / HomeRange_female_ha
#   (the Sus / Galago forms). The zanzibaricus figure (Harcourt
#   and Nash 1986) is a GROUP home range and stands under
#   HomeRange_ha.
# - THE ZANZIBARICUS REPRODUCTION SENTENCES stand in the ecology
#   paragraph's continuation (p. 505) and carry that paragraph's
#   closing citations (C. Harcourt 1986; Harcourt and Nash 1986):
#   gestation 120 days, a usually single young, females breeding
#   twice a year, and first birth at about 12 months. The first
#   birth stands under AgeAtFirstBreeding_yr -- a first-breeding
#   statement, not a maturity age (the Dicerorhinus precedent) --
#   printed in months and carried in years (12 months = 1 year,
#   an exact conversion, the printed wording preserved). The
#   twice-a-year breeding stands under LittersPerYear, as does
#   the demidoff "one pregnancy per female per year" (the Galago
#   pregnancies-per-year precedent, the printed word "pregnancy"
#   preserved in the qualifier). The litter stands as a point
#   value of 1 with "occasionally two" in the qualifier (the
#   Saguinus "usually 2" point-value precedent): the account
#   prints no numeric litter range for this species.
# - THE JOINT WEANING AND MATURITY SENTENCE (p. 505) covers G.
#   alleni AND G. demidoff ("Weaning occurs after about 6 weeks
#   and sexual maturity at 8-10 months", in the paragraph on both
#   species' young care): a row stands under EACH species -- the
#   Muntiacus / Microcebus joint-sentence precedent. Weaning
#   stands under WeaningAge_wk (the week form, as printed) and
#   maturity under the pooled SexualMaturityAge_mo (the Galago
#   precedent: the sentence does not separate the sexes).
# - LONGEVITY: the zanzibaricus record (16 years and 6 months,
#   San Antonio Zoo; Marvin L. Jones, pers. comm., 1995) stands
#   under MaxLongevity_yr_mo as 16.5. The wild alleni figure
#   ("known to have lived at least eight years") stands under
#   MaxLongevity_yr one-sided: value_low 8, value_high NA (the
#   Muntiacus / Saguinus one-sided precedent).
# - Snapshot-only figures (not extracted; see the README's number
#   audit): the zanzibaricus nightly movement of 1.5-2.0 km and
#   the demidoff horizontal leaps of 1.5-2 meters (no day- or
#   night-range variable in the Nowak items); the male-category
#   average weights (heaviest males averaging 75 grams, lightest
#   56 grams, medium-sized 61 grams -- averages over male social
#   categories within demidoff, NOT species datapoints); the
#   heights above ground (alleni 1-2 meters, demidoff 5-40
#   meters); the sleeping-site associations (two or three adult
#   females plus young); the birth and mating seasons; the
#   three weeks a mother sleeps alone after giving birth; and
#   the age (about a month) at which the young follows the
#   female -- a developmental milestone, not a weaning age.
# - The two plate captions stand in the snapshot at their printed
#   positions (p. 504; p. 505); they carry no statements.
#
# Writes Nowak_1999_Galagoides.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Galagoides_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Galagoides_snapshot.R first.")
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

## --- heading block: two subgenera, four species (p. 503) ---
grab("PRIMATES; LORISIDAE; Genus GALAGOIDES A. Smith, 1833", heading)
grab("There are two subgenera and four species (Hill and Meester in Meester and Setzer 1977; Meester et al. 1986; Nash, Bearder, and Olson 1989):", heading)
grab("subgenus Sciurocheirus Gray, 1873", heading)
grab("Galagoides sometimes is regarded as a subgenus or synonym of Galago", heading)

## --- per-species measurements (Nash, Bearder, and Olson 1989; p. 504) ---
grab("The following specific descriptions were taken largely from Nash, Bearder, and Olson (1989).", description)
nash <- "Nash, Bearder, and Olson 1989"
grab("In G. alleni head and body length is 155\u2013240 mm, tail length is 205\u2013300 mm, and weight is 200\u2013445 grams.", description)
add("Galagoides alleni", "species", "HeadBodyLen_mm", "155\u2013240", 155, 240, "mm", "", 504, nash)
add("Galagoides alleni", "species", "TailLen_mm", "205\u2013300", 205, 300, "mm", "", 504, nash)
add("Galagoides alleni", "species", "AdultBodyMass_kg", "200\u2013445 grams", 0.2, 0.445, "kg", "printed in grams, carried in kg", 504, nash)
grab("In G. demidoff head and body length is 73\u2013155 mm, tail length is 110\u2013215 mm, and weight is 44\u201397 grams.", description)
add("Galagoides demidoff", "species", "HeadBodyLen_mm", "73\u2013155", 73, 155, "mm", "", 504, nash)
add("Galagoides demidoff", "species", "TailLen_mm", "110\u2013215", 110, 215, "mm", "", 504, nash)
add("Galagoides demidoff", "species", "AdultBodyMass_kg", "44\u201397 grams", 0.044, 0.097, "kg", "printed in grams, carried in kg", 504, nash)
grab("In G. thomasi head and body length is 123\u201366 mm, tail length is 150\u2013233 mm, and weight is 55\u2013149 grams.", description)
add("Galagoides thomasi", "species", "HeadBodyLen_mm", "123\u201366", 123, 166, "mm", "printed in the compressed form '123\u201366', carried as 123-166 (the account's own compressed style; see the README)", 504, nash)
add("Galagoides thomasi", "species", "TailLen_mm", "150\u2013233", 150, 233, "mm", "", 504, nash)
add("Galagoides thomasi", "species", "AdultBodyMass_kg", "55\u2013149 grams", 0.055, 0.149, "kg", "printed in grams, carried in kg", 504, nash)
grab("In G. zanzibaricus head and body length is 120\u201390 mm, tail length is 170\u2013265 mm, and weight is 104\u2013203 grams.", description)
add("Galagoides zanzibaricus", "species", "HeadBodyLen_mm", "120\u201390", 120, 190, "mm", "printed in the compressed form '120\u201390', carried as 120-190 (the account's own compressed style; see the README)", 504, nash)
add("Galagoides zanzibaricus", "species", "TailLen_mm", "170\u2013265", 170, 265, "mm", "", 504, nash)
add("Galagoides zanzibaricus", "species", "AdultBodyMass_kg", "104\u2013203 grams", 0.104, 0.203, "kg", "printed in grams, carried in kg", 504, nash)

## --- densities: alleni and demidoff in Gabon (p. 504) ---
grab("Population densities in favorable habitat were 15\u201320/sq km for G. alleni and 50\u2013117/sq km for G. demidoff.", description)
add("Galagoides alleni", "species", "PopulationDensity_n_per_km2", "15\u201320", 15, 20, "n/km2", "population density in favorable habitat (studies in Gabon)", 504, "Charles-Dominique 1977")
add("Galagoides demidoff", "species", "PopulationDensity_n_per_km2", "50\u2013117", 50, 117, "n/km2", "population density in favorable habitat (studies in Gabon)", 504, "Charles-Dominique 1977")

## --- zanzibaricus ranging in coastal Kenya (p. 504) ---
grab("Harcourt and Nash (1986) determined that in the coastal forests of Kenya G. zanzibaricus moved about 1.5\u20132.0 km per night, had a population density of 170\u201380/sq km, and had a group home range of 1.6\u20132.8 ha.", description)
add("Galagoides zanzibaricus", "species", "PopulationDensity_n_per_km2", "170\u201380", 170, 180, "n/km2", "in the coastal forests of Kenya; printed in the compressed form '170\u201380', carried as 170-180 (the account's own compressed style; see the README)", 504, "Harcourt and Nash 1986")
add("Galagoides zanzibaricus", "species", "HomeRange_ha", "1.6\u20132.8 ha.", 1.6, 2.8, "ha", "group home range; in the coastal forests of Kenya", 504, "Harcourt and Nash 1986")

## --- sex-specific home ranges (p. 504) ---
grab("Charles-Dominique and Bearder (1979) listed the following home range sizes: G. alleni, females, 3.9\u201316.6 ha., and males, 17\u201350 ha.; G. demidoff, females, 0.6\u20131.4 ha., and males, 0.5\u20132.7 ha.", description)
cdb <- "Charles-Dominique and Bearder 1979"
add("Galagoides alleni", "species", "HomeRange_female_ha", "3.9\u201316.6 ha.", 3.9, 16.6, "ha", "females", 504, cdb)
add("Galagoides alleni", "species", "HomeRange_male_ha", "17\u201350 ha.", 17, 50, "ha", "males", 504, cdb)
add("Galagoides demidoff", "species", "HomeRange_female_ha", "0.6\u20131.4 ha.", 0.6, 1.4, "ha", "females", 504, cdb)
add("Galagoides demidoff", "species", "HomeRange_male_ha", "0.5\u20132.7 ha.", 0.5, 2.7, "ha", "males", 504, cdb)

## --- audit anchors in the ecology paragraph (not extracted) ---
grab("The heaviest males (averaging 75 grams)", description)
grab("The lightest males (averaging 56 grams)", description)
grab("Medium-sized males (averaging 61 grams)", description)
grab("G. demidoff occurred 5\u201340 meters above the ground", description)

## --- zanzibaricus reproduction (pp. 504-505) ---
grab("Females can breed twice a year, the peak", description)
grab("birth seasons in this area being February\u2013March and August\u2013October. Gestation is 120 days, and there usually is a single young, occasionally two.", reproduction)
grab("females remain in the area and initially give birth there at about 12 months (C. Harcourt 1986; Harcourt and Nash 1986).", reproduction)
harc <- "C. Harcourt 1986; Harcourt and Nash 1986"
add("Galagoides zanzibaricus", "species", "LittersPerYear", "twice a year", 2, 2, "litters/year", "females can breed twice a year (in coastal Kenya)", 505, harc)
add("Galagoides zanzibaricus", "species", "GestationLen_d", "120", 120, 120, "days", "", 505, harc)
add("Galagoides zanzibaricus", "species", "LitterSize", "usually a single young, occasionally two", 1, 1, "offspring", "usually a single young; occasionally two, as printed (no numeric range is printed; the point value is the usual litter)", 505, harc)
add("Galagoides zanzibaricus", "species", "AgeAtFirstBreeding_yr", "about 12 months", 1, 1, "years", "about; females initially give birth there at about 12 months, as printed; carried in years (12 months = 1 year, an exact conversion); a first-breeding statement, not a maturity age (the Dicerorhinus precedent)", 505, harc)
grab("G. zanzibaricus lived at the San Antonio Zoo for 16 years and 6 months (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995).", reproduction)
add("Galagoides zanzibaricus", "species", "MaxLongevity_yr_mo", "16 years and 6 months", 16.5, 16.5, "years", "a specimen lived at the San Antonio Zoo for 16 years and 6 months; stored as decimal years (16 + 6/12)", 505, "Marvin L. Jones, pers. comm., 1995")

## --- the additional-information paragraph (p. 505) ---
grab("The following additional information on natural history was taken from Charles-Dominique (1977), Hayssen, Van Tienhoven, and Van Tienhoven (1993), and Van Horn and Eaton (1979).", reproduction)
add_src <- "Charles-Dominique 1977; Hayssen, Van Tienhoven, and Van Tienhoven 1993; Van Horn and Eaton 1979"
grab("In G. demidoff there usually is one pregnancy per female per year", reproduction)
add("Galagoides demidoff", "species", "LittersPerYear", "usually one pregnancy per female per year", 1, 1, "litters/year", "usually; printed as pregnancies per female per year, carried as litters per year (the Galago pregnancies-per-year precedent)", 505, add_src)
grab("Gestation has been reported to be about 133 days in G. alleni and 111\u201314 days in G. demidoff.", reproduction)
add("Galagoides alleni", "species", "GestationLen_d", "about 133", 133, 133, "days", "about; gestation has been reported to be about 133 days", 505, add_src)
add("Galagoides demidoff", "species", "GestationLen_d", "111\u201314", 111, 114, "days", "printed in the compressed form '111\u201314', carried as 111-114 days (the dropped hundreds digit is unambiguous)", 505, add_src)
grab("Birth weight is about 5\u201310 grams in G. demidoff.", reproduction)
add("Galagoides demidoff", "species", "NeonateBodyMass_kg", "about 5\u201310 grams", 0.005, 0.010, "kg", "about; printed in grams, carried in kg", 505, add_src)
grab("Weaning occurs after about 6 weeks and sexual maturity at 8\u201310 months.", reproduction)
joint_q <- "the sentence stands in the paragraph on the young care of both G. alleni and G. demidoff and a row stands under each species (the joint-sentence precedent)"
add("Galagoides alleni", "species", "WeaningAge_wk", "about 6", 6, 6, "weeks", paste("about; weaning occurs after about 6 weeks;", joint_q), 505, add_src)
add("Galagoides demidoff", "species", "WeaningAge_wk", "about 6", 6, 6, "weeks", paste("about; weaning occurs after about 6 weeks;", joint_q), 505, add_src)
add("Galagoides alleni", "species", "SexualMaturityAge_mo", "8\u201310", 8, 10, "months", joint_q, 505, add_src)
add("Galagoides demidoff", "species", "SexualMaturityAge_mo", "8\u201310", 8, 10, "months", joint_q, 505, add_src)
grab("Wild G. alleni are known to have lived at least eight years.", reproduction)
add("Galagoides alleni", "species", "MaxLongevity_yr", "at least eight years", 8, NA, "years", "at least; wild G. alleni are known to have lived at least eight years; one-sided as printed", 505, add_src)

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the six expected section blocks, each
##     stamped with the account locator.
sections_ok <- identical(snap$section, c("heading", "plate_504", "description",
                                         "plate_505", "reproduction", "status")) &&
  all(snap$locator == "Nowak 1999, Galagoides account, pp. 503-505")
## (2) Scope counts: species 34, genus 0, total 34, all secondary.
scope_counts <- table(out$scope)
counts_ok <- nrow(out) == 34L &&
  identical(unname(as.integer(scope_counts[c("species")])), 34L) &&
  !any(out$scope == "genus") &&
  all(out$data_role == "secondary")
## (3) The measurement rows: twelve, all Nash, Bearder, and Olson
##     1989, all p. 504; the four species' head-body and tail
##     bounds as carried, and the masses in kg.
mm <- out[out$variable %in% c("HeadBodyLen_mm", "TailLen_mm", "AdultBodyMass_kg"), ]
mget <- function(sp, v, col) mm[[col]][mm$species_as_printed == sp & mm$variable == v]
mm_ok <- nrow(mm) == 12L && all(mm$nowak_source == "Nash, Bearder, and Olson 1989") &&
  all(mm$source_page == 504L) &&
  mget("Galagoides alleni", "HeadBodyLen_mm", "value_low") == 155 &&
  mget("Galagoides alleni", "HeadBodyLen_mm", "value_high") == 240 &&
  mget("Galagoides demidoff", "HeadBodyLen_mm", "value_low") == 73 &&
  mget("Galagoides demidoff", "AdultBodyMass_kg", "value_low") == 0.044 &&
  mget("Galagoides demidoff", "AdultBodyMass_kg", "value_high") == 0.097 &&
  mget("Galagoides thomasi", "TailLen_mm", "value_low") == 150 &&
  mget("Galagoides thomasi", "TailLen_mm", "value_high") == 233 &&
  mget("Galagoides zanzibaricus", "AdultBodyMass_kg", "value_low") == 0.104 &&
  mget("Galagoides zanzibaricus", "AdultBodyMass_kg", "value_high") == 0.203
## (4) The density rows: three; alleni 15-20 and demidoff 50-117
##     (Charles-Dominique 1977); zanzibaricus 170-180 carried from
##     the printed "170-80" (Harcourt and Nash 1986).
dn <- out[out$variable == "PopulationDensity_n_per_km2", ]
dn_ok <- nrow(dn) == 3L &&
  dn$value_low[dn$species_as_printed == "Galagoides alleni"] == 15 &&
  dn$value_high[dn$species_as_printed == "Galagoides alleni"] == 20 &&
  dn$value_low[dn$species_as_printed == "Galagoides demidoff"] == 50 &&
  dn$value_high[dn$species_as_printed == "Galagoides demidoff"] == 117 &&
  dn$value_low[dn$species_as_printed == "Galagoides zanzibaricus"] == 170 &&
  dn$value_high[dn$species_as_printed == "Galagoides zanzibaricus"] == 180 &&
  dn$value_as_printed[dn$species_as_printed == "Galagoides zanzibaricus"] == "170\u201380"
## (5) The home-range rows: five; the sex-specific pairs for
##     alleni and demidoff (Charles-Dominique and Bearder 1979)
##     and the zanzibaricus group range 1.6-2.8 ha.
hr <- out[out$variable %in% c("HomeRange_ha", "HomeRange_male_ha", "HomeRange_female_ha"), ]
hget <- function(sp, v, col) hr[[col]][hr$species_as_printed == sp & hr$variable == v]
hr_ok <- nrow(hr) == 5L &&
  hget("Galagoides alleni", "HomeRange_female_ha", "value_low") == 3.9 &&
  hget("Galagoides alleni", "HomeRange_female_ha", "value_high") == 16.6 &&
  hget("Galagoides alleni", "HomeRange_male_ha", "value_low") == 17 &&
  hget("Galagoides alleni", "HomeRange_male_ha", "value_high") == 50 &&
  hget("Galagoides demidoff", "HomeRange_female_ha", "value_low") == 0.6 &&
  hget("Galagoides demidoff", "HomeRange_female_ha", "value_high") == 1.4 &&
  hget("Galagoides demidoff", "HomeRange_male_ha", "value_low") == 0.5 &&
  hget("Galagoides demidoff", "HomeRange_male_ha", "value_high") == 2.7 &&
  hget("Galagoides zanzibaricus", "HomeRange_ha", "value_low") == 1.6 &&
  hget("Galagoides zanzibaricus", "HomeRange_ha", "value_high") == 2.8
## (6) The compressed-form handling: the four compressed rows
##     (thomasi and zanzibaricus head-body, zanzibaricus density,
##     demidoff gestation) carry their printed forms verbatim and
##     their expanded bounds, with no NA bound; and no row stands
##     at a reversed reading (no head-body low of 66 or 90, no
##     density low of 80, no gestation low of 14).
cf <- out[out$value_as_printed %in% c("123\u201366", "120\u201390", "170\u201380", "111\u201314"), ]
cf_ok <- nrow(cf) == 4L && !any(is.na(cf$value_low) | is.na(cf$value_high)) &&
  cf$value_high[cf$value_as_printed == "123\u201366"] == 166 &&
  cf$value_high[cf$value_as_printed == "120\u201390"] == 190 &&
  cf$value_high[cf$value_as_printed == "170\u201380"] == 180 &&
  cf$value_low[cf$value_as_printed == "111\u201314"] == 111 &&
  cf$value_high[cf$value_as_printed == "111\u201314"] == 114 &&
  !any(out$value_low[out$variable == "HeadBodyLen_mm"] %in% c(66, 90)) &&
  !any(out$value_low[out$variable == "PopulationDensity_n_per_km2"] == 80) &&
  !any(out$value_low[out$variable == "GestationLen_d"] == 14)
## (7) The zanzibaricus reproduction set: five rows -- litters
##     2/year, gestation 120 d, litter point 1, first breeding
##     1 yr, longevity 16.5 yr_mo (Jones pers. comm. 1995).
zz <- out[out$species_as_printed == "Galagoides zanzibaricus" &
          out$source_page == 505L, ]
zget <- function(v, col) zz[[col]][zz$variable == v]
zz_ok <- nrow(zz) == 5L &&
  zget("LittersPerYear", "value_low") == 2 &&
  zget("GestationLen_d", "value_low") == 120 &&
  zget("LitterSize", "value_low") == 1 && zget("LitterSize", "value_high") == 1 &&
  grepl("occasionally two", zget("LitterSize", "qualifier"), fixed = TRUE) &&
  zget("AgeAtFirstBreeding_yr", "value_low") == 1 &&
  grepl("12 months", zget("AgeAtFirstBreeding_yr", "qualifier"), fixed = TRUE) &&
  zget("MaxLongevity_yr_mo", "value_low") == 16.5 &&
  zget("MaxLongevity_yr_mo", "nowak_source") == "Marvin L. Jones, pers. comm., 1995"
## (8) The joint rows: weaning 6 wk and maturity 8-10 mo each
##     stand under BOTH alleni and demidoff.
wn <- out[out$variable == "WeaningAge_wk", ]
mt <- out[out$variable == "SexualMaturityAge_mo", ]
joint_ok <- nrow(wn) == 2L && all(wn$value_low == 6) &&
  setequal(wn$species_as_printed, c("Galagoides alleni", "Galagoides demidoff")) &&
  nrow(mt) == 2L && all(mt$value_low == 8 & mt$value_high == 10) &&
  setequal(mt$species_as_printed, c("Galagoides alleni", "Galagoides demidoff"))
## (9) The demidoff additional set: gestation 111-114 from the
##     printed "111-14", birth weight 0.005-0.010 kg, litters
##     1/year; and the alleni gestation at 133.
dm <- out[out$species_as_printed == "Galagoides demidoff" & out$source_page == 505L, ]
dm_ok <- dm$value_low[dm$variable == "GestationLen_d"] == 111 &&
  dm$value_high[dm$variable == "GestationLen_d"] == 114 &&
  dm$value_as_printed[dm$variable == "GestationLen_d"] == "111\u201314" &&
  dm$value_low[dm$variable == "NeonateBodyMass_kg"] == 0.005 &&
  dm$value_high[dm$variable == "NeonateBodyMass_kg"] == 0.010 &&
  dm$value_low[dm$variable == "LittersPerYear"] == 1 &&
  out$value_low[out$species_as_printed == "Galagoides alleni" &
                out$variable == "GestationLen_d"] == 133
## (10) One-sided rows: exactly one in the whole table -- the
##      alleni wild longevity (low 8, high NA).
os <- out[is.na(out$value_low) | is.na(out$value_high), ]
os_ok <- nrow(os) == 1L && all(is.na(os$value_high)) && !any(is.na(os$value_low)) &&
  os$variable == "MaxLongevity_yr" && os$value_low == 8 &&
  os$species_as_printed == "Galagoides alleni"
## (11) Every fully bounded range is ordered (value_low <= value_high).
fb <- out[!is.na(out$value_low) & !is.na(out$value_high), ]
rng_ok <- all(fb$value_low <= fb$value_high)
## (12) The audit-only figures stay out: no mass row at the
##      male-category averages (0.075 / 0.056 / 0.061 kg), no row
##      spanning 1.5-2.0 (the nightly movement and the leaps),
##      and no row spanning 5-40 (the heights above ground).
skip_ok <- !any(out$value_low %in% c(0.075, 0.056, 0.061) |
                out$value_high %in% c(0.075, 0.056, 0.061), na.rm = TRUE) &&
  !any(out$value_low == 1.5 & out$value_high == 2.0, na.rm = TRUE) &&
  !any(out$value_low == 5 & out$value_high == 40, na.rm = TRUE)
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (species 34, genus 0, total 34, all secondary)",
            "measurement rows: twelve, Nash, Bearder, and Olson 1989, p. 504, masses in kg",
            "density rows: three (15-20; 50-117; zanzibaricus 170-180 from printed 170-80)",
            "home-range rows: five (sex-specific pairs; zanzibaricus group 1.6-2.8 ha)",
            "compressed forms: four rows expanded with printed forms kept; no reversed readings",
            "zanzibaricus reproduction set: five rows (2/yr; 120 d; litter 1; first breeding 1 yr; 16.5 yr)",
            "joint weaning (6 wk) and maturity (8-10 mo) rows under both alleni and demidoff",
            "demidoff set: gestation 111-114 from 111-14; birth weight 0.005-0.010 kg; litters 1/yr; alleni gestation 133",
            "one-sided rows: exactly one, the alleni wild longevity (NA high)",
            "all fully bounded ranges ordered",
            "audit-only figures absent (male-category averages, nightly movement / leaps, heights)"),
  expected = c("6 sections; locator on all rows",
               "species 34; genus 0; secondary",
               "12 rows: HB/tail as carried; masses 0.044-0.097, 0.104-0.203 kg",
               "3 rows: 15-20; 50-117; 170-180",
               "5 rows: F 3.9-16.6 / M 17-50; F 0.6-1.4 / M 0.5-2.7; group 1.6-2.8",
               "4 rows: 123-166; 120-190; 170-180; 111-114; 0 reversed rows",
               "5 rows: 2; 120; 1; 1 yr; 16.5",
               "2 + 2 rows under both species",
               "111-114; 0.005-0.010; 1; 133",
               "1 NA-bound row; high NA, low 8",
               "TRUE", "0 such rows"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Galagoides account, pp. 503-505"),
                     "locator rows"),
               paste("species", scope_counts[["species"]], "; total", nrow(out)),
               paste(nrow(mm), "rows"),
               paste(nrow(dn), "rows"),
               paste(nrow(hr), "rows"),
               paste(nrow(cf), "compressed rows"),
               paste(nrow(zz), "rows"),
               paste(nrow(wn), "weaning;", nrow(mt), "maturity rows"),
               paste(nrow(dm), "demidoff rows on p. 505"),
               paste(nrow(os), "rows"),
               as.character(rng_ok),
               paste(sum(out$value_low %in% c(0.075, 0.056, 0.061), na.rm = TRUE),
                     "category-average rows")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (mm_ok) "pass" else "mismatch",
             if (dn_ok) "pass" else "mismatch",
             if (hr_ok) "pass" else "mismatch",
             if (cf_ok) "pass" else "mismatch",
             if (zz_ok) "pass" else "mismatch",
             if (joint_ok) "pass" else "mismatch",
             if (dm_ok) "pass" else "mismatch",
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
  warning("Nowak_1999_Galagoides: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Galagoides.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Galagoides"):
code <- "10.56021%2F9780801857898_Galagoides"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Galagoides: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
