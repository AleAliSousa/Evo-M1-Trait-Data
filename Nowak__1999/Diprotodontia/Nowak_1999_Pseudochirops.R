# Nowak_1999_Pseudochirops.R
#
# Reader for item Nowak_1999_Pseudochirops: extracts the quantitative
# statements of the genus PSEUDOCHIROPS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 134-135) from the frozen snapshot
# into a statements table.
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
# - ALL quantitative statements in this account are made at genus
#   level. The morphology sentence (p. 135) gives the head-body
#   length, tail length and weight for the genus as a whole, citing
#   (Flannery 1990b; Flannery and Schouten 1994; Winter in Strahan
#   1983); all three rows carry that citation. The weight is printed
#   in grams ("640-2,250 grams", thousands comma as printed) and is
#   stored under AdultBodyMass_g, not converted to kg.
# - The litter statement, "A single young is normally produced",
#   stands in the natural-history paragraph that the account heads
#   with "The following natural history information was taken from
#   Flannery (1990b) and Winter (in Strahan 1983)"; it is extracted at
#   genus scope as LitterSize 1-1 with the qualifier "normally" and
#   that paragraph provenance as its source.
# - The account lists five species (cupreus, albertisii, coronatus,
#   corinnae, archeri) but gives NO species-level figure for any of
#   them, so there are no species-scope rows; and it makes no
#   statement at subgenus level (it does not use subgenera), so there
#   are no subgenus-scope rows.
# - The elevation range for the New Guinea species (1,000-4,000
#   meters) stays in the snapshot only: it is a habitat range, not a
#   mensural or life-history variable (per the Sundasciurus /
#   Callosciurus precedent for habitat prose).
# - There is NO gestation or longevity value anywhere in the account.
# - The account's taxonomic discussion is qualitative and is not
#   extracted: Pseudochirops was once a subgenus of Pseudocheirus and
#   included P. dahli, now placed in Petropseudes; Corbet and Hill
#   (1991) restricted the genus to P. archeri alone, but the account
#   follows Groves (in Wilson and Reeder 1993); P. coronatus was
#   restored to specific rank by Flannery and Schouten (1994). All
#   five printed names remain accepted species names in
#   Pseudochirops; the species key carries all five as printed.
# - The p. 134 photograph caption (coppery ring-tailed possum,
#   Pseudochirops cupreus, photo by Pavel German) carries no
#   statements.
# - No clipped or high-to-low printed range occurs in this account;
#   no NA-bounds misprint row is needed.
#
# Writes Nowak_1999_Pseudochirops.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Pseudochirops_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Pseudochirops_snapshot.R first.")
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
p134 <- page_text(134)
p135 <- page_text(135)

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

## --- genus morphology, p. 135 (Flannery 1990b; Flannery and
##     Schouten 1994; Winter in Strahan 1983) ---
grab("Head and body length is 289\u2013410 mm, tail length is 258\u2013371 mm, weight is 640\u20132,250 grams (Flannery 1990b; Flannery and Schouten 1994; Winter in Strahan 1983).", p135)
morph_src <- "Flannery 1990b; Flannery and Schouten 1994; Winter in Strahan 1983"
add("", "genus", "HeadBodyLen_mm", "289\u2013410", 289, 410, "mm", "", 135, morph_src)
add("", "genus", "TailLen_mm", "258\u2013371", 258, 371, "mm", "", 135, morph_src)
add("", "genus", "AdultBodyMass_g", "640\u20132,250", 640, 2250, "grams", "", 135, morph_src)

## --- genus litter size, p. 135 (natural-history paragraph, taken
##     from Flannery 1990b and Winter in Strahan 1983) ---
grab("The following natural history information was taken from Flannery (1990b) and Winter (in Strahan 1983).", p135)
grab("A single young is normally produced.", p135)
add("", "genus", "LitterSize", "single", 1, 1, "offspring", "normally", 135, "Flannery 1990b; Winter in Strahan 1983")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between statements in the account.
## Mismatches are reported via warning() and the values stand as printed.
count_fixed <- function(needle, text) {
  m <- gregexpr(needle, text, fixed = TRUE)[[1]]
  if (m[1] == -1L) 0L else length(m)
}
## (1) The account states "There are five species"; the printed list
##     itself must then carry 5 species lines (each list entry stands
##     at the start of a snapshot line).
grab("There are five species (Flannery 1990b; Flannery and Schouten 1994; Kirsch and Calaby 1977; McKay in Bannister et al. 1988; Ride 1970; Ziegler 1977):", p134)
n_species <- count_fixed("\nP. ", p134)
## (2) McKay's (1989) characterisation, printed in the account, says
##     the tail is "shorter than head and body"; both printed tail
##     bounds must then fall below the matching head-body bounds.
grab("tail shorter than head and body", p135)
hb <- out[out$variable == "HeadBodyLen_mm", ]
tl <- out[out$variable == "TailLen_mm", ]
tail_below <- nrow(hb) == 1L && nrow(tl) == 1L &&
  tl$value_low < hb$value_low && tl$value_high < hb$value_high
## (3) Every extracted range must be ordered (low <= high), and the
##     litter size printed as "single" must be stored as 1-1.
ranges_ordered <- all(out$value_low <= out$value_high)
ls_row <- out[out$variable == "LitterSize", ]
litter_single <- nrow(ls_row) == 1L && ls_row$value_low == 1 && ls_row$value_high == 1
table_checks <- data.frame(
  check = c("species list: species lines counted in the printed list",
            "printed tail bounds below head-body bounds (McKay 1989: tail shorter than head and body)",
            "all extracted ranges ordered (value_low <= value_high)",
            "LitterSize stored as 1-1 for the printed 'single' young"),
  expected = c("5 (stated: five species)", "TRUE", "TRUE", "1-1"),
  observed = c(as.character(n_species), as.character(tail_below),
               as.character(ranges_ordered), as.character(litter_single)),
  result = c(if (n_species == 5L) "pass" else "mismatch",
             if (isTRUE(tail_below)) "pass" else "mismatch",
             if (isTRUE(ranges_ordered)) "pass" else "mismatch",
             if (isTRUE(litter_single)) "pass" else "mismatch"),
  stringsAsFactors = FALSE)
for (i in seq_len(nrow(table_checks))) {
  message("table check [", table_checks$result[i], "] ", table_checks$check[i],
          ": expected ", table_checks$expected[i],
          ", observed ", table_checks$observed[i])
}
if (any(table_checks$result != "pass")) {
  warning("Nowak_1999_Pseudochirops: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Pseudochirops.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Pseudochirops"):
code <- "10.56021%2F9780801857898_Pseudochirops"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Pseudochirops: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "subgenus"), " subgenus-level, ",
        sum(out$scope == "genus"), " genus-level.")
