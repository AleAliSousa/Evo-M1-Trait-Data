# Nowak_1999_Ateles_snapshot.R
#
# Snapshot for item Nowak_1999_Ateles: the genus ATELES account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 540-541 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Ateles_pp540-541.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: SEVEN section blocks following the account's
# own structure and printed positions -- "heading" (p. 540: the
# order/family/genus line and author line, the common name, and the
# photo caption), "taxonomy" (p. 540: the six-species list paragraph,
# the printed species list, and the paragraph on the single-species
# arrangement and the Cuban form), "description" (p. 540: the
# measurements paragraph and the pelage paragraph), "ecology"
# (p. 541: the diet paragraph, the agility paragraph, and the
# population density and home range paragraph), "social" (p. 541: the
# social structure and group size paragraph), "reproduction" (p. 541:
# the breeding paragraph -- the estrous cycle, the estrus, the
# gestation, the litter, the birth weight, the interbirth interval,
# the lactation, the maturity ages and the two longevity records) and
# "status" (p. 541: the closing hunting and conservation paragraph).
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("382\u2013635 mm",
#   "1\u201335/sq km"), and the dashes stand as transcribed.
# - The species list prints "A. fusciceps", but the Cuban-form
#   sentence and the IUCN sentences print "A. fuscipes". Both
#   spellings stand as printed, in their own sentences; the split is
#   recorded in the reader, the README and the species key, and is
#   not harmonised here.
# - The account begins at the foot of p. 540, after the end of the
#   Lagothrix account, and ends on p. 541; the following genus is
#   BRACHYTELES. No word or number in the account needed to be
#   marked [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description, ecology, social,
#                 reproduction, status
#   locator       "Nowak 1999, Ateles account, pp. 540-541" on
#                 every row
#   section_text  the section's account text, verbatim, "\n" between
#                 lines
#
# Freeze rule: if the snapshot CSV already exists with different bytes, this
# script stops; a human must reconcile and replace it deliberately.
#
# Who read the values: AI assistant (Buddy), 2026-12-08, from the BookReader
# page images, per the method note above.
# Human visual check of snapshot: Pending human RA.

sections <- list(
  heading = paste(c(
    "PRIMATES; CEBIDAE; Genus ATELES",
    "E. Geoffroy St.-Hilaire, 1806",
    "Spider Monkeys",
    "Spider monkey (Ateles geoffroyi), photo by Ernest P. Walker."
  ), collapse = "\n"),
  taxonomy = paste(c(
    "Based on the provisional conclusions of Groves (1989 and in Wilson and Reeder 1993) and on information from Cabrera (1957), Eisenberg (1989), and E. R. Hall (1981), the following six allopatric species are recognized to exist at present on the mainland of Middle and South America:",
    "A. geoffroyi, Tamaulipas (northeastern Mexico) and Jalisco (west coast of Mexico) to Panama;",
    "A. fusciceps, eastern Panama, Colombia and Ecuador west of the Andes;",
    "A. belzebuth, eastern Colombia, southern Venezuela, eastern Ecuador, northeastern Peru, and Brazil north of the Amazon River and west of the Rio Negro;",
    "A. paniscus, north of the Amazon River in the Guianas and northeastern and central Brazil;",
    "A. marginatus, Brazil south of the lower Amazon River;",
    "A. chamek, south of the Amazon River in Peru, northern and central Bolivia, and western Brazil as far south as Mato Grosso.",
    "Several authors (e.g., Hernandez-Camacho and Cooper 1976 and Hershkovitz 1972) consider all the above species to be intergrading subspecies of a single species A. paniscus. An additional named species, A. anthropomorphus, is represented by a series of teeth found in a cave in central Cuba, in addition to a skull from Cuba (also assigned to A. anthropomorphus) in the British Museum (Natural History) and a captive A. fuscipes in a zoo. MacPhee and Rivero (1996) noted that the specimens are from an endemic Cuban form that may have become extinct within the last 300 years (MacPhee and Rivero 1996)."
  ), collapse = "\n"),
  description = paste(c(
    "Head and body length is 382\u2013635 mm and tail length is 508\u2013890 mm. Weight is 4.5\u201312.0 kg; the smaller specimens are of A. geoffroyi (Hershkovitz 1972; Klein and Klein 1977; Mittermeier and Coimbra-Filho 1977).",
    "Pelage is long, rather coarse and shaggy, sometimes soft and silky. In most forms, the color above is a yellowish gray, darker grays, reddish brown, darker browns, or almost black; the sides may be golden yellow to rufous; and the underparts are lighter, usually whitish or yellowish. Most forms have a black face with white eye rings, but some forms have a flesh-colored face. Spider monkeys have an exceptionally long tail and legs in relation to body length, a prehensile and extremely flexible tail, and thumbs that are poorly developed or lacking. The head is small, and the muzzle is prominent. The clitoris of the female is greatly elongated, so that it is often mistaken for the penis of the male. Spider monkeys are found in rain and montane forests and tend to occupy small branches of the high strata of the canopy. They are entirely diurnal, may feed intensively early in the morning, and rest for most of the remainder of the day (Hall and Dalquest 1963; Klein and Klein 1977)."
  ), collapse = "\n"),
  ecology = paste(c(
    "The diet consists largely of fruits, supplemented by nuts, seeds, buds, flowers, leaves, insects, arachnids, and eggs (Mittermeier and Coimbra-Filho 1977). In Surinam, Van Roosmalen (1985) found groups of A. paniscus to move as much as 5,000 meters per day during the wet season (March\u2013June), when fruit was abundant, and to have prolonged feeding periods at many feeding sites, apparently thereby building up energy reserves. During the subsequent dry season (July\u2013September), when fruit was scarce, foraging covered as little as 500 meters per day, feeding times were short, and resting periods were long.",
    "Probably only the gibbons exceed Ateles in agility in trees. Spider monkeys move swiftly through the trees and use their tails as a fifth arm or leg. They pick up objects with the tail and can hang by a single hand or foot or by the tail alone. The normal movement through the trees is along the upper surfaces of limbs, with the tail arched over the back. Only rarely do they descend to the ground. When approached in the wild, spider monkeys sometimes break off dead branches weighing nearly 5 kg and drop them, attempting to hit the observer. They also emit terrierlike barks when approached. The most frequently heard call resembles the whinnying of a horse and is made when the monkeys are separated.",
    "Population densities of 1\u201335/sq km and home ranges of 1\u20134 sq km have been recorded (Eisenberg 1989; Wolfheim 1983). In studies of A. paniscus in Peru, Symington (1988) found group home ranges of 150\u2013250 ha. Overlap with neighboring groups was only 10\u201315 percent. Females, particularly those with infants, tended to restrict their movements to a core area, 20\u201333 percent of the total group range, while males used the entire area. Apparently, males were cooperatively defending this area as a joint territory. Although there generally was little contact between groups, at least some young females evidently emigrated to other groups. Males tended to stay with their natal unit. Van Roosmalen (1985) reported a similar pattern in Surinam and noted that older females apparently lead the foraging groups."
  ), collapse = "\n"),
  social = paste(c(
    "It is difficult to describe the social structure of these monkeys. Group size seems to vary considerably, partly with respect to habitat conditions, and there is a tendency for large bands regularly to divide into subgroups. Symington (1988) suggested that Ateles has a fission-fusion society such as has been described for the chimpanzee. Aggregations of up to 100 individuals have been reported, but the usual size range is 2\u201330 (Freese 1976; Hall and Dalquest 1963; Hernandez-Camacho and Cooper 1976; Izawa 1976; Leopold 1959; Mittermeier and Coimbra-Filho 1977; Napier and Napier 1967; Vessey, Mortenson, and Muckenhirn 1978). Probably the higher figures represent sightings when groups are united and the lower figures represent observations of subgroups. In a study in Colombia, Klein and Klein (1977) determined that in an 8-sq-km area there were three distinct and mutually exclusive social networks of 20 adults, almost always dispersed into subgroups averaging about 3.5 individuals each. In southeastern Peru, Durham (1971) found that average group size decreased sharply from 18.5 individuals at an elevation of 275 meters to 11 individuals at 576 meters and then less sharply to 7 at 889 meters and 4.5 at 1,424 meters. At higher altitudes there was only a single adult male in each group, but at 275 meters the number of adult males averaged 3.75."
  ), collapse = "\n"),
  reproduction = paste(c(
    "There appears to be no regular breeding season. The estrous cycle is 24\u201327 days, estrus is 2 days, gestation is 200\u2013232 days, normal litter size is 1, birth weight is 300\u2013500 grams, interbirth interval averages about 34.5 months, lactation has been reported to last from 10 weeks to more than 2 years, and the age of sexual maturity is about 5 years in males and 4 years in females (Eisenberg 1977; Hayssen, Van Tienhoven, and Van Tienhoven 1993; Symington 1988). A captive A. geoffroyi lived for 48 years and a specimen of A. chamek was still living at about 40 years (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995)."
  ), collapse = "\n"),
  status = paste(c(
    "In many parts of their range spider monkeys are avidly hunted for use as food. They are easily located because of their large size and noisy habits, and populations have been eliminated in some accessible areas (Hernandez-Camacho and Cooper 1976; Mittermeier and Coimbra-Filho 1977). Although they are relatively tolerant of a limited amount of logging and land clearing, they still require large tracts of tall forest and thus are vulnerable to human colonization (Leopold 1959). They formerly occurred throughout the tropical parts of Veracruz, Mexico, but now are found only in the south of that state (Hall and Dalquest 1963). Even in that area their range has become fragmented, and many populations have been exterminated (Estrada and Coates-Estrada 1984). The habitat of the two subspecies of A. geoffroyi in southern Mexico, vellerosus and yucatanensis, has now been reduced by at least 90 percent (Estrada and Coates-Estrada 1988). The subspecies A. geoffroyi frontatus and A. geoffroyi panamensis, of Central America, are listed as endangered by the USDI and are on appendix 1 of the CITES; all other species and subspecies are on appendix 2. The IUCN classifies the species A. marginatus as endangered and the species A. fuscipes and A. belzebuth generally as vulnerable. However, the IUCN also classifies the following subspecies individually: A. geoffroyi yucatanensis (Mexico, Belize, Guatemala), vulnerable; A. g. frontatus (Nicaragua, Costa Rica), vulnerable; A. g. ornatus (Costa Rica), vulnerable; A. g. panamensis (Costa Rica, Panama), endangered, fewer than 2,500 individuals surviving; A. g. azurensis (Azuero Peninsula and adjacent parts of Panama), critically endangered, fewer than 250 individuals surviving; A. g. grisescens (eastern Panama and adjacent parts of Colombia), endangered, fewer than 2,500 individuals surviving; A. fuscipes fuscipes (Pacific slope forests of northern Ecuador), critically endangered, fewer than 250 individuals surviving, continuing to decline precipitously; A. belzebuth brunneus (Colombia), endangered; A. b. hybridus (northern Colombia and Venezuela), endangered. All these species and subspecies are threatened by habitat destruction and hunting by people (Mittermeier et al. 1986; Thornback and Jenkins 1982). The same problems are leading to the rapid disappearance of A. paniscus in Surinam (Van Roosmalen 1985)."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Ateles account, pp. 540-541",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Ateles_snapshot.csv")
render <- function(path) {
  con <- file(path, open = "wb")
  writeBin(as.raw(c(0xEF, 0xBB, 0xBF)), con)
  utils::write.csv(frozen_source, con, row.names = FALSE,
                   fileEncoding = "UTF-8")
  close(con)
}
if (file.exists(out)) {
  tmp <- tempfile(fileext = ".csv")
  render(tmp)
  existing <- readBin(out, "raw", n = file.info(out)$size)
  fresh <- readBin(tmp, "raw", n = file.info(tmp)$size)
  unlink(tmp)
  if (!identical(existing, fresh)) {
    stop("Snapshot already exists with different content: ", out,
         " -- reconcile by hand; the frozen snapshot is not overwritten.")
  }
  message("Snapshot unchanged: ", out)
} else {
  render(out)
  message("Wrote snapshot: ", out, " (", nrow(frozen_source), " sections)")
}
