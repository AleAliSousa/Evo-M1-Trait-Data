# Nowak_1999_Miopithecus_snapshot.R
#
# Snapshot for item Nowak_1999_Miopithecus: the genus MIOPITHECUS
# account in Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press, printed pp. 575-576
# (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Miopithecus_pp575-576.md and this
# script embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: EIGHT section blocks following the account's
# own structure and printed positions -- "heading" (p. 575: the
# order/family line, the genus line and author line, the common name,
# and the taxonomy paragraph naming the single species), "description"
# (p. 575: the measurements and colour paragraph), "ecology" (p. 575:
# the Gautier-Hion Gabon paragraph, breaking off mid-sentence at the
# page turn with the word "parasitic"), "plate_576" (the p. 576 photo
# caption, standing between the fragments), "ecology_576" (p. 576: the
# continuation -- the parasitic and nonparasitic troops, their average
# sizes and densities), "captives" (p. 576: the Dixson, Scruton, and
# Herbert paragraph), "reproduction" (p. 576: the call, birth-season,
# Rowell captive-study and Jones longevity paragraph) and "status"
# (p. 576: the closing CITES paragraph).
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("320\u2013450 mm",
#   "360\u2013525 mm", "1,500\u20132,950 meters", "158\u201366 days",
#   "November\u2013April"), and the dashes stand as transcribed; the
#   gestation stands in its compressed printed form "158\u201366 days"
#   (see the reader for its expansion to 158-166). The dash in
#   "November\u2013April" may be an em dash in print; it is transcribed
#   with the en dash, as filed.
# - The Gautier-Hion paragraph crosses the pp. 575-576 turn
#   mid-sentence ('Gautier-Hion distinguished between "parasitic"' /
#   'troops, which lived near human settlements ...'), with the
#   p. 576 photo caption standing between the fragments; all three
#   stand in their own blocks at their printed positions.
# - The account contains no separate species list: the single named
#   species is given in prose in the heading block's taxonomy
#   paragraph, which also records that the northern populations are
#   thought to represent a second, unnamed species.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, description, ecology, plate_576,
#                 ecology_576, captives, reproduction, status
#   locator       "Nowak 1999, Miopithecus account, pp. 575-576"
#                 on every row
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
    "PRIMATES; CERCOPITHECIDAE; Genus MIOPITHECUS I. Geoffroy St.-Hilaire, 1842",
    "Talapoin",
    "The single named species, M. talapoin, is found in southwestern Zaire, northwestern Angola, and possibly the Ruwenzori region farther east. Miopithecus also occurs in southern Cameroon, Equatorial Guinea, Gabon, Congo, and possibly the Central African Republic, but the populations in those countries are thought to represent a second, unnamed species (Groves 1989; Lernould 1988; Wolfheim 1983). Miopithecus was listed as a subgenus of Cercopithecus by Dandelot (in Meester and Setzer 1977), Lernould (1988), and a number of other recent authorities, but Groves (1989) tentatively placed it in a subfamily entirely separate from that containing Cercopithecus."
  ), collapse = "\n"),
  description = paste(c(
    "This is the smallest Old World monkey. Head and body length is about 320\u2013450 mm and tail length is 360\u2013525 mm. Napier and Napier (1967) listed weights of 1,230 and 1,280 grams for two males and 745 and 820 grams for two females. The coloration above ranges from greenish gray or greenish black to greenish yellow or greenish buff. The underparts are white or grayish white. The face is naked except for a few blackish hairs on the lips (upper lip sometimes yellow) and nose. The hairs on the cheeks are golden yellow with black tips; a black streak extends from the corner of the eye halfway to the ear, which is also black. The skin around the eyes is sometimes yellowish or orangish. White hairs with black tips in front of the ear radiate from a point like a fan. The top of the head is ochraceous black. The color of the tail varies from grayish black to brownish black above; beneath, it is yellowish or yellowish gray at the base, blending into buff, yellowish black, or black at the tip. The outer side of the limbs is pale or chrome yellow sometimes tinged with red, and the hands and feet are chrome yellow with a buffy or reddish yellow tint. There is considerable color variation among individuals; some are nearly olive, while others have more of a true green tint. The limbs and tail of the talapoin monkey are relatively long, but the hands and feet are short. There is some webbing between the fingers and toes. The facial part of the skull is small, and the cranium is relatively large."
  ), collapse = "\n"),
  ecology = paste(c(
    "Studies by Gautier-Hion (1971, 1973) in Gabon have added considerably to our knowledge of this monkey. All 25 troops observed were centered in inundated rain forest along rivers, and 17 of these troops were located near human settlements. At night the members of each group slept at a communal site in trees along the edge of the water. By day the animals made foraging trips of 1,500\u20132,950 meters, which sometimes took them into secondary growth or even plantations but never more than 450 meters from a river. There were two daily peaks of activity: from early morning to 1030 hours and from 1330 to 1830 hours. The diet was insectivorous and frugivorous. On the average there was one troop along every 4,835 meters of river, and the mean group home range was 1,216 sq meters. Gautier-Hion distinguished between \"parasitic\""
  ), collapse = "\n"),
  plate_576 = paste(c(
    "Talapoin monkey (Miopithecus talapoin), photo from San Diego Zoological Garden."
  ), collapse = "\n"),
  ecology_576 = paste(c(
    "troops, which lived near human settlements and depended in part on cultivated crops, and nonparasitic troops, which were found at a considerable distance from villages. Nonparasitic troops had on average about 66 members and lived at a population density of 30/sq km. Parasitic troops averaged 112 individuals and had a density of 92/sq km. Each group included a number of adult males that acted as leaders during daily movements and as sentinels at night. The adult males of a group were outnumbered by adult females, and the latter, along with their infants and year-old juveniles, formed a definite subgroup, at least during the night. No displays or interaction suggesting group territoriality were observed. Gautier-Hion noted that Miopithecus differed from Cercopithecus in its lower population density, larger troops and lack of territoriality."
  ), collapse = "\n"),
  captives = paste(c(
    "Based on a study of captives, Dixson, Scruton, and Herbert (1975) favored retaining the talapoin in a genus separate from Cercopithecus. Unlike Cercopithecus, the talapoin was found to be able to raise its eyebrows and move its ears during facial expression. Also, talapoins that groomed each other frequently sat or huddled with their tails entwined. Animals adjacent in rank groomed one another far more than was the case in Cercopithecus."
  ), collapse = "\n"),
  reproduction = paste(c(
    "Earlier observations showed that the call of the talapoin is a short, explosive \"k-sss!\" like the splash of a rock in water, and is different from the calls of most guenons. In Gabon, Gautier-Hion (1971, 1973) found that the birth season of any given troop lasted for about two months during the period November\u2013April and that most adult females gave birth to a single young every year. In a study of captive talapoins, Rowell (1977a) determined the mean estrous cycle to be 35 days and gestation to be 158\u201366 days. The newborn were relatively enormous; one female weighing 1,100 grams gave birth to a 230-gram infant. Rowell (1977b) found that females usually were able to conceive at 4.5 years and that males reached sexual maturity 1\u20132 years after the females. One captive talapoin lived for 27 years and 8 months (Jones 1982)."
  ), collapse = "\n"),
  status = paste(c(
    "Miopithecus is on appendix 2 of the CITES, but Lee, Thornback, and Bennett (1988) did not consider it to be threatened. Being so small, it is hardly worth hunting, and its northern population is centered in a region where human habitat disruption has been somewhat less intense than in most of Africa. However, the southern population is more restricted and susceptible to forest disturbance, and recognition of it as a separate species could cause increased conservation concern."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Miopithecus account, pp. 575-576",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Miopithecus_snapshot.csv")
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
