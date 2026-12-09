# Nowak_1999_Perodicticus_snapshot.R
#
# Snapshot for item Nowak_1999_Perodicticus: the genus PERODICTICUS
# account in Nowak, R. M. (1999) Walker's Mammals of the World,
# 6th edition, Johns Hopkins University Press, printed pp. 498-500
# (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Perodicticus_pp498-500.md and this
# script embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: EIGHT section blocks following the account's
# own structure and printed positions -- "heading" (p. 498: the
# order/family/genus line with the author, the common name, and the
# opening paragraph -- the single species, the measurements and the
# description, ending mid-sentence at the page turn with "in tactile
# stimulation rather"), "plate_499" (p. 499: the photo caption at the
# top of the page), "nuchal" (p. 499: the continuation and close of the
# description -- the scapular-shield discussion), "ecology" (p. 499:
# the paragraph opening with the account's framing sentence, "The
# remainder of this account, except as noted, is taken from
# Charles-Dominique (1977)", and the habitat and diet matter),
# "plate_499_hand" (p. 499: the hand-and-foot photo caption, which
# interrupts the remainder paragraph in the printed column layout and
# stands here as delivered, after that paragraph), "gabon" (p. 499:
# the Gabon studies paragraph -- the densities, the sex-specific home
# ranges, the territoriality and the vocalisations), "reproduction"
# (p. 499: the estrous cycle, estrus and gestation sentence, and the
# Gabon births sentence, which breaks off mid-word at the page turn
# with "from Au-") and "reproduction_500" (p. 500: the continuation --
# the weaning, the birth weight, the litter, the growth and maturity
# milestones, the dispersal ages and the longevity, closing with the
# CITES line).
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("305\u201390 mm",
#   "37\u2013100 mm", "850\u20131,600 grams", "8\u201310/sq km",
#   "6\u20139 ha.", "180\u2013205 days", "30\u201352 grams"), and the
#   dashes stand as transcribed; the head-body length stands in its
#   compressed printed form "305\u201390 mm" (see the reader for its
#   expansion to 305-390).
# - One break crosses the pp. 499-500 turn: the Gabon births sentence
#   breaks mid-word ("In Gabon all births occurred from Au-" /
#   "gust to January ..."). The fragments stand in their own blocks
#   at their printed positions.
# - The account that follows on p. 500 is EUOTICUS; no part of it
#   stands here.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, plate_499, nuchal, ecology, plate_499_hand,
#                 gabon, reproduction, reproduction_500
#   locator       "Nowak 1999, Perodicticus account, pp. 498-500" on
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
    "PRIMATES; LORISIDAE; Genus PERODICTICUS Bennett, 1831",
    "Potto",
    "The single species, P. potto, is found in the tropical forest belt from Guinea to western Kenya and central Zaire (Petter and Petter-Rousseaux 1979). Head and body length is 305\u201390 mm and tail length is 37\u2013100 mm. Charles-Dominique (1977) gave the weight as 850\u20131,600 grams. The dense, woolly coat of adults varies from a brownish gray to a rich, dark reddish brown, slightly lighter on the underparts. The index finger is a mere rudiment, and the thumb is readily opposable to the three remaining fingers, thus producing an excellent grasping organ. The great toe is so placed that it readily opposes the other toes, making the foot equally efficient for grasping. The second toe is slightly shortened and has a long, sharp claw. The nails of all the other toes and fingers are flattened like those of humans. The modification of the hand is similar to, but not as extreme as, that of Arctocebus. The presence of a moderate tail distinguishes Perodicticus from Arctocebus. The spinal processes of the neck vertebrae are very long and project above the general contour of the flesh of the neck. They are hidden by thick fur but can be felt on either living or dead specimens. Walker (1970) stated that it was not true, as sometimes claimed, that the spinal processes actually penetrate through the skin. Instead the spines are covered by sensitive hairless tubercles. This nuchal region was postulated to function in tactile stimulation rather"
  ), collapse = "\n"),
  plate_499 = paste(c(
    "Potto (Perodicticus potto), photo by Ernest P. Walker."
  ), collapse = "\n"),
  nuchal = paste(c(
    "than for defense, aggression, abrasion, or muscular support. Charles-Dominique (1977), however, thought this region was used for defense. He stated that the potto lowers its head between its forelegs when threatened, thereby presenting an attacker with a scapular shield, and that it may also thrust forward with this shield to knock a predator off balance. Oates (1984) suggested that the scapular shield may provide defense while the potto forages along a branch with its head down to locate food by olfaction."
  ), collapse = "\n"),
  ecology = paste(c(
    "The remainder of this account, except as noted, is taken from Charles-Dominique (1977). The potto is an inhabitant of dense forest. It is nocturnal and arboreal, generally being found in trees at a height of 5\u201330 meters. It spends the day sleeping in foliage. It is generally slow, moving strictly by climbing rather than leaping, but it can make quick grabs with its hands and mouth. The diet consists largely of fruits but includes some gums and insects. The latter are located by smell, and ants are lapped up with the tongue. Small vertebrates, such as birds and bats, also may be killed and eaten."
  ), collapse = "\n"),
  plate_499_hand = paste(c(
    "Potto (Perodicticus potto), hand and foot, photo by Bernhard Grzimek."
  ), collapse = "\n"),
  gabon = paste(c(
    "In studies in Gabon population density was estimated to be 8\u201310/sq km in primary forest and 28/sq km in flooded forest. Home ranges were 6\u20139 ha. for females and 9\u201340 ha. for males. Both sexes are territorial. The females defend an area large enough to support themselves and their young. The older and larger males establish individual home ranges, from which other males are excluded but which overlap the home ranges of one or more females. A relationship between male and female is maintained throughout the year, but contact is made only at night, and the sexes do not sleep together. Vocalizations include a high-pitched \"tsic\" for communication between mother and young, a whistling call emitted by females in estrus, a groan used in threats, and a high-pitched distress call. The potto also leaves urine trails about 1 meter long on branches, apparently as a means of passing on information to conspecifics. Although studies in the wild indicate a solitary nature for this genus, long-term observations of captives (Cowgill, States, and States 1989) show that individuals, even adult males, form attachments and benefit from sociable activity."
  ), collapse = "\n"),
  reproduction = paste(c(
    "The estrous cycle averages 39 days (Van Horn and Eaton 1979), estrus lasts less than 2 days (Hayssen, Van Tienhoven, and Van Tienhoven 1993), and the gestation period is 180\u2013205 days (Cowgill, States, and States 1989; M\u00fcller in Grzimek 1990). In Gabon all births occurred from Au-"
  ), collapse = "\n"),
  reproduction_500 = paste(c(
    "gust to January, and weaning took place 4\u20135 months later, from January to March, when fruit was most abundant. Birth weight is 30\u201352 grams, and there is normally a single young, but twins were reported once in captivity. The young clings to the belly of the female for the first few days of life but subsequently is left suspended from a hidden branch during the night and is collected by the mother and returned to the nest in the morning. At 3\u20134 months the young begins to follow the mother or ride dorsally. Adult weight is attained at 8\u201314 months, and sexual maturity at 18 months. Young males leave the mother's home range when they are only 6 months old. Young females are independent after 8 months but still share the mother's range. Captive pottos have lived to be more than 26 years old (Cowgill, States, and States 1989). Perodicticus is on appendix 2 of the CITES."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Perodicticus account, pp. 498-500",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Perodicticus_snapshot.csv")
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
