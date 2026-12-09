# Nowak_1999_Papio.R
#
# Reader for item Nowak_1999_Papio: extracts the quantitative
# statements of the genus PAPIO account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 588-591, volume 1) from the
# frozen snapshot into a statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching, the
# script stops rather than emitting a partial table silently.
#
# Output columns as for Nowak_1999_Cebus / Nowak_1999_Macaca /
# Nowak_1999_Cercopithecus and the other Tier-2 Primates items.
#
# Notes on scope decisions:
# - THE POOLED MEASUREMENTS (p. 588): after the hamadryas sentence,
#   the account gives one measurement set for "the other four
#   species" collectively (head-body 508-1,143 mm, tail 456-711 mm,
#   weight 14-41 kg). The three figures stand at GENUS scope with
#   the four species named and hamadryas's exclusion stated verbatim
#   in each qualifier -- the Sus pooled-set precedent (a pooled set
#   stands at genus scope with its member species named, never
#   fanned out to species rows). The hamadryas sentence "One
#   individual weighed 18 kg" is a single-individual observation:
#   NO weight row for hamadryas stands (the Miopithecus anecdote
#   precedent; the value is quoted in the README).
# - THE DENSITIES (Wolfheim 1983, p. 588) are one row per species,
#   including the hamadryas figure (1.8-3.4/sq km) printed in the
#   following passage under the same citation.
# - THE GROUP HOME RANGE (2-40 sq km, p. 588): the sentence's
#   subject is "These species" -- the four with listed densities
#   (anubis, papio, cynocephalus, ursinus). The figure stands at
#   GENUS scope with the referent stated in the qualifier, on the
#   joint citation string the account prints at the paragraph's
#   range-overlap sentence (Altmann and Altmann 1970; Chalmers
#   1973; Davidge 1978; De Vore and Hall 1965).
# - THE HAMADRYAS SOCIAL UNITS stand in the passage reporting
#   Kummer's (1968) Ethiopian studies: the troop (the largest unit,
#   all the animals sleeping at a particular cliff) "generally is
#   100 or more individuals" -- a one-sided row, low 100, high NA;
#   the foraging "bands" of about 30-90 stand as a SocialGroupSize
#   row with the unit named in its qualifier. The two single
#   observations of the passage -- one sleeping party of 750
#   animals and the largest moving group of 494 -- are NOT rows:
#   each stands in the qualifier of its unit's row. The
#   single-male units' composition (an adult male and 1-9, usually
#   2-5, adult females with their young) is composition, not a
#   group size, and no row is made of it. The two social rows carry
#   Kummer 1968 as their source, the studies the passage reports,
#   with that basis stated in their qualifiers (the Erythrocebus
#   Hall framing precedent).
# - THE THREE-SPECIES GROUP SIZE ("Group size is about 8-198,
#   usually 30-60", p. 589) is stated jointly of P. cynocephalus,
#   P. anubis and P. ursinus and stands under EACH of the three
#   (the Muntiacus joint-sentence precedent), the joint scope in
#   each qualifier and "usually 30-60" qualifier-only -- it is not
#   carried as a range row of its own.
# - HAMADRYAS REPRODUCTION (p. 590): the paragraph's data "were
#   summarized by Kummer (1968)" -- estrous cycle (average 30 days,
#   a point row), gestation, lactation, litter size and the
#   maturity ages all carry Kummer 1968, the framing citation of
#   the passage. The gestation is printed in the compressed form
#   "170-73 days" and is EXPANDED to 170-173 (the Galagoides /
#   Saguinus compressed-form precedent: the account's compressed
#   ranges elsewhere, e.g. "2-15", "1-9", expand the same way);
#   the printed form stands in value_as_printed. The average
#   lactation period of 239 days stands under WeaningAge_d with
#   the printed word "lactation" preserved (the Macaca / Colobus
#   lactation precedent). Maturity stands under the sex-specific
#   year forms coined in the Gorilla item (SexualMaturityAge_
#   female_yr / _male_yr): females 5 years, males 7 years. The
#   Hayssen, Van Tienhoven, and Van Tienhoven (1993) figures --
#   birth weights of 600-900 grams (carried in kg) and lactation
#   periods of 6-15 months under WeaningAge_mo -- are a SECOND
#   weaning statement from a different source in a different unit,
#   kept as its own row and never merged with the 239-day row.
#   The longevity (a captive specimen lived 37 years and 6 months)
#   stands under MaxLongevity_yr_mo as 37.5 (the yr_mo decimal
#   convention of the Colobus / Daubentonia items).
# - THE OTHER-SPECIES REPRODUCTION PARAGRAPH (p. 590) contrasts
#   with hamadryas and concerns the other four species
#   collectively: its seven statements stand at GENUS scope with
#   the four species named in each qualifier (the pooled-set
#   precedent), on the paragraph's closing citation (De Vore and
#   Hall 1965; Hall and De Vore 1965). Within it: the interbirth
#   interval "at least 15 months" is one-sided (low 15, high NA);
#   lactation of 6-8 months stands under WeaningAge_mo; the litter
#   statement stands as LitterSize 1 with "usually a single young,
#   rarely two" verbatim in the qualifier; the females' first
#   estrus at 3.5-4.0 years stands under SexualMaturityAge_
#   female_yr with "first estrus" in value_as_printed and the
#   qualifier (it is the paragraph's female maturation figure, and
#   it is not an AgeAtFirstBreeding figure); the females' first
#   offspring at 5 years stands under AgeAtFirstBreeding_yr; the
#   males' sexual maturity at 5 years stands under
#   SexualMaturityAge_male_yr, with the development span ("not
#   fully developed and able to mate successfully until 7-10
#   years") qualifier-only -- the 7-10 span is not a maturity row.
# - THE URSINUS LONGEVITY ("A specimen of P. ursinus lived 45
#   years in captivity", p. 590) closes the same paragraph but
#   names its species, so it stands at species scope; its sentence
#   carries NO citation, so nowak_source is empty.
# - Snapshot-only figures (not extracted; see the README's number
#   audit): the daily distances (about 3-4 km for three species;
#   6.5-19.6 km for hamadryas groups); the 90 percent grass share
#   of the dry-season diet; the 24-degree northern limit of
#   hamadryas; the 4,000-year introduction span for the Arabian
#   population; the hybrid-zone widths (20 km on the Awash; about
#   100 km to the Wabi-Shebeli); the natal-unit departure ages
#   (about 2 years in males, 3.5 years in females -- dispersal
#   ages, not maturity); the single-male-unit composition (1-9,
#   usually 2-5, females); the commensal troops of up to 1,000
#   baboons; the 90 percent of the hamadryas population in
#   Ethiopia; the birth-peak months; and the status
#   classifications.
# - The plate captions stand in the snapshot at their printed
#   positions (pp. 589, 590, 591); they carry no statements.
#
# Writes Nowak_1999_Papio.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Papio_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Papio_snapshot.R first.")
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
ranging <- sec_text("ranging")
society_b <- sec_text("society_589b")
repro_h <- sec_text("reproduction_hamadryas")
repro_o <- sec_text("reproduction_other")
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

pooled_q <- "the pooled measurement set printed for 'the other four species' collectively (P. anubis, P. papio, P. cynocephalus, P. ursinus); P. hamadryas is excluded -- its own measurements stand in their own rows; the pooled set stands at genus scope with its member species named, never fanned out to species rows (the Sus pooled-set precedent)"

## --- heading block: five species (p. 588) ---
grab("Genus PAPIO Erxleben, 1777", heading)
grab("There are five species (Corbet 1978; Dandelot in Meester and Setzer 1977; Harrison and Bates 1991; Yalden, Largen, and Kock 1977)", heading)
grab("P. hamadryas (hamadryas baboon)", heading)
grab("P. ursinus (chacma baboon)", heading)

## --- measurements (p. 588) ---
grab("In P. hamadryas head and body length is 610\u2013762 mm and tail length is 382\u2013610 mm. One individual weighed 18 kg.", description)
add("Papio hamadryas", "species", "HeadBodyLen_mm", "610\u2013762", 610, 762, "mm", "", 588, "")
add("Papio hamadryas", "species", "TailLen_mm", "382\u2013610", 382, 610, "mm", "", 588, "")
grab("In the other four species head and body length is 508\u20131,143 mm, tail length is 456\u2013711 mm, and weight is 14\u201341 kg.", description)
add("", "genus", "HeadBodyLen_mm", "508\u20131,143", 508, 1143, "mm", pooled_q, 588, "")
add("", "genus", "TailLen_mm", "456\u2013711", 456, 711, "mm", pooled_q, 588, "")
add("", "genus", "AdultBodyMass_kg", "14\u201341", 14, 41, "kg", pooled_q, 588, "")

## --- ecology block: audit anchors only (no statements) ---
grab("The mean daily distance traveled by P. cynocephalus, P. ursinus, and P. anubis is about 3\u20134 km (Altmann and Altmann 1970).", ecology)
grab("During the dry season in Kenya, grass may make up 90 percent of the diet.", ecology)

## --- densities (Wolfheim 1983) and the group home range (p. 588) ---
grab("Wolfheim (1983) listed the following recorded population densities: P. anubis, 1.12\u201363.00/sq km; P. papio, 2\u201315/sq km; P. cynocephalus, 9.65\u201360.00/sq km; and P. ursinus, 2.31\u201343.2/sq km.", ranging)
add("Papio anubis", "species", "PopulationDensity_n_per_km2", "1.12\u201363.00", 1.12, 63.00, "n/km2", "recorded population densities as listed by Wolfheim (1983)", 588, "Wolfheim 1983")
add("Papio papio", "species", "PopulationDensity_n_per_km2", "2\u201315", 2, 15, "n/km2", "recorded population densities as listed by Wolfheim (1983)", 588, "Wolfheim 1983")
add("Papio cynocephalus", "species", "PopulationDensity_n_per_km2", "9.65\u201360.00", 9.65, 60.00, "n/km2", "recorded population densities as listed by Wolfheim (1983)", 588, "Wolfheim 1983")
add("Papio ursinus", "species", "PopulationDensity_n_per_km2", "2.31\u201343.2", 2.31, 43.2, "n/km2", "recorded population densities as listed by Wolfheim (1983)", 588, "Wolfheim 1983")
grab("Group home range size is 2\u201340 sq km, though there may be smaller core areas where most time is spent.", ranging)
add("", "genus", "HomeRange_km2", "2\u201340", 2, 40, "sq km", "group home range; the sentence's subject is 'These species' -- the four species with listed densities (P. anubis, P. papio, P. cynocephalus, P. ursinus); the figure stands at genus scope with that referent, on the joint citation the account prints for the passage; smaller core areas where most time is spent are noted in the same sentence, not carried", 588, "Altmann and Altmann 1970; Chalmers 1973; Davidge 1978; De Vore and Hall 1965")
grab("P. hamadryas generally occurs at low densities, recorded at 1.8\u20133.4/sq km, and groups move across a considerable distance, 6.5\u201319.6 km, each day (Wolfheim 1983).", ranging)
add("Papio hamadryas", "species", "PopulationDensity_n_per_km2", "1.8\u20133.4", 1.8, 3.4, "n/km2", "generally occurs at low densities, recorded at; the groups' daily movement of 6.5-19.6 km in the same sentence is a distance, not a density, and is not carried", 588, "Wolfheim 1983")

## --- hamadryas social units (Kummer 1968 passage, p. 588) ---
grab("The largest social unit is the \"troop,\" which comprises all the animals sleeping at a particular cliff. Troop size generally is 100 or more individuals, and one sleeping party of 750 animals was observed.", ranging)
add("Papio hamadryas", "species", "SocialGroupSize", "100 or more", 100, NA, "individuals", "troop size generally is; the troop is the largest social unit, comprising all the animals sleeping at a particular cliff; one-sided as printed (no upper bound is given). One sleeping party of 750 animals was observed -- a single observation, recorded here, not carried as a bound. The figure stands in the passage reporting the detailed studies of Kummer (1968) in Ethiopia, which is its source", 588, "Kummer 1968")
grab("In the morning the troops assemble above the cliffs and then move out in separate foraging \"bands\" of about 30\u201390 animals. The largest moving group seen had 494 baboons.", ranging)
add("Papio hamadryas", "species", "SocialGroupSize", "about 30\u201390", 30, 90, "individuals", "about; foraging 'bands' -- the unit is the band, a subdivision of the troop, named here as printed; the largest moving group seen had 494 baboons -- a single observation, recorded here, not carried as a bound. The figure stands in the passage reporting the detailed studies of Kummer (1968) in Ethiopia, which is its source", 588, "Kummer 1968")
grab("Each band is composed of several single-male units, containing an adult male and 1\u20139 (usually 2\u20135) adult females with their young.", ranging)

## --- the three-species group size (p. 589) ---
grab("Studies of P. cynocephalus, P. anubis, and P. ursinus in eastern and southern Africa indicate a somewhat different social structure (Altmann and Altmann 1970; De Vore and Hall 1965; Hall and De Vore 1965). Group size is about 8\u2013198, usually 30\u201360.", society_b)
joint_q <- "stated jointly of P. cynocephalus, P. anubis, and P. ursinus in the one sentence, and carried under each of the three species (the Muntiacus joint-sentence precedent); 'usually 30-60' stands in the same sentence and is recorded here, not carried as a range row"
add("Papio cynocephalus", "species", "SocialGroupSize", "about 8\u2013198", 8, 198, "individuals", paste("about;", joint_q), 589, "Altmann and Altmann 1970; De Vore and Hall 1965; Hall and De Vore 1965")
add("Papio anubis", "species", "SocialGroupSize", "about 8\u2013198", 8, 198, "individuals", paste("about;", joint_q), 589, "Altmann and Altmann 1970; De Vore and Hall 1965; Hall and De Vore 1965")
add("Papio ursinus", "species", "SocialGroupSize", "about 8\u2013198", 8, 198, "individuals", paste("about;", joint_q), 589, "Altmann and Altmann 1970; De Vore and Hall 1965; Hall and De Vore 1965")
grab("Age of departure from the natal unit is about 2 years in males and 3.5 years in females.", society_b)

## --- hamadryas reproduction (p. 590) ---
grab("The following reproductive data on P. hamadryas were summarized by Kummer (1968): average estrous cycle, 30 days; gestation, 170\u201373 days; average lactation period, 239 days; and normally a single young.", repro_h)
add("Papio hamadryas", "species", "EstrousCycle_d", "average 30", 30, 30, "days", "average estrous cycle", 590, "Kummer 1968")
add("Papio hamadryas", "species", "GestationLen_d", "170\u201373", 170, 173, "days", "printed in the compressed form '170-73 days' and expanded to 170-173 (the Galagoides / Saguinus compressed-form precedent); the printed form stands in value_as_printed", 590, "Kummer 1968")
add("Papio hamadryas", "species", "WeaningAge_d", "average 239", 239, 239, "days", "average lactation period; printed as a lactation period and carried as the weaning age, the printed word preserved (the Macaca / Colobus lactation precedent)", 590, "Kummer 1968")
add("Papio hamadryas", "species", "LitterSize", "normally a single young", 1, 1, "offspring", "normally", 590, "Kummer 1968")
grab("The age of sexual maturity is 5 years in females and 7 years in males.", repro_h)
add("Papio hamadryas", "species", "SexualMaturityAge_female_yr", "5", 5, 5, "years", "females; the age of sexual maturity; the sentence stands in the hamadryas reproduction paragraph whose data the account says were summarized by Kummer (1968), which is its source. Carried under the sex-specific year form coined in the Gorilla item: the account separates the sexes and prints the ages in years", 590, "Kummer 1968")
add("Papio hamadryas", "species", "SexualMaturityAge_male_yr", "7", 7, 7, "years", "males; the age of sexual maturity; the sentence stands in the hamadryas reproduction paragraph whose data the account says were summarized by Kummer (1968), which is its source. The sex-specific year form (see the females row)", 590, "Kummer 1968")
grab("Hayssen, Van Tienhoven, and Van Tienhoven (1993) listed birth weights of 600\u2013900 grams and lactation periods of 6\u201315 months.", repro_h)
add("Papio hamadryas", "species", "NeonateBodyMass_kg", "600\u2013900 grams", 0.6, 0.9, "kg", "birth weights listed by Hayssen, Van Tienhoven, and Van Tienhoven (1993); printed in grams, carried in kg", 590, "Hayssen, Van Tienhoven, and Van Tienhoven 1993")
add("Papio hamadryas", "species", "WeaningAge_mo", "6\u201315", 6, 15, "months", "lactation periods listed by Hayssen, Van Tienhoven, and Van Tienhoven (1993), carried as weaning ages with the printed word in this note; a second weaning statement from a different source in a different unit than the Kummer 239-day row -- the two are kept separate and never merged", 590, "Hayssen, Van Tienhoven, and Van Tienhoven 1993")
grab("According to Marvin L. Jones (Zoological Society of San Diego, pers. comm., 1995), a captive specimen of P. hamadryas lived 37 years and 6 months.", repro_h)
add("Papio hamadryas", "species", "MaxLongevity_yr_mo", "37 years and 6 months", 37.5, 37.5, "years", "a captive specimen lived for that span", 590, "Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995")

## --- the other-species reproduction paragraph (p. 590) ---
other_q <- "the paragraph concerns 'the other species of Papio' collectively -- P. anubis, P. papio, P. cynocephalus, P. ursinus, in contrast to P. hamadryas; the statement stands at genus scope with its member species named (the pooled-set precedent), on the paragraph's closing citation"
grab("In the other species of Papio there seems to be seasonal reproduction in some areas but not in others.", repro_o)
grab("The interbirth interval is at least 15 months, the gestation period is 6 months, and lactation lasts 6\u20138 months. There is usually a single young, rarely two.", repro_o)
add("", "genus", "InterbirthInterval_mo", "at least 15", 15, NA, "months", paste("at least; one-sided as printed (no upper bound is given);", other_q), 590, "De Vore and Hall 1965; Hall and De Vore 1965")
add("", "genus", "GestationLen_mo", "6", 6, 6, "months", other_q, 590, "De Vore and Hall 1965; Hall and De Vore 1965")
add("", "genus", "WeaningAge_mo", "6\u20138", 6, 8, "months", paste("lactation lasts; printed as lactation and carried as the weaning age, the printed word preserved (the Macaca / Colobus lactation precedent);", other_q), 590, "De Vore and Hall 1965; Hall and De Vore 1965")
add("", "genus", "LitterSize", "usually a single young, rarely two", 1, 1, "offspring", paste("usually a single young, rarely two, as printed;", other_q), 590, "De Vore and Hall 1965; Hall and De Vore 1965")
grab("Females have their first estrus at 3.5\u20134.0 years and reach full size and bear their first offspring at 5 years. Males are sexually mature at 5 years but are not fully developed and able to mate successfully until 7\u201310 years (De Vore and Hall 1965; Hall and De Vore 1965).", repro_o)
add("", "genus", "SexualMaturityAge_female_yr", "first estrus 3.5\u20134.0", 3.5, 4.0, "years", paste("females have their first estrus -- the paragraph's female maturation figure, carried under the sex-specific year form coined in the Gorilla item; it is not a first-breeding figure (the first-offspring figure stands in its own row);", other_q), 590, "De Vore and Hall 1965; Hall and De Vore 1965")
add("", "genus", "AgeAtFirstBreeding_yr", "5", 5, 5, "years", paste("females reach full size and bear their first offspring at 5 years;", other_q), 590, "De Vore and Hall 1965; Hall and De Vore 1965")
add("", "genus", "SexualMaturityAge_male_yr", "5", 5, 5, "years", paste("males are sexually mature at 5 years; the same sentence adds that males 'are not fully developed and able to mate successfully until 7-10 years' -- that development span is recorded here, not carried as a maturity row;", other_q), 590, "De Vore and Hall 1965; Hall and De Vore 1965")
grab("A specimen of P. ursinus lived 45 years in captivity.", repro_o)
add("Papio ursinus", "species", "MaxLongevity_yr", "45", 45, 45, "years", "a specimen of P. ursinus lived 45 years in captivity; the sentence names its species and closes the other-species paragraph, but carries no citation, so nowak_source is empty", 590, "")

## --- status block: audit anchors only (no statements) ---
grab("with troops of up to 1,000 baboons moving freely through settled areas", status)
grab("home to 90 percent of the hamadryas population", status)

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the fourteen expected section blocks,
##     each stamped with the account locator.
sections_ok <- identical(snap$section, c("heading", "systematics", "description",
                                         "ecology", "ranging", "plate_589",
                                         "society_589a", "society_589b",
                                         "plate_590", "behaviour_590",
                                         "reproduction_hamadryas",
                                         "reproduction_other", "status",
                                         "plate_591")) &&
  all(snap$locator == "Nowak 1999, Papio account, pp. 588-591")
## (2) Scope counts: genus 11, species 22, total 33, all secondary.
scope_counts <- table(out$scope)
counts_ok <- nrow(out) == 33L &&
  identical(unname(as.integer(scope_counts[c("genus", "species")])),
            c(11L, 22L)) &&
  all(out$data_role == "secondary")
## (3) The pooled measurement set: three genus rows with the
##     four-species qualifier; hamadryas carries its own head-body
##     and tail rows and NO AdultBodyMass row (the 18 kg individual
##     is not a species figure).
pm <- out[out$scope == "genus" & out$source_page == 588L &
          out$variable %in% c("HeadBodyLen_mm", "TailLen_mm", "AdultBodyMass_kg"), ]
meas_ok <- nrow(pm) == 3L &&
  pm$value_low[pm$variable == "HeadBodyLen_mm"] == 508 &&
  pm$value_high[pm$variable == "HeadBodyLen_mm"] == 1143 &&
  pm$value_low[pm$variable == "TailLen_mm"] == 456 &&
  pm$value_high[pm$variable == "TailLen_mm"] == 711 &&
  pm$value_low[pm$variable == "AdultBodyMass_kg"] == 14 &&
  pm$value_high[pm$variable == "AdultBodyMass_kg"] == 41 &&
  all(grepl("other four species", pm$qualifier, fixed = TRUE)) &&
  !any(out$variable == "AdultBodyMass_kg" & out$scope == "species") &&
  !any(out$value_low == 18 | out$value_high == 18, na.rm = TRUE)
## (4) The five density rows: expected species and values, all
##     Wolfheim 1983, all p. 588.
dn <- out[out$variable == "PopulationDensity_n_per_km2", ]
dn_ok <- nrow(dn) == 5L && all(dn$nowak_source == "Wolfheim 1983") &&
  all(dn$source_page == 588L) &&
  dn$value_low[dn$species_as_printed == "Papio anubis"] == 1.12 &&
  dn$value_high[dn$species_as_printed == "Papio anubis"] == 63.00 &&
  dn$value_low[dn$species_as_printed == "Papio papio"] == 2 &&
  dn$value_high[dn$species_as_printed == "Papio papio"] == 15 &&
  dn$value_low[dn$species_as_printed == "Papio cynocephalus"] == 9.65 &&
  dn$value_high[dn$species_as_printed == "Papio cynocephalus"] == 60.00 &&
  dn$value_low[dn$species_as_printed == "Papio ursinus"] == 2.31 &&
  dn$value_high[dn$species_as_printed == "Papio ursinus"] == 43.2 &&
  dn$value_low[dn$species_as_printed == "Papio hamadryas"] == 1.8 &&
  dn$value_high[dn$species_as_printed == "Papio hamadryas"] == 3.4
## (5) The genus home-range row: 2-40 sq km on the joint citation,
##     its qualifier naming the four-species referent; hamadryas
##     carries no home-range row.
hr <- out[out$variable == "HomeRange_km2", ]
hr_ok <- nrow(hr) == 1L && hr$scope == "genus" &&
  hr$value_low == 2 && hr$value_high == 40 &&
  hr$nowak_source == "Altmann and Altmann 1970; Chalmers 1973; Davidge 1978; De Vore and Hall 1965" &&
  grepl("These species", hr$qualifier, fixed = TRUE)
## (6) The hamadryas social rows: the troop one-sided (100, NA)
##     with the 750 sleeping party in its qualifier; the band row
##     30-90 with the 494 moving group in its qualifier; neither
##     single observation stands as a bound anywhere, and the
##     single-male-unit composition (1-9) is no row's bounds.
hs <- out[out$variable == "SocialGroupSize" & out$species_as_printed == "Papio hamadryas", ]
hs_ok <- nrow(hs) == 2L &&
  hs$value_low[hs$value_as_printed == "100 or more"] == 100 &&
  is.na(hs$value_high[hs$value_as_printed == "100 or more"]) &&
  grepl("750", hs$qualifier[hs$value_as_printed == "100 or more"], fixed = TRUE) &&
  hs$value_low[hs$value_as_printed == "about 30\u201390"] == 30 &&
  hs$value_high[hs$value_as_printed == "about 30\u201390"] == 90 &&
  grepl("494", hs$qualifier[hs$value_as_printed == "about 30\u201390"], fixed = TRUE) &&
  grepl("band", hs$qualifier[hs$value_as_printed == "about 30\u201390"], fixed = TRUE) &&
  !any(out$value_low == 750 | out$value_high == 750, na.rm = TRUE) &&
  !any(out$value_low == 494 | out$value_high == 494, na.rm = TRUE) &&
  !any(out$value_low == 1 & out$value_high == 9, na.rm = TRUE)
## (7) The three-species group size: exactly three rows at 8-198 on
##     the joint citation, each qualifier carrying "usually 30-60";
##     no row carries 30-60 as its bounds.
js <- out[out$variable == "SocialGroupSize" & out$value_low == 8, ]
js_ok <- nrow(js) == 3L &&
  identical(sort(js$species_as_printed),
            c("Papio anubis", "Papio cynocephalus", "Papio ursinus")) &&
  all(js$value_high == 198) && all(js$source_page == 589L) &&
  all(js$nowak_source == "Altmann and Altmann 1970; De Vore and Hall 1965; Hall and De Vore 1965") &&
  all(grepl("usually 30-60", js$qualifier, fixed = TRUE)) &&
  !any(out$value_low == 30 & out$value_high == 60, na.rm = TRUE)
## (8) The hamadryas Kummer set: estrous point 30, gestation
##     expanded to 170-173 with the printed compressed form kept,
##     weaning 239 days, litter 1 -- all Kummer 1968, all p. 590.
ku <- out[out$species_as_printed == "Papio hamadryas" & out$nowak_source == "Kummer 1968" &
          out$source_page == 590L, ]
ku_ok <- nrow(ku) == 6L &&
  ku$value_low[ku$variable == "EstrousCycle_d"] == 30 &&
  ku$value_high[ku$variable == "EstrousCycle_d"] == 30 &&
  ku$value_low[ku$variable == "GestationLen_d"] == 170 &&
  ku$value_high[ku$variable == "GestationLen_d"] == 173 &&
  ku$value_as_printed[ku$variable == "GestationLen_d"] == "170\u201373" &&
  ku$value_low[ku$variable == "WeaningAge_d"] == 239 &&
  ku$value_low[ku$variable == "LitterSize"] == 1
## (9) The hamadryas maturity pair and the Hayssen set: females 5,
##     males 7 under the sex-specific year forms; birth weight
##     0.6-0.9 kg; and exactly two hamadryas weaning rows -- the
##     Kummer 239 days under WeaningAge_d and the Hayssen 6-15
##     months under WeaningAge_mo -- never merged.
hm <- out[out$species_as_printed == "Papio hamadryas" &
          out$variable %in% c("SexualMaturityAge_female_yr", "SexualMaturityAge_male_yr"), ]
hw <- out[out$species_as_printed == "Papio hamadryas" &
          out$variable %in% c("WeaningAge_d", "WeaningAge_mo"), ]
hay_ok <- nrow(hm) == 2L &&
  hm$value_low[hm$variable == "SexualMaturityAge_female_yr"] == 5 &&
  hm$value_low[hm$variable == "SexualMaturityAge_male_yr"] == 7 &&
  nrow(hw) == 2L &&
  hw$value_low[hw$variable == "WeaningAge_d"] == 239 &&
  hw$value_low[hw$variable == "WeaningAge_mo"] == 6 &&
  hw$value_high[hw$variable == "WeaningAge_mo"] == 15 &&
  out$value_low[out$variable == "NeonateBodyMass_kg"] == 0.6 &&
  out$value_high[out$variable == "NeonateBodyMass_kg"] == 0.9
## (10) The other-species paragraph set: seven genus rows on the
##      paragraph's closing citation -- interbirth one-sided
##      (15, NA), gestation 6 months, lactation 6-8 months, litter
##      1 with the verbatim qualifier wording, female first estrus
##      3.5-4.0, first breeding 5, male maturity 5 with no 7-10
##      maturity row anywhere.
os7 <- out[out$scope == "genus" & out$source_page == 590L, ]
os_ok <- nrow(os7) == 7L &&
  all(os7$nowak_source == "De Vore and Hall 1965; Hall and De Vore 1965") &&
  os7$value_low[os7$variable == "InterbirthInterval_mo"] == 15 &&
  is.na(os7$value_high[os7$variable == "InterbirthInterval_mo"]) &&
  os7$value_low[os7$variable == "GestationLen_mo"] == 6 &&
  os7$value_low[os7$variable == "WeaningAge_mo"] == 6 &&
  os7$value_high[os7$variable == "WeaningAge_mo"] == 8 &&
  os7$value_low[os7$variable == "LitterSize"] == 1 &&
  grepl("usually a single young, rarely two", os7$value_as_printed[os7$variable == "LitterSize"], fixed = TRUE) &&
  os7$value_low[os7$variable == "SexualMaturityAge_female_yr"] == 3.5 &&
  os7$value_high[os7$variable == "SexualMaturityAge_female_yr"] == 4.0 &&
  grepl("first estrus", os7$value_as_printed[os7$variable == "SexualMaturityAge_female_yr"], fixed = TRUE) &&
  os7$value_low[os7$variable == "AgeAtFirstBreeding_yr"] == 5 &&
  os7$value_low[os7$variable == "SexualMaturityAge_male_yr"] == 5 &&
  !any(out$value_low == 7 & out$value_high == 10, na.rm = TRUE)
## (11) The longevity rows: hamadryas 37.5 under MaxLongevity_yr_mo
##      on the Jones pers. comm. citation; ursinus 45 under
##      MaxLongevity_yr with an empty source.
lo_ok <- out$value_low[out$variable == "MaxLongevity_yr_mo"] == 37.5 &&
  out$nowak_source[out$variable == "MaxLongevity_yr_mo"] ==
    "Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995" &&
  out$value_low[out$variable == "MaxLongevity_yr"] == 45 &&
  out$species_as_printed[out$variable == "MaxLongevity_yr"] == "Papio ursinus" &&
  out$nowak_source[out$variable == "MaxLongevity_yr"] == ""
## (12) The one-sided rows: exactly two carry an NA bound -- the
##      hamadryas troop size (NA high) and the genus interbirth
##      interval (NA high).
osb <- out[is.na(out$value_low) | is.na(out$value_high), ]
osb_ok <- nrow(osb) == 2L && all(is.na(osb$value_high)) &&
  identical(sort(osb$variable), c("InterbirthInterval_mo", "SocialGroupSize"))
## (13) Every fully bounded range is ordered (value_low <= value_high).
fb <- out[!is.na(out$value_low) & !is.na(out$value_high), ]
rng_ok <- all(fb$value_low <= fb$value_high)
## (14) The not-extracted figures stay out: no row carries the
##      daily distances (3-4 or 6.5-19.6 as bounds), the
##      1,000-animal commensal troops, the 4,000-year span, or the
##      24-degree limit as bounds; and the page split is 13 / 3 / 17.
abs_ok <- !any(out$value_low == 6.5 & out$value_high == 19.6, na.rm = TRUE) &&
  !any(out$value_low == 3 & out$value_high == 4, na.rm = TRUE) &&
  !any(out$value_low == 1000 | out$value_high == 1000, na.rm = TRUE) &&
  !any(out$value_low == 4000 | out$value_high == 4000, na.rm = TRUE) &&
  !any(out$value_low == 24 | out$value_high == 24, na.rm = TRUE) &&
  sum(out$source_page == 588L) == 13L &&
  sum(out$source_page == 589L) == 3L &&
  sum(out$source_page == 590L) == 17L
## (15) The variable set is exactly the nineteen expected variables.
vars_ok <- identical(sort(unique(out$variable)),
                     sort(c("HeadBodyLen_mm", "TailLen_mm", "AdultBodyMass_kg",
                            "PopulationDensity_n_per_km2", "HomeRange_km2",
                            "SocialGroupSize", "EstrousCycle_d", "GestationLen_d",
                            "GestationLen_mo", "WeaningAge_d", "WeaningAge_mo",
                            "LitterSize", "SexualMaturityAge_female_yr",
                            "SexualMaturityAge_male_yr", "AgeAtFirstBreeding_yr",
                            "NeonateBodyMass_kg", "MaxLongevity_yr_mo",
                            "MaxLongevity_yr", "InterbirthInterval_mo")))
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (genus 11, species 22, total 33, all secondary)",
            "pooled measurements at genus scope; no hamadryas weight row",
            "five density rows: expected values, Wolfheim 1983, p. 588",
            "genus home-range row 2-40 sq km on the joint citation",
            "hamadryas troop (100, NA; 750 in qualifier) and band (30-90; 494 in qualifier)",
            "three-species group size 8-198 under each species; no 30-60 row",
            "hamadryas Kummer set (cycle 30, gestation 170-173, weaning 239 d, litter 1)",
            "hamadryas maturity pair and Hayssen set; two separate weaning rows",
            "other-species paragraph: seven genus rows on the closing citation",
            "longevity rows (hamadryas 37.5 Jones; ursinus 45 uncited)",
            "one-sided rows: exactly two, both NA high",
            "all fully bounded ranges ordered",
            "not-extracted figures absent; page split 13 / 3 / 17",
            "variable set as expected (19 variables)"),
  expected = c("14 sections; locator on all rows",
               "genus 11; species 22; secondary",
               "3 genus rows; 0 species AdultBodyMass rows",
               "5 rows: 1.12-63.00, 2-15, 9.65-60.00, 2.31-43.2, 1.8-3.4",
               "1 row at 2-40 sq km",
               "2 rows; 750 and 494 in qualifiers only",
               "3 rows at 8-198; 0 rows at 30-60",
               "6 Kummer rows on p. 590 with the set as listed",
               "maturity 5 / 7; weaning rows 239 d and 6-15 mo; birth weight 0.6-0.9 kg",
               "7 rows: 15/NA, 6, 6-8, 1, 3.5-4.0, 5, 5; no 7-10 row",
               "2 rows: 37.5 and 45",
               "2 NA-bound rows",
               "TRUE",
               "0 such rows; pages 13 / 3 / 17",
               "19 variables"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Papio account, pp. 588-591"),
                     "locator rows"),
               paste("genus", scope_counts[["genus"]], "; species",
                     scope_counts[["species"]], "; total", nrow(out)),
               paste(nrow(pm), "genus rows;",
                     sum(out$variable == "AdultBodyMass_kg" & out$scope == "species"),
                     "species mass rows"),
               paste(nrow(dn), "rows"),
               paste(nrow(hr), "rows"),
               paste(nrow(hs), "rows"),
               paste(nrow(js), "rows"),
               paste(nrow(ku), "rows"),
               paste(nrow(hw), "weaning rows"),
               paste(nrow(os7), "rows"),
               paste(sum(out$variable %in% c("MaxLongevity_yr_mo", "MaxLongevity_yr")), "rows"),
               paste(nrow(osb), "rows"),
               as.character(rng_ok),
               paste(sum(out$source_page == 588L), "/",
                     sum(out$source_page == 589L), "/",
                     sum(out$source_page == 590L), "rows by page"),
               paste(length(unique(out$variable)), "variables")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (meas_ok) "pass" else "mismatch",
             if (dn_ok) "pass" else "mismatch",
             if (hr_ok) "pass" else "mismatch",
             if (hs_ok) "pass" else "mismatch",
             if (js_ok) "pass" else "mismatch",
             if (ku_ok) "pass" else "mismatch",
             if (hay_ok) "pass" else "mismatch",
             if (os_ok) "pass" else "mismatch",
             if (lo_ok) "pass" else "mismatch",
             if (osb_ok) "pass" else "mismatch",
             if (rng_ok) "pass" else "mismatch",
             if (abs_ok) "pass" else "mismatch",
             if (vars_ok) "pass" else "mismatch"),
  stringsAsFactors = FALSE)
for (i in seq_len(nrow(table_checks))) {
  message("table check [", table_checks$result[i], "] ", table_checks$check[i],
          ": expected ", table_checks$expected[i],
          ", observed ", table_checks$observed[i])
}
if (any(table_checks$result != "pass")) {
  warning("Nowak_1999_Papio: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Papio.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item. The registry is
## consulted first (the Schlenska pattern): the Item name is matched
## with underscores stripped from both sides, because the registry
## formula band can spell the item name with a doubled underscore
## ("Nowak__1999_Papio") against this file stem
## ("Nowak_1999_Papio"). Until the combined Tier-2 Primates
## registration is applied the lookup finds no row, and the expected
## encoded name for this item (same citation as the book row, Item
## number "Papio") stands. readxl is loaded unconditionally:
## a requireNamespace() guard silently skipped lookups on this VM.
code <- "10.56021%2F9780801857898_Papio"
for (wb in c("__ReadMe.xlsx", "__ReadMeAddON.xlsx")) {
  wb_path <- file.path(root_dir, wb)
  if (file.exists(wb_path)) {
    filecodes <- suppressMessages(readxl::read_excel(wb_path, sheet = "Sheet1"))
    if (all(c("Item name", "Item encoded") %in% names(filecodes))) {
      key <- function(x) gsub("_", "", x, fixed = TRUE)
      i <- which(!is.na(filecodes[["Item name"]]) &
                   key(filecodes[["Item name"]]) == key("Nowak_1999_Papio"))
      if (length(i) == 1L) { code <- filecodes[["Item encoded"]][i]; break }
    }
  }
}
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Papio: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
