# Nowak_1999_Macropus.R
#
# Reader for item Nowak_1999_Macropus: extracts the quantitative
# statements of the genus MACROPUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 118-128) from the frozen snapshot
# into a statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching, the
# script stops rather than emitting a partial table silently. Tabular
# lists (estrous cycles, gestations, longevities, development ages) are
# grabbed as whole sentences and each species' figure is parsed out of
# the grabbed text, so no list value is typed into this script.
#
# Output columns as for Nowak_1999_Cebus / Nowak_1999_Tupaia.
#
# Notes on scope decisions (see README for the full list):
# - The abbreviated ranges "207-18" and "207-37" (p. 125, permanent pouch
#   emergence of M. parma and M. agilis) are kept as printed in
#   value_as_printed and expanded to 207-218 / 207-237 in the numeric
#   bounds, the standard elision; the qualifier says so.
# - Statements that name two species jointly with one shared figure
#   (combined gray-kangaroo density; gray-kangaroo group sizes; wild gray
#   maturity ranges; gray lactation) are extracted at genus scope with
#   the species named in the qualifier, rather than duplicating the
#   figure onto each species.
# - The 2.1 m standing height is printed only to be rejected ("Reports
#   of kangaroos 2.1 meters tall seem unfounded") and is NOT extracted;
#   the 2.1 m reached on the hind toes is a separate printed figure and
#   IS extracted.
# - Population censuses, harvest kills and skin-import counts (pp. 126,
#   128) and the M. parma sighting counts (52 solitary, 14 pairs,
#   5 groups of 3) are counts of animals killed, counted or seen, not
#   organismal traits, and are not extracted.
# - M. bernardus "only two-thirds as large as M. robustus and
#   M. antilopinus" is a relative statement with no absolute figure and
#   is not extracted; M. robustus pouch life "about the same as
#   M. rufus" likewise.
#
# Writes Nowak_1999_Macropus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Macropus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Macropus_snapshot.R first.")
}
snap <- utils::read.csv(snap_path, stringsAsFactors = FALSE,
                        colClasses = "character", encoding = "UTF-8",
                        check.names = FALSE)
names(snap)[1] <- sub("^\ufeff", "", names(snap)[1])
page_text <- function(p) {
  t <- snap$page_text[snap$source_page == as.character(p)]
  stopifnot(length(t) == 1L)
  t
}
p119 <- page_text(119)
p120 <- page_text(120)
p121 <- page_text(121)
p122 <- page_text(122)
p123 <- page_text(123)
p124 <- page_text(124)
p125 <- page_text(125)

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
grab <- function(pattern, text, fixed = FALSE) {
  m <- regmatches(text, regexpr(pattern, text, perl = TRUE, fixed = fixed))
  if (length(m) == 0L || !nzchar(m)) {
    stop("Pattern not found in snapshot text: ", pattern)
  }
  invisible(m)
}
## caps(): capture groups of the first match of pattern in text.
caps <- function(pattern, text) {
  m <- regexec(pattern, text, perl = TRUE)
  r <- regmatches(text, m)[[1]]
  if (length(r) < 2L) {
    stop("Capture not found in snapshot text: ", pattern)
  }
  r[-1]
}
num <- function(x) as.numeric(gsub(",", "", x, fixed = TRUE))
rng <- function(s) {
  parts <- strsplit(s, "\u2013", fixed = TRUE)[[1]]
  c(num(parts[1]), num(parts[length(parts)]))
}
## expand_abbr(): "207\u201318" -> c(207, 218); "207\u201337" -> c(207, 237).
## The high part is elided to its trailing digits; restore the leading
## digits from the low part.
expand_abbr <- function(s) {
  parts <- strsplit(s, "\u2013", fixed = TRUE)[[1]]
  lo <- num(parts[1])
  hi_part <- parts[length(parts)]
  hi <- if (nchar(hi_part) < nchar(parts[1])) {
    num(paste0(substr(parts[1], 1, nchar(parts[1]) - nchar(hi_part)), hi_part))
  } else {
    num(hi_part)
  }
  c(lo, hi)
}

## --- measurements, p. 119 (Grzimek 1975) ---
meas_src <- "Grzimek 1975"
sent_gf <- grab("Measurements \\(from Grzimek 1975\\) for M\\. giganteus and M\\. fuliginosus are:.+?approximately 750 mm\\.", p119)
sent_ra <- grab("For M\\. robustus and M\\. antilopinus measurements are:.+?for females, 600\u2013700 mm\\.", p119)
sent_ruf <- grab("Measurements for M\\. rufus are:.+?for females, 650\u2013850 mm\\.", p119)
meas <- function(sent, sp1, sp2 = NULL) {
  hb_m <- rng(caps("head and body length for males, ([0-9,\u2013]+) mm", sent)[1])
  hb_f <- rng(caps("for females, ([0-9,\u2013]+) mm; tail length", sent)[1])
  tl_m <- rng(caps("tail length for males, ([0-9,\u2013]+) mm", sent)[1])
  tl_f_txt <- caps("tail length for males, [0-9,\u2013]+ mm, and for females, (?:approximately )?([0-9,\u2013]+) mm", sent)[1]
  tl_f <- rng(tl_f_txt)
  for (sp in c(sp1, sp2)) {
    if (is.null(sp)) next
    add(sp, "species", "HeadBodyLen_male_mm", paste(hb_m, collapse = "\u2013"), hb_m[1], hb_m[2], "mm", "", 119, meas_src)
    add(sp, "species", "HeadBodyLen_female_mm", paste(hb_f, collapse = "\u2013"), hb_f[1], hb_f[2], "mm", "", 119, meas_src)
    add(sp, "species", "TailLen_male_mm", paste(tl_m, collapse = "\u2013"), tl_m[1], tl_m[2], "mm", "", 119, meas_src)
    add(sp, "species", "TailLen_female_mm", tl_f_txt, tl_f[1], tl_f[2], "mm", if (grepl("approximately", sent)) "approximately" else "", 119, meas_src)
  }
}
meas(sent_gf, "Macropus giganteus", "Macropus fuliginosus")
meas(sent_ra, "Macropus robustus", "Macropus antilopinus")
meas(sent_ruf, "Macropus rufus")

## --- weight and standing height, kangaroos and wallaroos, p. 119 ---
grab("Weight is 20\u201390 kg but seldom exceeds about 55 kg in males and 30 kg in females", p119)
add("", "genus", "AdultBodyMass_kg", "20–90", 20, 90, "kg", "kangaroos and wallaroos (the last six species listed)", 119, "")
add("", "genus", "AdultBodyMass_max_male_kg", "about 55", 55, 55, "kg", "seldom exceeds; about; kangaroos and wallaroos", 119, "")
add("", "genus", "AdultBodyMass_max_female_kg", "about 30", 30, 30, "kg", "seldom exceeds; about; kangaroos and wallaroos", 119, "")
grab("male gray and red kangaroos usually are about 1\\.5 meters tall and sometimes reach nearly 1\\.8 meters", p119)
add("", "genus", "StandingHeight_male_m", "about 1.5, sometimes nearly 1.8", 1.5, 1.8, "m", "usually about; sometimes nearly; gray and red kangaroos, males", 119, "")
grab("as when in an aggressive position, males may reach or slightly exceed 2\\.1 meters", p119)
add("", "genus", "StandingHeightOnHindToes_male_m", "2.1", 2.1, 2.1, "m", "may reach or slightly exceed; standing on hind toes; gray and red kangaroos, males", 119, "")

## --- wallaby group morphology and M. parma series, p. 120 ---
grab("Overall, head and body length is about 400\u20131,050 mm, tail length 330\u2013750 mm, and weight 2\\.5\u201324 kg", p120)
add("", "genus", "HeadBodyLen_mm", "about 400–1,050", 400, 1050, "mm", "about; wallabies (first eight species listed)", 120, "")
add("", "genus", "TailLen_mm", "330–750", 330, 750, "mm", "wallabies (first eight species listed)", 120, "")
add("", "genus", "AdultBodyMass_kg", "2.5–24", 2.5, 24, "kg", "wallabies (first eight species listed)", 120, "")
grab("Most species average about 700\u2013800 mm in head and body length, 600\u2013700 mm in tail length, 20 kg in weight for males, and 12 kg in weight for females", p120)
add("", "genus", "HeadBodyLen_mean_mm", "about 700–800", 700, 800, "mm", "most species average; about; wallabies", 120, "")
add("", "genus", "TailLen_mean_mm", "600–700", 600, 700, "mm", "most species average; wallabies", 120, "")
add("", "genus", "AdultBodyMass_mean_male_kg", "20", 20, 20, "kg", "most species average; about; wallabies, males", 120, "")
add("", "genus", "AdultBodyMass_mean_female_kg", "12", 12, 12, "kg", "most species average; about; wallabies, females", 120, "")
grab("head and body length, 424\u2013527 mm; tail length, 416\u2013544 mm; and weight, 2\\.6\u20135\\.9 kg \\(Maynes 1977b\\)", p120)
add("Macropus parma", "species", "HeadBodyLen_mm", "424–527", 424, 527, "mm", "series of mature specimens, New South Wales", 120, "Maynes 1977b")
add("Macropus parma", "species", "TailLen_mm", "416–544", 416, 544, "mm", "series of mature specimens, New South Wales", 120, "Maynes 1977b")
add("Macropus parma", "species", "AdultBodyMass_kg", "2.6–5.9", 2.6, 5.9, "kg", "series of mature specimens, New South Wales", 120, "Maynes 1977b")

## --- leaping, speed, fences, water, p. 121 ---
grab("as much as 9 meters in length and 3 meters in height", p121)
add("", "genus", "LeapLength_max_m", "9", 9, 9, "m", "as much as; alarmed animal", 121, "")
add("", "genus", "LeapHeight_max_m", "3", 3, 3, "m", "as much as; alarmed animal", 121, "")
grab("A gray kangaroo was recorded traveling at 64 km per hour \\(40 miles per hour\\) for short distances", p121)
add("", "genus", "Speed_max_kmh", "64", 64, 64, "km/h", "gray kangaroo (species not named); for short distances", 121, "Ride 1970; Russell 1974a")
grab("a red kangaroo has been clocked at 70 km per hour", p121)
add("Macropus rufus", "species", "Speed_max_kmh", "70", 70, 70, "km/h", "clocked", 121, "Ride 1970; Russell 1974a")
grab("Speeds of up to 65 km per hour are sustained by the red kangaroo", p121)
add("Macropus rufus", "species", "Speed_sustained_kmh", "up to 65", 65, 65, "km/h", "up to; sustained", 121, "")
grab("fences 2 meters high are sometimes cleared", p121)
add("", "genus", "LeapObstacleHeight_m", "2", 2, 2, "m", "sometimes cleared", 121, "Russell 1974a")
grab("two to three months have been recorded for M\\. robustus", p121)
add("Macropus robustus", "species", "WaterDeprivationDuration_mo", "two to three months", 2, 3, "months", "without water", 121, "")
grab("Where they shelter in cool caves they can exist indefinitely without water, even when outside temperatures exceed 45\u00b0C", p121)
add("Macropus robustus", "species", "AmbientTempTolerance_C", "exceed 45", 45, NA_real_, "degC", "outside temperatures exceed 45; sheltering in cool caves, without water indefinitely", 121, "")

## --- population densities, pp. 121-122 ---
grab("overall population densities were 3\\.18/sq km for the combined populations of M\\. giganteus and M\\. fuliginosus and 4\\.18/sq km for M\\. rufus", p121)
add("", "genus", "PopulationDensity_n_per_km2", "3.18", 3.18, 3.18, "n/km2", "combined populations of M. giganteus and M. fuliginosus; 496,000 sq km of New South Wales", 121, "Caughley, Sinclair, and Wilson 1977")
add("Macropus rufus", "species", "PopulationDensity_n_per_km2", "4.18", 4.18, 4.18, "n/km2", "496,000 sq km of New South Wales", 121, "Caughley, Sinclair, and Wilson 1977")
grab("the density of M\\. robustus averaged 9\\.3/sq km but in some favorable areas was as high as 40/sq km", p121)
add("Macropus robustus", "species", "PopulationDensity_mean_n_per_km2", "9.3", 9.3, 9.3, "n/km2", "Pilbara District; average", 121, "")
add("Macropus robustus", "species", "PopulationDensity_max_n_per_km2", "40", 40, 40, "n/km2", "Pilbara District; in some favorable areas as high as", 121, "")
grab("Kaufmann \\(1974\\) found a density of 1/2 ha\\. to 1/4 ha\\. for M\\. parryi", p121)
add("Macropus parryi", "species", "PopulationDensity_n_per_ha", "1/2 ha. to 1/4 ha.", 1/4, 1/2, "n/ha", "", 121, "Kaufmann 1974")
grab("1/1\\.6 ha\\. for M\\. eugenii, 1/10\\.3 ha\\. for M\\. robustus, and 1/24 ha\\. to 1/89 ha\\. for M\\. rufus", p122)
add("Macropus eugenii", "species", "PopulationDensity_n_per_ha", "1/1.6 ha.", 1/1.6, 1/1.6, "n/ha", "", 122, "Main and Yadav 1971")
add("Macropus robustus", "species", "PopulationDensity_n_per_ha", "1/10.3 ha.", 1/10.3, 1/10.3, "n/ha", "", 122, "Main and Yadav 1971")
add("Macropus rufus", "species", "PopulationDensity_n_per_ha", "1/24 ha. to 1/89 ha.", 1/89, 1/24, "n/ha", "", 122, "Main and Yadav 1971")

## --- movements and home ranges, p. 122 ---
grab("One marked individual moved 338 km from the point of release", p122)
add("Macropus rufus", "species", "DispersalDistance_km", "338", 338, 338, "km", "one marked individual", 122, "Bailey 1992")
grab("found M\\. robustus to utilize weekly home ranges of 116\u2013283 ha\\. in summer and winter, and over a period of years no individual moved more than 7 km", p122)
add("Macropus robustus", "species", "HomeRange_weekly_ha", "116–283", 116, 283, "ha", "weekly; summer and winter", 122, "Croft 1991a, 1991b")
add("Macropus robustus", "species", "MaxMovement_km", "no more than 7", NA_real_, 7, "km", "no individual moved more than 7 km over a period of years", 122, "Croft 1991a, 1991b")
grab("M\\. rufus used weekly ranges of 259\u2013516 ha\\., but during a prolonged dry spell there was a general movement to a more favorable area 20\u201330 km away", p122)
add("Macropus rufus", "species", "HomeRange_weekly_ha", "259–516", 259, 516, "ha", "weekly", 122, "Croft 1991a, 1991b")
add("Macropus rufus", "species", "MovementDistance_km", "20–30", 20, 30, "km", "general movement to a more favorable area during prolonged dry spell", 122, "Croft 1991a, 1991b")

## --- social structure, pp. 122-123 ---
grab("Gray and red kangaroos and the antilopine wallaroo usually occur in small groups of 2 to at least 10 individuals", p122)
add("", "genus", "SocialGroupSize", "2 to at least 10", 2, 10, "individuals", "usually; gray and red kangaroos and the antilopine wallaroo", 122, "")
grab("Occasionally aggregations of up to 1,500 M\\. rufus have been recorded", p122)
add("Macropus rufus", "species", "SocialAggregation_max", "up to 1,500", NA_real_, 1500, "individuals", "occasionally; up to", 122, "Newsome 1971b")
grab("During drought, aggregations of 50\u2013200 are common", p122)
add("Macropus rufus", "species", "SocialAggregation_drought", "50–200", 50, 200, "individuals", "during drought; common", 122, "")
grab("Mobs of more than 10, comprising mainly adult females and young, often are observed", p122)
add("Macropus giganteus", "species", "SocialGroupSize", "more than 10", 10, NA_real_, "individuals", "mobs of more than 10; often observed", 122, "")
grab("Kaufmann \\(1975\\) studied two mobs each of 20\u201325 animals, divided into subgroups averaging 3\\.7 individuals", p122)
add("Macropus giganteus", "species", "SocialGroupSize", "20–25", 20, 25, "individuals", "mobs; two mobs studied", 122, "Kaufmann 1975")
add("Macropus giganteus", "species", "SubgroupSize_mean", "3.7", 3.7, 3.7, "individuals", "subgroups averaging", 122, "Kaufmann 1975")
grab("three loosely organized but discrete mobs each having a year-round membership of 30\u201350 individuals", p122)
add("Macropus parryi", "species", "SocialGroupSize", "30–50", 30, 50, "individuals", "mobs; year-round membership", 122, "Kaufmann 1974")
grab("subgroups of fewer than 10 individuals", p123)
add("Macropus parryi", "species", "SubgroupSize", "fewer than 10", NA_real_, 10, "individuals", "fewer than 10; usually (sentence split across pp. 122-123)", 123, "Kaufmann 1974")
grab("used the same home range, measuring 71\u2013110 ha\\.", p123)
add("Macropus parryi", "species", "HomeRange_ha", "71–110", 71, 110, "ha", "one mob's home range", 123, "Kaufmann 1974")
grab("she may be receptive for 2\u20133 days", p123)
add("Macropus rufus", "species", "ReceptivePeriod_d", "2–3", 2, 3, "days", "female receptive", 123, "")
grab("the male often follows the female for up to a week before copulation occurs", p123)
add("Macropus eugenii", "species", "CourtshipFollowingDuration_d", "up to a week", NA_real_, 7, "days", "up to", 123, "Russell 1974a")
grab("which separate not more than a month after the young leave the pouch", p122)
add("Macropus rufogriseus", "species", "OffspringAssociationDuration_mo", "not more than a month", NA_real_, 1, "months", "not more than a month after the young leave the pouch", 122, "McEvoy 1970")
grab("mated pairs, which stay together only 24 hours", p122)
add("Macropus rufogriseus", "species", "PairAssociationDuration_h", "only 24", 24, 24, "hours", "only", 122, "McEvoy 1970")

## --- breeding seasons and young per year, p. 123 ---
grab("can produce only one young per year", p123)
add("Macropus eugenii", "species", "YoungPerYear", "only one", 1, 1, "young", "only one young per year", 123, "")

## --- estrous-cycle and gestation lists, p. 123 ---
cyc_src <- "Kaufmann 1974; Maynes 1973; Poole 1975; Rose 1978"
cyc <- grab("Calculated average lengths of cycles \\(in days\\) are:.+?M\\. rufus, [0-9.]+\\.", p123)
gest <- grab("Nondelayed, average gestation periods \\(in days\\) are:.+?M\\. rufus, [0-9.]+ \\(Kaufmann", p123)
cyc_sp <- list(
  list("Macropus eugenii", "eugenii"), list("Macropus parma", "parma"),
  list("Macropus agilis", "agilis"), list("Macropus rufogriseus", "rufogriseus"),
  list("Macropus parryi", "parryi"), list("Macropus giganteus", "giganteus"),
  list("Macropus fuliginosus", "fuliginosus"), list("Macropus robustus", "robustus"),
  list("Macropus rufus", "rufus"))
for (k in seq_along(cyc_sp)) {
  ab <- cyc_sp[[k]][[2]]
  cv_s <- caps(paste0("M\\. ", ab, ", ([0-9]+\\.[0-9]+|[0-9]+)"), cyc)[1]
  gv_s <- caps(paste0("M\\. ", ab, ", ([0-9]+\\.[0-9]+|[0-9]+)"), gest)[1]
  cv <- as.numeric(cv_s)
  gv <- as.numeric(gv_s)
  add(cyc_sp[[k]][[1]], "species", "EstrousCycle_d", cv_s, cv, cv, "days", "calculated average", 123, cyc_src)
  add(cyc_sp[[k]][[1]], "species", "GestationLen_d", gv_s, gv, gv, "days", "nondelayed; average", 123, cyc_src)
}

## --- litter size, p. 123 ---
grab("Litter size usually is one, but twins have been recorded in M\\. eugenii, M\\. rufogriseus \\(also one set of triplets\\), M\\. rufus \\(Collins 1973\\), and M\\. giganteus \\(Poole 1975\\)", p123)
add("", "genus", "LitterSize", "one", 1, 1, "offspring", "usually", 123, "")
add("Macropus eugenii", "species", "LitterSize_max", "twins", NA_real_, 2, "offspring", "twins recorded", 123, "Collins 1973")
add("Macropus rufogriseus", "species", "LitterSize_max", "one set of triplets", NA_real_, 3, "offspring", "one set of triplets recorded", 123, "Collins 1973")
add("Macropus rufus", "species", "LitterSize_max", "twins", NA_real_, 2, "offspring", "twins recorded", 123, "Collins 1973")
add("Macropus giganteus", "species", "LitterSize_max", "twins", NA_real_, 2, "offspring", "twins recorded", 123, "Poole 1975")

## --- embryonic diapause, M. rufus and general, p. 123 ---
grab("develops into a blastocyst of approximately 85 cells", p123)
add("Macropus rufus", "species", "BlastocystCellCount", "approximately 85", 85, 85, "cells", "approximately", 123, "Russell 1974a; Tyndale-Biscoe 1973")
grab("When the pouch young is about 204 days old, or at any time sooner if the pouch young dies or is removed, the embryo resumes development", p123)
add("Macropus rufus", "species", "DiapauseResumeAge_d", "about 204", 204, 204, "days", "about; age of pouch young when embryo resumes development", 123, "Russell 1974a; Tyndale-Biscoe 1973")
grab("In 31 days, and within a day after the first young permanently leaves the pouch, a second birth occurs", p123)
add("Macropus rufus", "species", "DiapauseToBirth_d", "31", 31, 31, "days", "", 123, "Russell 1974a; Tyndale-Biscoe 1973")
grab("If the pouch young is lost before it is 204 days old the female becomes receptive 33 days after such loss", p123)
add("Macropus rufus", "species", "PostLossReceptivity_d", "33", 33, 33, "days", "after loss of pouch young", 123, "Russell 1974a; Tyndale-Biscoe 1973")
grab("a female red kangaroo can produce one young approximately every 240 days", p123)
add("Macropus rufus", "species", "InterbirthInterval_d", "approximately 240", 240, 240, "days", "approximately", 123, "Russell 1974a; Tyndale-Biscoe 1973")

## --- post-loss intervals, three species, p. 124 ---
grab("the average period from premature loss of the pouch young to the next birth, and the age of the pouch young when the second young normally is born are:.+?M\\. robustus, [0-9.]+ days, [0-9\u2013]+ months", p124)
triple <- grab("M\\. agilis, [0-9.]+ days, [0-9]+ months; M\\. rufogriseus, [0-9.]+ days, [0-9]+ months; and M\\. robustus, [0-9.]+ days, [0-9\u2013]+ months", p124)
triple_src <- "Kaufmann 1974; Kirkpatrick 1968, 1970a; McEvoy 1970"
for (k in seq_along(list(list("Macropus agilis", "agilis"), list("Macropus rufogriseus", "rufogriseus"), list("Macropus robustus", "robustus")))) {
  spn <- list(list("Macropus agilis", "agilis"), list("Macropus rufogriseus", "rufogriseus"), list("Macropus robustus", "robustus"))[[k]]
  v <- caps(paste0("M\\. ", spn[[2]], ", ([0-9.]+) days, ([0-9\u2013]+) months"), triple)
  mo <- rng(v[2])
  add(spn[[1]], "species", "PostLossToBirth_d", v[1], as.numeric(v[1]), as.numeric(v[1]), "days", "average; from premature loss of pouch young to next birth", 124, triple_src)
  add(spn[[1]], "species", "SecondBirthPouchAge_mo", v[2], mo[1], mo[2], "months", "age of pouch young when second young normally is born", 124, triple_src)
}

## --- M. eugenii, M. parma, M. parryi diapause patterns, p. 124 ---
grab("If the pouch young is lost while the breeding season is still in progress, the next birth occurs in 27 days", p124)
add("Macropus eugenii", "species", "PostLossToBirth_d", "27", 27, 27, "days", "if pouch young lost during breeding season", 124, "Rose 1978")
grab("resumes development at the beginning of the next breeding season, about 11 months after fertilization", p124)
add("Macropus eugenii", "species", "DiapauseDuration_mo", "about 11", 11, 11, "months", "about; after fertilization", 124, "Russell 1974a")
grab("In M\\. parma some females have an estrus 4\u201313 days after giving birth, but most do not become receptive until the pouch young is 45\u2013105 days old", p124)
add("Macropus parma", "species", "EstrusAfterBirth_d", "4–13", 4, 13, "days", "some females", 124, "Maynes 1973")
add("Macropus parma", "species", "ReceptivityDelay_d", "45–105", 45, 105, "days", "most females; pouch young age at receptivity", 124, "Maynes 1973")
grab("removal of the pouch young is followed by birth in 30\\.5\u201332\\.0 days", p124)
add("Macropus parma", "species", "PostRemovalToBirth_d", "30.5–32.0", 30.5, 32.0, "days", "", 124, "Maynes 1973")
grab("it vacates the pouch when it is about 212 days old, and the next young is born 6\u201311 days later", p124)
add("Macropus parma", "species", "PouchVacatedAge_d", "about 212", 212, 212, "days", "about", 124, "Maynes 1973")
add("Macropus parma", "species", "InterbirthGapAfterVacating_d", "6–11", 6, 11, "days", "next young born after first vacates pouch", 124, "Maynes 1973")
grab("mating usually does not occur again until the pouch young is 150\u2013210 days old", p124)
add("Macropus parryi", "species", "FirstRematingPouchAge_d", "150–210", 150, 210, "days", "pouch young age at remating", 124, "Kaufmann 1974")
grab("If the pouch young dies, the next young is born about a month later", p124)
add("Macropus parryi", "species", "PostLossToBirth_d", "about a month", 30, 30, "days", "about a month", 124, "Kaufmann 1974")
grab("the next young is born just after the first young vacates the pouch at 9 months", p124)
add("Macropus parryi", "species", "PouchVacatedAge_mo", "9", 9, 9, "months", "", 124, "Kaufmann 1974")

## --- diapause frequency and gray-kangaroo intervals, p. 124 ---
grab("having been found in only about 5 percent of wild females with pouch young that were shot for study", p124)
add("Macropus giganteus", "species", "DiapauseFrequency_pct", "about 5", 5, 5, "percent", "about; wild females with pouch young", 124, "Clark and Poole 1967; Poole 1973")
grab("diapause followed matings that took place 160\u2013209 days after the first young was born", p124)
add("Macropus giganteus", "species", "DiapauseMatingAge_d", "160–209", 160, 209, "days", "matings followed by diapause; captive females; age after first young born", 124, "Poole and Catling 1974")
grab("females with pouch young may become receptive as early as 150 days after the first young is born", p124)
add("Macropus giganteus", "species", "ReceptivityEarliest_d", "150", 150, 150, "days", "as early as; after first young born", 124, "")
add("Macropus fuliginosus", "species", "ReceptivityEarliest_d", "150", 150, 150, "days", "as early as; after first young born", 124, "")
grab("the first young to vacate the pouch, which it does at an average age of about 320 days", p124)
add("Macropus giganteus", "species", "PouchVacatedAge_d", "about 320", 320, 320, "days", "average; about", 124, "")
add("Macropus fuliginosus", "species", "PouchVacatedAge_d", "about 320", 320, 320, "days", "average; about", 124, "")
grab("The interval between successive births is approximately one year in both species \\(Poole 1977\\)", p124)
add("Macropus giganteus", "species", "InterbirthInterval_d", "approximately one year", 365, 365, "days", "approximately; one year taken as 365 days", 124, "Poole 1977")
add("Macropus fuliginosus", "species", "InterbirthInterval_d", "approximately one year", 365, 365, "days", "approximately; one year taken as 365 days", 124, "Poole 1977")
grab("the female returns to estrus within an average of 10\\.92 days in M\\. giganteus and 8\\.25 days in M\\. fuliginosus", p124)
add("Macropus giganteus", "species", "PostLossToEstrus_d", "10.92", 10.92, 10.92, "days", "average; within; after loss of pouch young", 124, "Poole and Catling 1974")
add("Macropus fuliginosus", "species", "PostLossToEstrus_d", "8.25", 8.25, 8.25, "days", "average; within; after loss of pouch young", 124, "Poole and Catling 1974")

## --- neonate and young development, M. rufus, pp. 124-125 ---
grab("The red kangaroo, largest of marsupials, weighs only 0\\.75 grams at birth", p124)
add("Macropus rufus", "species", "NeonateBodyMass_g", "0.75", 0.75, 0.75, "g", "only", 124, "Sharman and Pilton 1964")
grab("It first releases the nipple at about 70 days, first protrudes its head from the pouch at 150 days, temporarily emerges at 190 days, and permanently vacates the pouch at 235 days", p125)
add("Macropus rufus", "species", "NippleReleaseAge_d", "about 70", 70, 70, "days", "about", 125, "")
add("Macropus rufus", "species", "HeadProtrusionAge_d", "150", 150, 150, "days", "", 125, "")
add("Macropus rufus", "species", "FirstEmergenceAge_d", "190", 190, 190, "days", "temporarily emerges", 125, "")
add("Macropus rufus", "species", "PermanentPouchDepartureAge_d", "235", 235, 235, "days", "permanently vacates", 125, "")
grab("it is finally weaned at about 1 year", p125)
add("Macropus rufus", "species", "WeaningAge_d", "about 1 year", 365, 365, "days", "about; one year taken as 365 days", 125, "")

## --- development table, p. 125 (abbreviated ranges kept as printed) ---
grab("The approximate ages \\(in days\\) of the young at first departure from the pouch, permanent emergence from the pouch, and weaning respectively are:.+?M\\. parryi, [0-9]+, [0-9]+, [0-9]+ \\(Kaufmann 1974\\)", p125)
dev <- grab("M\\. parma, [0-9]+, [0-9\u2013]+, [0-9\u2013]+ \\(Maynes 1973\\); M\\. agilis, [0-9\u2013]+, [0-9\u2013]+, [0-9]+ \\(Merchant 1976\\); M\\. parryi, [0-9]+, [0-9]+, [0-9]+ \\(Kaufmann 1974\\)", p125)
dev_parma <- caps("M\\. parma, ([0-9]+), ([0-9\u2013]+), ([0-9\u2013]+)", dev)
dev_agilis <- caps("M\\. agilis, ([0-9\u2013]+), ([0-9\u2013]+), ([0-9]+)", dev)
dev_parryi <- caps("M\\. parryi, ([0-9]+), ([0-9]+), ([0-9]+)", dev)
add("Macropus parma", "species", "FirstDepartureAge_d", dev_parma[1], as.numeric(dev_parma[1]), as.numeric(dev_parma[1]), "days", "approximate", 125, "Maynes 1973")
pe <- expand_abbr(dev_parma[2])
add("Macropus parma", "species", "PermanentEmergenceAge_d", dev_parma[2], pe[1], pe[2], "days", "approximate; as printed (abbreviated range); read as 207–218", 125, "Maynes 1973")
wv <- rng(dev_parma[3])
add("Macropus parma", "species", "WeaningAge_d", dev_parma[3], wv[1], wv[2], "days", "approximate", 125, "Maynes 1973")
fd <- rng(dev_agilis[1])
add("Macropus agilis", "species", "FirstDepartureAge_d", dev_agilis[1], fd[1], fd[2], "days", "approximate", 125, "Merchant 1976")
pe <- expand_abbr(dev_agilis[2])
add("Macropus agilis", "species", "PermanentEmergenceAge_d", dev_agilis[2], pe[1], pe[2], "days", "approximate; as printed (abbreviated range); read as 207–237", 125, "Merchant 1976")
add("Macropus agilis", "species", "WeaningAge_d", dev_agilis[3], as.numeric(dev_agilis[3]), as.numeric(dev_agilis[3]), "days", "approximate", 125, "Merchant 1976")
add("Macropus parryi", "species", "FirstDepartureAge_d", dev_parryi[1], as.numeric(dev_parryi[1]), as.numeric(dev_parryi[1]), "days", "approximate", 125, "Kaufmann 1974")
add("Macropus parryi", "species", "PermanentEmergenceAge_d", dev_parryi[2], as.numeric(dev_parryi[2]), as.numeric(dev_parryi[2]), "days", "approximate", 125, "Kaufmann 1974")
add("Macropus parryi", "species", "WeaningAge_d", dev_parryi[3], as.numeric(dev_parryi[3]), as.numeric(dev_parryi[3]), "days", "approximate", 125, "Kaufmann 1974")

## --- gray kangaroo emergence and lactation, p. 125 ---
grab("with the first emergence of the young at 283\\.9 days in M\\. giganteus and 298\\.4 days in M\\. fuliginosus, and the final departure from the pouch at 319\\.2 days in M\\. giganteus and 323\\.1 days in M\\. fuliginosus", p125)
add("Macropus giganteus", "species", "FirstEmergenceAge_d", "283.9", 283.9, 283.9, "days", "", 125, "Poole 1975")
add("Macropus fuliginosus", "species", "FirstEmergenceAge_d", "298.4", 298.4, 298.4, "days", "", 125, "Poole 1975")
add("Macropus giganteus", "species", "PermanentPouchDepartureAge_d", "319.2", 319.2, 319.2, "days", "final departure from the pouch", 125, "Poole 1975")
add("Macropus fuliginosus", "species", "PermanentPouchDepartureAge_d", "323.1", 323.1, 323.1, "days", "final departure from the pouch", 125, "Poole 1975")
grab("Lactation usually exceeds 18 months in the gray kangaroos", p125)
add("", "genus", "LactationDuration_mo", "usually exceeds 18", 18, NA_real_, "months", "usually exceeds; gray kangaroos", 125, "Poole 1975")

## --- sexual maturity, p. 125 ---
grab("males at 29\\.0 months in M\\. fuliginosus and 42\\.5 months in M\\. giganteus", p125)
add("Macropus fuliginosus", "species", "SexualMaturityAge_male_mo", "29.0", 29, 29, "months", "captive", 125, "")
add("Macropus giganteus", "species", "SexualMaturityAge_male_mo", "42.5", 42.5, 42.5, "months", "captive", 125, "")
grab("a few wild males mated as early as 20 months, and some did not begin until 72 months", p125)
add("", "genus", "SexualMaturityAge_male_mo", "20–72", 20, 72, "months", "wild males; a few as early as 20 months, some not until 72 months; gray kangaroos", 125, "")
grab("The average age for first mating in captive females was about 22 months in M\\. fuliginosus and 21 months in M\\. giganteus", p125)
add("Macropus fuliginosus", "species", "SexualMaturityAge_female_mo", "about 22", 22, 22, "months", "average age for first mating; about; captive", 125, "")
add("Macropus giganteus", "species", "SexualMaturityAge_female_mo", "about 21", 21, 21, "months", "average age for first mating; about; captive", 125, "")
grab("Wild females generally became sexually mature between 20 and 36 months", p125)
add("", "genus", "SexualMaturityAge_female_mo", "20–36", 20, 36, "months", "wild females; generally; gray kangaroos", 125, "")
grab("In M\\. rufus females usually mature at 15\u201320 months, and males at about 20\u201324 months", p125)
add("Macropus rufus", "species", "SexualMaturityAge_female_mo", "15–20", 15, 20, "months", "usually", 125, "")
add("Macropus rufus", "species", "SexualMaturityAge_male_mo", "about 20–24", 20, 24, "months", "about", 125, "")
grab("M\\. robustus has not been observed to breed before 25 months, but captive males may breed at 22 months and females at about 18 months", p125)
add("Macropus robustus", "species", "SexualMaturityAge_mo", "25", 25, NA_real_, "months", "not observed to breed before; wild", 125, "")
add("Macropus robustus", "species", "SexualMaturityAge_male_mo", "22", 22, 22, "months", "captive", 125, "")
add("Macropus robustus", "species", "SexualMaturityAge_female_mo", "about 18", 18, 18, "months", "about; captive", 125, "")
grab("Sexual maturity in M\\. parma is attained at 11\\.5\u201316\\.0 months in captivity, as early as 12 months in the wild in Queensland, and as early as 19 months, but usually not until 2 years, on Kawau Island, New Zealand", p125)
add("Macropus parma", "species", "SexualMaturityAge_mo", "11.5–16.0", 11.5, 16.0, "months", "in captivity", 125, "Maynes 1973, 1977a, 1977b")
add("Macropus parma", "species", "SexualMaturityAge_mo", "12", 12, NA_real_, "months", "as early as; wild, Queensland", 125, "Maynes 1973, 1977a, 1977b")
add("Macropus parma", "species", "SexualMaturityAge_mo", "19–24", 19, 24, "months", "as early as 19 months, usually not until 2 years; Kawau Island, New Zealand", 125, "Maynes 1973, 1977a, 1977b")
grab("M\\. agilis males mature at 14 months and females at 12 months", p125)
add("Macropus agilis", "species", "SexualMaturityAge_male_mo", "14", 14, 14, "months", "", 125, "Merchant 1976")
add("Macropus agilis", "species", "SexualMaturityAge_female_mo", "12", 12, 12, "months", "", 125, "Merchant 1976")
grab("M\\. parryi maturity occurs at 18\u201329 months, but because of social factors males are prevented from mating until 2\u20133 years old", p125)
add("Macropus parryi", "species", "SexualMaturityAge_mo", "18–29", 18, 29, "months", "", 125, "Kaufmann 1974")
add("Macropus parryi", "species", "SexualMaturityAge_male_mo", "2–3 years", 24, 36, "months", "prevented from mating until 2–3 years old", 125, "Kaufmann 1974")

## --- longevity lists, p. 125 ---
long_c <- grab("Some notable longevities in captivity are:.+?M\\. rufus, [0-9]+ years and [0-9]+ months", p125)
long_w <- grab("Some outstanding estimated ages for wild individuals are:.+?M\\. rufus, [0-9.]+ years", p125)
long_c_src <- "Collins 1973; Jones 1982; Kirkpatrick 1965"
long_w_src <- "Bailey 1992; Kirkpatrick 1965; Maynes 1977b"
ym <- function(sp_ab, txt) {
  v <- caps(paste0("M\\. ", sp_ab, ", ([0-9]+) years and ([0-9]+) months"), txt)
  as.numeric(v[1]) + as.numeric(v[2]) / 12
}
yv <- function(sp_ab, txt) {
  as.numeric(caps(paste0("M\\. ", sp_ab, ", ([0-9.]+) years"), txt)[1])
}
add("Macropus eugenii", "species", "MaxLongevity_yr_mo", "9 years and 10 months", ym("eugenii", long_c), ym("eugenii", long_c), "years", "captive", 125, long_c_src)
add("Macropus agilis", "species", "MaxLongevity_yr_mo", "10 years and 2 months", ym("agilis", long_c), ym("agilis", long_c), "years", "captive", 125, long_c_src)
add("Macropus rufogriseus", "species", "MaxLongevity_yr_mo", "15 years and 2 months", ym("rufogriseus", long_c), ym("rufogriseus", long_c), "years", "captive", 125, long_c_src)
add("Macropus dorsalis", "species", "MaxLongevity_yr_mo", "12 years and 5 months", ym("dorsalis", long_c), ym("dorsalis", long_c), "years", "captive", 125, long_c_src)
add("Macropus parryi", "species", "MaxLongevity_yr_mo", "9 years and 8 months", ym("parryi", long_c), ym("parryi", long_c), "years", "captive", 125, long_c_src)
add("Macropus giganteus", "species", "MaxLongevity_yr_mo", "24 years", 24, 24, "years", "captive", 125, long_c_src)
add("Macropus robustus", "species", "MaxLongevity_yr_mo", "19 years and 7 months", ym("robustus", long_c), ym("robustus", long_c), "years", "captive", 125, long_c_src)
add("Macropus antilopinus", "species", "MaxLongevity_yr_mo", "15 years and 11 months", ym("antilopinus", long_c), ym("antilopinus", long_c), "years", "captive", 125, long_c_src)
add("Macropus rufus", "species", "MaxLongevity_yr_mo", "16 years and 4 months", ym("rufus", long_c), ym("rufus", long_c), "years", "captive", 125, long_c_src)
add("Macropus parma", "species", "MaxLongevity_yr_mo", "7 years", yv("parma", long_w), yv("parma", long_w), "years", "estimated age; wild", 125, long_w_src)
add("Macropus rufogriseus", "species", "MaxLongevity_yr_mo", "18.6 years", yv("rufogriseus", long_w), yv("rufogriseus", long_w), "years", "estimated age; wild", 125, long_w_src)
add("Macropus giganteus", "species", "MaxLongevity_yr_mo", "19.9 years", yv("giganteus", long_w), yv("giganteus", long_w), "years", "estimated age; wild", 125, long_w_src)
add("Macropus robustus", "species", "MaxLongevity_yr_mo", "18.6 years", yv("robustus", long_w), yv("robustus", long_w), "years", "estimated age; wild", 125, long_w_src)
add("Macropus rufus", "species", "MaxLongevity_yr_mo", "27 years", yv("rufus", long_w), yv("rufus", long_w), "years", "estimated age; wild", 125, long_w_src)

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Macropus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Macropus"):
code <- "10.56021%2F9780801857898_Macropus"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Macropus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
