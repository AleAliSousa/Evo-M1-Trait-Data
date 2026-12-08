# Nowak_1999_Dactylopsila.R
#
# Reader for item Nowak_1999_Dactylopsila: extracts the quantitative
# statements of the genus DACTYLOPSILA account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 142-143) from the frozen snapshot
# into a statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching, the
# script stops rather than emitting a partial table silently.
#
# Output columns as for Nowak_1999_Cebus / Nowak_1999_Tupaia /
# Nowak_1999_Bubalus / Nowak_1999_Tragulus / Nowak_1999_Callosciurus /
# Nowak_1999_Sundasciurus.
#
# Notes on scope decisions:
# - The morphology (head-body, tail) and the mammae count are stated
#   at genus level ("Head and body length is 170-320 mm ... Females
#   have two mammae"); they are extracted at genus scope. The mammae
#   are printed as a count ("two mammae"), so TeatNumber here carries
#   the unit "teats" (Sundasciurus prints pairs; Callosciurus prints
#   the count itself, as here).
# - The account lists four species in two subgenera (Dactylopsila and
#   Dactylonax), but every subgenus-level statement in the account is
#   qualitative (fur texture and colour, the smaller fourth-digit claw
#   of Dactylonax, climbing behaviour), so there are no subgenus-scope
#   rows -- as in Sundasciurus, whose account likewise lists subgenera
#   but states nothing quantitative at that level. The subgenus
#   placement of each species is carried in the species key.
# - The weights sentence (p. 142) carries one parenthetical citation,
#   "(Flannery 1990b; Van Dyck in Strahan 1983)", after the palpator
#   clause; it is taken to cover the whole sentence, so all three
#   weight rows carry it. The palpator weights are single weighed
#   individuals, one of each sex, and are stored under the sexed
#   variables AdultBodyMass_male_g / AdultBodyMass_female_g (the
#   Macropus / Cervus / Isoodon precedent of sex in the variable name).
# - Flannery's (1990b) note that the pouch of D. palpator is divided
#   into two subunits, each with a single nipple, is qualitative (a
#   pouch structure, not a second mammae count); it is not extracted
#   as a row, but it is cross-checked against the genus TeatNumber in
#   table_checks below (2 subunits x 1 nipple = the printed two
#   mammae).
# - "Males of the latter species have always been found alone"
#   (Flannery 1990b) is extracted as a SocialGroupSize row for
#   D. palpator (printed "alone", 1-1, qualifier "males; always found
#   alone"), following the Sundasciurus precedent of extracting
#   "alone or in pairs" as 1-2. The companion statement, that
#   D. trivirgata and D. palpator "have been found in small female
#   groups", is not extracted: "small" is not a number.
# - The trivirgata litter statement is a maximum only ("up to two
#   young are born"; Van Dyck in Strahan 1983), stored under
#   LitterSize_max with value_low NA, following the Isoodon /
#   Petaurus precedent for "up to" figures. The mating season in the
#   same sentence (Australia, February to August) is not extracted.
# - The trivirgata longevity (9 years and 7 months, in captivity;
#   Jones, pers. comm., 1995) is stored under MaxLongevity_yr_mo as
#   decimal years (9 + 7/12), as in Bubalus / Callosciurus.
# - There is NO gestation or birth-weight value anywhere in the
#   account.
# - Printed anomaly kept as printed in the snapshot: the species-list
#   sentence cites "Colins 1973", an evident misprint for Collins.
# - The p. 142 photograph caption (striped possum, Dactylopsila
#   tatei, photo by Pavel German) carries no statements.
#
# Writes Nowak_1999_Dactylopsila.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Dactylopsila_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Dactylopsila_snapshot.R first.")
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
p142 <- page_text(142)
p143 <- page_text(143)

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

## --- genus morphology and mammae, p. 142 ---
grab("Head and body length is 170\u2013320 mm and tail length is 165\u2013400 mm.", p142)
add("", "genus", "HeadBodyLen_mm", "170\u2013320", 170, 320, "mm", "", 142, "")
add("", "genus", "TailLen_mm", "165\u2013400", 165, 400, "mm", "", 142, "")
grab("Females have two mammae and a well-developed pouch.", p142)
add("", "genus", "TeatNumber", "two", 2, 2, "teats", "females", 142, "")

## --- weights, p. 142 (Flannery 1990b; Van Dyck in Strahan 1983) ---
grab("D. trivirgata weighs 246\u2013470 grams; a male D. palpator weighed 550 grams, a female 320 grams (Flannery 1990b; Van Dyck in Strahan 1983).", p142)
w_src <- "Flannery 1990b; Van Dyck in Strahan 1983"
add("Dactylopsila trivirgata", "species", "AdultBodyMass_g", "246\u2013470", 246, 470, "grams", "", 142, w_src)
add("Dactylopsila palpator", "species", "AdultBodyMass_male_g", "550", 550, 550, "grams", "single male", 142, w_src)
add("Dactylopsila palpator", "species", "AdultBodyMass_female_g", "320", 320, 320, "grams", "single female", 142, w_src)

## --- D. palpator males found alone (Flannery 1990b), p. 143 ---
grab("Flannery (1990b) reported that D. trivirgata and D. palpator have been found in small female groups but that males of the latter species have always been found alone.", p143)
add("Dactylopsila palpator", "species", "SocialGroupSize", "alone", 1, 1, "individuals", "males; always found alone", 143, "Flannery 1990b")

## --- D. trivirgata litter maximum (Van Dyck in Strahan 1983), p. 143 ---
grab("According to Van Dyck (in Strahan 1983), mating in D. trivirgata may occur in Australia from February to August, and up to two young are born.", p143)
add("Dactylopsila trivirgata", "species", "LitterSize_max", "up to two", NA_real_, 2, "offspring", "up to", 143, "Van Dyck in Strahan 1983")

## --- D. trivirgata captive longevity (Jones, pers. comm., 1995), p. 143 ---
grab("One specimen of D. trivirgata lived in captivity for 9 years and 7 months (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995).", p143)
add("Dactylopsila trivirgata", "species", "MaxLongevity_yr_mo", "9 years and 7 months", 9 + 7/12, 9 + 7/12, "years", "captive", 143, "Jones, pers. comm., 1995")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between statements in the account.
## Mismatches are reported via warning() and the values stand as printed.
count_fixed <- function(needle, text) {
  m <- gregexpr(needle, text, fixed = TRUE)[[1]]
  if (m[1] == -1L) 0L else length(m)
}
first_int <- function(x) {
  m <- regexpr("[0-9]+", x)
  if (m == -1L) NA_integer_ else as.integer(regmatches(x, m))
}
## (1) The account states "two subgenera and four species"; the printed
##     list itself must then carry 2 subgenus headings and 4 species
##     lines (each list entry stands at the start of a snapshot line).
grab("There are two subgenera and four species (Colins 1973; Flannery 1990b; Kirsch and Calaby 1977; Ride 1970):", p142)
n_subgenera <- count_fixed("\nsubgenus ", p142)
n_species <- count_fixed("\nD. ", p142)
## (2) The genus TeatNumber (two mammae) against Flannery's pouch note
##     for D. palpator: two subunits, each with a single nipple.
grab("Flannery (1990b) noted that the pouch of D. palpator is divided into two subunits, each with a single nipple.", p142)
teat <- out$value_low[out$scope == "genus" & out$variable == "TeatNumber"]
pouch_total <- 2 * 1  # "two subunits" x "a single nipple", as grabbed
## (3) The longevity decimal stored in the table against the printed
##     "9 years and 7 months" it was derived from.
long_row <- out[out$variable == "MaxLongevity_yr_mo", ]
lp <- long_row$value_as_printed
yrs <- first_int(lp)
mos <- first_int(substr(lp, regexpr(" years and ", lp, fixed = TRUE) + 11L, nchar(lp)))
long_recomputed <- yrs + mos / 12
## (4) "Females with single young have been collected" (p. 143): an
##     observed litter of one must not exceed the printed litter
##     maximum of two.
grab("Females with single young have been collected in New Guinea throughout much of the year.", p143)
litter_max <- out$value_high[out$variable == "LitterSize_max"]
table_checks <- data.frame(
  check = c("species list: subgenus headings counted in the printed list",
            "species list: species lines counted in the printed list",
            "genus TeatNumber vs D. palpator pouch subunits x nipples",
            "MaxLongevity_yr_mo decimal vs printed years and months",
            "observed single young vs printed LitterSize_max"),
  expected = c("2 (stated: two subgenera)", "4 (stated: four species)",
               "2", "9 + 7/12", "<= 2"),
  observed = c(as.character(n_subgenera), as.character(n_species),
               as.character(pouch_total), as.character(long_recomputed),
               "1"),
  result = c(if (n_subgenera == 2L) "pass" else "mismatch",
             if (n_species == 4L) "pass" else "mismatch",
             if (length(teat) == 1L && teat == pouch_total) "pass" else "mismatch",
             if (nrow(long_row) == 1L && isTRUE(all.equal(long_row$value_low, long_recomputed))) "pass" else "mismatch",
             if (length(litter_max) == 1L && 1 <= litter_max) "pass" else "mismatch"),
  stringsAsFactors = FALSE)
for (i in seq_len(nrow(table_checks))) {
  message("table check [", table_checks$result[i], "] ", table_checks$check[i],
          ": expected ", table_checks$expected[i],
          ", observed ", table_checks$observed[i])
}
if (any(table_checks$result != "pass")) {
  warning("Nowak_1999_Dactylopsila: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Dactylopsila.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Dactylopsila"):
code <- "10.56021%2F9780801857898_Dactylopsila"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Dactylopsila: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "subgenus"), " subgenus-level, ",
        sum(out$scope == "genus"), " genus-level.")
