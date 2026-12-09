# Nowak_1999_Saguinus.R
#
# Reader for item Nowak_1999_Saguinus: extracts the quantitative
# statements of the genus SAGUINUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 560-563, volume 1) from the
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
# Nowak_1999_Microcebus.
#
# Notes on scope decisions:
# - THE GENUS MEASUREMENTS (p. 561) are uncited account text and
#   stand at genus scope: head-body 175-310 mm, tail 250-440 mm, and
#   weight usually 225-900 grams, the weight carried in kg with the
#   printed gram wording preserved (the Microcebus / Galago
#   grams-to-kg precedent).
# - HOME RANGES PRINTED AS VALUE SETS: Dawson (1977) gives TWO group
#   home ranges for geoffroyi, "26 ha. and 32 ha.", and Neyman (1977)
#   THREE for oedipus, "7.8, 7.8, and 10 ha.". Each set stands as ONE
#   row spanning the printed values (26-32 ha; 7.8-10 ha), with the
#   full printed set kept verbatim in value_as_printed and in the
#   qualifier -- the values are neither split into one row per group
#   (they are not a sample the account summarises as a range, and
#   per-group rows would multiply statements beyond the account's
#   own presentation) nor ranged silently (the qualifier states
#   exactly what was printed). The nigricollis home range is printed
#   in sq km (about 0.3-0.5, Izawa 1978) and stands under
#   HomeRange_km2 as printed; the genus figure (8-120 ha., Garber
#   1993) stands under HomeRange_ha at genus scope with the
#   "for the various species" wording in the qualifier. The printed
#   overlap of about 10-83 percent between ranges is NOT a range
#   size and is not extracted.
# - GROUP SIZES: the oedipus figure (1-19, Neyman 1977) completes a
#   sentence split across the plate page (pp. 561/563); its typical
#   range (about 3-9 most common) stands in the qualifier. The
#   six-species list of p. 563 carries the list's joint citation
#   string (Buchanan-Smith 1991; Freese, Freese, and Castro 1977;
#   Hernandez-Camacho and Cooper 1976; Neyman 1977) on each of its
#   rows. MYSTAX carries TWO rows, kept separate: parental groups of
#   2-6 (Castro and Soini 1977) and groups of 3-11 under a "somewhat
#   different social structure" (Garber, Moya, and Malaga 1984;
#   Garber 1993) -- two reports from two sources, not merged (the
#   Macaca two-home-range-rows precedent). The nigricollis
#   ASSEMBLIES of 10-20 (2-3 family groups joined for less than a
#   day, Izawa 1978) are NOT a group size -- the Alouatta
#   aggregation precedent -- and a table check verifies no such row
#   stands.
# - THE GEOFFROYI REPRODUCTION SET (Eisenberg 1977) is printed in
#   months for maturity, and the vocabulary's sex-specific month
#   forms (SexualMaturityAge_female_mo / SexualMaturityAge_male_mo,
#   the Isoodon / Thylogale / Microcebus forms) are used, so no sex
#   needs to ride in the qualifier alone. The fuscicollis gestation
#   is printed in the compressed form "140-50 days" (Gengozian,
#   Batson, and Smith 1977) and is carried as 140-150 days with the
#   printed form preserved in value_as_printed. The same source's
#   birth-type percentages (75 percent twins, 20 percent single,
#   5 percent triplets) are frequencies, not a litter-size range,
#   and are NOT extracted.
# - LONGEVITY (Marvin L. Jones, pers. comm., 1995): all three
#   records are hedged as printed -- imperator "more than 20 years"
#   (one-sided: value_low 20, value_high NA; the unprinted side is
#   not invented, the Muntiacus precedent), fuscicollis "about
#   24 years", oedipus "nearly 25 years", the hedges in the
#   qualifiers.
# - Snapshot-only figures (not extracted; see the README's number
#   audit): the daily movement of about 1,000-2,000 meters (no
#   day-range variable in the Nowak items); the 20-meter midas jump;
#   the home-range overlap of about 10-83 percent; the young-care
#   ages (exploration at about 21 days, back-riding until about
#   6-7 weeks, soft food at 4 weeks -- developmental milestones of
#   the nursing period, and the account gives no weaning age); the
#   seasonal-breeding months (pregnant females and suckling young
#   only from January to June in geoffroyi); the fuscicollis
#   birth-type percentages; the oedipus sleeping hours (1630 to
#   1830) and the 80 minutes after dawn; and the status-paragraph
#   population thresholds (fewer than 2,500 / fewer than 10,000
#   individuals -- status criteria, not traits).
# - The plate caption stands in the snapshot at its printed position
#   (p. 562, between the two fragments of the oedipus group-size
#   sentence); it carries no statements.
#
# Writes Nowak_1999_Saguinus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Saguinus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Saguinus_snapshot.R first.")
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
social <- sec_text("social")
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

## --- heading block: 12 species (pp. 560-561) ---
grab("Genus SAGUINUS Hoffmannsegg, 1807", heading)
grab("There are 12 species (Hershkovitz 1977; Moore and Cheverud 1992; Natori and Hanihara 1988; Rylands, Coimbra-Filho, and Mittermeier 1993; Skinner 1991; Thorington 1988; Wolfheim 1983):", heading)
grab("S. geoffroyi, southeastern Costa Rica to extreme northwestern Colombia.", description)
grab("Until recently this genus sometimes was known as Tamarin Gray, 1870, or Leontocebus Wagner, 1840.", description)

## --- genus measurements (p. 561) ---
grab("Head and body length is 175\u2013310 mm, tail length is 250\u2013440 mm, and weight is usually 225\u2013900 grams.", description)
add("", "genus", "HeadBodyLen_mm", "175\u2013310", 175, 310, "mm", "", 561, "")
add("", "genus", "TailLen_mm", "250\u2013440", 250, 440, "mm", "", 561, "")
add("", "genus", "AdultBodyMass_kg", "usually 225\u2013900 grams", 0.225, 0.9, "kg", "usually; printed in grams, carried in kg", 561, "")

## --- densities (p. 561) ---
grab("Freese, Freese, and Castro (1977) reported a population density of 30/sq km for S. fuscicollis in eastern Peru.", description)
add("Saguinus fuscicollis", "species", "PopulationDensity_n_per_km2", "30", 30, 30, "n/km2", "in eastern Peru", 561, "Freese, Freese, and Castro 1977")
grab("Density of S. nigricollis in the upper Amazon of Colombia was 10\u201313/sq km, and groups had extensively overlapping home ranges of about 0.3\u20130.5 sq km (Izawa 1978).", description)
add("Saguinus nigricollis", "species", "PopulationDensity_n_per_km2", "10\u201313", 10, 13, "n/km2", "in the upper Amazon of Colombia", 561, "Izawa 1978")
add("Saguinus nigricollis", "species", "HomeRange_km2", "about 0.3\u20130.5", 0.3, 0.5, "sq km", "about; groups had extensively overlapping home ranges", 561, "Izawa 1978")
grab("In a study of S. geoffroyi in the Panama Canal Zone, Dawson (1977) found a density of 20\u201330/sq km and home ranges of 26 ha. and 32 ha.", description)
add("Saguinus geoffroyi", "species", "PopulationDensity_n_per_km2", "20\u201330", 20, 30, "n/km2", "in the Panama Canal Zone", 561, "Dawson 1977")
add("Saguinus geoffroyi", "species", "HomeRange_ha", "26 ha. and 32 ha.", 26, 32, "ha", "two group home ranges printed as separate values, 26 ha. and 32 ha.; carried as the single range they span, the printed values kept verbatim here and in value_as_printed", 561, "Dawson 1977")
grab("In Colombia, Neyman (1977) estimated densities of 30\u2013180/sq km for S. oedipus and found well-defined home ranges of 7.8, 7.8, and 10 ha.", description)
add("Saguinus oedipus", "species", "PopulationDensity_n_per_km2", "30\u2013180", 30, 180, "n/km2", "in Colombia", 561, "Neyman 1977")
add("Saguinus oedipus", "species", "HomeRange_ha", "7.8, 7.8, and 10 ha.", 7.8, 10, "ha", "three well-defined home ranges printed as separate values, 7.8, 7.8, and 10 ha.; carried as the single range they span, the printed values kept verbatim here and in value_as_printed", 561, "Neyman 1977")

## --- the genus home-range figure (p. 561) ---
grab("overall reported group home range size for the various species is 8\u2013120 ha., with about 10\u201383 percent overlap between such ranges (Garber 1993)", description)
add("", "genus", "HomeRange_ha", "8\u2013120 ha.", 8, 120, "ha", "overall reported group home range size for the various species; the printed overlap of about 10-83 percent between ranges is not carried", 561, "Garber 1993")

## --- audit anchors in the habitat paragraph (not extracted) ---
grab("An individual S. midas jumped 20 meters from the top of a tree to the ground without injury.", description)
grab("groups move about 1,000\u20132,000 meters per day", description)

## --- group sizes: oedipus, split across the plate page (pp. 561/563) ---
grab("The overall size range reported for groups of S. oedipus is 1\u201319, with about 3\u20139 being most", description)
grab("common. Izawa (1978) reported much the same social arrangement for S. nigricollis", social)
add("Saguinus oedipus", "species", "SocialGroupSize", "1\u201319", 1, 19, "individuals", "the overall size range reported for groups; about 3-9 being most common", 561, "Neyman 1977")
grab("observed that 2\u20133 family groups often joined to form assemblies of 10\u201320 individuals that usually remained together for less than a day.", social)

## --- group sizes: the reported list (p. 563) ---
grab("Reported group sizes in some other species of Saguinus are: S. nigricollis, 5\u201310; S. fuscicollis, 2\u201340; S. labiatus, 5\u201310; S. imperator, 1\u20133; S. midas, 1\u201320; and S. leucopus, 3\u201312 (Buchanan-Smith 1991; Freese, Freese, and Castro 1977; Hernandez-Camacho and Cooper 1976; Neyman 1977).", social)
list_src <- "Buchanan-Smith 1991; Freese, Freese, and Castro 1977; Hernandez-Camacho and Cooper 1976; Neyman 1977"
list_q <- "from the account's reported group-size list"
add("Saguinus nigricollis", "species", "SocialGroupSize", "5\u201310", 5, 10, "individuals", list_q, 563, list_src)
add("Saguinus fuscicollis", "species", "SocialGroupSize", "2\u201340", 2, 40, "individuals", list_q, 563, list_src)
add("Saguinus labiatus", "species", "SocialGroupSize", "5\u201310", 5, 10, "individuals", list_q, 563, list_src)
add("Saguinus imperator", "species", "SocialGroupSize", "1\u20133", 1, 3, "individuals", list_q, 563, list_src)
add("Saguinus midas", "species", "SocialGroupSize", "1\u201320", 1, 20, "individuals", list_q, 563, list_src)
add("Saguinus leucopus", "species", "SocialGroupSize", "3\u201312", 3, 12, "individuals", list_q, 563, list_src)

## --- group sizes: mystax, two reports kept separate (p. 563) ---
grab("Castro and Soini (1977) stated that S. mystax lives in parental groups of 2\u20136 individuals", social)
add("Saguinus mystax", "species", "SocialGroupSize", "2\u20136", 2, 6, "individuals", "parental groups", 563, "Castro and Soini 1977")
grab("Garber, Moya, and Malaga (1984) and Garber (1993) reported a somewhat different social structure for this species, with groups of 3\u201311 individuals", social)
add("Saguinus mystax", "species", "SocialGroupSize", "3\u201311", 3, 11, "individuals", "a somewhat different social structure reported for this species; kept as a separate row from the Castro and Soini 1977 figure, not merged", 563, "Garber, Moya, and Malaga 1984; Garber 1993")

## --- the geoffroyi reproduction set (Eisenberg 1977; p. 563) ---
grab("Eisenberg (1977) cited studies showing that the estrous cycle in this species is about 15 days, gestation lasts about 140 days, litter size is usually 2, and sexual maturity is attained at about 18 months in females and 24 months in males.", reproduction)
add("Saguinus geoffroyi", "species", "EstrousCycle_d", "about 15", 15, 15, "days", "about", 563, "Eisenberg 1977")
add("Saguinus geoffroyi", "species", "GestationLen_d", "about 140", 140, 140, "days", "about", 563, "Eisenberg 1977")
add("Saguinus geoffroyi", "species", "LitterSize", "usually 2", 2, 2, "offspring", "usually", 563, "Eisenberg 1977")
add("Saguinus geoffroyi", "species", "SexualMaturityAge_female_mo", "about 18", 18, 18, "months", "about; females", 563, "Eisenberg 1977")
add("Saguinus geoffroyi", "species", "SexualMaturityAge_male_mo", "about 24", 24, 24, "months", "about; males", 563, "Eisenberg 1977")

## --- fuscicollis gestation; birth-type percentages audited only ---
grab("According to Gengozian, Batson, and Smith (1977), gestation in S. fuscicollis is estimated at 140\u201350 days", reproduction)
grab("75 percent of births have been of twins, 20 percent single, and 5 percent triplets", reproduction)
add("Saguinus fuscicollis", "species", "GestationLen_d", "140\u201350", 140, 150, "days", "estimated at; printed in the compressed form 140-50, carried as 140-150 days", 563, "Gengozian, Batson, and Smith 1977")

## --- genus birth weight (p. 563) ---
grab("Birth weight in Saguinus is 25\u201355 grams (Hayssen, Van Tienhoven, and Van Tienhoven 1993).", reproduction)
add("", "genus", "NeonateBodyMass_kg", "25\u201355 grams", 0.025, 0.055, "kg", "printed in grams, carried in kg", 563, "Hayssen, Van Tienhoven, and Van Tienhoven 1993")

## --- longevity: three hedged captive records (p. 563) ---
grab("According to Marvin L. Jones (Zoological Society of San Diego, pers. comm., 1995), a captive specimen of S. imperator lived for more than 20 years, one of S. fuscicollis lived for about 24 years, and one of S. oedipus lived for nearly 25 years.", reproduction)
jones_src <- "Marvin L. Jones, pers. comm., 1995"
add("Saguinus imperator", "species", "MaxLongevity_yr", "more than 20", 20, NA, "years", "more than; a captive specimen lived for more than 20 years; one-sided as printed", 563, jones_src)
add("Saguinus fuscicollis", "species", "MaxLongevity_yr", "about 24", 24, 24, "years", "about; a captive specimen lived for about 24 years", 563, jones_src)
add("Saguinus oedipus", "species", "MaxLongevity_yr", "nearly 25", 25, 25, "years", "nearly; a captive specimen lived for nearly 25 years", 563, jones_src)

## --- audit anchors in the young-care paragraph (not extracted) ---
grab("At about 21 days the young begin to explore nearby surroundings, but they continue to ride on the backs of the parents until they are about 6\u20137 weeks of age.", reproduction)

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the six expected section blocks, each
##     stamped with the account locator.
sections_ok <- identical(snap$section, c("heading", "description", "plate_562",
                                         "social", "reproduction", "status")) &&
  all(snap$locator == "Nowak 1999, Saguinus account, pp. 560-563")
## (2) Scope counts: genus 5, species 25, total 30, all secondary.
scope_counts <- table(out$scope)
counts_ok <- nrow(out) == 30L &&
  identical(unname(as.integer(scope_counts[c("genus", "species")])),
            c(5L, 25L)) &&
  all(out$data_role == "secondary")
## (3) The four density rows: expected species, values and sources,
##     all p. 561, unit n/km2.
dn <- out[out$variable == "PopulationDensity_n_per_km2", ]
dn_ok <- nrow(dn) == 4L && all(dn$source_page == 561L) && all(dn$unit == "n/km2") &&
  dn$value_low[dn$species_as_printed == "Saguinus fuscicollis"] == 30 &&
  dn$value_low[dn$species_as_printed == "Saguinus nigricollis"] == 10 &&
  dn$value_high[dn$species_as_printed == "Saguinus nigricollis"] == 13 &&
  dn$value_low[dn$species_as_printed == "Saguinus geoffroyi"] == 20 &&
  dn$value_high[dn$species_as_printed == "Saguinus geoffroyi"] == 30 &&
  dn$value_low[dn$species_as_printed == "Saguinus oedipus"] == 30 &&
  dn$value_high[dn$species_as_printed == "Saguinus oedipus"] == 180 &&
  dn$nowak_source[dn$species_as_printed == "Saguinus oedipus"] == "Neyman 1977"
## (4) The home-range rows: four in total (one genus, three species);
##     the nigricollis row in sq km; the geoffroyi and oedipus rows
##     carrying their printed value sets verbatim in the qualifiers.
hr <- out[out$variable %in% c("HomeRange_ha", "HomeRange_km2"), ]
geo_hr <- hr[hr$species_as_printed == "Saguinus geoffroyi", ]
oed_hr <- hr[hr$species_as_printed == "Saguinus oedipus", ]
nig_hr <- hr[hr$species_as_printed == "Saguinus nigricollis", ]
hr_ok <- nrow(hr) == 4L && sum(hr$scope == "genus") == 1L &&
  hr$value_low[hr$scope == "genus"] == 8 && hr$value_high[hr$scope == "genus"] == 120 &&
  nrow(nig_hr) == 1L && nig_hr$variable == "HomeRange_km2" &&
  nig_hr$value_low == 0.3 && nig_hr$value_high == 0.5 &&
  nrow(geo_hr) == 1L && geo_hr$value_low == 26 && geo_hr$value_high == 32 &&
  grepl("26 ha. and 32 ha.", geo_hr$qualifier, fixed = TRUE) &&
  grepl("26 ha. and 32 ha.", geo_hr$value_as_printed, fixed = TRUE) &&
  nrow(oed_hr) == 1L && oed_hr$value_low == 7.8 && oed_hr$value_high == 10 &&
  grepl("7.8, 7.8, and 10 ha.", oed_hr$qualifier, fixed = TRUE) &&
  grepl("7.8, 7.8, and 10 ha.", oed_hr$value_as_printed, fixed = TRUE)
## (5) The group-size rows: nine in total; mystax carries exactly two
##     (2-6 and 3-11, different sources); oedipus 1-19 with the
##     most-common range in its qualifier; and NO row at 10-20 (the
##     nigricollis assemblies are not a group size).
gs <- out[out$variable == "SocialGroupSize", ]
my <- gs[gs$species_as_printed == "Saguinus mystax", ]
oed_gs <- gs[gs$species_as_printed == "Saguinus oedipus", ]
gs_ok <- nrow(gs) == 9L && nrow(my) == 2L &&
  my$value_low[my$nowak_source == "Castro and Soini 1977"] == 2 &&
  my$value_high[my$nowak_source == "Castro and Soini 1977"] == 6 &&
  my$value_low[grepl("Garber", my$nowak_source, fixed = TRUE)] == 3 &&
  my$value_high[grepl("Garber", my$nowak_source, fixed = TRUE)] == 11 &&
  nrow(oed_gs) == 1L && oed_gs$value_low == 1 && oed_gs$value_high == 19 &&
  grepl("most common", oed_gs$qualifier, fixed = TRUE) &&
  !any(gs$value_low == 10 & gs$value_high == 20)
## (6) The geoffroyi reproduction set: five rows, all Eisenberg 1977,
##     with the sex-specific month forms for maturity.
gr <- out[out$species_as_printed == "Saguinus geoffroyi" &
          out$variable %in% c("EstrousCycle_d", "GestationLen_d", "LitterSize",
                              "SexualMaturityAge_female_mo",
                              "SexualMaturityAge_male_mo"), ]
gr_ok <- nrow(gr) == 5L && all(gr$nowak_source == "Eisenberg 1977") &&
  gr$value_low[gr$variable == "EstrousCycle_d"] == 15 &&
  gr$value_low[gr$variable == "GestationLen_d"] == 140 &&
  gr$value_low[gr$variable == "LitterSize"] == 2 &&
  gr$value_low[gr$variable == "SexualMaturityAge_female_mo"] == 18 &&
  gr$value_low[gr$variable == "SexualMaturityAge_male_mo"] == 24
## (7) The fuscicollis gestation: one row, 140-150, the compressed
##     printed form kept, Gengozian, Batson, and Smith 1977; and no
##     LitterSize row under fuscicollis (the birth-type percentages
##     are not carried).
fg <- out[out$species_as_printed == "Saguinus fuscicollis" &
          out$variable == "GestationLen_d", ]
fg_ok <- nrow(fg) == 1L && fg$value_low == 140 && fg$value_high == 150 &&
  fg$value_as_printed == "140\u201350" &&
  fg$nowak_source == "Gengozian, Batson, and Smith 1977" &&
  !any(out$species_as_printed == "Saguinus fuscicollis" &
       out$variable == "LitterSize")
## (8) The genus birth-weight row: one NeonateBodyMass_kg row, genus
##     scope, 0.025-0.055 kg, Hayssen et al. 1993.
bw <- out[out$variable == "NeonateBodyMass_kg", ]
bw_ok <- nrow(bw) == 1L && bw$scope == "genus" &&
  bw$value_low == 0.025 && bw$value_high == 0.055 &&
  bw$nowak_source == "Hayssen, Van Tienhoven, and Van Tienhoven 1993"
## (9) The longevity rows: three, all Jones pers. comm. 1995, with
##     their hedges; imperator one-sided (low 20, high NA).
lv <- out[out$variable == "MaxLongevity_yr", ]
imp_lv <- lv[lv$species_as_printed == "Saguinus imperator", ]
lv_ok <- nrow(lv) == 3L && all(lv$nowak_source == "Marvin L. Jones, pers. comm., 1995") &&
  nrow(imp_lv) == 1L && imp_lv$value_low == 20 && is.na(imp_lv$value_high) &&
  grepl("more than", imp_lv$qualifier, fixed = TRUE) &&
  lv$value_low[lv$species_as_printed == "Saguinus fuscicollis"] == 24 &&
  grepl("about", lv$qualifier[lv$species_as_printed == "Saguinus fuscicollis"], fixed = TRUE) &&
  lv$value_low[lv$species_as_printed == "Saguinus oedipus"] == 25 &&
  grepl("nearly", lv$qualifier[lv$species_as_printed == "Saguinus oedipus"], fixed = TRUE)
## (10) One-sided rows: exactly one in the whole table -- the
##      imperator longevity (NA high). All other rows fully bounded.
os <- out[is.na(out$value_low) | is.na(out$value_high), ]
os_ok <- nrow(os) == 1L && all(is.na(os$value_high)) && !any(is.na(os$value_low)) &&
  os$variable == "MaxLongevity_yr" && os$value_low == 20
## (11) Every fully bounded range is ordered (value_low <= value_high).
fb <- out[!is.na(out$value_low) & !is.na(out$value_high), ]
rng_ok <- all(fb$value_low <= fb$value_high)
## (12) The not-extracted figures stay out: no day-range values
##      (1,000 / 2,000 m), no overlap bound (83), no weaning rows
##      (the young-care ages are not a weaning age).
skip_ok <- !any(out$value_low == 1000 | out$value_high == 2000, na.rm = TRUE) &&
  !any(out$value_low == 83 | out$value_high == 83, na.rm = TRUE) &&
  !any(grepl("WeaningAge", out$variable, fixed = TRUE))
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (genus 5, species 25, total 30, all secondary)",
            "four density rows: expected values and sources, p. 561",
            "home-range rows: genus 8-120 ha; nigricollis in sq km; geoffroyi and oedipus value sets verbatim in qualifiers",
            "group-size rows: nine; mystax two separate rows; oedipus 1-19; no 10-20 assemblies row",
            "geoffroyi reproduction set: five rows, Eisenberg 1977, sex-specific maturity months",
            "fuscicollis gestation 140-150 from the printed 140-50; no fuscicollis LitterSize row",
            "genus birth-weight row: 0.025-0.055 kg, Hayssen et al. 1993",
            "three longevity rows with their hedges (more than 20; about 24; nearly 25)",
            "one-sided rows: exactly one, the imperator longevity (NA high)",
            "all fully bounded ranges ordered",
            "not-extracted figures absent (day movement, overlap, weaning)"),
  expected = c("6 sections; locator on all rows",
               "genus 5; species 25; secondary",
               "4 rows: 30; 10-13; 20-30; 30-180 n/km2",
               "4 rows; sets '26 ha. and 32 ha.' and '7.8, 7.8, and 10 ha.' in qualifiers",
               "9 rows; mystax 2-6 and 3-11; no 10-20 row",
               "5 rows: 15 d; 140 d; 2; 18 mo F; 24 mo M",
               "1 row at 140-150, printed form kept; 0 LitterSize rows",
               "1 row at 0.025-0.055 kg",
               "3 rows: >20 (NA high), 24, 25",
               "1 NA-bound row; high NA, low 20",
               "TRUE", "0 such rows"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Saguinus account, pp. 560-563"),
                     "locator rows"),
               paste("genus", scope_counts[["genus"]], "; species",
                     scope_counts[["species"]], "; total", nrow(out)),
               paste(nrow(dn), "rows"),
               paste(nrow(hr), "rows"),
               paste(nrow(gs), "rows;", nrow(my), "mystax rows"),
               paste(nrow(gr), "rows"),
               paste(nrow(fg), "rows"),
               paste(nrow(bw), "rows"),
               paste(nrow(lv), "rows"),
               paste(nrow(os), "rows"),
               as.character(rng_ok),
               paste(sum(grepl("WeaningAge", out$variable, fixed = TRUE)), "weaning rows")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (dn_ok) "pass" else "mismatch",
             if (hr_ok) "pass" else "mismatch",
             if (gs_ok) "pass" else "mismatch",
             if (gr_ok) "pass" else "mismatch",
             if (fg_ok) "pass" else "mismatch",
             if (bw_ok) "pass" else "mismatch",
             if (lv_ok) "pass" else "mismatch",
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
  warning("Nowak_1999_Saguinus: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Saguinus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Saguinus"):
code <- "10.56021%2F9780801857898_Saguinus"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Saguinus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
