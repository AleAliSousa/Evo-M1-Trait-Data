# Nowak_1999_Semnopithecus_snapshot.R
#
# Snapshot for item Nowak_1999_Semnopithecus: the genus
# SEMNOPITHECUS account in Nowak, R. M. (1999) Walker's Mammals of
# the World, 6th edition, Johns Hopkins University Press, printed
# pp. 600-602 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Semnopithecus_pp600-602.md and this
# script embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: TWELVE section blocks following the
# account's own structure and printed positions -- "heading" (p. 600:
# the order/family/genus line and the common name), "taxonomy"
# (p. 600: the single-species paragraph), "description" (p. 600: the
# Brandon-Jones measurements paragraph), "habitat" (p. 600: the
# environments paragraph, ending mid-sentence at the page turn with
# "leaves"), "habitat_601" (p. 601: the diet continuation, "make up
# most of its diet, ..."), "density_home_range" (p. 601: the
# densities and home ranges paragraph), "social" (p. 601: the social
# structure paragraph), "dominance" (p. 601: the leading-male
# paragraph), "reproduction" (p. 601: the birth-season and
# reproduction paragraph, ending mid-sentence at the page turn with
# "in the Himalayas"), "plate_601" (the p. 601 photo caption,
# printed between the reproduction fragments), "reproduction_602"
# (p. 602: the continuation, opening with the litter sentence's
# citation "(Roonwal and Mohnot 1977)" and carrying the birth
# weight, weaning, adulthood and longevity) and "status" (p. 602:
# the closing paragraph).
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("410\u2013780 mm",
#   "690\u20131,080 mm", "0.05\u201313.00 sq km"), and the dashes stand
#   as transcribed.
# - Two breaks cross page turns: the habitat paragraph breaks
#   mid-sentence at the pp. 600-601 turn ("... it is almost entirely
#   a vegetarian; leaves" / "make up most of its diet, ..."), and
#   the litter sentence breaks at the pp. 601-602 turn ("... twins
#   are said to occur frequently in the Himalayas" / "(Roonwal and
#   Mohnot 1977). ..."), with the p. 601 photo caption between the
#   reproduction fragments. The fragments stand in their own blocks
#   at their printed positions.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description, habitat, habitat_601,
#                 density_home_range, social, dominance, reproduction,
#                 plate_601, reproduction_602, status
#   locator       "Nowak 1999, Semnopithecus account, pp. 600-602" on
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
    "PRIMATES; CERCOPITHECIDAE; Genus SEMNOPITHECUS Desmarest, 1822",
    "Hanuman Langur"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "The single species, S. entellus, is found in extreme southern Tibet, Nepal, Sikkim, northern Pakistan, Kashmir, India, Bangladesh, Sri Lanka (Corbet and Hill 1992; Ellerman and Morrison-Scott 1966). Although this species often is considered to be simply a distinctive member of the genus Presbytis, Eudey (1987), based on studies by V. Weitzel and C. P. Groves, regarded it as the representative of a separate genus. Eudey did not accept Brandon-Jones's (1984) recognition of S. hypoleucos of southwestern India as a species distinct from S. entellus. Semnopithecus was treated as a monotypic genus by Groves (1989 and in Wilson and Reeder 1993) and Oates, Davies, and Delson (1994) but was considered by Corbet and Hill (1992) to include Trachypithecus (see account thereof)."
  ), collapse = "\n"),
  description = paste(c(
    "According to Brandon-Jones (1984), head and body length is 410\u2013780 mm, tail length is 690\u20131,080 mm, and weight is 5.4\u201323.6 kg. The upper parts are various shades of gray, brown, or buff, the crown and underparts are white, orange-white, or yellowish. The coat of the newborn is blackish brown. From Presbytis, Semnopithecus is distinguished by its prominent, shelflike brow ridges. Napier and Napier (1967) stated also that the brow hairs are directed forward, and the crown hairs backward, by a whorl on the forepart of the crown. Postcranial morphology is like that of Presbytis."
  ), collapse = "\n"),
  habitat = paste(c(
    "The Hanuman langur is found in many environments, from desert edge to wet tropical forest and alpine scrub, and from sea level to more than 4,000 meters. In some areas where trees are scarce it has adapted well and spends most of its time on the ground (Oppenheimer 1977). On the ground it walks or runs on all four feet. In the trees it is remarkably agile; it can make horizontal leaps of 3\u20135 meters or cover up to 13 meters with some loss of height (Roonwal and Mohnot 1977). It is generally most active in the early morning and late afternoon, and it sleeps at midday. Like all langurs, it is almost entirely a vegetarian; leaves"
  ), collapse = "\n"),
  habitat_601 = paste(c(
    "make up most of its diet, but fruits, flowers, and cultivated crops are also eaten. Groups may forage over several kilometers in the course of a day."
  ), collapse = "\n"),
  density_home_range = paste(c(
    "Population densities of up to 904/sq km have been reported (Roonwal and Mohnot 1977), but more usual density seems to range from about 3/sq km in grass and cropland to 130/sq km in forest (Oppenheimer 1977). Home range is about 0.05\u201313.00 sq km for groups made up of both males and females and 7\u201322 sq km for all-male groups. Bennett and Davies (1994) listed home range sizes of 2\u201312 sq km in the Himalayas but only 17\u201318 ha. in Sri Lanka. A portion of the home range is a core area where most time is spent, but there may be much overlap of entire ranges and there appears to be no strictly territorial defense. The most outstanding vocalization is a booming whoop, frequently given in a morning chorus and apparently functioning to space groups."
  ), collapse = "\n"),
  social = paste(c(
    "Social structure is variable (Bennett and Davies 1994; Oppenheimer 1977; Roonwal and Mohnot 1977). In areas where populations are below carrying capacity of the habitat, groups containing both sexes may include more than a single adult male. In areas where the environment is subject to at least seasonal stress heterosexual troops may have only a single adult male, and there may also be separate all-male groups. Reported group size for heterosexual groups is 5\u2013125 individuals, but perhaps the larger figures involve temporary aggregations of several social units. The more normal group size range is 13\u201337, and there are usually about 2 adult females for each adult male. Additional males may live alone or in groups of 2\u201332 individuals, including adults, subadults, and a few juveniles. Intragroup structure is generally stable once the males establish a dominance hierarchy through fighting. Both males and females sometimes migrate between heterosexual groups, but males do so more often."
  ), collapse = "\n"),
  dominance = paste(c(
    "The leading male may eventually be ousted from his position by a younger male, or the younger individual may succeed in splitting off some of the females to form a new group of his own. Females also have a rank order, but it is not pronounced, and a dominant male is the leader and defender of the group. One male is known to have remained in control of a group for 10 years. Relations between heterosexual troops are generally peaceful, but in some areas these troops are subject to attack from all-male groups. If an outside male succeeds in defeating the dominant male of a heterosexual group, his next action may be to kill the infants of the group. This measure will bring the females into estrus within two weeks and allow the new group leader to mate and father progeny of his own. Births may occur at any time of the year but are concentrated in the dry season during April\u2013May in northern India and in December\u2013March in southern India."
  ), collapse = "\n"),
  reproduction = paste(c(
    "There is much intergroup movement of males during the breeding season, and birth periods in groups have been reported to shift or to cease altogether in the face of persistent attacks by outside males (Bennett and Davies 1994; Oppenheimer 1977). In western India there is a definite season of births, November\u2013March, and in Sri Lanka the young are born from March to May and in September (Roonwal and Mohnot 1977). The estrous cycle is about 24 days long (Winkler, Loch, and Vogel 1984). Estrus lasts 5\u20137 days (Hayssen, Van Tienhoven, and Van Tienhoven 1993). If an infant is lost, cycles can resume within 8 days (Oppenheimer 1977). The normal interbirth interval is about 15\u201324 months, and the gestation period is about 190\u2013210 days (Roonwal and Mohnot 1977). There usually is a single young, but twins are said to occur frequently in the Himalayas"
  ), collapse = "\n"),
  plate_601 = paste(c(
    "Hanuman langur (Semnopithecus entellus), photo from Zoological Society of San Diego."
  ), collapse = "\n"),
  reproduction_602 = paste(c(
    "(Roonwal and Mohnot 1977). A birth weight of 500 grams was listed by Hayssen, Van Tienhoven, and Van Tienhoven (1993). Weaning is completed at about 10\u201312 months. Adulthood is reached by females at 3\u20134 years and by males at 6\u20137 years. Subadult males may be driven from a group by the dominant male. A captive specimen was still alive after 25 years (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995)."
  ), collapse = "\n"),
  status = paste(c(
    "The Hanuman langur is classified as endangered by the USDI and as near threatened by the IUCN and is on appendix 1 of the CITES. Although considered the most widely distributed nonhuman primate in India, it is declining through loss of habitat to agriculture and forest clearance. It is regarded as sacred to the Hindu religion, but its raids on crops may no longer be tolerated in the face of human population increases and food shortages. The total population in India is estimated at only 233,800 individuals (Southwick and Lindburg 1986)."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Semnopithecus account, pp. 600-602",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Semnopithecus_snapshot.csv")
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
