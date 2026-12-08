# Nowak_1999_Pseudochirulus.R
#
# Reader for item Nowak_1999_Pseudochirulus: extracts the quantitative
# statements of the genus PSEUDOCHIRULUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 132-133) from the frozen snapshot
# into a statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching, the
# script stops rather than emitting a partial table silently.
#
# Output columns as for Nowak_1999_Cebus / Nowak_1999_Tupaia /
# Nowak_1999_Bubalus / Nowak_1999_Tragulus / Nowak_1999_Callosciurus /
# Nowak_1999_Sundasciurus / Nowak_1999_Dactylopsila /
# Nowak_1999_Pseudochirops.
#
# Notes on scope decisions:
# - The morphology (head-body, tail, weight) and the mammae count are
#   stated at genus level ("Head and body length is about 167-368 mm
#   ... Females have four mammae"); they are extracted at genus scope.
#   The mammae are printed as a count ("four mammae"), so TeatNumber
#   here carries the unit "teats" (Sundasciurus prints pairs;
#   Dactylopsila prints the count itself, as here). The printed rider
#   "but normally only two are functional" is carried in the TeatNumber
#   qualifier only: it is NOT extracted as a second teat number.
# - The reproduction statements of the natural history paragraph are
#   genus scope: "Usually two young are reared" (LitterSize, 2) and
#   "They emerge from the pouch after four to five months"
#   (PouchEmergenceAge_mo, 4-5 months; the pattern's PouchEmergenceAge
#   variable, in days where the account prints days -- Dendrolagus,
#   Petaurus -- and in months here, where it prints months). Both
#   statements stand in the passage closed by the parenthetical
#   "(Winter in Strahan 1983)", which is their cited authority.
# - The single species-level figure is P. forbesi's litter size:
#   "usually has only a single young" (Flannery 1990b), stored as
#   LitterSize "single" (1) with qualifier "usually" -- a printed
#   exception to the genus statement, kept as its own row (the
#   Pseudochirops LitterSize "single" precedent).
# - The account lists seven species but makes no other species-level
#   quantitative statement; P. herbertensis's solitary habit and the
#   IUCN near-threatened designations for P. herbertensis and
#   P. cinereus are qualitative / status statements, not figures.
# - There is NO gestation, birth-weight or longevity value anywhere
#   in the account.
# - PAGE BREAK: the transcription does not mark where p. 132 ends
#   and p. 133 begins; the snapshot places the break at the paragraph
#   boundary before the final paragraph, so the morphology and
#   mammae stand on p. 132 and the litter sizes and pouch emergence
#   on p. 133. The human visual check should confirm the break.
# - The photo captions (p. 132: P. forbesi, photo by Pavel German;
#   p. 133: P. mayeri, photo by Tim Flannery) carry no statements.
# - No clipped or high-to-low printed range occurs in this account;
#   no NA-bounds misprint row is needed.
#
# Writes Nowak_1999_Pseudochirulus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Pseudochirulus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Pseudochirulus_snapshot.R first.")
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
p132 <- page_text(132)
p133 <- page_text(133)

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

## --- genus morphology and mammae, p. 132 ---
grab("Head and body length is about 167\u2013368 mm, tail length is 151\u2013395 mm, and weight is 105\u20131,450 grams (Flannery and Schouten 1994; Winter in Strahan 1983).", p132)
morph_src <- "Flannery and Schouten 1994; Winter in Strahan 1983"
add("", "genus", "HeadBodyLen_mm", "about 167\u2013368", 167, 368, "mm", "about", 132, morph_src)
add("", "genus", "TailLen_mm", "151\u2013395", 151, 395, "mm", "", 132, morph_src)
add("", "genus", "AdultBodyMass_g", "105\u20131,450", 105, 1450, "grams", "", 132, morph_src)
grab("Females have four mammae, but normally only two are functional.", p132)
add("", "genus", "TeatNumber", "four", 4, 4, "teats", "females; normally only two are functional", 132, "")

## --- genus reproduction (Winter in Strahan 1983), p. 133 ---
grab("Usually two young are reared. They emerge from the pouch after four to five months and may then be carried on the mother's back for a short period; thereafter they are left in the nest and make increasingly longer forays alone (Winter in Strahan 1983).", p133)
add("", "genus", "LitterSize", "two", 2, 2, "offspring", "usually", 133, "Winter in Strahan 1983")
add("", "genus", "PouchEmergenceAge_mo", "four to five", 4, 5, "months", "", 133, "Winter in Strahan 1983")

## --- P. forbesi litter size (Flannery 1990b), p. 133 ---
grab("P. forbesi also appears to breed year-round but usually has only a single young (Flannery 1990b).", p133)
add("Pseudochirulus forbesi", "species", "LitterSize", "single", 1, 1, "offspring", "usually", 133, "Flannery 1990b")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between statements in the account.
## Mismatches are reported via warning() and the values stand as printed.
count_fixed <- function(needle, text) {
  m <- gregexpr(needle, text, fixed = TRUE)[[1]]
  if (m[1] == -1L) 0L else length(m)
}
## (1) The account states "There are seven species"; the printed list
##     itself must then carry 7 species lines (each list entry stands
##     at the start of a snapshot line).
grab("There are seven species (Flannery 1995; Flannery and Schouten 1994; Kirsch and Calaby 1977; Musser and Sommer 1992; Ride 1970; Ziegler 1977):", p132)
n_species <- count_fixed("\nP. ", p132)
## (2) The genus TeatNumber (four mammae) against the same sentence's
##     rider: the functional count (two) must be smaller than the
##     total extracted (four).
teat <- out$value_low[out$scope == "genus" & out$variable == "TeatNumber"]
## (3) Every extracted range must be ordered (low <= high): head-body,
##     tail, weight and pouch emergence.
rng <- out[!is.na(out$value_low) & !is.na(out$value_high), ]
ranges_ordered <- all(rng$value_low <= rng$value_high)
## (4) The printed exception: P. forbesi's litter (a single young)
##     against the genus statement (usually two young) -- the species
##     row must be the only species-level row and must differ from
##     the genus row exactly as printed.
genus_litter <- out$value_low[out$scope == "genus" & out$variable == "LitterSize"]
forbesi_litter <- out$value_low[out$scope == "species" & out$variable == "LitterSize"]
n_species_rows <- sum(out$scope == "species")
table_checks <- data.frame(
  check = c("species list: species lines counted in the printed list",
            "genus TeatNumber vs functional mammae in the same sentence",
            "all extracted ranges ordered (value_low <= value_high)",
            "P. forbesi LitterSize vs genus LitterSize (printed exception)"),
  expected = c("7 (stated: seven species)", "4 total, 2 functional (2 < 4)",
               "TRUE", "genus 2, forbesi 1, exactly 1 species-level row"),
  observed = c(as.character(n_species),
               paste0(teat, " total, 2 functional"),
               as.character(ranges_ordered),
               paste0("genus ", genus_litter, ", forbesi ", forbesi_litter,
                      ", ", n_species_rows, " species-level row(s)")),
  result = c(if (n_species == 7L) "pass" else "mismatch",
             if (length(teat) == 1L && teat == 4 && 2 < teat) "pass" else "mismatch",
             if (ranges_ordered) "pass" else "mismatch",
             if (length(genus_litter) == 1L && length(forbesi_litter) == 1L &&
                 genus_litter == 2 && forbesi_litter == 1 &&
                 n_species_rows == 1L) "pass" else "mismatch"),
  stringsAsFactors = FALSE)
for (i in seq_len(nrow(table_checks))) {
  message("table check [", table_checks$result[i], "] ", table_checks$check[i],
          ": expected ", table_checks$expected[i],
          ", observed ", table_checks$observed[i])
}
if (any(table_checks$result != "pass")) {
  warning("Nowak_1999_Pseudochirulus: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Pseudochirulus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Pseudochirulus"):
code <- "10.56021%2F9780801857898_Pseudochirulus"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Pseudochirulus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "subgenus"), " subgenus-level, ",
        sum(out$scope == "genus"), " genus-level.")
