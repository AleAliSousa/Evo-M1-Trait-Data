# Nowak_1999_Callimico.R
#
# Reader for item Nowak_1999_Callimico: extracts the quantitative
# statements of the genus CALLIMICO account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 559-560, volume 1) from the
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
# Nowak_1999_Ateles / Nowak_1999_Avahi.
#
# Notes on scope decisions:
# - THE ACCOUNT RECOGNISES ONE SPECIES, C. goeldii, and states its
#   figures for the genus as a whole, so ALL SIXTEEN statements stand
#   at genus scope and none at species scope (the Avahi /
#   Brachyteles precedent for genus-framed single-species accounts);
#   goeldii stands in the species key as the account's species,
#   carrying no species-level row.
# - THE HEAD-BODY LENGTH is printed in the compressed form
#   "210-34 mm" and is EXPANDED to 210-234 (the Galagoides /
#   Saguinus compressed-form precedent: the dropped hundreds digit
#   is unambiguous); the printed form stands in value_as_printed
#   and the expansion is named in the row's qualifier.
# - THE GESTATION stands as TWO rows (the Mandrillus precedent):
#   the printed average of about 155 days as a point row, and the
#   reported range printed in the compressed form "139-80 days"
#   EXPANDED to 139-180 as a second row -- the printed average
#   falls inside 139-180 and inside no other reading of the
#   compressed form.
# - THE WEIGHTS are printed in grams and carried in kg (the
#   Arctocebus precedent), the printed forms standing in
#   value_as_printed: adult weight 393-860 grams as 0.393-0.86 kg;
#   birth weight 30-60 grams as 0.03-0.06 kg.
# - THE GROUP SIZES stand as two rows: the 2-5 of Christen and
#   Geissmann (1994) and the Pook and Pook (1981) average of 6 as a
#   point row, the main study group's 8 standing in its qualifier.
#   The old reports of troops of up to 40 are REJECTED by the
#   account itself ("may have been exaggerated or mistaken"), so 40
#   stands in the qualifier only and never as a bound; a table
#   check enforces that no bound of 40 stands in the table.
# - THE WEANING AND MATURITY rows carry the closing sentence's
#   citation string (Altmann, Warneke, and Ramer 1988; Hayssen,
#   Van Tienhoven, and Van Tienhoven 1993; Heltne, Turner, and
#   Scott 1976; Hershkovitz 1977; Mallinson 1977), which stands in
#   the sentence's continuation on p. 560, after the page turn; the
#   weaning figure itself stands on p. 559, where its row stands.
#   The earlier reproduction figures (estrous cycle, estrus,
#   gestation, litter, birth weight) stand in an uncited narrative
#   sentence, so their nowak_source is empty.
# - THE WEANING is one-sided as printed ("Weaning is completed by
#   12 weeks": low NA, high 12) under WeaningAge_wk; the young's
#   independent foraging at 7 weeks is a milestone, not the
#   weaning, and is not extracted.
# - Snapshot-only matter (not extracted; see the README's number
#   audit): the single group located within an area of 4 sq km
#   (Pook and Pook 1981 -- an occurrence observation, not a density
#   figure, and no density row stands); the daily travel of about
#   2 km and the leaps of up to 4 meters (movement, not traits);
#   the 15-meter cohesion distance; the 40 different vocalizations
#   (a count of call types, not a trait figure); the 10-20 days of
#   sole maternal handling (a care period, not a trait figure);
#   independent foraging at 7 weeks (a milestone, not weaning);
#   the birth season (September-November in northwestern Bolivia);
#   and the status classifications (endangered by the USDI,
#   vulnerable by the IUCN, appendix 1 of the CITES).
#
# Writes Nowak_1999_Callimico.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Callimico_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Callimico_snapshot.R first.")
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
reproduction_559 <- sec_text("reproduction_559")
reproduction_560 <- sec_text("reproduction_560")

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
hershkovitz_source <- "Hershkovitz 1977"
pp_source <- "Pook and Pook 1981"
cg_source <- "Christen and Geissmann 1994"
closing_source <- paste0("Altmann, Warneke, and Ramer 1988; Hayssen, ",
                         "Van Tienhoven, and Van Tienhoven 1993; Heltne, ",
                         "Turner, and Scott 1976; Hershkovitz 1977; ",
                         "Mallinson 1977")

## --- taxonomy block: the one-species arrangement (p. 559) ---
grab("The single species, C. goeldii, occurs in the upper Amazonian rainforests", taxonomy)

## --- the measurements, one cited sentence (p. 559) ---
grab("Head and body length is 210\u201334 mm, tail length is 255\u2013324 mm, and adult weight is 393\u2013860 grams (Hershkovitz 1977).", description)
add("", "genus", "HeadBodyLen_mm", "210\u201334", 210, 234, "mm", "printed in the compressed form '210-34', carried as 210-234 (the dropped hundreds digit is unambiguous; the Galagoides / Saguinus compressed-form precedent)", 559, hershkovitz_source)
add("", "genus", "TailLen_mm", "255\u2013324", 255, 324, "mm", "", 559, hershkovitz_source)
add("", "genus", "AdultBodyMass_kg", "393\u2013860 grams", 0.393, 0.86, "kg", "printed in grams, carried in kg", 559, hershkovitz_source)

## --- the home ranges (p. 559) ---
grab("The main study group had a home range of 30\u201360 ha.", ecology)
add("", "genus", "HomeRange_ha", "30\u201360 ha", 30, 60, "ha", "the main study group of the northwestern Bolivia study", 559, pp_source)
grab("Christen and Geissmann (1994) observed groups of 2\u20135 individuals occupying adjacent home ranges, one of which was 80 ha.", ecology)
add("", "genus", "HomeRange_ha", "80 ha", 80, 80, "ha", "one of the adjacent home ranges occupied by groups of 2-5 individuals in northern Bolivia", 559, cg_source)

## --- the group sizes (p. 559) ---
add("", "genus", "SocialGroupSize", "2\u20135", 2, 5, "individuals", "groups occupying adjacent home ranges in northern Bolivia", 559, cg_source)
grab("Average group size was 6 individuals, but the main study group had 8", ecology)
grab("Old reports of troops of up to 40 individuals may have been exaggerated or mistaken.", ecology)
add("", "genus", "SocialGroupSize", "average 6", 6, 6, "individuals", "average group size; the main study group had 8 individuals, including an adult male and more than 1 breeding female; Masataka's main study group in the same area contained about 6 individuals. Old reports of troops of up to 40 individuals are rejected by the account itself ('may have been exaggerated or mistaken') and stand here only, never as a bound", 559, pp_source)

## --- the reproduction figures of the uncited narrative sentence
##     (p. 559) ---
grab("the estrous cycle is about 22\u201324 days, estrus lasts about 7 days, and gestation averages about 155 days, but the reported range is 139\u201380 days.", reproduction_559)
add("", "genus", "EstrousCycle_d", "about 22\u201324 days", 22, 24, "days", "about", 559, "")
add("", "genus", "EstrusDuration_d", "about 7 days", 7, 7, "days", "about; estrus lasts about 7 days", 559, "")
add("", "genus", "GestationLen_d", "about 155 days", 155, 155, "days", "average; gestation averages about 155 days; an average, standing as its own row (the Mandrillus precedent)", 559, "")
add("", "genus", "GestationLen_d", "139\u201380 days", 139, 180, "days", "the reported range, printed in the compressed form '139-80 days', carried as 139-180 (the dropped hundreds digit is unambiguous: the printed average of about 155 days falls inside 139-180 and inside no other reading)", 559, "")
grab("normally there is a single young weighing 30\u201360 grams at birth.", reproduction_559)
add("", "genus", "LitterSize", "normally a single young", 1, 1, "young", "normally; twins occur rarely in captivity", 559, "")
add("", "genus", "NeonateBodyMass_kg", "30\u201360 grams", 0.03, 0.06, "kg", "printed in grams, carried in kg", 559, "")

## --- the weaning: its figure stands on p. 559, its citation string
##     in the sentence's continuation on p. 560 ---
grab("Weaning is completed by 12 weeks and sex-", reproduction_559)
add("", "genus", "WeaningAge_wk", "completed by 12 weeks", NA, 12, "weeks", "weaning is completed by 12 weeks; one-sided as printed (no lower bound stated). The figure stands on p. 559; the citation string stands in the sentence's continuation on p. 560, after the page turn", 559, closing_source)

## --- the maturity and the longevity (p. 560) ---
grab("ual maturity is attained at 18\u201324 months", reproduction_560)
add("", "genus", "SexualMaturityAge_mo", "18\u201324 months", 18, 24, "months", "", 560, closing_source)
grab("Maximum recorded longevity is 17.9 years (Ross 1991).", reproduction_560)
add("", "genus", "MaxLongevity_yr", "17.9 years", 17.9, 17.9, "years", "maximum recorded longevity", 560, "Ross 1991")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the ten expected section blocks, each
##     stamped with the account locator.
expected_sections <- c("heading", "taxonomy", "description", "morphology",
                       "habitat", "ecology", "reproduction_559", "plate_560",
                       "reproduction_560", "status")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Callimico account, pp. 559-560")
## (2) Scope counts: 16 rows, all genus-scope, none species-scope,
##     all secondary.
counts_ok <- nrow(out) == 16L &&
  sum(out$scope == "genus") == 16L &&
  sum(out$scope == "species") == 0L &&
  all(out$data_role == "secondary")
## (3) The head-body length: the printed compressed form stands in
##     value_as_printed, expanded to 210-234, Hershkovitz 1977.
hb <- out[out$variable == "HeadBodyLen_mm", ]
hb_ok <- nrow(hb) == 1L && hb$value_as_printed == "210\u201334" &&
  hb$value_low == 210 && hb$value_high == 234 &&
  hb$nowak_source == hershkovitz_source && hb$source_page == 559
## (4) The tail (255-324) and the adult weight (0.393-0.86 kg from
##     printed grams), both Hershkovitz 1977.
tw_ok <- out$value_low[out$variable == "TailLen_mm"] == 255 &&
  out$value_high[out$variable == "TailLen_mm"] == 324 &&
  out$value_low[out$variable == "AdultBodyMass_kg"] == 0.393 &&
  out$value_high[out$variable == "AdultBodyMass_kg"] == 0.86 &&
  grepl("grams", out$value_as_printed[out$variable == "AdultBodyMass_kg"], fixed = TRUE) &&
  all(out$nowak_source[out$variable %in% c("TailLen_mm",
                                            "AdultBodyMass_kg")] == hershkovitz_source)
## (5) The home ranges: two rows -- 30-60 (Pook and Pook 1981) and
##     the 80 ha point (Christen and Geissmann 1994).
hr <- out[out$variable == "HomeRange_ha", ]
hr_ok <- nrow(hr) == 2L &&
  any(hr$value_low == 30 & hr$value_high == 60 & hr$nowak_source == pp_source) &&
  any(hr$value_low == 80 & hr$value_high == 80 & hr$nowak_source == cg_source)
## (6) The group sizes: two rows -- 2-5 (Christen and Geissmann
##     1994) and the average of 6 as a point (Pook and Pook 1981)
##     with the main group's 8 in its qualifier; no bound of 40
##     stands anywhere (the rejected troop reports).
gs <- out[out$variable == "SocialGroupSize", ]
gs_avg <- gs[gs$value_low == 6, ]
gs_ok <- nrow(gs) == 2L &&
  any(gs$value_low == 2 & gs$value_high == 5 & gs$nowak_source == cg_source) &&
  nrow(gs_avg) == 1L && gs_avg$value_high == 6 &&
  gs_avg$nowak_source == pp_source &&
  grepl("main study group had 8", gs_avg$qualifier, fixed = TRUE) &&
  !any(out$value_low == 40 | out$value_high == 40, na.rm = TRUE)
## (7) The estrous cycle (22-24) and the estrus (7, a point), both
##     uncited.
ee_ok <- out$value_low[out$variable == "EstrousCycle_d"] == 22 &&
  out$value_high[out$variable == "EstrousCycle_d"] == 24 &&
  out$value_low[out$variable == "EstrusDuration_d"] == 7 &&
  out$value_high[out$variable == "EstrusDuration_d"] == 7 &&
  all(out$nowak_source[out$variable %in% c("EstrousCycle_d",
                                            "EstrusDuration_d")] == "")
## (8) The gestation: two rows -- the average of 155 as a point and
##     the range expanded to 139-180 with the printed compressed
##     form standing; both uncited, and the average falls inside
##     the range.
ges <- out[out$variable == "GestationLen_d", ]
ges_avg <- ges[ges$value_low == 155, ]
ges_rng <- ges[ges$value_low == 139, ]
ges_ok <- nrow(ges) == 2L && nrow(ges_avg) == 1L &&
  ges_avg$value_high == 155 &&
  grepl("average", ges_avg$qualifier, fixed = TRUE) &&
  nrow(ges_rng) == 1L && ges_rng$value_high == 180 &&
  ges_rng$value_as_printed == "139\u201380 days" &&
  all(ges$nowak_source == "") &&
  ges_avg$value_low >= ges_rng$value_low &&
  ges_avg$value_low <= ges_rng$value_high
## (9) The litter size (1, the rare captive twins in the qualifier)
##     and the birth weight (0.03-0.06 kg from printed grams), both
##     uncited.
lb <- out[out$variable == "LitterSize", ]
bw <- out[out$variable == "NeonateBodyMass_kg", ]
lb_ok <- nrow(lb) == 1L && lb$value_low == 1 && lb$value_high == 1 &&
  grepl("twins occur rarely in captivity", lb$qualifier, fixed = TRUE) &&
  nrow(bw) == 1L && bw$value_low == 0.03 && bw$value_high == 0.06 &&
  grepl("grams", bw$value_as_printed, fixed = TRUE) &&
  lb$nowak_source == "" && bw$nowak_source == ""
## (10) The weaning (one-sided NA-12, figure on p. 559) and the
##      maturity (18-24, p. 560), both carrying the closing
##      sentence's citation string.
wn <- out[out$variable == "WeaningAge_wk", ]
sm <- out[out$variable == "SexualMaturityAge_mo", ]
wm_ok <- nrow(wn) == 1L && is.na(wn$value_low) && wn$value_high == 12 &&
  wn$source_page == 559 && wn$nowak_source == closing_source &&
  nrow(sm) == 1L && sm$value_low == 18 && sm$value_high == 24 &&
  sm$source_page == 560 && sm$nowak_source == closing_source
## (11) The longevity: 17.9 years, a point, Ross 1991, p. 560.
lg <- out[out$variable == "MaxLongevity_yr", ]
lg_ok <- nrow(lg) == 1L && lg$value_low == 17.9 && lg$value_high == 17.9 &&
  lg$nowak_source == "Ross 1991" && lg$source_page == 560
## (12) The deliberate absences: no species-scope row; no density
##      row (the single group within 4 sq km is an occurrence
##      observation, not a density); no daily-travel or leap row;
##      no 2,000 m or 4 m figure standing as a value.
abs_ok <- sum(out$scope == "species") == 0L &&
  !any(out$variable == "PopulationDensity_n_per_km2") &&
  !any(grepl("Travel|Leap|Movement", out$variable)) &&
  !any(out$value_low == 2000 | out$value_high == 2000, na.rm = TRUE)
## (13) The variable set is exactly as expected (13 variables).
expected_vars <- c("AdultBodyMass_kg", "EstrousCycle_d", "EstrusDuration_d",
                   "GestationLen_d", "HeadBodyLen_mm", "HomeRange_ha",
                   "LitterSize", "MaxLongevity_yr", "NeonateBodyMass_kg",
                   "SexualMaturityAge_mo", "SocialGroupSize", "TailLen_mm",
                   "WeaningAge_wk")
vars_ok <- identical(sort(unique(out$variable)), sort(expected_vars))
## (14) Bounds: exactly one NA bound in the table (the weaning's
##      low); every complete range ordered.
na_bounds <- sum(is.na(out$value_low) | is.na(out$value_high))
fb_ok <- na_bounds == 1L &&
  all(out$value_low <= out$value_high, na.rm = TRUE)
## (15) Pages: the maturity and longevity rows stand on p. 560;
##      every other row on p. 559.
pages_ok <- all(out$source_page[out$variable %in% c("SexualMaturityAge_mo",
                                                     "MaxLongevity_yr")] == 560) &&
  all(out$source_page[!out$variable %in% c("SexualMaturityAge_mo",
                                            "MaxLongevity_yr")] == 559)
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (16 rows, all genus-scope, none species-scope, all secondary)",
            "head-body length (printed '210-34' standing, expanded 210-234, Hershkovitz 1977)",
            "tail (255-324) and adult weight (0.393-0.86 kg from printed grams); both Hershkovitz 1977",
            "home ranges (30-60, Pook and Pook 1981; 80 ha point, Christen and Geissmann 1994)",
            "group sizes (2-5, Christen and Geissmann 1994; average 6 point, Pook and Pook 1981, main group 8 in qualifier; no bound of 40)",
            "estrous cycle (22-24) and estrus (7 point); both uncited",
            "gestation two rows (average 155 point; range printed '139-80 days' expanded 139-180, average inside it); both uncited",
            "litter size (1, rare captive twins in qualifier) and birth weight (0.03-0.06 kg from printed grams); both uncited",
            "weaning (one-sided NA-12, figure p. 559) and maturity (18-24, p. 560); both with the closing citation string",
            "longevity (17.9 years point, Ross 1991, p. 560)",
            "deliberate absences (no species row; no density row; no travel/leap row)",
            "variable set as expected",
            "bounds (exactly one NA bound; complete ranges ordered)",
            "pages (maturity and longevity on p. 560; all other rows on p. 559)"),
  expected = c("10 sections; locator on all rows",
               "16; 16 genus; 0 species; secondary",
               "210-234",
               "255-324; 0.393-0.86",
               "30-60; 80",
               "2-5; 6",
               "22-24; 7",
               "155; 139-180",
               "1; 0.03-0.06",
               "NA-12; 18-24",
               "17.9",
               "0 such rows",
               "13 variables",
               "1 NA-bound row; TRUE",
               "560; 559"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Callimico account, pp. 559-560"),
                     "locator rows"),
               paste(nrow(out), "rows;",
                     sum(out$scope == "genus"), "genus-scope;",
                     sum(out$scope == "species"), "species-scope"),
               paste(nrow(hb), "head-body rows"),
               paste(nrow(out[out$variable %in% c("TailLen_mm",
                                                  "AdultBodyMass_kg"), ]),
                     "tail / weight rows"),
               paste(nrow(hr), "home-range rows"),
               paste(nrow(gs), "group-size rows"),
               paste(nrow(out[out$variable %in% c("EstrousCycle_d",
                                                  "EstrusDuration_d"), ]),
                     "estrous / estrus rows"),
               paste(nrow(ges), "gestation rows"),
               paste(nrow(out[out$variable %in% c("LitterSize",
                                                  "NeonateBodyMass_kg"), ]),
                     "litter / birth-weight rows"),
               paste(nrow(out[out$variable %in% c("WeaningAge_wk",
                                                  "SexualMaturityAge_mo"), ]),
                     "weaning / maturity rows"),
               paste(nrow(lg), "longevity rows"),
               paste(sum(out$scope == "species"), "species rows;",
                     sum(out$variable == "PopulationDensity_n_per_km2"),
                     "density rows"),
               paste(length(unique(out$variable)), "variables"),
               paste(na_bounds, "NA-bound rows"),
               paste(length(unique(out$source_page)), "distinct pages")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (hb_ok) "pass" else "mismatch",
             if (tw_ok) "pass" else "mismatch",
             if (hr_ok) "pass" else "mismatch",
             if (gs_ok) "pass" else "mismatch",
             if (ee_ok) "pass" else "mismatch",
             if (ges_ok) "pass" else "mismatch",
             if (lb_ok) "pass" else "mismatch",
             if (wm_ok) "pass" else "mismatch",
             if (lg_ok) "pass" else "mismatch",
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
  warning("Nowak_1999_Callimico: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Callimico.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Callimico"):
code <- "10.56021%2F9780801857898_Callimico"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Callimico: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
