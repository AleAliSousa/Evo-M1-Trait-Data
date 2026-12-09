# Nowak_1999_Galagoides_snapshot.R
#
# Snapshot for item Nowak_1999_Galagoides: the genus GALAGOIDES account
# in Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 503-505 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Galagoides_pp503-505.md and this
# script embeds it verbatim. Words hyphenated across line breaks were
# joined by the transcriber. Running heads are not part of the blocks.
#
# Layout of this snapshot: SIX section blocks following the account's
# own paragraph structure -- "heading" (p. 503: the order/family line,
# the genus heading, the common name, the two-subgenus / four-species
# list, and the systematics paragraph, which breaks off mid-sentence
# at the foot of p. 503 with "included G. alleni in"), "plate_504"
# (the p. 504 photo caption), "description" (p. 504: the systematics
# continuation, the measurements paragraph, the resemblance
# paragraph, and the ecology paragraph, which breaks off at the foot
# of p. 504 mid-sentence with "the peak"), "plate_505" (the p. 505
# photo caption), "reproduction" (p. 505: the ecology paragraph's
# continuation -- the zanzibaricus birth seasons, gestation, litter,
# first breeding and the San Antonio Zoo longevity record -- and the
# additional-information paragraph with the alleni and demidoff
# reproduction figures, the joint weaning and maturity sentence, and
# the wild alleni longevity) and "status" (p. 505: the closing IUCN /
# CITES sentences of that paragraph).
#
# Printed forms kept exactly as printed:
# - Ranges in this account are printed with en dashes
#   ("155\u2013240 mm", "50\u2013117/sq km"), and the en dashes stand
#   as printed; the species list's em dashes likewise.
# - Three figures stand in the compressed style this account also
#   uses unambiguously for the demidoff gestation ("111\u201314
#   days"): the thomasi head-body length "123\u201366 mm", the
#   zanzibaricus head-body length "120\u201390 mm" and the
#   zanzibaricus density "170\u201380/sq km". All stand as printed
#   in the snapshot; see the reader for how they are carried.
# - The printed misprint "rufus" (for rufous) in the demidoff
#   description stands as printed.
# - Two sentences break across page turns: the systematics paragraph
#   across pp. 503-504 (the plate caption between its fragments) and
#   the ecology paragraph across pp. 504-505 (the second plate
#   caption between its fragments); the fragments stand in their own
#   blocks at their printed positions.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, plate_504, description, plate_505,
#                 reproduction, status
#   locator       "Nowak 1999, Galagoides account, pp. 503-505" on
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
    "PRIMATES; LORISIDAE; Genus GALAGOIDES A. Smith, 1833",
    "Dwarf Galagos",
    "There are two subgenera and four species (Hill and Meester in Meester and Setzer 1977; Meester et al. 1986; Nash, Bearder, and Olson 1989):",
    "subgenus Galagoides A. Smith, 1833",
    "G. demidoff G. Fischer, 1806 \u2014 Demidoff's dwarf galago \u2014 W, C, and E Africa",
    "G. thomasi Elliot, 1907 \u2014 Thomas's dwarf galago \u2014 W, C, and E Africa",
    "G. zanzibaricus Matschie, 1893 \u2014 Zanzibar dwarf galago \u2014 E Africa (Kenya, Tanzania, Zanzibar, and Mozambique)",
    "subgenus Sciurocheirus Gray, 1873",
    "G. alleni Waterhouse, 1837 \u2014 Allen's dwarf galago \u2014 W and C Africa, from Nigeria to the Loanda Highlands of Angola and the Ituri Forest of the Democratic Republic of the Congo; Bioko Island",
    "Galagoides sometimes is regarded as a subgenus or synonym of Galago but was given generic rank by Corbet and Hill (1991), Groves (1989 and in Wilson and Reeder 1993), Meester et al. (1986), Napier and Napier (1985), and Olson (in Nash, Bearder, and Olson 1989). However, Corbet and Hill, Groves, and Napier and Napier included G. alleni in"
  ), collapse = "\n"),
  plate_504 = paste(c(
    "Dwarf galago (Galagoides demidoff), photo from Paignton Zoo, Great Britain."
  ), collapse = "\n"),
  description = paste(c(
    "Galago rather than in Galagoides. G. granti of Mozambique was listed as a separate species by Corbet and Hill but was included within G. zanzibaricus by Groves, Meester et al., and Nash, Bearder, and Olson. G. thomasi was distinguished from G. demidoff by Nash, Bearder, and Olson but not by Groves or any of the other authorities cited above. Based on karyological analysis, Stanyon et al. (1992) suggested that G. demidoff may actually comprise several species; like some other authorities, they used the name G. demidovii for that taxon.",
    "The following specific descriptions were taken largely from Nash, Bearder, and Olson (1989). In G. alleni head and body length is 155\u2013240 mm, tail length is 205\u2013300 mm, and weight is 200\u2013445 grams. The upper parts are very dark brown to almost black, the underparts are paler, the flanks of the limbs are brightly colored, and the face has dark circumocular rings. The head is long and narrow, the muzzle is pointed, and the tail is bushy (Nash, Bearder, and Olson 1989). In G. demidoff head and body length is 73\u2013155 mm, tail length is 110\u2013215 mm, and weight is 44\u201397 grams. The upper parts vary in color from rufus to reddish brown, the underparts and flanks of the limbs are paler, and the circumocular markings are variable. The head is narrow, the muzzle is pointed and upturned, and the tail is not bushy. In G. thomasi head and body length is 123\u201366 mm, tail length is 150\u2013233 mm, and weight is 55\u2013149 grams. The upper parts are blackish brown, the underparts and flanks of the limbs are yellowish, and the circumocular markings are prominent. The head is narrow, the muzzle is pointed, and the tail is not bushy. In G. zanzibaricus head and body length is 120\u201390 mm, tail length is 170\u2013265 mm, and weight is 104\u2013203 grams. The upper parts are cinnamon reddish brown, the underparts are bright yellow, the flanks of the limbs are close in color to the upper parts, and the circumocular markings are prominent. The muzzle is long, pointed, and concave dorsally. The tail is moderate to bushy.",
    "Galagoides resembles Galago but differs in that the upper parts are generally brownish or cinnamon rather than predominantly gray and in having a relatively longer muzzle. The nails of the feet are not pointed. Except in G. alleni there is a pronounced elongation of the premaxillae of the skull in front of the incisor teeth.",
    "Dwarf galagos live in primary or secondary forests, usually where there is dense foliage, and are nocturnal and arboreal (Napier and Napier 1985). In studies in Gabon, Charles-Dominique (1977) found G. alleni only 1\u20132 meters above the ground; it spent each day sleeping in one of several favored tree hollows within its home range. G. demidoff occurred 5\u201340 meters above the ground and slept in leaf nests or thick vegetation. The latter species was seen to make horizontal leaps of 1.5\u20132 meters. G. demidoff fed largely on insects, mostly small beetles and nocturnal moths, and also ate some fruits and gums. Population densities in favorable habitat were 15\u201320/sq km for G. alleni and 50\u2013117/sq km for G. demidoff. Harcourt and Nash (1986) determined that in the coastal forests of Kenya G. zanzibaricus moved about 1.5\u20132.0 km per night, had a population density of 170\u201380/sq km, and had a group home range of 1.6\u20132.8 ha. Charles-Dominique and Bearder (1979) listed the following home range sizes: G. alleni, females, 3.9\u201316.6 ha., and males, 17\u201350 ha.; G. demidoff, females, 0.6\u20131.4 ha., and males, 0.5\u20132.7 ha. In G. alleni and G. demidoff usually a single animal occupies a sleeping site, but sometimes two or three adult females plus young are found together (Charles-Dominique 1977). Adult males are aggressive toward one another and apparently are territorial. Adults of opposite sexes, however, may share the same area, sometimes sleep together by day, and have some contact at night even though foraging separately. Each male seeks to control a home range that overlaps those of several females, and intense competition may result. Charles-Dominique (1977) distinguished four categories of male G. demidoff. The heaviest males (averaging 75 grams) have large home ranges that include at least one female's home range and often are in a central position overlapping a number of female ranges. The home ranges of several such males converge at a common point of slight overlap, where interaction occurs. The lightest males (averaging 56 grams) are tolerated within the ranges of the heavy males and have small home ranges of their own. Medium-sized males (averaging 61 grams) occupy relatively large home ranges, but on the periphery of female ranges. These males may associate with other peripheral males and eventually may gain weight and shift into a central position. The last category, nomadic males, includes mostly young animals that do not remain long in any one area. In G. zanzibaricus in coastal Kenya there is a closer regular association between the sexes, and both are probably territorial. Adult males usually have nonoverlapping ranges that are shared with one or two females and their offspring. The male usually sleeps with these other animals, but a mother will sleep alone for about three weeks after giving birth. Females can breed twice a year, the peak"
  ), collapse = "\n"),
  plate_505 = paste(c(
    "A. Mother dwarf galago (Galagoides demidoff) carrying one of twins, aged 30 days; B. Baby, aged two days. Photos by A. S. Woodhall."
  ), collapse = "\n"),
  reproduction = paste(c(
    "birth seasons in this area being February\u2013March and August\u2013October. Gestation is 120 days, and there usually is a single young, occasionally two. Young males disperse from their natal ranges, but females remain in the area and initially give birth there at about 12 months (C. Harcourt 1986; Harcourt and Nash 1986). G. zanzibaricus lived at the San Antonio Zoo for 16 years and 6 months (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995).",
    "The following additional information on natural history was taken from Charles-Dominique (1977), Hayssen, Van Tienhoven, and Van Tienhoven (1993), and Van Horn and Eaton (1979). In G. demidoff there usually is one pregnancy per female per year; mating takes place in Congo in September\u2013October and January\u2013February; and births occur all year in Gabon, with a peak in January\u2013April, when fruits and insects are most abundant. Gestation has been reported to be about 133 days in G. alleni and 111\u201314 days in G. demidoff. Birth weight is about 5\u201310 grams in G. demidoff. In G. alleni and G. demidoff the female takes the young out of the nest when it is a few days old, leaves it hidden in vegetation while she forages during the night, and carries it back to the nest in the morning. After about a month the young is able to follow the female, but it still is carried on occasion. It has been observed that if the young is unable to leap across a gap after its mother, it will emit a call, upon which the female will return, pick up the young, and make the jump. Weaning occurs after about 6 weeks and sexual maturity at 8\u201310 months. Wild G. alleni are known to have lived at least eight years."
  ), collapse = "\n"),
  status = paste(c(
    "The IUCN classifies G. alleni and G. zanzibaricus as near threatened (placing both in the genus Galago). The indigenous forests on which the species depend are being cleared for development purposes or cut and replaced with exotic conifers (Lee, Thornback, and Bennett 1988). All species are on appendix 2 of the CITES."
  ), collapse = "\n")
)
frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Galagoides account, pp. 503-505",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Galagoides_snapshot.csv")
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
