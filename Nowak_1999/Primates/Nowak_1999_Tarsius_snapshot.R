# Nowak_1999_Tarsius_snapshot.R
#
# Snapshot for item Nowak_1999_Tarsius: the genus TARSIUS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 534-537 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Tarsius_pp534-537.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: SEVEN section blocks following the account's
# own structure and printed positions -- "heading" (p. 534: the
# order/family/genus line and author line, the common name, and the
# five-species intro sentence), "plate_535" (the p. 535 photo caption,
# which heads the page before the species list), "species_list"
# (p. 535: the five species lines, the pelengensis / sangirensis note
# and the measurements and description paragraph), "ecology" (p. 535:
# the habitat paragraph, the prey paragraph, the MacKinnon census
# paragraph and the bancanus home-range paragraph, which ends
# mid-word at the page turn with "tar-"), "plate_536" (the p. 536
# photo caption), "ecology_536" (p. 536: the continuation "siers are
# usually found in pairs ..." and the spectrum paragraph, which ends
# mid-sentence at the page turn with "pointed out") and
# "reproduction" (p. 537: the closing paragraph -- the Van Horn and
# Eaton statements, the bancanus gestation and estrous findings, the
# young paragraph, the syrichta longevity record, the status sentences
# and the fossil discussion).
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("85\u2013160 mm",
#   "18\u201327 days"), and the dashes stand as transcribed; the
#   estrus stands in its hyphenated printed form "1- to 3-day".
# - Two breaks cross the pp. 535-536 turn: the bancanus home-range
#   paragraph breaks mid-word ("tar-" / "siers") with the p. 536
#   caption between the fragments, and the spectrum paragraph breaks
#   mid-sentence at the pp. 536-537 turn ("pointed out" / "that
#   earlier investigation ..."). The fragments stand in their own
#   blocks at their printed positions.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, plate_535, species_list, ecology, plate_536,
#                 ecology_536, reproduction
#   locator       "Nowak 1999, Tarsius account, pp. 534-537" on every row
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
    "PRIMATES; Family TARSIIDAE; Genus TARSIUS",
    "Storr, 1780",
    "Tarsiers",
    "The single Recent genus, Tarsius, contains five species (Groves 1976; Musser and Dagosto 1987; Niemitz 1984b; Niemitz et al. 1991; Petter and Petter-Rousseaux 1979):"
  ), collapse = "\n"),
  plate_535 = paste(c(
    "Mindanao tarsier (Tarsius syrichta), photo by Ernest P. Walker. Insets: hand and foot (Tarsius sp.), photo from Proc. Zool. Soc. London; skull (Tarsius sp.), photo by P. F. Wright of specimen in U.S. National Museum of Natural History."
  ), collapse = "\n"),
  species_list = paste(c(
    "T. spectrum, Sulawesi and the nearby islands of Sangihe, Peleng, and Salayar;",
    "T. pumilus, central Sulawesi;",
    "T. dianae, known only from the type locality in central Sulawesi;",
    "T. bancanus, southern Sumatra and the nearby islands of Bangka and Billiton, Borneo and the nearby islands of Karimata and Serasan, possibly Java;",
    "T. syrichta, the islands of Samar, Leyte, Dinagat, Siargao, Bohol, Mindanao, and Basilan in the Philippines.",
    "The forms T. pelengensis, of Peleng Island, and T. sangirensis, of Sangihe Island are sometimes regarded as species distinct from T. spectrum, but they were not regarded as such by Corbet and Hill (1992), Flannery (1995), or Groves (in Wilson and Reeder 1993).",
    "Head and body length is 85\u2013160 mm, tail length is 135\u2013275 mm, and adult weight is 80\u2013165 grams. The individual hairs have a wavy, silky texture, and certain parts of the body are sparsely haired. The coloration above ranges from buff or grayish brown to dark brown, and the underparts are buff, grayish, or slate. The tail is naked except for a few short hairs on the tip. The very large eyes are the most outstanding structural feature, the diameter of the eyeball being approximately 16 mm. The head is round with a reduced muzzle, and the neck is short. The ears are thin, membranous, and nearly naked. Members of this genus differ from all lemurs in that the nasal region is clothed with short hairs to the margins of the nostrils and there is a narrow strip of naked skin around the nostrils. Lemurs have a moist muzzle with a central prolongation dividing the upper lip. The forelimbs of Tarsius are short, but the hind limbs are greatly elongated\u2014the name \"tarsier\" refers to the elongated tarsal, or ankle, region. The digits are long and tipped with rounded pads that enable the animal to grip almost any surface. The thumb is not truly opposable, but the first toe is well developed and widely opposable. Except for the second and third toes, which have clawlike nails used in grooming, the digits have flattened nails. The dental formula is: (i 2/1, c 1/1, pm 3/3, m 3/3) \u00d7 2 = 34. The upper incisors are large and pointed and the lower incisors point upward, not forward. The upper canines are relatively small. The cheek teeth are adapted for a diet of insects. The orbits of the skull are directed forward."
  ), collapse = "\n"),
  ecology = paste(c(
    "Tarsiers seem to prefer secondary forest, scrub, and clearings with thick vegetation, but they have also been found in primary forest and mangroves (IUCN 1978). They are nocturnal or crepuscular and mainly arboreal. They spend the day sleeping in dense vegetation on a vertical branch or, rarely, in a hollow tree. They are not believed to build nests. When clinging to an upright branch they rigidly apply their tail as a support, and when they are asleep the head may drop downward between the shoulders. If disturbed while resting, a tarsier moves up or down its support and faces the suspected enemy. Its mouth may be opened and the teeth bared at the same time. A tarsier can rotate its head nearly 360\u00b0, giving the animal an extremely wide field of vision. Tarsiers are notable acrobats in trees and shrubs, making quick leaps of several meters with no apparent effort. MacKinnon and MacKinnon (1980) reported an average leap of 1.4 meters and a maximum leap of 5\u20136 meters for T. spectrum. The tail trails behind as they leap from one support to another. Their movements are much like those of a tree frog, except that in Tarsius grasping is also involved. On any flat surface they also leap froglike, with their tail arched over their back, but they can walk on all fours with the tail hanging down. Their leaps on the ground are 1,200\u20131,700 mm long and up to 600 mm high. The ears of tarsiers are in almost constant motion during the waking period, being furled or crinkled frequently.",
    "Tarsiers prey mainly on insects and readily accept small lizards and crustaceans, such as shrimps, in captivity. A tarsier watches its moving prey, adjusts its position and focus, then suddenly leaps forward and seizes the prey with both hands. The prey is chewed with side-to-side movements of the jaw while the tarsier sits upright on its hindquarters. These primates drink water by lapping.",
    "MacKinnon (1986) estimated that 9,912,500 individual T. bancanus occupied 198,250 sq km of suitable remaining habitat in Indonesia, at an average density of 50/sq km, and that 14,146,000 T. spectrum occupied 70,730 sq km at a density of 200/sq km. However, such figures may not account for widely varying habitat conditions and human disturbances and thus could be highly excessive.",
    "Niemitz (1977) reported that the home range for the T. bancanus group he studied in Sarawak was 1\u20132 ha. Fogden (1974), also working in Borneo, found home range to be 2\u20133 ha., larger for males than for females. Individuals seem to have their own home ranges, which are marked by urine and the scent of various glands. T. bancanus may be territorial, but this is not clear because of observations that a group shares its range with another. Despite reports that tar-"
  ), collapse = "\n"),
  plate_536 = paste(c(
    "Tarsier (Tarsius syrichta), photo by Bernhard Grzimek."
  ), collapse = "\n"),
  ecology_536 = paste(c(
    "siers are usually found in pairs, Fogden saw two together only eight times during his study. He recorded immature males mainly in primary forest, which is not considered good habitat, and suggested that these young animals were forced to disperse into marginal areas on attaining independence. Females, however, established ranges near those of their parents. T. syrichta is usually seen in male-female pairs (IUCN 1978). Wright et al. (1987) reported maintaining captive T. bancanus in male-female pairs and T. syrichta in pairs or in groups of one male with two or three females.",
    "In studies on northern Sulawesi, MacKinnon and MacKinnon (1980) found T. spectrum to occupy a wider range of habitats than that reported for T. bancanus. Family groups occupied an average home range of approximately 1 ha. and regularly slept together at the same sites each day. They were territorial, actively chasing others out of their range and marking the area by rubbing branches with urine and epigastric glands. Vocalizations included loud shrieks during territorial battles and loud duets, with the male and female of a pair having separate parts. Pairs formed a close and stable bond and were seen to remain together for more than 15 months. Young females remained with their parents until adulthood, whereas young males departed as juveniles. One group had 3 males and 3 females but appeared to be splitting up. There were two breeding seasons 6 months apart, at the beginning and the end of the rainy season. Births occurred in May and November\u2013December. The precocious young could travel with the group at 23 days and hunt alone at 26 days. Fogden (1974) reported that T. bancanus has a sharply defined breeding season, with mating October\u2013December and births January\u2013March. Van Horn and Eaton (1979), however, questioned Fogden's data and pointed out"
  ), collapse = "\n"),
  reproduction = paste(c(
    "that earlier investigation had found pregnant females in every month of the year on Bangka Island. These authorities also cited studies indicating that litter size in this genus is one and that the estrous cycle is about 25\u201328 days in T. syrichta, but they questioned a report that the gestation period in a specimen of T. syrichta lasted 6 months. Subsequent studies, however, have shown that gestation in T. bancanus is 178 days, an unusually long period for such a small mammal, and that the estrous cycle in this species is 18\u201327 days, with a 1- to 3-day estrus (Izard, Wright, and Simons 1985; Wright, Izard, and Simons 1986). The young is born in a fairly well-developed state\u2014well furred, its eyes open, and capable of climbing and making short hops on a level surface. It is unable to leap until 1 month old. The weight at birth is approximately 20\u201331 grams. The young usually clings to its mother's abdomen but sometimes is carried in her mouth. It begins to capture prey at 42 days and is weaned shortly thereafter (Wright et al. 1987). Fogden (1974) stated that adult weight was attained at 15\u201318 months. A captive specimen of T. syrichta lived for 13 years and 5 months (Jones 1982). T. syrichta is classified as threatened by the USDI and as conservation dependent by the IUCN. All species are on appendix 2 of the CITES. Tarsiers are jeopardized by destruction of forest habitat and capture by people (Wolfheim 1983). Simons and Bown (1985) tentatively assigned fossils from the Oligocene of Egypt to the Tarsiidae, and Ginsburg and Mein (1987) described the species Tarsius thailandica from the lower Miocene of northwestern Thailand. Otherwise, fossils referable to this family have not been found, but Omomyidae, a related family of the infraorder Tarsii (or Tarsiiformes), has a geological range of early Eocene to late Oligocene in North America and from early Eocene to early Oligocene in Eurasia. This diverse group contains about 30 known genera, and there is increasing evidence that Tarsius is a living descendant (Beard and Wang 1991; Gingerich 1984)."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Tarsius account, pp. 534-537",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Tarsius_snapshot.csv")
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
