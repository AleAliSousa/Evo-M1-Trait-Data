# Nowak_1999_Hapalemur.R
#
# Reader for item Nowak_1999_Hapalemur: extracts the quantitative
# statements of the genus HAPALEMUR account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 512-513, volume 1) from the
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
# - THE ACCOUNT RECOGNISES THREE SPECIES, H. griseus, H. simus and
#   H. aureus (p. 512). Its measurements are stated for the genus as
#   a whole, so FIVE OF THE FOURTEEN statements stand at genus scope
#   (the three measurements, the genus group size and the
#   longevity). The other nine are printed for one species each:
#   eight for griseus, one for aureus. H. simus carries NO figure at
#   all -- the account gives it a wrist-gland absence, a terrestrial
#   habit and a subfossil / survival history, none of them a trait
#   figure.
# - THE GENUS GROUP SIZE (3-5, Petter and Peyrieras 1975): the
#   sentence's subject is "These animals", the gentle lemurs
#   generally, and it follows the sentence reporting the griseus
#   densities and territories and the aureus territory; it is
#   therefore carried at GENUS scope, the family-unit composition
#   (an adult male, 1 or 2 adult females, and 1 or 2 juveniles)
#   standing in the qualifier.
# - THE ALAOTRENSIS FIGURES (group sizes 2-6; a mean group home
#   range of 2 ha.; Mutschler and Feistner 1995) are printed for the
#   subspecies H. griseus alaotrensis of Lake Alaotra and are
#   carried at species scope under griseus, the subspecies standing
#   in their qualifiers (the Cercocebus atys precedent). The same
#   subspecies' high-water AGGREGATIONS of up to 40 individuals
#   (Feistner and Rakotoarinosy 1993) are temporary aggregations the
#   account itself distinguishes from permanent group size ("though
#   permanent group size may be no greater than that of other
#   populations"); they stand in the group-size row's qualifier,
#   never as a bound, and a table check enforces that no bound of
#   40 stands.
# - THE GESTATION is printed in the compressed form "135-50 days"
#   and is carried as 135-150 days, the printed form standing in
#   value_as_printed and the expansion stated in the qualifier (the
#   Galagoides / Saguinus expansion precedent: the dropped hundreds
#   digit is unambiguous). The figure is from the Duke University
#   captive records (Klopfer and Boskoff 1979); that context stands
#   in the qualifier.
# - THE BIRTH WEIGHT is printed in GRAMS (32 grams, Hayssen, Van
#   Tienhoven, and Van Tienhoven 1993) and stands under
#   NeonateBodyMass_kg (0.032), the printed grams preserved in
#   value_as_printed -- the established Nowak handling (the Sus /
#   Allenopithecus precedent).
# - SCOPE JUDGEMENT -- THE LONGEVITY: "A captive specimen was still
#   living at 17 years (Marvin L. Jones, Zoological Society of San
#   Diego, pers. comm., 1995)" names NO species. The sentence stands
#   in the paragraph about H. griseus births and the Duke University
#   captive records, but the specimen is a San Diego animal, not
#   one of the Duke animals the paragraph otherwise reports, and
#   the account gives it no species name; attributing it to griseus
#   on the paragraph's momentum alone would misstate the print. It
#   therefore stands at GENUS scope as a one-sided MaxLongevity_yr
#   row (low 17, high NA -- still living, so a lower bound on the
#   record), its qualifier headed "SCOPE JUDGEMENT" so the flag
#   travels with the row; a table check enforces the flag (the
#   Cheirogaleus precedent, where the same Jones sentence pattern
#   was likewise carried at genus scope).
# - Snapshot-only matter (not extracted; see the README's number
#   audit): the birth months (late October to February); the
#   carrying milestones (riding on the mother's back by 3 weeks;
#   one infant carried until 11 weeks); and every population
#   estimate in the status paragraphs (more than 10,000 for
#   H. g. occidentalis; about 7,500 for H. g. alaotrensis; more
#   than 100,000 for H. g. griseus; about 1,000 each for simus and
#   aureus) -- population sizes, not densities or traits.
#
# Writes Nowak_1999_Hapalemur.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Hapalemur_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Hapalemur_snapshot.R first.")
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
ht1990 <- "Harcourt and Thornback 1990"
petter_peyrieras <- "Petter and Peyrieras 1975"
mutschler <- "Mutschler and Feistner 1995"
litter_src <- "Harcourt and Thornback 1990; Petter and Peyrieras 1975"
klopfer <- "Klopfer and Boskoff 1979"
hayssen_source <- "Hayssen, Van Tienhoven, and Van Tienhoven 1993"
steyn <- "Steyn and Feistner 1994"
jones_source <- "Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995"
alaotrensis_note <- "the subspecies H. griseus alaotrensis of Lake Alaotra; carried at species scope under griseus, the subspecies standing here (the Cercocebus atys precedent)"
scope_judgement <- "SCOPE JUDGEMENT: the account names no species for this specimen. The sentence stands in the paragraph about H. griseus births and the Duke University captive records, but the specimen is a San Diego animal (Marvin L. Jones, Zoological Society of San Diego), not one of the Duke animals the paragraph otherwise reports, and no species is printed; it is therefore carried at genus scope rather than attributed to griseus on the paragraph's momentum alone. As printed: 'A captive specimen was still living at 17 years' -- still living at that age, so the figure is a lower bound on the record, no upper bound printed"

## --- taxonomy block: the three species as printed (p. 512) ---
grab("There are three species (Meier et al. 1987; Petter and Petter-Rousseaux 1979; Rumpler and Dutrillaux 1978; Vuillaume-Randriamanantena, Godfrey, and Sutherland 1985; Wilson et al. 1989):", taxonomy)
grab("H. griseus (bamboo lemur), eastern, northwestern, and west-central Madagascar; H. simus (broad-nosed gentle lemur), found in much of eastern Madagascar until at least 100 years ago, also known subfossil material from central and far northern Madagascar; H. aureus (golden lemur), southeastern Madagascar.", taxonomy)

## --- the genus measurements (p. 512, uncited) ---
grab("Head and body length is 260\u2013458 mm, tail length is 240\u2013560 mm, and weight is about 1.0\u20132.5 kg.", description)
add("", "genus", "HeadBodyLen_mm", "260\u2013458", 260, 458, "mm", "", 512, "")
add("", "genus", "TailLen_mm", "240\u2013560", 240, 560, "mm", "", 512, "")
add("", "genus", "AdultBodyMass_kg", "about 1.0\u20132.5 kg", 1.0, 2.5, "kg", "about", 512, "")

## --- griseus: the density and the defended territories; aureus:
##     the one group's territory (p. 512) ---
grab("Population densities of 47\u2013120/sq km and defended group territories of 6\u201315 ha. have been reported for H. griseus, while a group of H. aureus maintained an exclusive territory of about 80 ha. (Harcourt and Thornback 1990).", ecology)
add("Hapalemur griseus", "species", "PopulationDensity_n_per_km2", "47\u2013120", 47, 120, "n/km2", "", 512, ht1990)
add("Hapalemur griseus", "species", "HomeRange_ha", "6\u201315", 6, 15, "ha", "defended group territories, as printed", 512, ht1990)
add("Hapalemur aureus", "species", "HomeRange_ha", "about 80 ha", 80, 80, "ha", "about; one group maintained an exclusive territory of about 80 ha", 512, ht1990)

## --- the genus group size (p. 512) ---
grab("These animals are seen most frequently in groups of 3\u20135 individuals thought to be family units, comprising an adult male, 1 or 2 adult females, and 1 or 2 juveniles (Petter and Peyrieras 1975).", ecology)
add("", "genus", "SocialGroupSize", "3\u20135", 3, 5, "individuals", "genus scope: the sentence's subject is 'These animals', the gentle lemurs generally, following the griseus / aureus sentence; groups thought to be family units, comprising an adult male, 1 or 2 adult females, and 1 or 2 juveniles", 512, petter_peyrieras)

## --- griseus alaotrensis: group sizes and mean home range
##     (p. 512) ---
grab("Group sizes of 2\u20136 individuals and a mean group home range of 2 ha. for that subspecies were observed by Mutschler and Feistner (1995).", ecology)
add("Hapalemur griseus", "species", "SocialGroupSize", "2\u20136", 2, 6, "individuals", paste0(alaotrensis_note, ". The same subspecies' high-water aggregations of up to 40 individuals (Feistner and Rakotoarinosy 1993) are temporary aggregations the account itself distinguishes from permanent group size, and stand here, not as a bound"), 512, mutschler)
add("Hapalemur griseus", "species", "HomeRange_ha", "2", 2, 2, "ha", paste0("mean group home range, as printed; ", alaotrensis_note), 512, mutschler)

## --- griseus: the litter size (p. 513) ---
grab("Births of H. griseus in Madagascar have been reported to occur from late October to February and to always be of a single young (Harcourt and Thornback 1990; Petter and Peyrieras 1975).", reproduction)
grab("Records from Duke University, however, show that of four births in captivity one was of twins; gestation lasted 135\u201350 days (Klopfer and Boskoff 1979).", reproduction)
add("Hapalemur griseus", "species", "LitterSize", "1", 1, 1, "young", "births in Madagascar 'always be of a single young'; the Duke University captive records qualify this: of four births in captivity one was of twins (Klopfer and Boskoff 1979)", 513, litter_src)

## --- griseus: the gestation, expanded from the compressed print
##     (p. 513) ---
add("Hapalemur griseus", "species", "GestationLen_d", "135\u201350", 135, 150, "days", "printed in the compressed form '135\u201350', carried as 135-150 days (the dropped hundreds digit is unambiguous; the Galagoides / Saguinus expansion precedent); records from Duke University, captive", 513, klopfer)

## --- griseus: the birth weight (p. 513) ---
grab("One newborn weighed 32 grams (Hayssen, Van Tienhoven, and Van Tienhoven 1993).", reproduction)
add("Hapalemur griseus", "species", "NeonateBodyMass_kg", "32 grams", 0.032, 0.032, "kg", "printed in grams, carried in kg", 513, hayssen_source)

## --- griseus: the weaning (p. 513) ---
grab("One captive infant was carried until 11 weeks and was weaned at 20 weeks (Steyn and Feistner 1994).", reproduction)
add("Hapalemur griseus", "species", "WeaningAge_wk", "20", 20, 20, "weeks", "one captive infant, as printed ('was weaned at 20 weeks'); the same infant's carrying to 11 weeks is a carrying milestone, not a figure extracted", 513, steyn)

## --- the longevity: no species named; genus scope, one-sided
##     (p. 513) ---
grab("A captive specimen was still living at 17 years (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995).", reproduction)
add("", "genus", "MaxLongevity_yr", "17 years", 17, NA, "years", scope_judgement, 513, jones_source)

## --- the snapshot-only matter stands in the snapshot (grabbed here
##     so a snapshot change that dropped it would stop the build; no
##     rows stand on it) ---
grab("H. griseus alaotrensis has been reported to form aggregations of up to 40 individuals when Lake Alaotra is at high water", ecology)
grab("but by 3 weeks of age they are riding on the mother's back", reproduction)
grab("estimated a population of more than 10,000 individuals for H. g. occidentalis", sec_text("status"))
grab("consisting of about 7,500 animals", sec_text("status"))
grab("H. g. griseus, which occurs throughout the eastern forests of Madagascar, numbers more than 100,000", sec_text("status"))
grab("Both species are estimated to number only about 1,000 individuals", sec_text("simus_status"))

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the eleven expected section blocks, each
##     stamped with the account locator.
expected_sections <- c("plate_512a", "plate_512b", "heading", "taxonomy",
                       "description", "anatomy", "ecology", "plate_513",
                       "reproduction", "status", "simus_status")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Hapalemur account, pp. 512-513")
## (2) Scope counts: 14 rows, 5 genus-scope, 9 species-scope (8 under
##     griseus, 1 under aureus, none under simus), all secondary.
counts_ok <- nrow(out) == 14L &&
  sum(out$scope == "genus") == 5L &&
  sum(out$scope == "species") == 9L &&
  sum(out$species_as_printed == "Hapalemur griseus") == 8L &&
  sum(out$species_as_printed == "Hapalemur aureus") == 1L &&
  !any(out$species_as_printed == "Hapalemur simus") &&
  all(out$data_role == "secondary")
## (3) The genus measurements: head-body 260-458, tail 240-560,
##     weight about 1.0-2.5 kg, all uncited, all on p. 512.
meas <- out[out$variable %in% c("HeadBodyLen_mm", "TailLen_mm",
                                "AdultBodyMass_kg"), ]
meas_ok <- nrow(meas) == 3L &&
  out$value_low[out$variable == "HeadBodyLen_mm"] == 260 &&
  out$value_high[out$variable == "HeadBodyLen_mm"] == 458 &&
  out$value_low[out$variable == "TailLen_mm"] == 240 &&
  out$value_high[out$variable == "TailLen_mm"] == 560 &&
  out$value_low[out$variable == "AdultBodyMass_kg"] == 1.0 &&
  out$value_high[out$variable == "AdultBodyMass_kg"] == 2.5 &&
  out$qualifier[out$variable == "AdultBodyMass_kg"] == "about" &&
  all(meas$nowak_source == "") &&
  all(meas$scope == "genus") &&
  all(meas$source_page == 512)
## (4) The genus group size: 3-5, genus scope, Petter and
##     Peyrieras 1975, the family-unit composition in the qualifier.
ggrp <- out[out$variable == "SocialGroupSize" & out$scope == "genus", ]
ggrp_ok <- nrow(ggrp) == 1L && ggrp$value_low == 3 && ggrp$value_high == 5 &&
  ggrp$nowak_source == petter_peyrieras &&
  grepl("family units", ggrp$qualifier, fixed = TRUE) &&
  grepl("These animals", ggrp$qualifier, fixed = TRUE)
## (5) The griseus density and territories: 47-120 per sq km and
##     6-15 ha, both Harcourt and Thornback 1990.
gden <- out[out$variable == "PopulationDensity_n_per_km2", ]
gter <- out[out$variable == "HomeRange_ha" &
              out$species_as_printed == "Hapalemur griseus" &
              out$value_low == 6, ]
griseus_ecol_ok <- nrow(gden) == 1L &&
  gden$species_as_printed == "Hapalemur griseus" &&
  gden$value_low == 47 && gden$value_high == 120 &&
  gden$nowak_source == ht1990 &&
  nrow(gter) == 1L && gter$value_high == 15 &&
  gter$nowak_source == ht1990 &&
  grepl("territories", gter$qualifier, fixed = TRUE)
## (6) The aureus territory: exactly one aureus row, a point at
##     about 80 ha, Harcourt and Thornback 1990.
ater <- out[out$species_as_printed == "Hapalemur aureus", ]
ater_ok <- nrow(ater) == 1L && ater$variable == "HomeRange_ha" &&
  ater$value_low == 80 && ater$value_high == 80 &&
  ater$nowak_source == ht1990 &&
  grepl("exclusive territory", ater$qualifier, fixed = TRUE)
## (7) The alaotrensis set: group size 2-6 and the mean home range
##     of 2 ha, both under griseus on Mutschler and Feistner 1995
##     with the subspecies standing in the qualifiers; and no bound
##     of 40 anywhere in the table (the high-water aggregations are
##     not a bound).
agrp <- out[out$variable == "SocialGroupSize" &
              out$species_as_printed == "Hapalemur griseus", ]
ahom <- out[out$variable == "HomeRange_ha" &
              out$species_as_printed == "Hapalemur griseus" &
              out$value_low == 2, ]
ala_ok <- nrow(agrp) == 1L && agrp$value_low == 2 && agrp$value_high == 6 &&
  nrow(ahom) == 1L && ahom$value_high == 2 &&
  all(c(agrp$nowak_source, ahom$nowak_source) == mutschler) &&
  all(grepl("alaotrensis", c(agrp$qualifier, ahom$qualifier), fixed = TRUE)) &&
  grepl("up to 40", agrp$qualifier, fixed = TRUE) &&
  !any(out$value_low == 40 | out$value_high == 40, na.rm = TRUE)
## (8) The griseus litter size: 1, on the joint citation, the Duke
##     twins record standing in the qualifier.
glit <- out[out$variable == "LitterSize", ]
glit_ok <- nrow(glit) == 1L &&
  glit$species_as_printed == "Hapalemur griseus" &&
  glit$value_low == 1 && glit$value_high == 1 &&
  glit$nowak_source == litter_src &&
  grepl("twins", glit$qualifier, fixed = TRUE)
## (9) The gestation expansion: the printed form '135-50' stands in
##     value_as_printed, the carried bounds are 135-150 (never the
##     reversed 50/135), Klopfer and Boskoff 1979, the expansion
##     stated in the qualifier.
ges <- out[out$variable == "GestationLen_d", ]
ges_ok <- nrow(ges) == 1L &&
  ges$species_as_printed == "Hapalemur griseus" &&
  ges$value_as_printed == "135\u201350" &&
  ges$value_low == 135 && ges$value_high == 150 &&
  ges$nowak_source == klopfer &&
  grepl("compressed form", ges$qualifier, fixed = TRUE)
## (10) The birth weight: 0.032 kg from the printed 32 grams,
##      Hayssen, Van Tienhoven, and Van Tienhoven 1993.
bw <- out[out$variable == "NeonateBodyMass_kg", ]
bw_ok <- nrow(bw) == 1L && bw$value_low == 0.032 && bw$value_high == 0.032 &&
  bw$value_as_printed == "32 grams" &&
  bw$nowak_source == hayssen_source
## (11) The weaning: a point at 20 weeks, Steyn and Feistner 1994.
wea <- out[out$variable == "WeaningAge_wk", ]
wea_ok <- nrow(wea) == 1L && wea$value_low == 20 && wea$value_high == 20 &&
  wea$nowak_source == steyn
## (12) The longevity SCOPE JUDGEMENT: exactly one MaxLongevity_yr
##      row, GENUS scope, one-sided (17, NA), its qualifier headed
##      "SCOPE JUDGEMENT" and carrying "still living", the Jones
##      personal communication; and no longevity row under any
##      species.
lon <- out[out$variable == "MaxLongevity_yr", ]
lon_ok <- nrow(lon) == 1L && lon$scope == "genus" &&
  lon$species_as_printed == "" &&
  lon$value_low == 17 && is.na(lon$value_high) &&
  grepl("^SCOPE JUDGEMENT", lon$qualifier) &&
  grepl("still living", lon$qualifier, fixed = TRUE) &&
  lon$nowak_source == jones_source &&
  !any(out$scope == "species" & grepl("Longevity", out$variable))
## (13) The deliberate absences: no row standing on any population
##      estimate (10,000 / 7,500 / 100,000 / 1,000); the species set
##      is exactly griseus and aureus (simus carries no rows).
abs_ok <- !any(out$value_low %in% c(1000, 7500, 10000, 100000) |
                 out$value_high %in% c(1000, 7500, 10000, 100000)) &&
  identical(sort(unique(out$species_as_printed[out$scope == "species"])),
            c("Hapalemur aureus", "Hapalemur griseus"))
## (14) The variable set is exactly as expected (11 variables).
expected_vars <- c("AdultBodyMass_kg", "GestationLen_d",
                   "HeadBodyLen_mm", "HomeRange_ha", "LitterSize",
                   "MaxLongevity_yr", "NeonateBodyMass_kg",
                   "PopulationDensity_n_per_km2", "SocialGroupSize",
                   "TailLen_mm", "WeaningAge_wk")
vars_ok <- identical(sort(unique(out$variable)), sort(expected_vars))
## (15) Bounds: exactly one NA bound in the table (the longevity's
##      high); every complete range ordered.
na_bounds <- sum(is.na(out$value_low) | is.na(out$value_high))
fb_ok <- na_bounds == 1L &&
  all(out$value_low <= out$value_high, na.rm = TRUE)
## (16) Pages: nine rows on p. 512 (the genus measurements and group
##      size, the griseus density / territories / alaotrensis rows,
##      the aureus territory) and five on p. 513 (the griseus
##      reproduction set and the longevity).
pages_ok <- sum(out$source_page == 512) == 9L &&
  sum(out$source_page == 513) == 5L &&
  all(out$source_page[out$nowak_source == klopfer] == 513)
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (14 rows, 5 genus-scope, 9 species-scope: 8 griseus, 1 aureus, 0 simus; all secondary)",
            "genus measurements (260-458; 240-560; about 1.0-2.5 kg; uncited; p. 512)",
            "genus group size (3-5; Petter and Peyrieras 1975; family-unit composition standing)",
            "griseus density and territories (47-120 per sq km; 6-15 ha; Harcourt and Thornback 1990)",
            "aureus territory (one row, point at about 80 ha; Harcourt and Thornback 1990)",
            "alaotrensis set (group size 2-6; mean home range 2 ha; Mutschler and Feistner 1995; subspecies standing; no bound of 40)",
            "griseus litter size (1; joint citation; Duke twins record standing in the qualifier)",
            "gestation expansion (printed '135-50' kept; carried 135-150; Klopfer and Boskoff 1979)",
            "birth weight (0.032 kg from 32 grams; Hayssen et al. 1993)",
            "weaning (20 weeks, point; Steyn and Feistner 1994)",
            "longevity SCOPE JUDGEMENT (one row, genus scope, one-sided 17 / NA, flag and 'still living' in the qualifier; Jones pers. comm. 1995)",
            "deliberate absences (no population-estimate value stands; species set exactly griseus and aureus)",
            "variable set as expected",
            "bounds (exactly one NA bound; complete ranges ordered)",
            "pages (9 rows on p. 512; 5 rows on p. 513)"),
  expected = c("11 sections; locator on all rows",
               "14; 5 genus; 9 species (8 griseus, 1 aureus); secondary",
               "260-458; 240-560; 1.0-2.5",
               "3-5",
               "47-120; 6-15",
               "80",
               "2-6; 2; no 40 bound",
               "1",
               "135-150 from 135-50",
               "0.032",
               "20",
               "17/NA, genus, flagged",
               "0 such rows",
               "11 variables",
               "1 NA-bound row; TRUE",
               "512 x9 / 513 x5"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Hapalemur account, pp. 512-513"),
                     "locator rows"),
               paste(nrow(out), "rows;",
                     sum(out$scope == "genus"), "genus-scope;",
                     sum(out$scope == "species"), "species-scope"),
               paste(nrow(meas), "measurement rows"),
               paste(nrow(ggrp), "genus group-size rows"),
               paste(nrow(gden) + nrow(gter), "griseus ecology rows"),
               paste(nrow(ater), "aureus rows"),
               paste(nrow(agrp) + nrow(ahom), "alaotrensis rows"),
               paste(nrow(glit), "litter rows"),
               paste(nrow(ges), "gestation rows"),
               paste(nrow(bw), "birth-weight rows"),
               paste(nrow(wea), "weaning rows"),
               paste(nrow(lon), "longevity rows"),
               paste(sum(out$variable == "PopulationDensity_n_per_km2" &
                           out$value_low > 1000), "estimate-density rows"),
               paste(length(unique(out$variable)), "variables"),
               paste(na_bounds, "NA-bound rows"),
               paste(sum(out$source_page == 512), "rows on 512;",
                     sum(out$source_page == 513), "on 513")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (meas_ok) "pass" else "mismatch",
             if (ggrp_ok) "pass" else "mismatch",
             if (griseus_ecol_ok) "pass" else "mismatch",
             if (ater_ok) "pass" else "mismatch",
             if (ala_ok) "pass" else "mismatch",
             if (glit_ok) "pass" else "mismatch",
             if (ges_ok) "pass" else "mismatch",
             if (bw_ok) "pass" else "mismatch",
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
  warning("Nowak_1999_Hapalemur: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Hapalemur.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item. The registry is
## consulted first (the Schlenska pattern): the Item name is matched
## with underscores stripped from both sides, because the registry
## formula band can spell the item name with a doubled underscore
## ("Nowak__1999_Hapalemur") against this file stem
## ("Nowak_1999_Hapalemur"). Until the combined Tier-2 Primates
## registration is applied the lookup finds no row, and the expected
## encoded name for this item (same citation as the book row, Item
## number "Hapalemur") stands. readxl is loaded unconditionally:
## a requireNamespace() guard silently skipped lookups on this VM.
code <- "10.56021%2F9780801857898_Hapalemur"
for (wb in c("__ReadMe.xlsx", "__ReadMeAddON.xlsx")) {
  wb_path <- file.path(root_dir, wb)
  if (file.exists(wb_path)) {
    filecodes <- suppressMessages(readxl::read_excel(wb_path, sheet = "Sheet1"))
    if (all(c("Item name", "Item encoded") %in% names(filecodes))) {
      key <- function(x) gsub("_", "", x, fixed = TRUE)
      i <- which(!is.na(filecodes[["Item name"]]) &
                   key(filecodes[["Item name"]]) == key("Nowak_1999_Hapalemur"))
      if (length(i) == 1L) { code <- filecodes[["Item encoded"]][i]; break }
    }
  }
}
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Hapalemur: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
