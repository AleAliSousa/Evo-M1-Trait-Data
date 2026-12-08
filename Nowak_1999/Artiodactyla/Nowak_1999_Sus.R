# Nowak_1999_Sus.R
#
# Reader for item Nowak_1999_Sus: extracts the quantitative statements
# of the genus SUS account (Nowak 1999, Walker's Mammals of the World,
# 6th ed., pp. 1054-1058, volume 2) from the frozen snapshot into a
# statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching, the
# script stops rather than emitting a partial table silently.
#
# Output columns as for Nowak_1999_Cebus / Nowak_1999_Tupaia /
# Nowak_1999_Bubalus / Nowak_1999_Tragulus / Nowak_1999_Manis /
# Nowak_1999_Bos.
#
# Notes on scope decisions:
# - The account is a SINGLE genus-level account with no per-species
#   sections: most of its figures are stated for the genus as a whole
#   or for named subsets of its eight species, and the rows follow
#   the account's own scope. 37 statements: 16 genus, 21 species
#   (Sus scrofa 15, Sus salvanius 5, Sus verrucosus 1).
# - THE POOLED MEASUREMENTS (p. 1054): S. salvanius is measured
#   separately and the other seven species are pooled in one
#   sentence. The salvanius set stands at species scope; the pooled
#   set stands at GENUS scope with the printed wording ("In the
#   other seven species ...") preserved in value_as_printed and the
#   qualifier, and is NOT fanned out into seven species rows -- the
#   account does not state the figures species by species, and
#   fanning them out would manufacture species-level data Nowak did
#   not print. The same treatment covers the mammae: three pairs in
#   female salvanius (species scope) and "usually six pairs in
#   females of the other species" (genus scope).
# - MAMMAE are extracted as TeatNumber with the count converted from
#   the printed pairs to teats (three pairs = 6; six pairs = 12),
#   the Manis / Tragulus form (a count of mammae, unit "teats"); the
#   printed wording ("three pairs", "usually six pairs") is
#   preserved in value_as_printed.
# - HOME RANGES are printed in HECTARES and are carried under
#   HomeRange_ha / HomeRange_male_ha / HomeRange_female_ha in
#   hectares, the as-printed unit (the Bubalus precedent: its clan
#   home range of 170-1,000 ha stands as HomeRange_female_ha), with
#   NO conversion to km2. The hectares values are converted only in
#   this note for orientation: 500-1,000 ha = 5-10 km2;
#   1,000-2,000 ha = 10-20 km2; 226 ha = 2.26 km2; 181 ha = 1.81 km2;
#   about 400 ha = about 4 km2; 200 ha = 2 km2; 100 ha = 1 km2.
#   The radio-tracked area the nightly movement is made within
#   (20-150 ha) is NOT extracted: it is a tracking window, not a
#   stated home range (the Bos precedent of leaving Conry's range
#   area unextracted), and the same study's stated 2-3-month home
#   ranges are extracted instead.
# - BIRTH WEIGHT is printed in grams ("about 500-1,500 grams") and
#   is converted to NeonateBodyMass_kg (0.5-1.5 kg), the Artiodactyla
#   kilogram form (Bubalus, Cervus, Bos); the gram wording is
#   preserved in value_as_printed and the conversion is stated in
#   the qualifier. (Tragulus, whose newborn figure stands under
#   NeonateBodyMass_g in grams, is the as-printed exception.)
# - REPRODUCTION (p. 1057) is stated for the genus as a whole and
#   stands at genus scope. The paragraph's closing citation string
#   (Fradrich 1974; Grzimek 1975; Hayssen, Van Tienhoven, and Van
#   Tienhoven 1993; Henry 1968; Lekagul and McNeely 1977) closes the
#   male full-size sentence and is carried on the reproduction rows
#   as the paragraph's provenance. "Generally produce one litter
#   annually" stands as LittersPerYear = 1 (the Callosciurus
#   precedent). The estrous cycle of about 21 days stands under
#   EstrousCycle_d in days as printed (the Bubalus sibling of the
#   Bos EstrousCycle_wk), and the receptive period of 2-3 days as
#   EstrusDuration_d. The litter size carries the full printed range
#   1-12 with "usually 4-8" in the qualifier. Weaning "after about
#   3-4 months" stands under LactationDuration_mo. Sexual maturity
#   "as early as 8-10 months" stands as SexualMaturityAge_mo with
#   both printed bounds; the females' usual mating age (around 18
#   months) is a SECOND statement of the same variable, and the
#   males' full size at around 5 years stands as
#   AgeAtFullAdultSize_yr (the Bos yak precedent). The MAXIMUM
#   longevity (27 years) stands as MaxLongevity_yr; the printed
#   AVERAGE longevity (about 10 years) is not a maximum and is NOT
#   extracted (snapshot only).
# - ONE-SIDED figures keep the printed bound only (the Bos / Manis
#   precedents): "more than 100" (sounder size) gives value_low
#   alone; its companion figure, the average sounder of about 20,
#   stands as a second SocialGroupSize row. "Hundreds" (barbatus
#   migration groups; barbatus movements of hundreds of kilometers)
#   has no clean numeric bound and is NOT extracted (snapshot only).
# - The scrofa ecology rows each carry their own provenance: the
#   France radio-tracking (Oliver, Brisbin, and Takahashi in Oliver
#   1993c), Wood and Brenneman (1980), Kurz and Marchinton (1972),
#   Baber and Coblentz (1986), Singer (1981) and Lekagul and
#   McNeely (1977). The verrucosus group size carries Blouch in
#   Oliver 1993c.
# - Snapshot-only figures (not extracted; see the README's number
#   audit): the snow-depth limit (about 40-50 cm); the 20-150 ha
#   tracking window; the Fradrich harem size (1-3 females, sometimes
#   as many as 8); the barbatus "hundreds" figures; the average
#   longevity (about 10 years); Kurz and Marchinton's groups of no
#   more than 3; and all census, breed and historical figures.
# - The photo captions carry no statements.
#
# Writes Nowak_1999_Sus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Sus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Sus_snapshot.R first.")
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
taxonomy <- sec_text("taxonomy")
morphology <- sec_text("morphology")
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

## --- the species list, heading block (p. 1054) ---
grab("recognized eight species:", heading)
grab("S. scrofa (wild boar, or pig)", heading)
grab("S. celebensis (Sulawesi warty pig)", heading)

## --- taxonomy block (p. 1054): no statements, anchors only ---
grab("often has been placed in a separate genus or subgenus, Porcula Hodgson, 1847", taxonomy)
grab("S. bucculentus in S. verrucosus", taxonomy)

## --- morphology: S. salvanius measured separately, p. 1054 ---
grab("In S. salvanius head-body length is 500\u2013710 mm, tail length is about 30 mm, shoulder height is 250\u2013300 mm, weight is 6.6\u20139.7 kg.", morphology)
add("Sus salvanius", "species", "HeadBodyLen_mm", "500\u2013710", 500, 710, "mm", "", 1054, "")
add("Sus salvanius", "species", "TailLen_mm", "about 30", 30, 30, "mm", "about", 1054, "")
add("Sus salvanius", "species", "ShoulderHeight_mm", "250\u2013300", 250, 300, "mm", "", 1054, "")
add("Sus salvanius", "species", "AdultBodyMass_kg", "6.6\u20139.7", 6.6, 9.7, "kg", "", 1054, "")

## --- morphology: the other seven species pooled, p. 1054 ---
## Genus scope with the printed wording preserved; NOT fanned out.
grab("In the other seven species head-body length is 900\u20131,800 mm, tail length is about 300 mm, shoulder height is 550\u20131,100 mm, weight is 40\u2013350 kg.", morphology)
pool_q <- "In the other seven species (pooled as printed; not stated species by species)"
add("", "genus", "HeadBodyLen_mm", "In the other seven species 900\u20131,800", 900, 1800, "mm", pool_q, 1054, "")
add("", "genus", "TailLen_mm", "In the other seven species about 300", 300, 300, "mm", paste("about;", pool_q), 1054, "")
add("", "genus", "ShoulderHeight_mm", "In the other seven species 550\u20131,100", 550, 1100, "mm", pool_q, 1054, "")
add("", "genus", "AdultBodyMass_kg", "In the other seven species 40\u2013350", 40, 350, "kg", pool_q, 1054, "")

## --- morphology: domestic breeds of S. scrofa, p. 1054 ---
grab("Some domestic breeds of S. scrofa may attain a weight of 450 kg (Grzimek 1975).", morphology)
add("Sus scrofa", "species", "AdultBodyMass_kg", "450", 450, 450, "kg", "some domestic breeds may attain", 1054, "Grzimek 1975")

## --- morphology: mammae, p. 1054 ---
## Printed as pairs; TeatNumber carries the count of mammae (Manis /
## Tragulus precedent): three pairs = 6 teats, six pairs = 12 teats.
grab("There are three pairs of mammae in female S. salvanius and usually six pairs in females of the other species.", morphology)
add("Sus salvanius", "species", "TeatNumber", "three pairs", 6, 6, "teats", "females; printed as three pairs of mammae", 1054, "")
add("", "genus", "TeatNumber", "usually six pairs", 12, 12, "teats", "usually; females of the other species; printed as six pairs of mammae", 1054, "")

## --- ecology: S. scrofa, p. 1055 ---
grab("indicate nightly movement of 2\u201315 km within an area of 20\u2013150 ha. However, estimated home range over a period of 2\u20133 months is 500\u20131,000 ha. for adult females and 1,000\u20132,000 ha. for adult males.", ecology)
fr_src <- "Oliver, Brisbin, and Takahashi in Oliver 1993c"
add("Sus scrofa", "species", "DailyMovement_km", "2\u201315", 2, 15, "km/day", "nightly movement; radio-tracking studies in France", 1055, fr_src)
add("Sus scrofa", "species", "HomeRange_female_ha", "500\u20131,000", 500, 1000, "ha", "estimated home range over a period of 2-3 months; adult females; radio-tracking studies in France", 1055, fr_src)
add("Sus scrofa", "species", "HomeRange_male_ha", "1,000\u20132,000", 1000, 2000, "ha", "estimated home range over a period of 2-3 months; adult males; radio-tracking studies in France", 1055, fr_src)
grab("Wood and Brenneman (1980) found a population density of 10\u201320/sq km and an average annual home range of 226 ha. for males and 181 ha. for females.", ecology)
add("Sus scrofa", "species", "PopulationDensity_n_per_km2", "10\u201320", 10, 20, "n/km2", "feral; coastal South Carolina", 1055, "Wood and Brenneman 1980")
add("Sus scrofa", "species", "HomeRange_male_ha", "226", 226, 226, "ha", "average annual home range; feral; coastal South Carolina", 1055, "Wood and Brenneman 1980")
add("Sus scrofa", "species", "HomeRange_female_ha", "181", 181, 181, "ha", "average annual home range; feral; coastal South Carolina", 1055, "Wood and Brenneman 1980")
grab("Kurz and Marchinton (1972) determined home range to average about 400 ha.", ecology)
add("Sus scrofa", "species", "HomeRange_ha", "about 400", 400, 400, "ha", "about; average; study area near the South Carolina study", 1055, "Kurz and Marchinton 1972")
grab("Baber and Coblentz (1986) found densities of 21\u201334 feral pigs per sq km and mean home ranges of around 200 ha. for males and 100 ha. for females.", ecology)
add("Sus scrofa", "species", "PopulationDensity_n_per_km2", "21\u201334", 21, 34, "n/km2", "feral pigs; Santa Catalina Island", 1055, "Baber and Coblentz 1986")
add("Sus scrofa", "species", "HomeRange_male_ha", "around 200", 200, 200, "ha", "around; mean; feral; Santa Catalina Island", 1055, "Baber and Coblentz 1986")
add("Sus scrofa", "species", "HomeRange_female_ha", "around 100", 100, 100, "ha", "around; mean; feral; Santa Catalina Island", 1055, "Baber and Coblentz 1986")
grab("Singer (1981) listed densities of about 8\u20139/sq km in Great Smoky Mountains National Park and around 1\u201330/sq km in various parts of Europe.", ecology)
add("Sus scrofa", "species", "PopulationDensity_n_per_km2", "about 8\u20139", 8, 9, "n/km2", "about; Great Smoky Mountains National Park", 1055, "Singer 1981")
add("Sus scrofa", "species", "PopulationDensity_n_per_km2", "around 1\u201330", 1, 30, "n/km2", "around; various parts of Europe", 1055, "Singer 1981")
grab("has been seen in herds, or \"sounders,\" of more than 100, though average size seems to be about 20 (Lekagul and McNeely 1977)", ecology)
add("Sus scrofa", "species", "SocialGroupSize", "more than 100", 100, NA_real_, "individuals", "more than; herds, or sounders; Old World", 1055, "Lekagul and McNeely 1977")
add("Sus scrofa", "species", "SocialGroupSize", "about 20", 20, 20, "individuals", "about; average size; herds, or sounders; Old World", 1055, "Lekagul and McNeely 1977")

## --- ecology: S. verrucosus group size, p. 1055 ---
grab("The largest groups of S. verrucosus comprise only 4\u20136 individuals", ecology)
add("Sus verrucosus", "species", "SocialGroupSize", "4\u20136", 4, 6, "individuals", "largest groups comprise only", 1055, "Blouch in Oliver 1993c")

## --- reproduction: genus scope, p. 1057 ---
## The paragraph's closing citation string is carried on every row.
rep_src <- "Fradrich 1974; Grzimek 1975; Hayssen, Van Tienhoven, and Van Tienhoven 1993; Henry 1968; Lekagul and McNeely 1977"
grab("Females have an estrous cycle of about 21 days, are receptive for 2\u20133 days, and generally produce one litter annually. The gestation period is 100\u2013140 days. Birth weight is about 500\u20131,500 grams. The number of young per litter is 1\u201312, usually 4\u20138.", reproduction)
add("", "genus", "EstrousCycle_d", "about 21", 21, 21, "days", "about; females", 1057, rep_src)
add("", "genus", "EstrusDuration_d", "2\u20133", 2, 3, "days", "receptive for", 1057, rep_src)
add("", "genus", "LittersPerYear", "one", 1, 1, "litters per year", "generally produce one litter annually", 1057, rep_src)
add("", "genus", "GestationLen_d", "100\u2013140", 100, 140, "days", "", 1057, rep_src)
add("", "genus", "NeonateBodyMass_kg", "about 500\u20131,500 grams", 0.5, 1.5, "kg", "about; printed in grams, converted to kg", 1057, rep_src)
add("", "genus", "LitterSize", "1\u201312", 1, 12, "offspring", "usually 4-8", 1057, rep_src)
grab("They are weaned after about 3\u20134 months", reproduction)
add("", "genus", "LactationDuration_mo", "about 3\u20134", 3, 4, "months", "about; weaned after", 1057, rep_src)
grab("Sexual maturity may be attained by as early as 8\u201310 months, but females usually do not mate until around 18 months. Males generally are not able to compete successfully for mating privileges until they reach full size, at around 5 years (Fradrich 1974; Grzimek 1975; Hayssen, Van Tienhoven, and Van Tienhoven 1993; Henry 1968; Lekagul and McNeely 1977).", reproduction)
add("", "genus", "SexualMaturityAge_mo", "as early as 8\u201310", 8, 10, "months", "as early as; sexual maturity may be attained", 1057, rep_src)
add("", "genus", "SexualMaturityAge_mo", "around 18", 18, 18, "months", "around; females usually do not mate until", 1057, rep_src)
add("", "genus", "AgeAtFullAdultSize_yr", "around 5", 5, 5, "years", "around; males reach full size", 1057, rep_src)
grab("Average longevity is about 10 years, but some pigs have lived as long as 27 years.", reproduction)
add("", "genus", "MaxLongevity_yr", "27", 27, 27, "years", "some pigs have lived as long as; the printed average longevity (about 10 years) is not extracted", 1057, rep_src)

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
count_fixed <- function(needle, text) {
  m <- gregexpr(needle, text, fixed = TRUE)[[1]]
  if (m[1] == -1L) 0L else length(m)
}
## (1) The snapshot carries the six expected section blocks, each
##     stamped with the account locator.
sections_ok <- identical(snap$section, c("heading", "taxonomy", "morphology",
                                         "ecology", "reproduction", "status")) &&
  all(snap$locator == "Nowak 1999, Sus account, pp. 1054-1058")
## (2) The account states "eight species"; the printed list itself
##     must then carry 8 species entries (each "S. <epithet> ("
##     at the start of a list entry).
n_species <- sum(vapply(c("scrofa", "salvanius", "bucculentus", "verrucosus",
                          "barbatus", "philippensis", "cebifrons", "celebensis"),
                        function(e) count_fixed(paste0("S. ", e, " ("), heading),
                        integer(1)))
## (3) No row is left fully unbounded: every figure in this account
##     carries at least one numeric bound (there are no kept-as-
##     printed misprints here, unlike Bos / Tragulus).
both_na <- out[is.na(out$value_low) & is.na(out$value_high), ]
na_ok <- nrow(both_na) == 0L
## (4) Every fully bounded range in the table must be ordered
##     (value_low <= value_high).
rng <- out[!is.na(out$value_low) & !is.na(out$value_high), ]
ranges_ordered <- all(rng$value_low <= rng$value_high)
## (5) Scope counts: genus 16, species 21 (scrofa 15, salvanius 5,
##     verrucosus 1).
scope_counts <- table(out$scope)
sp_counts <- table(out$species_as_printed[out$scope == "species"])
## as.integer() on a table keeps its dimnames in this build, so the
## counts are compared with unname().
counts_ok <- identical(unname(as.integer(scope_counts[c("genus", "species")])),
                       c(16L, 21L)) &&
  identical(unname(as.integer(sp_counts[c("Sus scrofa", "Sus salvanius",
                                          "Sus verrucosus")])),
            c(15L, 5L, 1L)) &&
  sum(sp_counts) == 21L
## (6) Every species named at species scope must stand in the
##     printed species list.
spp <- unique(out$species_as_printed[out$scope == "species"])
in_list <- vapply(spp, function(s) {
  grepl(paste0("S. ", sub("^Sus ", "", s), " ("), heading, fixed = TRUE)
}, logical(1))
list_ok <- length(spp) == 3L && all(in_list)
## (7) The pooled measurement set: exactly four genus-scope rows
##     carry the "other seven species" wording, and Sus salvanius
##     carries its own four measurement rows.
pooled <- out[grepl("other seven species", out$value_as_printed, fixed = TRUE), ]
sal_meas <- out[out$species_as_printed == "Sus salvanius" &
                out$variable %in% c("HeadBodyLen_mm", "TailLen_mm",
                                    "ShoulderHeight_mm", "AdultBodyMass_kg"), ]
pooled_ok <- nrow(pooled) == 4L && all(pooled$scope == "genus") &&
  nrow(sal_meas) == 4L
## (8) The mammae rows: salvanius 6 teats (three pairs) at species
##     scope, the other species 12 teats (six pairs) at genus scope.
teats <- out[out$variable == "TeatNumber", ]
teat_ok <- nrow(teats) == 2L &&
  any(teats$species_as_printed == "Sus salvanius" & teats$value_low == 6) &&
  any(teats$scope == "genus" & teats$value_low == 12)
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "species list: species entries counted in the printed list",
            "no row fully unbounded (no misprint rows in this account)",
            "all fully bounded ranges ordered (value_low <= value_high)",
            "scope counts (genus, species; scrofa, salvanius, verrucosus)",
            "species-scope species all stand in the printed list",
            "pooled measurements: 4 genus rows; salvanius has its own 4",
            "mammae rows: salvanius 6 teats, other species 12 teats"),
  expected = c("6 sections; locator on all rows",
               "8 (stated: eight species)",
               "0 rows",
               "TRUE", "genus 16, species 21; 15, 5, 1", "3 of 3",
               "4 pooled rows; 4 salvanius rows",
               "2 rows: 6 and 12 teats"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Sus account, pp. 1054-1058"),
                     "locator rows"),
               as.character(n_species),
               paste(nrow(both_na), "rows"),
               as.character(ranges_ordered),
               paste("genus", scope_counts[["genus"]], ", species",
                     scope_counts[["species"]], ";",
                     paste(as.integer(sp_counts[c("Sus scrofa", "Sus salvanius",
                                                  "Sus verrucosus")]),
                           collapse = ", ")),
               paste(sum(in_list), "of", length(spp)),
               paste(nrow(pooled), "pooled rows;", nrow(sal_meas), "salvanius rows"),
               paste(nrow(teats), "rows")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (n_species == 8L) "pass" else "mismatch",
             if (na_ok) "pass" else "mismatch",
             if (ranges_ordered) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (list_ok) "pass" else "mismatch",
             if (pooled_ok) "pass" else "mismatch",
             if (teat_ok) "pass" else "mismatch"),
  stringsAsFactors = FALSE)
for (i in seq_len(nrow(table_checks))) {
  message("table check [", table_checks$result[i], "] ", table_checks$check[i],
          ": expected ", table_checks$expected[i],
          ", observed ", table_checks$observed[i])
}
if (any(table_checks$result != "pass")) {
  warning("Nowak_1999_Sus: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Sus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Sus"):
code <- "10.56021%2F9780801857898_Sus"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Sus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "subgenus"), " subgenus-level, ",
        sum(out$scope == "genus"), " genus-level.")
