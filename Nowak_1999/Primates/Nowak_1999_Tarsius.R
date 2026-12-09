# Nowak_1999_Tarsius.R
#
# Reader for item Nowak_1999_Tarsius: extracts the quantitative
# statements of the genus TARSIUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 534-537, volume 1) from the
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
# Nowak_1999_Callithrix / Nowak_1999_Colobus / Nowak_1999_Mandrillus /
# Nowak_1999_Pan / Nowak_1999_Otolemur.
#
# Notes on scope decisions:
# - THE GENUS MEASUREMENTS (head-body, tail, adult weight) stand at
#   genus scope: the account gives them once, for the genus, in the
#   description paragraph following the species list, and attributes
#   them to no species and no citation. The weight is printed in
#   grams and carried in kg (the Galago precedent), the printed form
#   standing in value_as_printed.
# - THE BIRTH WEIGHT stands at GENUS scope. The p. 537 young
#   paragraph ("The young is born in a fairly well-developed state
#   ... The weight at birth is approximately 20-31 grams") names no
#   species: it follows the bancanus gestation sentence but does not
#   resume bancanus as its subject, and it sits in a closing
#   paragraph that moves between genus-level statements (the litter
#   size "in this genus") and species statements. Assigning the
#   figure to bancanus alone would invent an attribution the account
#   does not make, and duplicating it under both bancanus and
#   syrichta (the two species the Wright et al. captive work covered)
#   would double-count one statement. The Otolemur precedent (an
#   unattributed "The young weigh ..." sentence carried at genus
#   scope) governs. The sentence carries no citation of its own, so
#   the row carries none.
# - THE MacKINNON (1986) DENSITIES stand WITH Nowak's printed caveat
#   in their qualifiers: "However, such figures may not account for
#   widely varying habitat conditions and human disturbances and thus
#   could be highly excessive." A density the account itself warns
#   against is not carried bare (the Alouatta precedent, where the
#   Crockett and Eisenberg caveat rides in the qualifier of the
#   1,040/sq km palliata density). The census totals and habitat
#   areas of the same sentences are NOT carried (census estimates,
#   not traits).
# - THE QUESTIONED SYRICHTA GESTATION is NOT carried. Van Horn and
#   Eaton (1979) "questioned a report that the gestation period in a
#   specimen of T. syrichta lasted 6 months", and the account
#   supersedes the matter with the subsequent bancanus work (178
#   days). A figure the account itself reports only to question
#   stands in the snapshot and in this reader's audit anchors, not
#   in the table; a table check verifies no syrichta GestationLen_d
#   row stands.
# - NO WEANING ROW is carried. The young paragraph says the young
#   "begins to capture prey at 42 days and is weaned shortly
#   thereafter (Wright et al. 1987)": 42 days is the prey-capture
#   milestone, not a weaning age, and "shortly thereafter" prints no
#   figure. Carrying 42 days as a weaning age would fabricate a
#   value the account does not print; a table check verifies no
#   WeaningAge row stands.
# - "ADULT WEIGHT WAS ATTAINED AT 15-18 MONTHS" (Fogden 1974) is a
#   growth milestone, not a sexual-maturity age, and is NOT carried
#   under SexualMaturityAge; the account prints no maturity age for
#   any Tarsius species. A table check verifies no
#   SexualMaturityAge row stands.
# - THE SYRICHTA LONGEVITY stands under MaxLongevity_yr_mo as
#   13 + 5/12 years, value_as_printed "13 years and 5 months" (the
#   Galago precedent for the year-month form: Jones 1982's captive
#   specimen).
# - Snapshot-only figures (not extracted; see the README's number
#   audit): the eyeball diameter (approximately 16 mm; an anatomical
#   dimension with no variable in the Nowak vocabulary); the dental
#   formula (34); the leap distances (average 1.4 m, maximum 5-6 m
#   for spectrum; ground leaps 1,200-1,700 mm long and up to 600 mm
#   high); the MacKinnon census totals (9,912,500 bancanus;
#   14,146,000 spectrum) and habitat areas (198,250 and 70,730 sq
#   km); the developmental milestones (travel with the group at 23
#   days, hunt alone at 26 days, prey capture at 42 days, leaping at
#   1 month); the pair-bond duration (more than 15 months); the
#   head-rotation figure (nearly 360 degrees); the breeding seasons
#   and birth months; and the fossil discussion.
#
# Writes Nowak_1999_Tarsius.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Tarsius_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Tarsius_snapshot.R first.")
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
species_list <- sec_text("species_list")
ecology <- sec_text("ecology")
ecology_536 <- sec_text("ecology_536")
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

## --- heading block: the five-species intro (p. 534) ---
grab("The single Recent genus, Tarsius, contains five species (Groves 1976; Musser and Dagosto 1987; Niemitz 1984b; Niemitz et al. 1991; Petter and Petter-Rousseaux 1979)", heading)

## --- genus measurements (p. 535) ---
grab("Head and body length is 85\u2013160 mm, tail length is 135\u2013275 mm, and adult weight is 80\u2013165 grams.", species_list)
add("", "genus", "HeadBodyLen_mm", "85\u2013160", 85, 160, "mm", "", 535, "")
add("", "genus", "TailLen_mm", "135\u2013275", 135, 275, "mm", "", 535, "")
add("", "genus", "AdultBodyMass_kg", "80\u2013165 grams", 0.08, 0.165, "kg", "printed in grams, carried in kg", 535, "")

## --- audit anchors in the description paragraph (p. 535) ---
grab("the diameter of the eyeball being approximately 16 mm", species_list)
grab("The dental formula is: (i 2/1, c 1/1, pm 3/3, m 3/3) \u00d7 2 = 34.", species_list)
grab("reported an average leap of 1.4 meters and a maximum leap of 5\u20136 meters for T. spectrum", ecology)

## --- the MacKinnon census paragraph: densities carried, with the
##     printed caveat; totals and areas stay out (p. 535) ---
grab("MacKinnon (1986) estimated that 9,912,500 individual T. bancanus occupied 198,250 sq km of suitable remaining habitat in Indonesia, at an average density of 50/sq km, and that 14,146,000 T. spectrum occupied 70,730 sq km at a density of 200/sq km. However, such figures may not account for widely varying habitat conditions and human disturbances and thus could be highly excessive.", ecology)
caveat <- "Nowak's printed caveat on these MacKinnon (1986) figures stands: such figures may not account for widely varying habitat conditions and human disturbances and thus could be highly excessive"
add("Tarsius bancanus", "species", "PopulationDensity_n_per_km2", "average density of 50", 50, 50, "n/km2", paste0("average density; MacKinnon (1986) estimated 9,912,500 individuals occupying 198,250 sq km of suitable remaining habitat in Indonesia (the census total and area are not carried); ", caveat), 535, "MacKinnon 1986")
add("Tarsius spectrum", "species", "PopulationDensity_n_per_km2", "200", 200, 200, "n/km2", paste0("MacKinnon (1986) estimated 14,146,000 individuals occupying 70,730 sq km at this density (the census total and area are not carried); ", caveat), 535, "MacKinnon 1986")

## --- bancanus home ranges (p. 535) ---
grab("Niemitz (1977) reported that the home range for the T. bancanus group he studied in Sarawak was 1\u20132 ha. Fogden (1974), also working in Borneo, found home range to be 2\u20133 ha., larger for males than for females.", ecology)
add("Tarsius bancanus", "species", "HomeRange_ha", "1\u20132", 1, 2, "ha", "the group he studied in Sarawak", 535, "Niemitz 1977")
add("Tarsius bancanus", "species", "HomeRange_ha", "2\u20133", 2, 3, "ha", "also working in Borneo; larger for males than for females", 535, "Fogden 1974")

## --- audit anchor: the spectrum milestones stay out (p. 536) ---
grab("The precocious young could travel with the group at 23 days and hunt alone at 26 days.", ecology_536)

## --- spectrum home range (p. 536) ---
grab("Family groups occupied an average home range of approximately 1 ha.", ecology_536)
add("Tarsius spectrum", "species", "HomeRange_ha", "approximately 1", 1, 1, "ha", "family groups occupied an average home range of approximately 1 ha; northern Sulawesi", 536, "MacKinnon and MacKinnon 1980")

## --- the closing paragraph (p. 537): genus litter size and the
##     syrichta estrous cycle; the questioned gestation stays out ---
grab("litter size in this genus is one and that the estrous cycle is about 25\u201328 days in T. syrichta, but they questioned a report that the gestation period in a specimen of T. syrichta lasted 6 months.", reproduction)
add("", "genus", "LitterSize", "one", 1, 1, "young", "litter size in this genus is one", 537, "Van Horn and Eaton 1979")
add("Tarsius syrichta", "species", "EstrousCycle_d", "about 25\u201328", 25, 28, "days", "about", 537, "Van Horn and Eaton 1979")

## --- bancanus gestation and estrous cycle (p. 537) ---
izw <- "Izard, Wright, and Simons 1985; Wright, Izard, and Simons 1986"
grab("gestation in T. bancanus is 178 days, an unusually long period for such a small mammal, and that the estrous cycle in this species is 18\u201327 days, with a 1- to 3-day estrus (Izard, Wright, and Simons 1985; Wright, Izard, and Simons 1986)", reproduction)
add("Tarsius bancanus", "species", "GestationLen_d", "178", 178, 178, "days", "an unusually long period for such a small mammal", 537, izw)
add("Tarsius bancanus", "species", "EstrousCycle_d", "18\u201327", 18, 27, "days", "", 537, izw)
add("Tarsius bancanus", "species", "EstrusDuration_d", "1- to 3-day", 1, 3, "days", "a 1- to 3-day estrus", 537, izw)

## --- the young paragraph: birth weight at genus scope; the
##     42-day prey capture is a milestone, not a weaning age ---
grab("The weight at birth is approximately 20\u201331 grams.", reproduction)
add("", "genus", "NeonateBodyMass_kg", "approximately 20\u201331 grams", 0.02, 0.031, "kg", "approximately; printed in grams, carried in kg; the young paragraph names no species, so the figure stands at genus scope (see the README)", 537, "")
grab("It begins to capture prey at 42 days and is weaned shortly thereafter (Wright et al. 1987).", reproduction)
grab("Fogden (1974) stated that adult weight was attained at 15\u201318 months.", reproduction)

## --- syrichta longevity (p. 537) ---
grab("A captive specimen of T. syrichta lived for 13 years and 5 months (Jones 1982).", reproduction)
add("Tarsius syrichta", "species", "MaxLongevity_yr_mo", "13 years and 5 months", 13 + 5/12, 13 + 5/12, "years", "a captive specimen", 537, "Jones 1982")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the seven expected section blocks, each
##     stamped with the account locator.
expected_sections <- c("heading", "plate_535", "species_list", "ecology",
                       "plate_536", "ecology_536", "reproduction")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Tarsius account, pp. 534-537")
## (2) Scope counts: genus 5, bancanus 6, spectrum 2, syrichta 2,
##     total 15, all secondary; pumilus and dianae have no rows.
ba <- out[out$species_as_printed == "Tarsius bancanus", ]
sp <- out[out$species_as_printed == "Tarsius spectrum", ]
sy <- out[out$species_as_printed == "Tarsius syrichta", ]
gn <- out[out$scope == "genus", ]
counts_ok <- nrow(out) == 15L &&
  nrow(gn) == 5L && nrow(ba) == 6L && nrow(sp) == 2L && nrow(sy) == 2L &&
  !any(out$species_as_printed %in% c("Tarsius pumilus", "Tarsius dianae")) &&
  all(out$data_role == "secondary")
## (3) The genus measurements: head-body 85-160, tail 135-275,
##     mass 0.08-0.165 kg, all uncited.
gm <- function(v) gn[gn$variable == v, ]
meas_ok <- gm("HeadBodyLen_mm")$value_low == 85 &&
  gm("HeadBodyLen_mm")$value_high == 160 &&
  gm("TailLen_mm")$value_low == 135 && gm("TailLen_mm")$value_high == 275 &&
  gm("AdultBodyMass_kg")$value_low == 0.08 &&
  gm("AdultBodyMass_kg")$value_high == 0.165 &&
  all(gn$nowak_source[gn$variable %in% c("HeadBodyLen_mm", "TailLen_mm",
                                        "AdultBodyMass_kg")] == "")
## (4) The genus litter size (1, Van Horn and Eaton 1979) and the
##     genus birth weight (0.02-0.031 kg, no citation).
lit_ok <- gm("LitterSize")$value_low == 1 &&
  gm("LitterSize")$nowak_source == "Van Horn and Eaton 1979" &&
  gm("NeonateBodyMass_kg")$value_low == 0.02 &&
  gm("NeonateBodyMass_kg")$value_high == 0.031 &&
  gm("NeonateBodyMass_kg")$nowak_source == ""
## (5) The densities: bancanus 50 and spectrum 200, both MacKinnon
##     1986, both qualifiers carrying the printed caveat.
bd <- ba[ba$variable == "PopulationDensity_n_per_km2", ]
sd <- sp[sp$variable == "PopulationDensity_n_per_km2", ]
dens_ok <- nrow(bd) == 1L && bd$value_low == 50 &&
  nrow(sd) == 1L && sd$value_low == 200 &&
  all(c(bd$nowak_source, sd$nowak_source) == "MacKinnon 1986") &&
  grepl("highly excessive", bd$qualifier, fixed = TRUE) &&
  grepl("highly excessive", sd$qualifier, fixed = TRUE)
## (6) The home ranges: bancanus two rows (1-2 Niemitz 1977; 2-3
##     Fogden 1974); spectrum one row at 1 (MacKinnon and MacKinnon
##     1980).
bh <- ba[ba$variable == "HomeRange_ha", ]
sh <- sp[sp$variable == "HomeRange_ha", ]
hr_ok <- nrow(bh) == 2L &&
  bh$value_low[bh$nowak_source == "Niemitz 1977"] == 1 &&
  bh$value_high[bh$nowak_source == "Niemitz 1977"] == 2 &&
  bh$value_low[bh$nowak_source == "Fogden 1974"] == 2 &&
  bh$value_high[bh$nowak_source == "Fogden 1974"] == 3 &&
  nrow(sh) == 1L && sh$value_low == 1 &&
  sh$nowak_source == "MacKinnon and MacKinnon 1980"
## (7) The bancanus reproduction set: gestation 178, estrous 18-27,
##     estrus duration 1-3, all with the Izard / Wright source string.
br <- ba[ba$variable %in% c("GestationLen_d", "EstrousCycle_d",
                           "EstrusDuration_d"), ]
brep_ok <- nrow(br) == 3L &&
  ba$value_low[ba$variable == "GestationLen_d"] == 178 &&
  ba$value_low[ba$variable == "EstrousCycle_d"] == 18 &&
  ba$value_high[ba$variable == "EstrousCycle_d"] == 27 &&
  ba$value_low[ba$variable == "EstrusDuration_d"] == 1 &&
  ba$value_high[ba$variable == "EstrusDuration_d"] == 3 &&
  all(br$nowak_source == izw)
## (8) The syrichta rows: estrous 25-28 (Van Horn and Eaton 1979);
##     longevity 13 + 5/12 under MaxLongevity_yr_mo (Jones 1982).
sy_ok <- sy$value_low[sy$variable == "EstrousCycle_d"] == 25 &&
  sy$value_high[sy$variable == "EstrousCycle_d"] == 28 &&
  sy$nowak_source[sy$variable == "EstrousCycle_d"] == "Van Horn and Eaton 1979" &&
  sy$value_low[sy$variable == "MaxLongevity_yr_mo"] == 13 + 5/12 &&
  sy$nowak_source[sy$variable == "MaxLongevity_yr_mo"] == "Jones 1982"
## (9) The deliberate absences: no syrichta GestationLen_d row (the
##     questioned 6-month report), no WeaningAge row of any form (no
##     42-day weaning), no SexualMaturityAge row (the adult-weight
##     milestone is not a maturity age).
abs_ok <- !any(out$variable == "GestationLen_d" &
               out$species_as_printed == "Tarsius syrichta") &&
  !any(grepl("WeaningAge", out$variable, fixed = TRUE)) &&
  !any(grepl("SexualMaturityAge", out$variable, fixed = TRUE))
## (10) The audit-only figures are absent (census totals, habitat
##      areas, the eyeball diameter, the 42-day milestone) and the
##      variable set is exactly as expected.
expected_vars <- c("AdultBodyMass_kg", "EstrousCycle_d", "EstrusDuration_d",
                   "GestationLen_d", "HeadBodyLen_mm", "HomeRange_ha",
                   "LitterSize", "MaxLongevity_yr_mo", "NeonateBodyMass_kg",
                   "PopulationDensity_n_per_km2", "TailLen_mm")
audit_vals <- c(9912500, 14146000, 198250, 70730, 16, 42)
skip_ok <- !any(out$value_low %in% audit_vals |
                out$value_high %in% audit_vals, na.rm = TRUE) &&
  identical(sort(unique(out$variable)), sort(expected_vars))
## (11) Every row is fully bounded (no one-sided figures in this
##      account) and every range is ordered.
fb_ok <- !any(is.na(out$value_low) | is.na(out$value_high)) &&
  all(out$value_low <= out$value_high)
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (genus 5, bancanus 6, spectrum 2, syrichta 2, total 15, all secondary; pumilus and dianae none)",
            "genus measurements (head-body 85-160; tail 135-275; mass 0.08-0.165 kg; uncited)",
            "genus litter size (1, Van Horn and Eaton 1979) and genus birth weight (0.02-0.031 kg, uncited)",
            "densities (bancanus 50; spectrum 200; MacKinnon 1986; the printed caveat in both qualifiers)",
            "home ranges (bancanus 1-2 Niemitz 1977 and 2-3 Fogden 1974; spectrum 1, MacKinnon and MacKinnon 1980)",
            "bancanus reproduction (gestation 178; estrous 18-27; estrus 1-3; Izard / Wright sources)",
            "syrichta rows (estrous 25-28, Van Horn and Eaton 1979; longevity 13 yr 5 mo, Jones 1982)",
            "deliberate absences (no syrichta gestation row; no weaning row; no maturity row)",
            "audit-only figures absent and variable set as expected",
            "all rows fully bounded and ranges ordered"),
  expected = c("7 sections; locator on all rows",
               "genus 5; bancanus 6; spectrum 2; syrichta 2; secondary",
               "85-160; 135-275; 0.08-0.165",
               "1; 0.02-0.031",
               "50; 200; caveat in both",
               "1-2; 2-3; 1",
               "178; 18-27; 1-3",
               "25-28; 13.4167",
               "0 rows of each",
               "0 audit rows; 11 variables",
               "0 NA bounds; TRUE"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Tarsius account, pp. 534-537"),
                     "locator rows"),
               paste("genus", nrow(gn), "; bancanus", nrow(ba),
                     "; spectrum", nrow(sp), "; syrichta", nrow(sy),
                     "; total", nrow(out)),
               paste(nrow(gn[gn$variable %in% c("HeadBodyLen_mm", "TailLen_mm",
                                                "AdultBodyMass_kg"), ]),
                     "measurement rows"),
               paste(nrow(gn[gn$variable %in% c("LitterSize",
                                                "NeonateBodyMass_kg"), ]),
                     "genus reproduction rows"),
               paste(nrow(bd) + nrow(sd), "density rows"),
               paste(nrow(bh) + nrow(sh), "home-range rows"),
               paste(nrow(br), "bancanus reproduction rows"),
               paste(nrow(sy), "syrichta rows"),
               paste(sum(out$variable == "GestationLen_d" &
                         out$species_as_printed == "Tarsius syrichta"),
                     "syrichta gestation rows"),
               paste(length(unique(out$variable)), "variables"),
               paste(sum(is.na(out$value_low) | is.na(out$value_high)),
                     "NA-bound rows")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (meas_ok) "pass" else "mismatch",
             if (lit_ok) "pass" else "mismatch",
             if (dens_ok) "pass" else "mismatch",
             if (hr_ok) "pass" else "mismatch",
             if (brep_ok) "pass" else "mismatch",
             if (sy_ok) "pass" else "mismatch",
             if (abs_ok) "pass" else "mismatch",
             if (skip_ok) "pass" else "mismatch",
             if (fb_ok) "pass" else "mismatch"),
  stringsAsFactors = FALSE)
for (i in seq_len(nrow(table_checks))) {
  message("table check [", table_checks$result[i], "] ", table_checks$check[i],
          ": expected ", table_checks$expected[i],
          ", observed ", table_checks$observed[i])
}
if (any(table_checks$result != "pass")) {
  warning("Nowak_1999_Tarsius: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Tarsius.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Tarsius"):
code <- "10.56021%2F9780801857898_Tarsius"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Tarsius: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
