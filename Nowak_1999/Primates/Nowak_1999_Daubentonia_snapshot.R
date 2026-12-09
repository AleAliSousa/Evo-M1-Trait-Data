# Nowak_1999_Daubentonia_snapshot.R
#
# Snapshot for item Nowak_1999_Daubentonia: the genus DAUBENTONIA
# account in Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press, printed pp. 532-534
# (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Daubentonia_pp532-534.md and this
# script embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: THIRTEEN section blocks following the
# account's own structure and printed positions -- "heading" (p. 532:
# the order/family/genus line with the author line, and the common
# name), "taxonomy" (p. 532: the two-species lead-in, the two species
# with their distributions, and the Groves robusta paragraph),
# "description" (p. 532: the measurements and pelage paragraph),
# "plate_532" (the p. 532 photo caption), "plate_533" (the p. 533
# photo caption), "anatomy" (p. 533: the head, digits and mammae
# paragraph), "dentition" (p. 533: the teeth paragraph), "ecology"
# (p. 533: the nesting and movement paragraph, carrying the 5-ha.
# home range of two animals), "feeding" (p. 533: the Nosy Mangabe
# paragraph's first fragment, through "... powerful incisors and
# inserts its" at the foot of the page), "plate_534" (the p. 534
# photo caption, printed between the fragments and identical in
# wording to the p. 532 caption), "feeding_534" (p. 534: the
# paragraph's continuation, from "third finger to crush and extract
# the larvae ..." through the Winn coconut sentence),
# "reproduction" (p. 534: the social, home-range and breeding
# paragraph, carrying the Petter and Petter and Sterling home ranges
# and the estrus, litter, gestation, birth-weight, weaning and
# longevity matter) and "status" (p. 534: the closing paragraph, from
# "D. robusta apparently disappeared ..." to the end of the account).
# The feeding paragraph is one printed paragraph split across the
# pp. 533-534 page turn with the plate_534 caption between its
# fragments; the fragments stand at their printed positions, so no
# token is gained or lost (the Cheirogaleus / Arctocebus
# split-paragraph precedents).
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("360\u2013440 mm",
#   "500\u2013600 mm", "2\u20133 kg", "10\u201315 meters",
#   "800\u20134,400 meters", "900\u20131,000 meters",
#   "1,000\u201310,000 individuals"), and the dashes stand as
#   transcribed.
# - One printed sentence is anomalous as printed and stands exactly:
#   "extracting juice and pulp with (Hladik 1979; J.-J. Petter 1977;
#   Petter and Petter 1967)" -- the clause ends at "with", before the
#   citation, with no object printed after it.
# - The account recognises two species, D. madagascariensis and
#   D. robusta; robusta is known only by subfossil remains and its
#   only size statement is "about 30 percent larger" -- no absolute
#   figure is printed for it.
# - The account begins in the right-hand column of p. 532 and ends in
#   the right-hand column of p. 534; the following genus is TARSIUS.
#   No word or number in the account needed to be marked [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description, plate_532,
#                 plate_533, anatomy, dentition, ecology, feeding,
#                 plate_534, feeding_534, reproduction, status
#   locator       "Nowak 1999, Daubentonia account, pp. 532-534" on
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
    "PRIMATES; Family DAUBENTONIIDAE; Genus DAUBENTONIA E. Geoffroy St.-Hilaire, 1795",
    "Aye-ayes"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "The single genus, Daubentonia, contains two species (Harcourt and Thornback 1990; MacPhee and Raholimavo 1988; Petter and Petter in Meester and Setzer 1977; Tattersall 1982):",
    "D. madagascariensis, formerly found in much of eastern, northern, and west-central Madagascar;",
    "D. robusta, known only by subfossil remains found in southwestern Madagascar.",
    "Groves (in Wilson and Reeder 1993) listed robusta as a synonym of D. madagascariensis but noted that it may be a distinct species."
  ), collapse = "\n"),
  description = paste(c(
    "In D. madagascariensis head and body length is 360\u2013440 mm, tail length is 500\u2013600 mm, and weight is about 2\u20133 kg. D. robusta, which is known only from postcranial material and a few teeth, is thought to have been about 30 percent larger. The pelage is coarse and straight, and the bushy tail has hairs up to 100 mm long. The coloration is dark brown to black, the pale bases of the individual hairs showing through to some extent. The nose, cheeks, chin, throat, and spots over the eyes are yellowish white. The hands and feet are black."
  ), collapse = "\n"),
  plate_532 = paste(c(
    "Aye-aye (Daubentonia madagascariensis), photo by David Haring."
  ), collapse = "\n"),
  plate_533 = paste(c(
    "Aye-aye (Daubentonia madagascariensis), from Bull. Acad. Malgache. Insets: right hand and left foot photos from Zoologie de Madagascar, G. Grandidier and G. Petit; photo (right) by Jean-Jacques Petter."
  ), collapse = "\n"),
  anatomy = paste(c(
    "D. madagascariensis has a rounded head with a short face, large eyes, and large, naked, membranous ears. The body and limbs are slender. The fingers are long and narrow, the third finger extremely so. The thumb is flexible but not truly opposable; however, the first toe is opposable. All the digits have pointed, clawlike nails, except the first toe, which has a flat nail. Females have two mammae located abdominally, and males have a penis bone."
  ), collapse = "\n"),
  dentition = paste(c(
    "The incisors are large, curved, and similar to those in rodents, that is, chisel-like with enamel on only the front surface and ever growing. Canines are absent in the permanent dentition but present in the deciduous dentition. In the adult there is a large space between the incisors and the premolars. The modified cheek teeth have flattened crowns with indistinct cusps. The formula for the permanent dentition is: (i 1/1, c 0/0, pm 1/0, m 3/3) \u00d7 2 = 18. The skull resembles that of a squirrel, but primate features are prevalent (see also above account of the order Primates)."
  ), collapse = "\n"),
  ecology = paste(c(
    "The modern aye-aye lives mostly in forests but appears to be adaptable, having been found in secondary growth, mangroves, bamboo thickets, and cultivated areas, particularly coconut groves; it may, however, depend on large trees for nesting (Harcourt and Thornback 1990). It is arboreal and nocturnal. During the day it sleeps in a nest constructed amidst dense foliage in a strong fork of a large tree, about 10\u201315 meters above the ground. The nest, about 50 cm in diameter, probably requires 24 hours to build and is very complex. Made of twigs or interlaced leaves, it is closed at the top and has a lateral opening; the bottom is covered by a layer of shredded leaves. The 5-ha. home range of two animals contained 20 such nests. Each nest was used for several days in succession. The aye-aye leaves its nest at nightfall to forage and returns at first light. Its locomotion through the branches is much like that of a lemur, but it is less adept in horizontal movements. Vertical climbing is by rapid successive leaps. It frequently descends to the ground and can make long trips there (J.-J. Petter 1977; Petter and Petter 1967). When moving about, it carries its tail in a curve. Occasionally the aye-aye, like a loris, will suspend itself by its hind feet, using its hands for feeding or cleaning. In the latter operation it uses the long third finger in combing, scratching, and cleansing; the other fingers are flexed during this performance."
  ), collapse = "\n"),
  feeding = paste(c(
    "On Nosy Mangabe Island, Sterling (1993) found individuals to move about 800\u20134,400 meters per night. The main foods there were seeds from the fruit of Canarium, cankerous growths on Intsia, nectar from Ravenala, and larvae from several families of insects. The aye-aye apparently listens carefully for the sound of larvae in decaying wood and often taps the surface of the wood with its long third finger. Smelling may also be involved in finding the larvae. Erickson (1991, 1994) found that the tapping serves to locate the galleries made by larvae, as well as adult ants and termites, within the wood. The aye-aye also usually can determine which cavities are actually occupied by prey. This capability could result from a combination of perceptual factors, including a cutaneous sense in the third finger and an echolocation system involving triangulation of the large ears of the aye-aye and the tones emitted in response to the tapping. When the prey is located, the aye-aye bites through the wood with its powerful incisors and inserts its"
  ), collapse = "\n"),
  plate_534 = paste(c(
    "Aye-aye (Daubentonia madagascariensis), photo by David Haring."
  ), collapse = "\n"),
  feeding_534 = paste(c(
    "third finger to crush and extract the larvae. The aye-aye also eats coconuts, gnawing a hole with its incisors and extracting juice and pulp with (Hladik 1979; J.-J. Petter 1977; Petter and Petter 1967). Before biting into a coconut it may tap its surface with its finger, perhaps to evaluate its milk content (Winn 1989)."
  ), collapse = "\n"),
  reproduction = paste(c(
    "The aye-aye appears to be basically solitary, but six captive adults kept in the same cage did not show signs of aggression (J.-J. Petter 1977). Animals in a captive colony at Jersey Wildlife Preservation Trust are kept in separate cages except when mixed for breeding purposes (Carroll and Beattie 1993). Some observations of captive animals suggest that females may be dominant over males (Rendall 1993). An adult female and a male not fully grown shared a home range of about 5 ha. (Petter and Petter 1967). A male, a female, and a juvenile ranged over an area about 5 km long (Hladik 1979). In a radio-tracking study on Nosy Mangabe Island, Sterling (1993) found home range size for two males to be 126 ha. and 215 ha. and that for two females to be 32 ha. and 40 ha. Male ranges overlapped greatly with one another and with those of several females, but female ranges were well separated from one another. Social interaction varied, with some animals avoiding one another but others forming foraging units consisting of two or three males or of a male and a female. Adults slept separately, though observations elsewhere indicate that two males sometimes share a nest. Reproductive activity was asynchronous and evidently occurred throughout the year. During a three-day period of estrus a female called repetitively and was subsequently surrounded by up to three males. According to J.-J. Petter (1977), several vocalizations have been distinguished, including the sounds \"rontsit\" for alarm or danger and \"creee\" possibly as a contact signal. Both sexes frequently mark with urine. Reproduction in any one female may occur only once every two or three years, apparently there is a single young, which is raised in a nest. A captured 1-year-old male and 2-year-old female were still with their mother and did not appear sexually mature. Limited observations in the wild suggest that breeding may occur through much of the year (Sterling 1993). Beattie et al. (1992) reported that a female, apparently already pregnant when captured, gave birth at the Duke University Primate Center in April. The first fully captive-bred aye-aye was born at the Jersey Wildlife Preservation Trust in August after a gestation period of 158 days; it weighed about 140 grams. Another infant, subsequently born at Duke after a gestation period of 172 days, weighed only 103 grams. According to Winn (1989), a young male at Paris Zoo was weaned at 7 months of age but still had not reached adult size by about 3 years. Although captive specimens are rare, one lived for 23 years and 3 months (Jones 1982)."
  ), collapse = "\n"),
  status = paste(c(
    "D. robusta apparently disappeared less than 1,000 years ago (J.-J. Petter 1977). As with other large Malagasy prosimians, its extinction was probably brought on by human agency. Specimens of its teeth, evidently modified by people for ornamental purposes, have been recovered (MacPhee and Raholimavo 1988). D. madagascariensis still survives but is designated as endangered by IUCN and the USDI and is on appendix 1 of CITES. It has declined mainly through cutting of large forest trees upon which it depends. It also is killed on sight by villagers, who believe it to be a harbinger of misfortune. Based on its rarity and systematic uniqueness, Mittermeier et al. (1986) considered its survival to be one of the highest primate conservation priorities, if not the highest, in the world. At that time only a few scattered individuals were thought to remain on the northeastern and possibly northwestern coasts of Madagascar. A number of animals also had been captured alive in 1967 and released on Nosy Mangabe Island, off northeastern Madagascar, which is a protected reserve, and evidently a population became established there (Constable et al. 1985). Subsequently, considerable attention was devoted to locating and investigating the aye-aye. In 1985 a small population was discovered in a rainforest about 900\u20131,000 meters above sea level in east-central Madagascar (Ganzhorn and Rabesoa 1986). Several were observed and captured in the northeast in 1986 (Albignac 1987). In 1991 another population was discovered in the northwest, east of Narinda Bay (Simons 1993). Mittermeier et al. (1994) thought the many new sightings over a large region to be an incredible turn of events since it had been feared to be on the verge of extinction; nonetheless, they cautioned that the species remained rare and of much conservation concern. Only 1,000\u201310,000 individuals are estimated to survive in the wild (Mittermeier et al. 1992). There also are 17 in captivity, 3 of which were born in that state (Olney, Ellis, Fisken 1994)."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Daubentonia account, pp. 532-534",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Daubentonia_snapshot.csv")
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
