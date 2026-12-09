# Nowak_1999_Lagothrix_snapshot.R
#
# Snapshot for item Nowak_1999_Lagothrix: the genus LAGOTHRIX account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 538-540 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Lagothrix_pp538-540.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: EIGHT section blocks following the account's
# own structure and printed positions -- "heading" (p. 538: the
# order/family/genus line and author line, and the common name),
# "taxonomy" (p. 538: the two-species paragraph, with the printed note
# that the first species' name is sometimes spelled L. lagothricha),
# "description" (p. 538: the measurements paragraph, ending mid-word at
# the page turn, "In some individu-"), "plate_539" (p. 539: the woolly
# monkey photo caption, printed between the two fragments of the
# measurements paragraph), "description_539" (p. 539: the continuation
# of the pelage paragraph, "als the color of the head ...", and the
# anatomy paragraph), "ecology" (p. 539: the habitat, diet, density,
# home range and group size paragraph), "reproduction" (p. 539: the
# breeding paragraph -- the estrous cycle, the estrus, the gestation,
# the litter, the birth weight, the lactation and the maturity ages --
# and the Jones longevity record) and "status" (pp. 539-540: the
# flavicauda classification sentence on p. 539 and the closing status
# paragraph at the top of p. 540).
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("508\u2013686 mm",
#   "12\u201346/sq km"), and the dashes stand as transcribed.
# - The measurements paragraph is split by the page turn in mid-word
#   ("In some individu-" / "als the color of the head ..."), with the
#   p. 539 photo caption between the fragments; both fragments and the
#   caption stand at their printed positions.
# - The account notes that the first species' name "sometimes is
#   spelled L. lagothricha"; the spelling stands as printed in the
#   taxonomy block and is recorded in the species key, not harmonised.
# - The Brachyteles plate and caption at the top of p. 538 belong to
#   the preceding account and are NOT part of this snapshot.
# - The account begins on p. 538 and concludes in the left-hand column
#   at the top of p. 540; the following genus is ATELES. No word or
#   number in the account needed to be marked [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description, plate_539,
#                 description_539, ecology, reproduction, status
#   locator       "Nowak 1999, Lagothrix account, pp. 538-540" on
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
    "PRIMATES; CEBIDAE; Genus LAGOTHRIX",
    "E. Geoffroy St.-Hilaire, 1812",
    "Woolly Monkeys"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "There are two species (Fooden 1963): L. lagotricha, eastern slope of the Andes in Colombia to the Rio Tapaj\u00f3s and the Mato Grosso in central Brazil, eastern Ecuador and Peru, possibly Bolivia; L. flavicauda, eastern slope of Cordillera Central in northern Peru. The name of the first species sometimes is spelled L. lagothricha."
  ), collapse = "\n"),
  description = paste(c(
    "Among American monkeys this genus is exceeded in weight only by some Alouatta and Brachyteles and in length by some individuals of Ateles, with their very long tails. Head and body length is about 508\u2013686 mm, tail length is about 600\u2013720 mm, and weight is 5.5\u201310.8 kg. Captives may be much heavier. The hair is short, thick, and woolly, with a good growth of underfur. In some individu-"
  ), collapse = "\n"),
  plate_539 = paste(c(
    "Woolly monkey (Lagothrix lagotricha). This photo, by Ernest P. Walker, illustrates the use of the prehensile tail."
  ), collapse = "\n"),
  description_539 = paste(c(
    "als the color of the head is distinctly darker than that of the back; in others it is almost the same color. The upper parts are hoary gray, blue gray, tawny, dark brown, or blackish brown, and the underparts are only slightly lighter. Some individuals are yellowish buff. The naked face is almost black. L. flavicauda differs from L. lagotricha in having mahogany-colored pelage, a white or buffy circumbuccal patch on the muzzle, a long tuft of yellow scrotal hair, and a yellow band on the posteroventral surface of the tail (Mittermeier et al. 1977).",
    "Woolly monkeys have a round and massive head, a relatively heavy body for tree monkeys, and a tail that is bare on the undersurface for several millimeters near the tip and prehensile. The thumbs and toes are well developed, and the fingers are short and thick with long pointed nails."
  ), collapse = "\n"),
  ecology = paste(c(
    "In Colombia Lagothrix lives in gallery forests, palm forests, flooded and nonflooded primary forest, and cloud forest as high as 3,000 meters but not in secondary forest. It is found in the crowns of the tallest trees as well as in the shrub layer (IUCN 1978). It seems to be less active in the wild than most American tree monkeys, and it definitely is less active in captivity. It is diurnal and arboreal but often comes to the ground, where it walks upright on its hind legs, using its arms to help maintain balance. When standing on its hind legs it sometimes uses the tail as a brace. Mittermeier and Coimbra-Filho (1977) reported the diet to consist mainly of fruits, supplemented by leaves, seeds, and some insects. Hernandez-Camacho and Cooper (1976), however, stated that leaves were not eaten. In Peru, Neville et al. (1976) estimated a population density of 12\u201346/sq km. Studies in the upper Amazon region of Colombia showed that home range was at least 4 sq km for four groups of L. lagotricha and that one group of 42\u201343 individuals used a nomadic range of 11 sq km, moving about 1 km per day (Izawa 1976; Nishimura and Izawa 1975). Overall group size range in this region was 20\u201370 individuals, there usually being 30\u201340. Groups sometimes included as many or more adult males than adult females. Nishimura (1990) added that group ranges overlapped extensively; two and occasionally three groups were observed to move in proximity for hours, usually without agonistic interaction. Individuals, especially subadult females, sometimes temporarily left their own group and spent a few hours or days with another. Males evidently maintained an intragroup dominance hierarchy through aggressive behavior. Hernandez-Camacho and Cooper (1976) observed groups of 4\u20136 L. lagotricha in Colombia, always including a rather old adult male. Available information on L. flavicauda indicates a group size of 4\u201335, with an average of 13 individuals (Mittermeier et al. 1977)."
  ), collapse = "\n"),
  reproduction = paste(c(
    "Female L. lagotricha carrying newborn young on their backs and bellies have been observed in the Amazon region of Brazil in November. In this species the estrous cycle is 12\u201349 days, estrus lasts 3\u20134 days, the gestation period is about 225 days, normal litter size is 1, weight at birth is 140 grams, lactation is estimated to continue for 9\u201312 months, and full sexual maturity is attained at 6\u20138 years by females and more than 5 years by males (Eisenberg 1977; Hayssen, Van Tienhoven, and Van Tienhoven 1993).",
    "A specimen of L. lagotricha lived for 24 years and 9 months in captivity (Jones 1982)."
  ), collapse = "\n"),
  status = paste(c(
    "L. flavicauda, the yellow-tailed woolly monkey, is designated as critically endangered by the IUCN and as endangered by the USDI and is on appendix 1 of the CITES.",
    "This species, restricted to a small area of montane rainforest on the eastern slope of the Andes in northern Peru, where fewer than 250 individuals now survive, was discovered by Alexander von Humboldt in 1802. There was no new knowledge of this monkey until two specimens were collected in 1925 and three in 1926, and then nothing was heard again until the species was rediscovered by an expedition in 1974 (Mittermeier et al. 1977). Despite legal protection, this monkey is subject to intensive hunting by people for food. The area where it lives is being opened through construction of new roads, and this increased accessibility will lead to more hunting pressure, habitat destruction, and probably extinction (Butchart et al. 1995; Thornback and Jenkins 1982). The subspecies L. lagotricha lugens of Colombia also numbers fewer than 250 animals and is classified as critically endangered by the IUCN. Two other subspecies of L. lagotricha\u2014cana and poeppigii of Ecuador, Peru, and Brazil\u2014are designated as vulnerable by the IUCN. L. lagotricha also is on appendix 2 of the CITES, and Peres (1991a) argued that the entire species should be reclassified as endangered as it is being rapidly reduced in range and numbers by human encroachment. It is perhaps more susceptible to hunting than any other primate in the New World tropics. Its meat is esteemed as food, and its large size makes it a choice target. It is also avidly sought for local use as a pet, fetching up to U.S. $80 each. Generally the mother must be killed in order to capture her infant, and it is estimated that at least 10 females are sacrificed for every live young that reaches the market. In addition, this species seems unable to adapt to secondary forest and so is especially vulnerable to human habitat modification. It and Ateles tend to be the first primates to disappear following human encroachment (Thornback and Jenkins 1982)."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Lagothrix account, pp. 538-540",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Lagothrix_snapshot.csv")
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
