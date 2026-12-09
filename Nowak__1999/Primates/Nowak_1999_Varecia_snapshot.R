# Nowak_1999_Varecia_snapshot.R
#
# Snapshot for item Nowak_1999_Varecia: the genus VARECIA account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 515-517 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Varecia_pp515-517.md and this script
# embeds it verbatim. Words hyphenated across line breaks were joined
# by the transcriber. Running heads are not part of the blocks.
#
# Layout of this snapshot: TEN section blocks following the account's
# own structure and printed positions -- "plate_515" (the p. 515 photo
# caption, which stands BEFORE the genus heading on the printed page),
# "heading" (p. 515: the order/family/genus line and the common name),
# "taxonomy" (p. 515: the single-species paragraph, carrying the
# subspecies and their distributions, the systematics, the
# measurements sentence, the pelage description and the
# distinguishing-characters sentences), "ecology" (p. 515: the
# habitat and activity paragraph, ending mid-sentence at the page
# turn on the words "commonly heard (Petter"), "plate_516_variegata"
# (the black-and-white ruffed lemur photo caption, printed between
# the fragments of the split sentence), "ecology_516" (p. 516: the
# split sentence's completion and the diet sentence, the daily-
# movement paragraph and the population-density paragraph), "social"
# (p. 516: the social-variation and pair paragraph, the Masoala
# groups paragraph, the Nosy Mangabe study paragraph, the
# vocalizations paragraph and the scent-marking paragraph),
# "reproduction" (p. 516: the reproduction paragraph, opening with
# its seven-source topic list and carrying the gestation, estrous,
# estrus, litter, birth-weight, weaning, maturity and first-breeding
# figures and the Jones longevity sentence, and ending mid-word at
# the page turn on "declining be-"), "plate_516_ruber" (the red
# ruffed lemur photo caption, printed between the fragments of the
# split word) and "status" (p. 517: the closing paragraph, opening
# with the split word's completion, "cause of human destruction",
# and carrying the subspecies population estimates and the IUCN
# classifications).
#
# Printed forms kept exactly as printed:
# - Ranges in this account are printed with plain hyphens
#   ("510-60 mm", "560-650 mm", "3.2-4.5 kg", "20-30/sq km",
#   "8-16", "2-5", "90-102 days", "80-100 grams", "1,000-10,000"),
#   and the hyphens stand as printed; the head-body figure "510-60"
#   is a compressed range, expanded in the reader (see the reader
#   and README).
# - The Masoala season parenthesis stands with its printed em dash
#   ("(May\u2014August)").
# - "ha." is printed with a full stop after "ha" in "197 ha." and
#   "25 ha.,", and the full stops stand.
# - The photo captions stand at their printed positions, in the
#   plain form in which they stand in the filed transcription: the
#   p. 515 caption before the heading, and the two p. 516 captions
#   between the fragments of the two split passages, so no token is
#   gained or lost (the Arctocebus / Indri / Lemur split-passage
#   precedents).
# - The account runs from p. 515 to p. 517; the following genus is
#   PACHYLEMUR, whose account begins on p. 517. No word or number in
#   the account needed to be marked [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       plate_515, heading, taxonomy, ecology,
#                 plate_516_variegata, ecology_516, social,
#                 reproduction, plate_516_ruber, status
#   locator       "Nowak 1999, Varecia account, pp. 515-517" on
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
  plate_515 = paste(c(
    "Ruffed lemur (Varecia variegata), photo from San Diego Zoological Society."
  ), collapse = "\n"),
  heading = paste(c(
    "PRIMATES; LEMURIDAE; Genus VARECIA Gray, 1863",
    "Variegated Lemur, or Ruffed Lemur"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "The single species, V. variegata, is found in the forests of eastern Madagascar. There are two distinctive subspecies, V. v. ruber (red lemur) on the Masoala Peninsula east of the Antainambalana River and V. v. variegata (black and white lemur) from the Antainambalana River in the north to the Mananara River in the south (Harcourt and Thornback 1990; Mittermeier et al. 1994; Tattersall 1982). Until recently this species usually was placed in the genus Lemur, but because of various distinctive anatomical and behavioral characteristics it now is considered to represent a separate genus (Groves and Eaglen 1988; Petter and Petter-Rousseaux 1979; Rumpler 1974). The extinct genus Pachylemur (see account thereof) often has been included in Varecia. V. variegata is the largest living member of the family Lemuridae. Head and body length is 510-60 mm, tail length is 560-650 mm, and weight is about 3.2-4.5 kg (Tattersall 1982). The fur is long and soft, and the ears are hidden by a ruff of hair. The color pattern varies and may be different on the right and left sides of a specimen. In the subspecies V. v. variegata much of the pelage is black, but there are large white areas on the limbs, back, and head. In the subspecies V. v. ruber the pelage is mostly red, there may be white markings on the limbs, and the tail and belly are black. Varecia differs from Lemur and Eulemur in dermatoglyphic pattern and the presence of a marking gland on the neck (Rumpler 1974). Whereas the other genera have only a single pair of mammae, Varecia has three pairs. According to Tattersall and Schwartz (1991), Varecia shares numerous cranial and dental characters with Lemur (see account thereof) and Eulemur. From the others, however, Varecia can be distinguished by its elongate talonid basins in the lower molars, the absence of entoconids on the lower molars, the protocone fold of the first upper molar, the posterolingual opening of the talonid basin of the second lower molar, and the anterior expansion of the lingual cingulum of the first and second upper molars."
  ), collapse = "\n"),
  ecology = paste(c(
    "The ruffed lemur is an arboreal forest dweller. It normally progresses by walking or running on larger branches and makes leaps from tree to tree, but its locomotion is more labored and cautious than that of Lemur (Walker 1979). It is crepuscular, being most active 1700 to 1900 hours, when its peculiar calls are commonly heard (Petter"
  ), collapse = "\n"),
  plate_516_variegata = paste(c(
    "Black and white ruffed lemur (Varecia variegata variegata), photo by David Haring."
  ), collapse = "\n"),
  ecology_516 = paste(c(
    "and Charles-Dominique 1979; Pollock 1979). The diet consists largely of fruits.",
    "On the Masoala Peninsula, animals moved an average of 436 meters per day but generally remained in one area with large fruit trees for several weeks before shifting to another area (Rigamonti 1993).",
    "Population densities of 20-30/sq km have been reported on Nosy Mangabe Island, a protected reserve, but apparently are much lower elsewhere (Harcourt and Thornback 1990)."
  ), collapse = "\n"),
  social = paste(c(
    "There apparently is some variation in social organization. In southeastern Madagascar an adult male and female formed a cohesive pair and foraged through a home range of 197 ha. (Harcourt and Thornback 1990).",
    "Two groups on the Masoala Peninsula consisted of 5 or 6 members, used home ranges of about 25 ha., and during the cool wet season (May\u2014August) fragmented into subgroups that used different core areas (Rigamonti 1993).",
    "A study on Nosy Mangabe Island indicated that groups consist of 8-16 individuals, all members use a common home range, groups are aggressive toward one another, and females form the core of the group and defend its home range; subgroups of 2-5 individuals formed during the cool season, possibly representing mated pairs and offspring (Morland 1991).",
    "There are a variety of vocalizations, the most characteristic being an intense roar of alarm and a powerful plaintive call for territorial expression (Petter and Charles-Dominique 1979).",
    "Both sexes scent-mark, females only with the anal-genital region but males mainly with a unique process of rubbing the chest, chin, and neck onto the substrate (Pereira, Seeligson, and Macedonia 1988)."
  ), collapse = "\n"),
  reproduction = paste(c(
    "The reproductive pattern of this genus differs from those of Eulemur in a number of ways (Bogart, Cooper, and Benirschke 1977; Boskoff 1977; Harcourt and Thornback 1990; Hayssen, Van Tienhoven, and Van Tienhoven 1993; Klopfer and Boskoff 1979; Mittermeier et al. 1994; Pollock 1979). The reported gestation period of Varecia is only 90-102 days, considerably shorter than that of any species of the other genera. The estrous cycle lasts about 30 days, with estrus averaging 6.25 days. On Nosy Mangabe Island most mating occurs in June and July, and births in September and October. More than half of the births are of twins, the remainder are mostly single or of triplets, but litters with as many as six young have been reported in captivity. Birth weight is 80-100 grams. The young are initially carried in the mouth of the female and are often deposited in a convenient place while she forages. By 5 weeks the young can climb to the tops of trees. Weaning occurs at around 135 days. Females may become pregnant at 20 months, but average age at first reproduction in captivity is 3.4 years. According to Marvin L. Jones (Zoological Society of San Diego, pers. comm., 1995), a number of specimens have lived in captivity for more than 25 years and one was still living at about 33 years. The ruffed lemur is listed as endangered by the USDI and is on appendix 1 of the CITES. It reportedly is declining be-"
  ), collapse = "\n"),
  plate_516_ruber = paste(c(
    "Red ruffed lemur (Varecia variegata ruber), photo by David Haring."
  ), collapse = "\n"),
  status = paste(c(
    "cause of human destruction of its forest habitat, hunting for use as food, and commercial exportation (Richard and Sussman 1975; Wolfheim 1983). Although the species occupies a relatively large range, there are few well-protected areas therein (Mittermeier et al. 1992). Each of the two subspecies is thought to number only 1,000-10,000 individuals in the wild (Mittermeier et al. 1994), and there are another 859 in captivity (Olney, Ellis, and Fisken 1994). The IUCN now classifies V. v. ruber as critically endangered, forecasting a decline of at least 80 percent over the next decade, and V. v. variegata as endangered."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Varecia account, pp. 515-517",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Varecia_snapshot.csv")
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
