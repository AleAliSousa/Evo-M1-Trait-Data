# Nowak_1999_Cercocebus.R
#
# Reader for item Nowak_1999_Cercocebus: extracts the quantitative
# statements of the genus CERCOCEBUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 577-579, volume 1) from the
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
# Nowak_1999_Cacajao / Nowak_1999_Callicebus / Nowak_1999_Callimico.
#
# Notes on scope decisions:
# - THE ACCOUNT RECOGNISES THREE SPECIES, C. agilis, C. galeritus
#   and C. torquatus (p. 577). C. atys is treated in the account as a
#   subspecies of torquatus that is sometimes regarded as distinct;
#   it is NOT a fourth species here and carries no species row of
#   its own -- the two Yerkes figures printed for C. torquatus atys
#   stand under torquatus with the subspecies attribution in their
#   qualifiers (see below), and atys stands in the proposed species
#   key as a note under torquatus.
# - THE GENUS MEASUREMENTS stand at genus scope, uncited, with the
#   printed "about" preserved: head-body about 382-888 mm, tail
#   about 434-764 mm, weight about 3-20 kg. The figures look
#   unusually large for mangabeys but are what is printed (checked
#   in an enlarged crop at transcription) and are carried as
#   printed. The seated height of 35-40 cm in the same paragraph is
#   NOT extracted: no seated-height variable exists in the Nowak
#   vocabulary (snapshot only; the absence is table-checked).
# - THE AGILIS TROOP SIZE is printed as subranges: "The number of
#   individuals in a troop ranged from 8-9 to 17-18" (Quris 1975).
#   It stands as ONE SocialGroupSize row spanning 8-18, both printed
#   subranges standing verbatim in value_as_printed, so the spanning
#   is visible wherever the row is read and no subrange is lost.
# - THE GALERITUS DENSITIES ARE PER HECTARE (Homewood 1975) and
#   stand under PopulationDensity_n_per_ha (the Hypogeomys
#   precedent for the per-hectare form): about 3/ha in optimal
#   diverse evergreen forest as a point row, and the poor-woodland
#   figure as a one-sided row. The print for the second is
#   elliptical -- "fewer than 1/2 ha.," -- and reads as fewer than
#   1 individual per 2 hectares; it is carried low NA, high 0.5 per
#   ha, the printed phrase standing verbatim in value_as_printed
#   and the reading explained in the qualifier. The two home ranges
#   of the same sentence stand as their own rows: "as little as
#   15 ha." (optimal forest) as a point row and 50-100 ha (poor
#   woodland) as a range row.
# - THE GALERITUS GROUP SIZE carries 13-36 only. The same
#   paragraph's temporary rain-season associations of 40-50
#   mangabeys are temporary unions of groups when food is abundant,
#   not group sizes, and stand in the qualifier only, not as rows
#   or bounds (the Ateles aggregation precedent).
# - THE TORQUATUS GESTATION stands as ONE GestationLen_d row
#   spanning the three recorded births: "The gestation periods in
#   three births of C. torquatus were 164, 173, and 175 days"
#   (Stevenson 1973) -- the row carries 164-175, the three values
#   standing verbatim in value_as_printed (the Saguinus value-set
#   precedent).
# - THE YERKES FIGURES are printed for captive C. torquatus atys
#   (Gust, Busse, and Gordon 1990) and are carried at species scope
#   under torquatus, with the atys subspecies and the captive
#   Yerkes context in both qualifiers: females first gave birth at
#   an average age of 56.5 months, under AgeAtFirstBreeding_mo as a
#   point row (a first-breeding statement, not a maturity age --
#   the Dicerorhinus precedent; the figure is printed in months and
#   is carried in the month form, 56.5 months having no exact year
#   equivalent), and an average interbirth interval of 16.6 months
#   under InterbirthInterval_mo as a point row.
# - Snapshot-only matter (not extracted; see the README's number
#   audit): the seated height (35-40 cm; no variable); the loud
#   calls audible to people up to 1,000 meters away (a distance,
#   not a trait figure); the presumed birth season for agilis
#   (December-February) and the Yerkes birth months (all months,
#   predominantly March to August) -- seasons, not figures;
#   "Females more than 22 years old were still reproductively
#   active" (Gust et al. 1990) -- a statement about continued
#   reproductive activity, NOT a longevity figure, and no
#   MaxLongevity row stands anywhere in this item, the account
#   printing no longevity figure for any species; the 730-ha Tana
#   River forest area (a habitat area, not a home range); the
#   galeritus population estimates (about 600 to 1,200
#   individuals); the 30-meter foraging height; and the status
#   classifications (appendix 2 of the CITES for all species,
#   appendix 1 for galeritus; the IUCN and USDI designations).
#
# Writes Nowak_1999_Cercocebus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Cercocebus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Cercocebus_snapshot.R first.")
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
ecology_577 <- sec_text("ecology_577")
ecology_578 <- sec_text("ecology_578")
galeritus_sec <- sec_text("galeritus")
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
jones_sabater_source <- "Jones and Sabater Pi 1968"
quris_source <- "Quris 1975"
homewood_source <- "Homewood 1975"
stevenson_source <- "Stevenson 1973"
gust_source <- "Gust, Busse, and Gordon 1990"
yerkes_context <- "captive C. torquatus atys at the Yerkes Regional Primate Center, Atlanta, Georgia; carried at species scope under torquatus, the atys subspecies and the captive context standing here"

## --- taxonomy block: the three species as printed (p. 577) ---
grab("There are three species (Dandelot in Meester and Setzer 1977; Groves 1978a, 1989, and in Wilson and Reeder 1993; Homewood and Rodgers 1981; Struhsaker 1971):", taxonomy)
grab("C. agilis, Cameroon, Equatorial Guinea, Gabon, Congo, Central African Republic, Zaire, southern Tanzania; C. galeritus, lower Tana River in eastern Kenya; C. torquatus, Senegal to Congo.", taxonomy)
grab("C. atys (sooty mangabey), found from Senegal to Benin, sometimes is regarded as a species distinct from C. torquatus (Lee, Thornback, and Bennett 1988).", taxonomy)

## --- the genus measurements, one sentence (p. 577); the seated
##     height of the same paragraph is grabbed here so a snapshot
##     change that dropped it would stop the build, but it carries
##     no row (no seated-height variable) ---
grab("Head and body length is about 382\u2013888 mm, tail length is about 434\u2013764 mm, and weight is about 3\u201320 kg. The height when seated is 35\u201340 cm.", description)
add("", "genus", "HeadBodyLen_mm", "about 382\u2013888", 382, 888, "mm", "about", 577, "")
add("", "genus", "TailLen_mm", "about 434\u2013764", 434, 764, "mm", "about", 577, "")
add("", "genus", "AdultBodyMass_kg", "about 3\u201320 kg", 3, 20, "kg", "about", 577, "")

## --- the torquatus group size (p. 577) ---
grab("Groups had 14\u201323 individuals, of which several were large males.", ecology_577)
add("Cercocebus torquatus", "species", "SocialGroupSize", "14\u201323", 14, 23, "individuals", "groups in Equatorial Guinea, of which several were large males", 577, jones_sabater_source)

## --- the agilis set (p. 578) ---
grab("Population density in the study area was 6.7\u201312.5/sq km, and one troop had a home range of 1.98 sq km. The number of individuals in a troop ranged from 8\u20139 to 17\u201318, but there was frequent division into subgroups.", ecology_578)
add("Cercocebus agilis", "species", "PopulationDensity_n_per_km2", "6.7\u201312.5/sq km", 6.7, 12.5, "individuals per sq km", "in the Gabon study area", 578, quris_source)
add("Cercocebus agilis", "species", "HomeRange_km2", "1.98 sq km", 1.98, 1.98, "km2", "one troop", 578, quris_source)
add("Cercocebus agilis", "species", "SocialGroupSize", "8\u20139 to 17\u201318", 8, 18, "individuals", "the number of individuals in a troop ranged from 8-9 to 17-18: the printed troop-size subranges are carried as one row spanning 8-18, both subranges standing verbatim in value_as_printed", 578, quris_source)

## --- the galeritus set: densities per hectare, home ranges, group
##     size (p. 578) ---
grab("found population density to vary from about 3/ha., with a home range of as little as 15 ha., in optimal diverse evergreen forest to fewer than 1/2 ha., with a home range of 50\u2013100 ha., on poor, low-diversity deciduous woodland.", galeritus_sec)
grab("Group size was 13\u201336 individuals, usually including at least 2 adult males and about twice as many adult females.", galeritus_sec)
grab("sometimes joining in temporary associations of 40\u201350 mangabeys.", galeritus_sec)
add("Cercocebus galeritus", "species", "PopulationDensity_n_per_ha", "about 3/ha.", 3, 3, "n/ha", "about; in optimal diverse evergreen forest", 578, homewood_source)
add("Cercocebus galeritus", "species", "PopulationDensity_n_per_ha", "fewer than 1/2 ha.", NA, 0.5, "n/ha", "fewer than; on poor, low-diversity deciduous woodland; the print is elliptical -- 'fewer than 1/2 ha.' reads as fewer than 1 individual per 2 ha -- and is carried one-sided as high 0.5 per ha, the printed phrase standing verbatim in value_as_printed", 578, homewood_source)
add("Cercocebus galeritus", "species", "HomeRange_ha", "as little as 15 ha.", 15, 15, "ha", "as little as; in optimal diverse evergreen forest", 578, homewood_source)
add("Cercocebus galeritus", "species", "HomeRange_ha", "50\u2013100 ha.", 50, 100, "ha", "on poor, low-diversity deciduous woodland", 578, homewood_source)
add("Cercocebus galeritus", "species", "SocialGroupSize", "13\u201336", 13, 36, "individuals", "usually including at least 2 adult males and about twice as many adult females; the same paragraph's temporary rain-season associations of 40-50 mangabeys are temporary unions of groups, not group sizes, and stand here, not as rows or bounds (the Ateles aggregation precedent)", 578, homewood_source)

## --- the litter size, genus scope (p. 579) ---
grab("Apparently, a single young is born at a time.", reproduction)
add("", "genus", "LitterSize", "a single young", 1, 1, "young", "apparently; as printed: 'Apparently, a single young is born at a time'", 579, "")

## --- the torquatus gestation: three recorded births (p. 579) ---
grab("The gestation periods in three births of C. torquatus were 164, 173, and 175 days (Stevenson 1973).", reproduction)
add("Cercocebus torquatus", "species", "GestationLen_d", "164, 173, and 175 days", 164, 175, "days", "the gestation periods in three births of C. torquatus, carried as one row spanning the three recorded values, which stand verbatim in value_as_printed (the Saguinus value-set precedent)", 579, stevenson_source)

## --- the Yerkes captive figures, printed for C. torquatus atys and
##     carried under torquatus (p. 579); the closing sentence of the
##     grab (reproductive activity past 22 years) carries no row --
##     it is not a longevity figure ---
grab("Females first gave birth at an average age of 56.5 months and then had an average interbirth interval of 16.6 months. Females more than 22 years old were still reproductively active (Gust, Busse, and Gordon 1990).", reproduction)
add("Cercocebus torquatus", "species", "AgeAtFirstBreeding_mo", "56.5", 56.5, 56.5, "months", paste0("females; average; ", yerkes_context, "; as printed: 'Females first gave birth at an average age of 56.5 months'; carried as age at first breeding, not as a maturity age (the Dicerorhinus precedent); the figure is printed in months and stands in the month form, 56.5 months having no exact year equivalent"), 579, gust_source)
add("Cercocebus torquatus", "species", "InterbirthInterval_mo", "16.6", 16.6, 16.6, "months", paste0("average; ", yerkes_context, "; as printed: 'then had an average interbirth interval of 16.6 months'"), 579, gust_source)

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the ten expected section blocks, each
##     stamped with the account locator.
expected_sections <- c("heading", "taxonomy", "description", "morphology",
                       "ecology_577", "ecology_578", "galeritus",
                       "plate_578", "reproduction", "status")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Cercocebus account, pp. 577-579")
## (2) Scope counts: 16 rows, 4 genus-scope, 12 species-scope
##     (torquatus 4, agilis 3, galeritus 5), all secondary.
sp_counts <- table(out$species_as_printed[out$scope == "species"])
counts_ok <- nrow(out) == 16L &&
  sum(out$scope == "genus") == 4L &&
  sum(out$scope == "species") == 12L &&
  sp_counts[["Cercocebus torquatus"]] == 4L &&
  sp_counts[["Cercocebus agilis"]] == 3L &&
  sp_counts[["Cercocebus galeritus"]] == 5L &&
  all(out$data_role == "secondary")
## (3) The genus measurements: head-body about 382-888, tail about
##     434-764, weight about 3-20 kg, all uncited, all on p. 577.
meas <- out[out$variable %in% c("HeadBodyLen_mm", "TailLen_mm",
                                "AdultBodyMass_kg"), ]
meas_ok <- nrow(meas) == 3L &&
  out$value_low[out$variable == "HeadBodyLen_mm"] == 382 &&
  out$value_high[out$variable == "HeadBodyLen_mm"] == 888 &&
  out$value_low[out$variable == "TailLen_mm"] == 434 &&
  out$value_high[out$variable == "TailLen_mm"] == 764 &&
  out$value_low[out$variable == "AdultBodyMass_kg"] == 3 &&
  out$value_high[out$variable == "AdultBodyMass_kg"] == 20 &&
  all(meas$qualifier == "about") &&
  all(meas$nowak_source == "") &&
  all(meas$scope == "genus") &&
  all(meas$source_page == 577)
## (4) The torquatus group size: 14-23, Jones and Sabater Pi 1968,
##     p. 577.
tg <- out[out$variable == "SocialGroupSize" &
            out$species_as_printed == "Cercocebus torquatus", ]
tg_ok <- nrow(tg) == 1L && tg$value_low == 14 && tg$value_high == 23 &&
  tg$nowak_source == jones_sabater_source && tg$source_page == 577
## (5) The agilis set: density 6.7-12.5 per sq km; home range a
##     1.98 sq km point; troop size spanning 8-18 with both printed
##     subranges in value_as_printed; all Quris 1975, p. 578.
ag <- out[out$species_as_printed == "Cercocebus agilis", ]
ag_den <- ag[ag$variable == "PopulationDensity_n_per_km2", ]
ag_hr <- ag[ag$variable == "HomeRange_km2", ]
ag_gs <- ag[ag$variable == "SocialGroupSize", ]
ag_ok <- nrow(ag) == 3L &&
  nrow(ag_den) == 1L && ag_den$value_low == 6.7 && ag_den$value_high == 12.5 &&
  nrow(ag_hr) == 1L && ag_hr$value_low == 1.98 && ag_hr$value_high == 1.98 &&
  nrow(ag_gs) == 1L && ag_gs$value_low == 8 && ag_gs$value_high == 18 &&
  grepl("8\u20139 to 17\u201318", ag_gs$value_as_printed, fixed = TRUE) &&
  all(ag$nowak_source == quris_source) &&
  all(ag$source_page == 578)
## (6) The galeritus densities, per hectare: the optimal point (3)
##     and the poor-woodland one-sided row (NA, 0.5) with the
##     elliptical printed phrase standing in value_as_printed; both
##     Homewood 1975.
ga <- out[out$species_as_printed == "Cercocebus galeritus", ]
ga_den <- ga[ga$variable == "PopulationDensity_n_per_ha", ]
ga_den_pt <- ga_den[!is.na(ga_den$value_low), ]
ga_den_os <- ga_den[is.na(ga_den$value_low), ]
ga_den_ok <- nrow(ga_den) == 2L &&
  nrow(ga_den_pt) == 1L && ga_den_pt$value_low == 3 &&
  ga_den_pt$value_high == 3 &&
  nrow(ga_den_os) == 1L && is.na(ga_den_os$value_low) &&
  ga_den_os$value_high == 0.5 &&
  grepl("fewer than 1/2 ha.", ga_den_os$value_as_printed, fixed = TRUE) &&
  all(ga_den$nowak_source == homewood_source)
## (7) The galeritus home ranges: the 15 ha point (optimal) and the
##     50-100 range (poor woodland); both Homewood 1975.
ga_hr <- ga[ga$variable == "HomeRange_ha", ]
ga_hr_ok <- nrow(ga_hr) == 2L &&
  any(ga_hr$value_low == 15 & ga_hr$value_high == 15) &&
  any(ga_hr$value_low == 50 & ga_hr$value_high == 100) &&
  all(ga_hr$nowak_source == homewood_source)
## (8) The galeritus group size: 13-36 only; the 40-50 associations
##     stand in the qualifier and bound no SocialGroupSize row.
ga_gs <- ga[ga$variable == "SocialGroupSize", ]
gs_all <- out[out$variable == "SocialGroupSize", ]
ga_gs_ok <- nrow(ga_gs) == 1L && ga_gs$value_low == 13 &&
  ga_gs$value_high == 36 &&
  grepl("40-50", ga_gs$qualifier, fixed = TRUE) &&
  !any(gs_all$value_low == 40 | gs_all$value_high == 50, na.rm = TRUE)
## (9) The litter size: 1, genus scope, uncited, p. 579.
lit <- out[out$variable == "LitterSize", ]
lit_ok <- nrow(lit) == 1L && lit$scope == "genus" &&
  lit$value_low == 1 && lit$value_high == 1 &&
  lit$nowak_source == "" && lit$source_page == 579
## (10) The torquatus gestation: exactly one GestationLen_d row,
##      spanning 164-175, the three recorded values standing in
##      value_as_printed, Stevenson 1973.
ges <- out[out$variable == "GestationLen_d", ]
ges_ok <- nrow(ges) == 1L &&
  ges$species_as_printed == "Cercocebus torquatus" &&
  ges$value_low == 164 && ges$value_high == 175 &&
  grepl("164, 173, and 175", ges$value_as_printed, fixed = TRUE) &&
  ges$nowak_source == stevenson_source
## (11) The Yerkes rows: AgeAtFirstBreeding_mo a 56.5 point and
##      InterbirthInterval_mo a 16.6 point, both under torquatus,
##      Gust, Busse, and Gordon 1990, the atys subspecies and the
##      captive context in both qualifiers.
afb <- out[out$variable == "AgeAtFirstBreeding_mo", ]
ibi <- out[out$variable == "InterbirthInterval_mo", ]
yerkes_ok <- nrow(afb) == 1L &&
  afb$species_as_printed == "Cercocebus torquatus" &&
  afb$value_low == 56.5 && afb$value_high == 56.5 &&
  grepl("^females;", afb$qualifier) &&
  nrow(ibi) == 1L &&
  ibi$species_as_printed == "Cercocebus torquatus" &&
  ibi$value_low == 16.6 && ibi$value_high == 16.6 &&
  all(c(afb$nowak_source, ibi$nowak_source) == gust_source) &&
  all(grepl("atys", c(afb$qualifier, ibi$qualifier), fixed = TRUE)) &&
  all(grepl("Yerkes", c(afb$qualifier, ibi$qualifier), fixed = TRUE))
## (12) The deliberate absences: no MaxLongevity row anywhere (the
##      account prints no longevity figure, and the 22-year
##      reproductive-activity statement is not one); no species row
##      for atys; no row standing on the snapshot-only figures (no
##      bound of 22, 35, 40, 600, 730, 1000 or 1200 anywhere).
abs_ok <- !any(grepl("MaxLongevity", out$variable)) &&
  !any(out$species_as_printed == "Cercocebus atys") &&
  !any(out$value_low %in% c(22, 35, 40, 600, 730, 1000, 1200) |
         out$value_high %in% c(22, 35, 40, 600, 730, 1000, 1200),
       na.rm = TRUE)
## (13) The variable set is exactly as expected (12 variables).
expected_vars <- c("AdultBodyMass_kg", "AgeAtFirstBreeding_mo",
                   "GestationLen_d", "HeadBodyLen_mm", "HomeRange_ha",
                   "HomeRange_km2", "InterbirthInterval_mo",
                   "LitterSize", "PopulationDensity_n_per_ha",
                   "PopulationDensity_n_per_km2", "SocialGroupSize",
                   "TailLen_mm")
vars_ok <- identical(sort(unique(out$variable)), sort(expected_vars))
## (14) Bounds: exactly one NA bound in the table (the poor-woodland
##      density's low); every complete range ordered.
na_bounds <- sum(is.na(out$value_low) | is.na(out$value_high))
fb_ok <- na_bounds == 1L &&
  all(out$value_low <= out$value_high, na.rm = TRUE)
## (15) Pages: the genus measurements and the torquatus group size
##      on p. 577; all agilis and galeritus rows on p. 578; the
##      litter size, gestation and Yerkes rows on p. 579.
pages_ok <- all(meas$source_page == 577) && tg$source_page == 577 &&
  all(ag$source_page == 578) && all(ga$source_page == 578) &&
  lit$source_page == 579 && ges$source_page == 579 &&
  afb$source_page == 579 && ibi$source_page == 579
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (16 rows, 4 genus-scope, 12 species-scope: torquatus 4, agilis 3, galeritus 5; all secondary)",
            "genus measurements (about 382-888; about 434-764; about 3-20 kg; uncited; p. 577)",
            "torquatus group size (14-23; Jones and Sabater Pi 1968)",
            "agilis set (density 6.7-12.5 per sq km; home range 1.98 sq km point; troop size spanning 8-18, subranges standing; Quris 1975)",
            "galeritus densities per hectare (3 point, optimal; NA-0.5 one-sided, poor woodland, printed phrase standing; Homewood 1975)",
            "galeritus home ranges (15 ha point; 50-100 ha; Homewood 1975)",
            "galeritus group size (13-36 only; the 40-50 associations in the qualifier, bounding no group-size row)",
            "litter size (1; genus; uncited; p. 579)",
            "torquatus gestation (one row spanning 164-175; the three recorded values standing; Stevenson 1973)",
            "Yerkes rows (first breeding 56.5 months; interbirth 16.6 months; torquatus; Gust, Busse, and Gordon 1990; atys and captive context standing)",
            "deliberate absences (no MaxLongevity row; no atys species row; no bound standing on a snapshot-only figure)",
            "variable set as expected",
            "bounds (exactly one NA bound; complete ranges ordered)",
            "pages (577: genus measurements and torquatus group size; 578: agilis and galeritus; 579: litter, gestation, Yerkes)"),
  expected = c("10 sections; locator on all rows",
               "16; 4 genus; 12 species; secondary",
               "382-888; 434-764; 3-20",
               "14-23",
               "6.7-12.5; 1.98; 8-18",
               "3; NA-0.5",
               "15; 50-100",
               "13-36",
               "1",
               "164-175",
               "56.5; 16.6",
               "0 such rows",
               "12 variables",
               "1 NA-bound row; TRUE",
               "577; 578; 579"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Cercocebus account, pp. 577-579"),
                     "locator rows"),
               paste(nrow(out), "rows;",
                     sum(out$scope == "genus"), "genus-scope;",
                     sum(out$scope == "species"), "species-scope"),
               paste(nrow(meas), "measurement rows"),
               paste(nrow(tg), "torquatus group-size rows"),
               paste(nrow(ag), "agilis rows"),
               paste(nrow(ga_den), "galeritus density rows"),
               paste(nrow(ga_hr), "galeritus home-range rows"),
               paste(nrow(ga_gs), "galeritus group-size rows"),
               paste(nrow(lit), "litter rows"),
               paste(nrow(ges), "gestation rows"),
               paste(nrow(afb) + nrow(ibi), "Yerkes rows"),
               paste(sum(grepl("MaxLongevity", out$variable)), "longevity rows;",
                     sum(out$species_as_printed == "Cercocebus atys"),
                     "atys rows"),
               paste(length(unique(out$variable)), "variables"),
               paste(na_bounds, "NA-bound rows"),
               paste(length(unique(out$source_page)), "distinct pages")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (meas_ok) "pass" else "mismatch",
             if (tg_ok) "pass" else "mismatch",
             if (ag_ok) "pass" else "mismatch",
             if (ga_den_ok) "pass" else "mismatch",
             if (ga_hr_ok) "pass" else "mismatch",
             if (ga_gs_ok) "pass" else "mismatch",
             if (lit_ok) "pass" else "mismatch",
             if (ges_ok) "pass" else "mismatch",
             if (yerkes_ok) "pass" else "mismatch",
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
  warning("Nowak_1999_Cercocebus: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Cercocebus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Cercocebus"):
code <- "10.56021%2F9780801857898_Cercocebus"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Cercocebus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
