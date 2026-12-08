# Nowak_1999_Cervus.R
#
# Reader for item Nowak_1999_Cervus: extracts the quantitative
# statements of the genus CERVUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 1102-1113) from the frozen snapshot
# into a statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching, the
# script stops rather than emitting a partial table silently.
#
# Output columns as for Nowak_1999_Cebus / Nowak_1999_Tupaia /
# Nowak_1999_Bubalus / Nowak_1999_Tragulus.
#
# Notes on scope decisions:
# - Rusa is a subgenus of Cervus in this edition (Michael's Dec 7, 2026
#   decision: ONE full Cervus item, all 10 species). No statement in the
#   account is made at subgenus level, so there are NO subgenus-scope
#   rows: the four Rusa species (unicolor, timorensis, mariannus,
#   alfredi) are extracted at species scope, and the subgenus is
#   recorded in the species key. The "subgenus" scope value is supported
#   by the Bubalus pattern (subgenus Anoa) but no Cervus statement uses
#   it. There are also NO genus-scope rows: the general introduction
#   (pp. 1102, 1104) states no genus-level figure.
# - nowak_source: the authority cited in the sentence the figure comes
#   from. Where an account opens "Except as noted, the information for
#   the account of this species was taken from ..." (unicolor,
#   timorensis, schomburgki), unattributed figures in that account carry
#   that base source, following the Dicerorhinus pattern; otherwise an
#   uncited sentence carries "".
# - Five printed ranges are evident misprints and are kept exactly as
#   printed with NA numeric bounds, per the Tragulus "140-77 days"
#   precedent: duvaucelii weight "172-81 kg" and gestation "240-50
#   days"; eldii tail "220-50 mm"; albirostris gestation "220-30 days";
#   timorensis gestation "240-84 days".
# - eldii carries two gestation statements (Whitehead "about 8 months",
#   stored under GestationLen_mo; Monfort 242 days, GestationLen_d) and
#   two maturity statements (ISIS 2-3 years; Monfort 12-24 months) as
#   separate provenance rows, and likewise two litter-size statements
#   (ISIS average 1.0; Monfort single) and three neonate-mass statements
#   (ISIS females 3.8 kg, males 4.5 kg; Monfort about 4.7 kg).
# - elaphus gestation likewise has two rows (about 235 days general;
#   247-265 days North American elk).
# - Maturity stated only as "in their second year" (unicolor females;
#   elaphus males capable of mating) is NOT extracted as a figure,
#   following the Petaurus precedent; it is noted in the README.
# - nippon mass: the Russian Far East figures are average DRESSED
#   carcass weights (32.7 kg males, 26.2 kg females), stored under the
#   mean-mass variables with that qualifier; the "up to 1,800 mm"
#   head-body, "up to 1,090 mm" shoulder and "as much as 80 kg" mass
#   are separate up-to/max rows with their own citations.
# - Population figures and densities, social-group sizes, seasons,
#   conservation status, distribution and elevation ranges, diet
#   composition and movement distances are stated in print but are not
#   extracted, following the Tragulus/Bubalus pattern; they are listed
#   in the README as excluded figures.
# - The p. 1107 photo caption spells the barasingha "Cervus duvauceli"
#   (one final i); the account heading "duvaucelii" wins, and no
#   statement is taken from any caption.
# - The C. n. soloensis verb (p. 1109) and one citation (p. 1112) are
#   "[illegible]" in the snapshot; neither carries a value.
# - Longevity figures in years and months are stored under
#   MaxLongevity_yr_mo as decimal years, as in Bubalus/Tupaia.
#
# Writes Nowak_1999_Cervus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Cervus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Cervus_snapshot.R first.")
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
p1104 <- page_text(1104)
p1105 <- page_text(1105)
p1106 <- page_text(1106)
p1107 <- page_text(1107)
p1108 <- page_text(1108)
p1109 <- page_text(1109)
p1110 <- page_text(1110)
p1111 <- page_text(1111)
p1112 <- page_text(1112)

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

uni_src <- "Bentley (in Strahan 1983); Lekagul and McNeely (1977)"
tim_src <- "Bentley (in Strahan 1983); Whitehead (1972)"
sch_src <- "Lekagul and McNeely (1977)"
misprint <- "as printed (evident misprint; range runs high-to-low)"

## --- C. unicolor morphology, antlers, p. 1104-1105 ---
grab("Head and body length is 1,620\u20132,460 mm, tail length is about 250\u2013300 mm, shoulder height is 1,020\u20131,600 mm, and weight is 109\u2013260 kg.", p1104)
add("Cervus unicolor", "species", "HeadBodyLen_mm", "1,620\u20132,460", 1620, 2460, "mm", "", 1104, uni_src)
add("Cervus unicolor", "species", "TailLen_mm", "about 250\u2013300", 250, 300, "mm", "about", 1104, uni_src)
add("Cervus unicolor", "species", "ShoulderHeight_mm", "1,020\u20131,600", 1020, 1600, "mm", "", 1104, uni_src)
add("Cervus unicolor", "species", "AdultBodyMass_kg", "109\u2013260", 109, 260, "kg", "", 1104, uni_src)
grab("They have only three tines, but these become very prominent and may grow to as long as about 1,000 mm measured along the outside curve.", p1105)
add("Cervus unicolor", "species", "AntlerTines", "three", 3, 3, "tines", "only", 1105, uni_src)
add("Cervus unicolor", "species", "AntlerLen_max_mm", "about 1,000", NA_real_, 1000, "mm", "about; as long as; measured along the outside curve", 1105, uni_src)

## --- C. unicolor life history, p. 1105 ---
grab("A single fawn weighing about 10 kg is born after a gestation period of about 8 months. It stays with its mother for a year or more.", p1105)
add("Cervus unicolor", "species", "GestationLen_mo", "about 8", 8, 8, "months", "about", 1105, uni_src)
add("Cervus unicolor", "species", "NeonateBodyMass_kg", "about 10", 10, 10, "kg", "about; single fawn", 1105, uni_src)
add("Cervus unicolor", "species", "LitterSize", "single", 1, 1, "offspring", "single fawn", 1105, uni_src)
add("Cervus unicolor", "species", "AgeAtMotherSeparation_yr", "a year or more", 1, NA_real_, "years", "stays with mother for a year or more", 1105, uni_src)
grab("Captives are known to have lived as long as 26 years and 5 months (Jones 1993).", p1105)
add("Cervus unicolor", "species", "MaxLongevity_yr_mo", "26 years and 5 months", 26 + 5/12, 26 + 5/12, "years", "captive", 1105, "Jones 1993")

## --- C. timorensis morphology and antlers, p. 1105 ---
grab("Head and body length is 1,420\u20131,850 mm, tail length is about 200 mm, shoulder height is 830\u20131,100 mm, and weight is 50\u2013115 kg (averaging 73 kg in males and 53 kg in females).", p1105)
add("Cervus timorensis", "species", "HeadBodyLen_mm", "1,420\u20131,850", 1420, 1850, "mm", "", 1105, tim_src)
add("Cervus timorensis", "species", "TailLen_mm", "about 200", 200, 200, "mm", "about", 1105, tim_src)
add("Cervus timorensis", "species", "ShoulderHeight_mm", "830\u20131,100", 830, 1100, "mm", "", 1105, tim_src)
add("Cervus timorensis", "species", "AdultBodyMass_kg", "50\u2013115", 50, 115, "kg", "", 1105, tim_src)
add("Cervus timorensis", "species", "AdultBodyMass_mean_male_kg", "73", 73, 73, "kg", "average", 1105, tim_src)
add("Cervus timorensis", "species", "AdultBodyMass_mean_female_kg", "53", 53, 53, "kg", "average", 1105, tim_src)
grab("The lyrelike antlers have three tines, the inner or posterior tine being longer; they usually are 600\u2013750 mm long but have reached 1,115 mm.", p1105)
add("Cervus timorensis", "species", "AntlerTines", "three", 3, 3, "tines", "", 1105, tim_src)
add("Cervus timorensis", "species", "AntlerLen_mm", "600\u2013750", 600, 750, "mm", "usually", 1105, tim_src)
add("Cervus timorensis", "species", "AntlerLen_max_mm", "1,115", NA_real_, 1115, "mm", "have reached", 1105, tim_src)

## --- C. timorensis life history, p. 1106 ---
grab("According to Hayssen, Van Tienhoven, and Van Tienhoven (1993), the gestation period is 240\u201384 days, females give birth annually, weaning occurs at 7\u20138 months, and sexual maturity is attained at 1\u20132 years.", p1106)
hay_src <- "Hayssen, Van Tienhoven, and Van Tienhoven 1993"
## Gestation "240-84 days" as printed is a range running high-to-low;
## kept verbatim with NA bounds, per the Tragulus precedent.
add("Cervus timorensis", "species", "GestationLen_d", "240\u201384", NA_real_, NA_real_, "days", misprint, 1106, hay_src)
add("Cervus timorensis", "species", "InterbirthInterval_yr", "1", 1, 1, "years", "females give birth annually", 1106, hay_src)
add("Cervus timorensis", "species", "WeaningAge_mo", "7\u20138", 7, 8, "months", "", 1106, hay_src)
add("Cervus timorensis", "species", "SexualMaturityAge_yr", "1\u20132", 1, 2, "years", "", 1106, hay_src)
grab("Jones (1993) reported a captive specimen aged 21 years and 1 month.", p1106)
add("Cervus timorensis", "species", "MaxLongevity_yr_mo", "21 years and 1 month", 21 + 1/12, 21 + 1/12, "years", "captive", 1106, "Jones 1993")

## --- C. mariannus morphology and antlers, p. 1106 ---
grab("Head and body length is 1,000\u20131,510 mm, tail length is 80\u2013120 mm, shoulder height is 550\u2013700 mm, and weight is 40\u201360 kg.", p1106)
add("Cervus mariannus", "species", "HeadBodyLen_mm", "1,000\u20131,510", 1000, 1510, "mm", "", 1106, "")
add("Cervus mariannus", "species", "TailLen_mm", "80\u2013120", 80, 120, "mm", "", 1106, "")
add("Cervus mariannus", "species", "ShoulderHeight_mm", "550\u2013700", 550, 700, "mm", "", 1106, "")
add("Cervus mariannus", "species", "AdultBodyMass_kg", "40\u201360", 40, 60, "kg", "", 1106, "")
grab("very short (200\u2013400 mm) antlers", p1106)
add("Cervus mariannus", "species", "AntlerLen_mm", "200\u2013400", 200, 400, "mm", "very short", 1106, "")

## --- C. alfredi antler and shoulder height, p. 1106 ---
grab("Antler length in the holotype is 244 mm. Shoulder height is 640 mm (Taylor 1934).", p1106)
add("Cervus alfredi", "species", "AntlerLen_mm", "244", 244, 244, "mm", "holotype", 1106, "")
add("Cervus alfredi", "species", "ShoulderHeight_mm", "640", 640, 640, "mm", "", 1106, "Taylor 1934")

## --- C. duvaucelii morphology and antlers, p. 1106 ---
grab("According to Whitehead (1972), shoulder height usually is about 1,190-1,240 mm and weight is about 172-81 kg.", p1106)
add("Cervus duvaucelii", "species", "ShoulderHeight_mm", "about 1,190\u20131,240", 1190, 1240, "mm", "usually about", 1106, "Whitehead 1972")
## Weight "172-81 kg" as printed is a range running high-to-low;
## kept verbatim with NA bounds, per the Tragulus precedent.
add("Cervus duvaucelii", "species", "AdultBodyMass_kg", "about 172\u201381", NA_real_, NA_real_, "kg", paste0("about; ", misprint), 1106, "Whitehead 1972")
grab("The antlers usually bear 10-15 points and are as long as about 1,000 mm.", p1106)
add("Cervus duvaucelii", "species", "AntlerPoints", "10\u201315", 10, 15, "points", "usually", 1106, "")
add("Cervus duvaucelii", "species", "AntlerLen_max_mm", "about 1,000", NA_real_, 1000, "mm", "about; as long as", 1106, "")

## --- C. duvaucelii range, gestation, maturity, longevity, p. 1107 ---
grab("Schaaf (1978) determined that most of a group of about 1,000 barasingha spent the entire year in an area of about 32 sq km and formed large aggregations each year from February to April.", p1107)
add("Cervus duvaucelii", "species", "HomeRange_km2", "about 32", 32, 32, "sq km", "about; group of about 1,000 barasingha; entire year", 1107, "Schaaf 1978")
grab("According to Sadleir (1987), C. duvaucelii is the only cervid in which females are definitely known to be monestrous; the gestation period is 240-50 days, and the females attain sexual maturity at more than 2 years.", p1107)
## Gestation "240-50 days" as printed is a range running high-to-low;
## kept verbatim with NA bounds, per the Tragulus precedent.
add("Cervus duvaucelii", "species", "GestationLen_d", "240\u201350", NA_real_, NA_real_, "days", misprint, 1107, "Sadleir 1987")
add("Cervus duvaucelii", "species", "SexualMaturityAge_yr", "more than 2", 2, NA_real_, "years", "more than; females", 1107, "Sadleir 1987")
grab("Jones (1993) reported that a captive specimen lived 23 years.", p1107)
add("Cervus duvaucelii", "species", "MaxLongevity_yr_mo", "23", 23, 23, "years", "captive", 1107, "Jones 1993")

## --- C. schomburgki measurements and antlers, p. 1107 ---
grab("There are recorded measurements of 1,040 mm for shoulder height and 103 mm for tail length.", p1107)
add("Cervus schomburgki", "species", "ShoulderHeight_mm", "1,040", 1040, 1040, "mm", "", 1107, sch_src)
add("Cervus schomburgki", "species", "TailLen_mm", "103", 103, 103, "mm", "", 1107, sch_src)
grab("there is a mane of hair 50 mm long extending down the front of the foreleg.", p1107)
add("Cervus schomburgki", "species", "ManeLen_mm", "50", 50, 50, "mm", "mane of hair on front of foreleg", 1107, sch_src)
grab("There are at least 5 tines on each antler, and length along the outside curve is 320-830 mm.", p1107)
add("Cervus schomburgki", "species", "AntlerTines", "at least 5", 5, NA_real_, "tines", "at least; on each antler", 1107, sch_src)
add("Cervus schomburgki", "species", "AntlerLen_mm", "320\u2013830", 320, 830, "mm", "along the outside curve", 1107, sch_src)

## --- C. eldii morphology and antlers, p. 1108 ---
grab("According to Whitehead (1972), head and body length is 1,500-1,700 mm, tail length is 220-50 mm, shoulder height is 1,200-1,300 mm, and weight is 95-150 kg.", p1108)
add("Cervus eldii", "species", "HeadBodyLen_mm", "1,500\u20131,700", 1500, 1700, "mm", "", 1108, "Whitehead 1972")
## Tail "220-50 mm" as printed is a range running high-to-low;
## kept verbatim with NA bounds, per the Tragulus precedent.
add("Cervus eldii", "species", "TailLen_mm", "220\u201350", NA_real_, NA_real_, "mm", misprint, 1108, "Whitehead 1972")
add("Cervus eldii", "species", "ShoulderHeight_mm", "1,200\u20131,300", 1200, 1300, "mm", "", 1108, "Whitehead 1972")
add("Cervus eldii", "species", "AdultBodyMass_kg", "95\u2013150", 95, 150, "kg", "", 1108, "Whitehead 1972")
grab("Antler length can reach about 1,000 mm excluding the brow tine, and there may be as many as 5 tines on each side.", p1108)
add("Cervus eldii", "species", "AntlerLen_max_mm", "about 1,000", NA_real_, 1000, "mm", "about; can reach; excluding the brow tine", 1108, "")
add("Cervus eldii", "species", "AntlerTines", "as many as 5", NA_real_, 5, "tines", "as many as; on each side", 1108, "")

## --- C. eldii first breeding and Whitehead gestation, p. 1108 ---
grab("Females breed at the age of 2 years and give birth to a single young in October. According to Whitehead (1972), gestation lasts about 8 months.", p1108)
add("Cervus eldii", "species", "AgeAtFirstBreeding_yr", "2", 2, 2, "years", "females", 1108, "")
add("Cervus eldii", "species", "GestationLen_mo", "about 8", 8, 8, "months", "about", 1108, "Whitehead 1972")

## --- C. eldii ISIS life history, p. 1108 ---
grab("In North American zoos, as compiled by the International Species Information System (1990), sexual maturity was attained at 2-3 years, young were born in July and August, average litter size was 1.0, and newborn females weighed 3.8 kg and newborn males 4.5 kg.", p1108)
isis_src <- "International Species Information System 1990"
add("Cervus eldii", "species", "SexualMaturityAge_yr", "2\u20133", 2, 3, "years", "", 1108, isis_src)
add("Cervus eldii", "species", "LitterSize_mean", "1.0", 1, 1, "offspring", "average", 1108, isis_src)
add("Cervus eldii", "species", "NeonateBodyMass_kg", "3.8", 3.8, 3.8, "kg", "newborn females", 1108, isis_src)
add("Cervus eldii", "species", "NeonateBodyMass_kg", "4.5", 4.5, 4.5, "kg", "newborn males", 1108, isis_src)

## --- C. eldii Monfort life history, p. 1108 ---
grab("In a study at Front Royal, Virginia (Monfort et al. 1990), females were pregnant each year and were seasonally polyestrous during a period of 7.5 months (February to September). The modal estrous cycle was 17 days, with estrus not exceeding 2 days. Gestation averages 242 days, and a single young is produced. Birth weight was about 4.7 kg, and weaning occurred after about 28 weeks. Females attained sexual maturity at 12-24 months, and captive females bred regularly until 15 years old.", p1108)
mon_src <- "Monfort et al. 1990"
add("Cervus eldii", "species", "PolyestrousPeriod_mo", "7.5", 7.5, 7.5, "months", "February to September; seasonally polyestrous", 1108, mon_src)
add("Cervus eldii", "species", "EstrousCycle_d", "17", 17, 17, "days", "modal", 1108, mon_src)
add("Cervus eldii", "species", "EstrusDuration_d", "not exceeding 2", NA_real_, 2, "days", "not exceeding", 1108, mon_src)
add("Cervus eldii", "species", "GestationLen_d", "242", 242, 242, "days", "averages", 1108, mon_src)
add("Cervus eldii", "species", "LitterSize", "single", 1, 1, "offspring", "single young", 1108, mon_src)
add("Cervus eldii", "species", "NeonateBodyMass_kg", "about 4.7", 4.7, 4.7, "kg", "about", 1108, mon_src)
add("Cervus eldii", "species", "WeaningAge_wk", "about 28", 28, 28, "weeks", "about", 1108, mon_src)
add("Cervus eldii", "species", "SexualMaturityAge_mo", "12\u201324", 12, 24, "months", "females", 1108, mon_src)
add("Cervus eldii", "species", "AgeAtLastBreeding_yr", "15", 15, 15, "years", "captive females bred regularly until", 1108, mon_src)

## --- C. eldii longevity, p. 1108 ---
grab("One captive individual lived as long as 19 years and 7 months.", p1108)
add("Cervus eldii", "species", "MaxLongevity_yr_mo", "19 years and 7 months", 19 + 7/12, 19 + 7/12, "years", "captive", 1108, "")

## --- C. nippon morphology, p. 1109 ---
grab("According to Whitehead (1972) and Groves and Grubb (1987), head and body length is 950-1,400 mm, tail length is 75-130 mm, and shoulder height is 640-811 mm. Males average 8.7 percent larger than females.", p1109)
nip_morph_src <- "Whitehead 1972; Groves and Grubb 1987"
add("Cervus nippon", "species", "HeadBodyLen_mm", "950\u20131,400", 950, 1400, "mm", "", 1109, nip_morph_src)
add("Cervus nippon", "species", "TailLen_mm", "75\u2013130", 75, 130, "mm", "", 1109, nip_morph_src)
add("Cervus nippon", "species", "ShoulderHeight_mm", "640\u2013811", 640, 811, "mm", "", 1109, nip_morph_src)
add("Cervus nippon", "species", "SexualDimorphism_pct", "8.7", 8.7, 8.7, "percent", "males average larger than females", 1109, "")
grab("In a population in the Russian Far East, average weights of dressed carcasses were 32.7 kg for males and 26.2 kg for females (Heptner and Nasimovich 1961).", p1109)
add("Cervus nippon", "species", "AdultBodyMass_mean_male_kg", "32.7", 32.7, 32.7, "kg", "average dressed carcass", 1109, "Heptner and Nasimovich 1961")
add("Cervus nippon", "species", "AdultBodyMass_mean_female_kg", "26.2", 26.2, 26.2, "kg", "average dressed carcass", 1109, "Heptner and Nasimovich 1961")
grab("Groves and Grubb referred to a head and body length of up to 1,800 mm, and Whitehead listed a shoulder height of up to 1,090 mm and weights as much as 80 kg.", p1109)
add("Cervus nippon", "species", "HeadBodyLen_mm", "up to 1,800", NA_real_, 1800, "mm", "up to", 1109, "Groves and Grubb 1987")
add("Cervus nippon", "species", "ShoulderHeight_mm", "up to 1,090", NA_real_, 1090, "mm", "up to", 1109, "Whitehead 1972")
add("Cervus nippon", "species", "AdultBodyMass_max_kg", "as much as 80", NA_real_, 80, "kg", "as much as", 1109, "Whitehead 1972")
grab("The antlers normally have 2-5 points and measure 300-660 mm in length (Corbet and Hill 1992).", p1109)
add("Cervus nippon", "species", "AntlerPoints", "2\u20135", 2, 5, "points", "normally", 1109, "Corbet and Hill 1992")
add("Cervus nippon", "species", "AntlerLen_mm", "300\u2013660", 300, 660, "mm", "", 1109, "Corbet and Hill 1992")

## --- C. nippon ranges and territories, p. 1109 ---
grab("Home ranges were 100-900 ha, and densities were 3.5-12.0/1,000 ha in southeastern Siberia.", p1109)
add("Cervus nippon", "species", "HomeRange_ha", "100\u2013900", 100, 900, "ha", "", 1109, "")
grab("Males defend territories averaging 4.76 ha (range 2.69-7.70 ha); nonterritorial males averaged a home range of 11.74 ha.", p1109)
add("Cervus nippon", "species", "TerritorySize_ha", "4.76", 4.76, 4.76, "ha", "average; males defend territories", 1109, "")
add("Cervus nippon", "species", "TerritorySize_ha", "2.69\u20137.70", 2.69, 7.70, "ha", "range; males defend territories", 1109, "")
add("Cervus nippon", "species", "HomeRange_male_ha", "11.74", 11.74, 11.74, "ha", "nonterritorial males averaged", 1109, "")

## --- C. nippon life history, p. 1109 ---
grab("The gestation period is about 30 weeks, and usually a single young weighing 4.5-7.0 kg is born. The young nurses for 8-10 months. Sexual maturity is reached at 16-18 months. Weight increases until the age of 4-6 years in females and 7-10 years in males. One captive individual lived 25 years and 5 months (Jones 1993).", p1109)
add("Cervus nippon", "species", "GestationLen_wk", "about 30", 30, 30, "weeks", "about", 1109, "")
add("Cervus nippon", "species", "LitterSize", "single", 1, 1, "offspring", "usually a single young", 1109, "")
add("Cervus nippon", "species", "NeonateBodyMass_kg", "4.5\u20137.0", 4.5, 7.0, "kg", "", 1109, "")
add("Cervus nippon", "species", "LactationDuration_mo", "8\u201310", 8, 10, "months", "young nurses", 1109, "")
add("Cervus nippon", "species", "SexualMaturityAge_mo", "16\u201318", 16, 18, "months", "", 1109, "")
add("Cervus nippon", "species", "AgeAtFullAdultSize_yr", "4\u20136", 4, 6, "years", "females", 1109, "")
add("Cervus nippon", "species", "AgeAtFullAdultSize_yr", "7\u201310", 7, 10, "years", "males", 1109, "")
add("Cervus nippon", "species", "MaxLongevity_yr_mo", "25 years and 5 months", 25 + 5/12, 25 + 5/12, "years", "captive", 1109, "Jones 1993")

## --- C. albirostris morphology and antlers, p. 1110 ---
grab("Ohtaishi et al. (1993) reported that an adult male had a head and body length of 2,270 mm, a tail length of 130 mm, and a shoulder height of 1,290 mm. They also listed average weights of 204 kg for males and 125 kg for females.", p1110)
oht_src <- "Ohtaishi et al. 1993"
add("Cervus albirostris", "species", "HeadBodyLen_mm", "2,270", 2270, 2270, "mm", "adult male", 1110, oht_src)
add("Cervus albirostris", "species", "TailLen_mm", "130", 130, 130, "mm", "adult male", 1110, oht_src)
add("Cervus albirostris", "species", "ShoulderHeight_mm", "1,290", 1290, 1290, "mm", "adult male", 1110, oht_src)
add("Cervus albirostris", "species", "AdultBodyMass_mean_male_kg", "204", 204, 204, "kg", "average", 1110, oht_src)
add("Cervus albirostris", "species", "AdultBodyMass_mean_female_kg", "125", 125, 125, "kg", "average", 1110, oht_src)
grab("the antlers normally have five tines each.", p1110)
add("Cervus albirostris", "species", "AntlerTines", "five", 5, 5, "tines", "normally; each", 1110, "")

## --- C. albirostris life history, p. 1110 ---
grab("Sheng and Ohtaishi (1993) stated that mating occurs in October, births take place in May-June, the gestation period is 220-30 days, a single fawn is produced annually, sexual maturity is reached at 1.5-2.5 years, and the estimated wild population size is 50,000-100,000.", p1110)
sheng_src <- "Sheng and Ohtaishi 1993"
## Gestation "220-30 days" as printed is a range running high-to-low;
## kept verbatim with NA bounds, per the Tragulus precedent.
add("Cervus albirostris", "species", "GestationLen_d", "220\u201330", NA_real_, NA_real_, "days", misprint, 1110, sheng_src)
add("Cervus albirostris", "species", "LitterSize", "single", 1, 1, "offspring", "single fawn produced annually", 1110, sheng_src)
add("Cervus albirostris", "species", "InterbirthInterval_yr", "1", 1, 1, "years", "single fawn produced annually", 1110, sheng_src)
add("Cervus albirostris", "species", "SexualMaturityAge_yr", "1.5\u20132.5", 1.5, 2.5, "years", "", 1110, sheng_src)
grab("Captive females usually produce 7-8 fawns during their lifetime and have lived as long as 19 years (Koizumi et al. 1993).", p1110)
add("Cervus albirostris", "species", "LifetimeOffspring", "7\u20138", 7, 8, "fawns", "usually; captive females during their lifetime", 1110, "Koizumi et al. 1993")
add("Cervus albirostris", "species", "MaxLongevity_yr_mo", "19", 19, 19, "years", "as long as; captive females", 1110, "Koizumi et al. 1993")

## --- C. elaphus morphology and antlers, p. 1110 ---
grab("Head and body length is 1,650-2,650 mm, tail length is 100-270 mm, shoulder height is 750-1,500 mm, and weight is 75-340 kg (Grzimek 1975).", p1110)
add("Cervus elaphus", "species", "HeadBodyLen_mm", "1,650\u20132,650", 1650, 2650, "mm", "", 1110, "Grzimek 1975")
add("Cervus elaphus", "species", "TailLen_mm", "100\u2013270", 100, 270, "mm", "", 1110, "Grzimek 1975")
add("Cervus elaphus", "species", "ShoulderHeight_mm", "750\u20131,500", 750, 1500, "mm", "", 1110, "Grzimek 1975")
add("Cervus elaphus", "species", "AdultBodyMass_kg", "75\u2013340", 75, 340, "kg", "", 1110, "Grzimek 1975")
grab("The well-developed antlers measure up to about 1,750 mm along the beam.", p1110)
add("Cervus elaphus", "species", "AntlerLen_max_mm", "up to about 1,750", NA_real_, 1750, "mm", "up to about; along the beam", 1110, "")

## --- C. elaphus home ranges, p. 1110, and dispersal, p. 1111 ---
grab("Females there had home ranges of about 60 ha in summer and 40 ha in winter, whereas males had corresponding ranges of 40 ha and 25 ha.", p1110)
cb_src <- "Clutton-Brock, Guinness, and Albon 1982"
add("Cervus elaphus", "species", "HomeRange_ha", "about 60", 60, 60, "ha", "females; summer", 1110, cb_src)
add("Cervus elaphus", "species", "HomeRange_ha", "about 40", 40, 40, "ha", "females; winter", 1110, cb_src)
add("Cervus elaphus", "species", "HomeRange_ha", "about 40", 40, 40, "ha", "males; summer", 1110, cb_src)
add("Cervus elaphus", "species", "HomeRange_ha", "about 25", 25, 25, "ha", "males; winter", 1110, cb_src)
grab("Females generally adopted a home range overlapping that of their mother, but young males left the vicinity at 2-3 years and joined a stag group.", p1111)
add("Cervus elaphus", "species", "DispersalAge_yr", "2\u20133", 2, 3, "years", "young males", 1111, cb_src)

## --- C. elaphus reproduction and development, p. 1111 ---
grab("Females are seasonally polyestrous, the estrous cycle being about 18 days long and receptivity lasting 1-2 days (Sadleir 1987). The gestation period is about 235 days, while that of the North American elk reportedly varies from 247 to 265 days (Clutton-Brock, Guinness, and Albon 1982; Taber, Raedeke, and McCaughran 1982). There is usually a single offspring weighing 13-18 kg at birth. The calf stands quickly, follows the cow after 3 days, grazes at 4 weeks, and loses its spots after 3 months. Lactation may last 4-7 months, sometimes longer. Females attain sexual maturity at about 28 months and are then capable of giving birth annually.", p1111)
ela_gest_src <- "Clutton-Brock, Guinness, and Albon 1982; Taber, Raedeke, and McCaughran 1982"
add("Cervus elaphus", "species", "EstrousCycle_d", "about 18", 18, 18, "days", "about", 1111, "Sadleir 1987")
add("Cervus elaphus", "species", "EstrusDuration_d", "1\u20132", 1, 2, "days", "", 1111, "Sadleir 1987")
add("Cervus elaphus", "species", "GestationLen_d", "about 235", 235, 235, "days", "about", 1111, ela_gest_src)
add("Cervus elaphus", "species", "GestationLen_d", "247\u2013265", 247, 265, "days", "North American elk", 1111, ela_gest_src)
add("Cervus elaphus", "species", "LitterSize", "single", 1, 1, "offspring", "usually", 1111, "")
add("Cervus elaphus", "species", "NeonateBodyMass_kg", "13\u201318", 13, 18, "kg", "", 1111, "")
add("Cervus elaphus", "species", "AgeAtFollowingMother_d", "3", 3, 3, "days", "follows the cow after 3 days", 1111, "")
add("Cervus elaphus", "species", "AgeAtFirstGrazing_wk", "4", 4, 4, "weeks", "grazes at 4 weeks", 1111, "")
add("Cervus elaphus", "species", "AgeAtSpotLoss_mo", "after 3", 3, 3, "months", "after", 1111, "")
add("Cervus elaphus", "species", "LactationDuration_mo", "4\u20137", 4, 7, "months", "sometimes longer", 1111, "")
add("Cervus elaphus", "species", "SexualMaturityAge_mo", "about 28", 28, 28, "months", "about; females", 1111, "")

## --- C. elaphus longevity, p. 1112 ---
grab("red deer has been known to live for about 20 years in the wild (Clutton-Brock et al. 1982), but most individuals probably die before reaching 12-15 years.", p1112)
add("Cervus elaphus", "species", "MaxLongevityWild_yr", "about 20", 20, 20, "years", "about; in the wild", 1112, "Clutton-Brock et al. 1982")
grab("According to Jones (1993), a captive British female red deer has lived for more than 27 years (MacNally 1990).", p1112)
add("Cervus elaphus", "species", "MaxLongevityCaptive_yr", "more than 27", 27, NA_real_, "years", "more than; captive British female", 1112, "Jones 1993; MacNally 1990")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Cervus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Cervus"):
code <- "10.56021%2F9780801857898_Cervus"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Cervus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "subgenus"), " subgenus-level, ",
        sum(out$scope == "genus"), " genus-level.")
