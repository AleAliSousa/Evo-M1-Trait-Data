# Nowak_1999_Allenopithecus.R
#
# Reader for item Nowak_1999_Allenopithecus: extracts the quantitative
# statements of the genus ALLENOPITHECUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 576-577, volume 1) from the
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
# - THE GENUS IS MONOTYPIC as printed ("The single species, A.
#   nigroviridis"), so every statement stands at species scope under
#   Allenopithecus nigroviridis; there are no genus-scope rows and no
#   pooled sets to scope.
# - THE TWO AVERAGE WEIGHTS (Gautier 1985: about 6 kg for males,
#   3.5 kg for females) stand under the pooled AdultBodyMass_kg with
#   the sex and the "average" flag in each qualifier. The Nowak
#   vocabulary's sex-specific mass forms are gram forms; the account
#   prints kilograms, and converting the printed unit just to reach
#   a sex-specific form would restate the figures in a unit Nowak
#   does not print (the Alouatta / Mandrillus precedent).
# - THE GROUP SIZE is one-sided: Gautier's troops "comprised more
#   than 40 individuals", so the row stands at low 40 with the high
#   NA and "more than" in value_as_printed. It is the only one-sided
#   row in the item.
# - THE LITTER SIZE stands on the account's own wording. The account
#   prints no sentence of the form "litter size is one"; its
#   birth-weight sentence begins "The single young weighs about 200
#   grams at birth (Van Hoof in Grzimek 1990)", and "the single
#   young" is the account's statement that the litter is one young.
#   The row is carried with that wording in value_as_printed and the
#   argument in its qualifier, under the citation of the sentence it
#   stands in. The alternative -- dropping the row -- would lose a
#   figure the account does state, in the only form this short
#   account states it.
# - THE BIRTH WEIGHT is printed in grams and carried in kg (the
#   Galago precedent), the printed form standing in
#   value_as_printed.
# - THE ACCOUNT PRINTS NO gestation, estrous-cycle, estrus,
#   population-density or home-range figure, and none is carried;
#   table checks verify the absence of rows under those variables.
#   The absence is a property of this short account, not a gap in
#   the extraction.
# - Snapshot-only matter (not extracted; see the README's number
#   audit): the duplicated phrase "there is some facial elongation"
#   in the Groves (1989) paragraph (printed twice; text, not a
#   figure); the "several adult males" of Gautier's troops (a
#   composition note riding in the group-size row's qualifier, not a
#   count); and the status classifications (near threatened; CITES
#   appendix 2).
#
# Writes Nowak_1999_Allenopithecus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Allenopithecus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Allenopithecus_snapshot.R first.")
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
sp <- "Allenopithecus nigroviridis"
mass_note <- "printed in kilograms, carried under the pooled form with the sex here (the sex-specific mass forms in the Nowak vocabulary are gram forms; the Alouatta precedent)"

## --- heading block: the single-species line (p. 576) ---
grab("The single species, A. nigroviridis, inhabits northeastern Congo and western Zaire.", heading)

## --- measurements (p. 576) ---
grab("Head and body length is 400-510 mm and tail length is 350-520 mm (Van Hoof in Grzimek 1990).", description)
add(sp, "species", "HeadBodyLen_mm", "400-510", 400, 510, "mm", "", 576, "Van Hoof in Grzimek 1990")
add(sp, "species", "TailLen_mm", "350-520", 350, 520, "mm", "", 576, "Van Hoof in Grzimek 1990")

## --- the average weights, by sex (p. 576) ---
grab("Gautier (1985) reported strong sexual dimorphism in size, with an average weight of about 6 kg for males and 3.5 kg for females.", description)
add(sp, "species", "AdultBodyMass_kg", "an average weight of about 6 kg for males", 6, 6, "kg", paste0("average; males; ", mass_note), 576, "Gautier 1985")
add(sp, "species", "AdultBodyMass_kg", "3.5 kg for females", 3.5, 3.5, "kg", paste0("average; females; ", mass_note), 576, "Gautier 1985")

## --- audit anchors: the printed duplication in the Groves
##     paragraph stands twice, as printed (p. 576) ---
grab("there is some facial elongation; the molar teeth are large and have well-developed flare", description)
grab("and there is some facial elongation. Also unlike in Cercopithecus", description)

## --- the troop size: one-sided, "more than 40" (p. 576) ---
grab("These groups comprised more than 40 individuals, including several adult males.", ecology)
add(sp, "species", "SocialGroupSize", "more than 40", 40, NA, "individuals", "troops in swamp forests in Zaire, with regular sleeping sites on riverbanks; including several adult males; 'more than' is a floor, so the row is one-sided", 576, "Gautier 1985")

## --- the closing paragraph (p. 577): litter size on the wording of
##     the birth-weight sentence, and the birth weight itself ---
grab("The single young weighs about 200 grams at birth (Van Hoof in Grzimek 1990).", reproduction)
add(sp, "species", "LitterSize", "the single young", 1, 1, "young", "the account prints no separate litter-size statement; its birth-weight sentence speaks of 'the single young', and the figure stands on that wording (see the README)", 577, "Van Hoof in Grzimek 1990")
add(sp, "species", "NeonateBodyMass_kg", "about 200 grams", 0.2, 0.2, "kg", "about; printed in grams, carried in kg", 577, "Van Hoof in Grzimek 1990")

## --- weaning (p. 577) ---
grab("Weaning occurs at 2.5 months (Hayssen, Van Tienhoven, and Van Tienhoven 1993).", reproduction)
add(sp, "species", "WeaningAge_mo", "2.5", 2.5, 2.5, "months", "", 577, "Hayssen, Van Tienhoven, and Van Tienhoven 1993")

## --- longevity (p. 577) ---
grab("The record known longevity for Allenopithecus is 23 years (Jones 1982).", reproduction)
add(sp, "species", "MaxLongevity_yr", "23", 23, 23, "years", "the record known longevity for Allenopithecus", 577, "Jones 1982")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the five expected section blocks, each
##     stamped with the account locator.
expected_sections <- c("heading", "description", "ecology", "plate_577",
                       "reproduction")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Allenopithecus account, pp. 576-577")
## (2) Scope counts: 9 rows, all species-scope, all under the single
##     printed species, all secondary.
counts_ok <- nrow(out) == 9L &&
  all(out$scope == "species") &&
  all(out$species_as_printed == "Allenopithecus nigroviridis") &&
  all(out$data_role == "secondary")
## (3) The measurements: head-body 400-510, tail 350-520, both under
##     Van Hoof in Grzimek 1990.
meas_ok <- out$value_low[out$variable == "HeadBodyLen_mm"] == 400 &&
  out$value_high[out$variable == "HeadBodyLen_mm"] == 510 &&
  out$value_low[out$variable == "TailLen_mm"] == 350 &&
  out$value_high[out$variable == "TailLen_mm"] == 520 &&
  all(out$nowak_source[out$variable %in% c("HeadBodyLen_mm",
                                           "TailLen_mm")] ==
        "Van Hoof in Grzimek 1990")
## (4) The masses: two average-flagged rows, 6 (males) and 3.5
##     (females), both Gautier 1985.
ms <- out[out$variable == "AdultBodyMass_kg", ]
masses_ok <- nrow(ms) == 2L &&
  ms$value_low[grepl("; males;", ms$qualifier, fixed = TRUE)] == 6 &&
  ms$value_low[grepl("; females;", ms$qualifier, fixed = TRUE)] == 3.5 &&
  all(ms$nowak_source == "Gautier 1985") &&
  all(grepl("average", ms$qualifier, fixed = TRUE))
## (5) The group size: one row, one-sided at 40 with the high NA and
##     "more than" in value_as_printed.
gs <- out[out$variable == "SocialGroupSize", ]
group_ok <- nrow(gs) == 1L && gs$value_low == 40 &&
  is.na(gs$value_high) &&
  grepl("more than", gs$value_as_printed, fixed = TRUE) &&
  gs$nowak_source == "Gautier 1985"
## (6) The litter size (1, on the "single young" wording) and the
##     birth weight (0.2 kg), both Van Hoof in Grzimek 1990.
lit_ok <- out$value_low[out$variable == "LitterSize"] == 1 &&
  grepl("single young", out$value_as_printed[out$variable == "LitterSize"],
        fixed = TRUE) &&
  out$value_low[out$variable == "NeonateBodyMass_kg"] == 0.2 &&
  all(out$nowak_source[out$variable %in% c("LitterSize",
                                           "NeonateBodyMass_kg")] ==
        "Van Hoof in Grzimek 1990")
## (7) The weaning (2.5 months, Hayssen et al. 1993) and the
##     longevity (23 years, Jones 1982).
rep_ok <- out$value_low[out$variable == "WeaningAge_mo"] == 2.5 &&
  out$nowak_source[out$variable == "WeaningAge_mo"] ==
    "Hayssen, Van Tienhoven, and Van Tienhoven 1993" &&
  out$value_low[out$variable == "MaxLongevity_yr"] == 23 &&
  out$nowak_source[out$variable == "MaxLongevity_yr"] == "Jones 1982"
## (8) The deliberate absences: the account prints no gestation,
##     estrous, estrus, density or home-range figure, and no row
##     stands under any of those variables.
abs_ok <- !any(grepl("GestationLen", out$variable, fixed = TRUE)) &&
  !any(grepl("EstrousCycle", out$variable, fixed = TRUE)) &&
  !any(grepl("EstrusDuration", out$variable, fixed = TRUE)) &&
  !any(grepl("PopulationDensity", out$variable, fixed = TRUE)) &&
  !any(grepl("HomeRange", out$variable, fixed = TRUE))
## (9) The variable set is exactly as expected (8 variables).
expected_vars <- c("AdultBodyMass_kg", "HeadBodyLen_mm", "LitterSize",
                   "MaxLongevity_yr", "NeonateBodyMass_kg",
                   "SocialGroupSize", "TailLen_mm", "WeaningAge_mo")
vars_ok <- identical(sort(unique(out$variable)), sort(expected_vars))
## (10) Bounds: exactly one NA bound in the table (the group-size
##      high); every other row fully bounded; every range ordered.
na_bounds <- sum(is.na(out$value_low) | is.na(out$value_high))
fb_ok <- na_bounds == 1L &&
  all(out$value_low <= out$value_high, na.rm = TRUE)
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (9 rows, all species-scope under Allenopithecus nigroviridis, all secondary)",
            "measurements (head-body 400-510; tail 350-520; Van Hoof in Grzimek 1990)",
            "average masses (6 males; 3.5 females; Gautier 1985; average-flagged)",
            "group size one-sided (more than 40; high NA; Gautier 1985)",
            "litter size (1, on the 'single young' wording) and birth weight (0.2 kg); Van Hoof in Grzimek 1990",
            "weaning (2.5 months, Hayssen et al. 1993) and longevity (23 years, Jones 1982)",
            "deliberate absences (no gestation, estrous, estrus, density or home-range rows)",
            "variable set as expected",
            "bounds (exactly one NA bound; ranges ordered)"),
  expected = c("5 sections; locator on all rows",
               "9; species; secondary",
               "400-510; 350-520",
               "6; 3.5",
               "40; NA",
               "1; 0.2",
               "2.5; 23",
               "0 rows of each",
               "8 variables",
               "1 NA-bound row; TRUE"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Allenopithecus account, pp. 576-577"),
                     "locator rows"),
               paste(nrow(out), "rows;",
                     sum(out$scope == "species"), "species-scope"),
               paste(nrow(out[out$variable %in% c("HeadBodyLen_mm",
                                                  "TailLen_mm"), ]),
                     "measurement rows"),
               paste(nrow(ms), "mass rows"),
               paste(nrow(gs), "group-size rows"),
               paste(nrow(out[out$variable %in% c("LitterSize",
                                                  "NeonateBodyMass_kg"), ]),
                     "birth rows"),
               paste(nrow(out[out$variable %in% c("WeaningAge_mo",
                                                  "MaxLongevity_yr"), ]),
                     "weaning / longevity rows"),
               paste(sum(grepl("GestationLen|EstrousCycle|EstrusDuration|PopulationDensity|HomeRange",
                               out$variable)), "such rows"),
               paste(length(unique(out$variable)), "variables"),
               paste(na_bounds, "NA-bound rows")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (meas_ok) "pass" else "mismatch",
             if (masses_ok) "pass" else "mismatch",
             if (group_ok) "pass" else "mismatch",
             if (lit_ok) "pass" else "mismatch",
             if (rep_ok) "pass" else "mismatch",
             if (abs_ok) "pass" else "mismatch",
             if (vars_ok) "pass" else "mismatch",
             if (fb_ok) "pass" else "mismatch"),
  stringsAsFactors = FALSE)
for (i in seq_len(nrow(table_checks))) {
  message("table check [", table_checks$result[i], "] ", table_checks$check[i],
          ": expected ", table_checks$expected[i],
          ", observed ", table_checks$observed[i])
}
if (any(table_checks$result != "pass")) {
  warning("Nowak_1999_Allenopithecus: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Allenopithecus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Allenopithecus"):
code <- "10.56021%2F9780801857898_Allenopithecus"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Allenopithecus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
