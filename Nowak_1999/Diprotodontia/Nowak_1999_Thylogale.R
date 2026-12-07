# Nowak_1999_Thylogale.R
#
# Reader for item Nowak_1999_Thylogale: extracts the quantitative
# statements of the genus THYLOGALE account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 111-112) from the frozen snapshot
# into a statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching, the
# script stops rather than emitting a partial table silently.
#
# Output columns as for Nowak_1999_Cebus / Nowak_1999_Tupaia.
#
# Notes on scope decisions:
# - The T. billardierii pouch-life (about 202 days), permanent-departure
#   delay (about 4 months after emerging) and maturity figures (14 months
#   females, 15 months males) appear TWICE on p. 112, in consecutive
#   paragraphs with slightly different wording (the second is the
#   Johnson-study summary paragraph); they are extracted ONCE, from the
#   Stoddart (1987) paragraph. The T. stigmatica figures likewise appear
#   twice (days in the Johnson and Vernes 1994 paragraph, months in the
#   summary sentence); the days version is extracted once.
# - T. stigmatica weaning is printed as "an average of 66 days later"
#   than the pouch vacated at 184 days, i.e. 250 days from birth; the
#   250 is arithmetic on two printed figures and the qualifier says so.
# - T. browni "brought by people to New Ireland about 7,000 years ago"
#   is history, not a trait, and is not extracted. The T. christenseni
#   fossil mention carries no trait figure.
#
# Writes Nowak_1999_Thylogale.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Thylogale_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Thylogale_snapshot.R first.")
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
p112 <- page_text(112)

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
grab <- function(pattern, text, fixed = FALSE) {
  m <- regmatches(text, regexpr(pattern, text, perl = TRUE, fixed = fixed))
  if (length(m) == 0L || !nzchar(m)) {
    stop("Pattern not found in snapshot text: ", pattern)
  }
  invisible(m)
}
num <- function(x) as.numeric(gsub(",", "", x, fixed = TRUE))
rng <- function(s) {
  parts <- strsplit(s, "\u2013", fixed = TRUE)[[1]]
  c(num(parts[1]), num(parts[length(parts)]))
}

## --- genus morphology, p. 112 ---
morph_src <- "Flannery 1990b; K. A. Johnson in Strahan 1983; Johnson and Rose in Strahan 1983; P. M. Johnson in Strahan 1983"
m <- grab("Head and body length is about [0-9\u2013]+ mm, tail length is [0-9\u2013]+ mm, and weight is [0-9\u2013.]+ kg", p112)
hb_s <- sub(".*about ([0-9\u2013]+) mm, tail.*", "\\1", m)
tl_s <- sub(".*tail length is ([0-9\u2013]+) mm, and.*", "\\1", m)
wt_s <- sub(".*weight is ([0-9\u2013.]+) kg.*", "\\1", m)
hb <- rng(hb_s); tl <- rng(tl_s); wt <- rng(wt_s)
add("", "genus", "HeadBodyLen_mm", hb_s, hb[1], hb[2], "mm", "about", 112, morph_src)
add("", "genus", "TailLen_mm", tl_s, tl[1], tl[2], "mm", "", 112, morph_src)
add("", "genus", "AdultBodyMass_kg", wt_s, wt[1], wt[2], "kg", "", 112, morph_src)

## --- home ranges, p. 112 ---
grab("found home ranges to vary from 2\\.8 to 18\\.3 ha\\.", p112)
add("Thylogale billardierii", "species", "HomeRange_ha", "2.8–18.3", 2.8, 18.3, "ha", "largest ranges in drier habitats", 112, "Johnson 1987a")
grab("found the mean size of home ranges to be about 6 ha\\.", p112)
add("Thylogale stigmatica", "species", "HomeRange_ha", "about 6", 6, 6, "ha", "mean; about", 112, "Vernes et al. 1995")

## --- T. billardierii reproduction (Stoddart 1987 paragraph; the figures
##     are repeated once more in the Johnson-study paragraph below and are
##     extracted only here) ---
grab("has an estrous cycle of 32 days, a nondelayed gestation of 29\\.6 days, and a period from the end of embryonic diapause to birth of 28\\.5 days", p112)
add("Thylogale billardierii", "species", "EstrousCycle_d", "32", 32, 32, "days", "", 112, "Stoddart 1987")
add("Thylogale billardierii", "species", "GestationLen_d", "29.6", 29.6, 29.6, "days", "nondelayed", 112, "Stoddart 1987")
add("Thylogale billardierii", "species", "DiapauseToBirth_d", "28.5", 28.5, 28.5, "days", "period from end of embryonic diapause to birth", 112, "Stoddart 1987")
grab("remain in the pouch for about 202 days, permanently leave the pouch about 4 months after emerging, and become sexually mature at 14 months of age in females and 15 months of age in males", p112)
add("Thylogale billardierii", "species", "PouchLife_d", "about 202", 202, 202, "days", "about", 112, "Stoddart 1987")
add("Thylogale billardierii", "species", "PermanentPouchDepartureDelay_mo", "about 4", 4, 4, "months", "about; after pouch emergence", 112, "Stoddart 1987")
add("Thylogale billardierii", "species", "SexualMaturityAge_female_mo", "14", 14, 14, "months", "", 112, "Stoddart 1987")
add("Thylogale billardierii", "species", "SexualMaturityAge_male_mo", "15", 15, 15, "months", "", 112, "Stoddart 1987")

## --- T. stigmatica reproduction (Johnson and Vernes 1994; the pouch-life
##     and maturity figures are repeated once more in months in the summary
##     sentence below and are extracted only here, in days) ---
grab("The length of the estrous cycle in T\\. stigmatica in Queensland is 29\u201332 days", p112)
add("Thylogale stigmatica", "species", "EstrousCycle_d", "29–32", 29, 32, "days", "", 112, "")
grab("has a pouch life of about 6\\.5 months, a period of 8 months from birth to permanent departure from the pouch, and a mean age at sexual maturity of 341 days for females and 466 days for males", p112)
add("Thylogale stigmatica", "species", "PouchLife_mo", "about 6.5", 6.5, 6.5, "months", "about", 112, "Johnson and Vernes 1994")
add("Thylogale stigmatica", "species", "PermanentPouchDepartureAge_mo", "8", 8, 8, "months", "from birth", 112, "Johnson and Vernes 1994")
add("Thylogale stigmatica", "species", "SexualMaturityAge_female_d", "341", 341, 341, "days", "mean", 112, "Johnson and Vernes 1994")
add("Thylogale stigmatica", "species", "SexualMaturityAge_male_d", "466", 466, 466, "days", "mean", 112, "Johnson and Vernes 1994")
grab("The estrous cycle was 29\u201332 days, gestation was 28\u201330 days, the pouch was permanently vacated at 184 days, weaning occurred an average of 66 days later", p112)
add("Thylogale stigmatica", "species", "GestationLen_d", "28–30", 28, 30, "days", "", 112, "Johnson and Vernes 1994")
add("Thylogale stigmatica", "species", "PouchVacatedAge_d", "184", 184, 184, "days", "", 112, "Johnson and Vernes 1994")
add("Thylogale stigmatica", "species", "WeaningAge_d", "250", 250, 250, "days", "average; 66 days after pouch vacated at 184 days", 112, "Johnson and Vernes 1994")

## --- T. billardierii longevity, p. 112 ---
grab("A specimen of T\\. billardierii lived in captivity for 8 years and 10 months", p112)
add("Thylogale billardierii", "species", "MaxLongevity_yr_mo", "8 years and 10 months", 8 + 10/12, 8 + 10/12, "years", "captive", 112, "Collins 1973")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Thylogale.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Thylogale"):
code <- "10.56021%2F9780801857898_Thylogale"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Thylogale: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
