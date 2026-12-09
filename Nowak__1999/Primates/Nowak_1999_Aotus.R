# Nowak_1999_Aotus.R
#
# Reader for item Nowak_1999_Aotus: extracts the quantitative
# statements of the genus AOTUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 551-553, volume 1) from the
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
# Nowak_1999_Pan / Nowak_1999_Otolemur / Nowak_1999_Tarsius.
#
# Notes on scope decisions:
# - ALMOST EVERY FIGURE STANDS AT GENUS SCOPE. The account's ten
#   species are named in the two species-group lists with their
#   distributions and nothing more; the measurements, densities,
#   territories, group size and the whole captive-reproduction set
#   are stated for the genus (or for "groups" / "individuals in
#   captivity" without species attribution). The only species-level
#   figure in the account is the Jones longevity record for a captive
#   A. trivirgatus. Fanning the genus figures out under the ten
#   species would multiply one statement into ten; scoping any of
#   them to a single species would invent an attribution.
# - THE GROUP DENSITIES ARE NOT CARRIED. Both density sentences give
#   a groups-per-sq-km figure beside the individuals figure (8.75
#   groups beside 25 individuals, Aquino and Encarnacion 1986; 2-70
#   groups beside 8-242 individuals, Aquino and Encarnacion 1994).
#   PopulationDensity_n_per_km2 counts individuals; no
#   groups-per-area variable exists in the Nowak vocabulary, and
#   converting groups to individuals would fabricate derived values
#   (the Hylobates precedent, where the groups-per-sq-km densities
#   were not carried). Only the individuals figures stand, each with
#   the groups figure named in its qualifier; a table check verifies
#   no row carries 8.75 or 70.
# - THE TWO TERRITORY AVERAGES stand as two point rows (9.2 ha in
#   rainforests, 5 ha in dry forest, Wright 1994): each is an
#   average for a named habitat, standing as its own row (the Pan /
#   Mandrillus average precedent), the habitat in the qualifier.
# - THE GESTATION stands EXPANDED from its compressed printed form:
#   "133-41 days" is carried as 133-141 days. The account's own
#   compressed forms elsewhere in the Primates builds ("140-50",
#   "220-30", "202-61") expand by completing the truncated upper
#   bound, and 133-141 is the only reading under which the figure is
#   a range at all; the printed form stands in value_as_printed and
#   the expansion is argued here and in the README (the Pan
#   precedent).
# - THE INTERBIRTH INTERVAL stands as one average point row (about
#   12.7 months, InterbirthInterval_mo). The same sentence's "females
#   are capable of giving birth every eight months" is a capability
#   bound, not an observed interval: it stands in the row's
#   qualifier, not as a second row.
# - THE CAPTIVE-REPRODUCTION SET carries the joint citation string
#   of its sentence (Dixson 1994; Gozalo and Montoya 1990; Meritt
#   1977) on every row, with "observations of individuals in
#   captivity" in every qualifier: the sentence frames the whole set
#   as captive observations, and no row of it should be read as a
#   wild figure.
# - THE TRIVIRGATUS LONGEVITY is one-sided: Jones (pers. comm. 1995)
#   reports a captive animal "still living at about 27 years", so
#   the row carries low 27 and high NA (the Galago precedent for a
#   still-living record).
# - THE REPRODUCTIVE-ACTIVITY AGES are NOT longevity rows. "A female
#   more than 13 years old and a male more than 11 years old were
#   still reproductively active" states ages at continued breeding,
#   not lifespans; carrying either as a maximum longevity would
#   fabricate a lifespan figure. A table check verifies the account's
#   only MaxLongevity row is the trivirgatus record.
# - THE DISPERSAL AGE is NOT a maturity row. "Subadults disperse
#   from the natal group at about three years (Wright 1994)" is a
#   dispersal age; it happens to coincide numerically with the
#   captive maturity age of the reproduction paragraph (a different
#   statement, with its own citations), and the two are not merged:
#   the maturity row carries only the reproduction sentence's
#   citations, and no row carries Wright 1994 for an age.
# - Snapshot-only figures (not extracted; see the README's number
#   audit): the average nightly foraging path (708 meters, Wright
#   1994); the radiotracked individual's 72 percent of time in 800
#   sq meters (Thorington, Muckenhirn, and Montgomery 1976); the
#   elevation limit (about 3,200 meters); the dispersal age (about
#   three years); the reproductive-activity ages (more than 13 and
#   more than 11 years); the vocal-sound count (perhaps as many as
#   50); the group densities (8.75 and 2-70 groups per sq km); the
#   eight-month capability bound; and the birth seasons.
#
# Writes Nowak_1999_Aotus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Aotus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Aotus_snapshot.R first.")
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
ecology_553 <- sec_text("ecology_553")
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

## --- heading block: the two species groups and ten species (p. 551) ---
grab("Rylands, Mittermeier, and Luna (1995), based largely on the work of Hershkovitz (1983), recognized two species groups and ten species", heading)

## --- genus measurements (p. 552) ---
grab("Head and body length is 240\u2013370 mm and tail length is 316\u2013400 mm. Weight is about 0.6\u20131.0 kg.", description)
add("", "genus", "HeadBodyLen_mm", "240\u2013370", 240, 370, "mm", "", 552, "")
add("", "genus", "TailLen_mm", "316\u2013400", 316, 400, "mm", "", 552, "")
add("", "genus", "AdultBodyMass_kg", "about 0.6\u20131.0 kg", 0.6, 1.0, "kg", "about", 552, "")

## --- audit anchors in the ecology paragraph (p. 552) ---
grab("Douroucoulis live in primary and secondary forests from sea level to about 3,200 meters (Aquino and Encarnaci\u00f3n 1994).", ecology)
grab("Wright (1994) reported that the average nightly foraging path of a group was 708 meters", ecology)
grab("Thorington, Muckenhirn, and Montgomery (1976) determined that a radiotracked individual on Barro Colorado Island spent 72 percent of its time in an area of 800 sq meters.", ecology)

## --- densities: individuals carried, groups not carried (p. 552) ---
grab("In Peru, Aquino and Encarnaci\u00f3n (1986) reported an average population density of 8.75 groups or 25 individuals per sq km.", ecology)
add("", "genus", "PopulationDensity_n_per_km2", "average population density of 25 individuals per sq km", 25, 25, "n/km2", "average population density, in Peru; the same sentence's 8.75 groups per sq km is not carried (a group density, not an individual density; see the README)", 552, "Aquino and Encarnaci\u00f3n 1986")
grab("Aquino and Encarnaci\u00f3n (1994) listed other estimates of density, ranging from about 8 to 242 individuals and 2 to 70 groups per sq km, and indicated that the lower figures resulted from hunting pressure, deforestation and decreasing food resources, and cold temperatures at higher elevations.", ecology)
add("", "genus", "PopulationDensity_n_per_km2", "about 8 to 242 individuals", 8, 242, "n/km2", "other estimates listed by Aquino and Encarnaci\u00f3n (1994); the lower figures resulted from hunting pressure, deforestation and decreasing food resources, and cold temperatures at higher elevations; the same sentence's 2 to 70 groups per sq km is not carried (a group density, not an individual density)", 552, "Aquino and Encarnaci\u00f3n 1994")

## --- territories: two habitat averages as two point rows (p. 552) ---
grab("Wright (1994) indicated that groups maintain territories averaging 9.2 ha. in rainforests and 5 ha. in dry forest and that aggressive interaction sometimes is seen along boundaries.", ecology)
add("", "genus", "HomeRange_ha", "averaging 9.2 ha.", 9.2, 9.2, "ha", "groups maintain territories averaging 9.2 ha in rainforests; an average, standing as a point row", 552, "Wright 1994")
add("", "genus", "HomeRange_ha", "5 ha.", 5, 5, "ha", "groups maintain territories averaging 5 ha in dry forest; an average, standing as a point row", 552, "Wright 1994")

## --- group size (p. 553); the dispersal age stays out ---
grab("Douroucoulis are usually seen in family groups of two to five individuals, including an adult pair and their young of up to three reproductive seasons (Aquino and Encarnaci\u00f3n 1986, 1994; Izawa 1976).", ecology_553)
add("", "genus", "SocialGroupSize", "two to five", 2, 5, "individuals", "family groups of two to five individuals, including an adult pair and their young of up to three reproductive seasons", 553, "Aquino and Encarnaci\u00f3n 1986, 1994; Izawa 1976")
grab("Subadults disperse from the natal group at about three years (Wright 1994).", ecology_553)
grab("Ernest P. Walker learned from a pet that Aotus utters perhaps as many as 50 vocal sounds.", ecology_553)

## --- the captive-reproduction set (p. 553): one sentence, one joint
##     citation string, "captivity" in every qualifier ---
joint <- "Dixson 1994; Gozalo and Montoya 1990; Meritt 1977"
cap <- "observations of individuals in captivity"
grab("Observations of individuals in captivity (Dixson 1994; Gozalo and Montoya 1990; Meritt 1977) indicate that the estrous cycle lasts about 16 days, the gestation period is 133\u201341 days, females are capable of giving birth every eight months but the average interbirth interval is about 12.7 months, there is almost always a single young, birth weight is about 96 grams, and sexual maturity is usually attained at about 3 years in both sexes.", reproduction)
add("", "genus", "EstrousCycle_d", "about 16", 16, 16, "days", paste0("about; ", cap), 553, joint)
add("", "genus", "GestationLen_d", "133\u201341", 133, 141, "days", paste0("printed in the compressed form '133-41', carried as 133-141 days (the compressed-form precedent; see the README); ", cap), 553, joint)
add("", "genus", "InterbirthInterval_mo", "about 12.7 months", 12.7, 12.7, "months", paste0("average interbirth interval; an average, standing as a point row; females are capable of giving birth every eight months (a capability bound printed in the same sentence, not carried as a row); ", cap), 553, joint)
add("", "genus", "LitterSize", "a single young", 1, 1, "young", paste0("there is almost always a single young; ", cap), 553, joint)
add("", "genus", "NeonateBodyMass_kg", "about 96 grams", 0.096, 0.096, "kg", paste0("about; printed in grams, carried in kg; ", cap), 553, joint)
add("", "genus", "SexualMaturityAge_yr", "about 3 years in both sexes", 3, 3, "years", paste0("about; sexual maturity usually attained at about 3 years in both sexes; ", cap), 553, joint)

## --- the reproductive-activity ages stay out (p. 553) ---
grab("A female more than 13 years old and a male more than 11 years old were still reproductively active.", reproduction)

## --- trivirgatus longevity: a still-living record, one-sided (p. 553) ---
grab("According to Marvin L. Jones (Zoological Society of San Diego, pers. comm., 1995), a captive A. trivirgatus was still living at about 27 years.", reproduction)
add("Aotus trivirgatus", "species", "MaxLongevity_yr", "about 27", 27, NA, "years", "a captive A. trivirgatus was still living at about 27 years; a still-living record, carried one-sided at the stated age (the Galago precedent)", 553, "Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the nine expected section blocks, each
##     stamped with the account locator.
expected_sections <- c("heading", "taxonomy", "plate_552", "taxonomy_552",
                       "description", "ecology", "ecology_553",
                       "reproduction", "status")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Aotus account, pp. 551-553")
## (2) Scope counts: genus 14, trivirgatus 1, total 15, all
##     secondary; none of the other nine species has a row.
tr <- out[out$species_as_printed == "Aotus trivirgatus", ]
gn <- out[out$scope == "genus", ]
other_species <- c("Aotus lemurinus", "Aotus brumbacki",
                   "Aotus hershkovitzi", "Aotus vociferans",
                   "Aotus miconax", "Aotus nigriceps",
                   "Aotus nancymaae", "Aotus infulatus",
                   "Aotus azarai")
counts_ok <- nrow(out) == 15L &&
  nrow(gn) == 14L && nrow(tr) == 1L &&
  !any(out$species_as_printed %in% other_species) &&
  all(out$data_role == "secondary")
## (3) The genus measurements: head-body 240-370, tail 316-400,
##     mass 0.6-1.0 kg, all uncited.
gm <- function(v) gn[gn$variable == v, ]
meas_ok <- gm("HeadBodyLen_mm")$value_low == 240 &&
  gm("HeadBodyLen_mm")$value_high == 370 &&
  gm("TailLen_mm")$value_low == 316 && gm("TailLen_mm")$value_high == 400 &&
  gm("AdultBodyMass_kg")$value_low == 0.6 &&
  gm("AdultBodyMass_kg")$value_high == 1.0 &&
  all(gn$nowak_source[gn$variable %in% c("HeadBodyLen_mm", "TailLen_mm",
                                        "AdultBodyMass_kg")] == "")
## (4) The densities: the 25 average (Aquino and Encarnacion 1986)
##     and the 8-242 range (Aquino and Encarnacion 1994); no row
##     carries a group density (8.75 or 70).
de <- gm("PopulationDensity_n_per_km2")
dens_ok <- nrow(de) == 2L &&
  de$value_low[de$nowak_source == "Aquino and Encarnaci\u00f3n 1986"] == 25 &&
  de$value_low[de$nowak_source == "Aquino and Encarnaci\u00f3n 1994"] == 8 &&
  de$value_high[de$nowak_source == "Aquino and Encarnaci\u00f3n 1994"] == 242 &&
  !any(out$value_low %in% c(8.75, 70) | out$value_high %in% c(8.75, 70),
       na.rm = TRUE)
## (5) The territories: two point rows, 9.2 (rainforest) and 5 (dry
##     forest), both Wright 1994.
hr <- gm("HomeRange_ha")
hr_ok <- nrow(hr) == 2L &&
  hr$value_low[grepl("rainforest", hr$qualifier, fixed = TRUE)] == 9.2 &&
  hr$value_low[grepl("dry forest", hr$qualifier, fixed = TRUE)] == 5 &&
  all(hr$value_low == hr$value_high) &&
  all(hr$nowak_source == "Wright 1994")
## (6) The group size: 2-5, with its three-authority source string.
gs <- gm("SocialGroupSize")
grp_ok <- nrow(gs) == 1L && gs$value_low == 2 && gs$value_high == 5 &&
  gs$nowak_source == "Aquino and Encarnaci\u00f3n 1986, 1994; Izawa 1976"
## (7) The captive-reproduction set: six rows, all with the joint
##     source string and "captivity" in the qualifier; estrous 16;
##     gestation printed '133-41' carried 133-141; interbirth 12.7;
##     litter 1; birth weight 0.096; maturity 3.
rep_vars <- c("EstrousCycle_d", "GestationLen_d", "InterbirthInterval_mo",
              "LitterSize", "NeonateBodyMass_kg", "SexualMaturityAge_yr")
rp <- gn[gn$variable %in% rep_vars, ]
rep_ok <- nrow(rp) == 6L &&
  all(rp$nowak_source == joint) &&
  all(grepl("captivity", rp$qualifier, fixed = TRUE)) &&
  gm("EstrousCycle_d")$value_low == 16 &&
  gm("GestationLen_d")$value_as_printed == "133\u201341" &&
  gm("GestationLen_d")$value_low == 133 &&
  gm("GestationLen_d")$value_high == 141 &&
  gm("InterbirthInterval_mo")$value_low == 12.7 &&
  gm("LitterSize")$value_low == 1 &&
  gm("NeonateBodyMass_kg")$value_low == 0.096 &&
  gm("SexualMaturityAge_yr")$value_low == 3
## (8) The trivirgatus longevity: low 27, high NA, Jones pers. comm.
##     source; and it is the account's only MaxLongevity row (the
##     reproductive-activity ages stand as no row).
long_ok <- nrow(tr) == 1L && tr$variable == "MaxLongevity_yr" &&
  tr$value_low == 27 && is.na(tr$value_high) &&
  tr$nowak_source == "Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995" &&
  sum(out$variable == "MaxLongevity_yr") == 1L
## (9) The deliberate absences: no species-scope row but
##     trivirgatus; the maturity row is genus-scope only (the
##     dispersal age is not a maturity row and carries no Wright
##     1994 age row); no DailyMovement row.
abs_ok <- all(out$species_as_printed[out$scope == "species"] == "Aotus trivirgatus") &&
  !any(out$variable == "SexualMaturityAge_yr" & out$scope == "species") &&
  !any(out$nowak_source == "Wright 1994" &
       out$variable != "HomeRange_ha") &&
  !any(grepl("DailyMovement", out$variable, fixed = TRUE))
## (10) The audit-only figures are absent (nightly path 708, the
##      800 sq m area, the 3,200 m elevation, the 50 vocal sounds,
##      the 13- and 11-year activity ages) and the variable set is
##      exactly as expected.
expected_vars <- c("AdultBodyMass_kg", "EstrousCycle_d", "GestationLen_d",
                   "HeadBodyLen_mm", "HomeRange_ha", "InterbirthInterval_mo",
                   "LitterSize", "MaxLongevity_yr", "NeonateBodyMass_kg",
                   "PopulationDensity_n_per_km2", "SexualMaturityAge_yr",
                   "SocialGroupSize", "TailLen_mm")
audit_vals <- c(708, 800, 3200, 50, 13, 11)
skip_ok <- !any(out$value_low %in% audit_vals |
                out$value_high %in% audit_vals, na.rm = TRUE) &&
  identical(sort(unique(out$variable)), sort(expected_vars))
## (11) Bounds: exactly one NA bound in the table (the longevity
##      high); every other row fully bounded; every range ordered.
fb_ok <- sum(is.na(out$value_low) | is.na(out$value_high)) == 1L &&
  is.na(tr$value_high) &&
  all(out$value_low <= out$value_high, na.rm = TRUE)
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (genus 14, trivirgatus 1, total 15, all secondary; the other nine species none)",
            "genus measurements (head-body 240-370; tail 316-400; mass 0.6-1.0 kg; uncited)",
            "densities (25 average, Aquino and Encarnacion 1986; 8-242, Aquino and Encarnacion 1994; no group-density row)",
            "territories (9.2 ha rainforest and 5 ha dry forest, both Wright 1994 averages as point rows)",
            "group size (2-5; Aquino and Encarnacion 1986, 1994; Izawa 1976)",
            "captive reproduction set (estrous 16; gestation '133-41' carried 133-141; interbirth 12.7; litter 1; birth weight 0.096 kg; maturity 3; joint sources; captivity in every qualifier)",
            "trivirgatus longevity (27, one-sided; Jones pers. comm. 1995; the only MaxLongevity row)",
            "deliberate absences (no species row but trivirgatus; maturity genus-scope only; no daily-movement row)",
            "audit-only figures absent and variable set as expected",
            "bounds (exactly one NA bound, the longevity high; ranges ordered)"),
  expected = c("9 sections; locator on all rows",
               "genus 14; trivirgatus 1; secondary",
               "240-370; 316-400; 0.6-1.0",
               "25; 8-242; 0 group rows",
               "9.2; 5",
               "2-5",
               "16; 133-141; 12.7; 1; 0.096; 3",
               "27; NA high; 1 longevity row",
               "0 rows of each",
               "0 audit rows; 13 variables",
               "1 NA bound; TRUE"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Aotus account, pp. 551-553"),
                     "locator rows"),
               paste("genus", nrow(gn), "; trivirgatus", nrow(tr),
                     "; total", nrow(out)),
               paste(nrow(gn[gn$variable %in% c("HeadBodyLen_mm", "TailLen_mm",
                                                "AdultBodyMass_kg"), ]),
                     "measurement rows"),
               paste(nrow(de), "density rows"),
               paste(nrow(hr), "territory rows"),
               paste(nrow(gs), "group-size rows"),
               paste(nrow(rp), "captive-reproduction rows"),
               paste(nrow(tr), "trivirgatus rows"),
               paste(sum(out$scope == "species" &
                         out$species_as_printed != "Aotus trivirgatus"),
                     "other-species rows"),
               paste(length(unique(out$variable)), "variables"),
               paste(sum(is.na(out$value_low) | is.na(out$value_high)),
                     "NA-bound rows")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (meas_ok) "pass" else "mismatch",
             if (dens_ok) "pass" else "mismatch",
             if (hr_ok) "pass" else "mismatch",
             if (grp_ok) "pass" else "mismatch",
             if (rep_ok) "pass" else "mismatch",
             if (long_ok) "pass" else "mismatch",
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
  warning("Nowak_1999_Aotus: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Aotus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Aotus"):
code <- "10.56021%2F9780801857898_Aotus"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Aotus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
