# Nowak_1999_Galago_snapshot.R
#
# Snapshot for item Nowak_1999_Galago: the genus GALAGO account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 500-502 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Galago_pp500-502.md and this script
# embeds it verbatim. Words hyphenated across line breaks were joined
# by the transcriber. Running heads are not part of the blocks.
#
# Layout of this snapshot: SIX section blocks following the account's
# own paragraph structure -- "heading" (p. 500: the order/family line,
# the genus heading, the author line, the common name, the 3-species
# list, and the systematics paragraph), "description" (p. 500: the
# measurements and form paragraph, and the habitat and behaviour
# paragraph), "plate_501" (the p. 501 plate caption), "ecology"
# (p. 501: the population-density, group and home-range paragraph, and
# the vocalizations paragraph), "reproduction" (pp. 501-502: the
# reproduction paragraph, which the p. 501-foot photo caption
# interrupts mid-sentence at the page turn -- the caption stands at
# its printed position between the two fragments) and "status"
# (p. 502: the closing conservation paragraph).
#
# Printed forms kept exactly as printed:
# - Ranges in this account are printed with en dashes ("88\u2013210 mm",
#   "1.5\u201322.9 ha.", "95\u2013200/sq km"), and the en dashes stand as
#   printed.
# - The gestation period is printed in DESCENDING order,
#   "120\u201342 days"; it stands as printed and is never reordered or
#   corrected (see the reader).
# - The reproduction paragraph breaks across the pp. 501-502 page turn
#   mid-sentence ("...and they are" / "able to catch insects at
#   4 weeks."), with the moholi plate caption printed between the
#   fragments at the foot of p. 501; the fragments and the caption
#   stand as separate lines within the reproduction block, at their
#   printed positions.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, description, plate_501, ecology,
#                 reproduction, status
#   locator       "Nowak 1999, Galago account, pp. 500-502" on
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
    "PRIMATES; LORISIDAE",
    "Genus GALAGO",
    "E. Geoffroy St.-Hilaire, 1796",
    "Galagos, or Bushbabies",
    "There are three species (Hill and Meester in Meester and Setzer 1977; Meester et al. 1986; Nash, Bearder, and Olson 1989; Petter and Petter-Rousseaux 1979):",
    "G. senegalensis, savannah and forest savannah zones from Senegal to Somalia and Tanzania;",
    "G. gallarum, southern Ethiopia, southern Somalia, northern Kenya;",
    "G. moholi, Zaire and Tanzania to northern Namibia and Transvaal.",
    "Euoticus, Otolemur, and Galagoides (see accounts thereof) sometimes are considered subgenera or synonyms of Galago. Meester et al. (1986) summarized the different views relative to the status of these genera and the assignment of species thereto. Groves (in Wilson and Reeder 1993) included within Galago what are here treated as the species Euoticus matschiei and Galagoides alleni."
  ), collapse = "\n"),
  description = paste(c(
    "Head and body length is 88\u2013210 mm, tail length is 180\u2013303 mm, and weight is about 95\u2013300 grams (Nash, Bearder, and Olson 1989). The fur is dense, woolly, rather long, slightly wavy, and without luster. Coloration is silvery gray to brown, being slightly lighter on the underparts. The large ears have four transverse ridges and can be independently or simultaneously bent back and wrinkled downward from the tips well toward the base. This furling and unfurling of the ears is frequent and produces a most quizzical expression. On the ends of all digits are flat disks of thickened skin that help in grasping limbs and slippery surfaces. The long front digits and flattened hind digits have flattened nails, except the second digit of the hind foot, which is armed with a curved grooming claw. Females have two pairs of mammae.",
    "In contrast to most other galagines, which are restricted largely to dense forests, Galago occurs in open woodlands, scrub, wooded savannahs, and grasslands with thickets (Doyle and Bearder 1977; Happold 1987). Like the others, Galago is arboreal and nocturnal. In studies in South Africa Doyle and Bearder (1977) observed G. moholi to have a midnight rest period and to make use of two or three favorite sleeping sites during the day. The females made nests to give birth and shelter the family. According to Smithers (1983), this species may construct an open-topped, platformlike nest or shelter in an unused bird nest, a hollow tree, or a clump of dense foliage. Bushbabies are alert, sprightly, and agile, making long leaps from branch to branch. Doyle and Bearder (1977) found G. moholi to progress mainly by hops and leaps and only rarely to walk quadrupedally. On the average night it covered about 2.1 km. It fed exclusively on acacia gums and insects, catching its prey with rapid strikes of one hand."
  ), collapse = "\n"),
  plate_501 = paste(c(
    "Galago (Galago senegalensis), photo by Ernest P. Walker."
  ), collapse = "\n"),
  ecology = paste(c(
    "According to Doyle and Bearder (1977), population density of G. moholi was 95\u2013200/sq km in favorable habitat. This species often occurs in small family groups of about two to seven individuals. These groups may consist of an adult pair with or without young, two adult females plus infants, or an adult female with young. Such groups spend the day sleeping at the same site, but the adults split up at night to forage. Adult males are territorial and may fight viciously for control of a home range that overlaps the ranges of several females. Harcourt and Bearder (1989) reported home range sizes of 1.5\u201322.9 ha. for males and 4.4\u201311.7 ha. for females.",
    "Vocalizations identified for Galago include a clicking sound by which the young calls its mother, a more powerful version of the same used by adults of some species to assemble at the sleeping site, a loud cry or bark used for distant communication and territorial encounters, and a high-pitched alarm call (Petter and Charles-Dominique 1979). Galagos also may communicate by olfactory methods, especially through urination. Individuals, especially dominant males, frequently \u201curine wash\u201d their hands and feet, so that scent is spread over the entire three-dimensional space through which the animals move. This process apparently allows dissemination of information regarding the presence and condition of individuals. However, studies by C. Harcourt (1981) suggest that at least in some individuals urine washing functions primarily to facilitate grip."
  ), collapse = "\n"),
  reproduction = paste(c(
    "Studies indicate that females experience at least two restricted periods of mating and two pregnancies per year, the resulting birth seasons being September\u2013October and January\u2013February in southern Africa, December\u2013February and June in Uganda, and March and July in Sudan. The estrous cycle averages about 32 days, estrus lasts 2\u20137 days, and the gestation period is 120\u201342 days. Litter size is commonly one or two, occasionally three. Birth weight is about 9.5 grams in G. moholi and about 12 grams in G. senegalensis. The young are fully furred and have their eyes open at birth. They first leave the nest at 10\u201311 days, and they are",
    "Galago (Galago moholi), photo by David Haring.",
    "able to catch insects at 4 weeks. Weaning was reported at 11 weeks of age in a laboratory study of G. senegalensis. Young males leave their mother when they reach physiological sexual maturity, at about 10 months, but young females may remain longer, even though they also mature at this time (Charles-Dominique 1977; Doyle and Bearder 1977; Hayssen, Van Tienhoven, and Van Tienhoven 1993; Kingdon 1974a; Nash, Bearder, and Olson 1989; Smithers 1983; Van Horn and Eaton 1979). Record longevity for galagines is held by a G. senegalensis that was still living after 18 years and 10 months in captivity (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995)."
  ), collapse = "\n"),
  status = paste(c(
    "Lee, Thornback, and Bennett (1988) did not regard Galago as threatened. Nonetheless, the newly distinguished species G. gallarum occupies a restricted area that may be undergoing severe habitat disruption because of human activity. It is designated as near threatened by the IUCN. All species of Galago are on appendix 2 of the CITES."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Galago account, pp. 500-502",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Galago_snapshot.csv")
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
