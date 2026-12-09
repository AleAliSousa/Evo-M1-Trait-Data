# Nowak_1999_Brachyteles_snapshot.R
#
# Snapshot for item Nowak_1999_Brachyteles: the genus BRACHYTELES
# account in Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press, printed pp. 541-543
# (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Brachyteles_pp541-543.md and this
# script embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: TEN section blocks following the account's
# own structure and printed positions -- "heading" (p. 541: the genus
# line and author, and the common name), "taxonomy" (p. 541: the
# single-species paragraph), "description_541" (p. 541: the
# measurements sentence's first fragment), "plate_542" (the p. 542
# photo caption, printed between the fragments), "description_542"
# (p. 542: the measurements sentence's continuation and the size
# paragraph), "pelage" (p. 542: the pelage paragraph), "morphology"
# (p. 542: the head, limbs and thumb paragraph), "ecology" (p. 542:
# the habitat, movements, diet and study-groups paragraph),
# "reproduction" (p. 543: the communication, social and reproduction
# matter of the closing paragraph, through the earliest age of
# reproduction) and "status" (p. 543: the closing paragraph's
# distribution and conservation matter). The closing paragraph is one
# printed paragraph; it stands in two blocks split at the sentence
# boundary before "Although Brachyteles once presumably occupied ...",
# so no token is gained or lost.
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("460\u2013630 mm",
#   "7\u20138.5 months"), and the dashes stand as transcribed; the birth
#   season's "May\u2014September" carries the printed em dash.
# - The southern subspecies is printed "B. b. hypoxanthus" in the
#   taxonomy paragraph (p. 541) -- a printing error for "B. a.
#   hypoxanthus", the form used elsewhere in the account (p. 542).
#   Both stand as printed; the error is recorded in the reader, the
#   README and the species key, and is not corrected here.
# - One break crosses the pp. 541-542 turn: the measurements sentence
#   breaks mid-sentence ("... indicated that weight is 12\u201315" /
#   "kg, which would make ...") with the p. 542 photo caption between
#   the fragments. The fragments stand in their own blocks at their
#   printed positions (the Arctocebus / Avahi page-turn precedent).
# - The account begins near the foot of p. 541, after the end of the
#   Ateles account, and ends about halfway down p. 543; the following
#   genus is ALOUATTA. No word or number in the account needed to be
#   marked [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description_541, plate_542,
#                 description_542, pelage, morphology, ecology,
#                 reproduction, status
#   locator       "Nowak 1999, Brachyteles account, pp. 541-543" on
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
    "Genus BRACHYTELES Spix, 1823",
    "Muriqui, or Woolly Spider Monkey"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "The single species, B. arachnoides, occurs in southeastern Brazil, formerly being found from the state of Bahia to the northern part of the state of Paran\u00e1 (Cabrera 1957; Martuscelli, Petroni, and Olmos 1994). There are two distinct subspecies, B. a. arachnoides to the north and B. b. hypoxanthus to the south in the states of Sao Paulo and Paran\u00e1. Recent morphological assessments led Rylands, Mittermeier, and Luna (1995) to recognize hypoxanthus as a full species, though Strier (1995) continued to treat it as a subspecies."
  ), collapse = "\n"),
  description_541 = paste(c(
    "Head and body length is 460\u2013630 mm and tail length is 650\u2013800 mm. Milton (1984) indicated that weight is 12\u201315"
  ), collapse = "\n"),
  plate_542 = paste(c(
    "Woolly spider monkey (Brachyteles arachnoides), photo by Andrew Young."
  ), collapse = "\n"),
  description_542 = paste(c(
    "kg, which would make Brachyteles the largest New World monkey. Peres (1994) questioned this size range, noting that recent weights of live-captured animals have been about 7\u201310 kg, but added that individuals of a Pleistocene population may have weighed up to 20 kg. Males and females of living population are about equal in size (Strier 1992)."
  ), collapse = "\n"),
  pelage = paste(c(
    "The pelage is woolly, and the hairs of head are short and directed backward. There may be a sexual difference in coloration, but may be only individual and geographic variation. Most muriquis have a prevailing color of yellowish gray or ashy brown, but some are reddish. The head is blackish brown tinged with yellow, or dark gray washed with brown, or forehead and back of neck may be orange rufous and top of head chestnut. The flat, naked face is often brilliant red in color, particularly when the animal is excited."
  ), collapse = "\n"),
  morphology = paste(c(
    "The head is round, the body is heavy, the limbs are long and slender; the tail is longer than the body, naked beneath near the tip, and prehensile. Brachyteles resembles Ateles in such features as the long limbs. Its general appearance is even more like that of Lagothrix. The thumb in Brachyteles is vestigial or lacking, and the nails of the fingers and toes are sharp and laterally compressed. Lemos de S\u00e1 et al. (1990) found that B. a. arachnoides has a small but still obvious thumb, whereas B. a. hypoxanthus has no thumb at all."
  ), collapse = "\n"),
  ecology = paste(c(
    "The muriqui is found only in undisturbed high forest, including both lowland tropical and montane rainforest, and is predominantly arboreal (IUCN 1978). It long had been among the least known primates, but a series of recent studies have provided considerable information. Strier (1992) found that during the hot summer groups begin to forage just after sunrise, rest in the shade during the middle of the day, and then move again in the late afternoon until sunset. During the winter they sun themselves for hours before beginning to forage and then are active until about an hour before sunset. Daily movements cover about 1,000 meters in the winter and 1,400 meters in the summer. Most locomotion is through the trees, using the limbs and tail, but individuals occasionally come to the ground to drink or eat certain items. Brachyteles is strongly folivorous, spending about 51 percent of its annual foraging time feeding on leaves, 32 percent on fruits and seeds, and 11 percent on pollen and nectar. Fruit increases in importance at times, and individuals may remain for several days in areas with abundant fruit. Strier et al. (1993) reported the results of a nine-year study of two groups of muriquis inhabiting an 800-ha. private reserve. At the start of the study the main study group had about 24 members, including 6 adult males and 8 adult females, and used a home range of 168 ha. The other group contained 18 individuals. The study group eventually grew to 42 members, mainly through the birth of 23 young, and its range nearly doubled in size. The group evidently formed an intact social unit for six years, but subsequently there was an increasing subdivision into two groups, which stayed apart for days at a time and increasingly interacted with the other original group on the reserve. The following additional observations of group and range sizes were listed by Torres de Assumpcao (1983): 7 or 8 individuals on 170 ha., 13 on 105 ha., 12 on 217 ha., and 30 on 580 ha. The group with 13 monkeys had 4 adult males, 4 adult females, and 5 young. Milton (1984, 1985) indicated that home ranges of females cover an estimated 70 ha., including a core area of 4 ha. where the animal often rests and sleeps, and that there is no territorial defense, though there is a dominance hierarchy among females. Milton's observations indicated somewhat smaller group size and looser social organization than found in Strier's study, but both agreed on a remarkable lack of aggression."
  ), collapse = "\n"),
  reproduction = paste(c(
    "Communication may be carried out through the depositing of urine on the hands and tail, and there are also eight known vocalizations, including a loud, piercing call for ascertaining location of other individuals. Strier (1990, 1992) reported that males and females are equal in rank and that there is little agonistic interaction between males. Receptive females attract numerous males and mate with several of them. In contrast to behavior of most social primates, young male Brachyteles tend to remain in their natal group, but young females emigrate at about 5\u20136 years and join other groups. Females apparently are polyestrous and have an estrous cycle of about 4 weeks, an estrus of 2\u20133 days, and a gestation period of 7\u20138.5 months. Births are highly seasonal, being concentrated in the dry winter months (May\u2014September). Females seem to give birth about once every 3 years. There usually is a single young, but twins have been observed on rare occasions. The infant initially is carried on its mother's belly or flanks but begins to ride her back by 6 months. It is weaned at 18\u201330 months. The earliest known age of reproduction in a female is 7.5 years."
  ), collapse = "\n"),
  status = paste(c(
    "Although Brachyteles once presumably occupied all Atlantic coastal forests of eastern and southeastern Brazil, it is now only sparsely distributed in states of Sao Paulo, Minas Gerais, Rio de Janeiro, and Paran\u00e1. Mittermeier (1987) estimated its total numbers at not over 400, compared with perhaps 400,000 in 1500. Martuscelli, Petroni, and Olmos (1994) reported recent surveys showing the current figure to be nearly twice as great and also cited still higher estimates but indicated that the species is continuing to decline because of hunting for food and clearing of forests for agriculture and settlement, even within supposedly protected areas. More than 95 percent of the kind of forest on which it depends has been eliminated (Milton 1986). It is classified as endangered by USDI and is on appendix 1 of CITES. The IUCN recognizes arachnoides and hypoxanthus as separate species and designates both as endangered."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Brachyteles account, pp. 541-543",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Brachyteles_snapshot.csv")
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
