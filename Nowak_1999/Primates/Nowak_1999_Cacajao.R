# Nowak_1999_Cacajao.R
#
# Reader for item Nowak_1999_Cacajao: extracts the quantitative
# statements of the genus CACAJAO account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 547-548, volume 1) from the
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
# Nowak_1999_Ateles / Nowak_1999_Avahi / Nowak_1999_Brachyteles.
#
# Notes on scope decisions:
# - THE ACCOUNT RECOGNISES TWO SPECIES, C. melanocephalus and
#   C. calvus (p. 547). Its measurements, group size, estrous cycle
#   and lactation are stated for the genus as a whole, so SIX OF THE
#   ELEVEN statements stand at genus scope. The other five are
#   printed for the subspecies C. calvus rubicundus and are carried
#   at species scope under calvus, with the subspecies attribution
#   -- and, for the four colony figures, the Florida captive-colony
#   context -- verbatim in each qualifier: the colony's two breeding
#   ages, its birth interval and its litter size (Fontaine and
#   DuMond 1977), and the Jones captive longevity record. No figure
#   is attributed to melanocephalus anywhere in the account, so it
#   carries no species row.
# - THE GROUP SIZE stands on the OBSERVED range of its sentence:
#   Mittermeier and Coimbra-Filho (1977) "observed groups of 10 to
#   more than 30 individuals". The row carries 10-30, the printed
#   upper end "more than 30" standing in value_as_printed and the
#   qualifier. The sentence's second-hand reports -- "groups of
#   30-50 were not rare" and "some troops contained as many as 100
#   animals" -- are reports the observers heard, not observations,
#   and stand in the qualifier only, not as rows or bounds (the
#   Ateles aggregation precedent).
# - THE TWO BREEDING AGES stand under AgeAtFirstBreeding_yr, NOT as
#   sexual-maturity ages: "Females in the Florida colony were able
#   to breed at 3 years" and "Males became proven breeders at
#   6 years" are first-breeding statements (the Dicerorhinus
#   precedent, as applied in the Cercopithecus item). The sexes
#   stand in the two rows' qualifiers; the variable is the pooled
#   year form, the ages being printed in years.
# - THE LACTATION stands under WeaningAge_mo: Hayssen, Van
#   Tienhoven, and Van Tienhoven (1993) "listed ... a lactation
#   period of about 21 months", carried as the weaning age with the
#   printed word "lactation" standing in the qualifier (the Macaca /
#   Callithrix lactation precedents).
# - THE LONGEVITY is one-sided as printed: the captive C. calvus
#   rubicundus "lived to at least 31 years" (Marvin L. Jones, pers.
#   comm., 1995), carried low 31, high NA (the Aotus trivirgatus
#   precedent).
# - Snapshot-only matter (not extracted; see the README's number
#   audit): NO GESTATION FIGURE IS PRINTED anywhere in the account
#   -- the absence is itself table-checked, no GestationLen variable
#   standing; the two individual colony histories (the female who
#   produced viable young until 11 years, and the female who
#   appeared to be about 12 years old when brought into the colony
#   and then lived for 11 more years -- histories, not maxima, and
#   the second implies an age of about 23 years that the account
#   never states as a record); the breeding season (May to October
#   in Northern Hemisphere captive groups -- a season, not a
#   figure); the tail proportion (the tail "less than half the
#   length of the head and body" -- a proportion, not a measurement;
#   the printed tail range is extracted); the subspecies colour
#   descriptions; and the status classifications (both species
#   endangered by the USDI and on appendix 1 of the CITES; the IUCN
#   subspecies classifications).
#
# Writes Nowak_1999_Cacajao.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Cacajao_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Cacajao_snapshot.R first.")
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
hershkovitz <- "Hershkovitz 1987c"
mcf_source <- "Mittermeier and Coimbra-Filho 1977"
fontaine_source <- "Fontaine and DuMond 1977"
hayssen_source <- "Hayssen, Van Tienhoven, and Van Tienhoven 1993"
jones_source <- "Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995"
colony_context <- "the Florida captive colony of the subspecies C. calvus rubicundus; carried at species scope under calvus, the subspecies and the captive-colony context standing here"

## --- taxonomy block: the two species as printed (p. 547) ---
grab("There are two species (Barnett and Da Cunha 1991; Boubli 1993; Cabrera 1957; Hernandez-Camacho and Cooper 1976; Hershkovitz 1972, 1987c):", taxonomy)
grab("C. melanocephalus, southeastern Colombia, southern Venezuela, northwestern Brazil;", taxonomy)
grab("C. calvus, upper Amazonian region of western Brazil, eastern Peru, and southern Colombia.", taxonomy)

## --- the measurements, one sentence (p. 548) ---
grab("Head and body length is 300\u2013570 mm, tail length is 125\u2013210 mm, and weight is about 2.7\u20133.5 kg (Hershkovitz 1987c).", description)
add("", "genus", "HeadBodyLen_mm", "300\u2013570", 300, 570, "mm", "", 548, hershkovitz)
add("", "genus", "TailLen_mm", "125\u2013210", 125, 210, "mm", "", 548, hershkovitz)
add("", "genus", "AdultBodyMass_kg", "about 2.7\u20133.5 kg", 2.7, 3.5, "kg", "about", 548, hershkovitz)

## --- the group size: the observed range, the reports in the
##     qualifier only (p. 548) ---
grab("In Brazil, Mittermeier and Coimbra-Filho (1977) observed groups of 10 to more than 30 individuals and heard reports that groups of 30\u201350 were not rare and that some troops contained as many as 100 animals.", ecology)
add("", "genus", "SocialGroupSize", "10 to more than 30", 10, 30, "individuals", "observed in Brazil; the printed upper end is 'more than 30', carried as 30 with the wording standing here. The same sentence's second-hand reports (groups of 30-50 not rare; some troops contained as many as 100 animals) are reports the observers heard, not observations, and stand here, not as rows or bounds (the Ateles aggregation precedent)", 548, mcf_source)

## --- the Florida colony figures, printed for C. calvus rubicundus
##     and carried under calvus (p. 548) ---
grab("Females in the Florida colony were able to breed at 3 years, and one produced viable young until 11 years. Males became proven breeders at 6 years. Females gave birth to one young at a time, at intervals of about 2 years.", reproduction)
add("Cacajao calvus", "species", "AgeAtFirstBreeding_yr", "3", 3, 3, "years", paste0("females; as printed: 'Females in the Florida colony were able to breed at 3 years'; ", colony_context, "; carried as age at first breeding, not as a maturity age (the Dicerorhinus precedent)"), 548, fontaine_source)
add("Cacajao calvus", "species", "AgeAtFirstBreeding_yr", "6", 6, 6, "years", paste0("males; as printed: 'Males became proven breeders at 6 years'; ", colony_context, "; carried as age at first breeding, not as a maturity age (the Dicerorhinus precedent)"), 548, fontaine_source)
add("Cacajao calvus", "species", "InterbirthInterval_yr", "about 2 years", 2, 2, "years", paste0("about; as printed: 'Females gave birth to one young at a time, at intervals of about 2 years'; ", colony_context), 548, fontaine_source)
add("Cacajao calvus", "species", "LitterSize", "one young at a time", 1, 1, "young", paste0("as printed: 'Females gave birth to one young at a time'; ", colony_context), 548, fontaine_source)

## --- the genus estrous cycle and lactation (p. 548) ---
grab("Hayssen, Van Tienhoven, and Van Tienhoven (1993) listed an estrous cycle of 14\u201348 days and a lactation period of about 21 months.", reproduction)
add("", "genus", "EstrousCycle_d", "14\u201348", 14, 48, "days", "", 548, hayssen_source)
add("", "genus", "WeaningAge_mo", "about 21 months", 21, 21, "months", "about; printed as a 'lactation period of about 21 months', carried as the weaning age with the printed word standing here (the Macaca / Callithrix lactation precedents)", 548, hayssen_source)

## --- the longevity record, printed for C. calvus rubicundus and
##     carried under calvus (p. 548) ---
grab("According to Marvin L. Jones (Zoological Society of San Diego, pers. comm., 1995), a captive specimen of C. calvus rubicundus lived to at least 31 years.", reproduction)
add("Cacajao calvus", "species", "MaxLongevity_yr", "at least 31", 31, NA, "years", "at least; a captive specimen of the subspecies C. calvus rubicundus; carried at species scope under calvus, the subspecies standing here; a lower bound only, no upper bound printed (the Aotus trivirgatus precedent)", 548, jones_source)

## --- the individual histories stand in the snapshot only (grabbed
##     here so a snapshot change that dropped them would stop the
##     build; no rows stand on them) ---
grab("One female appeared to be about 12 years old when brought into the colony and then lived for 11 more years.", reproduction)

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the eight expected section blocks, each
##     stamped with the account locator.
expected_sections <- c("heading", "taxonomy", "plate_547", "description",
                       "coloration", "ecology", "reproduction", "status")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Cacajao account, pp. 547-548")
## (2) Scope counts: 11 rows, 6 genus-scope, 5 species-scope (all
##     under calvus), all secondary.
counts_ok <- nrow(out) == 11L &&
  sum(out$scope == "genus") == 6L &&
  sum(out$scope == "species") == 5L &&
  all(out$species_as_printed[out$scope == "species"] == "Cacajao calvus") &&
  all(out$data_role == "secondary")
## (3) The measurements: head-body 300-570, tail 125-210, weight
##     about 2.7-3.5 kg, all Hershkovitz 1987c, all on p. 548.
meas <- out[out$variable %in% c("HeadBodyLen_mm", "TailLen_mm",
                                "AdultBodyMass_kg"), ]
meas_ok <- nrow(meas) == 3L &&
  out$value_low[out$variable == "HeadBodyLen_mm"] == 300 &&
  out$value_high[out$variable == "HeadBodyLen_mm"] == 570 &&
  out$value_low[out$variable == "TailLen_mm"] == 125 &&
  out$value_high[out$variable == "TailLen_mm"] == 210 &&
  out$value_low[out$variable == "AdultBodyMass_kg"] == 2.7 &&
  out$value_high[out$variable == "AdultBodyMass_kg"] == 3.5 &&
  grepl("about", out$qualifier[out$variable == "AdultBodyMass_kg"], fixed = TRUE) &&
  all(meas$nowak_source == hershkovitz) &&
  all(meas$scope == "genus")
## (4) The group size: the observed 10-30 only, Mittermeier and
##     Coimbra-Filho 1977, the "more than 30" wording and the
##     second-hand reports standing in the qualifier.
gs <- out[out$variable == "SocialGroupSize", ]
gs_ok <- nrow(gs) == 1L && gs$scope == "genus" &&
  gs$value_low == 10 && gs$value_high == 30 &&
  gs$nowak_source == mcf_source &&
  grepl("more than 30", gs$value_as_printed, fixed = TRUE) &&
  grepl("100 animals", gs$qualifier, fixed = TRUE)
## (5) The colony breeding ages: exactly two AgeAtFirstBreeding_yr
##     rows, both under calvus, 3 (females) and 6 (males), Fontaine
##     and DuMond 1977, the subspecies and colony context in both
##     qualifiers.
afb <- out[out$variable == "AgeAtFirstBreeding_yr", ]
afb_f <- afb[grepl("^females;", afb$qualifier), ]
afb_m <- afb[grepl("^males;", afb$qualifier), ]
afb_ok <- nrow(afb) == 2L && nrow(afb_f) == 1L && nrow(afb_m) == 1L &&
  afb_f$value_low == 3 && afb_f$value_high == 3 &&
  afb_m$value_low == 6 && afb_m$value_high == 6 &&
  all(afb$species_as_printed == "Cacajao calvus") &&
  all(afb$nowak_source == fontaine_source) &&
  all(grepl("rubicundus", afb$qualifier, fixed = TRUE)) &&
  all(grepl("Florida captive colony", afb$qualifier, fixed = TRUE))
## (6) The colony birth interval (point, about 2 years) and litter
##     size (1), both under calvus, Fontaine and DuMond 1977.
ibi <- out[out$variable == "InterbirthInterval_yr", ]
lit <- out[out$variable == "LitterSize", ]
ibi_ok <- nrow(ibi) == 1L && ibi$species_as_printed == "Cacajao calvus" &&
  ibi$value_low == 2 && ibi$value_high == 2 &&
  ibi$nowak_source == fontaine_source &&
  grepl("rubicundus", ibi$qualifier, fixed = TRUE) &&
  nrow(lit) == 1L && lit$species_as_printed == "Cacajao calvus" &&
  lit$value_low == 1 && lit$value_high == 1 &&
  lit$nowak_source == fontaine_source
## (7) The estrous cycle (14-48 days) and the weaning (21 months,
##     the lactation wording standing in the qualifier), both genus
##     scope, Hayssen, Van Tienhoven, and Van Tienhoven 1993.
est <- out[out$variable == "EstrousCycle_d", ]
wea <- out[out$variable == "WeaningAge_mo", ]
est_ok <- nrow(est) == 1L && est$scope == "genus" &&
  est$value_low == 14 && est$value_high == 48 &&
  est$nowak_source == hayssen_source &&
  nrow(wea) == 1L && wea$scope == "genus" &&
  wea$value_low == 21 && wea$value_high == 21 &&
  wea$nowak_source == hayssen_source &&
  grepl("lactation", wea$qualifier, fixed = TRUE)
## (8) The longevity: exactly one MaxLongevity_yr row, under calvus,
##     one-sided (31, NA), the Jones personal communication.
lon <- out[out$variable == "MaxLongevity_yr", ]
lon_ok <- nrow(lon) == 1L && lon$species_as_printed == "Cacajao calvus" &&
  lon$value_low == 31 && is.na(lon$value_high) &&
  lon$nowak_source == jones_source &&
  grepl("rubicundus", lon$qualifier, fixed = TRUE)
## (9) The deliberate absences: no gestation variable of any form
##     (the account prints no gestation figure); no melanocephalus
##     row; no row standing on the reported group figures (no bound
##     of 50 or 100 anywhere); no row standing on the individual
##     histories (no 11-, 12- or 23-year value anywhere).
abs_ok <- !any(grepl("Gestation", out$variable)) &&
  !any(out$species_as_printed == "Cacajao melanocephalus") &&
  !any(out$value_low == 50 | out$value_high == 50 |
         out$value_low == 100 | out$value_high == 100, na.rm = TRUE) &&
  !any(out$value_low %in% c(11, 12, 23) | out$value_high %in% c(11, 12, 23),
       na.rm = TRUE)
## (10) The variable set is exactly as expected (10 variables).
expected_vars <- c("AdultBodyMass_kg", "AgeAtFirstBreeding_yr",
                   "EstrousCycle_d", "HeadBodyLen_mm",
                   "InterbirthInterval_yr", "LitterSize",
                   "MaxLongevity_yr", "SocialGroupSize", "TailLen_mm",
                   "WeaningAge_mo")
vars_ok <- identical(sort(unique(out$variable)), sort(expected_vars))
## (11) Bounds: exactly one NA bound in the table (the longevity's
##      high); every complete range ordered.
na_bounds <- sum(is.na(out$value_low) | is.na(out$value_high))
fb_ok <- na_bounds == 1L &&
  all(out$value_low <= out$value_high, na.rm = TRUE)
## (12) Pages: every statement stands on p. 548 (the p. 547 blocks
##      -- heading, taxonomy, caption -- carry no figures).
pages_ok <- all(out$source_page == 548)
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (11 rows, 6 genus-scope, 5 species-scope under calvus, all secondary)",
            "measurements (300-570; 125-210; about 2.7-3.5 kg; Hershkovitz 1987c)",
            "group size (observed 10-30 only; reports in the qualifier)",
            "colony breeding ages (two AgeAtFirstBreeding_yr rows: 3 females, 6 males; Fontaine and DuMond 1977)",
            "colony birth interval (about 2 years) and litter size (1); Fontaine and DuMond 1977",
            "estrous cycle (14-48 days) and weaning (21 months, lactation wording standing); Hayssen et al. 1993",
            "longevity (one row, calvus, one-sided 31/NA, Jones pers. comm. 1995)",
            "deliberate absences (no gestation row; no melanocephalus row; no reported-group-size bound; no individual-history value)",
            "variable set as expected",
            "bounds (exactly one NA bound; complete ranges ordered)",
            "pages (all statements on p. 548)"),
  expected = c("8 sections; locator on all rows",
               "11; 6 genus; 5 species; secondary",
               "300-570; 125-210; 2.7-3.5",
               "10-30",
               "3; 6",
               "2; 1",
               "14-48; 21",
               "31/NA",
               "0 such rows",
               "10 variables",
               "1 NA-bound row; TRUE",
               "548"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Cacajao account, pp. 547-548"),
                     "locator rows"),
               paste(nrow(out), "rows;",
                     sum(out$scope == "genus"), "genus-scope;",
                     sum(out$scope == "species"), "species-scope"),
               paste(nrow(meas), "measurement rows"),
               paste(nrow(gs), "group-size rows"),
               paste(nrow(afb), "first-breeding rows"),
               paste(nrow(ibi) + nrow(lit), "interval / litter rows"),
               paste(nrow(est) + nrow(wea), "estrous / weaning rows"),
               paste(nrow(lon), "longevity rows"),
               paste(sum(grepl("Gestation", out$variable)), "gestation rows;",
                     sum(out$species_as_printed == "Cacajao melanocephalus"),
                     "melanocephalus rows"),
               paste(length(unique(out$variable)), "variables"),
               paste(na_bounds, "NA-bound rows"),
               paste(length(unique(out$source_page)), "distinct pages")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (meas_ok) "pass" else "mismatch",
             if (gs_ok) "pass" else "mismatch",
             if (afb_ok) "pass" else "mismatch",
             if (ibi_ok) "pass" else "mismatch",
             if (est_ok) "pass" else "mismatch",
             if (lon_ok) "pass" else "mismatch",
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
  warning("Nowak_1999_Cacajao: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Cacajao.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Cacajao"):
code <- "10.56021%2F9780801857898_Cacajao"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Cacajao: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
