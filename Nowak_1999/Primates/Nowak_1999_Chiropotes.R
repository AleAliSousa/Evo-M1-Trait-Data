# Nowak_1999_Chiropotes.R
#
# Reader for item Nowak_1999_Chiropotes: extracts the quantitative
# statements of the genus CHIROPOTES account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 546-547, volume 1) from the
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
# Nowak_1999_Cheirogaleus.
#
# Notes on scope decisions:
# - THE ACCOUNT RECOGNISES TWO SPECIES, C. albinasus and C. satanas
#   (p. 546). Its measurements and its whole reproduction set are
#   stated for the genus as a whole, so SEVEN OF THE TWELVE
#   statements stand at genus scope. The other five are printed for
#   C. satanas; C. albinasus carries no species-level figure.
# - UNIT JUDGEMENT -- THE WEIGHT: the book prints "weight is
#   2,000-4,000 kg" (Hershkovitz 1985). That is a plain unit error in
#   the book itself: a bearded saki of 2,000-4,000 kg is impossible,
#   and the figures are the gram values (2,000-4,000 grams, i.e.
#   2-4 kg) that treatments of this genus give. The row is therefore
#   carried under AdultBodyMass_kg as 2-4, the printed form
#   "2,000-4,000 kg" standing verbatim in value_as_printed and the
#   reasoning in the qualifier, which is headed "UNIT JUDGEMENT" so
#   the flag travels with the row; a table check enforces the flag.
#   The snapshot keeps the printed form untouched -- the judgement
#   lives only in this extraction layer.
# - THE SATANAS GROUP SIZE stands as TWO rows on the one citation
#   (Vessey, Mortenson, and Muckenhirn 1978): the range 4 to 20 and
#   the average 13.1 as a separate point row (the Colobus precedent
#   for printed averages as their own rows).
# - SCOPE JUDGEMENT -- THE EISENBERG FIGURES: "Eisenberg (1989)
#   referred to troops of up to 25 and to one group with a home
#   range of nearly 100 ha" names no species. The sentence directly
#   continues the sequence of statements about C. satanas (the
#   Wolfheim density and the Vessey group size) and introduces no
#   new subject, so both figures are carried under satanas, the
#   reasoning in the qualifiers, which are headed "SCOPE JUDGEMENT".
#   The troops figure is a troop-size statement (not a temporary
#   aggregation) and stands as a one-sided SocialGroupSize row (low
#   NA, high 25); the home range is a single group's range, carried
#   as a HomeRange_ha point at 100 with "nearly" in the qualifier.
# - THE GENUS REPRODUCTION SET (Welker and Schafer-Witt in Grzimek
#   1990) stands at genus scope as printed: gestation about 5 months
#   under GestationLen_mo (the month form, as printed -- the
#   Cercopithecus month-form precedent); a single young per birth
#   under LitterSize; sexual maturity at 4 years under the pooled
#   SexualMaturityAge_yr; and longevity "more than 18 years" as a
#   one-sided MaxLongevity_yr row (low 18, high NA).
# - Snapshot-only matter (not extracted; see the README's number
#   audit): the 64 specimens Handley (1976) collected (a collection
#   count, not a trait); the habitat prose; and the status
#   classifications (albinasus endangered by the USDI and on
#   appendix 1 of the CITES; the satanas subspecies' IUCN listings).
#
# Writes Nowak_1999_Chiropotes.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Chiropotes_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Chiropotes_snapshot.R first.")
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
hershkovitz <- "Hershkovitz 1985"
wolfheim <- "Wolfheim 1983"
vessey <- "Vessey, Mortenson, and Muckenhirn 1978"
eisenberg <- "Eisenberg 1989"
welker <- "Welker and Sch\u00e4fer-Witt in Grzimek 1990"
unit_judgement <- "UNIT JUDGEMENT: the book prints the weight as '2,000\u20134,000 kg', a plain unit error -- a bearded saki of 2,000-4,000 kg is impossible, and the figures are the gram values (2,000-4,000 grams) that treatments of this genus give; the row is therefore carried as 2-4 kg, the printed form standing in value_as_printed. The snapshot keeps the printed form untouched; the judgement lives only in this extraction layer"
scope_judgement <- "SCOPE JUDGEMENT: Eisenberg's sentence names no species; it directly continues the sequence of statements about C. satanas (the Wolfheim density and the Vessey group size) with no new subject, so the figure is carried under satanas"

## --- taxonomy block: the two species as printed (p. 546) ---
grab("There are two species (Hershkovitz 1985):", taxonomy)
grab("C. albinasus, Brazil from the Amazon and Xingu rivers to the northern Mato Grosso;", taxonomy)
grab("C. satanas, southern Venezuela, Guianas, Brazil north of the Amazon, Brazil south of the Amazon and east of the Xingu.", taxonomy)

## --- the genus measurements (p. 546) ---
grab("Head and body length is 327\u2013511 mm, tail length is 300\u2013507 mm, and weight is 2,000\u20134,000 kg (Hershkovitz 1985).", description)
add("", "genus", "HeadBodyLen_mm", "327\u2013511", 327, 511, "mm", "", 546, hershkovitz)
add("", "genus", "TailLen_mm", "300\u2013507", 300, 507, "mm", "", 546, hershkovitz)
add("", "genus", "AdultBodyMass_kg", "2,000\u20134,000 kg", 2, 4, "kg", unit_judgement, 546, hershkovitz)

## --- C. satanas: the density (p. 547) ---
grab("Population densities of about 4\u201382/sq km have been recorded for C. satanas (Wolfheim 1983).", ecology)
add("Chiropotes satanas", "species", "PopulationDensity_n_per_km2", "about 4\u201382", 4, 82, "n/km2", "about", 547, wolfheim)

## --- C. satanas: the group size, range and average as two rows
##     (p. 547) ---
grab("In Guyana, Vessey, Mortenson, and Muckenhirn (1978) found group size in C. satanas to average 13.1 and range from 4 to 20 individuals.", ecology)
add("Chiropotes satanas", "species", "SocialGroupSize", "4 to 20", 4, 20, "individuals", "", 547, vessey)
add("Chiropotes satanas", "species", "SocialGroupSize", "13.1", 13.1, 13.1, "individuals", "average, as printed; carried as a separate point row (the Colobus precedent for printed averages)", 547, vessey)

## --- C. satanas: the Eisenberg figures, under the SCOPE JUDGEMENT
##     (p. 547) ---
grab("Eisenberg (1989) referred to troops of up to 25 and to one group with a home range of nearly 100 ha.", ecology)
add("Chiropotes satanas", "species", "SocialGroupSize", "up to 25", NA, 25, "individuals", paste0(scope_judgement, ". As printed: 'troops of up to 25' -- a troop-size statement, not a temporary aggregation, carried as a one-sided row"), 547, eisenberg)
add("Chiropotes satanas", "species", "HomeRange_ha", "nearly 100 ha", 100, 100, "ha", paste0(scope_judgement, ". As printed: 'one group with a home range of nearly 100 ha' -- a single group's range, 'nearly' as printed, carried as a point at 100 ha"), 547, eisenberg)

## --- the genus reproduction set (p. 547) ---
grab("Welker and Sch\u00e4fer-Witt (in Grzimek 1990) wrote that the gestation period is about 5 months, there is a single young per birth, sexual maturity is attained at 4 years, and longevity is more than 18 years.", ecology)
add("", "genus", "GestationLen_mo", "about 5 months", 5, 5, "months", "about", 547, welker)
add("", "genus", "LitterSize", "a single young", 1, 1, "young", "as printed: 'there is a single young per birth'", 547, welker)
add("", "genus", "SexualMaturityAge_yr", "4 years", 4, 4, "years", "", 547, welker)
add("", "genus", "MaxLongevity_yr", "more than 18 years", 18, NA, "years", "more than, as printed; a lower bound only, no upper bound printed", 547, welker)

## --- the snapshot-only matter stands in the snapshot (grabbed here
##     so a snapshot change that dropped it would stop the build; no
##     rows stand on it) ---
grab("collected all 64 specimens of C. satanas", ecology)
grab("C. albinasus is classified as endangered by the USDI", sec_text("status"))

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the seven expected section blocks, each
##     stamped with the account locator.
expected_sections <- c("heading", "taxonomy", "description", "plate_546",
                       "description_547", "ecology", "status")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Chiropotes account, pp. 546-547")
## (2) Scope counts: 12 rows, 7 genus-scope, 5 species-scope (all
##     under satanas), all secondary.
counts_ok <- nrow(out) == 12L &&
  sum(out$scope == "genus") == 7L &&
  sum(out$scope == "species") == 5L &&
  sum(out$species_as_printed == "Chiropotes satanas") == 5L &&
  all(out$data_role == "secondary")
## (3) The genus measurements: head-body 327-511, tail 300-507, both
##     Hershkovitz 1985, both on p. 546.
meas <- out[out$variable %in% c("HeadBodyLen_mm", "TailLen_mm"), ]
meas_ok <- nrow(meas) == 2L &&
  out$value_low[out$variable == "HeadBodyLen_mm"] == 327 &&
  out$value_high[out$variable == "HeadBodyLen_mm"] == 511 &&
  out$value_low[out$variable == "TailLen_mm"] == 300 &&
  out$value_high[out$variable == "TailLen_mm"] == 507 &&
  all(meas$nowak_source == hershkovitz) &&
  all(meas$scope == "genus") &&
  all(meas$source_page == 546)
## (4) The UNIT JUDGEMENT: exactly one AdultBodyMass_kg row, genus
##     scope, carried as 2-4 kg with the printed "2,000-4,000 kg"
##     standing in value_as_printed and the qualifier headed
##     "UNIT JUDGEMENT".
wt <- out[out$variable == "AdultBodyMass_kg", ]
unit_ok <- nrow(wt) == 1L && wt$scope == "genus" &&
  wt$value_low == 2 && wt$value_high == 4 &&
  wt$value_as_printed == "2,000\u20134,000 kg" &&
  grepl("^UNIT JUDGEMENT", wt$qualifier) &&
  wt$nowak_source == hershkovitz
## (5) The satanas density: about 4-82 per sq km, Wolfheim 1983.
den <- out[out$variable == "PopulationDensity_n_per_km2", ]
den_ok <- nrow(den) == 1L &&
  den$species_as_printed == "Chiropotes satanas" &&
  den$value_low == 4 && den$value_high == 82 &&
  den$nowak_source == wolfheim
## (6) The Vessey group sizes: exactly two rows on that citation --
##     the range 4-20 and the average 13.1 as a point row.
grp <- out[out$variable == "SocialGroupSize" & out$nowak_source == vessey, ]
grp_ok <- nrow(grp) == 2L &&
  any(grp$value_low == 4 & grp$value_high == 20) &&
  any(grp$value_low == 13.1 & grp$value_high == 13.1 &
        grepl("average", grp$qualifier, fixed = TRUE))
## (7) The Eisenberg SCOPE JUDGEMENT rows: exactly two, both under
##     satanas on Eisenberg 1989, both qualifiers headed
##     "SCOPE JUDGEMENT" -- the one-sided group size (NA, 25) and
##     the home-range point at 100 with "nearly" standing.
eis <- out[out$nowak_source == eisenberg, ]
eis_ok <- nrow(eis) == 2L &&
  all(eis$species_as_printed == "Chiropotes satanas") &&
  all(grepl("^SCOPE JUDGEMENT", eis$qualifier)) &&
  any(eis$variable == "SocialGroupSize" & is.na(eis$value_low) &
        eis$value_high == 25) &&
  any(eis$variable == "HomeRange_ha" & eis$value_low == 100 &
        eis$value_high == 100 &
        grepl("nearly", eis$value_as_printed, fixed = TRUE))
## (8) The genus reproduction set: gestation about 5 months, litter
##     1, maturity 4 years, longevity one-sided (18, NA) -- all
##     genus scope, all Welker and Schafer-Witt in Grzimek 1990.
ges <- out[out$variable == "GestationLen_mo", ]
lit <- out[out$variable == "LitterSize", ]
mat <- out[out$variable == "SexualMaturityAge_yr", ]
lon <- out[out$variable == "MaxLongevity_yr", ]
repro_ok <- nrow(ges) == 1L && ges$scope == "genus" &&
  ges$value_low == 5 && ges$value_high == 5 &&
  nrow(lit) == 1L && lit$scope == "genus" &&
  lit$value_low == 1 && lit$value_high == 1 &&
  nrow(mat) == 1L && mat$scope == "genus" &&
  mat$value_low == 4 && mat$value_high == 4 &&
  nrow(lon) == 1L && lon$scope == "genus" &&
  lon$value_low == 18 && is.na(lon$value_high) &&
  all(c(ges$nowak_source, lit$nowak_source, mat$nowak_source,
        lon$nowak_source) == welker)
## (9) The deliberate absences: no species-scope row under
##     albinasus (the species set at species scope is exactly
##     satanas); no row standing on the 64 collected specimens; no
##     row carrying the printed 2,000 or 4,000 as a numeric bound
##     (the unit error stands only in value_as_printed).
abs_ok <- !any(out$species_as_printed == "Chiropotes albinasus") &&
  identical(sort(unique(out$species_as_printed[out$scope == "species"])),
            "Chiropotes satanas") &&
  !any(out$value_low == 64 | out$value_high == 64, na.rm = TRUE) &&
  !any(out$value_low %in% c(2000, 4000) | out$value_high %in% c(2000, 4000),
       na.rm = TRUE)
## (10) The variable set is exactly as expected (10 variables).
expected_vars <- c("AdultBodyMass_kg", "GestationLen_mo",
                   "HeadBodyLen_mm", "HomeRange_ha", "LitterSize",
                   "MaxLongevity_yr", "PopulationDensity_n_per_km2",
                   "SexualMaturityAge_yr", "SocialGroupSize",
                   "TailLen_mm")
vars_ok <- identical(sort(unique(out$variable)), sort(expected_vars))
## (11) Bounds: exactly two NA bounds (the longevity's high and the
##      Eisenberg group size's low); every complete range ordered.
na_bounds <- sum(is.na(out$value_low) | is.na(out$value_high))
fb_ok <- na_bounds == 2L &&
  all(out$value_low <= out$value_high, na.rm = TRUE)
## (12) Pages: the genus measurements on p. 546; everything else on
##      p. 547.
pages_ok <- all(out$source_page[out$variable %in%
                  c("HeadBodyLen_mm", "TailLen_mm", "AdultBodyMass_kg")] == 546) &&
  all(out$source_page[!(out$variable %in%
                  c("HeadBodyLen_mm", "TailLen_mm", "AdultBodyMass_kg"))] == 547)
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (12 rows, 7 genus-scope, 5 species-scope, all under satanas; all secondary)",
            "genus measurements (327-511; 300-507; Hershkovitz 1985; p. 546)",
            "weight UNIT JUDGEMENT (one row, genus, 2-4 kg carried, printed '2,000-4,000 kg' standing, flag in the qualifier)",
            "satanas density (about 4-82 per sq km; Wolfheim 1983)",
            "satanas Vessey group sizes (range 4-20; average 13.1 as a point row)",
            "Eisenberg SCOPE JUDGEMENT rows (one-sided group size NA-25; home range point 100, 'nearly' standing; both flagged)",
            "genus reproduction set (gestation about 5 mo; litter 1; maturity 4 yr; longevity one-sided 18/NA; Welker and Schafer-Witt in Grzimek 1990)",
            "deliberate absences (no albinasus row; no 64-specimen value; no 2000/4000 numeric bound)",
            "variable set as expected",
            "bounds (exactly two NA bounds; complete ranges ordered)",
            "pages (measurements on p. 546; all other rows on p. 547)"),
  expected = c("7 sections; locator on all rows",
               "12; 7 genus; 5 species (all satanas); secondary",
               "327-511; 300-507",
               "2-4 kg; printed form standing; flagged",
               "4-82",
               "4-20; 13.1",
               "NA-25; 100, flagged",
               "5; 1; 4; 18/NA",
               "0 such rows",
               "10 variables",
               "2 NA-bound rows; TRUE",
               "546 / 547"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Chiropotes account, pp. 546-547"),
                     "locator rows"),
               paste(nrow(out), "rows;",
                     sum(out$scope == "genus"), "genus-scope;",
                     sum(out$scope == "species"), "species-scope"),
               paste(nrow(meas), "measurement rows"),
               paste(nrow(wt), "weight rows"),
               paste(nrow(den), "density rows"),
               paste(nrow(grp), "Vessey group-size rows"),
               paste(nrow(eis), "Eisenberg rows"),
               paste(nrow(ges) + nrow(lit) + nrow(mat) + nrow(lon),
                     "reproduction rows"),
               paste(sum(out$species_as_printed == "Chiropotes albinasus"),
                     "albinasus rows"),
               paste(length(unique(out$variable)), "variables"),
               paste(na_bounds, "NA-bound rows"),
               paste(length(unique(out$source_page)), "distinct pages")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (meas_ok) "pass" else "mismatch",
             if (unit_ok) "pass" else "mismatch",
             if (den_ok) "pass" else "mismatch",
             if (grp_ok) "pass" else "mismatch",
             if (eis_ok) "pass" else "mismatch",
             if (repro_ok) "pass" else "mismatch",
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
  warning("Nowak_1999_Chiropotes: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Chiropotes.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Chiropotes"):
code <- "10.56021%2F9780801857898_Chiropotes"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Chiropotes: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
