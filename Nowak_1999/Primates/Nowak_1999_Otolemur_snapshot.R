# Nowak_1999_Otolemur_snapshot.R
#
# Snapshot for item Nowak_1999_Otolemur: the genus OTOLEMUR account
# in Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 502-503 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Otolemur_pp502-503.md and this
# script embeds it verbatim. Words hyphenated across line breaks were
# joined by the transcriber, except where a page turn or a plate
# caption splits a word or sentence (see below). Running heads are
# not part of the blocks.
#
# Layout of this snapshot: EIGHT section blocks following the
# account's own paragraph structure -- "heading" (p. 502: the
# order/family line, the genus heading, the common name, the
# two-species list, and the systematics paragraph), "description"
# (p. 502: the genus measurements paragraph and the paragraph
# distinguishing Otolemur from Galago), "ecology" (p. 502: the
# habitat and ranging paragraph, which breaks off mid-word at
# "and one ma-" where the plate caption interrupts), "plate_502"
# (the p. 502 photo caption), "ecology_continued" (p. 502: the
# ranging paragraph's completion -- the maternal group's home
# range and the garnettii ranging figures -- the social-structure
# paragraph, and the vocalization paragraph, which breaks off at
# the foot of p. 502 mid-sentence with "correspond to the"),
# "plate_503" (the p. 503 photo caption, which heads the page),
# "reproduction" (p. 503: the vocalization paragraph's completion,
# the source-list sentence for the natural-history information, and
# the reproduction paragraph) and "status" (p. 503: the closing
# threat / CITES paragraph).
#
# Printed forms kept exactly as printed:
# - Ranges in this account are printed with en dashes
#   ("230\u2013465 mm", "72\u2013125/sq km"), and the en dashes
#   stand as printed.
# - Two breaks split the text and their fragments stand in their
#   own blocks at their printed positions: the ranging paragraph
#   across the p. 502 plate caption, split mid-word ("one ma-" /
#   "ternal group"), and the vocalization paragraph across the
#   pp. 502-503 page turn (the p. 503 plate caption between its
#   fragments).
# - The garnettii home-range sentence keeps its printed full stops
#   after the units ("averaged 17 ha. for males and 12 ha. for
#   females.").
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, description, ecology, plate_502,
#                 ecology_continued, plate_503, reproduction, status
#   locator       "Nowak 1999, Otolemur account, pp. 502-503" on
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
    "PRIMATES; LORISIDAE; Genus OTOLEMUR Coquerel, 1859",
    "Greater Bushbabies",
    "There are two species (Hill and Meester in Meester and Setzer 1977; Masters 1986, 1988; Meester et al. 1986; Nash, Bearder, and Olson 1989):",
    "O. garnettii, southern Somalia to southeastern Tanzania, and on the nearby islands of Pemba, Mafia, and Zanzibar;",
    "O. crassicaudatus, eastern Zaire and southwestern Kenya to Angola and eastern South Africa.",
    "Otolemur sometimes has been regarded as a synonym or subgenus of Galago but recognized as a distinct genus by Corbet and Hill (1991), Groves (1989 and in Wilson and Reeder 1993), Meester et al. (1986), and Napier and Napier (1985)."
  ), collapse = "\n"),
  description = paste(c(
    "Head and body length is 230\u2013465 mm, tail length is 300\u2013550 mm, and weight is about 600\u20132,000 grams (Charles-Dominique 1977; Kingdon 1974a; Nash, Bearder, and Olson 1989; Nash and Harcourt 1986). The upper parts are pale gray tinged with buff or brown and sometimes penciled with black; the underparts are paler. The tail is usually lighter and buffier than the upper parts, and the head is darker around the eyes (Smithers 1983).",
    "From Galago, Otolemur is distinguished by larger size, a pronounced postorbital constriction of the skull, a long and robust muzzle, and a foramen magnum that is directed backwards rather than downwards (Meester et al. 1986). Characteristics of the ears and digits are about the same as described above for Galago."
  ), collapse = "\n"),
  ecology = paste(c(
    "Greater bushbabies are found in forests, thickets, and well-developed woodlands. They may occupy urban areas if there are sufficient trees for shelter and food sources (Smithers 1983). In studies in South Africa Doyle and Bearder (1977) observed O. crassicaudatus to sleep in a nest 5\u201312 meters high during the day. Its nocturnal activity lasted from 9.5 hours in summer to about 12 hours in winter with a rest period in the middle of the night. It generally walked quadrupedally when undisturbed and could make leaps of up to 2 meters without losing height. It moved over a distance of about 1 km per night. Although some fruits and insects were eaten, 62 percent of the diet throughout the year consisted of gums (tree exudates). Population density in favorable habitat was 72\u2013125/sq km, and one ma-"
  ), collapse = "\n"),
  plate_502 = paste(c(
    "Greater bush baby (Otolemur sp.), photo from Zoological Society of London."
  ), collapse = "\n"),
  ecology_continued = paste(c(
    "ternal group had a home range of 7 ha. In coastal Kenya, Nash and Harcourt (1986) found O. garnettii to move an average of 1.6 km per night. Population density in this species was 31\u201338/sq km, and home range averaged 17 ha. for males and 12 ha. for females.",
    "O. crassicaudatus often occurs in small, stable family groups of about two to six individuals. These groups may comprise an adult pair with or without young, two adult females plus infants, or an adult female with young. Such groups spend the day sleeping at the same site, but the adults split up at night to forage. Adults may be territorial: the ranges of adjacent groups overlap only to a small extent, but the ranges of males overlap extensively with those of females. The males evidently fight one another to secure control of such areas (Doyle and Bearder 1977). O. garnettii has a similar social structure but more pronounced territorial behavior. Fully adult animals, even of opposite sexes, rarely share a nest. There is little overlap between the ranges of adults of the same age but extensive overlap between the ranges of individuals of different ages. Young females mature in their natal ranges, but males disperse to other areas (Nash and Harcourt 1986).",
    "According to Kingdon (1974a), Otolemur announces its presence for several months of the year by a loud, croaking wail repeated at frequent intervals during the early part of the night. This vocalization appears to correspond to the"
  ), collapse = "\n"),
  plate_503 = paste(c(
    "Greater bush baby (Otolemur crassicaudatus), photo from San Diego Zoological Society."
  ), collapse = "\n"),
  reproduction = paste(c(
    "breeding season and to have a territorial function. Its resemblance to the cry of a child is said to be the basis for the common name \u201cbushbaby.\u201d Urine washing such as described above in the account of Galago also is characteristic of Otolemur. Except as noted, the following information on natural history was taken from Doyle and Bearder (1977), Izard (1987), Kingdon (1974a), Nash and Harcourt (1986), Smithers (1983), and Van Horn and Eaton (1979).",
    "In the northern Transvaal, mating occurs mainly in June or July and births are restricted largely to November. Births have been reported in March in Somalia and between August and November in Tanzania and Zambia, at the end of the dry season. Pregnancies seem to peak in August on Zanzibar and Pemba. O. garnettii breeds once a year, August to October, in coastal Kenya. The estrous cycle of O. crassicaudatus averages about 44 days, and gestation about 133 days. Litter size is commonly two young and occasionally three in O. crassicaudatus but usually only one in O. garnettii. The young weigh about 40 grams, have their eyes open at birth, and can crawl after about 30 minutes. They begin feeding on their own at around 1 month, though lactation may last for nearly 5 months. Both sexes of O. garnettii are able to breed by 20 months of age. Captives of both species have lived for about 18 years or more (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995)."
  ), collapse = "\n"),
  status = paste(c(
    "Lee, Thornback, and Bennett (1988) did not consider either species of Otolemur to be threatened. Nonetheless, O. garnettii, at least, could be of long-term concern, as it occupies a restricted area undergoing increasing human activity and habitat disruption. It is designated as near threatened by the IUCN. Both species are on appendix 2 of the CITES."
  ), collapse = "\n")
)
frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Otolemur account, pp. 502-503",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Otolemur_snapshot.csv")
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
