# Nowak_1999_Dicerorhinus.R
#
# Reader for item Nowak_1999_Dicerorhinus: extracts the quantitative
# statements of the genus DICERORHINUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 1030-1032) from the frozen snapshot
# into a statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching, the
# script stops rather than emitting a partial table silently.
#
# Output columns as for Nowak_1999_Cebus / Nowak_1999_Tupaia /
# Nowak_1999_Bubalus.
#
# Notes on scope decisions:
# - The account is for a single species, D. sumatrensis; every statement
#   is extracted at species scope. There are no genus- or subgenus-level
#   rows. The subspecies D. s. lasiotus, D. s. harrisoni and
#   D. s. sumatrensis appear only in population counts, which are not
#   extracted (see below); no subspecies rows are created for them.
# - Head-body length and shoulder height are printed in CENTIMETRES
#   (236-318 cm, 112-45 cm); the unit is kept as printed (cm), unlike
#   the mm convention elsewhere, so the variables are HeadBodyLen_cm
#   and ShoulderHeight_cm.
# - Shoulder height "112-45 cm" is printed as a range running
#   high-to-low -- evidently a misprint. It is kept exactly as printed
#   with NA numeric bounds, per the Tragulus precedent ("140-77 days")
#   and the Bubalus precedent ("146-99 mm").
# - Gestation is different from the misprint case: "A gestation period
#   of 8 months has been reported but seems unlikely considering the
#   15-18 months recorded for other rhinos." The printed figure (8
#   months) is numerically readable, so the bounds are 8/8 -- but the
#   qualifier carries Nowak's own doubt verbatim ("reported but seems
#   unlikely; 15-18 months recorded for other rhinos"), so the row is
#   never a clean numeric value. The 15-18 months figure is about OTHER
#   rhinos, not this species: it is NOT used as a bound and is NOT a
#   Dicerorhinus value.
# - Weight is three separate statements, not one range: two estimated
#   weights (800 kg and 2,000 kg, account base) and Van Strien (1986)
#   "up to about 1,000 kg" as its own row.
# - The nasal horn has three figures: the record well-authenticated
#   specimen (381 mm) and two horns probably referable to this species
#   (690 mm and 800 mm); each is its own row with its qualifier.
# - The dental formula is extracted as a total tooth count (28 teeth),
#   with the full formula in value_as_printed.
# - Home ranges are Van Strien (1986) study figures: adult males
#   averaged 30 sq km; adult females not involved in breeding about
#   10 sq km or less; females accompanied by a calf about 10-15 sq km.
#   The "2-3 years in their natal range" figure sits in the same
#   Van Strien study paragraph and is attributed to Van Strien (1986).
# - The calf separates from its mother at 16-17 months (stored under
#   AgeAtMotherSeparation_mo); the account states no weaning age.
#   First breeding "at least 7-8 years" is stored under
#   AgeAtFirstBreeding_yr, not as a maturity age.
# - The captive longevity figure is stored under MaxLongevity_yr_mo as
#   decimal years (32 years 8 months = 32.6667), as in Bubalus/Tupaia.
# - nowak_source: where Nowak cites an authority in the sentence, that
#   authority is given. The opening paragraph states that, except as
#   noted, the remainder of the account was taken from Groves and Kurt
#   (1972); figures with no in-sentence citation therefore carry
#   "Groves and Kurt 1972" as the account base source.
# - Population figures (Khan 1989; Khan et al. 1996; subspecies counts),
#   population density, salt-lick visit intervals, daily consumption,
#   wallow-clearing and feeding-site-change intervals, birth season and
#   conservation statuses are stated in print but are not extracted,
#   following the Dendrolagus/Tupaia/Bubalus pattern; they are listed
#   in the README as excluded figures.
# - The p. 1031 photo caption (Erna Mohr) carries no statements.
#
# Writes Nowak_1999_Dicerorhinus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Dicerorhinus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Dicerorhinus_snapshot.R first.")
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
p1030 <- page_text(1030)
p1031 <- page_text(1031)
p1032 <- page_text(1032)

sp <- "Dicerorhinus sumatrensis"
base_src <- "Groves and Kurt 1972"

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

## --- morphology and weights, p. 1030 ---
grab("Head and body length is 236\u2013318 cm, shoulder height is 112\u201345 cm, and two estimated weights were 800 kg and 2,000 kg; however, Van Strien (1986) stated that weight is up to about 1,000 kg.", p1030)
add(sp, "species", "HeadBodyLen_cm", "236\u2013318", 236, 318, "cm", "", 1030, base_src)
## Shoulder height "112-45 cm" as printed is a range running high-to-low;
## kept verbatim with NA bounds, per the Tragulus/Bubalus precedent.
add(sp, "species", "ShoulderHeight_cm", "112\u201345", NA_real_, NA_real_, "cm", "as printed (evident misprint; range runs high-to-low)", 1030, base_src)
add(sp, "species", "AdultBodyMass_kg", "800", 800, 800, "kg", "estimated", 1030, base_src)
add(sp, "species", "AdultBodyMass_kg", "2,000", 2000, 2000, "kg", "estimated", 1030, base_src)
add(sp, "species", "AdultBodyMass_kg", "up to about 1,000", NA_real_, 1000, "kg", "up to about", 1030, "Van Strien 1986")

## --- skin thickness, p. 1030 ---
grab("The skin is leathery, up to 16 mm thick, and dark gray-brown in color.", p1030)
add(sp, "species", "SkinThickness_max_mm", "up to 16", NA_real_, 16, "mm", "up to", 1030, base_src)

## --- horns and dental formula, p. 1031 ---
grab("The nasal horn generally is short, the record well-authenticated specimen measuring 381 mm, but two horns that probably are referable to this species are 690 mm and 800 mm long.", p1031)
add(sp, "species", "HornLen_mm", "381", 381, 381, "mm", "nasal horn; record well-authenticated specimen", 1031, base_src)
add(sp, "species", "HornLen_mm", "690", 690, 690, "mm", "nasal horn; probably referable to this species", 1031, base_src)
add(sp, "species", "HornLen_mm", "800", 800, 800, "mm", "nasal horn; probably referable to this species", 1031, base_src)
grab("The dental formula is: (i 1/0, c 0/1, pm 3/3, m 3/3) \u00d7 2 = 28.", p1031)
add(sp, "species", "DentalFormula", "(i 1/0, c 0/1, pm 3/3, m 3/3) \u00d7 2 = 28", 28, 28, "teeth", "", 1031, base_src)

## --- home ranges (Van Strien 1986 study), p. 1031 ---
grab("The home ranges of adult males averaged 30 sq km and overlapped extensively, but there appeared to be small, exclusive core areas.", p1031)
add(sp, "species", "HomeRange_male_sqkm", "30", 30, 30, "sq km", "averaged; adult males", 1031, "Van Strien 1986")
grab("When not involved in breeding, adult females tended to stay at higher elevations in an area of about 10 sq km or less.", p1031)
add(sp, "species", "HomeRange_female_sqkm", "about 10 or less", NA_real_, 10, "sq km", "about; or less; adult females not involved in breeding", 1031, "Van Strien 1986")
grab("When accompanied by a calf, the females moved to a lower area of about 10\u201315 sq km close to a salt lick.", p1031)
add(sp, "species", "HomeRange_female_sqkm", "about 10\u201315", 10, 15, "sq km", "about; females accompanied by a calf", 1031, "Van Strien 1986")
grab("Following separation, the young rhinos remained for 2\u20133 years in their natal range.", p1031)
add(sp, "species", "NatalRangeResidence_yr", "2\u20133", 2, 3, "years", "after separation from mother", 1031, "Van Strien 1986")

## --- gestation as reported (doubted by Nowak), p. 1031 ---
grab("A gestation period of 8 months has been reported but seems unlikely considering the 15\u201318 months recorded for other rhinos.", p1031)
## The printed figure (8 months) is numerically readable, so the bounds
## are 8/8; the qualifier carries Nowak's doubt verbatim. The 15-18
## months figure is about OTHER rhinos and is not used as a bound.
add(sp, "species", "GestationLen_mo", "8", 8, 8, "months", "reported but seems unlikely; 15\u201318 months recorded for other rhinos", 1031, base_src)

## --- newborn, p. 1031 ---
grab("One newborn was 914 mm long and weighed 23 kg.", p1031)
add(sp, "species", "NeonateBodyLen_mm", "914", 914, 914, "mm", "one newborn", 1031, base_src)
add(sp, "species", "NeonateBodyMass_kg", "23", 23, 23, "kg", "one newborn", 1031, base_src)

## --- separation from mother and first breeding, p. 1031 ---
grab("The calf separates from its mother at 16\u201317 months and possibly then associates with other young, but it later becomes solitary and probably does not begin to breed until at least 7\u20138 years; the interbirth interval seems", p1031)
add(sp, "species", "AgeAtMotherSeparation_mo", "16\u201317", 16, 17, "months", "", 1031, base_src)
add(sp, "species", "AgeAtFirstBreeding_yr", "at least 7\u20138", 7, 8, "years", "at least; probably", 1031, base_src)

## --- interbirth interval and captive longevity, p. 1032 ---
grab("to be at least 3\u20134 years (Van Strien 1986).", p1032)
add(sp, "species", "InterbirthInterval_yr", "at least 3\u20134", 3, 4, "years", "at least; seems", 1032, "Van Strien 1986")
grab("A captive specimen lived 32 years and 8 months (Jones 1982).", p1032)
add(sp, "species", "MaxLongevity_yr_mo", "32 years and 8 months", 32 + 8/12, 32 + 8/12, "years", "captive", 1032, "Jones 1982")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Dicerorhinus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Dicerorhinus"):
code <- "10.56021%2F9780801857898_Dicerorhinus"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Dicerorhinus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "subgenus"), " subgenus-level, ",
        sum(out$scope == "genus"), " genus-level.")
