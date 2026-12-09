# Nowak_1999_Pan.R
#
# Reader for item Nowak_1999_Pan: extracts the quantitative statements
# of the genus PAN account (Nowak 1999, Walker's Mammals of the
# World, 6th ed., pp. 622-626, volume 1) from the frozen snapshot into
# a statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching, the
# script stops rather than emitting a partial table silently.
#
# Output columns as for Nowak_1999_Cebus / Nowak_1999_Tupaia /
# Nowak_1999_Bubalus / Nowak_1999_Tragulus / Nowak_1999_Manis /
# Nowak_1999_Bos / Nowak_1999_Sus / Nowak_1999_Muntiacus /
# Nowak_1999_Hypogeomys / Nowak_1999_Hystrix / Nowak_1999_Macaca /
# Nowak_1999_Callithrix / Nowak_1999_Colobus / Nowak_1999_Mandrillus.
#
# Notes on scope decisions:
# - THE GENUS TAIL ZERO: the diagnostic paragraph (Napier and Napier
#   1967) lists "no tail" among the characters of Pan, so TailLen_mm
#   stands at genus scope as 0 (low = high = 0, value_as_printed
#   "no tail") -- the Hylobates precedent, where a plainly stated
#   anatomical zero is carried as 0, not as a missing value.
# - THE SEX-SPECIFIC WEIGHTS of both species stay in kilograms under
#   the pooled AdultBodyMass_kg, the sex in each qualifier. The Nowak
#   vocabulary's sex-specific mass forms are the gram forms; the
#   accounts print kilograms, and the Alouatta / Mandrillus precedent
#   keeps printed kilograms under the pooled form with the sex in the
#   qualifier rather than converting the printed unit.
# - THE CAPTIVE MAXIMA for troglodytes (80 kg males, 68 kg females)
#   stand as their own one-sided rows. The Jungers and Susman 1984
#   citation stands after the wild figures in the printed sentence;
#   the captive clause follows it, so the captive rows carry no
#   citation.
# - THE ERECT HEIGHT (1.0-1.7 meters) is NOT extracted: no
#   standing-height variable exists in the Nowak vocabulary, and
#   ShoulderHeight_mm (the Mandrillus row) is a different
#   measurement -- a shoulder height is not an erect height.
# - THE TROGLODYTES DENSITIES stand as TWO rows: the full reported
#   range 0.05-26.00/sq km and the "usually about 1-10/sq km" of the
#   same sentence (the Macaca precedent for split density
#   statements: a full range and a usual range are distinct printed
#   figures, not one figure and its gloss).
# - THE TROGLODYTES HOME RANGES: the forest/woodland estimate range
#   (5-40 sq km, eight studies) and its printed average (12 sq km)
#   stand as separate rows (the average as its own average-flagged
#   point row, the Mandrillus precedent); the savannah range
#   (120-560 sq km) stands as its own row; the single-community
#   figures stand as point rows (Tutin et al. 1983: 228 sq km, one
#   community of 28 animals in dry savannah; Izawa 1970: 120 sq km,
#   two communities of 40 animals each); and Sugiyama's (1973) three
#   group-range pairings stand as three rows with the group sizes in
#   their qualifiers -- each pairing is a distinct printed figure
#   from a named study, not a value set to be spanned (contrast the
#   Mandrillus home ranges, two areas of one study carried as one
#   row spanning the set).
# - COMMUNITY SIZE (15-80) stands as SocialGroupSize for
#   troglodytes, the printed "communities of 50 individuals each"
#   reports riding in its qualifier. The party statistics (498
#   parties, 44 percent at 2-4 animals) are a sample distribution,
#   not a group size, and stay out.
# - THE TROGLODYTES GESTATION "202-61 days" is the compressed form
#   for 202-261 and is carried as 202-261: the sentence's own printed
#   average, "averaging about 230 days", falls inside 202-261 and
#   inside NO reversed reading of the printed form (a literal
#   202-61 range would be reversed, and 61-202 would exclude the
#   printed average) -- the expansion is proved from the account
#   itself, the Galagoides / Saguinus / Mandrillus compressed-form
#   precedent. The average stands as its own average-flagged point
#   row (the Mandrillus precedent).
# - THE INTERBIRTH INTERVAL stands as TWO rows: the printed minimum
#   (3 years in the wild) as a one-sided row at the low end --
#   intervals run from the minimum upward -- and the usual 5-6 years
#   (if the first young survives) as a bounded row.
# - THE TROGLODYTES LONGEVITY stands as TWO rows, deliberately not
#   merged: the wild statement ("maximum life span in the wild may
#   be 60 years", hedged, one-sided) and the captive record from
#   Jones (pers. comm. 1995), a female that died at about 59 years
#   at the Yerkes Primate Center. A hedged wild maximum and a
#   documented captive death are different kinds of figure; the
#   other two Jones records (a female still living at 53 in 1976; a
#   male still living at 56 in 1990) are younger and incomplete, so
#   they stand in the captive row's qualifier, not as rows.
# - THE PANISCUS GESTATION "220-30 days" is the compressed form for
#   220-230 (Neugebauer 1980) and is expanded on the same precedent.
# - THE PANISCUS LIFE EXPECTANCY ("about 30 years") is NOT a
#   longevity row: an expectation is not a maximum (the Sus
#   precedent, where an average life span was not carried); the
#   oldest known captive (about 43 years) is the species' maximum.
# - WEANING stands under WeaningAge_yr, the year form: the account
#   prints weaning in years (3.5-4.5), and the vocabulary's other
#   weaning forms are the day, week and month forms; converting the
#   printed years to days or months would restate the figure in a
#   unit the account does not print. The year form stands beside the
#   other year forms of the vocabulary (InterbirthInterval_yr,
#   AgeAtFirstBreeding_yr, SexualMaturityAge_yr, MaxLongevity_yr).
# - Snapshot-only figures (not extracted; see the README's number
#   audit): the divergence times (440,000; 1,580,000; 2,500,000;
#   4,700,000 years ago); the erect height (above); the arm spread
#   (about 50 percent greater than the height); the montane-forest
#   ceiling (3,000 meters); the nest heights (9-12 meters); the
#   bipedal distance (more than 1 km); the day ranges (1.5-15.0 km;
#   no day-range variable); the feeding hours (6-8) and diet
#   percentages (60/30/10); the range-overlap percentage (20
#   percent); the party statistics (above); the consortship
#   durations (up to three months); female reproductive capability
#   to at least 40 years (a reproductive-span bound, no variable);
#   full social integration at 15-16 years (a social milestone);
#   dependence on the mother to 10 years (a milestone, not the
#   weaning age); the paniscus receptivity "about twice as long as
#   in P. troglodytes" (a cross-species comparison, not a figure for
#   paniscus); the 24 animals observed in the Kano and Mulavwa study
#   (a study n); and the census totals in both status paragraphs.
#
# Writes Nowak_1999_Pan.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Pan_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Pan_snapshot.R first.")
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
tdesc <- sec_text("troglodytes_description")
tecol <- sec_text("troglodytes_ecology")
tcomm <- sec_text("troglodytes_community")
tsoc <- sec_text("troglodytes_social")
trepro <- sec_text("troglodytes_reproduction")
tstatus <- sec_text("troglodytes_status")
paniscus <- sec_text("paniscus")
psoc <- sec_text("paniscus_social")
prepro <- sec_text("paniscus_reproduction")
pstatus <- sec_text("paniscus_status")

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

## --- heading block: the species list and the diagnostics (p. 622) ---
grab("There are two species (Dandelot in Meester and Setzer 1977; Kano 1992; Lee, Thornback, and Bennett 1988)", heading)
grab("between the genera Pan and Homo, 4,700,000 years ago", heading)
grab("According to Napier and Napier (1967), Pan is characterized by prominent ears, protrusive lips, arms that are longer than the legs, a long hand but short thumb, and no tail.", heading)
add("", "genus", "TailLen_mm", "no tail", 0, 0, "mm", "no tail; one of the diagnostic characters of Pan in Napier and Napier's (1967) characterisation; a true anatomical zero, carried as 0, not a missing value (the Hylobates precedent)", 622, "Napier and Napier 1967")

## --- troglodytes measurements (p. 622) ---
grab("Head and body length about 635\u2013940 mm, and the height when erect about 1.0\u20131.7 meters.", tdesc)
add("Pan troglodytes", "species", "HeadBodyLen_mm", "about 635\u2013940", 635, 940, "mm", "about", 622, "")
grab("Weight in the wild 34\u201370 kg for males and 26\u201350 kg for females (Jungers and Susman 1984), and respective figures for captives are as much as 80 kg and 68 kg.", tdesc)
add("Pan troglodytes", "species", "AdultBodyMass_kg", "34\u201370 kg for males", 34, 70, "kg", "in the wild; males; printed in kilograms, carried under the pooled form with the sex here (the sex-specific mass forms in the Nowak vocabulary are gram forms; the Alouatta and Mandrillus precedents)", 622, "Jungers and Susman 1984")
add("Pan troglodytes", "species", "AdultBodyMass_kg", "26\u201350 kg for females", 26, 50, "kg", "in the wild; females; printed in kilograms, carried under the pooled form with the sex here (the Alouatta and Mandrillus precedents)", 622, "Jungers and Susman 1984")
add("Pan troglodytes", "species", "AdultBodyMass_kg", "as much as 80", NA, 80, "kg", "captives; males; as much as; the captive maxima stand as their own one-sided rows; the Jungers and Susman citation in the printed sentence stands after the wild figures, so this row carries no citation", 622, "")
add("Pan troglodytes", "species", "AdultBodyMass_kg", "as much as 68", NA, 68, "kg", "captives; females; as much as; the captive maxima stand as their own one-sided rows; the Jungers and Susman citation in the printed sentence stands after the wild figures, so this row carries no citation", 622, "")

## --- audit anchors in the ecology paragraphs (p. 623) ---
grab("usually at a height of 9\u201312 meters", tecol)
grab("forage over a distance of 1.5\u201315.0 km", tecol)
grab("about 60 percent fruits, 30 percent other vegetation, and 10 percent animal matter", tecol)

## --- troglodytes densities and home ranges (p. 624) ---
dens_src <- "IUCN 1972; Jones and Sabater Pi 1971"
grab("Population densities have been reported to vary from 0.05\u201326.00/sq km, usually about 1\u201310/sq km (IUCN 1972; Jones and Sabater Pi 1971).", tcomm)
add("Pan troglodytes", "species", "PopulationDensity_n_per_km2", "0.05\u201326.00", 0.05, 26, "n/km2", "population densities reported to vary across the full range", 624, dens_src)
add("Pan troglodytes", "species", "PopulationDensity_n_per_km2", "usually about 1\u201310", 1, 10, "n/km2", "usually about; the usual range of the same sentence, standing as its own row beside the full reported range (the Macaca split-density precedent)", 624, dens_src)
grab("eight studies in such habitats have produced estimates of 5\u201340 sq km, with an average of 12 sq km. Savannah ranges are much larger, size estimates being 120\u2013560 sq km.", tcomm)
add("Pan troglodytes", "species", "HomeRange_km2", "5\u201340", 5, 40, "sq km", "community ranges in forest and woodland; eight studies in such habitats produced the estimates", 624, "")
add("Pan troglodytes", "species", "HomeRange_km2", "average 12", 12, 12, "sq km", "average of the eight forest and woodland studies' estimates; an average, standing as its own row (the Mandrillus precedent)", 624, "")
add("Pan troglodytes", "species", "HomeRange_km2", "120\u2013560", 120, 560, "sq km", "savannah ranges; size estimates", 624, "")
grab("A community of 28 animals investigated by Tutin, McGrew, and Baldwin (1983) occurred in dry savannah, and this marginal habitat apparently resulted in a large home range of 228 sq km", tcomm)
add("Pan troglodytes", "species", "HomeRange_km2", "228", 228, 228, "sq km", "a single community of 28 animals in dry savannah; the marginal habitat apparently resulted in the large home range", 624, "Tutin, McGrew, and Baldwin 1983")
grab("Izawa (1970) investigated two communities of 40 animals each. Both groups used a nomadic home range of 120 sq km, but there was only a 20 percent overlap in these ranges", tcomm)
add("Pan troglodytes", "species", "HomeRange_km2", "120", 120, 120, "sq km", "two communities of 40 animals each; both groups used a nomadic home range of 120 sq km (20 percent overlap between the ranges)", 624, "Izawa 1970")
grab("Sugiyama (1973) reported that a group of 70\u201380 animals maintained itself in a home range of 7\u20138 sq km for several years. He added that another group of 50\u201360 had a total range of 7\u20138 sq km and that a group of 60\u201380 used 17 sq km.", tcomm)
add("Pan troglodytes", "species", "HomeRange_km2", "7\u20138", 7, 8, "sq km", "a group of 70-80 animals maintained itself in a home range of 7-8 sq km for several years", 624, "Sugiyama 1973")
add("Pan troglodytes", "species", "HomeRange_km2", "7\u20138", 7, 8, "sq km", "another group of 50-60 animals had a total range of 7-8 sq km", 624, "Sugiyama 1973")
add("Pan troglodytes", "species", "HomeRange_km2", "17", 17, 17, "sq km", "a group of 60-80 animals used 17 sq km", 624, "Sugiyama 1973")
grab("Communities of 50 individuals each have been reported in all three kinds of habitat, but overall size range is around 15\u201380.", tcomm)
add("Pan troglodytes", "species", "SocialGroupSize", "around 15\u201380", 15, 80, "individuals", "communities; overall size range around 15-80; communities of 50 individuals each reported in all three kinds of habitat (forest, woodland and savannah)", 624, "")

## --- audit anchor: the party statistics stay out (p. 624) ---
grab("Of 498 parties seen by Van Lawick\u2013Goodall (1968), 44 percent had 2\u20134 animals each, and only 1 percent had more than 20.", tsoc)

## --- troglodytes reproduction and life history (p. 625) ---
goodall <- "Goodall 1986; Van Lawick-Goodall 1968, 1973"
grab("The estrous cycle lasts about 36 days, and females are receptive for about 6.5 days during the period of maximum genital swelling.", trepro)
add("Pan troglodytes", "species", "EstrousCycle_d", "about 36", 36, 36, "days", "about; the estrous cycle lasts about 36 days", 625, goodall)
add("Pan troglodytes", "species", "EstrusDuration_d", "about 6.5", 6.5, 6.5, "days", "about; females receptive for about 6.5 days during the period of maximum genital swelling (the estrus within the cycle)", 625, goodall)
grab("There is a minimum interbirth interval of 3 years in the wild, but the period usually is 5\u20136 years if the first young survives.", trepro)
add("Pan troglodytes", "species", "InterbirthInterval_yr", "minimum 3", 3, NA, "years", "minimum interbirth interval in the wild; intervals run from this minimum upward, so the row is one-sided at the low end; a female can give birth every year if the young is removed when only a few months old (printed in the same passage; a removal regime, not a wild interval)", 625, goodall)
add("Pan troglodytes", "species", "InterbirthInterval_yr", "usually 5\u20136", 5, 6, "years", "usually, if the first young survives", 625, goodall)
grab("The gestation period is 202\u201361 days, averaging about 230 days.", trepro)
add("Pan troglodytes", "species", "GestationLen_d", "202\u201361", 202, 261, "days", "printed in the compressed form '202-61', carried as 202-261 days: the printed average of about 230 days falls inside 202-261 and inside no reversed reading of the printed form (the compressed-form precedent; see the README)", 625, goodall)
add("Pan troglodytes", "species", "GestationLen_d", "averaging about 230", 230, 230, "days", "average gestation period, printed with the range in the same sentence; an average, standing as its own row (the Mandrillus precedent)", 625, goodall)
grab("The normal number of young is one; twins are rare", trepro)
add("Pan troglodytes", "species", "LitterSize", "one", 1, 1, "young", "the normal number of young is one; twins are rare", 625, goodall)
grab("Average birth weight is about 1.9 kg.", trepro)
add("Pan troglodytes", "species", "NeonateBodyMass_kg", "about 1.9", 1.9, 1.9, "kg", "average birth weight; about; an average, standing as a point row", 625, goodall)
grab("Weaning takes place at 3.5\u20134.5 years, but the young remains dependent on the mother for a longer period", trepro)
add("Pan troglodytes", "species", "WeaningAge_yr", "3.5\u20134.5", 3.5, 4.5, "years", "weaning takes place at 3.5-4.5 years; the young remains dependent on the mother for a longer period and may still travel with her at 10 years (a dependence milestone, not the weaning age)", 625, goodall)
grab("Puberty in both sexes occurs at about 7 years, but females do not usually give birth until 13\u201314 years", trepro)
add("Pan troglodytes", "species", "SexualMaturityAge_yr", "about 7", 7, 7, "years", "puberty in both sexes occurs at about 7 years", 625, goodall)
add("Pan troglodytes", "species", "AgeAtFirstBreeding_yr", "13\u201314", 13, 14, "years", "females do not usually give birth until 13-14 years", 625, goodall)
grab("Reproductive capability in the female apparently lasts until at least age 40", trepro)
grab("maximum life span in the wild may be 60 years", trepro)
add("Pan troglodytes", "species", "MaxLongevity_yr", "may be 60", NA, 60, "years", "maximum life span in the wild may be 60 years; hedged ('may be'); a wild figure, standing apart from the captive record carried beside it", 625, goodall)
grab("a female died in 1992 at the Yerkes Primate Center at the age of about 59 years, another female was still living in 1976 at the Mysore Zoo in India at the age of 53 years, and a male (\u201cCheeta\u201d of the Tarzan movies) was still living in 1990 at 56 years.", trepro)
add("Pan troglodytes", "species", "MaxLongevity_yr", "about 59", 59, 59, "years", "a female died in 1992 at the Yerkes Primate Center at the age of about 59 years; the captive record. The same Jones statement gives two further captive records -- a female still living in 1976 at the Mysore Zoo in India at the age of 53 years, and a male ('Cheeta' of the Tarzan movies) still living in 1990 at 56 years; both are younger than 59 and both animals were still living at their stated ages, so the completed 59-year death is the captive maximum and the other two records stand here rather than as rows", 625, "Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995")

## --- audit anchor: the troglodytes census figures stay out (p. 625) ---
grab("current estimates generally range from 150,000 to 235,000", tstatus)

## --- paniscus measurements (p. 625) ---
grab("Head and body length is 700\u2013828 mm and weight is 37\u201361 kg for males and 27\u201338 kg for females (Jungers and Susman 1984).", paniscus)
add("Pan paniscus", "species", "HeadBodyLen_mm", "700\u2013828", 700, 828, "mm", "", 625, "")
add("Pan paniscus", "species", "AdultBodyMass_kg", "37\u201361 kg for males", 37, 61, "kg", "males; printed in kilograms, carried under the pooled form with the sex here (the Alouatta and Mandrillus precedents)", 625, "Jungers and Susman 1984")
add("Pan paniscus", "species", "AdultBodyMass_kg", "27\u201338 kg for females", 27, 38, "kg", "females; printed in kilograms, carried under the pooled form with the sex here (the Alouatta and Mandrillus precedents)", 625, "Jungers and Susman 1984")

## --- paniscus communities and ranges (p. 626) ---
kano <- "Kano and Mulavwa 1984"
grab("the size of communities ranged from 40\u2013120 individuals, and the size of home ranges was 22\u201368 sq km, with population density approximately 2/sq km (Kano and Mulavwa 1984).", psoc)
add("Pan paniscus", "species", "SocialGroupSize", "40\u2013120", 40, 120, "individuals", "communities; in a study in Zaire, in which 24 animals were observed (the study n is not carried)", 626, kano)
add("Pan paniscus", "species", "HomeRange_km2", "22\u201368", 22, 68, "sq km", "home ranges of the communities", 626, kano)
add("Pan paniscus", "species", "PopulationDensity_n_per_km2", "approximately 2", 2, 2, "n/km2", "approximately", 626, kano)
grab("The community usually breaks into small subgroups of 2\u201315 animals, but there can be as many as 40 in a group.", psoc)
add("Pan paniscus", "species", "SocialGroupSize", "2\u201315", 2, 15, "individuals", "the community usually breaks into small subgroups of 2-15 animals, but there can be as many as 40 in a group (the 40 stands here, not as the subgroup range's top)", 626, kano)

## --- paniscus reproduction (p. 626) ---
grab("The estrous cycle is about 46 days long, and the period of receptivity is about twice as long as in P. troglodytes.", prepro)
add("Pan paniscus", "species", "EstrousCycle_d", "about 46", 46, 46, "days", "about; the period of receptivity is about twice as long as in P. troglodytes (a cross-species comparison printed in the same sentence; not a figure for this species and not carried)", 626, "")
grab("In captivity the gestation period is 220\u201330 days, birth weight is 1\u20132 kg, females reach sexual maturity at about 9 years (Neugebauer 1980).", prepro)
add("Pan paniscus", "species", "GestationLen_d", "220\u201330", 220, 230, "days", "printed in the compressed form '220-30', carried as 220-230 days (the compressed-form precedent); in captivity", 626, "Neugebauer 1980")
add("Pan paniscus", "species", "NeonateBodyMass_kg", "1\u20132", 1, 2, "kg", "in captivity (the scope of the printed sentence)", 626, "Neugebauer 1980")
add("Pan paniscus", "species", "SexualMaturityAge_yr", "about 9", 9, 9, "years", "females reach sexual maturity at about 9 years; in captivity", 626, "Neugebauer 1980")
grab("The oldest individual known to have been kept in captivity lived to about 43 years, but the life expectancy is about 30 years (Neugebauer 1980).", prepro)
add("Pan paniscus", "species", "MaxLongevity_yr", "about 43", 43, 43, "years", "the oldest individual known to have been kept in captivity lived to about 43 years; the same passage's 'life expectancy is about 30 years' is an expectation, not a maximum, and is not carried (the Sus precedent)", 626, "Neugebauer 1980")

## --- audit anchor: the paniscus census figures stay out (p. 626) ---
grab("There may be as many as 15,000 pygmy chimpanzees in the wild, but there may be fewer than 5,000", pstatus)

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the fifteen expected section blocks, each
##     stamped with the account locator.
expected_sections <- c("heading", "troglodytes_description", "plate_623",
                       "troglodytes_ecology", "troglodytes_community",
                       "plate_624", "troglodytes_social",
                       "troglodytes_social_625", "troglodytes_reproduction",
                       "troglodytes_status", "paniscus", "plate_625",
                       "paniscus_social", "paniscus_reproduction",
                       "paniscus_status")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Pan account, pp. 622-626")
## (2) Scope counts: genus 1, troglodytes 29, paniscus 12, total 42,
##     all secondary.
tr <- out[out$species_as_printed == "Pan troglodytes", ]
pa <- out[out$species_as_printed == "Pan paniscus", ]
counts_ok <- nrow(out) == 42L &&
  sum(out$scope == "genus") == 1L && nrow(tr) == 29L && nrow(pa) == 12L &&
  all(out$data_role == "secondary")
## (3) The tail zero: exactly one TailLen_mm row, genus scope, 0-0,
##     printed "no tail", Napier and Napier 1967.
tl <- out[out$variable == "TailLen_mm", ]
tl_ok <- nrow(tl) == 1L && tl$scope == "genus" &&
  tl$value_low == 0 && tl$value_high == 0 &&
  tl$value_as_printed == "no tail" &&
  tl$nowak_source == "Napier and Napier 1967"
## (4) The measurements: troglodytes head-body 635-940 (p. 622, no
##     citation); wild masses 34-70 (males) and 26-50 (females),
##     Jungers and Susman 1984; captive maxima NA-80 and NA-68, no
##     citation. Paniscus head-body 700-828 (no citation); masses
##     37-61 (males) and 27-38 (females), Jungers and Susman 1984.
mass <- function(df, q) df$value_low[df$variable == "AdultBodyMass_kg" &
                                    grepl(q, df$qualifier, fixed = TRUE)]
massh <- function(df, q) df$value_high[df$variable == "AdultBodyMass_kg" &
                                       grepl(q, df$qualifier, fixed = TRUE)]
meas_ok <- tr$value_low[tr$variable == "HeadBodyLen_mm"] == 635 &&
  tr$value_high[tr$variable == "HeadBodyLen_mm"] == 940 &&
  mass(tr, "in the wild; males;") == 34 && massh(tr, "in the wild; males;") == 70 &&
  mass(tr, "in the wild; females;") == 26 && massh(tr, "in the wild; females;") == 50 &&
  is.na(mass(tr, "captives; males;")) && massh(tr, "captives; males;") == 80 &&
  is.na(mass(tr, "captives; females;")) && massh(tr, "captives; females;") == 68 &&
  pa$value_low[pa$variable == "HeadBodyLen_mm"] == 700 &&
  pa$value_high[pa$variable == "HeadBodyLen_mm"] == 828 &&
  pa$value_low[pa$variable == "AdultBodyMass_kg" &
               startsWith(pa$qualifier, "males;")] == 37 &&
  pa$value_high[pa$variable == "AdultBodyMass_kg" &
                startsWith(pa$qualifier, "males;")] == 61 &&
  pa$value_low[pa$variable == "AdultBodyMass_kg" &
               startsWith(pa$qualifier, "females;")] == 27 &&
  pa$value_high[pa$variable == "AdultBodyMass_kg" &
                startsWith(pa$qualifier, "females;")] == 38 &&
  all(tr$nowak_source[tr$variable == "AdultBodyMass_kg" &
                      grepl("in the wild", tr$qualifier, fixed = TRUE)] ==
        "Jungers and Susman 1984") &&
  all(pa$nowak_source[pa$variable == "AdultBodyMass_kg"] ==
        "Jungers and Susman 1984")
## (5) The densities: troglodytes two rows (0.05-26 full range and
##     1-10 usual), both IUCN 1972; Jones and Sabater Pi 1971;
##     paniscus one row at 2 (Kano and Mulavwa 1984).
td <- tr[tr$variable == "PopulationDensity_n_per_km2", ]
pd_ <- pa[pa$variable == "PopulationDensity_n_per_km2", ]
dens_ok <- nrow(td) == 2L &&
  td$value_low[td$value_high == 26] == 0.05 &&
  td$value_low[td$value_high == 10] == 1 &&
  all(td$nowak_source == "IUCN 1972; Jones and Sabater Pi 1971") &&
  nrow(pd_) == 1L && pd_$value_low == 2 &&
  pd_$nowak_source == "Kano and Mulavwa 1984"
## (6) The home ranges: eight troglodytes rows with the expected
##     bounds -- (5,40), (12,12) average-flagged, (120,560),
##     (228,228) Tutin, (120,120) Izawa, (7,8), (7,8), (17,17)
##     Sugiyama -- and one paniscus row at 22-68.
hr <- tr[tr$variable == "HomeRange_km2", ]
hrpairs <- sort(paste(hr$value_low, hr$value_high, sep = "-"))
hr_ok <- nrow(hr) == 8L &&
  identical(hrpairs, sort(c("5-40", "12-12", "120-560", "228-228",
                            "120-120", "7-8", "7-8", "17-17"))) &&
  grepl("average", hr$qualifier[hr$value_low == 12], fixed = TRUE) &&
  hr$nowak_source[hr$value_low == 228] == "Tutin, McGrew, and Baldwin 1983" &&
  hr$nowak_source[hr$value_low == 120 & hr$value_high == 120] == "Izawa 1970" &&
  sum(hr$nowak_source == "Sugiyama 1973") == 3L &&
  pa$value_low[pa$variable == "HomeRange_km2"] == 22 &&
  pa$value_high[pa$variable == "HomeRange_km2"] == 68
## (7) The group sizes: troglodytes one community row at 15-80;
##     paniscus two rows -- communities 40-120 and subgroups 2-15
##     with the "as many as 40" in the subgroup row's qualifier.
gs_ok <- sum(tr$variable == "SocialGroupSize") == 1L &&
  tr$value_low[tr$variable == "SocialGroupSize"] == 15 &&
  tr$value_high[tr$variable == "SocialGroupSize"] == 80 &&
  sum(pa$variable == "SocialGroupSize") == 2L &&
  pa$value_low[pa$variable == "SocialGroupSize" & pa$value_high == 120] == 40 &&
  pa$value_low[pa$variable == "SocialGroupSize" & pa$value_high == 15] == 2 &&
  grepl("as many as 40", pa$qualifier[pa$variable == "SocialGroupSize" &
                                      pa$value_high == 15], fixed = TRUE)
## (8) The gestation handling: troglodytes two rows -- 202-261 from
##     the printed "202-61", and the 230 average-flagged row;
##     paniscus one row at 220-230 from "220-30"; no gestation row
##     standing at the unexpanded readings (high 61 or high 30).
tg <- tr[tr$variable == "GestationLen_d", ]
pg <- pa[pa$variable == "GestationLen_d", ]
gest_ok <- nrow(tg) == 2L &&
  tg$value_low[tg$value_high == 261] == 202 &&
  tg$value_as_printed[tg$value_high == 261] == "202\u201361" &&
  tg$value_low[tg$value_high == 230] == 230 &&
  grepl("average", tg$qualifier[tg$value_high == 230], fixed = TRUE) &&
  nrow(pg) == 1L && pg$value_low == 220 && pg$value_high == 230 &&
  pg$value_as_printed == "220\u201330" &&
  !any(out$value_high[out$variable == "GestationLen_d"] %in% c(61, 30))
## (9) Interbirth, estrous and litter: two interbirth rows -- the
##     one-sided minimum (3, NA) and the usual 5-6; estrous 36
##     (troglodytes) and 46 (paniscus); one EstrusDuration_d row at
##     6.5; exactly one LitterSize row, troglodytes at 1.
ib <- tr[tr$variable == "InterbirthInterval_yr", ]
rep9_ok <- nrow(ib) == 2L &&
  ib$value_low[ib$value_high == 6 & !is.na(ib$value_high)] == 5 &&
  ib$value_low[is.na(ib$value_high)] == 3 &&
  tr$value_low[tr$variable == "EstrousCycle_d"] == 36 &&
  pa$value_low[pa$variable == "EstrousCycle_d"] == 46 &&
  sum(out$variable == "EstrusDuration_d") == 1L &&
  out$value_low[out$variable == "EstrusDuration_d"] == 6.5 &&
  sum(out$variable == "LitterSize") == 1L &&
  tr$value_low[tr$variable == "LitterSize"] == 1
## (10) Birth weight, weaning, maturity, first breeding: troglodytes
##      birth weight 1.9 average-flagged; paniscus 1-2; one weaning
##      row at 3.5-4.5 years; maturity 7 (troglodytes, both sexes)
##      and 9 (paniscus, females in the qualifier); first breeding
##      13-14, one row.
bw_ok <- tr$value_low[tr$variable == "NeonateBodyMass_kg"] == 1.9 &&
  grepl("average", tr$qualifier[tr$variable == "NeonateBodyMass_kg"], fixed = TRUE) &&
  pa$value_low[pa$variable == "NeonateBodyMass_kg"] == 1 &&
  pa$value_high[pa$variable == "NeonateBodyMass_kg"] == 2 &&
  sum(out$variable == "WeaningAge_yr") == 1L &&
  out$value_low[out$variable == "WeaningAge_yr"] == 3.5 &&
  out$value_high[out$variable == "WeaningAge_yr"] == 4.5 &&
  tr$value_low[tr$variable == "SexualMaturityAge_yr"] == 7 &&
  pa$value_low[pa$variable == "SexualMaturityAge_yr"] == 9 &&
  grepl("females", pa$qualifier[pa$variable == "SexualMaturityAge_yr"], fixed = TRUE) &&
  sum(out$variable == "AgeAtFirstBreeding_yr") == 1L &&
  out$value_low[out$variable == "AgeAtFirstBreeding_yr"] == 13 &&
  out$value_high[out$variable == "AgeAtFirstBreeding_yr"] == 14
## (11) The longevity treatment: three MaxLongevity_yr rows -- the
##      hedged wild troglodytes figure one-sided at (NA, 60), the
##      Jones captive record at 59, the paniscus captive oldest at
##      43 -- and no row at the paniscus life expectancy (30) or at
##      the two lesser Jones records (53, 56).
lg <- out[out$variable == "MaxLongevity_yr", ]
lg_ok <- nrow(lg) == 3L &&
  is.na(lg$value_low[lg$species_as_printed == "Pan troglodytes" &
                     lg$value_high == 60]) &&
  lg$value_low[lg$species_as_printed == "Pan troglodytes" &
               lg$value_high == 59] == 59 &&
  grepl("Jones", lg$nowak_source[lg$value_high == 59], fixed = TRUE) &&
  lg$value_low[lg$species_as_printed == "Pan paniscus"] == 43 &&
  !any(out$value_low %in% c(30, 53, 56) | out$value_high %in% c(30, 53, 56),
         na.rm = TRUE)
## (12) The one-sided rows (exactly four: the two captive maxima, the
##      interbirth minimum, the wild longevity), every fully bounded
##      range ordered, the audit-only figures absent, and the
##      variable set exactly as expected.
os <- out[is.na(out$value_low) | is.na(out$value_high), ]
fb <- out[!is.na(out$value_low) & !is.na(out$value_high), ]
expected_vars <- c("AgeAtFirstBreeding_yr", "AdultBodyMass_kg",
                   "EstrousCycle_d", "EstrusDuration_d", "GestationLen_d",
                   "HeadBodyLen_mm", "HomeRange_km2", "InterbirthInterval_yr",
                   "LitterSize", "MaxLongevity_yr", "NeonateBodyMass_kg",
                   "PopulationDensity_n_per_km2", "SexualMaturityAge_yr",
                   "SocialGroupSize", "TailLen_mm", "WeaningAge_yr")
skip_ok <- !any(out$value_low == 3000 | out$value_high == 3000, na.rm = TRUE) &&
  !any(out$value_low == 498 | out$value_high == 498, na.rm = TRUE) &&
  !any(out$value_low %in% c(150000, 235000, 64000, 15000, 10000, 5000) |
         out$value_high %in% c(150000, 235000, 64000, 15000, 10000, 5000),
         na.rm = TRUE) &&
  !any(out$value_low == 1.7 | out$value_high == 1.7, na.rm = TRUE) &&
  !any(out$variable == "LitterSize" & out$species_as_printed == "Pan paniscus") &&
  identical(sort(unique(out$variable)), sort(expected_vars))
os_ok <- nrow(os) == 4L &&
  sum(is.na(os$value_low)) == 3L && sum(is.na(os$value_high)) == 1L &&
  all(sort(os$value_high[!is.na(os$value_high)]) == c(60, 68, 80)) &&
  os$value_low[!is.na(os$value_low)] == 3
rng_ok <- all(fb$value_low <= fb$value_high)
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (genus 1, troglodytes 29, paniscus 12, total 42, all secondary)",
            "tail zero: one genus TailLen_mm row at 0, printed 'no tail' (Napier and Napier 1967)",
            "measurements (troglodytes 635-940; wild 34-70 / 26-50; captive NA-80 / NA-68; paniscus 700-828; 37-61 / 27-38)",
            "densities (troglodytes two rows 0.05-26 and 1-10; paniscus one row at 2)",
            "home ranges (troglodytes eight rows incl. the 12 average and the Tutin/Izawa/Sugiyama points; paniscus 22-68)",
            "group sizes (troglodytes communities 15-80; paniscus communities 40-120 and subgroups 2-15)",
            "gestation handling (troglodytes 202-261 from '202-61' plus the 230 average; paniscus 220-230 from '220-30')",
            "interbirth (minimum 3 one-sided; usual 5-6), estrous (36; 46), estrus duration (6.5), litter (one row at 1)",
            "birth weight (1.9 average; 1-2), weaning (3.5-4.5 yr), maturity (7; 9), first breeding (13-14)",
            "longevity (wild NA-60 hedged; Jones captive 59; paniscus 43; no rows at 30, 53 or 56)",
            "one-sided rows (exactly four), ranges ordered, audit-only figures absent, variable set as expected"),
  expected = c("15 sections; locator on all rows",
               "genus 1; troglodytes 29; paniscus 12; secondary",
               "1 row at 0-0",
               "635-940; 34-70; 26-50; NA-80; NA-68; 700-828; 37-61; 27-38",
               "2 rows + 1 row",
               "8 rows + 1 row at 22-68",
               "1 row at 15-80; 2 rows at 40-120 and 2-15",
               "202-261 + 230 avg; 220-230",
               "3 (NA) and 5-6; 36; 46; 6.5; 1",
               "1.9; 1-2; 3.5-4.5; 7; 9; 13-14",
               "3 rows; none at 30/53/56",
               "4 NA-bound rows; TRUE; 0 audit rows; 16 variables"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Pan account, pp. 622-626"),
                     "locator rows"),
               paste("genus", sum(out$scope == "genus"), "; troglodytes",
                     nrow(tr), "; paniscus", nrow(pa), "; total", nrow(out)),
               paste(nrow(tl), "rows"),
               paste(nrow(tr[tr$variable == "AdultBodyMass_kg", ]) +
                     nrow(pa[pa$variable == "AdultBodyMass_kg", ]), "mass rows"),
               paste(nrow(td), "+ ", nrow(pd_), "density rows"),
               paste(nrow(hr), "troglodytes home-range rows"),
               paste(sum(out$variable == "SocialGroupSize"), "group-size rows"),
               paste(nrow(tg), "+ ", nrow(pg), "gestation rows"),
               paste(nrow(ib), "interbirth rows"),
               paste(sum(out$variable == "WeaningAge_yr"), "weaning rows"),
               paste(nrow(lg), "longevity rows"),
               paste(nrow(os), "NA-bound rows;", length(unique(out$variable)),
                     "variables")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (tl_ok) "pass" else "mismatch",
             if (meas_ok) "pass" else "mismatch",
             if (dens_ok) "pass" else "mismatch",
             if (hr_ok) "pass" else "mismatch",
             if (gs_ok) "pass" else "mismatch",
             if (gest_ok) "pass" else "mismatch",
             if (rep9_ok) "pass" else "mismatch",
             if (bw_ok) "pass" else "mismatch",
             if (lg_ok) "pass" else "mismatch",
             if (os_ok && rng_ok && skip_ok) "pass" else "mismatch"),
  stringsAsFactors = FALSE)
for (i in seq_len(nrow(table_checks))) {
  message("table check [", table_checks$result[i], "] ", table_checks$check[i],
          ": expected ", table_checks$expected[i],
          ", observed ", table_checks$observed[i])
}
if (any(table_checks$result != "pass")) {
  warning("Nowak_1999_Pan: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Pan.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Pan"):
code <- "10.56021%2F9780801857898_Pan"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Pan: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
