# Nowak_1999_Erythrocebus_snapshot.R
#
# Snapshot for item Nowak_1999_Erythrocebus: the genus ERYTHROCEBUS
# account in Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press, printed pp. 570-571
# (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Erythrocebus_pp570-571.md and this
# script embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: TEN section blocks following the account's
# own structure and printed positions -- "heading" (p. 570: the
# order/family/genus line with the author line, and the common name),
# "taxonomy" (p. 570: the single-species paragraph, with the
# subgenus-of-Cercopithecus discussion), "description" (p. 570: the
# measurements and morphology paragraph), "ecology" (p. 570: the Hall
# habitat and behaviour paragraph), "home_range" (p. 570: the diet
# paragraph, closing with the Hall and Chism and Rowell home-range
# statements), "social" (p. 570: the long group-size and
# social-structure paragraph), "reproduction_570" (p. 570: the
# reproduction paragraph's first fragment, ending mid-sentence at the
# page turn, "... and that males"), "plate_571" (the p. 571 photo
# caption, printed between the fragments), "reproduction_571"
# (p. 571: the paragraph's continuation, from "reach sexual maturity
# 1-2 years later ..." through the Jones longevity record and the
# pyrrhonotus lore) and "status" (p. 571: the closing paragraph). The
# reproduction paragraph is one printed paragraph split across the
# pp. 570-571 page turn with the plate_571 caption between its
# fragments; the fragments stand at their printed positions, so no
# token is gained or lost (the Arctocebus / Brachyteles
# split-paragraph precedents).
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("600\u2013875 mm",
#   "500\u2013750 mm", "7\u201313 kg", "4\u20137 kg", "2\u20133",
#   "7\u201334", "1\u20132 years", "November\u2013January"), and the
#   dashes stand as transcribed.
# - The account begins mid-page on p. 570, after the Cercopithecidae
#   family introduction, and ends in the left-hand column of p. 571;
#   the following genus is CHLOROCEBUS. No word or number in the
#   account needed to be marked [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description, ecology,
#                 home_range, social, reproduction_570, plate_571,
#                 reproduction_571, status
#   locator       "Nowak 1999, Erythrocebus account, pp. 570-571" on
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
    "PRIMATES; CERCOPITHECIDAE; Genus ERYTHROCEBUS Trouessart, 1897",
    "Patas Monkey, or Red Guenon"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "The single species, E. patas, inhabits open country from Senegal to Ethiopia and south to Tanzania. Dandelot (in Meester and Setzer 1977) and Lernould (1988), among others, treated Erythrocebus as a subgenus of Cercopithecus, but Groves (1989), Hershkovitz (1977), Napier and Napier (1985), and Thorington and Groves (1970) regarded it as a separate genus."
  ), collapse = "\n"),
  description = paste(c(
    "Head and body length is 600\u2013875 mm and tail length is 500\u2013750 mm. The adult males, weighing about 7\u201313 kg, are usually much larger than the females, which weigh about 4\u20137 kg. On the adult males the hairs on the nape and shoulders may be long and manelike, and there is a mustache of white hairs, along with whiskers that are white. The upper parts are reddish mixed with gray and the underparts are whitish, grayish, buff, pink, orange, or rufous. The thighs are often whitish, and the tail is dark above and light below. There may be a light forehead band and a dark dorsal stripe. The young are almost entirely red. The long limbs of patas monkeys are about equal length. The digits are considerably reduced, but the more proximal bones of the feet are elongated (Kingdon 1988). According to Groves (1989), the limb specializations and unusual red coloration of Erythrocebus set it apart from Cercopithecus. The latter also is distinguished from Erythrocebus, as well as Chlorocebus (see account thereof), by various cranial characters."
  ), collapse = "\n"),
  ecology = paste(c(
    "Much of what is known about the natural history of this genus has resulted from Hall's studies (1967, 1968) in Uganda. The patas monkey occupies grass and woodland savannahs and avoids the more densely treed areas within its range. It is diurnal and largely terrestrial. It can climb trees when alarmed but usually relies on its speed on the ground to escape from danger. Perhaps the fastest of all primates, it has been timed running at about 55 km/hr. During a 10- to 12-hour day a group travels from as little as 500 meters, when food is abundant, to as much as 12,000 meters, when resources are scarce. During the 2\u20133 hottest hours of the day the animals rest in a large shade tree. At night each individual goes up a separate tree to sleep, except that females retain their infants at this time. A group may be spread over an area of 250,000 sq meters at night and thus be protected from severe loss to predators."
  ), collapse = "\n"),
  home_range = paste(c(
    "The bulk of the diet consists of grasses, berries, fruits, beans, and seeds, occasionally supplemented by mushrooms, ants, grasshoppers, lizards, and birds' eggs. In the 311,200-ha. area studied by Hall there were 110 patas. Each group was found to occupy an extensive home range, that of one troop of 31 animals being 51.8 sq km. There is no core area, and almost any part of the range may be used at night for sleeping. Chism and Rowell (1988) reported that two groups used home ranges of 23.4 and 32.0 sq km."
  ), collapse = "\n"),
  social = paste(c(
    "Hall observed group size to average 15 and to range from 9 to 31 individuals. Each heterosexual group included only 1 adult male and 2\u20138 adult females. Isolated adult males and one group of 4 males were also seen. Presumably, the dominant male of a heterosexual group drives the other males out. In a study in Cameroon that in most respects confirmed Hall's findings, Struhsaker and Gartlan (1970) found mean group size to be 21 (7\u201334) patas. Although typically there was a single adult male per heterosexual group, one troop apparently had 2 adult males, and several all-male groups were also seen. In Kenya, Harding and Olson (1986) found as many as 10 males to enter a group of 74 individuals during the mating period and to mate with the females, thus suggesting that the patas monkey's social structure is more variable than previously thought. Perhaps the situation can be explained by the work of Chism and Rowell (1988), also in Kenya, who found the patas population to consist of both heterosexual groups, usually with 1 or a few adult males and numerous females, and of other males that lived alone or in all-male associations. These other males appeared to have large home ranges that overlapped those of several heterosexual groups. Males frequently moved between their own associations and the heterosexual groups, their presence in the latter coinciding with the mating season. Whereas Hall found spacing mechanisms to be such that intergroup encounters were rare, Struhsaker and Gartlan reported much contact and agonistic behavior between groups concentrated around water holes at the peak of the dry season. Perhaps such concentrations are responsible for earlier reports of groups comprising as many as 200 individuals. Chism and Rowell also found aggressive interaction between heterosexual groups and observed females and juveniles to be the chief antagonists. According to Hall, however, the adult male is the guardian of the group. He is constantly watchful and often moves several hundred meters away from the group to survey a new feeding area or check for danger. Since he is often away, the adult females establish their own hierarchy to assure group order, and one or more of the females may lead routine movement. Chism and Rowell found that adult females usually initiate group movement, determine the daily route, and select sleeping sites; they maintain contact with a \"moo\" vocalization. Though usually silent, the male may bark upon encountering another patas group or create a noise to distract a predator. Laboratory investigation has shown that Erythrocebus has many vocalizations but that most are muted and can be heard by humans only within 100 meters."
  ), collapse = "\n"),
  reproduction_570 = paste(c(
    "The birth season apparently is restricted to November\u2013January in Cameroon and to around February in Uganda. In Kenya the reproductive period also is limited, with mating occurring from June to September (Harding and Olson 1986) and most young being born in December and January (Chism and Rowell 1988). Studies of captives indicate that the estrous cycle averages about 33 days, estrus 13.5 days, gestation 167 days, and interbirth interval 384 days (Loy 1981). There is normally a single young. In a study of captives, Rowell (1977b) determined that females can first conceive at 2.5 years and that males"
  ), collapse = "\n"),
  plate_571 = paste(c(
    "Patas monkeys (Erythrocebus patas): A. Photo by Ernest P. Walker. B. Photo from U.S. National Zoological Park."
  ), collapse = "\n"),
  reproduction_571 = paste(c(
    "reach sexual maturity 1\u20132 years later. Record longevity is 23 years and 11 months (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995). The subspecies pyrrhonotus of Nubia and Somaliland, known as the Nisnas, was probably the Cebus of the ancients, which is pictured so frequently on their monuments and which was described by Aelian as being of a bright flame color with white whiskers and underparts. The Teso natives formerly thought that the flesh of the monkey would cure leprosy."
  ), collapse = "\n"),
  status = paste(c(
    "Erythrocebus sometimes is destructive to crops. For that reason and for its meat, it often is hunted by people. Its habitat is being reduced in some areas by heavy cattle grazing and conversion of the savannahs to farmland (Wolfheim 1983). Although it is not dependent on large trees, it does require some woodland and will disappear from an area if such habitat is lost (Chism and Rowell 1988)."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Erythrocebus account, pp. 570-571",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Erythrocebus_snapshot.csv")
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
