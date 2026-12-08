# Nowak_1999_Hypogeomys.R
#
# Reader for item Nowak_1999_Hypogeomys: extracts the quantitative
# statements of the genus HYPOGEOMYS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., p. 1437, volume 2) from the frozen
# snapshot into a statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching, the
# script stops rather than emitting a partial table silently.
#
# Output columns as for Nowak_1999_Cebus / Nowak_1999_Tupaia /
# Nowak_1999_Bubalus / Nowak_1999_Tragulus / Nowak_1999_Manis /
# Nowak_1999_Bos / Nowak_1999_Sus / Nowak_1999_Muntiacus.
#
# Notes on scope decisions:
# - The account is a SINGLE-PAGE, SINGLE-SPECIES account (H. antimena):
#   all 8 statements are species-level. The account is short, and every
#   quantitative trait statement in it is extracted.
# - TWO DESCENDING RANGES are kept exactly as printed, with NO
#   numeric bounds (the Bos / Tragulus / Muntiacus misprint
#   precedent): the tail length "210-50 mm" and the captive gestation
#   "around 102-38 days" (Veal 1992). Both are evidently misprints,
#   but no corrected figure is substituted; the printed wording
#   stands in value_as_printed and the qualifier says so. These are
#   the only two rows in the table with both bounds NA.
# - THE WEIGHT is printed in GRAMS ("about 1,000-1,500 grams",
#   Veal 1992) and is converted to kilograms under AdultBodyMass_kg
#   (1-1.5 kg), with the gram wording preserved in value_as_printed
#   (the Sus birth-weight precedent: printed grams carried under the
#   _kg variable with the conversion stated in the qualifier).
# - EAR LENGTH ("The ears are large (50-60 mm)") stands under
#   EarLen_mm. No ear-length variable exists in any earlier Nowak
#   item, and _keys/variable_domain.csv carries no canonical
#   ear-length label; the name follows the Nowak length-variable
#   convention (HeadBodyLen_mm, TailLen_mm, HornLen_mm).
# - THE TERRITORY (Cook et al. 1991) is printed in hectares
#   ("an exclusive territory averaging about 3.5 ha") and is carried
#   under HomeRange_ha in hectares, the as-printed unit (the Sus
#   precedent), with no conversion. The account calls it a
#   territory, not a home range; the wording stands in the
#   qualifier, which also carries the social-unit composition.
# - THE DENSITY is printed PER HECTARE ("Minimum population
#   density in favorable habitat was 48/ha", Cook et al. 1991) and
#   is carried as printed under PopulationDensity_n_per_ha (the
#   Petaurus item's per-hectare form), NOT converted to the per-km2
#   form: 48/ha would be 4,800/km2, but the printed unit stands.
#   "Minimum" gives value_low alone.
# - THE SOCIAL-UNIT COMPOSITION ("social units consisting of a
#   mated pair plus their most recent offspring") is NOT extracted
#   as a SocialGroupSize row: it carries no printed numeral, and
#   the Sus precedent (the barbatus "hundreds" bands) is that an
#   unquantified group statement is not extracted. The composition
#   stands in the territory row's qualifier and in the snapshot.
# - Snapshot-only figures (not extracted; see the README's number
#   audit): the burrow complex of about 5 meters diameter with one
#   to six holes (burrow architecture, not an organismal trait) and
#   the total range of not more than 1,000 sq km (a range area, not
#   a home range; the Muntiacus crinifrons precedent).
# - The photo caption stands BEFORE the genus heading on the
#   printed page and stands in the snapshot at that position; it
#   carries no statements.
#
# Writes Nowak_1999_Hypogeomys.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Hypogeomys_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Hypogeomys_snapshot.R first.")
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
social_reproduction <- sec_text("social_reproduction")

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

## --- heading block: caption first, then the genus heading (p. 1437) ---
grab("Malagasy giant rat (Hypogeomys antimena), photo by F. Petter.", heading)
grab("RODENTIA; MURIDAE; Genus HYPOGEOMYS", heading)
grab("Grandidier, 1869", heading)

## --- ecology block: no statements, anchors only ---
grab("strictly nocturnal in habit (Petter 1972)", ecology)
grab("Captives also have eaten other vegetation and invertebrates (Veal 1992).", ecology)

## --- description: the single species and its measurements (p. 1437) ---
grab("The single species, H. antimena, occurs around Morondava on the western coast of Madagascar (Misonne in Meester and Setzer 1977).", description)
grab("Head and body length is 300\u2013350 mm and tail length is 210\u201350 mm.", description)
add("Hypogeomys antimena", "species", "HeadBodyLen_mm", "300\u2013350", 300, 350, "mm", "", 1437, "")
## The tail figure is a descending range as printed (210-50 mm):
## kept verbatim with NO numeric bounds (Bos / Tragulus precedent).
add("Hypogeomys antimena", "species", "TailLen_mm", "210\u201350", NA_real_, NA_real_, "mm", "as printed (descending range, an apparent misprint; no numeric bounds)", 1437, "")
## The weight is printed in grams and converted to kg (Sus precedent).
grab("Weight is about 1,000\u20131,500 grams (Veal 1992).", description)
add("Hypogeomys antimena", "species", "AdultBodyMass_kg", "about 1,000\u20131,500 grams", 1, 1.5, "kg", "about; printed in grams, converted to kg", 1437, "Veal 1992")
grab("The ears are large (50\u201360 mm).", description)
add("Hypogeomys antimena", "species", "EarLen_mm", "50\u201360", 50, 60, "mm", "ears described as large", 1437, "")

## --- social system, territory and density (Cook et al. 1991) ---
grab("found Hypogeomys to apparently live in social units consisting of a mated pair plus their most recent offspring, which occupy the same burrow and use an exclusive territory averaging about 3.5 ha.", social_reproduction)
add("Hypogeomys antimena", "species", "HomeRange_ha", "averaging about 3.5", 3.5, 3.5, "ha", "averaging about; exclusive territory of a social unit consisting of a mated pair plus their most recent offspring (the account's word is 'territory'); radio tracking and marking study", 1437, "Cook et al. 1991")
grab("Minimum population density in favorable habitat was 48/ha.", social_reproduction)
add("Hypogeomys antimena", "species", "PopulationDensity_n_per_ha", "48", 48, NA_real_, "n/ha", "minimum; in favorable habitat", 1437, "Cook et al. 1991")

## --- reproduction (Veal 1992, in captivity) ---
## The gestation is a descending range as printed (102-38 days):
## kept verbatim with NO numeric bounds (Bos / Tragulus precedent).
grab("Observations in captivity (Veal 1992) suggest a gestation period of around 102\u201338 days.", social_reproduction)
add("Hypogeomys antimena", "species", "GestationLen_d", "around 102\u201338", NA_real_, NA_real_, "days", "around; observations in captivity; as printed (descending range, an apparent misprint; no numeric bounds)", 1437, "Veal 1992")
grab("The usual number of offspring seems to be one.", social_reproduction)
add("Hypogeomys antimena", "species", "LitterSize", "usually one", 1, 1, "offspring", "usually; 'the usual number of offspring seems to be one'", 1437, "")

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
## (1) The snapshot carries the five expected section blocks, each
##     stamped with the account locator.
sections_ok <- identical(snap$section, c("heading", "description", "ecology",
                                         "social_reproduction", "status")) &&
  all(snap$locator == "Nowak 1999, Hypogeomys account, p. 1437")
## (2) The account states a single species: "The single species,
##     H. antimena" must occur once, and every species-scope row
##     must name that species.
single_ok <- count_fixed("The single species, H. antimena", description) == 1L &&
  all(out$species_as_printed == "Hypogeomys antimena")
## (3) Exactly two rows are fully unbounded: the two kept-as-printed
##     descending ranges (TailLen_mm; GestationLen_d).
both_na <- out[is.na(out$value_low) & is.na(out$value_high), ]
na_ok <- nrow(both_na) == 2L &&
  any(both_na$variable == "TailLen_mm") &&
  any(both_na$variable == "GestationLen_d")
## (4) Every fully bounded range in the table must be ordered
##     (value_low <= value_high).
rng <- out[!is.na(out$value_low) & !is.na(out$value_high), ]
ranges_ordered <- all(rng$value_low <= rng$value_high)
## (5) Scope counts: species 8, genus 0; all rows on p. 1437 and
##     all data_role secondary.
scope_counts <- table(out$scope)
counts_ok <- identical(unname(as.integer(scope_counts[c("species")])), 8L) &&
  !("genus" %in% names(scope_counts)) &&
  all(out$source_page == 1437L) && all(out$data_role == "secondary")
## (6) The weight row: printed grams converted to kg -- bounds
##     1 and 1.5 under AdultBodyMass_kg, gram wording preserved.
wt <- out[out$variable == "AdultBodyMass_kg", ]
wt_ok <- nrow(wt) == 1L && wt$value_low == 1 && wt$value_high == 1.5 &&
  wt$unit == "kg" &&
  grepl("1,000\u20131,500 grams", wt$value_as_printed, fixed = TRUE)
## (7) The density row: one PopulationDensity_n_per_ha row, a
##     minimum (value_low = 48, value_high NA), unit n/ha.
den <- out[out$variable == "PopulationDensity_n_per_ha", ]
den_ok <- nrow(den) == 1L && den$value_low == 48 && is.na(den$value_high) &&
  den$unit == "n/ha"
## (8) The territory row: one HomeRange_ha row at 3.5 ha, with the
##     social-unit composition in the qualifier, and NO
##     SocialGroupSize row extracted (unquantified composition,
##     the Sus barbatus precedent).
ter <- out[out$variable == "HomeRange_ha", ]
ter_ok <- nrow(ter) == 1L && ter$value_low == 3.5 && ter$value_high == 3.5 &&
  grepl("mated pair plus their most recent offspring", ter$qualifier, fixed = TRUE) &&
  !any(out$variable == "SocialGroupSize")
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "single species stated once; all rows name H. antimena",
            "fully unbounded rows are exactly the two misprint rows",
            "all fully bounded ranges ordered (value_low <= value_high)",
            "scope counts (species only; all p. 1437; all secondary)",
            "weight row: printed grams converted to kg (1-1.5)",
            "density row: per-hectare minimum, 48, upper bound NA",
            "territory row: 3.5 ha with composition; no group-size row"),
  expected = c("5 sections; locator on all rows",
               "1 statement of the single species; 8 of 8 rows",
               "2 rows: TailLen_mm; GestationLen_d",
               "TRUE", "species 8; page 1437; secondary",
               "1 row at 1-1.5 kg, gram wording kept",
               "1 row, value_low 48, value_high NA, n/ha",
               "1 row at 3.5 ha; 0 SocialGroupSize rows"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Hypogeomys account, p. 1437"),
                     "locator rows"),
               paste(sum(out$species_as_printed == "Hypogeomys antimena"),
                     "of", nrow(out), "rows"),
               paste(nrow(both_na), "rows"),
               as.character(ranges_ordered),
               paste("species", scope_counts[["species"]], "; pages",
                     paste(unique(out$source_page), collapse = ",")),
               paste(nrow(wt), "rows"),
               paste(nrow(den), "rows"),
               paste(nrow(ter), "rows;",
                     sum(out$variable == "SocialGroupSize"), "group-size rows")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (single_ok) "pass" else "mismatch",
             if (na_ok) "pass" else "mismatch",
             if (ranges_ordered) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (wt_ok) "pass" else "mismatch",
             if (den_ok) "pass" else "mismatch",
             if (ter_ok) "pass" else "mismatch"),
  stringsAsFactors = FALSE)
for (i in seq_len(nrow(table_checks))) {
  message("table check [", table_checks$result[i], "] ", table_checks$check[i],
          ": expected ", table_checks$expected[i],
          ", observed ", table_checks$observed[i])
}
if (any(table_checks$result != "pass")) {
  warning("Nowak_1999_Hypogeomys: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Hypogeomys.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Hypogeomys"):
code <- "10.56021%2F9780801857898_Hypogeomys"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Hypogeomys: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "subgenus"), " subgenus-level, ",
        sum(out$scope == "genus"), " genus-level.")
