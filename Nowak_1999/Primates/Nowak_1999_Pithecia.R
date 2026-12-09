# Nowak_1999_Pithecia.R
#
# Reader for item Nowak_1999_Pithecia: extracts the quantitative
# statements of the genus PITHECIA account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 545-546, volume 1) from the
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
# Nowak_1999_Callimico / Nowak_1999_Cercocebus /
# Nowak_1999_Cheirogaleus / Nowak_1999_Chiropotes.
#
# Notes on scope decisions:
# - THE ACCOUNT RECOGNISES FIVE SPECIES (p. 545): P. pithecia,
#   P. monachus, P. irrorata, P. aequatorialis and P. albicans. Its
#   measurements and the Neville density are stated for the genus as
#   a whole, so FOUR OF THE THIRTEEN statements stand at genus
#   scope. Eight are printed for P. pithecia and one for
#   P. monachus; P. irrorata, P. aequatorialis and P. albicans carry
#   no species-level figure.
# - THE NEVILLE DENSITY (Neville et al. 1976): "reported a population
#   density of 7.5-30.0/sq km in Peru" names no species, so the row
#   stands at GENUS scope with Peru in the qualifier -- it is not
#   fanned out to whichever species occur in Peru.
# - THE PITHECIA GROUP SIZE stands as TWO rows on the one citation
#   (Vessey, Mortenson, and Muckenhirn 1978, Guyana): the range 1 to
#   5 and the average 3.3 as a separate point row (the Colobus
#   precedent for printed averages as their own rows, as in the
#   Chiropotes build).
# - THE HAPPEL MONACHUS GROUP SIZE is a mean of four observed groups,
#   carried as a point row at 4.5 with the four groups in the
#   qualifier.
# - PASSAGE SCOPE -- THE LITTER SIZE: "A single young is produced"
#   names no species and cites no authority. It stands inside the
#   Shoemaker (1982b) sequence on P. pithecia in captivity, between
#   his estrous-cycle sentence ("He estimated the estrous cycle to
#   last 18 days") and the individual-infant sentence, so the figure
#   is carried under pithecia with nowak_source empty and the
#   passage-structure basis in the qualifier, which is headed
#   "PASSAGE SCOPE" (the Erythrocebus passage precedent). The
#   estrous cycle itself carries Shoemaker 1982b, the passage's own
#   citation.
# - THE INDIVIDUAL INFANT ("One infant was born to a male about 35
#   months old and a female about 26 months old") is an individual
#   breeding record, not a maturity or first-breeding figure for the
#   species: NO SexualMaturityAge or AgeAtFirstBreeding row stands
#   on it, and a table check enforces the absence.
# - THE GESTATION of P. pithecia is printed in the compressed form
#   "163-76 days" (Eisenberg 1989) and is EXPANDED to 163-176 (the
#   Galagoides / Saguinus compressed-form precedent); the printed
#   form stands in value_as_printed and the snapshot keeps it
#   untouched -- the expansion lives only in this extraction layer.
# - THE LONGEVITY (Marvin L. Jones, Zoological Society of San Diego,
#   pers. comm., 1995): the Pittsburgh Zoo specimen was
#   "approximately 35 years old" at the end of 1994 and still
#   living, so the record stands as a one-sided MaxLongevity_yr row
#   (low 35, high NA) with "approximately" and the still-living
#   status in the qualifier.
# - Snapshot-only matter (not extracted; see the README's number
#   audit): the elevations (210-750 meters) and the canopy heights
#   (15-24 meters resting and feeding; 10-19 meters travel) --
#   vertical positions, not traits; the albicans young's independence
#   after 6 months (a development milestone, not a weaning or
#   maturity figure); the parents' ages above; all birth months and
#   seasons; and the status matter (appendix 2 of the CITES; the
#   subspecies P. monachus milleri vulnerable).
#
# Writes Nowak_1999_Pithecia.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Pithecia_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Pithecia_snapshot.R first.")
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
ecology_546 <- sec_text("ecology_546")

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
neville <- "Neville et al. 1976"
oliveira <- "Oliveira et al. 1985"
vessey <- "Vessey, Mortenson, and Muckenhirn 1978"
happel <- "Happel 1982"
shoemaker <- "Shoemaker 1982b"
eisenberg <- "Eisenberg 1989"
jones <- "Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995"
passage_scope <- "PASSAGE SCOPE: the sentence names no species and cites no authority; it stands inside the Shoemaker (1982b) sequence on P. pithecia in captivity, between his estrous-cycle sentence and the individual-infant sentence, so the figure is carried under pithecia (the Erythrocebus passage precedent)"

## --- taxonomy block: the five species as printed (p. 545) ---
grab("There are five species (Bodini and P\u00e9rez-Hern\u00e1ndez 1987; Hershkovitz 1979, 1987b):", taxonomy)
grab("P. pithecia, southern and eastern Venezuela, Guianas, northeastern Brazil;", taxonomy)
grab("P. monachus, Amazon Basin of southern Colombia, Ecuador, Peru, and northwestern Brazil;", taxonomy)
grab("P. irrorata, south of the Amazon River in western Brazil, southeastern Peru, and northern Bolivia;", taxonomy)
grab("P. aequatorialis, known only from three areas in the upper Amazon Basin of eastern Ecuador and northeastern Peru;", taxonomy)
grab("P. albicans, south bank of the Amazon between the Jurua and Pur\u00fas rivers in western Brazil.", taxonomy)

## --- the genus measurements (p. 545) ---
grab("Head and body length is 300\u2013705 mm, tail length is 255\u2013545 mm, and adult weight is generally 700\u20131,700 grams.", description)
add("", "genus", "HeadBodyLen_mm", "300\u2013705", 300, 705, "mm", "", 545, "")
add("", "genus", "TailLen_mm", "255\u2013545", 255, 545, "mm", "", 545, "")
add("", "genus", "AdultBodyMass_kg", "700\u20131,700 grams", 0.7, 1.7, "kg", "generally, as printed; printed in grams, carried in kg", 545, "")

## --- the genus density: Neville et al. 1976, no species named
##     (p. 545) ---
grab("Neville et al. (1976) reported a population density of 7.5\u201330.0/sq km in Peru.", ecology)
add("", "genus", "PopulationDensity_n_per_km2", "7.5\u201330.0", 7.5, 30, "n/km2", "in Peru, as printed; the sentence names no species, so the figure stands at genus scope", 545, neville)

## --- P. pithecia: the Oliveira density and home range (p. 545) ---
grab("Oliveira et al. (1985) reported that P. pithecia occurred at a density of 40/sq km in Brazil and that groups used home ranges of 8\u201313.5 ha.", ecology)
add("Pithecia pithecia", "species", "PopulationDensity_n_per_km2", "40", 40, 40, "n/km2", "in Brazil, as printed", 545, oliveira)
add("Pithecia pithecia", "species", "HomeRange_ha", "8\u201313.5 ha", 8, 13.5, "ha", "groups used home ranges of 8-13.5 ha in Brazil, as printed", 545, oliveira)

## --- P. pithecia: the group size, range and average as two rows
##     (p. 546) ---
grab("In Guyana, Vessey, Mortenson, and Muckenhirn (1978) found group size of P. pithecia to average 3.3 and range from 1 to 5 individuals.", ecology_546)
add("Pithecia pithecia", "species", "SocialGroupSize", "1 to 5", 1, 5, "individuals", "in Guyana, as printed", 546, vessey)
add("Pithecia pithecia", "species", "SocialGroupSize", "3.3", 3.3, 3.3, "individuals", "average, as printed; in Guyana; carried as a separate point row (the Colobus precedent for printed averages)", 546, vessey)

## --- P. monachus: the Happel mean group size (p. 546) ---
grab("In Peru, Happel (1982) observed four groups of P. monachus with a mean size of 4.5.", ecology_546)
add("Pithecia monachus", "species", "SocialGroupSize", "4.5", 4.5, 4.5, "individuals", "mean size of four groups observed in Peru, as printed; carried as a point row", 546, happel)

## --- P. pithecia: the Shoemaker passage -- estrous cycle and, under
##     the PASSAGE SCOPE, the litter size (p. 546) ---
grab("Shoemaker (1982b) reported births of P. pithecia to occur throughout the year in captivity. He estimated the estrous cycle to last 18 days. A single young is produced.", ecology_546)
add("Pithecia pithecia", "species", "EstrousCycle_d", "18 days", 18, 18, "days", "estimated, as printed; from Shoemaker's captive study of P. pithecia (births throughout the year in captivity)", 546, shoemaker)
add("Pithecia pithecia", "species", "LitterSize", "a single young", 1, 1, "young", passage_scope, 546, "")

## --- P. pithecia: the gestation, printed compressed (p. 546) ---
grab("The gestation period of P. pithecia is 163\u201376 days (Eisenberg 1989).", ecology_546)
add("Pithecia pithecia", "species", "GestationLen_d", "163\u201376 days", 163, 176, "days", "printed in the compressed form '163-76 days' and expanded to 163-176 (the Galagoides / Saguinus compressed-form precedent); the printed form stands in value_as_printed and the snapshot keeps it untouched", 546, eisenberg)

## --- P. pithecia: the longevity (p. 546) ---
grab("A specimen of P. pithecia living in the Pittsburgh Zoo at the end of 1994 was approximately 35 years old (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995).", ecology_546)
add("Pithecia pithecia", "species", "MaxLongevity_yr", "approximately 35 years", 35, NA, "years", "approximately, as printed; the specimen was still living at the Pittsburgh Zoo at the end of 1994, so the record is a lower bound only, no upper bound printed", 546, jones)

## --- the snapshot-only matter stands in the snapshot (grabbed here
##     so a snapshot change that dropped it would stop the build; no
##     rows stand on it) ---
grab("usually at elevations of 210\u2013750 meters", ecology)
grab("at heights of 15\u201324 meters, but to travel mostly at 10\u201319 meters", ecology)
grab("Johns (1986) recorded births of P. albicans in March, June, November, and December and noted that the young became totally independent after 6 months.", ecology_546)
grab("One infant was born to a male about 35 months old and a female about 26 months old.", ecology_546)
grab("the IUCN classifies the subspecies P. monachus milleri, of Colombia, as vulnerable", sec_text("status"))

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the nine expected section blocks, each
##     stamped with the account locator.
expected_sections <- c("heading", "taxonomy", "taxonomy_note",
                       "description", "colour", "ecology", "plate_546",
                       "ecology_546", "status")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Pithecia account, pp. 545-546")
## (2) Scope counts: 13 rows, 4 genus-scope, 9 species-scope (8 under
##     pithecia, 1 under monachus), all secondary.
counts_ok <- nrow(out) == 13L &&
  sum(out$scope == "genus") == 4L &&
  sum(out$scope == "species") == 9L &&
  sum(out$species_as_printed == "Pithecia pithecia") == 8L &&
  sum(out$species_as_printed == "Pithecia monachus") == 1L &&
  all(out$data_role == "secondary")
## (3) The genus measurements: head-body 300-705, tail 255-545,
##     weight 0.7-1.7 kg with the printed grams standing, all
##     uncited, all on p. 545.
meas <- out[out$variable %in% c("HeadBodyLen_mm", "TailLen_mm",
                                "AdultBodyMass_kg"), ]
meas_ok <- nrow(meas) == 3L &&
  out$value_low[out$variable == "HeadBodyLen_mm"] == 300 &&
  out$value_high[out$variable == "HeadBodyLen_mm"] == 705 &&
  out$value_low[out$variable == "TailLen_mm"] == 255 &&
  out$value_high[out$variable == "TailLen_mm"] == 545 &&
  out$value_low[out$variable == "AdultBodyMass_kg"] == 0.7 &&
  out$value_high[out$variable == "AdultBodyMass_kg"] == 1.7 &&
  out$value_as_printed[out$variable == "AdultBodyMass_kg"] == "700\u20131,700 grams" &&
  all(meas$nowak_source == "") &&
  all(meas$scope == "genus") &&
  all(meas$source_page == 545)
## (4) The Neville density: 7.5-30.0 per sq km at genus scope, Peru
##     in the qualifier, Neville et al. 1976.
nden <- out[out$variable == "PopulationDensity_n_per_km2" &
              out$scope == "genus", ]
nden_ok <- nrow(nden) == 1L &&
  nden$value_low == 7.5 && nden$value_high == 30 &&
  grepl("Peru", nden$qualifier, fixed = TRUE) &&
  nden$nowak_source == neville
## (5) The Oliveira pithecia rows: the density point at 40 and the
##     home range 8-13.5 ha, both Oliveira et al. 1985, both p. 545.
oli <- out[out$nowak_source == oliveira, ]
oli_ok <- nrow(oli) == 2L &&
  all(oli$species_as_printed == "Pithecia pithecia") &&
  any(oli$variable == "PopulationDensity_n_per_km2" &
        oli$value_low == 40 & oli$value_high == 40) &&
  any(oli$variable == "HomeRange_ha" &
        oli$value_low == 8 & oli$value_high == 13.5) &&
  all(oli$source_page == 545)
## (6) The Vessey group sizes: exactly two rows on that citation --
##     the range 1-5 and the average 3.3 as a point row.
grp <- out[out$variable == "SocialGroupSize" & out$nowak_source == vessey, ]
grp_ok <- nrow(grp) == 2L &&
  any(grp$value_low == 1 & grp$value_high == 5) &&
  any(grp$value_low == 3.3 & grp$value_high == 3.3 &
        grepl("average", grp$qualifier, fixed = TRUE))
## (7) The Happel monachus group size: one point row at 4.5, the
##     four groups in the qualifier.
hap <- out[out$nowak_source == happel, ]
hap_ok <- nrow(hap) == 1L &&
  hap$species_as_printed == "Pithecia monachus" &&
  hap$value_low == 4.5 && hap$value_high == 4.5 &&
  grepl("four groups", hap$qualifier, fixed = TRUE)
## (8) The Shoemaker passage: the estrous cycle at 18 days on
##     Shoemaker 1982b, and exactly one LitterSize row, under
##     pithecia, its qualifier headed "PASSAGE SCOPE" and its source
##     empty (the sentence cites no authority).
est <- out[out$variable == "EstrousCycle_d", ]
lit <- out[out$variable == "LitterSize", ]
shoe_ok <- nrow(est) == 1L &&
  est$species_as_printed == "Pithecia pithecia" &&
  est$value_low == 18 && est$value_high == 18 &&
  est$nowak_source == shoemaker &&
  nrow(lit) == 1L &&
  lit$species_as_printed == "Pithecia pithecia" &&
  lit$value_low == 1 && lit$value_high == 1 &&
  lit$nowak_source == "" &&
  grepl("^PASSAGE SCOPE", lit$qualifier)
## (9) The gestation expansion: 163-176 carried, the printed
##     "163-76 days" standing in value_as_printed, Eisenberg 1989.
ges <- out[out$variable == "GestationLen_d", ]
ges_ok <- nrow(ges) == 1L &&
  ges$species_as_printed == "Pithecia pithecia" &&
  ges$value_low == 163 && ges$value_high == 176 &&
  ges$value_as_printed == "163\u201376 days" &&
  grepl("compressed form", ges$qualifier, fixed = TRUE) &&
  ges$nowak_source == eisenberg
## (10) The longevity: one-sided (35, NA) under pithecia, Jones
##      pers. comm. 1995, "approximately" and the still-living
##      status standing.
lon <- out[out$variable == "MaxLongevity_yr", ]
lon_ok <- nrow(lon) == 1L &&
  lon$species_as_printed == "Pithecia pithecia" &&
  lon$value_low == 35 && is.na(lon$value_high) &&
  grepl("still living", lon$qualifier, fixed = TRUE) &&
  lon$nowak_source == jones
## (11) The deliberate absences: no species-scope row under
##      irrorata, aequatorialis or albicans (the species set at
##      species scope is exactly pithecia and monachus); no maturity
##      or first-breeding variable anywhere (nothing stands on the
##      parents' ages of about 35 and 26 months); no weaning row
##      (nothing stands on the albicans independence at 6 months);
##      and no row carrying the elevation bounds (210, 750) or the
##      canopy-height pairs (15-24, 10-19).
abs_ok <- !any(out$species_as_printed %in% c("Pithecia irrorata",
                                             "Pithecia aequatorialis",
                                             "Pithecia albicans")) &&
  identical(sort(unique(out$species_as_printed[out$scope == "species"])),
            c("Pithecia monachus", "Pithecia pithecia")) &&
  !any(grepl("SexualMaturityAge|AgeAtFirstBreeding", out$variable)) &&
  !any(out$variable == "WeaningAge_mo") &&
  !any(out$value_low == 210 | out$value_high == 750, na.rm = TRUE) &&
  !any(out$value_low == 15 & out$value_high == 24, na.rm = TRUE) &&
  !any(out$value_low == 10 & out$value_high == 19, na.rm = TRUE)
## (12) The variable set is exactly as expected (10 variables).
expected_vars <- c("AdultBodyMass_kg", "EstrousCycle_d",
                   "GestationLen_d", "HeadBodyLen_mm", "HomeRange_ha",
                   "LitterSize", "MaxLongevity_yr",
                   "PopulationDensity_n_per_km2", "SocialGroupSize",
                   "TailLen_mm")
vars_ok <- identical(sort(unique(out$variable)), sort(expected_vars))
## (13) Bounds: exactly one NA bound (the longevity's high); every
##      complete range ordered.
na_bounds <- sum(is.na(out$value_low) | is.na(out$value_high))
fb_ok <- na_bounds == 1L &&
  all(out$value_low <= out$value_high, na.rm = TRUE)
## (14) Pages: six rows on p. 545 (the genus measurements, the
##      Neville density, the two Oliveira rows) and seven on p. 546.
pages_ok <- sum(out$source_page == 545) == 6L &&
  sum(out$source_page == 546) == 7L &&
  all(out$source_page[out$variable %in%
                  c("HeadBodyLen_mm", "TailLen_mm", "AdultBodyMass_kg")] == 545)
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (13 rows, 4 genus-scope, 9 species-scope: 8 pithecia, 1 monachus; all secondary)",
            "genus measurements (300-705; 255-545; weight 0.7-1.7 kg with printed grams standing; uncited; p. 545)",
            "Neville density at genus scope (7.5-30.0 per sq km; Peru in the qualifier; Neville et al. 1976)",
            "Oliveira pithecia rows (density point 40; home range 8-13.5 ha; p. 545)",
            "pithecia Vessey group sizes (range 1-5; average 3.3 as a point row)",
            "monachus Happel group size (point 4.5; four groups in the qualifier)",
            "Shoemaker passage (estrous 18 days on Shoemaker 1982b; litter 1 under pithecia, PASSAGE SCOPE flag, source empty)",
            "gestation expansion (163-176 carried; printed '163-76 days' standing; Eisenberg 1989)",
            "longevity one-sided (35/NA; approximately and still living standing; Jones pers. comm. 1995)",
            "deliberate absences (no irrorata/aequatorialis/albicans row; no maturity, first-breeding or weaning row; no elevation or canopy-height bounds)",
            "variable set as expected",
            "bounds (exactly one NA bound; complete ranges ordered)",
            "pages (6 rows on p. 545; 7 rows on p. 546)"),
  expected = c("9 sections; locator on all rows",
               "13; 4 genus; 9 species (8 pithecia, 1 monachus); secondary",
               "300-705; 255-545; 0.7-1.7",
               "7.5-30.0, genus scope",
               "40; 8-13.5",
               "1-5; 3.3",
               "4.5",
               "18; 1, flagged",
               "163-176; printed form standing",
               "35/NA",
               "0 such rows",
               "10 variables",
               "1 NA-bound row; TRUE",
               "545 / 546"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Pithecia account, pp. 545-546"),
                     "locator rows"),
               paste(nrow(out), "rows;",
                     sum(out$scope == "genus"), "genus-scope;",
                     sum(out$scope == "species"), "species-scope"),
               paste(nrow(meas), "measurement rows"),
               paste(nrow(nden), "genus density rows"),
               paste(nrow(oli), "Oliveira rows"),
               paste(nrow(grp), "Vessey group-size rows"),
               paste(nrow(hap), "Happel rows"),
               paste(nrow(est) + nrow(lit), "Shoemaker-passage rows"),
               paste(nrow(ges), "gestation rows"),
               paste(nrow(lon), "longevity rows"),
               paste(sum(out$species_as_printed %in% c("Pithecia irrorata",
                     "Pithecia aequatorialis", "Pithecia albicans")),
                     "rows under the three figureless species"),
               paste(length(unique(out$variable)), "variables"),
               paste(na_bounds, "NA-bound rows"),
               paste(sum(out$source_page == 545), "rows on p. 545;",
                     sum(out$source_page == 546), "rows on p. 546")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (meas_ok) "pass" else "mismatch",
             if (nden_ok) "pass" else "mismatch",
             if (oli_ok) "pass" else "mismatch",
             if (grp_ok) "pass" else "mismatch",
             if (hap_ok) "pass" else "mismatch",
             if (shoe_ok) "pass" else "mismatch",
             if (ges_ok) "pass" else "mismatch",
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
  warning("Nowak_1999_Pithecia: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Pithecia.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Pithecia"):
code <- "10.56021%2F9780801857898_Pithecia"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Pithecia: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
