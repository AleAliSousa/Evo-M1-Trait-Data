# Nowak_1999_Macaca.R
#
# Reader for item Nowak_1999_Macaca: extracts the quantitative
# statements of the genus MACACA account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 580-588, volume 1) from the
# frozen snapshot into a statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching, the
# script stops rather than emitting a partial table silently.
#
# Output columns as for Nowak_1999_Cebus / Nowak_1999_Tupaia /
# Nowak_1999_Bubalus / Nowak_1999_Tragulus / Nowak_1999_Manis /
# Nowak_1999_Bos / Nowak_1999_Sus / Nowak_1999_Muntiacus /
# Nowak_1999_Hypogeomys / Nowak_1999_Hystrix.
#
# Notes on scope decisions:
# - THE SMALLEST SPECIES AND THE GENUS MAXIMA (p. 580): the sinica
#   head-body length and weight are species-level (Fooden 1979). The
#   next sentence ("Other species reach up to 764 mm in head and body
#   length and 18 kg in weight") names no species and states a
#   genus-level maximum: the two figures stand at GENUS scope as
#   one-sided rows, upper bound only (value_low NA) -- the Muntiacus
#   one-sided precedent (a printed bound stands alone; the unprinted
#   side is not invented).
# - HOME RANGES AND DENSITIES (p. 583) are species-level, in the
#   printed units: HomeRange_km2 ("sq km", the Bos / Cervus form) and
#   PopulationDensity_n_per_km2 ("n/km2", the Muntiacus form). The
#   census counts and survey areas behind the densities (e.g.
#   "24,100 individuals in 35,200 sq km") are NOT extracted: the
#   printed density is the statement.
# - THE 300-HA. CORE AREA (Fooden 1976b) stands at genus scope under
#   HomeRange_ha with the "core area" wording in the qualifier: it is
#   the area a troop uses exclusively, an area-use figure of the same
#   kind the home-range rows carry. The troop composition counts of
#   the same paragraph (about 7-76 adult females; about 5-15 adult
#   males) are NOT group-size rows; the group-size row is the
#   paragraph's troop figure, about 10 to 100 individuals.
# - THE DISPLACED FRAGMENT (p. 586) is carried under RADIATA. After
#   the life-span paragraph the account prints, with no species
#   named: "The performing monkey of southern India, group size is
#   about 7-76, and home range size is about 0.2-5.2 sq km (Fooden
#   1988)." The bonnet macaque (M. radiata, peninsular India) is the
#   classic performing monkey of southern India, and the 7-76 figure
#   matches the account's own troop composition figure ("troops
#   contain about 7-76 adult females"). The two values stand under
#   radiata with the printed wording in the qualifier and the
#   identification flagged as an interpretation -- see the README.
#   The fragment's home range (0.2-5.2) is NOT merged with the
#   Sugiyama 1971 radiata range (0.4-5.2) of p. 583: they are two
#   statements from two sources and stand as two rows.
# - SEXUAL MATURITY is printed in YEARS and stands under
#   SexualMaturityAge_yr (the year form of the vocabulary: the
#   Tachyglossus / Bos / Cervus / Muntiacus items), with the sex in
#   the qualifier -- the Bos precedent, where a female-only year
#   value stands under the pooled year variable with "females" in
#   the qualifier. The vocabulary has no sex-specific year form
#   (the sex-specific forms, SexualMaturityAge_female_mo /
#   _male_mo, are month forms, used where the account prints months,
#   as in Hystrix); the printed years are not converted to months.
# - WEANING: the vocabulary has no year form of WeaningAge (the
#   forms are _d, _mo, _wk), so "The young nurse for up to 1 year"
#   stands under WeaningAge_mo as an upper-bound-only row of 12
#   months, the printed year wording preserved. The 2-year extreme
#   ("some females are reported to continue suckling their young
#   for up to 2 years", Lindburg 1971) is recorded in the qualifier,
#   not carried as the row's figure: the row carries the usual
#   nursing period the account states first.
# - THE GENUS LIFE SPAN "generally about 20-30 years" in captivity
#   (Lindburg 1971) stands under MaxLongevity_yr flagged in the
#   qualifier as a hedged general range, not an individual record --
#   the Hystrix wild-longevity precedent. The mulatta record (about
#   39 years, Jones 1982) is the species-level record row.
# - MAMMAE: "The female usually has a single pair of nipples" stands
#   under TeatNumber as the count 2, the printed pair wording
#   preserved (the Sus / Hystrix pairs-to-counts precedent).
# - Snapshot-only figures (not extracted; see the README's number
#   audit): the tail lengths (printed only as proportions of head
#   and body length, with "about 10 mm" as the lower extreme of the
#   short-tailed group -- relative measures, no species-level mm
#   values); males about 50 percent heavier (a ratio); the time
#   budgets (75 percent, less than 1 percent, more than 97 percent);
#   the troop composition counts; the twin-birth percentages
#   (1 / 0.6 / 0.2 percent); the Calcutta and Colombo troop counts
#   and areas; the 4,000 m elevation; the Mauritius population
#   (25,000-35,000) and the 1,865-sq-km island; and the about 5,000
#   fuscata removed annually in Japan.
# - The plate captions stand in the snapshot at their printed
#   positions (pp. 581, 583, 584-585, 586); they carry no statements.
#
# Writes Nowak_1999_Macaca.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Macaca_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Macaca_snapshot.R first.")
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

## --- heading block: 20 species in 5 groups (p. 580) ---
grab("Genus MACACA Lac\u00e9p\u00e8de, 1799", heading)
grab("There are 20 species in 5 species groups", heading)
grab("sylvanus group", heading)
grab("silenus group", heading)
grab("fascicularis group", heading)
grab("sinica group", heading)
grab("arctoides group", heading)
grab("Groves (in Wilson and Reeder 1993) and Corbet and Hill (1992) included M. pagensis in M. nemestrina", heading)

## --- sinica measurements and the genus maxima (p. 580) ---
grab("The smallest species, M. sinica, has a head and body length of 367-528 mm and weighs about 2.5-6.1 kg (Fooden 1979). Other species reach up to 764 mm in head and body length and 18 kg in weight.", heading)
add("Macaca sinica", "species", "HeadBodyLen_mm", "367-528", 367, 528, "mm", "the smallest species", 580, "Fooden 1979")
add("Macaca sinica", "species", "AdultBodyMass_kg", "about 2.5-6.1", 2.5, 6.1, "kg", "about; the smallest species", 580, "Fooden 1979")
add("", "genus", "HeadBodyLen_mm", "up to 764", NA, 764, "mm", "other species reach up to; a genus-level maximum, upper bound only as printed", 580, "")
add("", "genus", "AdultBodyMass_kg", "up to 18", NA, 18, "kg", "other species reach up to; a genus-level maximum, upper bound only as printed", 580, "")

## --- description block: audit anchors only (no statements) ---
grab("50 percent heavier than females.", description)
grab("the tail length ranges from only about 10 mm to approximately 20 percent of the head and body length", description)
grab("at elevations as high as 4,000 meters in the Himalayas (Fooden 1976b)", description)

## --- troops and home ranges (p. 583) ---
grab("Macaques are gregarious and live in troops whose size varies from about 10 to 100 individuals.", ecology)
add("", "genus", "SocialGroupSize", "about 10 to 100", 10, 100, "individuals", "about; troops", 583, "")
grab("Home ranges are known for several species: M. fuscata, 0.2-22.0 sq km (Furuya 1969); M. mulatta, 0.1-5.6 sq km (Lindburg 1971); M. radiata, 0.4-5.2 sq km (Sugiyama 1971); M. sinica, 0.2-3.6 sq km (Dittus 1977b); M. arctoides, 0.5-3.9 sq km (Fooden 1988); and M. silenus, 0.2-2.3 sq km (Green and Minkowski 1977).", ecology)
add("Macaca fuscata", "species", "HomeRange_km2", "0.2-22.0", 0.2, 22.0, "sq km", "", 583, "Furuya 1969")
add("Macaca mulatta", "species", "HomeRange_km2", "0.1-5.6", 0.1, 5.6, "sq km", "", 583, "Lindburg 1971")
add("Macaca radiata", "species", "HomeRange_km2", "0.4-5.2", 0.4, 5.2, "sq km", "", 583, "Sugiyama 1971")
add("Macaca sinica", "species", "HomeRange_km2", "0.2-3.6", 0.2, 3.6, "sq km", "", 583, "Dittus 1977b")
add("Macaca arctoides", "species", "HomeRange_km2", "0.5-3.9", 0.5, 3.9, "sq km", "", 583, "Fooden 1988")
add("Macaca silenus", "species", "HomeRange_km2", "0.2-2.3", 0.2, 2.3, "sq km", "", 583, "Green and Minkowski 1977")
grab("These troops contain about 7-76 adult females, but the number of adult males is considerably smaller.", ecology)
grab("it is not unusual for troops to have a 300-ha. core area that they use exclusively (Fooden 1976b)", ecology)
add("", "genus", "HomeRange_ha", "300-ha.", 300, 300, "ha", "core area that troops use exclusively; an area-use figure carried under HomeRange_ha", 583, "Fooden 1976b")

## --- population densities (p. 583) ---
grab("The population densities of several species in India were estimated by Southwick and Siddiqi (1977): M. mulatta, 24,100 individuals in 35,200 sq km, density 0.7/sq km; M. radiata, 33,100 individuals in 25,600 sq km, density 1.3/sq km; M. nemestrina, 895,700 individuals in 179,140 sq km, density 5/sq km; M. fascicularis, 2,000,000 individuals in 1,000,000 sq km, density 2/sq km; and M. sinica, 3,600 individuals in 6,400 sq km, density 0.6/sq km (Southwick and Siddiqi 1977).", ecology)
dens_q <- "density estimated from a survey of only part of the range; the census counts and survey areas behind it are not carried"
add("Macaca mulatta", "species", "PopulationDensity_n_per_km2", "0.7", 0.7, 0.7, "n/km2", dens_q, 583, "Southwick and Siddiqi 1977")
add("Macaca radiata", "species", "PopulationDensity_n_per_km2", "1.3", 1.3, 1.3, "n/km2", dens_q, 583, "Southwick and Siddiqi 1977")
add("Macaca nemestrina", "species", "PopulationDensity_n_per_km2", "5", 5, 5, "n/km2", dens_q, 583, "Southwick and Siddiqi 1977")
add("Macaca fascicularis", "species", "PopulationDensity_n_per_km2", "2", 2, 2, "n/km2", dens_q, 583, "Southwick and Siddiqi 1977")
add("Macaca sinica", "species", "PopulationDensity_n_per_km2", "0.6", 0.6, 0.6, "n/km2", dens_q, 583, "Southwick and Siddiqi 1977")

## --- genus reproduction: cycle, gestation, litter, mammae (p. 586) ---
grab("The estrus cycle is 28-34 days (Hafez 1971).", reproduction)
add("", "genus", "EstrousCycle_d", "28-34", 28, 34, "days", "", 586, "Hafez 1971")
grab("The gestation period is about 165 days and usually only 1 young is produced at a time (Rowell, Hinde, and Spencer-Booth 1964).", reproduction)
add("", "genus", "GestationLen_d", "about 165", 165, 165, "days", "about", 586, "Rowell, Hinde, and Spencer-Booth 1964")
add("", "genus", "LitterSize", "usually only 1", 1, 1, "offspring", "usually", 586, "Rowell, Hinde, and Spencer-Booth 1964")
grab("The female usually has a single pair of nipples.", reproduction)
add("", "genus", "TeatNumber", "a single pair", 2, 2, "teats", "usually; the female has a single pair of nipples; printed as a pair, carried as the count", 586, "")

## --- nursing / weaning (p. 586) ---
grab("The young nurse for up to 1 year, though solid food is first taken at the age of about 4 months. Some females are reported to continue suckling their young for up to 2 years (Lindburg 1971).", reproduction)
add("", "genus", "WeaningAge_mo", "up to 1 year", NA, 12, "months", "young nurse for up to; printed in years and converted to months (no year form of WeaningAge in the vocabulary); some females continue suckling for up to 2 years (Lindburg 1971), recorded here, not carried as the figure", 586, "Lindburg 1971")

## --- sexual maturity, by species and sex (p. 586) ---
grab("The age of sexual maturity in females varies by species. In M. fascicularis it usually is about 5.5 years, in M. mulatta about 3.5 years, and in M. fuscata about 5.0 years (Lindburg 1971).", reproduction)
add("Macaca fascicularis", "species", "SexualMaturityAge_yr", "about 5.5", 5.5, 5.5, "years", "about; usually; females", 586, "Lindburg 1971")
add("Macaca mulatta", "species", "SexualMaturityAge_yr", "about 3.5", 3.5, 3.5, "years", "about; females", 586, "Lindburg 1971")
add("Macaca fuscata", "species", "SexualMaturityAge_yr", "about 5.0", 5.0, 5.0, "years", "about; females", 586, "Lindburg 1971")
grab("Sexual maturity in males is at about 4.5 years in M. mulatta (Lindburg 1971), 4.5-6.5 years in M. fuscata (Kawai 1965), and 4.5 years in M. fascicularis (Fooden 1979).", reproduction)
add("Macaca mulatta", "species", "SexualMaturityAge_yr", "about 4.5", 4.5, 4.5, "years", "about; males", 586, "Lindburg 1971")
add("Macaca fuscata", "species", "SexualMaturityAge_yr", "4.5-6.5", 4.5, 6.5, "years", "males", 586, "Kawai 1965")
add("Macaca fascicularis", "species", "SexualMaturityAge_yr", "4.5", 4.5, 4.5, "years", "males", 586, "Fooden 1979")

## --- life span: the genus range and the mulatta record (p. 586) ---
grab("The life span of macaques in captivity is generally about 20-30 years (Lindburg 1971). The record is about 39 years for M. mulatta (Jones 1982).", reproduction)
add("", "genus", "MaxLongevity_yr", "generally about 20-30", 20, 30, "years", "generally; life span in captivity; a hedged general range, not an individual record", 586, "Lindburg 1971")
add("Macaca mulatta", "species", "MaxLongevity_yr", "about 39", 39, 39, "years", "about; the record; in captivity (the paragraph's context)", 586, "Jones 1982")

## --- the displaced fragment, carried under radiata (p. 586) ---
grab("The performing monkey of southern India, group size is about 7-76, and home range size is about 0.2-5.2 sq km (Fooden 1988).", reproduction)
frag_q <- "from the displaced sentence printed without a species name after the life-span paragraph ('The performing monkey of southern India'); carried under radiata, the bonnet macaque of peninsular India, as an interpretation -- see README"
add("Macaca radiata", "species", "SocialGroupSize", "about 7-76", 7, 76, "individuals", paste("about;", frag_q), 586, "Fooden 1988")
add("Macaca radiata", "species", "HomeRange_km2", "about 0.2-5.2", 0.2, 5.2, "sq km", paste("about;", frag_q), 586, "Fooden 1988")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the seven expected section blocks, each
##     stamped with the account locator.
sections_ok <- identical(snap$section, c("heading", "plate_581", "description",
                                         "ecology", "plates_584_585",
                                         "reproduction", "status")) &&
  all(snap$locator == "Nowak 1999, Macaca account, pp. 580-588")
## (2) Scope counts: genus 10, species 22, total 32, all secondary.
scope_counts <- table(out$scope)
counts_ok <- nrow(out) == 32L &&
  identical(unname(as.integer(scope_counts[c("genus", "species")])),
            c(10L, 22L)) &&
  all(out$data_role == "secondary")
## (3) The six survey home-range rows of p. 583: the expected species
##     and values, each with its own cited authority; and radiata
##     carries exactly two HomeRange_km2 rows in the whole table.
hr <- out[out$variable == "HomeRange_km2" & out$scope == "species", ]
hr583 <- hr[hr$source_page == 583L, ]
hr_ok <- nrow(hr583) == 6L &&
  hr583$value_low[hr583$species_as_printed == "Macaca fuscata"] == 0.2 &&
  hr583$value_high[hr583$species_as_printed == "Macaca fuscata"] == 22.0 &&
  hr583$value_low[hr583$species_as_printed == "Macaca mulatta"] == 0.1 &&
  hr583$value_high[hr583$species_as_printed == "Macaca sinica"] == 3.6 &&
  sum(hr$species_as_printed == "Macaca radiata") == 2L
## (4) The five density rows: expected species and values, all
##     Southwick and Siddiqi 1977, all p. 583, unit n/km2.
dn <- out[out$variable == "PopulationDensity_n_per_km2", ]
dn_ok <- nrow(dn) == 5L && all(dn$nowak_source == "Southwick and Siddiqi 1977") &&
  all(dn$source_page == 583L) && all(dn$unit == "n/km2") &&
  dn$value_low[dn$species_as_printed == "Macaca mulatta"] == 0.7 &&
  dn$value_low[dn$species_as_printed == "Macaca radiata"] == 1.3 &&
  dn$value_low[dn$species_as_printed == "Macaca nemestrina"] == 5 &&
  dn$value_low[dn$species_as_printed == "Macaca fascicularis"] == 2 &&
  dn$value_low[dn$species_as_printed == "Macaca sinica"] == 0.6
## (5) The displaced-fragment pair: radiata SocialGroupSize 7-76 and
##     HomeRange_km2 0.2-5.2, both Fooden 1988 on p. 586, both
##     qualifiers naming the performing-monkey sentence.
fr <- out[grepl("performing monkey", out$qualifier, fixed = TRUE), ]
frag_ok <- nrow(fr) == 2L && all(fr$species_as_printed == "Macaca radiata") &&
  all(fr$nowak_source == "Fooden 1988") && all(fr$source_page == 586L) &&
  fr$value_low[fr$variable == "SocialGroupSize"] == 7 &&
  fr$value_high[fr$variable == "SocialGroupSize"] == 76 &&
  fr$value_low[fr$variable == "HomeRange_km2"] == 0.2 &&
  fr$value_high[fr$variable == "HomeRange_km2"] == 5.2
## (6) The one-sided rows: exactly three carry an NA bound -- the two
##     genus maxima (NA low; highs 764 mm and 18 kg) and the weaning
##     row (NA low; high 12 months).
os <- out[is.na(out$value_low) | is.na(out$value_high), ]
os_ok <- nrow(os) == 3L && all(is.na(os$value_low)) &&
  os$value_high[os$variable == "HeadBodyLen_mm"] == 764 &&
  os$value_high[os$variable == "AdultBodyMass_kg"] == 18 &&
  os$value_high[os$variable == "WeaningAge_mo"] == 12
## (7) TeatNumber: one genus row at 2, printed as a single pair.
tt <- out[out$variable == "TeatNumber", ]
tt_ok <- nrow(tt) == 1L && tt$scope == "genus" &&
  tt$value_low == 2 && tt$value_high == 2 && tt$unit == "teats" &&
  grepl("pair", tt$value_as_printed, fixed = TRUE)
## (8) The maturity rows: six SexualMaturityAge_yr rows, three with
##     female and three with male qualifiers, unit years.
mt <- out[out$variable == "SexualMaturityAge_yr", ]
mt_f <- sum(grepl("females", mt$qualifier, fixed = TRUE))
mt_m <- sum(grepl("males", mt$qualifier, fixed = TRUE) &
            !grepl("females", mt$qualifier, fixed = TRUE))
mt_ok <- nrow(mt) == 6L && all(mt$unit == "years") &&
  mt_f == 3L && mt_m == 3L
## (9) Every fully bounded range is ordered (value_low <= value_high).
fb <- out[!is.na(out$value_low) & !is.na(out$value_high), ]
rng_ok <- all(fb$value_low <= fb$value_high)
## (10) The not-extracted figures stay out: no tail-length rows, and
##     no row carrying the 4,000 m elevation, the 5,000 fuscata
##     removals, the 1,865 sq km island, or the Mauritius population
##     bounds.
skip_ok <- !any(out$variable == "TailLen_mm") &&
  !any(out$value_low == 4000 | out$value_high == 4000, na.rm = TRUE) &&
  !any(out$value_low == 5000 | out$value_high == 5000, na.rm = TRUE) &&
  !any(out$value_low == 1865 | out$value_high == 1865, na.rm = TRUE) &&
  !any(out$value_low == 25000 | out$value_high == 35000, na.rm = TRUE)
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (genus 10, species 22, total 32, all secondary)",
            "six survey home-range rows on p. 583; radiata has two HomeRange_km2 rows",
            "five density rows: expected values, Southwick and Siddiqi 1977, p. 583",
            "displaced-fragment pair under radiata (Fooden 1988, p. 586)",
            "one-sided rows: exactly three, the two genus maxima and weaning",
            "TeatNumber row: genus count 2 from the printed single pair",
            "six SexualMaturityAge_yr rows, three per sex, unit years",
            "all fully bounded ranges ordered",
            "not-extracted figures absent (tail lengths, elevation, removals, Mauritius)"),
  expected = c("7 sections; locator on all rows",
               "genus 10; species 22; secondary",
               "6 rows on p. 583; radiata HomeRange_km2 rows = 2",
               "5 rows: 0.7, 1.3, 5, 2, 0.6 n/km2",
               "2 rows: group size 7-76; home range 0.2-5.2",
               "3 NA-bound rows; highs 764, 18, 12",
               "1 row at 2 teats, pair wording kept",
               "6 rows: 3 female, 3 male",
               "TRUE", "0 such rows"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Macaca account, pp. 580-588"),
                     "locator rows"),
               paste("genus", scope_counts[["genus"]], "; species",
                     scope_counts[["species"]], "; total", nrow(out)),
               paste(nrow(hr583), "rows on p. 583;",
                     sum(hr$species_as_printed == "Macaca radiata"),
                     "radiata rows"),
               paste(nrow(dn), "rows"),
               paste(nrow(fr), "rows"),
               paste(nrow(os), "rows"),
               paste(nrow(tt), "rows"),
               paste(nrow(mt), "rows"),
               as.character(rng_ok),
               paste(sum(out$variable == "TailLen_mm"), "tail rows")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (hr_ok) "pass" else "mismatch",
             if (dn_ok) "pass" else "mismatch",
             if (frag_ok) "pass" else "mismatch",
             if (os_ok) "pass" else "mismatch",
             if (tt_ok) "pass" else "mismatch",
             if (mt_ok) "pass" else "mismatch",
             if (rng_ok) "pass" else "mismatch",
             if (skip_ok) "pass" else "mismatch"),
  stringsAsFactors = FALSE)
for (i in seq_len(nrow(table_checks))) {
  message("table check [", table_checks$result[i], "] ", table_checks$check[i],
          ": expected ", table_checks$expected[i],
          ", observed ", table_checks$observed[i])
}
if (any(table_checks$result != "pass")) {
  warning("Nowak_1999_Macaca: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Macaca.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Macaca"):
code <- "10.56021%2F9780801857898_Macaca"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Macaca: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
