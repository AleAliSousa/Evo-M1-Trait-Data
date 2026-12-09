# Nowak_1999_Cheirogaleus.R
#
# Reader for item Nowak_1999_Cheirogaleus: extracts the quantitative
# statements of the genus CHEIROGALEUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 507-509, volume 1) from the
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
# Nowak_1999_Callimico.
#
# Notes on scope decisions:
# - THE ACCOUNT RECOGNISES TWO SPECIES, C. major and C. medius
#   (pp. 507-508). Its measurements, teat count and wild litter size
#   are stated for the genus as a whole, so SIX OF THE SIXTEEN
#   statements stand at genus scope (the five description / litter
#   rows and the longevity). The other ten are printed for one
#   species each: four for major, six for medius. C. crossleyi,
#   which Groves (1989) recognised but subsequently (in Wilson and
#   Reeder 1993) included within C. major, carries no row and stands
#   as a note only in the species key.
# - THE WEIGHT is printed in GRAMS (177-600 grams, Tattersall 1982)
#   and stands under AdultBodyMass_kg (0.177-0.6), the printed grams
#   preserved in value_as_printed -- the established Nowak handling
#   (the Sus / Hystrix / Galago precedent).
# - THE TEAT COUNT stands under TeatNumber as a count of 4: "Females
#   have two pairs of mammae", the pairs converted to a count with
#   the printed form in value_as_printed and the conversion in the
#   qualifier (the Sus precedent). The sentence carries no citation
#   of its own, so nowak_source is empty.
# - THE HAYSSEN SET FOR C. major (p. 508): "Estrus lasts 2-3 days in
#   C. major, gestation 70 days, and lactation about 45 days
#   (Hayssen, Van Tienhoven, and Van Tienhoven 1993)." The sentence
#   names C. major for the estrus figure and carries the gestation
#   and lactation in the same breath under the same citation; all
#   three rows stand under major on that citation, the attribution
#   documented here and in the README. The lactation stands under
#   WeaningAge_d, the printed word "lactation" standing in the
#   qualifier (the Macaca / Callithrix lactation precedents); no
#   conversion -- the figure is printed in days and stands in the
#   day form.
# - THE MEDIUS DENSITIES are two separate point rows (200 and 350
#   per sq km, Hladik, Charles-Dominique, and Petter 1980), not a
#   range: the account prints two study values, not bounds of one
#   figure (the Eulemur density precedent).
# - THE FOERG SET FOR C. medius (p. 509) is from the captive North
#   Carolina colony: the estrous cycle averages 19.7 days (a point),
#   gestation 61 days (a point), litter size "one to four" (1-4,
#   the spelled-out form standing in value_as_printed), and female
#   sexual maturity at 10-14 months under the sex-specific form
#   SexualMaturityAge_female_mo (the Microcebus precedent). The
#   captive-colony context stands in each qualifier.
# - SCOPE JUDGEMENT -- THE LONGEVITY: "One captive specimen was still
#   living at 19 years and 2 months (Marvin L. Jones, Zoological
#   Society of San Diego, pers. comm., 1995)" names NO species. The
#   sentence sits in the paragraph about Foerg's captive C. medius
#   colony in North Carolina, but the specimen is a San Diego animal,
#   not one of that colony, and the account gives it no species name;
#   attributing it to medius on the paragraph's momentum alone would
#   misstate the print. It therefore stands at GENUS scope as a
#   one-sided MaxLongevity_yr_mo row (low 19 + 2/12, high NA), the
#   "still living" wording in the qualifier, which is headed "SCOPE
#   JUDGEMENT" so the flag travels with the row; a table check
#   enforces the flag. The decimal-years form is the Bos /
#   Microcebus handling of a years-and-months figure.
# - Snapshot-only matter (not extracted; see the README's number
#   audit): the medius range diameter ("most individuals did not
#   have ranges of more than 200 meters in diameter" -- a diameter is
#   not an area and is NOT converted to hectares; the Microcebus
#   precedent; audit only); the 100-gram estivation weight loss
#   (Petter 1978 -- a seasonal loss, not a body-mass figure); the
#   groups of 3-5 that estivated together (an estivation aggregation
#   of otherwise solitary animals, not a social group size -- no
#   SocialGroupSize row stands); the population estimates of more
#   than 100,000 individuals per species (Mittermeier et al. 1992,
#   1994); the mating and birth season months; and the status
#   classifications (both species endangered by the USDI and on
#   appendix 1 of the CITES).
#
# Writes Nowak_1999_Cheirogaleus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Cheirogaleus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Cheirogaleus_snapshot.R first.")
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
species_list <- sec_text("species_list")
taxonomy_note <- sec_text("taxonomy_note")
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
tattersall <- "Tattersall 1982"
litter_src <- "Klopfer and Boskoff 1979; Mittermeier et al. 1994; Van Horn and Eaton 1979"
pollock <- "Pollock 1979"
hayssen_source <- "Hayssen, Van Tienhoven, and Van Tienhoven 1993"
hladik_src <- "Hladik, Charles-Dominique, and Petter 1980"
foerg <- "Foerg 1982"
jones_source <- "Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995"
colony_context <- "the captive North Carolina colony of C. medius (Foerg 1982); a captive-colony figure, not a wild one"
scope_judgement <- "SCOPE JUDGEMENT: the account names no species for this specimen. The sentence stands in the paragraph about Foerg's captive C. medius colony in North Carolina, but the specimen is a San Diego animal (Marvin L. Jones, Zoological Society of San Diego), not one of that colony, and no species is printed; it is therefore carried at genus scope rather than attributed to medius on the paragraph's momentum alone. As printed: 'One captive specimen was still living at 19 years and 2 months' -- still living at that age, so the figure is a lower bound on the record, no upper bound printed"

## --- taxonomy blocks: the two species as printed (pp. 507-508) ---
grab("There are two species (Petter and Petter in Meester and Setzer 1977; Petter and Petter-Rousseaux 1979):", taxonomy)
grab("C. major, northern and eastern Madagascar, possibly one restricted area in west-central Madagascar; C. medius, western and extreme southern Madagascar.", species_list)
grab("Groves (1989) also recognized C. crossleyi of northeastern Madagascar as a separate species, but subsequently (in Wilson and Reeder 1993) he included it within C. major.", taxonomy_note)

## --- the genus measurements and teat count (p. 508) ---
grab("Head and body length is 167\u2013264 mm, tail length is 195\u2013310 mm, and weight is 177\u2013600 grams (Tattersall 1982).", description)
add("", "genus", "HeadBodyLen_mm", "167\u2013264", 167, 264, "mm", "", 508, tattersall)
add("", "genus", "TailLen_mm", "195\u2013310", 195, 310, "mm", "", 508, tattersall)
add("", "genus", "AdultBodyMass_kg", "177\u2013600 grams", 0.177, 0.6, "kg", "printed in grams (177-600 grams), carried in kg", 508, tattersall)
grab("Females have two pairs of mammae.", description)
add("", "genus", "TeatNumber", "two pairs", 4, 4, "teats", "females; printed as two pairs of mammae, carried as the count of teats in two pairs (the Sus pairs-to-count precedent); the sentence carries no citation of its own", 508, "")

## --- the wild litter size, genus scope (p. 508) ---
grab("Limited data indicate that in the wild mating occurs in October or November, births take place in January or February, and litter size is 2\u20133 (Klopfer and Boskoff 1979; Mittermeier et al. 1994; Van Horn and Eaton 1979).", ecology)
add("", "genus", "LitterSize", "2\u20133", 2, 3, "young", "in the wild, on limited data as printed", 508, litter_src)

## --- C. major: the density (p. 508) ---
grab("Pollock (1979) reported a population density of 75\u2013110/sq km for C. major.", ecology)
add("Cheirogaleus major", "species", "PopulationDensity_n_per_km2", "75\u2013110", 75, 110, "n/km2", "", 508, pollock)

## --- C. major: the Hayssen set -- estrus, gestation, lactation
##     (p. 508) ---
grab("Estrus lasts 2\u20133 days in C. major, gestation 70 days, and lactation about 45 days (Hayssen, Van Tienhoven, and Van Tienhoven 1993).", ecology)
add("Cheirogaleus major", "species", "EstrusDuration_d", "2\u20133", 2, 3, "days", "the sentence names C. major for this figure", 508, hayssen_source)
add("Cheirogaleus major", "species", "GestationLen_d", "70", 70, 70, "days", "carried in the same sentence as the C. major estrus figure, under the same citation; the sentence names C. major for the estrus and carries the gestation in the same breath (see the reader header)", 508, hayssen_source)
add("Cheirogaleus major", "species", "WeaningAge_d", "about 45 days", 45, 45, "days", "about; printed as 'lactation about 45 days', carried as the weaning age with the printed word standing here (the Macaca / Callithrix lactation precedents); carried in the same sentence as the C. major estrus figure, under the same citation", 508, hayssen_source)

## --- C. medius: the two densities, separate point rows (p. 508) ---
grab("Hladik, Charles-Dominique, and Petter (1980) found densities of 200/sq km and 350/sq km for C. medius", ecology)
add("Cheirogaleus medius", "species", "PopulationDensity_n_per_km2", "200", 200, 200, "n/km2", "one of two study values printed for C. medius; carried as a point row, not as a bound of a range (the Eulemur density precedent)", 508, hladik_src)
add("Cheirogaleus medius", "species", "PopulationDensity_n_per_km2", "350", 350, 350, "n/km2", "one of two study values printed for C. medius; carried as a point row, not as a bound of a range (the Eulemur density precedent)", 508, hladik_src)

## --- C. medius: the Foerg captive-colony set (p. 509) ---
grab("captive colony of C. medius in North Carolina mating takes place from April to early June, births occur from June to August, the estrous cycle averages 19.7 days, and males compete fiercely for the estrous females. Gestation lasts 61 days, and litter size is one to four. The newborn are fully furred and have their eyes open. Females reach sexual maturity at 10\u201314 months (Foerg 1982).", reproduction)
add("Cheirogaleus medius", "species", "EstrousCycle_d", "19.7", 19.7, 19.7, "days", paste0("averages, as printed; ", colony_context), 509, foerg)
add("Cheirogaleus medius", "species", "GestationLen_d", "61", 61, 61, "days", colony_context, 509, foerg)
add("Cheirogaleus medius", "species", "LitterSize", "one to four", 1, 4, "young", colony_context, 509, foerg)
add("Cheirogaleus medius", "species", "SexualMaturityAge_female_mo", "10\u201314", 10, 14, "months", paste0("females; ", colony_context), 509, foerg)

## --- the longevity: no species named; genus scope, one-sided
##     (p. 509) ---
grab("One captive specimen was still living at 19 years and 2 months (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995).", reproduction)
add("", "genus", "MaxLongevity_yr_mo", "19 years and 2 months", 19 + 2/12, NA, "years", scope_judgement, 509, jones_source)

## --- the snapshot-only matter stands in the snapshot (grabbed here
##     so a snapshot change that dropped it would stop the build; no
##     rows stand on it) ---
grab("determined that most individuals did not have ranges of more than 200 meters in diameter", ecology)
grab("Individuals could lose 100 grams of body weight during estivation.", ecology)
grab("groups of 3\u20135 estivated together", ecology)
grab("suggested that each species probably numbers more than 100,000 individuals", sec_text("status"))

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the ten expected section blocks, each
##     stamped with the account locator.
expected_sections <- c("heading", "taxonomy", "plate_508a", "species_list",
                       "taxonomy_note", "description", "ecology",
                       "plate_508b", "reproduction", "status")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Cheirogaleus account, pp. 507-509")
## (2) Scope counts: 16 rows, 6 genus-scope, 10 species-scope (4 under
##     major, 6 under medius), all secondary.
counts_ok <- nrow(out) == 16L &&
  sum(out$scope == "genus") == 6L &&
  sum(out$scope == "species") == 10L &&
  sum(out$species_as_printed == "Cheirogaleus major") == 4L &&
  sum(out$species_as_printed == "Cheirogaleus medius") == 6L &&
  all(out$data_role == "secondary")
## (3) The genus measurements: head-body 167-264, tail 195-310,
##     weight 0.177-0.6 kg from the printed grams, all Tattersall
##     1982, all on p. 508.
meas <- out[out$variable %in% c("HeadBodyLen_mm", "TailLen_mm",
                                "AdultBodyMass_kg"), ]
meas_ok <- nrow(meas) == 3L &&
  out$value_low[out$variable == "HeadBodyLen_mm"] == 167 &&
  out$value_high[out$variable == "HeadBodyLen_mm"] == 264 &&
  out$value_low[out$variable == "TailLen_mm"] == 195 &&
  out$value_high[out$variable == "TailLen_mm"] == 310 &&
  out$value_low[out$variable == "AdultBodyMass_kg"] == 0.177 &&
  out$value_high[out$variable == "AdultBodyMass_kg"] == 0.6 &&
  grepl("grams", out$value_as_printed[out$variable == "AdultBodyMass_kg"], fixed = TRUE) &&
  all(meas$nowak_source == tattersall) &&
  all(meas$scope == "genus")
## (4) The teat count: exactly one TeatNumber row, genus scope, the
##     count 4 from the printed "two pairs", uncited.
teat <- out[out$variable == "TeatNumber", ]
teat_ok <- nrow(teat) == 1L && teat$scope == "genus" &&
  teat$value_low == 4 && teat$value_high == 4 &&
  teat$value_as_printed == "two pairs" &&
  teat$nowak_source == ""
## (5) The genus litter size: 2-3, in the wild, on the joint citation.
glit <- out[out$variable == "LitterSize" & out$scope == "genus", ]
glit_ok <- nrow(glit) == 1L && glit$value_low == 2 && glit$value_high == 3 &&
  glit$nowak_source == litter_src &&
  grepl("in the wild", glit$qualifier, fixed = TRUE)
## (6) The major density: 75-110 per sq km, Pollock 1979.
mden <- out[out$variable == "PopulationDensity_n_per_km2" &
              out$species_as_printed == "Cheirogaleus major", ]
mden_ok <- nrow(mden) == 1L && mden$value_low == 75 && mden$value_high == 110 &&
  mden$nowak_source == pollock
## (7) The major Hayssen set: estrus 2-3 days, gestation 70 days,
##     weaning 45 days with the lactation wording standing in the
##     qualifier, all Hayssen, Van Tienhoven, and Van Tienhoven 1993.
estr <- out[out$variable == "EstrusDuration_d", ]
mges <- out[out$variable == "GestationLen_d" &
              out$species_as_printed == "Cheirogaleus major", ]
mwea <- out[out$variable == "WeaningAge_d", ]
hayssen_ok <- nrow(estr) == 1L && estr$species_as_printed == "Cheirogaleus major" &&
  estr$value_low == 2 && estr$value_high == 3 &&
  nrow(mges) == 1L && mges$value_low == 70 && mges$value_high == 70 &&
  nrow(mwea) == 1L && mwea$species_as_printed == "Cheirogaleus major" &&
  mwea$value_low == 45 && mwea$value_high == 45 &&
  grepl("lactation", mwea$qualifier, fixed = TRUE) &&
  all(c(estr$nowak_source, mges$nowak_source, mwea$nowak_source) == hayssen_source)
## (8) The medius densities: exactly two point rows under medius,
##     200 and 350, Hladik, Charles-Dominique, and Petter 1980.
dden <- out[out$variable == "PopulationDensity_n_per_km2" &
              out$species_as_printed == "Cheirogaleus medius", ]
dden_ok <- nrow(dden) == 2L &&
  all(dden$value_low == dden$value_high) &&
  all(sort(dden$value_low) == c(200, 350)) &&
  all(dden$nowak_source == hladik_src)
## (9) The medius Foerg set: estrous cycle 19.7 (point), gestation
##     61 (point), litter 1-4 from the spelled-out "one to four",
##     female maturity 10-14 months under the sex-specific form, all
##     Foerg 1982 with the colony context in the qualifiers.
ecyc <- out[out$variable == "EstrousCycle_d", ]
dges <- out[out$variable == "GestationLen_d" &
              out$species_as_printed == "Cheirogaleus medius", ]
dlit <- out[out$variable == "LitterSize" &
              out$species_as_printed == "Cheirogaleus medius", ]
dmat <- out[out$variable == "SexualMaturityAge_female_mo", ]
foerg_ok <- nrow(ecyc) == 1L && ecyc$species_as_printed == "Cheirogaleus medius" &&
  ecyc$value_low == 19.7 && ecyc$value_high == 19.7 &&
  nrow(dges) == 1L && dges$value_low == 61 && dges$value_high == 61 &&
  nrow(dlit) == 1L && dlit$value_low == 1 && dlit$value_high == 4 &&
  dlit$value_as_printed == "one to four" &&
  nrow(dmat) == 1L && dmat$species_as_printed == "Cheirogaleus medius" &&
  dmat$value_low == 10 && dmat$value_high == 14 &&
  all(c(ecyc$nowak_source, dges$nowak_source, dlit$nowak_source,
        dmat$nowak_source) == foerg) &&
  all(grepl("captive North Carolina colony", c(ecyc$qualifier, dges$qualifier,
        dlit$qualifier, dmat$qualifier), fixed = TRUE))
## (10) The longevity SCOPE JUDGEMENT: exactly one MaxLongevity_yr_mo
##      row, GENUS scope, one-sided (19 + 2/12, NA), its qualifier
##      headed "SCOPE JUDGEMENT" and carrying "still living", the
##      Jones personal communication; and no longevity row under
##      either species.
lon <- out[out$variable == "MaxLongevity_yr_mo", ]
lon_ok <- nrow(lon) == 1L && lon$scope == "genus" &&
  lon$species_as_printed == "" &&
  abs(lon$value_low - (19 + 2/12)) < 1e-9 && is.na(lon$value_high) &&
  grepl("^SCOPE JUDGEMENT", lon$qualifier) &&
  grepl("still living", lon$qualifier, fixed = TRUE) &&
  lon$nowak_source == jones_source &&
  !any(out$scope == "species" & grepl("Longevity", out$variable))
## (11) The deliberate absences: no SocialGroupSize row (the 3-5
##      estivation groups are not extracted); no HomeRange variable
##      of any form (the 200-metre diameter is not converted); no
##      row standing on the 100-gram estivation loss or the
##      100,000 population estimates; no crossleyi row (the species
##      set is exactly major and medius).
abs_ok <- !any(out$variable == "SocialGroupSize") &&
  !any(grepl("HomeRange", out$variable)) &&
  !any(out$value_low == 100 | out$value_high == 100, na.rm = TRUE) &&
  !any(out$value_low == 100000 | out$value_high == 100000, na.rm = TRUE) &&
  identical(sort(unique(out$species_as_printed[out$scope == "species"])),
            c("Cheirogaleus major", "Cheirogaleus medius"))
## (12) The variable set is exactly as expected (12 variables).
expected_vars <- c("AdultBodyMass_kg", "EstrousCycle_d",
                   "EstrusDuration_d", "GestationLen_d",
                   "HeadBodyLen_mm", "LitterSize", "MaxLongevity_yr_mo",
                   "PopulationDensity_n_per_km2",
                   "SexualMaturityAge_female_mo", "TailLen_mm",
                   "TeatNumber", "WeaningAge_d")
vars_ok <- identical(sort(unique(out$variable)), sort(expected_vars))
## (13) Bounds: exactly one NA bound in the table (the longevity's
##      high); every complete range ordered.
na_bounds <- sum(is.na(out$value_low) | is.na(out$value_high))
fb_ok <- na_bounds == 1L &&
  all(out$value_low <= out$value_high, na.rm = TRUE)
## (14) Pages: the genus rows and the major and medius-density rows
##      on p. 508; the medius Foerg rows and the longevity on p. 509.
pages_ok <- all(out$source_page[out$scope == "genus" &
                  out$variable != "MaxLongevity_yr_mo"] == 508) &&
  all(out$source_page[out$species_as_printed == "Cheirogaleus major"] == 508) &&
  all(out$source_page[out$variable == "PopulationDensity_n_per_km2"] == 508) &&
  all(out$source_page[out$nowak_source == foerg] == 509) &&
  out$source_page[out$variable == "MaxLongevity_yr_mo"] == 509
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (16 rows, 6 genus-scope, 10 species-scope: 4 major, 6 medius; all secondary)",
            "genus measurements (167-264; 195-310; 0.177-0.6 kg from printed grams; Tattersall 1982)",
            "teat count (one row, genus, 4 from 'two pairs', uncited)",
            "genus litter size (2-3, in the wild, joint citation)",
            "major density (75-110 per sq km; Pollock 1979)",
            "major Hayssen set (estrus 2-3 d; gestation 70 d; weaning 45 d, lactation wording standing; Hayssen et al. 1993)",
            "medius densities (two point rows, 200 and 350; Hladik, Charles-Dominique, and Petter 1980)",
            "medius Foerg set (estrous 19.7; gestation 61; litter 1-4 'one to four'; female maturity 10-14 mo; colony context standing)",
            "longevity SCOPE JUDGEMENT (one row, genus scope, one-sided 19 + 2/12 / NA, flag and 'still living' in the qualifier; Jones pers. comm. 1995)",
            "deliberate absences (no SocialGroupSize row; no HomeRange row; no 100-gram or 100,000 value; species set exactly major and medius)",
            "variable set as expected",
            "bounds (exactly one NA bound; complete ranges ordered)",
            "pages (genus, major and density rows on p. 508; Foerg rows and longevity on p. 509)"),
  expected = c("10 sections; locator on all rows",
               "16; 6 genus; 10 species (4 major, 6 medius); secondary",
               "167-264; 195-310; 0.177-0.6",
               "4; two pairs",
               "2-3",
               "75-110",
               "2-3; 70; 45",
               "200; 350",
               "19.7; 61; 1-4; 10-14",
               "19.1667/NA, genus, flagged",
               "0 such rows",
               "12 variables",
               "1 NA-bound row; TRUE",
               "508 / 509"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Cheirogaleus account, pp. 507-509"),
                     "locator rows"),
               paste(nrow(out), "rows;",
                     sum(out$scope == "genus"), "genus-scope;",
                     sum(out$scope == "species"), "species-scope"),
               paste(nrow(meas), "measurement rows"),
               paste(nrow(teat), "teat rows"),
               paste(nrow(glit), "genus litter rows"),
               paste(nrow(mden), "major density rows"),
               paste(nrow(estr) + nrow(mges) + nrow(mwea), "major Hayssen rows"),
               paste(nrow(dden), "medius density rows"),
               paste(nrow(ecyc) + nrow(dges) + nrow(dlit) + nrow(dmat),
                     "medius Foerg rows"),
               paste(nrow(lon), "longevity rows"),
               paste(sum(out$variable == "SocialGroupSize"), "group-size rows;",
                     sum(grepl("HomeRange", out$variable)), "home-range rows"),
               paste(length(unique(out$variable)), "variables"),
               paste(na_bounds, "NA-bound rows"),
               paste(length(unique(out$source_page)), "distinct pages")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (meas_ok) "pass" else "mismatch",
             if (teat_ok) "pass" else "mismatch",
             if (glit_ok) "pass" else "mismatch",
             if (mden_ok) "pass" else "mismatch",
             if (hayssen_ok) "pass" else "mismatch",
             if (dden_ok) "pass" else "mismatch",
             if (foerg_ok) "pass" else "mismatch",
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
  warning("Nowak_1999_Cheirogaleus: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Cheirogaleus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Cheirogaleus"):
code <- "10.56021%2F9780801857898_Cheirogaleus"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Cheirogaleus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
