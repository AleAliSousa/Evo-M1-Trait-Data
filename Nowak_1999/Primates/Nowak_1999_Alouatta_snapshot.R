# Nowak_1999_Alouatta_snapshot.R
#
# Snapshot for item Nowak_1999_Alouatta: the genus ALOUATTA account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 542-545 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Alouatta_pp542-545.md and this script
# embeds it verbatim. Words hyphenated across line breaks were joined
# by the transcriber, except where a word is split across a page turn
# (see below). Running heads are not part of the blocks.
#
# Layout of this snapshot: FIVE section blocks following the account's
# own paragraph structure -- "heading" (p. 542: the order/family line,
# the genus heading, the common name, the nine-species list, and the
# systematics sentence that ends with the fragment "Howlers are among
# the largest of New World monkeys:"), "description" (p. 543: the
# measurements and form paragraph that completes that sentence),
# "ecology" (pp. 543-544: the habitat and diet paragraph that breaks
# off mid-word at the foot of p. 543, the p. 544 photo caption at its
# printed position, the density and home-range paragraph that
# completes it, the social-structure paragraph, and the calls
# paragraph), "reproduction" (p. 545: the breeding paragraph) and
# "status" (p. 545: the USDI / IUCN paragraph).
#
# Printed forms kept exactly as printed:
# - Ranges in this account are printed with en dashes ("559\u2013915 mm",
#   "3.88\u20137.44 ha", "12\u201330/sq km"), and the en dashes stand as
#   printed; comma thousands separators ("1,040/sq km",
#   "207\u20131,261 meters") likewise.
# - The palliata gestation is printed in DESCENDING order,
#   "180\u201394 days" (Eisenberg 1977); it stands as printed and is
#   never reordered or corrected (see the reader).
# - One sentence breaks across the pp. 543-544 page turn mid-word:
#   the habitat paragraph ends p. 543 with "...had a den-" and
#   resumes on p. 544 with "sity of 130/sq km...", with the photo
#   caption between them. The fragments stand at their printed
#   positions within the ecology block, the caption between them.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, description, ecology, reproduction, status
#   locator       "Nowak 1999, Alouatta account, pp. 542-545" on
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
    "PRIMATES; CEBIDAE;",
    "Genus ALOUATTA",
    "Lac\u00e9p\u00e8de, 1799",
    "Howler Monkeys",
    "There are nine species (Cabrera 1957; Froehlich and Froehlich 1987; E. R. Hall 1981; Hershkovitz 1972; Horwich 1983; Rylands, Mittermeier, and Luna 1995; Wolfheim 1983):",
    "A. palliata, southern Mexico to northwest coast of South America, possibly as far south as Peru;",
    "A. coibensis, Azuero Peninsula and Coiba Island of Panama;",
    "A. pigra, Yucatan, Guatemala, Belize;",
    "A. seniculus, Colombia, Venezuela, Guianas, eastern Ecuador, northeastern Peru, Amazonian Brazil, Bolivia;",
    "A. arctoidea, northern Colombia and Venezuela;",
    "A. sara, southeastern Bolivia;",
    "A. belzebul, Amazonian Brazil and adjacent regions;",
    "A. fusca, Bolivia, eastern Brazil, extreme northeastern Argentina;",
    "A. caraya, eastern Bolivia, southern Brazil, Paraguay, northern Argentina.",
    "Groves (in Wilson and Reeder 1993) included A. arctoidea in A. seniculus. Howlers are among the largest of New World monkeys:"
  ), collapse = "\n"),
  description = paste(c(
    "head and body length is 559\u2013915 mm, tail length is 585\u2013915 mm, adult weight generally ranges from 4 to 10 kg. Data compiled by Peres (1994) indicate that males are substantially larger than females and that those of A. pigra weigh up to 11.6 kg. The hair is coarse, in some species it is long on the head and shoulders; the face is naked. Coloration is of three types\u2014yellowish brown, deep reddish brown, and black\u2014but there is considerable age and individual variation. Males are generally larger than females, and sometimes the sexes are dichromatic (Crockett and Eisenberg 1987). In A. caraya males average 6.7 kg and are all black, and females average 4.4 kg and are yellow-brown (Thorington, Ruiz, and Eisenberg 1984). The angle of the lower jaw and the hyoid bone are both greatly enlarged, making it possible for the animal to produce such a remarkable voice. The lower jaw and neck are quite large, which, with other characteristics, such as the low facial angle, gives the animals a forbidding expression. The legs are shorter and stouter than those of spider monkeys (Ateles). The strongly prehensile tail is naked on the underside for the terminal third. The tail is so powerful that an animal may jump from a limb but check its flight by not releasing its tail hold. Also, if a monkey falls, it can keep from hitting the ground by grabbing onto a limb with its tail."
  ), collapse = "\n"),
  ecology = paste(c(
    "Howlers are arboreal, mainly diurnal forest dwellers. Mittermeier and Coimbra-Filho (1977) reported that A. seniculus inhabits cloud forest, rainforest, secondary forest, and mangroves. Hernandez-Camacho and Cooper (1976) stated that A. seniculus is an able swimmer. Freese (1976) observed that A. palliata prefers primary forest and usually avoids scrub forest. According to Carpenter (1965), the daily pattern of A. palliata on Barro Colorado Island in the Panama Canal Zone is as follows: a bout of roaring at dawn, rest, feeding in the immediate vicinity of the sleeping area, moving out to food trees in the midmorning, active feeding, rest till midafternoon, and then movement, with simultaneous vocalization, to the night lodging trees. C. C. Smith (1977) found that adults on Barro Colorado Island rested for 74 percent of the day and all of the night, fed for most of the remaining time, and used only 4 percent of their time for social activity. Glander (1978) reported a daily movement of 207\u20131,261 meters for A. palliata. Other reported day ranges for Alouatta average 123\u2013706 meters (Crockett and Eisenberg 1987). The diet of Alouatta is varied but consists mainly of leaves, fruits, and other vegetable matter (Hernandez-Camacho and Cooper 1976; C. C. Smith 1977). According to Mittermeier and Coimbra-Filho (1977), this genus eats more leaves than does any other New World monkey. Crockett and Eisenberg (1987), however, suggested that Alouatta should be labeled a folivore-frugivore rather than simply a folivore. In Venezuela, Sekulic (1982a) found that the abundance of fig trees was a principal determinant of group size for A. seniculus, with smaller groups being maintained when fewer figs were available. Four groups moved an average of 340\u2013445 meters per day and slept in the tallest available trees at night. Population density in the area was more than 115/sq km, and yearly home range was 3.88\u20137.44 ha. Territoriality was not evident, with ranges overlapping by 32\u201363 percent. Groups contained an average of 8.9 (4\u201317) individuals, including 1\u20133 adult males and 2\u20134 adult females. Young of both sexes dispersed from their natal groups. Klein and Klein (1976) reported population densities of about 12\u201330/sq km for A. seniculus and 12\u201315/sq km for A. belzebul in La Macarena National Park in Colombia. Thorington, Ruiz, and Eisenberg (1984) determined that a population of A. caraya in northern Argentina had a den-",
    "Howler monkey (Alouatta palliata), photo from New York Zoological Society.",
    "sity of 130/sq km and troop sizes of 3\u201319; groups included 1\u20133 adult males and 2\u20137 adult females. Baldwin and Baldwin (1976) reported a density of 1,040/sq km for A. palliata in southwestern Panama and noted that this figure was 12\u201321 times greater than densities found earlier on Barro Colorado Island. Crockett and Eisenberg (1987), however, pointed out that this figure was based on a relatively brief and unnatural situation and that other reported densities include 16\u201390/sq km for A. palliata, 8\u201322/sq km for A. pigra, 15\u2013118/sq km for A. seniculus. Group home ranges determined in Baldwin and Baldwin's study were 3.2\u20136.9 ha.; Crockett and Eisenberg cited other reported ranges of 10\u201360 ha. for A. palliata, 11\u2013125 ha. for A. pigra, 4\u201325 ha. for A. seniculus. In another investigation of A. palliata, Neville et al. (1976) found home ranges of 4.89\u201376.00 ha. Izawa (1976) reported that one group of A. seniculus used a nomadic range of 3\u20134 sq km. He also observed that group size averaged 5.4 and that there appeared to be 1 dominant male in the group. Various other reports indicate an overall range of 2\u201315 individuals in groups of A. seniculus, with 4\u20137 being most common (Hernandez-Camacho and Cooper 1976; Izawa 1976; Klein and Klein 1976; Mittermeier and Coimbra-Filho 1977; Neville et al. 1976; Vessey, Mortenson, and Muckenhirn 1978).",
    "There have been a number of studies of the social structure of A. palliata (Baldwin and Baldwin 1972, 1976; Carpenter 1965; Freese 1976; Heltne, Turner, and Scott 1976; Mittermeier 1973; Mittermeier and Coimbra-Filho 1977; C. C. Smith 1977). Group size in this species varies from 2 to 45, there generally being about 10\u201320 individuals. Each group contains about 2\u20134 adult males and 5\u201310 adult females. The males have a dominance hierarchy and appear to act in concert during travel and vocal battles with other groups. Females seem to maintain a peaceful relationship among themselves. A few males live alone but not in complete isolation. Groups generally are closed units, but sometimes they split up and new groups are formed. Occasionally several groups join in an aggregation of 38\u201365 animals. Most troops have little or no area of exclusive use, but they do defend the place where they happen to be at a given time. The dawn chorus of loud calls seems to function as a means of preventing direct contact between groups. New studies (Crockett and Eisenberg 1987) indicate that although troops of A. palliata have several adult males, other species of Alouatta usually have only 1\u20132 adult males and 2\u20133 adult females. Competition between males is severe, with invasions and infanticide by adult males reported for A. palliata and A. seniculus. Maturing individuals of both sexes usually emigrate from troops of these species, perhaps because of the limited opportunities for reproduction in an established hierarchy. As a result, the adults of both old and new groups have few or no close relatives therein.",
    "All the species of this genus are particularly noted for their remarkably loud and persistent calls, described by some observers as deep howls and by others as deep, carrying growls comparable to the roars of lions. These calls have been heard by people 3 km away through the jungle and 5 km away across lakes. The cries are made by the males and may be emitted at any time when the animals are active, although Horwich and Gebhard (1983) reported A. pigra to have intense periods of roaring at dawn and dusk during the dry season. Sekulic (1982b) suggested that the roars of A. seniculus elicit responses that allow it to assess neighboring groups, as an alternative to energetically expensive chases and fights. In addition to these calls, Carpenter (1965) identified a 'deep cluck' used by a leader to coordinate group movement, 'grunts' by adults when disturbed, and 'wailing' by females to solicit help in retrieving separated young."
  ), collapse = "\n"),
  reproduction = paste(c(
    "Alouatta appears to breed throughout the year, though Crockett and Rudran (1987a, 1987b) found A. seniculus in two habitats of Venezuela to have a consistently reduced birth frequency during the early wet season, in May\u2013July; females there had an average interbirth interval of 17 months. Shoemaker (1982a) reported the interbirth interval in captive A. caraya to be 12\u201315 months for newly matured females and 7\u201310 months for older mothers. The estrous cycle in A. palliata is 13\u201324 days and gestation is 180\u201394 days (Eisenberg 1977). Figures for other species fall within the same range (Crockett and Eisenberg 1987). There normally is one young. That of A. palliata weighs 275\u2013400 grams at birth (Hayssen, Van Tienhoven, and Van Tienhoven 1993). It clings to its mother's fur, and as it gets older it makes its permanent riding position on her back. This continues for about 1 year. Crockett and Rudran (1987b) found that 80 percent of young of A. seniculus survived at least 1 year but that 44 percent of infant mortality was a result of infanticide by older males. Studies on Barro Colorado Island (Carpenter 1965; Froehlich, Thorington, and Otis 1981) indicate that young of A. palliata are weaned at around 10 months and that sexual maturity is achieved at 3\u20134 years by females and 5 years by males but that several more years may pass before males attain social maturity and are allowed to mate. The average adult life span in this population is about 16 years, and maximum known longevity there is over 20 years. A captive A. caraya was still living at about 23 years (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995)."
  ), collapse = "\n"),
  status = paste(c(
    "USDI lists A. palliata as endangered and A. pigra as threatened. Those two species also are on appendix 1 of the CITES, and all other species are on appendix 2. IUCN classifies the species A. fusca, the subspecies A. palliata mexicana (southern Mexico, Guatemala) and A. seniculus insulans (Trinidad) as vulnerable, the subspecies A. coibensis coibensis (Coiba Island off Panama) as endangered, and the subspecies A. coibensis trabeata (Azuero Peninsula of Panama), A. fusca fusca (southeastern Brazil), and A. belzebul ululata (southeastern Brazil) as critically endangered. The last three of these subspecies have each been reduced to fewer than 250 individuals and are continuing to decline because of rapid human destruction of their limited habitat. Mittermeier et al. (1986) also considered the subspecies A. fusca clamitans of southeastern Brazil and adjacent Argentina to be endangered. Oliver and Santos (1991) reported that it still occupied an extensive range, but Di Bitetti et al. (1994) indicated that its range had been drastically reduced and fragmented. In addition, all species of Alouatta are hunted for food and are subject to commercial export. Mittermeier and Coimbra-Filho (1977) observed that A. seniculus was easy to locate because of its loud voice and had become rare in some areas but was still abundant in Amazonian Brazil. Investigations by Estrada and Coates-Estrada (1984, 1988) and Horwich and Johnson (1986) indicate that habitable areas for A. palliata and A. pigra are rapidly being lost in Mexico and Central America and that troop sizes are falling as forests become fragmented. There was relatively little destruction of such habitat in southern Mexico until the 1940s, but in the last 40 years at least 90 percent of the original rainforests in the region have been converted to agriculture and pasture. The basic cause is the rapid growth of the human population and a consequent demand for land to raise crops and graze livestock. Remaining monkey populations are small and scattered and could disappear entirely by the end of the century."
  ), collapse = "\n")
)


frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Alouatta account, pp. 542-545",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Alouatta_snapshot.csv")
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
