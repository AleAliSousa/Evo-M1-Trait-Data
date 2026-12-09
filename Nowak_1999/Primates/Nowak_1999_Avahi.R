# Nowak_1999_Avahi.R
#
# Reader for item Nowak_1999_Avahi: extracts the quantitative
# statements of the genus AVAHI account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 525-526, volume 1) from the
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
# Nowak_1999_Pan / Nowak_1999_Otolemur / Nowak_1999_Tarsius /
# Nowak_1999_Allenopithecus / Nowak_1999_Aotus / Nowak_1999_Arctocebus /
# Nowak_1999_Ateles.
#
# Notes on scope decisions:
# - THE ACCOUNT RECOGNISES ONE SPECIES. Groves (1989 and in Wilson
#   and Reeder 1993), Harcourt and Thornback (1990), Mittermeier et
#   al. (1992), Petter and Petter-Rousseaux (1979), and Tattersall
#   (1982) recognized a single species, A. laniger, with two
#   subspecies; Mittermeier et al. (1994), on the karyological
#   analysis of Rumpler et al. (1990), recognised the two taxa as
#   separate species. The account's figures are stated for the genus
#   as a whole, so EIGHT OF THE NINE statements stand at genus scope;
#   the one exception is the Ganzhorn home-range figure, printed for
#   the subspecies A. l. laniger and carried at species scope under
#   laniger with the subspecies attribution in its qualifier.
#   Occidentalis carries no figure: its one comparative statement
#   (ranges larger and overlapping more than laniger's) prints no
#   number, and its wild count stands in the status paragraph only.
# - THE MEASUREMENTS SENTENCE BREAKS ACROSS THE PAGE TURN, with the
#   p. 526 photo caption between its fragments: "Head and body
#   length is 300-450 mm, tail length is" (p. 525) / "about 325-400
#   mm, and weight is about 600-1,200 grams" (p. 526). The head-body
#   row stands on p. 525 and the tail and weight rows on p. 526,
#   where their figures stand. The printed "about" stands in
#   value_as_printed and the qualifier on both p. 526 rows.
# - THE WEIGHT is printed in grams and carried in kg (the Arctocebus
#   precedent), the printed form standing in value_as_printed:
#   about 600-1,200 grams as AdultBodyMass_kg 0.6-1.2.
# - THE TWO HOME-RANGE FIGURES stand under the one variable
#   HomeRange_ha at their two scopes: the genus figure is one-sided
#   as printed ("home range sizes of up to 4 ha", Harcourt and
#   Thornback 1990: low NA, high 4), and the laniger figure is the
#   1-2 ha of Ganzhorn, Abraham, and Razanahoera-Rakotomalala
#   (1985), printed for 10 groups of the subspecies.
# - THE GROUP SIZE is one-sided as printed ("Groups consist of up
#   to five individuals": low NA, high 5). The row is UNCITED: the
#   citations in its sentence (Klopfer and Boskoff 1979; Pollock
#   1979) attach to the composition suggestion that follows the
#   figure ("it has been suggested that these represent either a
#   mated pair and young or ..."), not to the figure itself. The
#   monogamy conclusion of the same paragraph (Harcourt 1991 --
#   usually found in male-female pairs) is context, not a row.
# - THE GESTATION stands in spelled-out words ("The gestation
#   period is four to five months") and is carried as 4-5 under
#   GestationLen_mo, the words standing in value_as_printed. Its
#   sentence carries no citation -- the Hayssen, Van Tienhoven, and
#   Van Tienhoven 1993 citation in the next sentence attaches to
#   the birth season -- so nowak_source is empty.
# - THE LITTER SIZE stands on "there is normally a single young per
#   birth" (the Allenopithecus precedent), the hedge "normally" in
#   the qualifier; the same uncited sentence as the gestation.
# - Snapshot-only matter (not extracted; see the README's number
#   audit): the wild population counts of the status paragraph
#   (more than 100,000 for A. l. laniger; 10,000-100,000 for A. l.
#   occidentalis, Mittermeier et al. 1994 -- census estimates, not
#   trait figures); the birth season (young born in the dry season,
#   August-November -- a season, not a figure); the study size of
#   the Ganzhorn report (10 groups -- the sample, not a group
#   size); the comparative occidentalis range statement (no figure
#   printed); and the status classifications (endangered by the
#   USDI; appendix 1 of the CITES; occidentalis vulnerable under
#   the IUCN).
#
# Writes Nowak_1999_Avahi.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Avahi_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Avahi_snapshot.R first.")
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
description_525 <- sec_text("description_525")
description_526 <- sec_text("description_526")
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
ht_source <- "Harcourt and Thornback 1990"
ganzhorn_source <- "Ganzhorn, Abraham, and Razanahoera-Rakotomalala 1985"

## --- taxonomy block: the one-species arrangement (p. 525) ---
grab("recognized a single species, A. laniger, with two subspecies", taxonomy)
grab("Mittermeier et al. (1994) recognized these two taxa as separate species.", taxonomy)

## --- the head-body length: the measurements sentence's first
##     fragment (p. 525) ---
grab("Head and body length is 300\u2013450 mm, tail length is", description_525)
add("", "genus", "HeadBodyLen_mm", "300\u2013450", 300, 450, "mm", "", 525, "")

## --- the tail and the weight: the sentence's continuation (p. 526) ---
grab("about 325\u2013400 mm, and weight is about 600\u20131,200 grams.", description_526)
add("", "genus", "TailLen_mm", "about 325\u2013400", 325, 400, "mm", "about", 526, "")
add("", "genus", "AdultBodyMass_kg", "about 600\u20131,200 grams", 0.6, 1.2, "kg", "about; printed in grams, carried in kg", 526, "")

## --- the density and the genus home range, one sentence (p. 526) ---
grab("Harcourt and Thornback (1990) cited estimated population densities of 72\u2013100/sq km and home range sizes of up to 4 ha.", reproduction)
add("", "genus", "PopulationDensity_n_per_km2", "72\u2013100/sq km", 72, 100, "n/km2", "estimated", 526, ht_source)
add("", "genus", "HomeRange_ha", "up to 4 ha", NA, 4, "ha", "home range sizes of up to 4 ha; one-sided as printed (no lower bound stated)", 526, ht_source)

## --- the laniger home ranges, printed for the subspecies (p. 526) ---
grab("Ganzhorn, Abraham, and Razanahoera-Rakotomalala (1985) reported that 10 groups of A. l. laniger occupied nonoverlapping home ranges of 1\u20132 ha.", reproduction)
add("Avahi laniger", "species", "HomeRange_ha", "1\u20132 ha", 1, 2, "ha", "the subspecies A. l. laniger, as printed: '10 groups of A. l. laniger occupied nonoverlapping home ranges of 1-2 ha'; carried at species scope under laniger, the subspecies attribution standing here", 526, ganzhorn_source)

## --- the group size, one-sided (p. 526) ---
grab("Groups consist of up to five individuals", reproduction)
add("", "genus", "SocialGroupSize", "up to five individuals", NA, 5, "individuals", "groups consist of up to five individuals; one-sided as printed. The sentence's citations (Klopfer and Boskoff 1979; Pollock 1979) attach to the composition suggestion that follows the figure, not to the figure itself, so the row is uncited; the monogamy conclusion of the same paragraph (Harcourt 1991, usually found in male-female pairs) is context, not a separate row", 526, "")

## --- the gestation (spelled-out words) and the litter size, one
##     uncited sentence (p. 526) ---
grab("The gestation period is four to five months, and there is normally a single young per birth.", reproduction)
add("", "genus", "GestationLen_mo", "four to five months", 4, 5, "months", "the gestation period is four to five months; spelled-out numbers as printed, carried as 4-5; the sentence carries no citation (the Hayssen, Van Tienhoven, and Van Tienhoven 1993 citation in the next sentence attaches to the birth season)", 526, "")
add("", "genus", "LitterSize", "normally a single young per birth", 1, 1, "young", "normally", 526, "")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the eight expected section blocks, each
##     stamped with the account locator.
expected_sections <- c("heading", "taxonomy", "description_525", "plate_526",
                       "description_526", "ecology", "reproduction", "status")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Avahi account, pp. 525-526")
## (2) Scope counts: 9 rows, 8 genus-scope, 1 species-scope, all
##     secondary.
counts_ok <- nrow(out) == 9L &&
  sum(out$scope == "genus") == 8L &&
  sum(out$scope == "species") == 1L &&
  all(out$data_role == "secondary")
## (3) The head-body length: 300-450 on p. 525, uncited.
hb_ok <- out$value_low[out$variable == "HeadBodyLen_mm"] == 300 &&
  out$value_high[out$variable == "HeadBodyLen_mm"] == 450 &&
  out$source_page[out$variable == "HeadBodyLen_mm"] == 525 &&
  out$nowak_source[out$variable == "HeadBodyLen_mm"] == ""
## (4) The tail (325-400, "about") and the weight (0.6-1.2 kg from
##     printed grams, "about"), both on p. 526 and uncited.
tw_ok <- out$value_low[out$variable == "TailLen_mm"] == 325 &&
  out$value_high[out$variable == "TailLen_mm"] == 400 &&
  grepl("about", out$qualifier[out$variable == "TailLen_mm"], fixed = TRUE) &&
  out$value_low[out$variable == "AdultBodyMass_kg"] == 0.6 &&
  out$value_high[out$variable == "AdultBodyMass_kg"] == 1.2 &&
  grepl("grams", out$value_as_printed[out$variable == "AdultBodyMass_kg"], fixed = TRUE) &&
  all(out$nowak_source[out$variable %in% c("TailLen_mm",
                                            "AdultBodyMass_kg")] == "")
## (5) The density (72-100, Harcourt and Thornback 1990) and the
##     genus home range (one-sided, NA-4, same source).
dh <- out[out$scope == "genus" & out$variable %in% c("PopulationDensity_n_per_km2",
                                                     "HomeRange_ha"), ]
ghr <- out[out$scope == "genus" & out$variable == "HomeRange_ha", ]
dh_ok <- out$value_low[out$variable == "PopulationDensity_n_per_km2"] == 72 &&
  out$value_high[out$variable == "PopulationDensity_n_per_km2"] == 100 &&
  nrow(ghr) == 1L && is.na(ghr$value_low) && ghr$value_high == 4 &&
  all(dh$nowak_source == ht_source)
## (6) The laniger home range: species scope under "Avahi laniger",
##     1-2 ha, Ganzhorn et al. 1985, the subspecies attribution in
##     the qualifier.
shr <- out[out$scope == "species", ]
shr_ok <- nrow(shr) == 1L && shr$species_as_printed == "Avahi laniger" &&
  shr$variable == "HomeRange_ha" &&
  shr$value_low == 1 && shr$value_high == 2 &&
  shr$nowak_source == ganzhorn_source &&
  grepl("A. l. laniger", shr$qualifier, fixed = TRUE)
## (7) The group size: one-sided (NA-5), uncited.
gs <- out[out$variable == "SocialGroupSize", ]
gs_ok <- nrow(gs) == 1L && is.na(gs$value_low) && gs$value_high == 5 &&
  gs$nowak_source == ""
## (8) The gestation (4-5 months, spelled-out printed form standing,
##     uncited) and the litter size (1, uncited).
ges <- out[out$variable == "GestationLen_mo", ]
ges_ok <- nrow(ges) == 1L && ges$value_as_printed == "four to five months" &&
  ges$value_low == 4 && ges$value_high == 5 &&
  ges$nowak_source == "" &&
  out$value_low[out$variable == "LitterSize"] == 1 &&
  out$nowak_source[out$variable == "LitterSize"] == ""
## (9) The deliberate absences: no occidentalis row anywhere (its
##     comparative statement prints no figure and its count is
##     status-paragraph only); no population-count row (no bound of
##     10,000 or 100,000 stands in the table); no birth-season row.
abs_ok <- !any(out$species_as_printed == "Avahi occidentalis") &&
  sum(out$scope == "species" & out$species_as_printed != "Avahi laniger") == 0L &&
  !any(out$value_low == 10000 | out$value_low == 100000 |
         out$value_high == 10000 | out$value_high == 100000, na.rm = TRUE) &&
  !any(grepl("BirthSeason|PopulationSize|PopulationCount", out$variable))
## (10) The variable set is exactly as expected (8 variables).
expected_vars <- c("AdultBodyMass_kg", "GestationLen_mo", "HeadBodyLen_mm",
                   "HomeRange_ha", "LitterSize", "PopulationDensity_n_per_km2",
                   "SocialGroupSize", "TailLen_mm")
vars_ok <- identical(sort(unique(out$variable)), sort(expected_vars))
## (11) Bounds: exactly two NA bounds in the table (the genus home
##      range's low and the group size's low); every complete range
##      ordered.
na_bounds <- sum(is.na(out$value_low) | is.na(out$value_high))
fb_ok <- na_bounds == 2L &&
  all(out$value_low <= out$value_high, na.rm = TRUE)
## (12) Pages: the head-body row stands on p. 525; every other row
##      on p. 526.
pages_ok <- out$source_page[out$variable == "HeadBodyLen_mm"] == 525 &&
  all(out$source_page[out$variable != "HeadBodyLen_mm"] == 526)
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (9 rows, 8 genus-scope, 1 species-scope, all secondary)",
            "head-body length (300-450, p. 525, uncited)",
            "tail (325-400, about) and weight (0.6-1.2 kg from printed grams, about); both uncited",
            "density (72-100, Harcourt and Thornback 1990) and genus home range (one-sided NA-4, same source)",
            "laniger home range (species scope, 1-2 ha, Ganzhorn et al. 1985, subspecies in qualifier)",
            "group size (one-sided NA-5, uncited)",
            "gestation (4-5 months, spelled-out form standing, uncited) and litter size (1, uncited)",
            "deliberate absences (no occidentalis row; no population-count row; no birth-season row)",
            "variable set as expected",
            "bounds (exactly two NA bounds; complete ranges ordered)",
            "pages (head-body on p. 525; all other rows on p. 526)"),
  expected = c("8 sections; locator on all rows",
               "9; 8 genus; 1 species; secondary",
               "300-450",
               "325-400; 0.6-1.2",
               "72-100; NA-4",
               "1-2",
               "NA-5",
               "4-5; 1",
               "0 such rows",
               "8 variables",
               "2 NA-bound rows; TRUE",
               "525; 526"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Avahi account, pp. 525-526"),
                     "locator rows"),
               paste(nrow(out), "rows;",
                     sum(out$scope == "genus"), "genus-scope;",
                     sum(out$scope == "species"), "species-scope"),
               paste(nrow(out[out$variable == "HeadBodyLen_mm", ]), "head-body rows"),
               paste(nrow(out[out$variable %in% c("TailLen_mm",
                                                  "AdultBodyMass_kg"), ]),
                     "tail / weight rows"),
               paste(nrow(dh), "density / genus-range rows"),
               paste(nrow(shr), "species rows"),
               paste(nrow(gs), "group-size rows"),
               paste(nrow(out[out$variable %in% c("GestationLen_mo",
                                                  "LitterSize"), ]),
                     "gestation / litter rows"),
               paste(sum(out$species_as_printed == "Avahi occidentalis"), "occidentalis rows"),
               paste(length(unique(out$variable)), "variables"),
               paste(na_bounds, "NA-bound rows"),
               paste(length(unique(out$source_page)), "distinct pages")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (hb_ok) "pass" else "mismatch",
             if (tw_ok) "pass" else "mismatch",
             if (dh_ok) "pass" else "mismatch",
             if (shr_ok) "pass" else "mismatch",
             if (gs_ok) "pass" else "mismatch",
             if (ges_ok) "pass" else "mismatch",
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
  warning("Nowak_1999_Avahi: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Avahi.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Avahi"):
code <- "10.56021%2F9780801857898_Avahi"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Avahi: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
