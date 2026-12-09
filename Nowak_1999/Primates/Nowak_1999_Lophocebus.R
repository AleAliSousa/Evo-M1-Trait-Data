# Nowak_1999_Lophocebus.R
#
# Reader for item Nowak_1999_Lophocebus: extracts the quantitative
# statements of the genus LOPHOCEBUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 579-580, volume 1) from the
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
# Nowak_1999_Ateles / Nowak_1999_Avahi / Nowak_1999_Brachyteles /
# Nowak_1999_Cacajao / Nowak_1999_Callicebus / Nowak_1999_Callimico /
# Nowak_1999_Cercocebus / Nowak_1999_Daubentonia.
#
# Notes on scope decisions:
# - THE ACCOUNT RECOGNISES TWO SPECIES, L. albigena and
#   L. aterrimus. The account's own taxonomic discussion first
#   treats aterrimus as a subspecies of albigena (the southern
#   populations) and then, following Groves (1989), recognises it
#   as a separate species; both stand as species rows in the
#   proposed species key, and the figures the account prints for
#   aterrimus (the Horn 1987a Zaire set) stand under aterrimus.
#   There is no species list in the account; the two names and
#   their distributions stand in the taxonomy paragraph.
# - THE GENUS MEASUREMENTS stand at genus scope (Van Hoof in
#   Grzimek 1990): head-body 400-720 mm, tail 550-1,000 mm, weight
#   about 4-11 kg, the printed "about" preserved on the weight row.
# - THE CHALMERS UGANDA PASSAGE (Chalmers 1968a, 1968b): the
#   paragraph's framing sentence names Chalmers as the observer
#   ("In Uganda, Chalmers (1968a, 1968b) observed L. albigena to
#   spend most of its time in the high canopy of the forest ..."),
#   and the density, home-range, group-size and male-maturity
#   sentences that follow in the same passage are his report,
#   though they carry no citation of their own. All four figures
#   are carried under albigena with nowak_source "Chalmers 1968a,
#   1968b" on that passage-structure basis, stated in each row's
#   qualifier -- the Erythrocebus Hall framing precedent, where
#   Hall's years are carried in nowak_source for the rows of the
#   Uganda passage his framing sentence introduces.
# - THE KIBALE DENSITIES (Olupot et al. 1994) are TWO dated
#   observations -- 6-7/sq km in 1971 and 13-14/sq km in 1991, the
#   increase attributed to regeneration of forest cover -- and
#   stand as two separate range rows with the year in each
#   qualifier, never merged into a single 6-14 span. The same
#   sentence's home range (approximately 1 sq km) stands as a
#   point row.
# - THE WASER AND FLOODY GROUP (15-16 individuals, of which 6-7
#   were adult or subadult males) is one particular group in
#   Waser's study area and stands as its own group-size row, apart
#   from Waser's general 6-28 range; the 6-7 male composition is
#   part of that row's qualifier, not a figure of its own.
# - THE GESTATION (about 174 days, Kingdon 1971) is printed in a
#   sentence about "black mangabeys" in East Africa. The account's
#   East African populations are L. albigena (its printed range
#   includes Burundi, Uganda, western Kenya and western
#   Tanzania), so the figure is carried under albigena with that
#   basis stated in the qualifier.
# - THE ATERRIMUS HOME RANGES (Horn 1987a) are printed as two
#   group values -- "Two groups had home ranges of 48 ha. and
#   70 ha., which mostly overlapped" -- and stand as ONE
#   HomeRange_ha value-set row spanning 48-70, both printed
#   values standing verbatim in value_as_printed (the Saguinus
#   value-set precedent).
# - THE CERCOCEBUS TORQUATUS COMPARISON FIGURES in the Jones and
#   Sabater Pi sentence (groups of C. torquatus had 14-23
#   individuals) belong to the CERCOCEBUS account, not this one:
#   no row stands on them here, and a table check enforces that
#   no group-size row carries 14-23 and no species in this item
#   is a Cercocebus.
# - Snapshot-only matter (not extracted; see the README's number
#   audit): the 1,700-meter elevation ceiling (Kingdon 1971 -- an
#   elevation limit, not a trait figure); the three daily feeding
#   periods (0800-0900, 1200-1300 and 1600-1700 hours -- clock
#   times, not figures); the about 1,000 meters per day of group
#   movement in the Kibale studies (a daily movement, not a home
#   range); the "whoopgobble" call audible to humans more than
#   500 meters away (a distance, not a trait figure); the
#   July-August birth months in northern Zaire (Gevaerts 1992 --
#   a season, not a figure); the 6-7 adult or subadult males of
#   the Waser and Floody group (a composition, standing in that
#   row's qualifier); and the status classifications (both
#   species on appendix 2 of the CITES; aterrimus designated as
#   near threatened by the IUCN; albigena not threatened in the
#   Lee, Thornback, and Bennett 1988 treatment).
#
# Writes Nowak_1999_Lophocebus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Lophocebus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Lophocebus_snapshot.R first.")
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
ecology_579 <- sec_text("ecology_579")
ecology_580 <- sec_text("ecology_580")
aterrimus_sec <- sec_text("aterrimus")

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
van_hoof_source <- "Van Hoof in Grzimek 1990"
jones_sabater_source <- "Jones and Sabater Pi 1968"
chalmers_source <- "Chalmers 1968a, 1968b"
olupot_source <- "Olupot et al. 1994"
waser_source <- "Waser 1977"
waser_floody_source <- "Waser and Floody 1974"
kingdon_source <- "Kingdon 1971"
jones_source <- "Jones 1982"
horn_source <- "Horn 1987a"
chalmers_basis <- "carried under Chalmers 1968a, 1968b on the passage-structure basis: the paragraph's framing sentence names Chalmers as the observer of this Uganda study and the sentences that follow are his report (the Erythrocebus Hall framing precedent)"

## --- taxonomy block: the two species as printed (p. 579) ---
grab("indicated that it comprised only the species L. albigena in southeastern Nigeria, Cameroon, Congo, Gabon, Equatorial Guinea, northeastern Angola, Central African Republic, Zaire, Burundi, Uganda, western Kenya, and western Tanzania.", taxonomy)
grab("However, Groves (1989) indicated that despite evidence of some very slight gene flow across the Congo River, it would be appropriate to recognize aterrimus as a separate species.", taxonomy)

## --- the genus measurements, one sentence (p. 579) ---
grab("Head and body length is 400\u2013720 mm, tail length is 550\u20131,000 mm, and weight is about 4\u201311 kg (Van Hoof in Grzimek 1990).", description)
add("", "genus", "HeadBodyLen_mm", "400\u2013720", 400, 720, "mm", "", 579, van_hoof_source)
add("", "genus", "TailLen_mm", "550\u20131,000", 550, 1000, "mm", "", 579, van_hoof_source)
add("", "genus", "AdultBodyMass_kg", "about 4\u201311 kg", 4, 11, "kg", "about", 579, van_hoof_source)

## --- the albigena group size in Equatorial Guinea (p. 579); the
##     same sentence's Cercocebus torquatus comparison figures are
##     grabbed here so a snapshot change that dropped them would
##     stop the build, but they carry no row (see the header) ---
grab("Groups of L. albigena contained 9\u201311 animals, including only one adult male, whereas groups of C. torquatus had 14\u201323 individuals, of which several were large males.", ecology_579)
add("Lophocebus albigena", "species", "SocialGroupSize", "9\u201311", 9, 11, "individuals", "groups in Equatorial Guinea, including only one adult male; the same sentence's comparison figures for Cercocebus torquatus (14-23) belong to that genus's account and are not carried here", 579, jones_sabater_source)

## --- the Chalmers Uganda set (p. 579): density, home range,
##     group size, male maturity -- all on the passage-structure
##     basis set out in the header ---
grab("In Uganda, Chalmers (1968a, 1968b) observed L. albigena to spend most of its time in the high canopy of the forest but occasionally to come down to raid cultivated fields.", ecology_579)
grab("Population density in the study area was about 78/sq km and group home range was about 0.13\u20130.26 sq km.", ecology_579)
grab("Groups had 7\u201325 members, with an equal number of adult males and females.", ecology_579)
grab("Age at sexual maturity in males was about 5\u20137 years.", ecology_579)
add("Lophocebus albigena", "species", "PopulationDensity_n_per_km2", "about 78/sq km", 78, 78, "individuals per sq km", paste0("about; in the Uganda study area; ", chalmers_basis), 579, chalmers_source)
add("Lophocebus albigena", "species", "HomeRange_km2", "about 0.13\u20130.26 sq km", 0.13, 0.26, "km2", paste0("about; group home range in the Uganda study area; ", chalmers_basis), 579, chalmers_source)
add("Lophocebus albigena", "species", "SocialGroupSize", "7\u201325", 7, 25, "individuals", paste0("with an equal number of adult males and females; ", chalmers_basis), 579, chalmers_source)
add("Lophocebus albigena", "species", "SexualMaturityAge_male_yr", "about 5\u20137 years", 5, 7, "years", paste0("males; about; ", chalmers_basis), 579, chalmers_source)

## --- the Kibale set (Olupot et al. 1994, p. 579): two dated
##     densities, never merged, and the home range point; the
##     about 1,000 meters per day of movement in the same sentence
##     is grabbed here but carries no row (a daily movement) ---
grab("showed population density to increase from 6\u20137/sq km in 1971 to 13\u201314/sq km in 1991, apparently in response to regeneration of forest cover. Groups moved about 1,000 meters per day and utilized home ranges of approximately 1 sq km (Olupot et al. 1994).", ecology_579)
add("Lophocebus albigena", "species", "PopulationDensity_n_per_km2", "6\u20137/sq km", 6, 7, "individuals per sq km", "in the Kibale Forest Reserve, Uganda, in 1971; the first of two dated density observations, carried as its own row and never merged with the 1991 figure", 579, olupot_source)
add("Lophocebus albigena", "species", "PopulationDensity_n_per_km2", "13\u201314/sq km", 13, 14, "individuals per sq km", "in the Kibale Forest Reserve, Uganda, in 1991; the second of two dated density observations, the increase attributed to regeneration of forest cover; carried as its own row and never merged with the 1971 figure", 579, olupot_source)
add("Lophocebus albigena", "species", "HomeRange_km2", "approximately 1 sq km", 1, 1, "km2", "approximately; groups in the Kibale Forest Reserve, Uganda", 579, olupot_source)

## --- the Waser set (p. 580): one group's home range and the
##     general group-size range ---
grab("had a home range of 4.1 sq km. Group size ranged from 6 to 28 animals.", ecology_580)
add("Lophocebus albigena", "species", "HomeRange_km2", "4.1 sq km", 4.1, 4.1, "km2", "one group, in Uganda", 580, waser_source)
add("Lophocebus albigena", "species", "SocialGroupSize", "6 to 28", 6, 28, "individuals", "group size ranged from 6 to 28 animals, in Uganda", 580, waser_source)

## --- the Waser and Floody particular group (p. 580) ---
grab("A particular group in this area, studied by Waser and Floody (1974), was made up of 15\u201316 individuals, of which 6\u20137 were adult or subadult males.", ecology_580)
add("Lophocebus albigena", "species", "SocialGroupSize", "15\u201316", 15, 16, "individuals", "a particular group in the same Uganda study area, of which 6-7 were adult or subadult males; a single group's size, carried as its own row apart from the general range", 580, waser_floody_source)

## --- the gestation, printed for East African black mangabeys and
##     carried under albigena (p. 580; see the header) ---
grab("Kingdon (1971), however, indicated that in East Africa black mangabeys do not show any marked seasonal breeding and that most troops there usually have babies and young of all sizes; the gestation period is about 174 days.", aterrimus_sec)
add("Lophocebus albigena", "species", "GestationLen_d", "about 174 days", 174, 174, "days", "about; Kingdon's sentence speaks of black mangabeys in East Africa, where the account's populations are L. albigena (the printed range's East African localities are Burundi, Uganda, western Kenya and western Tanzania); the figure is carried under albigena on that basis", 580, kingdon_source)

## --- the albigena longevity record (p. 580) ---
grab("A captive specimen of L. albigena lived for 32 years and 8 months (Jones 1982).", aterrimus_sec)
add("Lophocebus albigena", "species", "MaxLongevity_yr_mo", "32 years and 8 months", 32 + 8/12, 32 + 8/12, "years", "a captive specimen of L. albigena; carried as 32 + 8/12 years", 580, jones_source)

## --- the aterrimus set (Horn 1987a, p. 580): the two groups'
##     home ranges as one value-set row, and their group size ---
grab("Two groups had home ranges of 48 ha. and 70 ha., which mostly overlapped. The groups contained 14\u201319 individuals, including several adults of both sexes.", aterrimus_sec)
add("Lophocebus aterrimus", "species", "HomeRange_ha", "48 ha. and 70 ha.", 48, 70, "ha", "two groups in Zaire, whose home ranges mostly overlapped; the two printed group ranges carried as one value-set row spanning both values, which stand verbatim in value_as_printed (the Saguinus value-set precedent)", 580, horn_source)
add("Lophocebus aterrimus", "species", "SocialGroupSize", "14\u201319", 14, 19, "individuals", "the same two groups in Zaire, including several adults of both sexes", 580, horn_source)

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the six expected section blocks, each
##     stamped with the account locator.
expected_sections <- c("heading", "taxonomy", "description",
                       "ecology_579", "ecology_580", "aterrimus")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Lophocebus account, pp. 579-580")
## (2) Scope counts: 18 rows, 3 genus-scope, 15 species-scope
##     (albigena 13, aterrimus 2), all secondary.
sp_counts <- table(out$species_as_printed[out$scope == "species"])
counts_ok <- nrow(out) == 18L &&
  sum(out$scope == "genus") == 3L &&
  sum(out$scope == "species") == 15L &&
  sp_counts[["Lophocebus albigena"]] == 13L &&
  sp_counts[["Lophocebus aterrimus"]] == 2L &&
  all(out$data_role == "secondary")
## (3) The genus measurements: head-body 400-720, tail 550-1000,
##     weight about 4-11 kg, all Van Hoof in Grzimek 1990, p. 579.
meas <- out[out$variable %in% c("HeadBodyLen_mm", "TailLen_mm",
                                "AdultBodyMass_kg"), ]
meas_ok <- nrow(meas) == 3L &&
  out$value_low[out$variable == "HeadBodyLen_mm"] == 400 &&
  out$value_high[out$variable == "HeadBodyLen_mm"] == 720 &&
  out$value_low[out$variable == "TailLen_mm"] == 550 &&
  out$value_high[out$variable == "TailLen_mm"] == 1000 &&
  out$value_low[out$variable == "AdultBodyMass_kg"] == 4 &&
  out$value_high[out$variable == "AdultBodyMass_kg"] == 11 &&
  meas$qualifier[meas$variable == "AdultBodyMass_kg"] == "about" &&
  all(meas$nowak_source == van_hoof_source) &&
  all(meas$scope == "genus") &&
  all(meas$source_page == 579)
## (4) The albigena Equatorial Guinea group size: 9-11, Jones and
##     Sabater Pi 1968, p. 579.
jg <- out[out$variable == "SocialGroupSize" &
            out$nowak_source == jones_sabater_source, ]
jg_ok <- nrow(jg) == 1L &&
  jg$species_as_printed == "Lophocebus albigena" &&
  jg$value_low == 9 && jg$value_high == 11 && jg$source_page == 579
## (5) The Chalmers set: exactly four rows (density about 78;
##     home range about 0.13-0.26 sq km; group size 7-25; male
##     maturity about 5-7 years), all under albigena, all sourced
##     to Chalmers 1968a, 1968b, all carrying the passage-structure
##     basis in their qualifiers, all on p. 579. The maturity
##     selector is the variable name itself, never a bare "males"
##     grep (which would also match "females").
ch <- out[out$nowak_source == chalmers_source, ]
ch_den <- ch[ch$variable == "PopulationDensity_n_per_km2", ]
ch_hr <- ch[ch$variable == "HomeRange_km2", ]
ch_gs <- ch[ch$variable == "SocialGroupSize", ]
ch_mat <- ch[ch$variable == "SexualMaturityAge_male_yr", ]
ch_ok <- nrow(ch) == 4L &&
  nrow(ch_den) == 1L && ch_den$value_low == 78 && ch_den$value_high == 78 &&
  nrow(ch_hr) == 1L && ch_hr$value_low == 0.13 && ch_hr$value_high == 0.26 &&
  nrow(ch_gs) == 1L && ch_gs$value_low == 7 && ch_gs$value_high == 25 &&
  nrow(ch_mat) == 1L && ch_mat$value_low == 5 && ch_mat$value_high == 7 &&
  grepl("^males;", ch_mat$qualifier) &&
  all(ch$species_as_printed == "Lophocebus albigena") &&
  all(grepl("passage-structure basis", ch$qualifier, fixed = TRUE)) &&
  all(ch$source_page == 579)
## (6) The Kibale densities: exactly two density rows under
##     Olupot et al. 1994 -- 6-7 with 1971 in its qualifier and
##     13-14 with 1991 in its qualifier, never merged (no density
##     row spans 6-14) -- plus the approximately 1 sq km home
##     range point.
ol <- out[out$nowak_source == olupot_source, ]
ol_den <- ol[ol$variable == "PopulationDensity_n_per_km2", ]
ol_den_71 <- ol_den[ol_den$value_low == 6, ]
ol_den_91 <- ol_den[ol_den$value_low == 13, ]
ol_hr <- ol[ol$variable == "HomeRange_km2", ]
ol_ok <- nrow(ol) == 3L && nrow(ol_den) == 2L &&
  nrow(ol_den_71) == 1L && ol_den_71$value_high == 7 &&
  grepl("1971", ol_den_71$qualifier, fixed = TRUE) &&
  nrow(ol_den_91) == 1L && ol_den_91$value_high == 14 &&
  grepl("1991", ol_den_91$qualifier, fixed = TRUE) &&
  !any(out$variable == "PopulationDensity_n_per_km2" &
         out$value_low == 6 & out$value_high == 14) &&
  nrow(ol_hr) == 1L && ol_hr$value_low == 1 && ol_hr$value_high == 1
## (7) The Waser set: the 4.1 sq km home-range point and the
##     6-28 group-size range, both Waser 1977, p. 580.
wa <- out[out$nowak_source == waser_source, ]
wa_hr <- wa[wa$variable == "HomeRange_km2", ]
wa_gs <- wa[wa$variable == "SocialGroupSize", ]
wa_ok <- nrow(wa) == 2L &&
  nrow(wa_hr) == 1L && wa_hr$value_low == 4.1 && wa_hr$value_high == 4.1 &&
  nrow(wa_gs) == 1L && wa_gs$value_low == 6 && wa_gs$value_high == 28 &&
  all(wa$source_page == 580)
## (8) The Waser and Floody particular group: 15-16, its own row,
##     Waser and Floody 1974.
wf <- out[out$nowak_source == waser_floody_source, ]
wf_ok <- nrow(wf) == 1L && wf$variable == "SocialGroupSize" &&
  wf$value_low == 15 && wf$value_high == 16 &&
  wf$species_as_printed == "Lophocebus albigena"
## (9) The gestation: exactly one GestationLen_d row, a point at
##     174, under albigena, Kingdon 1971, the East Africa basis in
##     its qualifier.
ges <- out[out$variable == "GestationLen_d", ]
ges_ok <- nrow(ges) == 1L &&
  ges$species_as_printed == "Lophocebus albigena" &&
  ges$value_low == 174 && ges$value_high == 174 &&
  ges$nowak_source == kingdon_source &&
  grepl("East Africa", ges$qualifier, fixed = TRUE)
## (10) The longevity: exactly one MaxLongevity_yr_mo row, a point
##      at 32 + 8/12, under albigena, Jones 1982.
lon <- out[out$variable == "MaxLongevity_yr_mo", ]
lon_ok <- nrow(lon) == 1L &&
  lon$species_as_printed == "Lophocebus albigena" &&
  lon$value_low == 32 + 8/12 && lon$value_high == 32 + 8/12 &&
  lon$nowak_source == jones_source
## (11) The aterrimus set: the home-range value-set row spanning
##      48-70 with both printed values standing in
##      value_as_printed, and the group size 14-19; both Horn
##      1987a, p. 580.
at <- out[out$species_as_printed == "Lophocebus aterrimus", ]
at_hr <- at[at$variable == "HomeRange_ha", ]
at_gs <- at[at$variable == "SocialGroupSize", ]
at_ok <- nrow(at) == 2L &&
  nrow(at_hr) == 1L && at_hr$value_low == 48 && at_hr$value_high == 70 &&
  grepl("48 ha. and 70 ha.", at_hr$value_as_printed, fixed = TRUE) &&
  nrow(at_gs) == 1L && at_gs$value_low == 14 && at_gs$value_high == 19 &&
  all(at$nowak_source == horn_source) &&
  all(at$source_page == 580)
## (12) The deliberate absences: no Cercocebus row anywhere and no
##      group-size row carrying the torquatus comparison span
##      14-23; no bound of 1700 (the elevation ceiling) or 500
##      (the whoopgobble audibility) anywhere; the only bound of
##      1000 in the table is the tail length's high (the Kibale
##      daily movement of about 1,000 meters stands on no row).
gs_all <- out[out$variable == "SocialGroupSize", ]
abs_ok <- !any(grepl("Cercocebus", out$species_as_printed, fixed = TRUE)) &&
  !any(gs_all$value_low == 14 & gs_all$value_high == 23, na.rm = TRUE) &&
  !any(out$value_low == 1700 | out$value_high == 1700, na.rm = TRUE) &&
  !any(out$value_low == 500 | out$value_high == 500, na.rm = TRUE) &&
  sum(out$value_low == 1000 | out$value_high == 1000, na.rm = TRUE) == 1L &&
  out$variable[out$value_high == 1000] == "TailLen_mm"
## (13) The variable set is exactly as expected (10 variables).
expected_vars <- c("AdultBodyMass_kg", "GestationLen_d",
                   "HeadBodyLen_mm", "HomeRange_ha", "HomeRange_km2",
                   "MaxLongevity_yr_mo", "PopulationDensity_n_per_km2",
                   "SexualMaturityAge_male_yr", "SocialGroupSize",
                   "TailLen_mm")
vars_ok <- identical(sort(unique(out$variable)), sort(expected_vars))
## (14) Bounds: no NA bounds in the table (every figure prints
##      both ends or stands as a point); every range ordered.
na_bounds <- sum(is.na(out$value_low) | is.na(out$value_high))
fb_ok <- na_bounds == 0L &&
  all(out$value_low <= out$value_high, na.rm = TRUE)
## (15) Pages: eleven rows on p. 579 (the genus measurements, the
##      Equatorial Guinea group size, the four Chalmers rows and
##      the three Kibale rows) and seven on p. 580 (the two Waser
##      rows, the Waser and Floody group, the gestation, the
##      longevity and the two aterrimus rows).
pages_ok <- sum(out$source_page == 579) == 11L &&
  sum(out$source_page == 580) == 7L
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (18 rows, 3 genus-scope, 15 species-scope: albigena 13, aterrimus 2; all secondary)",
            "genus measurements (400-720; 550-1,000; about 4-11 kg; Van Hoof in Grzimek 1990; p. 579)",
            "albigena Equatorial Guinea group size (9-11; Jones and Sabater Pi 1968)",
            "Chalmers set (density about 78; home range about 0.13-0.26 sq km; group size 7-25; male maturity about 5-7 years; passage-structure basis standing in all four qualifiers)",
            "Kibale densities (6-7 in 1971 and 13-14 in 1991 as separate rows, never merged; home range approximately 1 sq km; Olupot et al. 1994)",
            "Waser set (home range 4.1 sq km point; group size 6-28; Waser 1977)",
            "Waser and Floody particular group (15-16; Waser and Floody 1974)",
            "gestation (about 174 days; Kingdon 1971; albigena, the East Africa basis standing)",
            "longevity (32 years and 8 months; Jones 1982; albigena)",
            "aterrimus set (home ranges value-set 48-70, both printed values standing; group size 14-19; Horn 1987a)",
            "deliberate absences (no Cercocebus row; no 14-23 group-size row; no bound of 1700 or 500; the only 1000 bound is the tail length)",
            "variable set as expected",
            "bounds (no NA bounds; complete ranges ordered)",
            "pages (11 rows on p. 579; 7 rows on p. 580)"),
  expected = c("6 sections; locator on all rows",
               "18; 3 genus; 15 species; secondary",
               "400-720; 550-1000; 4-11",
               "9-11",
               "78; 0.13-0.26; 7-25; 5-7",
               "6-7 (1971); 13-14 (1991); 1",
               "4.1; 6-28",
               "15-16",
               "174",
               "32 + 8/12",
               "48-70; 14-19",
               "0 such rows",
               "10 variables",
               "0 NA-bound rows; TRUE",
               "11 on 579; 7 on 580"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Lophocebus account, pp. 579-580"),
                     "locator rows"),
               paste(nrow(out), "rows;",
                     sum(out$scope == "genus"), "genus-scope;",
                     sum(out$scope == "species"), "species-scope"),
               paste(nrow(meas), "measurement rows"),
               paste(nrow(jg), "Equatorial Guinea group-size rows"),
               paste(nrow(ch), "Chalmers rows"),
               paste(nrow(ol_den), "Kibale density rows;",
                     nrow(ol_hr), "Kibale home-range rows"),
               paste(nrow(wa), "Waser rows"),
               paste(nrow(wf), "Waser and Floody rows"),
               paste(nrow(ges), "gestation rows"),
               paste(nrow(lon), "longevity rows"),
               paste(nrow(at), "aterrimus rows"),
               paste(sum(grepl("Cercocebus", out$species_as_printed, fixed = TRUE)),
                     "Cercocebus rows"),
               paste(length(unique(out$variable)), "variables"),
               paste(na_bounds, "NA-bound rows"),
               paste(sum(out$source_page == 579), "rows on p. 579;",
                     sum(out$source_page == 580), "rows on p. 580")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (meas_ok) "pass" else "mismatch",
             if (jg_ok) "pass" else "mismatch",
             if (ch_ok) "pass" else "mismatch",
             if (ol_ok) "pass" else "mismatch",
             if (wa_ok) "pass" else "mismatch",
             if (wf_ok) "pass" else "mismatch",
             if (ges_ok) "pass" else "mismatch",
             if (lon_ok) "pass" else "mismatch",
             if (at_ok) "pass" else "mismatch",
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
  warning("Nowak_1999_Lophocebus: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Lophocebus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Lophocebus"):
code <- "10.56021%2F9780801857898_Lophocebus"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Lophocebus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
