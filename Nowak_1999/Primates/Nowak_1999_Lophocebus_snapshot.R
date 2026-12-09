# Nowak_1999_Lophocebus_snapshot.R
#
# Snapshot for item Nowak_1999_Lophocebus: the genus LOPHOCEBUS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 579-580 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Lophocebus_pp579-580.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: SIX section blocks following the account's
# own structure and printed positions -- "heading" (p. 579: the genus
# line and author line, and the common name), "taxonomy" (p. 579: the
# taxonomic-discussion paragraph), "description" (p. 579: the
# measurements and pelage paragraph, closing with the Groves
# comparison with Cercocebus), "ecology_579" (p. 579: the long
# Dandelot paragraph -- the Jones and Sabater Pi Equatorial Guinea
# study, the Chalmers Uganda study, the Olupot Kibale studies and the
# start of the Waser Uganda investigation -- ending mid-sentence at
# the page turn, "One group"), "ecology_580" (p. 580: the same
# paragraph's continuation, the Waser home range and group size and
# the Waser and Floody group) and "aterrimus" (p. 580: the closing
# paragraph -- the Horn Zaire study of L. aterrimus, the Gevaerts
# birth season, the Kingdon gestation, the Jones longevity record and
# the status matter). The Dandelot/Waser paragraph split across the
# pp. 579-580 page turn stands in two blocks split at the turn itself,
# mid-sentence, exactly as printed.
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("400\u2013720 mm",
#   "550\u20131,000 mm", "4\u201311 kg", "9\u201311", "14\u201323",
#   "7\u201325", "5\u20137 years", "6\u20137/sq km", "13\u201314/sq km",
#   "15\u201316", "14\u201319"), and the dashes stand as transcribed.
# - The quoted words stand with the quotation marks of the filed
#   transcription ("supple", "stiff", "hu, hu.", "whoopgobble,").
# - The aterrimus home ranges stand in their sentence form
#   ("48 ha. and 70 ha.,"), with the printed full stops after "ha.".
# - The account begins in the right-hand column of p. 579, after the
#   end of the CERCOCEBUS account, and ends in the left-hand column
#   of p. 580; the following genus is MACACA. No separate species
#   list and no photo caption fall inside the account (the mangabey
#   plate is on p. 578, before the heading). No word or number in
#   the account needed to be marked [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description, ecology_579,
#                 ecology_580, aterrimus
#   locator       "Nowak 1999, Lophocebus account, pp. 579-580" on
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
    "Genus LOPHOCEBUS Palmer, 1908",
    "Black Mangabeys"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "In designating Lophocebus as a genus distinct from Cercocebus, with consideration of morphological and immunological evidence, Groves (1978a) and Wilson and Reeder (1993) indicated that it comprised only the species L. albigena in southeastern Nigeria, Cameroon, Congo, Gabon, Equatorial Guinea, northeastern Angola, Central African Republic, Zaire, Burundi, Uganda, western Kenya, and western Tanzania. The populations to the south of the Congo River, in Zaire and Angola, were considered to represent a subspecies, L. albigena aterrimus. On the basis of sociological data, Horn (1987b) supported the subspecific designation of aterrimus (he did not comment on the generic status of Lophocebus). However, Groves (1989) indicated that despite evidence of some very slight gene flow across the Congo River, it would be appropriate to recognize aterrimus as a separate species. Dandelot (in Meester and Setzer 1977) treated L. albigena and L. aterrimus as full species that together formed the superspecies albigena in the genus Cercocebus (see account thereof). Lophocebus also was not accepted as a distinct genus by Corbet and Hill (1991) or Napier and Napier (1985). Such distinction, however, was supported by recent molecular and chromosomal analyses (Disotell 1994)."
  ), collapse = "\n"),
  description = paste(c(
    "Head and body length is 400\u2013720 mm, tail length is 550\u20131,000 mm, and weight is about 4\u201311 kg (Van Hoof in Grzimek 1990). In L. albigena the hair is soft and dull black. The cheeks have short hairs, a long brow fringe and crest are present, and there is a mantle on the shoulders. L. aterrimus has coarse and glossy black hairs, long grayish brown whiskers partly concealing the ears, and a high conical crest, but the long brow fringe and mantle are not present. Groves (1989) wrote that Lophocebus differs from Cercocebus in the form of the nasal bones and interorbital region, cranial flexion, form of the suborbital fossa, smaller cheek teeth and reduced molar flare, orbit shape, malar foramen size, and characters of the mandible. Lophocebus also differs in not having pale eyelids that contrast with an otherwise dark face."
  ), collapse = "\n"),
  ecology_579 = paste(c(
    "Dandelot (in Meester and Setzer 1977) stated that L. albigena and L. aterrimus (which he considered to compose the superspecies albigena in the genus Cercocebus) are arboreal and have \"supple\" movements, very dark pelage, and a long, ruffled tail. In contrast, the species of Cercocebus torquatus and galeritus (which he considered to compose the superspecies torquatus) are semiterrestrial and have a \"stiff\" gait, rather light pelage, and a medium-long, not very supple tail. Lophocebus has a throat sac that gives resonance to its calls. This sac is small in the female but large in the male. The call is a shrieking, howling sound resembling \"hu, hu.\" According to Kingdon (1971), there are a variety of other vocalizations, including barks, chuckles, twitters, and grunts. Kingdon noted also that black mangabeys are never found far from water or at elevations above 1,700 meters. In a study in Equatorial Guinea, Jones and Sabater Pi (1968) found L. albigena to inhabit mainly primary and secondary forest, whereas Cercocebus torquatus occupied a broad range of habitats. L. albigena was entirely arboreal and C. torquatus was partly terrestrial. Groups of L. albigena contained 9\u201311 animals, including only one adult male, whereas groups of C. torquatus had 14\u201323 individuals, of which several were large males. In Uganda, Chalmers (1968a, 1968b) observed L. albigena to spend most of its time in the high canopy of the forest but occasionally to come down to raid cultivated fields. Unlike most monkeys, these mangabeys had three, rather than two, daily feeding periods: 0800\u20130900, 1200\u20131300, and 1600\u20131700 hours. Food consisted mainly of fruits, buds, and shoots and was eaten mainly in the high trees. Population density in the study area was about 78/sq km and group home range was about 0.13\u20130.26 sq km. Groups often moved through their entire home range in a single day. They generally avoided one another, perhaps being spaced by the loud vocalizations of the males. Groups had 7\u201325 members, with an equal number of adult males and females. Males were aggressive but were solicitous of the young. Breeding seemed to continue throughout the year. Age at sexual maturity in males was about 5\u20137 years. Additional studies of L. albigena, in the Kibale Forest Reserve in Uganda, showed population density to increase from 6\u20137/sq km in 1971 to 13\u201314/sq km in 1991, apparently in response to regeneration of forest cover. Groups moved about 1,000 meters per day and utilized home ranges of approximately 1 sq km (Olupot et al. 1994). In another investigation of L. albigena in Uganda, Waser (1977) observed that group movement patterns apparently were to center on large fruiting trees. A group would repeatedly visit a single such tree for days or weeks but also would spread out over an enormous area to search for other resources. One group"
  ), collapse = "\n"),
  ecology_580 = paste(c(
    "had a home range of 4.1 sq km. Group size ranged from 6 to 28 animals. A particular group in this area, studied by Waser and Floody (1974), was made up of 15\u201316 individuals, of which 6\u20137 were adult or subadult males."
  ), collapse = "\n"),
  aterrimus = paste(c(
    "In Zaire, Horn (1987a) found L. aterrimus to be completely arboreal and to use all levels of the forest canopy, but especially the middle layers. Foraging activity was concentrated in the early morning, sometimes even before daybreak. The diet consisted mainly of fruits and nuts. Two groups had home ranges of 48 ha. and 70 ha., which mostly overlapped. The groups contained 14\u201319 individuals, including several adults of both sexes. There was often division into subgroups, each with at least 1 adult male. Vocalizations were frequent and loud. Among them was the \"whoopgobble,\" audible to humans more than 500 meters away and apparently given only by adult males for purposes of intergroup location and spacing. Gevaerts (1992) found births in northern Zaire to occur mainly in July and August, at the start of the wet season. Kingdon (1971), however, indicated that in East Africa black mangabeys do not show any marked seasonal breeding and that most troops there usually have babies and young of all sizes; the gestation period is about 174 days. A captive specimen of L. albigena lived for 32 years and 8 months (Jones 1982). According to Lee, Thornback, and Bennett (1988), L. albigena is not threatened, but L. aterrimus is subject to extensive, uncontrolled hunting for use as food and also is vulnerable to loss of its restricted forest habitat. Both species are on appendix 2 of the CITES, and L. aterrimus is designated as near threatened by the IUCN."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Lophocebus account, pp. 579-580",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Lophocebus_snapshot.csv")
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
