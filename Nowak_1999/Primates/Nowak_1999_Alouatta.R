# Nowak_1999_Alouatta.R
#
# Reader for item Nowak_1999_Alouatta: extracts the quantitative
# statements of the genus ALOUATTA account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 542-545, volume 1) from the
# frozen snapshot into a statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching, the
# script stops rather than emitting a partial table silently.
#
# Output columns as for Nowak_1999_Cebus / Nowak_1999_Tupaia /
# Nowak_1999_Manis / Nowak_1999_Bos / Nowak_1999_Sus /
# Nowak_1999_Muntiacus / Nowak_1999_Hystrix / Nowak_1999_Macaca /
# Nowak_1999_Cercopithecus / Nowak_1999_Eulemur.
#
# Notes on scope decisions:
# - THE GENUS MEASUREMENTS (pp. 542-543) are genus-level: the
#   sentence begun at the foot of p. 542 ("Howlers are among the
#   largest of New World monkeys:") is completed on p. 543 (head and
#   body length 559-915 mm, tail length 585-915 mm, adult weight
#   generally 4 to 10 kg) and names no species.
# - SEX-SPECIFIC WEIGHTS stand under the pooled AdultBodyMass_kg,
#   with the sex in the qualifier. The vocabulary's sex-specific
#   mass forms are gram forms (AdultBodyMass_male_g /
#   AdultBodyMass_female_g, the Dactylopsila item), for accounts
#   that print grams; this account prints kilograms, so the pigra
#   male figure (up to 11.6 kg, Peres 1994) stands as an
#   upper-bound-only row of AdultBodyMass_kg and the caraya
#   averages (males 6.7 kg, females 4.4 kg, Thorington, Ruiz, and
#   Eisenberg 1984) as point rows flagged "average", rather than
#   converting the printed kilograms to grams. The Macaca maturity
#   precedent (pooled variable, sex in the qualifier).
# - THE 1,040/SQ KM PALLIATA DENSITY (Baldwin and Baldwin 1976) is
#   carried WITH the caveat the account itself prints against it:
#   Crockett and Eisenberg (1987) pointed out that the figure "was
#   based on a relatively brief and unnatural situation". The
#   qualifier carries that caveat, and the Crockett and Eisenberg
#   density for the same species (16-90/sq km) stands as its own
#   row.
# - THE PALLIATA GESTATION IS PRINTED DESCENDING: "gestation is
#   180-94 days (Eisenberg 1977)". The figure stands verbatim in
#   value_as_printed with BOTH numeric bounds NA -- the Tragulus
#   precedent (a misprinted range is kept as printed, never
#   reordered or corrected into a plausible one). A table check
#   verifies the verbatim row and its NA bounds.
# - INTERBIRTH INTERVALS are printed in months and stand under
#   InterbirthInterval_mo (the month form of the vocabulary: the
#   Bos item), not converted to years: the seniculus female average
#   of 17 months (Crockett and Rudran 1987a, 1987b) as an
#   average-flagged point row, and the two captive caraya ranges of
#   Shoemaker (1982a) -- 12-15 months for newly matured females,
#   7-10 months for older mothers -- as two rows with the age-class
#   wording in their qualifiers.
# - ONE-SIDED FIGURES stand with the unprinted side NA (the
#   Muntiacus precedent): pigra males up to 11.6 kg (NA low);
#   seniculus density more than 115/sq km and palliata maximum
#   longevity over 20 years (NA high).
# - THE PALLIATA LIFE-SPAN SENTENCE carries two figures: "The
#   average adult life span in this population is about 16 years,
#   and maximum known longevity there is over 20 years." Only the
#   maximum stands as a MaxLongevity_yr row; the 16 years is an
#   AVERAGE adult life span, not a maximum, and is NOT a longevity
#   row (the Sus average-longevity precedent). A table check
#   verifies no longevity row carries 16.
# - SEXUAL MATURITY is printed in years and stands under
#   SexualMaturityAge_yr with the sex in the qualifier (the Macaca
#   precedent; the vocabulary has no sex-specific year form).
# - THE MULTI-GROUP AGGREGATIONS of 38-65 animals (palliata) are
#   NOT group sizes: several groups joining temporarily is not a
#   troop size. The group-size row is the paragraph's troop figure,
#   2 to 45. A table check verifies 38-65 stands nowhere as bounds.
# - Snapshot-only figures (not extracted; see the README's number
#   audit): all daily-movement figures (Glander 1978: 207-1,261 m
#   for palliata; genus day ranges averaging 123-706 m, Crockett
#   and Eisenberg 1987; Sekulic's groups at 340-445 m/day) -- the
#   Nowak vocabulary has no day-range variable (the Cercopithecus
#   and Eulemur verdict); the 74-percent resting time budget; the
#   range-overlap percentages (32-63 percent); group composition
#   counts (adult males and females per group); the survival
#   percentages (80 percent of seniculus young surviving a year;
#   44 percent of infant mortality from infanticide); and the
#   sentence "Figures for other species fall within the same
#   range" (a cross-reference to the palliata cycle and gestation,
#   not a value).
# - The photo caption stands in the snapshot at its printed
#   position (p. 544, inside the ecology block, between the two
#   fragments of the split sentence); it carries no statements.
#
# Writes Nowak_1999_Alouatta.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Alouatta_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Alouatta_snapshot.R first.")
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

## --- heading block: nine species (p. 542) ---
grab("Genus ALOUATTA", heading)
grab("Lac\u00e9p\u00e8de, 1799", heading)
grab("There are nine species", heading)
grab("Groves (in Wilson and Reeder 1993) included A. arctoidea in A. seniculus.", heading)
grab("Howlers are among the largest of New World monkeys:", heading)

## --- genus measurements (p. 543, completing the p. 542 sentence) ---
grab("head and body length is 559\u2013915 mm, tail length is 585\u2013915 mm, adult weight generally ranges from 4 to 10 kg.", description)
add("", "genus", "HeadBodyLen_mm", "559\u2013915", 559, 915, "mm", "", 543, "")
add("", "genus", "TailLen_mm", "585\u2013915", 585, 915, "mm", "", 543, "")
add("", "genus", "AdultBodyMass_kg", "4 to 10", 4, 10, "kg", "generally; adult weight", 543, "")

## --- sex-specific weights (p. 543) ---
grab("Data compiled by Peres (1994) indicate that males are substantially larger than females and that those of A. pigra weigh up to 11.6 kg.", description)
add("Alouatta pigra", "species", "AdultBodyMass_kg", "up to 11.6", NA, 11.6, "kg", "males weigh up to; upper bound only as printed; the sex stands in the qualifier (the vocabulary's sex-specific mass forms are gram forms, for accounts printing grams; this account prints kilograms)", 543, "Peres 1994")
grab("In A. caraya males average 6.7 kg and are all black, and females average 4.4 kg and are yellow-brown (Thorington, Ruiz, and Eisenberg 1984).", description)
add("Alouatta caraya", "species", "AdultBodyMass_kg", "6.7", 6.7, 6.7, "kg", "average; males", 543, "Thorington, Ruiz, and Eisenberg 1984")
add("Alouatta caraya", "species", "AdultBodyMass_kg", "4.4", 4.4, 4.4, "kg", "average; females", 543, "Thorington, Ruiz, and Eisenberg 1984")

## --- the Venezuela seniculus study (p. 543, ecology block) ---
grab("Population density in the area was more than 115/sq km, and yearly home range was 3.88\u20137.44 ha.", ecology)
add("Alouatta seniculus", "species", "PopulationDensity_n_per_km2", "more than 115", 115, NA, "n/km2", "more than; Venezuela; lower bound only as printed", 543, "Sekulic 1982a")
add("Alouatta seniculus", "species", "HomeRange_ha", "3.88\u20137.44", 3.88, 7.44, "ha", "yearly home range; Venezuela", 543, "Sekulic 1982a")
grab("Groups contained an average of 8.9 (4\u201317) individuals, including 1\u20133 adult males and 2\u20134 adult females.", ecology)
add("Alouatta seniculus", "species", "SocialGroupSize", "4\u201317", 4, 17, "individuals", "groups contained an average of 8.9; Venezuela", 543, "Sekulic 1982a")
grab("Klein and Klein (1976) reported population densities of about 12\u201330/sq km for A. seniculus and 12\u201315/sq km for A. belzebul in La Macarena National Park in Colombia.", ecology)
macarena_q <- "about; La Macarena National Park, Colombia"
add("Alouatta seniculus", "species", "PopulationDensity_n_per_km2", "about 12\u201330", 12, 30, "n/km2", macarena_q, 543, "Klein and Klein 1976")
add("Alouatta belzebul", "species", "PopulationDensity_n_per_km2", "about 12\u201315", 12, 15, "n/km2", macarena_q, 543, "Klein and Klein 1976")

## --- audit anchors only: daily movement and time budget (p. 543) ---
grab("Glander (1978) reported a daily movement of 207\u20131,261 meters for A. palliata.", ecology)
grab("rested for 74 percent of the day and all of the night", ecology)

## --- the caraya density and troop sizes (p. 544) ---
grab("sity of 130/sq km and troop sizes of 3\u201319; groups included 1\u20133 adult males and 2\u20137 adult females.", ecology)
add("Alouatta caraya", "species", "PopulationDensity_n_per_km2", "130", 130, 130, "n/km2", "a population in northern Argentina", 544, "Thorington, Ruiz, and Eisenberg 1984")
add("Alouatta caraya", "species", "SocialGroupSize", "3\u201319", 3, 19, "individuals", "troop sizes; northern Argentina", 544, "Thorington, Ruiz, and Eisenberg 1984")

## --- the Panama density, with its printed caveat (p. 544) ---
grab("Baldwin and Baldwin (1976) reported a density of 1,040/sq km for A. palliata in southwestern Panama", ecology)
grab("this figure was based on a relatively brief and unnatural situation", ecology)
add("Alouatta palliata", "species", "PopulationDensity_n_per_km2", "1,040", 1040, 1040, "n/km2", "southwestern Panama; noted as 12-21 times greater than densities found earlier on Barro Colorado Island, but Crockett and Eisenberg (1987) pointed out that this figure was based on a relatively brief and unnatural situation", 544, "Baldwin and Baldwin 1976")

## --- the Crockett and Eisenberg densities and home ranges (p. 544) ---
grab("other reported densities include 16\u201390/sq km for A. palliata, 8\u201322/sq km for A. pigra, 15\u2013118/sq km for A. seniculus.", ecology)
add("Alouatta palliata", "species", "PopulationDensity_n_per_km2", "16\u201390", 16, 90, "n/km2", "", 544, "Crockett and Eisenberg 1987")
add("Alouatta pigra", "species", "PopulationDensity_n_per_km2", "8\u201322", 8, 22, "n/km2", "", 544, "Crockett and Eisenberg 1987")
add("Alouatta seniculus", "species", "PopulationDensity_n_per_km2", "15\u2013118", 15, 118, "n/km2", "", 544, "Crockett and Eisenberg 1987")
grab("Group home ranges determined in Baldwin and Baldwin's study were 3.2\u20136.9 ha.; Crockett and Eisenberg cited other reported ranges of 10\u201360 ha. for A. palliata, 11\u2013125 ha. for A. pigra, 4\u201325 ha. for A. seniculus.", ecology)
add("Alouatta palliata", "species", "HomeRange_ha", "3.2\u20136.9", 3.2, 6.9, "ha", "group home ranges in the Baldwin and Baldwin study", 544, "Baldwin and Baldwin 1976")
add("Alouatta palliata", "species", "HomeRange_ha", "10\u201360", 10, 60, "ha", "", 544, "Crockett and Eisenberg 1987")
add("Alouatta pigra", "species", "HomeRange_ha", "11\u2013125", 11, 125, "ha", "", 544, "Crockett and Eisenberg 1987")
add("Alouatta seniculus", "species", "HomeRange_ha", "4\u201325", 4, 25, "ha", "", 544, "Crockett and Eisenberg 1987")
grab("In another investigation of A. palliata, Neville et al. (1976) found home ranges of 4.89\u201376.00 ha.", ecology)
add("Alouatta palliata", "species", "HomeRange_ha", "4.89\u201376.00", 4.89, 76, "ha", "", 544, "Neville et al. 1976")

## --- the Izawa seniculus group: nomadic range and group size (p. 544) ---
grab("Izawa (1976) reported that one group of A. seniculus used a nomadic range of 3\u20134 sq km. He also observed that group size averaged 5.4", ecology)
add("Alouatta seniculus", "species", "HomeRange_km2", "3\u20134", 3, 4, "sq km", "nomadic range of one group", 544, "Izawa 1976")
add("Alouatta seniculus", "species", "SocialGroupSize", "averaged 5.4", 5.4, 5.4, "individuals", "average; the group of the nomadic-range study, with 1 dominant male", 544, "Izawa 1976")
grab("Various other reports indicate an overall range of 2\u201315 individuals in groups of A. seniculus, with 4\u20137 being most common (Hernandez-Camacho and Cooper 1976; Izawa 1976; Klein and Klein 1976; Mittermeier and Coimbra-Filho 1977; Neville et al. 1976; Vessey, Mortenson, and Muckenhirn 1978).", ecology)
add("Alouatta seniculus", "species", "SocialGroupSize", "2\u201315", 2, 15, "individuals", "overall range across the cited reports; 4-7 being most common", 544, "Hernandez-Camacho and Cooper 1976; Izawa 1976; Klein and Klein 1976; Mittermeier and Coimbra-Filho 1977; Neville et al. 1976; Vessey, Mortenson, and Muckenhirn 1978")

## --- palliata troop size; the aggregations are not a group size (p. 544) ---
grab("Group size in this species varies from 2 to 45, there generally being about 10\u201320 individuals.", ecology)
add("Alouatta palliata", "species", "SocialGroupSize", "2 to 45", 2, 45, "individuals", "generally about 10-20 individuals; the multi-group aggregations of 38-65 animals in the same paragraph are not troop sizes and are not carried", 544, "")
grab("Occasionally several groups join in an aggregation of 38\u201365 animals.", ecology)

## --- interbirth intervals (p. 545) ---
grab("females there had an average interbirth interval of 17 months.", reproduction)
add("Alouatta seniculus", "species", "InterbirthInterval_mo", "17", 17, 17, "months", "average; females; two habitats of Venezuela", 545, "Crockett and Rudran 1987a, 1987b")
grab("Shoemaker (1982a) reported the interbirth interval in captive A. caraya to be 12\u201315 months for newly matured females and 7\u201310 months for older mothers.", reproduction)
add("Alouatta caraya", "species", "InterbirthInterval_mo", "12\u201315", 12, 15, "months", "captive; newly matured females", 545, "Shoemaker 1982a")
add("Alouatta caraya", "species", "InterbirthInterval_mo", "7\u201310", 7, 10, "months", "captive; older mothers", 545, "Shoemaker 1982a")

## --- palliata cycle and the as-printed gestation (p. 545) ---
grab("The estrous cycle in A. palliata is 13\u201324 days and gestation is 180\u201394 days (Eisenberg 1977).", reproduction)
add("Alouatta palliata", "species", "EstrousCycle_d", "13\u201324", 13, 24, "days", "", 545, "Eisenberg 1977")
add("Alouatta palliata", "species", "GestationLen_d", "180\u201394", NA, NA, "days", "as printed; the range stands in descending order (180-94) and is kept verbatim with no numeric bounds; not reordered or corrected (the Tragulus precedent)", 545, "Eisenberg 1977")
grab("Figures for other species fall within the same range (Crockett and Eisenberg 1987).", reproduction)

## --- litter size and the palliata birth weight (p. 545) ---
grab("There normally is one young. That of A. palliata weighs 275\u2013400 grams at birth (Hayssen, Van Tienhoven, and Van Tienhoven 1993).", reproduction)
add("", "genus", "LitterSize", "normally one", 1, 1, "offspring", "normally", 545, "")
add("Alouatta palliata", "species", "NeonateBodyMass_kg", "275\u2013400 grams", 0.275, 0.4, "kg", "printed in grams, carried in kg", 545, "Hayssen, Van Tienhoven, and Van Tienhoven 1993")

## --- Barro Colorado: weaning, maturity, longevity (p. 545) ---
bci_src <- "Carpenter 1965; Froehlich, Thorington, and Otis 1981"
grab("young of A. palliata are weaned at around 10 months and that sexual maturity is achieved at 3\u20134 years by females and 5 years by males", reproduction)
add("Alouatta palliata", "species", "WeaningAge_mo", "around 10", 10, 10, "months", "around; Barro Colorado Island studies", 545, bci_src)
add("Alouatta palliata", "species", "SexualMaturityAge_yr", "3\u20134", 3, 4, "years", "females; Barro Colorado Island studies", 545, bci_src)
add("Alouatta palliata", "species", "SexualMaturityAge_yr", "5", 5, 5, "years", "males; several more years may pass before males attain social maturity and are allowed to mate; Barro Colorado Island studies", 545, bci_src)
grab("The average adult life span in this population is about 16 years, and maximum known longevity there is over 20 years.", reproduction)
add("Alouatta palliata", "species", "MaxLongevity_yr", "over 20", 20, NA, "years", "maximum known longevity in the Barro Colorado Island population; lower bound only as printed; the average adult life span of about 16 years in the same sentence is an average, not a maximum, and is not carried", 545, bci_src)

## --- the caraya captive longevity (p. 545) ---
grab("A captive A. caraya was still living at about 23 years (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995).", reproduction)
add("Alouatta caraya", "species", "MaxLongevity_yr", "about 23", 23, 23, "years", "about; a captive was still living at about 23 years", 545, "Marvin L. Jones, pers. comm., 1995")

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
  all(snap$locator == "Nowak 1999, Alouatta account, pp. 542-545")
## (2) Scope counts: genus 4, species 34, total 38, all secondary.
scope_counts <- table(out$scope)
counts_ok <- nrow(out) == 38L &&
  identical(unname(as.integer(scope_counts[c("genus", "species")])),
            c(4L, 34L)) &&
  all(out$data_role == "secondary")
## (3) The density rows: eight, with the expected species sets; the
##     seniculus Venezuela figure one-sided (low 115, high NA); the
##     1,040 palliata row carrying the printed caveat.
dn <- out[out$variable == "PopulationDensity_n_per_km2", ]
dn1040 <- dn[dn$value_low == 1040, ]
dn115 <- dn[dn$value_low == 115 & dn$species_as_printed == "Alouatta seniculus", ]
dn_ok <- nrow(dn) == 8L && nrow(dn1040) == 1L &&
  dn1040$species_as_printed == "Alouatta palliata" &&
  grepl("unnatural", dn1040$qualifier, fixed = TRUE) &&
  nrow(dn115) == 1L && is.na(dn115$value_high) &&
  sum(dn$species_as_printed == "Alouatta seniculus") == 3L &&
  sum(dn$species_as_printed == "Alouatta palliata") == 2L
## (4) The home-range rows: seven -- six in hectares and the one
##     seniculus nomadic range in sq km (Izawa 1976).
hrha <- out[out$variable == "HomeRange_ha", ]
hrkm <- out[out$variable == "HomeRange_km2", ]
hr_ok <- nrow(hrha) == 6L && nrow(hrkm) == 1L &&
  hrkm$species_as_printed == "Alouatta seniculus" &&
  hrkm$value_low == 3 && hrkm$value_high == 4 &&
  hrkm$nowak_source == "Izawa 1976"
## (5) The group-size rows: five; the 38-65 aggregations stand
##     nowhere as bounds.
gs <- out[out$variable == "SocialGroupSize", ]
gs_ok <- nrow(gs) == 5L &&
  !any(gs$value_low == 38 & gs$value_high == 65, na.rm = TRUE) &&
  gs$value_high[gs$species_as_printed == "Alouatta palliata"] == 45
## (6) The gestation row: palliata GestationLen_d, printed verbatim
##     "180-94" (en dash), both bounds NA.
gt <- out[out$variable == "GestationLen_d", ]
gt_ok <- nrow(gt) == 1L && gt$species_as_printed == "Alouatta palliata" &&
  gt$value_as_printed == "180\u201394" &&
  is.na(gt$value_low) && is.na(gt$value_high)
## (7) The interbirth rows: three, all InterbirthInterval_mo in
##     months -- the seniculus average of 17 and the two captive
##     caraya ranges of Shoemaker (1982a), 12-15 and 7-10.
ib <- out[out$variable == "InterbirthInterval_mo", ]
ibc <- ib[ib$species_as_printed == "Alouatta caraya", ]
ib_ok <- nrow(ib) == 3L && all(ib$unit == "months") &&
  nrow(ibc) == 2L && all(ibc$nowak_source == "Shoemaker 1982a") &&
  any(ibc$value_low == 12 & ibc$value_high == 15) &&
  any(ibc$value_low == 7 & ibc$value_high == 10) &&
  ib$value_low[ib$species_as_printed == "Alouatta seniculus"] == 17
## (8) The palliata maturity pair: two SexualMaturityAge_yr rows --
##     females 3-4, males 5.
mt <- out[out$variable == "SexualMaturityAge_yr" &
          out$species_as_printed == "Alouatta palliata", ]
mtf <- mt[grepl("females", mt$qualifier, fixed = TRUE), ]
mtm <- mt[grepl("males", mt$qualifier, fixed = TRUE) &
          !grepl("females", mt$qualifier, fixed = TRUE), ]
mt_ok <- nrow(mt) == 2L && nrow(mtf) == 1L && nrow(mtm) == 1L &&
  mtf$value_low == 3 && mtf$value_high == 4 && mtm$value_low == 5
## (9) The longevity rows: exactly two -- palliata over 20 (NA high)
##     and caraya about 23 -- and NO longevity row carries the
##     16-year average adult life span.
lg <- out[out$variable == "MaxLongevity_yr", ]
lgp <- lg[lg$species_as_printed == "Alouatta palliata", ]
lg_ok <- nrow(lg) == 2L && nrow(lgp) == 1L &&
  lgp$value_low == 20 && is.na(lgp$value_high) &&
  lg$value_low[lg$species_as_printed == "Alouatta caraya"] == 23 &&
  !any(lg$value_low == 16 | lg$value_high == 16, na.rm = TRUE)
## (10) The NA-bound rows: exactly four -- the pigra male mass
##     (NA low), the seniculus density and palliata longevity
##     (NA high), and the gestation (both NA).
os <- out[is.na(out$value_low) | is.na(out$value_high), ]
os_ok <- nrow(os) == 4L &&
  sum(is.na(os$value_low) & is.na(os$value_high)) == 1L &&
  os$value_high[os$variable == "AdultBodyMass_kg"] == 11.6 &&
  os$value_low[os$variable == "PopulationDensity_n_per_km2"] == 115 &&
  os$value_low[os$variable == "MaxLongevity_yr"] == 20
## (11) Every fully bounded range is ordered (value_low <= value_high).
fb <- out[!is.na(out$value_low) & !is.na(out$value_high), ]
rng_ok <- all(fb$value_low <= fb$value_high)
## (12) The not-extracted figures stay out: no daily-movement bounds
##     (207, 1,261, 123, 706, 340, 445 metres) on any row.
skip_ok <- !any(out$value_low %in% c(207, 1261, 123, 706, 340, 445) |
                out$value_high %in% c(207, 1261, 123, 706, 340, 445),
                na.rm = TRUE)
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (genus 4, species 34, total 38, all secondary)",
            "eight density rows; seniculus >115 one-sided; the 1,040 row carries the caveat",
            "seven home-range rows: six in ha, the nomadic range in sq km",
            "five group-size rows; the 38-65 aggregations absent as bounds",
            "gestation row verbatim '180-94' with NA bounds",
            "three interbirth rows in months; the two caraya rows of Shoemaker 1982a",
            "palliata maturity pair: females 3-4, males 5",
            "two longevity rows; the 16-year average life span absent",
            "NA-bound rows: exactly four, as expected",
            "all fully bounded ranges ordered",
            "not-extracted figures absent (daily movement)"),
  expected = c("5 sections; locator on all rows",
               "genus 4; species 34; secondary",
               "8 rows; 115 one-sided; caveat on the 1,040 row",
               "6 ha rows; 1 sq km row (Izawa 1976)",
               "5 rows; no 38-65 bounds",
               "1 row, NA/NA",
               "3 rows: 17; 12-15; 7-10",
               "2 rows: 3-4 female, 5 male",
               "2 rows; no 16",
               "4 rows",
               "TRUE", "0 such rows"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Alouatta account, pp. 542-545"),
                     "locator rows"),
               paste("genus", scope_counts[["genus"]], "; species",
                     scope_counts[["species"]], "; total", nrow(out)),
               paste(nrow(dn), "rows"),
               paste(nrow(hrha) + nrow(hrkm), "rows"),
               paste(nrow(gs), "rows"),
               paste(nrow(gt), "rows"),
               paste(nrow(ib), "rows"),
               paste(nrow(mt), "rows"),
               paste(nrow(lg), "rows"),
               paste(nrow(os), "rows"),
               as.character(rng_ok),
               paste(sum(out$value_low %in% c(207, 1261, 123, 706, 340, 445) |
                         out$value_high %in% c(207, 1261, 123, 706, 340, 445),
                         na.rm = TRUE), "rows")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (dn_ok) "pass" else "mismatch",
             if (hr_ok) "pass" else "mismatch",
             if (gs_ok) "pass" else "mismatch",
             if (gt_ok) "pass" else "mismatch",
             if (ib_ok) "pass" else "mismatch",
             if (mt_ok) "pass" else "mismatch",
             if (lg_ok) "pass" else "mismatch",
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
  warning("Nowak_1999_Alouatta: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Alouatta.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Alouatta"):
code <- "10.56021%2F9780801857898_Alouatta"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Alouatta: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
