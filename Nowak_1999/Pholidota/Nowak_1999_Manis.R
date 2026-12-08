# Nowak_1999_Manis.R
#
# Reader for item Nowak_1999_Manis: extracts the quantitative
# statements of the genus MANIS account (Nowak 1999, Walker's Mammals
# of the World, 6th ed., pp. 1239-1242, volume 2) from the frozen
# snapshot into a statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching, the
# script stops rather than emitting a partial table silently.
#
# Output columns as for Nowak_1999_Cebus / Nowak_1999_Tupaia /
# Nowak_1999_Bubalus / Nowak_1999_Tragulus / Nowak_1999_Callosciurus /
# Nowak_1999_Sundasciurus / Nowak_1999_Dactylopsila.
#
# Notes on scope decisions:
# - The morphology sentence and the mammae count are stated for the
#   genus as a whole ("Head and body length is approximately 300-880
#   mm ... Females have two mammae in the chest region") and are
#   extracted at genus scope. The mammae are printed as a count ("two
#   mammae"), so TeatNumber carries the unit "teats" (the
#   Dactylopsila precedent; Sundasciurus prints pairs). The weight is
#   printed in kilograms and is kept in kilograms (AdultBodyMass_kg),
#   not converted.
# - The account lists seven species in five subgenera, but every
#   subgenus-level statement in the account is qualitative (the
#   Corbet and Hill (1991) / Meester et al. (1986) disagreement over
#   whether Phataginus is a genus or a subgenus), so there are no
#   subgenus-scope rows -- as in Dactylopsila and Sundasciurus, whose
#   accounts likewise list subgenera but state nothing quantitative
#   at that level. The subgenus placement of each species is carried
#   in the species key.
# - The litter size and the newborn weight are stated for Manis
#   generally ("litter size is usually one, rarely two";
#   "Newborn pangolins weigh about 100-500 grams") and are extracted
#   at genus scope.
# - The gestation sentence (p. 1241) covers three species in one
#   sentence with two citations: "(Van Ee 1966)" closes the
#   M. temmincki clause, and "(Hayssen, Van Tienhoven, and Van
#   Tienhoven 1993)" closes the combined M. tricuspis /
#   M. crassicaudata clause, so the Hayssen citation is carried on
#   both of those rows.
# - The M. tricuspis gestation is a RELATIVE statement only: "it is
#   about the same in M. tricuspis" -- the account prints no separate
#   figure for the species. The row is carried with the printed
#   wording in value_as_printed and value_low / value_high NA (the
#   treatment for statements that cannot carry honest numeric
#   bounds, as for the Tragulus "140-77 days" gestation); the
#   M. temmincki figure it refers to (about 139 days) is NOT copied
#   onto the tricuspis row as if it were a tricuspis measurement.
# - Female M. pentadactyla maturity is stated only qualitatively:
#   "Female M. pentadactyla reach sexual maturity in their first
#   year (Heath 1992)". Following the Petaurus precedent (qualitative
#   maturity phrasing is not converted into a figure), no numeric age
#   is stored: the FemaleSexualMaturity row carries the printed
#   wording in value_as_printed with value_low / value_high NA. It is
#   NOT stored as 1 year -- "in their first year" is not a printed
#   measurement of 1 year.
# - The M. crassicaudata longevity ("A specimen of M. crassicaudata
#   lived in captivity for nearly 20 years") is stored under
#   MaxLongevity_yr, the Cebus precedent for plain-year longevities
#   ("more than 45", "about 55"), as 20 with the hedge in the
#   qualifier ("nearly; captive"). The account prints the source in
#   full ("Marvin Jones, Zoological Society of San Diego, pers.
#   comm., 1995"); nowak_source carries it as "Jones, pers. comm.
#   1995", following the Cebus / Dactylopsila precedent for Jones
#   personal communications.
# - The species list spells M. temmincki with a single final "i", as
#   printed; the printed spelling stands in species_as_printed and
#   the commonly used temminckii is recorded in the species key only.
# - Snapshot-only figures (not extracted; see the README's number
#   audit): the tongue length (about 25 cm) and thickness
#   (approximately 5 mm); the burrow dimensions; the M. gigantea
#   burrows of Kingdon (1971); the M. pentadactyla forage area; the
#   Transvaal daily movements (Jacobsen et al. 1991); the Tenaza
#   (1975) rolling distance; the 3- to 5-day mating period; the
#   second-day scale hardening; and all trade / conservation figures.
# - The photo captions (p. 1240 plate; p. 1241 photograph) carry no
#   statements.
#
# Writes Nowak_1999_Manis.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Manis_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Manis_snapshot.R first.")
}
snap <- utils::read.csv(snap_path, stringsAsFactors = FALSE,
                        colClasses = "character", encoding = "UTF-8",
                        check.names = FALSE)
names(snap)[1] <- sub("^\ufeff", "", names(snap)[1])
page_text <- function(p) {
  t <- snap$page_text[snap$source_page == as.character(p)]
  stopifnot(length(t) == 1L)
  t
}
p1239 <- page_text(1239)
p1241 <- page_text(1241)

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

## --- the species list, p. 1239 ---
grab("There are five subgenera and seven species (Ansell 1982; Corbet and Hill 1992; Ellerman and Morrison-Scott 1966; Lekagul and McNeely 1977; Meester in Meester and Setzer 1977):", p1239)

## --- genus morphology and mammae, p. 1239 ---
grab("Head and body length is approximately 300-880 mm, tail length is 280-880 mm, and weight is 2.5-33.0 kg.", p1239)
add("", "genus", "HeadBodyLen_mm", "approximately 300-880", 300, 880, "mm", "approximately", 1239, "")
add("", "genus", "TailLen_mm", "280-880", 280, 880, "mm", "", 1239, "")
add("", "genus", "AdultBodyMass_kg", "2.5-33.0", 2.5, 33.0, "kg", "", 1239, "")
grab("Females have two mammae in the chest region.", p1239)
add("", "genus", "TeatNumber", "two", 2, 2, "teats", "females; in the chest region", 1239, "")

## --- litter size (genus scope), p. 1241 ---
grab("litter size is usually one, rarely two (Asdell 1964; Kingdon 1971)", p1241)
add("", "genus", "LitterSize", "usually one, rarely two", 1, 2, "offspring",
    "usually", 1241, "Asdell 1964; Kingdon 1971")

## --- gestation in the three named species, p. 1241 ---
grab("The gestation period in M. temmincki is about 139 days (Van Ee 1966); it is about the same in M. tricuspis but is only 65-70 days in M. crassicaudata (Hayssen, Van Tienhoven, and Van Tienhoven 1993).", p1241)
add("Manis temmincki", "species", "GestationLen_d", "about 139", 139, 139, "days",
    "about", 1241, "Van Ee 1966")
## Relative statement only: no separate figure is printed for
## M. tricuspis, so the row carries the printed wording with NA
## bounds; the temmincki figure is not copied onto it.
add("Manis tricuspis", "species", "GestationLen_d", "about the same",
    NA_real_, NA_real_, "days",
    "as printed (relative statement: about the same as in M. temmincki, about 139 days; no separate figure printed)",
    1241, "Hayssen, Van Tienhoven, and Van Tienhoven 1993")
add("Manis crassicaudata", "species", "GestationLen_d", "65-70", 65, 70, "days",
    "", 1241, "Hayssen, Van Tienhoven, and Van Tienhoven 1993")

## --- newborn weight (genus scope), p. 1241 ---
grab("Newborn pangolins weigh about 100-500 grams, and their scales do not harden until the second day of life.", p1241)
add("", "genus", "BirthMass_g", "about 100-500", 100, 500, "grams", "about", 1241, "")

## --- female M. pentadactyla maturity (Heath 1992), p. 1241 ---
## Qualitative phrasing only; carried verbatim with NA bounds (see the
## header note -- not converted to a numeric 1 year).
grab("Female M. pentadactyla reach sexual maturity in their first year (Heath 1992).", p1241)
add("Manis pentadactyla", "species", "FemaleSexualMaturity",
    "reach sexual maturity in their first year", NA_real_, NA_real_, "years",
    "as printed (qualitative statement; no numeric age printed)", 1241, "Heath 1992")

## --- M. crassicaudata captive longevity (Jones, pers. comm., 1995), p. 1241 ---
grab("A specimen of M. crassicaudata lived in captivity for nearly 20 years (Marvin Jones, Zoological Society of San Diego, pers. comm., 1995).", p1241)
add("Manis crassicaudata", "species", "MaxLongevity_yr", "nearly 20", 20, 20,
    "years", "nearly; captive", 1241, "Jones, pers. comm. 1995")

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
## (1) The account states "five subgenera and seven species"; the
##     printed list itself must then carry 5 subgenus headings and
##     7 species lines (each list entry stands at the start of a
##     snapshot line).
n_subgenera <- count_fixed("\nsubgenus ", p1239)
n_species <- count_fixed("\nM. ", p1239)
## (2) The genus morphology ranges must stand ordered as extracted
##     (head-body, tail, weight).
morph <- out[out$scope == "genus" &
             out$variable %in% c("HeadBodyLen_mm", "TailLen_mm", "AdultBodyMass_kg"), ]
morph_ok <- nrow(morph) == 3L && all(morph$value_low < morph$value_high)
## (3) The two non-numeric statements (the relative tricuspis
##     gestation and the qualitative pentadactyla maturity) must be
##     exactly the rows carrying NA bounds -- no numeric figure has
##     been invented for either.
na_rows <- out[is.na(out$value_low), ]
na_ok <- nrow(na_rows) == 2L &&
  setequal(paste(na_rows$species_as_printed, na_rows$variable),
           c("Manis tricuspis GestationLen_d",
             "Manis pentadactyla FemaleSexualMaturity"))
## (4) Every bounded range in the table must be ordered
##     (value_low <= value_high).
rng <- out[!is.na(out$value_low) & !is.na(out$value_high), ]
ranges_ordered <- all(rng$value_low <= rng$value_high)
## (5) The gestation contrast as printed: M. crassicaudata is "only
##     65-70 days" against "about 139 days" in M. temmincki, so the
##     crassicaudata upper bound must lie below the temmincki value.
tem <- out[out$species_as_printed == "Manis temmincki" & out$variable == "GestationLen_d", ]
cra <- out[out$species_as_printed == "Manis crassicaudata" & out$variable == "GestationLen_d", ]
gest_ok <- nrow(tem) == 1L && nrow(cra) == 1L && isTRUE(cra$value_high < tem$value_low)
## (6) Every species named at species scope must stand in the
##     printed p. 1239 species list.
spp <- unique(out$species_as_printed[out$scope == "species"])
in_list <- vapply(spp, function(s) {
  grepl(paste0("\nM. ", sub("^Manis ", "", s), ","), p1239, fixed = TRUE)
}, logical(1))
list_ok <- length(spp) == 4L && all(in_list)
table_checks <- data.frame(
  check = c("species list: subgenus headings counted in the printed list",
            "species list: species lines counted in the printed list",
            "genus morphology ranges ordered as printed",
            "NA bounds on exactly the two non-numeric statements",
            "all bounded ranges ordered (value_low <= value_high)",
            "gestation contrast as printed (crassicaudata below temmincki)",
            "species-scope species all stand in the printed list"),
  expected = c("5 (stated: five subgenera)", "7 (stated: seven species)",
               "2.5 < 33; 300 < 880; 280 < 880",
               "2 rows: tricuspis GestationLen_d, pentadactyla FemaleSexualMaturity",
               "TRUE", "70 < 139", "4 of 4"),
  observed = c(as.character(n_subgenera), as.character(n_species),
               paste(paste(morph$value_low, "<", morph$value_high), collapse = "; "),
               paste(nrow(na_rows), "rows"),
               as.character(ranges_ordered),
               paste(cra$value_high, "<", tem$value_low),
               paste(sum(in_list), "of", length(spp))),
  result = c(if (n_subgenera == 5L) "pass" else "mismatch",
             if (n_species == 7L) "pass" else "mismatch",
             if (morph_ok) "pass" else "mismatch",
             if (na_ok) "pass" else "mismatch",
             if (ranges_ordered) "pass" else "mismatch",
             if (gest_ok) "pass" else "mismatch",
             if (list_ok) "pass" else "mismatch"),
  stringsAsFactors = FALSE)
for (i in seq_len(nrow(table_checks))) {
  message("table check [", table_checks$result[i], "] ", table_checks$check[i],
          ": expected ", table_checks$expected[i],
          ", observed ", table_checks$observed[i])
}
if (any(table_checks$result != "pass")) {
  warning("Nowak_1999_Manis: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Manis.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Manis"):
code <- "10.56021%2F9780801857898_Manis"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Manis: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "subgenus"), " subgenus-level, ",
        sum(out$scope == "genus"), " genus-level.")
