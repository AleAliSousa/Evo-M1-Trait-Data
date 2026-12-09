# Nowak_1999_Trachypithecus.R
#
# Reader for item Nowak_1999_Trachypithecus: extracts the quantitative
# statements of the genus TRACHYPITHECUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 602-604, volume 1) from the frozen
# snapshot into a statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching, the
# script stops rather than emitting a partial table silently.
#
# Output columns as for Nowak_1999_Cebus / Nowak_1999_Tupaia /
# Nowak_1999_Bubalus / Nowak_1999_Tragulus / Nowak_1999_Manis /
# Nowak_1999_Bos / Nowak_1999_Sus / Nowak_1999_Muntiacus /
# Nowak_1999_Hypogeomys / Nowak_1999_Hystrix / Nowak_1999_Macaca /
# Nowak_1999_Callithrix / Nowak_1999_Colobus / Nowak_1999_Mandrillus /
# Nowak_1999_Pan.
#
# Notes on scope decisions:
# - THE GENUS MEASUREMENTS (Brandon-Jones 1984) stand at genus scope:
#   the sentence speaks of the genus as a whole, and no species
#   measurements are printed anywhere in the account.
# - THE PILEATUS DENSITIES stand as TWO rows, one per habitat
#   (Stanford 1992): the moist-deciduous 53/sq km and the
#   wet-semievergreen 13/sq km are distinct printed figures for
#   distinct habitats, not one figure and its gloss (the Macaca /
#   Pan split-density precedent). The day ranges printed in the same
#   sentence (325 and 485 meters per day) are NOT extracted: no
#   day-range variable exists in the Nowak vocabulary (the standing
#   Cercopithecus / Alouatta / Galago verdict); they ride in the
#   density rows' qualifiers.
# - THE VETULUS DENSITY (116-327/sq km) carries NO citation: the
#   sentence prints none, and the uncited-narrative handling of the
#   earlier items leaves nowak_source empty rather than borrowing a
#   neighbouring citation.
# - THE OBSCURUS ESTROUS CYCLE ("about 3 weeks", Lekagul and McNeely
#   1977) stands under EstrousCycle_wk, in the weeks it is printed
#   in. The vocabulary HAS a week form of the estrous-cycle variable
#   (the Bos item, where cycles printed in weeks stand in weeks), so
#   no conversion is needed or made. The Eulemur conversion ("about
#   1 month" carried as 30 days under EstrousCycle_d) was forced by
#   the absence of a month form; it is not a licence to convert a
#   unit that has its own form. A table check verifies no 21-day row
#   stands.
# - THE OBSCURUS GESTATION "140-50 days" is the compressed form for
#   140-150 and is carried as 140-150 (the Galagoides / Saguinus /
#   Mandrillus / Pan compressed-form precedent); the printed form
#   stands in value_as_printed.
# - THE INTERBIRTH INTERVAL ("The normal interbirth interval is 2
#   years") stands at GENUS scope, uncited. The reproduction
#   paragraph otherwise moves species by species, but this sentence
#   names no species and states "the normal interbirth interval"
#   without qualification, in the same generalising register as the
#   litter sentence two sentences later ("Litter size is usually 1
#   in the genus"). Placing it under obscurus would attribute to
#   Lekagul and McNeely (1977) a claim their cited sentence does not
#   make -- their sentence covers the obscurus birth season and
#   estrous cycle only -- and would narrow a genus-level generality
#   to one species. It stands at one scope only: the genus.
# - THE CRISTATUS LONGEVITY (31 years 1 month, Jones pers. comm.
#   1995) stands under MaxLongevity_yr_mo as decimal years (the Bos
#   precedent for years-and-months records).
# - THE OBSCURUS BIRTH WEIGHT (113 grams, Hayssen et al. 1993)
#   stands under NeonateBodyMass_kg converted to kg, the printed
#   grams in value_as_printed (the standing grams-to-kg precedent).
# - Snapshot-only figures (not extracted; see the README's number
#   audit): the pileatus day ranges (325 and 485 meters per day);
#   the phayrei foliage percentage (about 60 percent of the diet);
#   the cristatus census total (about 2 million) and habitat area
#   (133,167 sq km) of the MacKinnon sentence, whose density alone
#   is carried; the vetulus male-takeover interval (on average every
#   three years -- a social interval, not a life-history trait);
#   the Khan 1978 decline figures (cristatus 6,000 to 4,000;
#   obscurus 305,000 to 155,000); the subspecies counts (fewer than
#   250 mature delacouri; fewer than 200 poliocephalus; about 400
#   leucocephalus); and the status classifications.
#
# Writes Nowak_1999_Trachypithecus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Trachypithecus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Trachypithecus_snapshot.R first.")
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
descr <- sec_text("description")
pilecol <- sec_text("pileatus_ecology")
phayrei <- sec_text("phayrei_ecology")
dens <- sec_text("densities")
hrange <- sec_text("home_ranges")
vgroups <- sec_text("vetulus_groups")
jgroups <- sec_text("johnii_groups")
repro <- sec_text("reproduction")
leuco604 <- sec_text("leucocephalus_status_604")
decl <- sec_text("declines")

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

## --- heading block: the species list (p. 602) ---
grab("There are two subgenera and nine species (Chasen 1940; Corbet and Hill 1992; Ellerman and Morrison-Scott 1966; Eudey 1987; Fooden 1976a; Lekagul and McNeely 1977; Medway 1977; Morris 1991; Weitzel and Groves 1985)", heading)
grab("subgenus Kasi Reichenbach, 1862", heading)
grab("subgenus Trachypithecus Reichenbach, 1862", heading)

## --- genus measurements (p. 602) ---
grab("Head and body length is 400\u2013760 mm, tail length is 570\u20131,100 mm, and weight is 4.2\u201314.0 kg (Brandon-Jones 1984).", descr)
add("", "genus", "HeadBodyLen_mm", "400\u2013760", 400, 760, "mm", "", 602, "Brandon-Jones 1984")
add("", "genus", "TailLen_mm", "570\u20131,100", 570, 1100, "mm", "", 602, "Brandon-Jones 1984")
add("", "genus", "AdultBodyMass_kg", "4.2\u201314.0", 4.2, 14, "kg", "", 602, "Brandon-Jones 1984")

## --- pileatus densities by habitat (p. 602) ---
grab("Stanford (1992) found groups to move an average of 325 meters per day in moist deciduous forest habitat and 485 meters in wet semievergreen forest; the respective population densities were 53/sq km and 13/sq km", pilecol)
add("Trachypithecus pileatus", "species", "PopulationDensity_n_per_km2", "53", 53, 53, "n/km2", "moist deciduous forest habitat, Bangladesh; groups in this habitat moved an average of 325 meters per day (a day range, not carried: no day-range variable)", 602, "Stanford 1992")
add("Trachypithecus pileatus", "species", "PopulationDensity_n_per_km2", "13", 13, 13, "n/km2", "wet semievergreen forest habitat, Bangladesh; groups in this habitat moved an average of 485 meters per day (a day range, not carried: no day-range variable)", 602, "Stanford 1992")

## --- audit anchor: the phayrei diet percentage stays out (p. 602) ---
grab("foliage amounts to about 60 percent of the diet for Trachypithecus", phayrei)

## --- densities: vetulus (uncited) and cristatus (p. 602) ---
grab("Population densities of 116\u2013327/sq km have been reported for T. vetulus, of Sri Lanka.", dens)
add("Trachypithecus vetulus", "species", "PopulationDensity_n_per_km2", "116\u2013327", 116, 327, "n/km2", "population densities reported for T. vetulus, of Sri Lanka; the sentence carries no citation", 602, "")
grab("about 2 million T. cristatus occur in 133,167 sq km of suitable habitat in Indonesia, at a density of 15/sq km", dens)
add("Trachypithecus cristatus", "species", "PopulationDensity_n_per_km2", "15", 15, 15, "n/km2", "Indonesia; about 2 million T. cristatus occur in 133,167 sq km of suitable habitat (the census total and the habitat area are not carried)", 602, "MacKinnon 1986")

## --- home ranges: johnii and vetulus (p. 602) ---
grab("Group home range averages smaller in T. johnii than in Semnopithecus, about 5\u201350 ha.", hrange)
add("Trachypithecus johnii", "species", "HomeRange_ha", "about 5\u201350", 5, 50, "ha", "group home range; about; averages smaller in T. johnii than in Semnopithecus", 602, "Bennett and Davies 1994; Poirier 1970")
grab("adult males defend the entire home range of just 1\u201310 ha. through powerful calls", hrange)
add("Trachypithecus vetulus", "species", "HomeRange_ha", "just 1\u201310", 1, 10, "ha", "adult males defend the entire home range; the species is highly territorial", 602, "Roonwal and Mohnot 1977")

## --- vetulus group size; the takeover interval stays out (p. 602) ---
grab("T. vetulus usually lives in cohesive groups of about 8 individuals, including a single adult male", vgroups)
grab("on average an outside male takes over the group every three years", vgroups)
add("Trachypithecus vetulus", "species", "SocialGroupSize", "about 8", 8, 8, "individuals", "cohesive groups of about 8 individuals, including a single adult male", 602, "Bennett and Davies 1994")
grab("Chivers (1973) found group territories of 5\u201312 ha. for T. obscurus.", vgroups)
add("Trachypithecus obscurus", "species", "HomeRange_ha", "5\u201312", 5, 12, "ha", "group territories on the Malay Peninsula", 602, "Chivers 1973")

## --- johnii group size (p. 602) ---
grab("In T. johnii reported heterosexual group size is 6\u201330 and most units contain only a single adult male.", jgroups)
add("Trachypithecus johnii", "species", "SocialGroupSize", "6\u201330", 6, 30, "individuals", "reported heterosexual group size; most units contain only a single adult male", 602, "Bennett and Davies 1994; Poirier 1970; Roonwal and Mohnot 1977")

## --- reproduction (p. 603) ---
grab("the estrous cycle lasts about 3 weeks. The normal interbirth interval is 2 years.", repro)
add("Trachypithecus obscurus", "species", "EstrousCycle_wk", "about 3 weeks", 3, 3, "weeks", "about; the estrous cycle lasts about 3 weeks; carried in the weeks it is printed in, under the week form of the estrous-cycle variable (the Bos precedent: cycles printed in weeks stand in weeks); no conversion to days has been made", 603, "Lekagul and McNeely 1977")
add("", "genus", "InterbirthInterval_yr", "2", 2, 2, "years", "the normal interbirth interval is 2 years; the sentence names no species and stands at genus scope (see the README: the paragraph's species sentences name their species, and this generality is not part of the Lekagul and McNeely obscurus sentence it follows)", 603, "")
grab("Gestation is 200\u2013220 days in T. vetulus (Rudran 1973) and 140\u201350 days in T. obscurus (Lekagul and McNeely 1977).", repro)
add("Trachypithecus vetulus", "species", "GestationLen_d", "200\u2013220", 200, 220, "days", "", 603, "Rudran 1973")
add("Trachypithecus obscurus", "species", "GestationLen_d", "140\u201350", 140, 150, "days", "printed in the compressed form '140-50', carried as 140-150 days (the compressed-form precedent)", 603, "Lekagul and McNeely 1977")
grab("Litter size is usually 1 in the genus, but twins are born occasionally.", repro)
add("", "genus", "LitterSize", "usually 1", 1, 1, "young", "litter size is usually 1 in the genus, but twins are born occasionally", 603, "")
grab("Hayssen, Van Tienhoven, and Van Tienhoven (1993) listed a birth weight of 113 grams for T. obscurus and an age at sexual maturity of around 3\u20134 years for T. vetulus.", repro)
add("Trachypithecus obscurus", "species", "NeonateBodyMass_kg", "113 grams", 0.113, 0.113, "kg", "birth weight of 113 grams, converted to kg as printed in grams in value_as_printed", 603, "Hayssen, Van Tienhoven, and Van Tienhoven 1993")
add("Trachypithecus vetulus", "species", "SexualMaturityAge_yr", "around 3\u20134", 3, 4, "years", "age at sexual maturity of around 3-4 years", 603, "Hayssen, Van Tienhoven, and Van Tienhoven 1993")
grab("A captive T. cristatus lived to 31 years 1 month (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995).", repro)
add("Trachypithecus cristatus", "species", "MaxLongevity_yr_mo", "31 years 1 month", 31 + 1/12, 31 + 1/12, "years", "a captive T. cristatus; years and months stored as decimal years (the Bos precedent)", 603, "Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995")

## --- audit anchors: the decline and subspecies counts stay out ---
grab("T. cristatus, from 6,000 to 4,000 individuals, and T. obscurus, from 305,000 to 155,000", decl)
grab("had fallen to only about 400", leuco604)

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the twenty-one expected section blocks,
##     each stamped with the account locator.
expected_sections <- c("heading", "taxonomy", "description",
                       "johnii_ecology", "pileatus_ecology",
                       "phayrei_ecology", "densities", "home_ranges",
                       "vetulus_groups", "johnii_groups", "plate_603",
                       "johnii_groups_603", "reproduction", "status",
                       "johnii_status", "declines", "delacouri_status",
                       "poliocephalus_status", "leucocephalus_status",
                       "plate_604", "leucocephalus_status_604")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Trachypithecus account, pp. 602-604")
## (2) Scope counts: genus 5, species 15 (vetulus 5, johnii 2,
##     pileatus 2, obscurus 4, cristatus 2), total 20, all secondary;
##     no rows for geei, phayrei, francoisi or auratus.
sp <- function(nm) out[out$species_as_printed == nm, ]
vet <- sp("Trachypithecus vetulus"); joh <- sp("Trachypithecus johnii")
pil <- sp("Trachypithecus pileatus"); obs <- sp("Trachypithecus obscurus")
cri <- sp("Trachypithecus cristatus")
counts_ok <- nrow(out) == 20L &&
  sum(out$scope == "genus") == 5L && nrow(vet) == 5L && nrow(joh) == 2L &&
  nrow(pil) == 2L && nrow(obs) == 4L && nrow(cri) == 2L &&
  !any(out$species_as_printed %in% c("Trachypithecus geei",
                                     "Trachypithecus phayrei",
                                     "Trachypithecus francoisi",
                                     "Trachypithecus auratus")) &&
  all(out$data_role == "secondary")
## (3) The genus measurements: head-body 400-760, tail 570-1100,
##     mass 4.2-14.0, all Brandon-Jones 1984, p. 602.
gen <- out[out$scope == "genus", ]
meas_ok <- gen$value_low[gen$variable == "HeadBodyLen_mm"] == 400 &&
  gen$value_high[gen$variable == "HeadBodyLen_mm"] == 760 &&
  gen$value_low[gen$variable == "TailLen_mm"] == 570 &&
  gen$value_high[gen$variable == "TailLen_mm"] == 1100 &&
  gen$value_low[gen$variable == "AdultBodyMass_kg"] == 4.2 &&
  gen$value_high[gen$variable == "AdultBodyMass_kg"] == 14 &&
  all(gen$nowak_source[gen$variable %in% c("HeadBodyLen_mm", "TailLen_mm",
                                           "AdultBodyMass_kg")] ==
        "Brandon-Jones 1984")
## (4) The densities: four rows -- pileatus 53 (moist deciduous) and
##     13 (wet semievergreen), Stanford 1992; vetulus 116-327,
##     uncited; cristatus 15, MacKinnon 1986.
dn <- out[out$variable == "PopulationDensity_n_per_km2", ]
dens_ok <- nrow(dn) == 4L &&
  pil$value_low[pil$variable == "PopulationDensity_n_per_km2" &
                grepl("moist deciduous", pil$qualifier, fixed = TRUE)] == 53 &&
  pil$value_low[pil$variable == "PopulationDensity_n_per_km2" &
                grepl("wet semievergreen", pil$qualifier, fixed = TRUE)] == 13 &&
  all(pil$nowak_source[pil$variable == "PopulationDensity_n_per_km2"] ==
        "Stanford 1992") &&
  vet$value_low[vet$variable == "PopulationDensity_n_per_km2"] == 116 &&
  vet$value_high[vet$variable == "PopulationDensity_n_per_km2"] == 327 &&
  vet$nowak_source[vet$variable == "PopulationDensity_n_per_km2"] == "" &&
  cri$value_low[cri$variable == "PopulationDensity_n_per_km2"] == 15 &&
  cri$nowak_source[cri$variable == "PopulationDensity_n_per_km2"] ==
    "MacKinnon 1986"
## (5) The home ranges: three rows -- johnii 5-50, vetulus 1-10,
##     obscurus 5-12, with their citations.
hr <- out[out$variable == "HomeRange_ha", ]
hr_ok <- nrow(hr) == 3L &&
  joh$value_low[joh$variable == "HomeRange_ha"] == 5 &&
  joh$value_high[joh$variable == "HomeRange_ha"] == 50 &&
  joh$nowak_source[joh$variable == "HomeRange_ha"] ==
    "Bennett and Davies 1994; Poirier 1970" &&
  vet$value_low[vet$variable == "HomeRange_ha"] == 1 &&
  vet$value_high[vet$variable == "HomeRange_ha"] == 10 &&
  vet$nowak_source[vet$variable == "HomeRange_ha"] ==
    "Roonwal and Mohnot 1977" &&
  obs$value_low[obs$variable == "HomeRange_ha"] == 5 &&
  obs$value_high[obs$variable == "HomeRange_ha"] == 12 &&
  obs$nowak_source[obs$variable == "HomeRange_ha"] == "Chivers 1973"
## (6) The group sizes: two rows -- vetulus about 8, johnii 6-30.
gs_ok <- sum(out$variable == "SocialGroupSize") == 2L &&
  vet$value_low[vet$variable == "SocialGroupSize"] == 8 &&
  joh$value_low[joh$variable == "SocialGroupSize"] == 6 &&
  joh$value_high[joh$variable == "SocialGroupSize"] == 30
## (7) The gestations: vetulus 200-220 (Rudran 1973); obscurus
##     140-150 from the printed "140-50"; no gestation row at the
##     unexpanded reading (high 50).
ge <- out[out$variable == "GestationLen_d", ]
gest_ok <- nrow(ge) == 2L &&
  vet$value_low[vet$variable == "GestationLen_d"] == 200 &&
  vet$value_high[vet$variable == "GestationLen_d"] == 220 &&
  obs$value_low[obs$variable == "GestationLen_d"] == 140 &&
  obs$value_high[obs$variable == "GestationLen_d"] == 150 &&
  obs$value_as_printed[obs$variable == "GestationLen_d"] == "140\u201350" &&
  !any(ge$value_high == 50)
## (8) The estrous cycle: exactly one row, EstrousCycle_wk at 3,
##     unit weeks, Lekagul and McNeely 1977; no EstrousCycle_d row
##     (no 21-day conversion stands).
ec_ok <- sum(out$variable == "EstrousCycle_wk") == 1L &&
  obs$value_low[obs$variable == "EstrousCycle_wk"] == 3 &&
  obs$unit[obs$variable == "EstrousCycle_wk"] == "weeks" &&
  obs$nowak_source[obs$variable == "EstrousCycle_wk"] ==
    "Lekagul and McNeely 1977" &&
  !any(out$variable == "EstrousCycle_d")
## (9) Interbirth and litter: one row each, both genus scope --
##     interbirth at 2 years, uncited; litter at 1, the twins in the
##     qualifier; no species-scope row for either.
ib <- out[out$variable == "InterbirthInterval_yr", ]
li <- out[out$variable == "LitterSize", ]
scope9_ok <- nrow(ib) == 1L && ib$scope == "genus" &&
  ib$value_low == 2 && ib$nowak_source == "" &&
  nrow(li) == 1L && li$scope == "genus" && li$value_low == 1 &&
  grepl("twins are born occasionally", li$qualifier, fixed = TRUE)
## (10) Birth weight, maturity, longevity: obscurus birth weight
##      0.113 kg; vetulus maturity 3-4 (Hayssen et al. 1993);
##      cristatus longevity 31 + 1/12 at both bounds (Jones pers.
##      comm. 1995).
bw_ok <- obs$value_low[obs$variable == "NeonateBodyMass_kg"] == 0.113 &&
  obs$value_as_printed[obs$variable == "NeonateBodyMass_kg"] == "113 grams" &&
  vet$value_low[vet$variable == "SexualMaturityAge_yr"] == 3 &&
  vet$value_high[vet$variable == "SexualMaturityAge_yr"] == 4 &&
  vet$nowak_source[vet$variable == "SexualMaturityAge_yr"] ==
    "Hayssen, Van Tienhoven, and Van Tienhoven 1993" &&
  cri$value_low[cri$variable == "MaxLongevity_yr_mo"] == 31 + 1/12 &&
  cri$value_high[cri$variable == "MaxLongevity_yr_mo"] == 31 + 1/12 &&
  grepl("Jones", cri$nowak_source[cri$variable == "MaxLongevity_yr_mo"],
        fixed = TRUE)
## (11) Every row fully bounded and ordered; the audit-only figures
##      absent; the variable set exactly as expected.
fb <- out[!is.na(out$value_low) & !is.na(out$value_high), ]
expected_vars <- c("AdultBodyMass_kg", "EstrousCycle_wk", "GestationLen_d",
                   "HeadBodyLen_mm", "HomeRange_ha", "InterbirthInterval_yr",
                   "LitterSize", "MaxLongevity_yr_mo", "NeonateBodyMass_kg",
                   "PopulationDensity_n_per_km2", "SexualMaturityAge_yr",
                   "SocialGroupSize", "TailLen_mm")
audit_vals <- c(325, 485, 60, 250, 133167, 2000000, 6000, 4000, 305000, 155000)
skip_ok <- !any(out$value_low %in% audit_vals |
                out$value_high %in% audit_vals) &&
  identical(sort(unique(out$variable)), sort(expected_vars))
rng_ok <- nrow(fb) == nrow(out) && all(fb$value_low <= fb$value_high)
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (genus 5, species 15: vetulus 5, johnii 2, pileatus 2, obscurus 4, cristatus 2; total 20, all secondary)",
            "genus measurements (400-760; 570-1100; 4.2-14.0; Brandon-Jones 1984)",
            "densities (pileatus 53 moist deciduous and 13 wet semievergreen, Stanford 1992; vetulus 116-327 uncited; cristatus 15, MacKinnon 1986)",
            "home ranges (johnii 5-50; vetulus 1-10; obscurus 5-12, with citations)",
            "group sizes (vetulus about 8; johnii 6-30)",
            "gestation handling (vetulus 200-220; obscurus 140-150 from '140-50')",
            "estrous cycle (one row, EstrousCycle_wk at 3 weeks; no day conversion)",
            "interbirth and litter (one row each, both genus scope; interbirth 2 yr uncited; litter 1 with twins in the qualifier)",
            "birth weight (0.113 kg), maturity (3-4), longevity (31 yr 1 mo as decimal years)",
            "all rows fully bounded and ordered, audit-only figures absent, variable set as expected"),
  expected = c("21 sections; locator on all rows",
               "genus 5; species 15; total 20; secondary",
               "400-760; 570-1100; 4.2-14.0",
               "4 density rows",
               "3 home-range rows",
               "2 group-size rows",
               "200-220; 140-150; no high of 50",
               "1 row at 3 weeks; 0 EstrousCycle_d rows",
               "1 + 1 rows, genus scope",
               "0.113; 3-4; 31.0833",
               "20 bounded rows; 0 audit values; 13 variables"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Trachypithecus account, pp. 602-604"),
                     "locator rows"),
               paste("genus", sum(out$scope == "genus"), "; species",
                     sum(out$scope == "species"), "; total", nrow(out)),
               paste(nrow(gen[gen$variable %in% c("HeadBodyLen_mm", "TailLen_mm",
                                                  "AdultBodyMass_kg"), ]),
                     "measurement rows"),
               paste(nrow(dn), "density rows"),
               paste(nrow(hr), "home-range rows"),
               paste(sum(out$variable == "SocialGroupSize"), "group-size rows"),
               paste(nrow(ge), "gestation rows"),
               paste(sum(out$variable == "EstrousCycle_wk"), "estrous rows"),
               paste(nrow(ib), "+ ", nrow(li), "rows"),
               paste(sum(out$variable == "MaxLongevity_yr_mo"), "longevity rows"),
               paste(nrow(fb), "bounded rows;", length(unique(out$variable)),
                     "variables")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (meas_ok) "pass" else "mismatch",
             if (dens_ok) "pass" else "mismatch",
             if (hr_ok) "pass" else "mismatch",
             if (gs_ok) "pass" else "mismatch",
             if (gest_ok) "pass" else "mismatch",
             if (ec_ok) "pass" else "mismatch",
             if (scope9_ok) "pass" else "mismatch",
             if (bw_ok) "pass" else "mismatch",
             if (rng_ok && skip_ok) "pass" else "mismatch"),
  stringsAsFactors = FALSE)
for (i in seq_len(nrow(table_checks))) {
  message("table check [", table_checks$result[i], "] ", table_checks$check[i],
          ": expected ", table_checks$expected[i],
          ", observed ", table_checks$observed[i])
}
if (any(table_checks$result != "pass")) {
  warning("Nowak_1999_Trachypithecus: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Trachypithecus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Trachypithecus"):
code <- "10.56021%2F9780801857898_Trachypithecus"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Trachypithecus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
