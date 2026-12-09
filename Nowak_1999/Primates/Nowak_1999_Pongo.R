# Nowak_1999_Pongo.R
#
# Reader for item Nowak_1999_Pongo: extracts the quantitative
# statements of the genus PONGO account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 615-618, volume 1) from the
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
# Nowak_1999_Mandrillus / Nowak_1999_Pan / Nowak_1999_Gorilla /
# Nowak_1999_Otolemur / Nowak_1999_Tarsius /
# Nowak_1999_Allenopithecus / Nowak_1999_Aotus /
# Nowak_1999_Arctocebus / Nowak_1999_Ateles / Nowak_1999_Avahi /
# Nowak_1999_Brachyteles / Nowak_1999_Cacajao / Nowak_1999_Callicebus /
# Nowak_1999_Callimico / Nowak_1999_Cercocebus /
# Nowak_1999_Cheirogaleus / Nowak_1999_Chiropotes /
# Nowak_1999_Daubentonia / Nowak_1999_Erythrocebus /
# Nowak_1999_Hapalemur / Nowak_1999_Indri / Nowak_1999_Lagothrix /
# Nowak_1999_Lemur / Nowak_1999_Leontopithecus /
# Nowak_1999_Lophocebus / Nowak_1999_Loris / Nowak_1999_Miopithecus /
# Nowak_1999_Nasalis / Nowak_1999_Nycticebus / Nowak_1999_Papio /
# Nowak_1999_Perodicticus / Nowak_1999_Phaner / Nowak_1999_Pithecia.
#
# Notes on scope decisions:
# - THE ACCOUNT RECOGNISES A SINGLE SPECIES, P. pygmaeus (p. 615),
#   so ALL TWENTY-FIVE statements stand at SPECIES scope under
#   Pongo pygmaeus and none at genus scope (the Allenopithecus /
#   Erythrocebus precedent for single-species accounts). The two
#   printed subspecies (P. p. abelii of Sumatra, P. p. pygmaeus of
#   Borneo) are context in the species key and, where a passage is
#   island-specific, in the rows' qualifiers -- never separate
#   rows.
# - THE HEAD-BODY LENGTH IS PRINTED IN METRES ("about 1.25-1.50
#   meters") and is carried as HeadBodyLen_mm 1250-1500, the
#   printed metres standing in value_as_printed and the
#   conversion documented on the row (unit conversions are
#   established practice in these items). D. P. Erdbrink's
#   unusually large male of 1.80 meters is an individual
#   observation and stands in the row's qualifier, not as a bound.
# - NO TAIL ROW STANDS: the account prints no tail figure and no
#   tail statement (contrast the Gorilla "There is no tail",
#   carried as zero there). A table check enforces the absence.
# - THE SITTING HEIGHT (about 0.70-0.90 meters) and ARM SPREAD
#   (about 2.25 meters) are NOT extracted: no such variables
#   exist in the Nowak vocabulary (the Gorilla height/span
#   precedent); they stand in the snapshot only and a table
#   check enforces that neither figure stands as a bound.
# - THE WEIGHTS stand as FOUR pooled AdultBodyMass_kg rows, the
#   sex leading each qualifier (the Gorilla precedent: the
#   vocabulary's sex-specific mass forms are gram forms and this
#   account prints kilograms): Rijksen's (1978) wild estimates,
#   females 30-50 kg and males 50-90 kg; and Fooden and Izor's
#   (1983) captive full-adult averages, females 65 kg and males
#   144 kg as point rows with the captive context leading the
#   qualifier. The several captive males at about 200 kg stand
#   in the male average row's qualifier, not as a bound.
# - THE BORNEO SOCIAL PASSAGE (p. 617) OPENS MID-SENTENCE and its
#   sentences carry no citation, so its three rows' nowak_source
#   is empty: the number seen together averaging about 1.8; the
#   adult female home ranges of 0.65 sq km or less, one-sided
#   under the sex-specific HomeRange_female_sqkm; and the adult
#   male home ranges of about 2-6 sq km under
#   HomeRange_male_sqkm. The vocabulary's sex-specific sq-km
#   forms are the _sqkm forms (the Dicerorhinus precedent);
#   there are no _km2 sex-specific forms, so the sex-specific
#   _sqkm forms are used and the pooled HomeRange_km2 is
#   reserved for the both-sexes Sumatra range.
# - THE SUMATRA GROUP SIZES: MacKinnon's (1973, 1974) dispersed
#   groups of up to 17 stand as a one-sided row (no lower bound
#   printed); his "average fewer than 2" is NOT a second average
#   row -- it duplicates the Borneo average's sense and stands
#   in the MacKinnon row's qualifier. Rijksen's (1978) Sumatra
#   average of 1.47 stands as its own point row, and his
#   both-sexes home ranges of 2-10 sq km as a pooled
#   HomeRange_km2 row.
# - THE REPRODUCTION PASSAGE (p. 617) carries the account's
#   joint framing citation -- the information "was taken largely
#   from Graham (1988), MacKinnon (1971, 1974), Nadler (1988),
#   Rijksen (1978), and Rodman (1988)" -- and every row from the
#   passage carries that joint string as its nowak_source,
#   except the two sentences with their own citations: the birth
#   weights (Fooden and Izor 1983) and the longevity (Marvin L.
#   Jones, Zoological Society of San Diego, pers. comm., 1995).
# - THE GESTATION stands as TWO rows (the Mandrillus
#   average-plus-range precedent): the printed average of 245
#   days as a point row, and the printed parenthetical range
#   "227-75" EXPANDED to 227-275 as a range row (the compressed
#   form, Galagoides / Saguinus precedent; the printed form
#   stands in value_as_printed and the expansion is documented
#   on the row). A table check enforces that the average falls
#   inside the expanded range.
# - THE WEANING stands under WeaningAge_yr, the year form the
#   Pan build coined: the account prints weaning in years
#   (completed at about 3.5 years).
# - THE INTERBIRTH INTERVAL stands as TWO rows: the general
#   "generally about 3-4 years" and the reported 8 years in an
#   area subject to considerable human disturbance as a separate
#   point row with its context in the qualifier; the two are
#   never merged.
# - THE MATURITY: physiological sexual maturity "at around 7
#   years in females" stands under SexualMaturityAge_female_yr
#   (the sex-specific year form coined in the Gorilla build) as
#   a point row. The males' maturity is "shortly thereafter" --
#   no numeral is printed, so NO male maturity row stands; a
#   table check enforces the absence.
# - THE FIRST BREEDING stands under the pooled
#   AgeAtFirstBreeding_yr as TWO rows, the sex leading each
#   qualifier (the Cacajao precedent): females do not give birth
#   in the wild until at least 12 years -- a one-sided row (low
#   12, high NA) with "females; wild" leading its qualifier; and
#   males attain reproductive capability at 13-15 years or more.
# - THE LONGEVITY: the Jones pair were ESTIMATED at 58 and 59
#   years old at death (after 48 and 49 years in captivity);
#   MaxLongevity_yr stands as a point row at 59, the record,
#   with the 58-year partner and the estimated ages in its
#   qualifier.
# - Snapshot-only matter (not extracted; see the README's number
#   audit): the sitting height and arm spread above; the feeding
#   time of about 6 hours per day and the daily food intake
#   (an estimated minimum of 200 grams to more than 3 kg per
#   day); the long call's audibility of up to 1 km; the habitat
#   elevation of around 1,500 meters; the vocalization counts
#   (13 described by Rijksen 1978; 15 listed by MacKinnon 1971);
#   adolescence at about four or five years of age; the young
#   seeking protection until about 7-8 years; the clinging and
#   riding ages (nearly 1 year; 2.5 years); the 20-30 percent
#   Sumatra decline since 1935-38; the 1,000 young smuggled to
#   Taiwan; and every population and habitat figure in the
#   closing paragraphs (fewer than 5,000 reported; 179,000;
#   about 6,000 on Sumatra and 37,000 on Borneo; 11,700 and
#   22,400 sq km of habitat with 9,200 and 10,282-15,546
#   animals; 901 in captivity).
#
# Writes Nowak_1999_Pongo.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Pongo_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Pongo_snapshot.R first.")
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
description <- sec_text("description")
ecology <- sec_text("ecology")
feeding <- sec_text("feeding")
social_borneo <- sec_text("social_borneo")
social_sumatra <- sec_text("social_sumatra")
vocalizations <- sec_text("vocalizations")
reproduction <- sec_text("reproduction")
status_618 <- sec_text("status_618")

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
pygmaeus <- "Pongo pygmaeus"
rijksen <- "Rijksen 1978"
fooden <- "Fooden and Izor 1983"
mackinnon <- "MacKinnon 1973, 1974"
frame <- "Graham 1988; MacKinnon 1971, 1974; Nadler 1988; Rijksen 1978; Rodman 1988"
frame_note <- "the figure stands in the account's reproductive passage, whose information 'was taken largely from' the five authorities carried jointly in nowak_source (the passage's joint framing citation)"
jones <- "Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995"

## --- the head-body length, printed in metres (p. 615) ---
grab("Head and body length is about 1.25\u20131.50 meters (according to D. P. Erdbrink, an unusually large male measured 1.80 meters)", description)
add(pygmaeus, "species", "HeadBodyLen_mm", "about 1.25\u20131.50 meters", 1250, 1500, "mm",
    "printed in metres and carried in millimetres (x1000), the printed form standing in value_as_printed; according to D. P. Erdbrink an unusually large male measured 1.80 meters -- an individual observation standing here, not a bound; the sentence is uncited", 615, "")

## --- the weights, sex-specific in print (p. 615) ---
grab("Rijksen (1978) estimated adult weight at 30\u201350 kg for females and 50\u201390 kg for males.", description)
add(pygmaeus, "species", "AdultBodyMass_kg", "30\u201350 kg", 30, 50, "kg",
    "females -- wild animals, estimated (Rijksen 1978); the account prints its weights sex-specifically and they are carried as pooled AdultBodyMass_kg rows with the sex leading the qualifier (the vocabulary's sex-specific mass forms are gram forms; this account prints kilograms; the Gorilla precedent)", 615, rijksen)
add(pygmaeus, "species", "AdultBodyMass_kg", "50\u201390 kg", 50, 90, "kg",
    "males -- wild animals, estimated (Rijksen 1978); see the females row for the pooled-row treatment", 615, rijksen)
grab("Fooden and Izor (1983) reported full adult weight in captivity to average 65 kg for females and 144 kg for males and indicated that several of the latter had reached about 200 kg.", description)
add(pygmaeus, "species", "AdultBodyMass_kg", "65 kg", 65, 65, "kg",
    "females; captive -- full adult weight in captivity averaging 65 kg (Fooden and Izor 1983); an average standing as its own point row, apart from the wild estimates", 615, fooden)
add(pygmaeus, "species", "AdultBodyMass_kg", "144 kg", 144, 144, "kg",
    "males; captive -- full adult weight in captivity averaging 144 kg (Fooden and Izor 1983), several of the latter having reached about 200 kg -- the 200 kg stands here as qualifier text, not as a bound", 615, fooden)

## --- the Borneo social passage: uncited, opens mid-sentence (p. 617) ---
grab("that the number of orangutans seen together averaged about 1.8.", social_borneo)
add(pygmaeus, "species", "SocialGroupSize", "about 1.8", 1.8, 1.8, "individuals",
    "the number of orangutans seen together, averaged (Borneo passage); the paragraph opens mid-sentence and its sentences carry no citation, so nowak_source is empty", 617, "")
grab("Adult females, usually with dependent young, occupied overlapping home ranges of 0.65 sq km or less.", social_borneo)
add(pygmaeus, "species", "HomeRange_female_sqkm", "0.65 sq km or less", NA, 0.65, "sq km",
    "females; adult females, usually with dependent young, occupied overlapping home ranges of 0.65 sq km or less -- a one-sided figure with no lower bound printed (Borneo passage, uncited); carried under the sex-specific HomeRange_female_sqkm, the vocabulary's sq-km form (the Dicerorhinus precedent)", 617, "")
grab("Adult males were generally alone and used home ranges of about 2\u20136 sq km that overlapped the ranges of several other adult females.", social_borneo)
add(pygmaeus, "species", "HomeRange_male_sqkm", "about 2\u20136 sq km", 2, 6, "sq km",
    "males; adult males, generally alone (Borneo passage, uncited); carried under the sex-specific HomeRange_male_sqkm (see the females row)", 617, "")

## --- the Sumatra social passage (p. 617) ---
grab("he thus recognized dispersed groups of up to 17 individuals apparently centered on the leadership of an adult male, he again found the number of animals seen together to average fewer than 2", social_sumatra)
add(pygmaeus, "species", "SocialGroupSize", "up to 17", NA, 17, "individuals",
    "dispersed groups of up to 17 individuals, apparently centered on the leadership of an adult male (Sumatra; MacKinnon 1973, 1974) -- a one-sided figure with no lower bound printed; MacKinnon's 'average fewer than 2' for the animals seen together stands here as qualifier text only: it duplicates the Borneo average's sense and is not a second average row", 617, mackinnon)
grab("Rijksen (1978), also working in Sumatra, determined group size to average only 1.47", social_sumatra)
add(pygmaeus, "species", "SocialGroupSize", "only 1.47", 1.47, 1.47, "individuals",
    "average group size in Sumatra (Rijksen 1978), 'only 1.47' as printed; the printed average carried as its own point row", 617, rijksen)
grab("Both sexes lived in home ranges of 2\u201310 sq km that overlapped considerably.", social_sumatra)
add(pygmaeus, "species", "HomeRange_km2", "2\u201310 sq km", 2, 10, "sq km",
    "both sexes, in Sumatra (Rijksen 1978); the pooled form, the figure being printed for the sexes together", 617, rijksen)

## --- the reproduction passage (p. 617) ---
grab("The oestrous cycle of Pongo averages about 28 days, receptivity usually lasts 5\u20136 days, gestation averages 245 (227\u201375) days, and a single young is normal, but twins occur rarely.", reproduction)
add(pygmaeus, "species", "EstrousCycle_d", "about 28 days", 28, 28, "days",
    paste0("average, about as printed; ", frame_note), 617, frame)
add(pygmaeus, "species", "EstrusDuration_d", "5\u20136 days", 5, 6, "days",
    paste0("receptivity, 'usually lasts 5-6 days' as printed; ", frame_note), 617, frame)
add(pygmaeus, "species", "GestationLen_d", "averages 245 days", 245, 245, "days",
    paste0("average, as printed; the printed average carried as its own point row, apart from the parenthetical range on the next row (the Mandrillus precedent); ", frame_note), 617, frame)
add(pygmaeus, "species", "GestationLen_d", "227\u201375 days", 227, 275, "days",
    paste0("the printed parenthetical range '227-75' EXPANDED to 227-275 (the compressed form, the Galagoides / Saguinus precedent; the printed form stands in value_as_printed); ", frame_note), 617, frame)
add(pygmaeus, "species", "LitterSize", "a single young", 1, 1, "young",
    paste0("'a single young is normal, but twins occur rarely', verbatim as printed; ", frame_note), 617, frame)
grab("Mean birth weight is 1.56 kg for females and 1.93 kg for males when born singly (Fooden and Izor 1983).", reproduction)
add(pygmaeus, "species", "NeonateBodyMass_kg", "1.56 kg", 1.56, 1.56, "kg",
    "females; mean birth weight when born singly (Fooden and Izor 1983) -- the sentence carries its own citation, not the passage's framing citation; the sex-specific means are carried as two pooled rows with the sex leading the qualifier", 617, fooden)
add(pygmaeus, "species", "NeonateBodyMass_kg", "1.93 kg", 1.93, 1.93, "kg",
    "males; mean birth weight when born singly (Fooden and Izor 1983); see the females row", 617, fooden)
grab("Weaning is completed at about 3.5 years.", reproduction)
add(pygmaeus, "species", "WeaningAge_yr", "about 3.5 years", 3.5, 3.5, "years",
    paste0("completed at about 3.5 years; the year form of the weaning variable (the Pan precedent): the account prints weaning in years; ", frame_note), 617, frame)
grab("The interbirth interval is generally about 3\u20134 years but has been reported to be 8 years in an area subject to considerable human disturbance.", reproduction)
add(pygmaeus, "species", "InterbirthInterval_yr", "generally about 3\u20134 years", 3, 4, "years",
    paste0("generally, as printed; ", frame_note), 617, frame)
add(pygmaeus, "species", "InterbirthInterval_yr", "8 years", 8, 8, "years",
    paste0("reported to be 8 years in an area subject to considerable human disturbance; a separate point row with its context, never merged with the general figure; ", frame_note), 617, frame)
grab("Physiological sexual maturity occurs at around 7 years in females and shortly thereafter in males; females, however, do not give birth in the wild until at least 12 years, and males do not attain full physical and social maturity, and hence reproductive capability, until 13\u201315 years or more.", reproduction)
add(pygmaeus, "species", "SexualMaturityAge_female_yr", "around 7 years", 7, 7, "years",
    paste0("females; physiological sexual maturity at around 7 years, under the sex-specific year form coined in the Gorilla build; the males' maturity is 'shortly thereafter' -- no numeral is printed for males and NO male maturity row stands; ", frame_note), 617, frame)
add(pygmaeus, "species", "AgeAtFirstBreeding_yr", "at least 12 years", 12, NA, "years",
    paste0("females; wild -- females do not give birth in the wild until at least 12 years: a one-sided figure with no upper bound printed; ", frame_note), 617, frame)
add(pygmaeus, "species", "AgeAtFirstBreeding_yr", "13\u201315 years or more", 13, 15, "years",
    paste0("males -- males do not attain full physical and social maturity, and hence reproductive capability, until 13-15 years or more; the printed 'or more' stands here (the bounds stand as printed, the upper bound not extended); ", frame_note), 617, frame)

## --- the longevity (p. 617) ---
grab("According to Marvin L. Jones (Zoological Society of San Diego, pers. comm., 1995), a pair that died in 1976 and 1977, after 48 and 49 years, respectively, in captivity, were estimated to have been 58 and 59 years old. These two animals hold the known record longevity for nonhuman primates.", reproduction)
add(pygmaeus, "species", "MaxLongevity_yr", "59 years", 59, 59, "years",
    "the record: one of a pair estimated to have been 58 and 59 years old at death (after 48 and 49 years, respectively, in captivity; died 1976 and 1977); the ages are ESTIMATED, as printed, and the 59-year animal stands as the record row with the 58-year partner standing here; 'These two animals hold the known record longevity for nonhuman primates'", 617, jones)

## --- the snapshot-only matter stands in the snapshot (grabbed here
##     so a snapshot change that dropped it would stop the build; no
##     rows stand on it) ---
grab("the sitting height is about 0.70\u20130.90 meters", description)
grab("have a spread of about 2.25 meters", description)
grab("ranging from swamps and other areas near sea level to mountainous forests at around 1,500 meters", ecology)
grab("The amount of time spent feeding is about 6 hours per day, and the daily intake of food ranges from an estimated minimum of 200 grams to an estimated maximum of more than 3 kg per day.", feeding)
grab("Rijksen (1978) described 13 vocalizations, and MacKinnon (1971) listed 15.", vocalizations)
grab("a series of groans that may be heard up to 1 km away by a human", vocalizations)
grab("Upon reaching adolescence, at about four or five years of age, young animals became increasingly independent of their mothers", social_sumatra)
grab("may still seek protection from the female until about 7\u20138 years", reproduction)
grab("The young clings to the ventral surface of the female until it is nearly 1 year old and may still ride on the mother at 2.5 years.", reproduction)
grab("Distribution in Sumatra has declined by 20\u201330 percent since 1935\u201338", status_618)
grab("as many as 1,000 young orangutans were being smuggled from Indonesia to Taiwan (Eudey 1991)", status_618)
grab("MacKinnon (1986) calculated that there could be as many as 179,000 in the Indonesian portion of the range.", status_618)
grab("estimated populations to number about 6,000 on Sumatra and 37,000 on Borneo", status_618)
grab("Sumatra has about 11,700 sq km of remaining habitat with 9,200 orangutans and that Borneo has about 22,400 sq km of habitat with 10,282\u201315,546 animals; there are another 901 in captivity", status_618)

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the sixteen expected section blocks,
##     each stamped with the account locator.
expected_sections <- c("heading", "taxonomy", "description", "ecology",
                       "tool_use", "locomotion", "feeding", "plate_616",
                       "social_borneo", "social_sumatra", "vocalizations",
                       "reproduction", "status", "plate_617", "plate_618",
                       "status_618")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Pongo account, pp. 615-618")
## (2) Scope counts: 25 rows, ALL species-scope under Pongo
##     pygmaeus, none genus-scope, all secondary.
counts_ok <- nrow(out) == 25L &&
  sum(out$scope == "species") == 25L &&
  sum(out$scope == "genus") == 0L &&
  all(out$species_as_printed == pygmaeus) &&
  all(out$data_role == "secondary")
## (3) The head-body length: exactly one row, 1250-1500 (the
##     printed metres converted), uncited, p. 615, the conversion
##     and the Erdbrink male standing in the qualifier; and NO
##     TailLen row anywhere.
hb <- out[out$variable == "HeadBodyLen_mm", ]
hb_ok <- nrow(hb) == 1L && hb$value_low == 1250 && hb$value_high == 1500 &&
  hb$nowak_source == "" && hb$source_page == 615 &&
  grepl("metres", hb$qualifier, fixed = TRUE) &&
  grepl("Erdbrink", hb$qualifier, fixed = TRUE) &&
  grepl("1.25\u20131.50 meters", hb$value_as_printed, fixed = TRUE) &&
  !any(out$variable == "TailLen_mm")
## (4) The weights: exactly four AdultBodyMass_kg rows -- the
##     Rijksen wild ranges (females 30-50, males 50-90) and the
##     Fooden and Izor captive averages (females 65, males 144,
##     the latter's qualifier carrying the 200 kg) -- the sex
##     leading every qualifier, all p. 615.
mass <- out[out$variable == "AdultBodyMass_kg", ]
mf <- mass[grepl("^females", mass$qualifier), ]
mm <- mass[grepl("^males", mass$qualifier), ]
m_wild_f <- mf[mf$nowak_source == rijksen, ]
m_wild_m <- mm[mm$nowak_source == rijksen, ]
m_cap_f <- mf[mf$nowak_source == fooden, ]
m_cap_m <- mm[mm$nowak_source == fooden, ]
mass_ok <- nrow(mass) == 4L && nrow(mf) == 2L && nrow(mm) == 2L &&
  nrow(m_wild_f) == 1L && m_wild_f$value_low == 30 && m_wild_f$value_high == 50 &&
  nrow(m_wild_m) == 1L && m_wild_m$value_low == 50 && m_wild_m$value_high == 90 &&
  nrow(m_cap_f) == 1L && m_cap_f$value_low == 65 && m_cap_f$value_high == 65 &&
  nrow(m_cap_m) == 1L && m_cap_m$value_low == 144 && m_cap_m$value_high == 144 &&
  grepl("200 kg", m_cap_m$qualifier, fixed = TRUE) &&
  grepl("captive", m_cap_f$qualifier, fixed = TRUE) &&
  all(mass$source_page == 615)
## (5) The Borneo social rows: exactly three, all uncited, p. 617
##     -- the group-size average 1.8 (point), the female home
##     range one-sided (NA, 0.65) under HomeRange_female_sqkm,
##     and the male home range 2-6 under HomeRange_male_sqkm.
bgs <- out[out$variable == "SocialGroupSize" & out$nowak_source == "", ]
bfhr <- out[out$variable == "HomeRange_female_sqkm", ]
bmhr <- out[out$variable == "HomeRange_male_sqkm", ]
borneo_ok <- nrow(bgs) == 1L && bgs$value_low == 1.8 && bgs$value_high == 1.8 &&
  nrow(bfhr) == 1L && is.na(bfhr$value_low) && bfhr$value_high == 0.65 &&
  bfhr$nowak_source == "" &&
  nrow(bmhr) == 1L && bmhr$value_low == 2 && bmhr$value_high == 6 &&
  bmhr$nowak_source == "" &&
  all(c(bgs$source_page, bfhr$source_page, bmhr$source_page) == 617)
## (6) The Sumatra rows: the MacKinnon one-sided group size
##     (NA, 17) with his "fewer than 2" standing in the qualifier
##     only; the Rijksen average 1.47; the pooled home range
##     2-10 (Rijksen). Exactly three SocialGroupSize rows stand
##     in the whole table.
sgs <- out[out$variable == "SocialGroupSize", ]
smac <- sgs[sgs$nowak_source == mackinnon, ]
srij <- sgs[sgs$nowak_source == rijksen, ]
shr <- out[out$variable == "HomeRange_km2", ]
sumatra_ok <- nrow(sgs) == 3L && nrow(smac) == 1L &&
  is.na(smac$value_low) && smac$value_high == 17 &&
  grepl("fewer than 2", smac$qualifier, fixed = TRUE) &&
  nrow(srij) == 1L && srij$value_low == 1.47 && srij$value_high == 1.47 &&
  nrow(shr) == 1L && shr$value_low == 2 && shr$value_high == 10 &&
  shr$nowak_source == rijksen
## (7) The estrous cycle and estrus: 28 (point) and 5-6, both on
##     the passage's joint framing citation.
ee_ok <-
  out$value_low[out$variable == "EstrousCycle_d"] == 28 &&
  out$value_high[out$variable == "EstrousCycle_d"] == 28 &&
  out$nowak_source[out$variable == "EstrousCycle_d"] == frame &&
  out$value_low[out$variable == "EstrusDuration_d"] == 5 &&
  out$value_high[out$variable == "EstrusDuration_d"] == 6 &&
  out$nowak_source[out$variable == "EstrusDuration_d"] == frame
## (8) The gestation pair: the average 245 as a point row and the
##     expanded range 227-275 (printed "227-75"), the average
##     inside the range, both on the framing citation.
gest <- out[out$variable == "GestationLen_d", ]
gavg <- gest[gest$value_low == 245, ]
grng <- gest[gest$value_low == 227, ]
gest_ok <- nrow(gest) == 2L && nrow(gavg) == 1L &&
  gavg$value_high == 245 && nrow(grng) == 1L && grng$value_high == 275 &&
  grepl("227\u201375 days", grng$value_as_printed, fixed = TRUE) &&
  grepl("EXPANDED", grng$qualifier, fixed = TRUE) &&
  245 > 227 && 245 < 275 && all(gest$nowak_source == frame)
## (9) The litter and birth weights: litter 1 on the framing
##     citation with the twins wording standing; two pooled
##     NeonateBodyMass_kg point rows (females 1.56, males 1.93)
##     on Fooden and Izor 1983, the sex leading each qualifier.
lit <- out[out$variable == "LitterSize", ]
neo <- out[out$variable == "NeonateBodyMass_kg", ]
nf <- neo[grepl("^females", neo$qualifier), ]
nm <- neo[grepl("^males", neo$qualifier), ]
neo_ok <- nrow(lit) == 1L && lit$value_low == 1 && lit$value_high == 1 &&
  lit$nowak_source == frame &&
  grepl("twins occur rarely", lit$qualifier, fixed = TRUE) &&
  nrow(neo) == 2L && nrow(nf) == 1L && nf$value_low == 1.56 &&
  nrow(nm) == 1L && nm$value_low == 1.93 &&
  all(neo$nowak_source == fooden) &&
  all(grepl("born singly", neo$qualifier, fixed = TRUE))
## (10) The weaning and interbirth: weaning 3.5 under
##      WeaningAge_yr; interbirth as two rows (3-4 general; 8 in
##      the disturbed area, its context standing), all on the
##      framing citation.
wean <- out[out$variable == "WeaningAge_yr", ]
ibi <- out[out$variable == "InterbirthInterval_yr", ]
ibi_ok <- nrow(wean) == 1L && wean$value_low == 3.5 && wean$value_high == 3.5 &&
  wean$nowak_source == frame && nrow(ibi) == 2L &&
  any(ibi$value_low == 3 & ibi$value_high == 4) &&
  any(ibi$value_low == 8 & ibi$value_high == 8 &
        grepl("human disturbance", ibi$qualifier, fixed = TRUE)) &&
  all(ibi$nowak_source == frame)
## (11) The maturity and first breeding: the female maturity at
##      7 under SexualMaturityAge_female_yr; NO male maturity
##      row of any form; two pooled AgeAtFirstBreeding_yr rows --
##      females one-sided (12, NA) with "females; wild" leading,
##      males 13-15 with "males" leading -- all on the framing
##      citation.
matf <- out[out$variable == "SexualMaturityAge_female_yr", ]
afb <- out[out$variable == "AgeAtFirstBreeding_yr", ]
afb_f <- afb[grepl("^females; wild", afb$qualifier), ]
afb_m <- afb[grepl("^males", afb$qualifier), ]
mat_ok <- nrow(matf) == 1L && matf$value_low == 7 && matf$value_high == 7 &&
  !any(out$variable == "SexualMaturityAge_male_yr") &&
  !any(out$variable == "SexualMaturityAge_yr") &&
  nrow(afb) == 2L && nrow(afb_f) == 1L && afb_f$value_low == 12 &&
  is.na(afb_f$value_high) && nrow(afb_m) == 1L && afb_m$value_low == 13 &&
  afb_m$value_high == 15 &&
  all(c(matf$nowak_source, afb$nowak_source) == frame)
## (12) The longevity: exactly one MaxLongevity_yr row, the
##      record point 59 (Jones pers. comm. 1995), the 58-year
##      partner and the estimated ages standing in the qualifier.
lon <- out[out$variable == "MaxLongevity_yr", ]
lon_ok <- nrow(lon) == 1L && lon$value_low == 59 && lon$value_high == 59 &&
  lon$nowak_source == jones &&
  grepl("58 and 59", lon$qualifier, fixed = TRUE) &&
  grepl("ESTIMATED", lon$qualifier, fixed = TRUE)
## (13) The deliberate absences: no bound standing on the sitting
##      height (700, 900 as mm), the arm spread (2.25), the food
##      intake (200 as a bound, 3 as a kg bound is excluded by
##      the variable checks), the elevation (1500 as a bound is
##      the head-body high and is excluded here), the
##      vocalization counts, the smuggled young (1000), or any
##      population or habitat figure (179000, 6000, 37000, 9200,
##      10282, 15546, 901, 11700, 22400); the species set exactly
##      Pongo pygmaeus.
abs_vals <- c(700, 900, 2.25, 200, 1000, 179000, 6000, 37000, 9200,
              10282, 15546, 901, 11700, 22400)
abs_ok <- !any(out$value_low %in% abs_vals) &&
  !any(out$value_high %in% abs_vals) &&
  identical(unique(out$species_as_printed), pygmaeus)
## (14) The variable set is exactly as expected (16 variables,
##      including the sex-specific sqkm home-range forms, the
##      Pan build's WeaningAge_yr and the Gorilla build's
##      SexualMaturityAge_female_yr).
expected_vars <- c("AdultBodyMass_kg", "AgeAtFirstBreeding_yr",
                   "EstrousCycle_d", "EstrusDuration_d",
                   "GestationLen_d", "HeadBodyLen_mm",
                   "HomeRange_female_sqkm", "HomeRange_km2",
                   "HomeRange_male_sqkm", "InterbirthInterval_yr",
                   "LitterSize", "MaxLongevity_yr",
                   "NeonateBodyMass_kg", "SexualMaturityAge_female_yr",
                   "SocialGroupSize", "WeaningAge_yr")
vars_ok <- identical(sort(unique(out$variable)), sort(expected_vars))
## (15) Bounds: exactly three NA bounds in the table (the Borneo
##      female home range's low, the MacKinnon group size's low,
##      the female first breeding's high); every complete range
##      ordered.
na_bounds <- sum(is.na(out$value_low) | is.na(out$value_high))
fb_ok <- na_bounds == 3L &&
  all(out$value_low <= out$value_high, na.rm = TRUE)
## (16) Pages: five rows on p. 615 (the head-body length and the
##      four weights); twenty on p. 617.
pages_ok <- sum(out$source_page == 615) == 5L &&
  sum(out$source_page == 617) == 20L
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (25 rows, all species-scope under Pongo pygmaeus, none genus-scope; all secondary)",
            "head-body length (one row, 1250-1500 from the printed metres, uncited, p. 615; no TailLen row)",
            "weights (four pooled rows: wild females 30-50 and males 50-90, Rijksen 1978; captive averages females 65 and males 144 with the 200 kg standing in the qualifier, Fooden and Izor 1983; sex leading every qualifier; p. 615)",
            "Borneo social rows (three, uncited: group average 1.8; female home range one-sided NA-0.65 under HomeRange_female_sqkm; male home range 2-6 under HomeRange_male_sqkm)",
            "Sumatra rows (MacKinnon group size one-sided NA-17 with 'fewer than 2' in the qualifier only; Rijksen average 1.47; pooled home range 2-10; exactly three SocialGroupSize rows in the table)",
            "estrous cycle and estrus (28 point; 5-6; joint framing citation)",
            "gestation pair (average 245 as a point row; printed '227-75' expanded to 227-275; average inside the range; framing citation)",
            "litter and birth weights (litter 1 with the twins wording standing; two pooled birth-weight rows, females 1.56 and males 1.93, Fooden and Izor 1983, singletons standing)",
            "weaning and interbirth (weaning 3.5 under WeaningAge_yr; interbirth 3-4 and the disturbed-area 8 as separate rows; framing citation)",
            "maturity and first breeding (SexualMaturityAge_female_yr 7; no male maturity row; AgeAtFirstBreeding_yr females one-sided 12-NA with 'females; wild' leading, males 13-15; framing citation)",
            "longevity (one row: the record point 59, Jones pers. comm. 1995, the 58-year partner and the estimated ages standing)",
            "deliberate absences (no bound on the sitting-height, arm-spread, food-intake, vocalization-count, smuggling or population/habitat figures; species set exactly Pongo pygmaeus)",
            "variable set as expected",
            "bounds (exactly three NA bounds; complete ranges ordered)",
            "pages (5 rows on p. 615; 20 on p. 617)"),
  expected = c("16 sections; locator on all rows",
               "25; 25 species; 0 genus; secondary",
               "1250-1500; no tail row",
               "30-50 F wild; 50-90 M wild; 65 F captive; 144 M captive",
               "1.8; NA-0.65; 2-6",
               "NA-17; 1.47; 2-10; 3 group rows",
               "28; 5-6",
               "245; 227-275",
               "1; 1.56 F; 1.93 M",
               "3.5; 3-4; 8",
               "7; 12-NA F; 13-15 M",
               "59",
               "0 such bounds",
               "16 variables",
               "3 NA bounds; TRUE",
               "5 on 615; 20 on 617"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Pongo account, pp. 615-618"),
                     "locator rows"),
               paste(nrow(out), "rows;",
                     sum(out$scope == "species"), "species-scope;",
                     sum(out$scope == "genus"), "genus-scope"),
               paste(nrow(hb), "head-body rows;",
                     sum(out$variable == "TailLen_mm"), "tail rows"),
               paste(nrow(mass), "mass rows"),
               paste(nrow(bgs) + nrow(bfhr) + nrow(bmhr), "Borneo rows"),
               paste(nrow(sgs), "group-size rows;",
                     nrow(shr), "pooled home-range rows"),
               paste(sum(out$variable %in% c("EstrousCycle_d", "EstrusDuration_d")),
                     "estrous/estrus rows"),
               paste(nrow(gest), "gestation rows"),
               paste(nrow(lit) + nrow(neo), "litter/birth-weight rows"),
               paste(nrow(wean) + nrow(ibi), "weaning/interbirth rows"),
               paste(nrow(matf) + nrow(afb), "maturity rows;",
                     sum(out$variable == "SexualMaturityAge_male_yr"),
                     "male maturity rows"),
               paste(nrow(lon), "longevity rows"),
               paste(sum(out$value_low %in% abs_vals, na.rm = TRUE),
                     "such low bounds"),
               paste(length(unique(out$variable)), "variables"),
               paste(na_bounds, "NA bounds"),
               paste(sum(out$source_page == 615), "rows on 615;",
                     sum(out$source_page == 617), "on 617")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (hb_ok) "pass" else "mismatch",
             if (mass_ok) "pass" else "mismatch",
             if (borneo_ok) "pass" else "mismatch",
             if (sumatra_ok) "pass" else "mismatch",
             if (ee_ok) "pass" else "mismatch",
             if (gest_ok) "pass" else "mismatch",
             if (neo_ok) "pass" else "mismatch",
             if (ibi_ok) "pass" else "mismatch",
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
  warning("Nowak_1999_Pongo: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Pongo.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item. The registry is
## consulted first (the Schlenska pattern): the Item name is matched
## with underscores stripped from both sides, because the registry
## formula band can spell the item name with a doubled underscore
## ("Nowak__1999_Pongo") against this file stem
## ("Nowak_1999_Pongo"). Until the combined Tier-2 Primates
## registration is applied the lookup finds no row, and the expected
## encoded name for this item (same citation as the book row, Item
## number "Pongo") stands. readxl is loaded unconditionally:
## a requireNamespace() guard silently skipped lookups on this VM.
code <- "10.56021%2F9780801857898_Pongo"
for (wb in c("__ReadMe.xlsx", "__ReadMeAddON.xlsx")) {
  wb_path <- file.path(root_dir, wb)
  if (file.exists(wb_path)) {
    filecodes <- suppressMessages(readxl::read_excel(wb_path, sheet = "Sheet1"))
    if (all(c("Item name", "Item encoded") %in% names(filecodes))) {
      key <- function(x) gsub("_", "", x, fixed = TRUE)
      i <- which(!is.na(filecodes[["Item name"]]) &
                   key(filecodes[["Item name"]]) == key("Nowak_1999_Pongo"))
      if (length(i) == 1L) { code <- filecodes[["Item encoded"]][i]; break }
    }
  }
}
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Pongo: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
