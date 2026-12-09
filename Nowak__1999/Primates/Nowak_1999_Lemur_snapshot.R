# Nowak_1999_Lemur_snapshot.R
#
# Snapshot for item Nowak_1999_Lemur: the genus LEMUR account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 513-514 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Lemur_pp513-514.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: TWELVE section blocks following the
# account's own structure and printed positions -- "heading"
# (p. 513: the order/family/genus line with the author line, and the
# common name), "taxonomy" (p. 513: the single-species paragraph),
# "description" (p. 513: the measurements paragraph), "anatomy"
# (p. 513: the glands and karyotype paragraph), "ecology" (p. 513:
# the activity paragraph, ending mid-sentence at the page turn --
# "... may be moderately"), "plate_514" (the p. 514 photo caption,
# printed between the fragments of the split sentence), "ecology_514"
# (p. 514: the split sentence's completion and the diet sentence),
# "density_home_range" (p. 514: the densities and home ranges
# paragraph), "social" (p. 514: the group sizes and troop
# organisation paragraph), "territory" (p. 514: the territories and
# vocalizations paragraph), "reproduction" (p. 514: the long
# reproduction paragraph) and "status" (p. 514: the closing
# paragraph). The captions stand at their printed positions, so no
# token is gained or lost (the Arctocebus / Indri split-sentence
# precedents). A small "LEMUR" label inside the p. 514 photograph is
# part of the photograph itself, not a printed caption, and is not a
# block.
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes
#   ("385\u2013455 mm", "560\u2013624 mm", "2.3\u20133.5 kg",
#   "900\u20131,000 meters", "6.0\u20138.8 ha.", "6\u201335 ha.",
#   "12\u201324", "3\u20135 years", "50\u201380 grams",
#   "10,000\u2013100,000 individuals"), and the dashes stand as
#   transcribed.
# - "ha." is printed with a full stop after "ha" in "6.0\u20138.8
#   ha.", "6 ha. and 8.1 ha." and "6\u201335 ha.", and the full
#   stops stand.
# - The status paragraph's habitat phrase stands with its closed em
#   dashes ("preferred habitats\u2014gallery forests along rivers
#   and Euphorbia bush\u2014are disappearing"), and the social
#   paragraph's "central male" stands with the straight quotation
#   marks of the transcription.
# - The account runs from p. 513 to p. 514; the following genus is
#   VARECIA, whose account begins on p. 515. No word or number in
#   the account needed to be marked [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description, anatomy, ecology,
#                 plate_514, ecology_514, density_home_range,
#                 social, territory, reproduction, status
#   locator       "Nowak 1999, Lemur account, pp. 513-514" on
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
    "PRIMATES; LEMURIDAE; Genus LEMUR Linnaeus, 1758",
    "Ring-tailed Lemur"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "The single species, L. catta, is found in southern Madagascar south and west of a line running approximately from the vicinity of Morondava on the west coast, east to Fianarantsoa, and then south to Taolanaro (Harcourt and Thornback 1990; Tattersall 1982). Several other species usually placed in Lemur are here assigned to the separate genera Eulemur and Varecia (see accounts thereof). Simons and Rumpler (1988) considered L. catta to be more closely related to Hapalemur than to Eulemur."
  ), collapse = "\n"),
  description = paste(c(
    "Head and body length is 385\u2013455 mm, tail length is 560\u2013624 mm, and weight is about 2.3\u20133.5 kg (Tattersall 1982). The upper parts are brownish gray, the underparts are whitish, and the tail is ringed with black and white. The palms and soles are long, smooth, and leatherlike, affording a firm footing on slippery rocks, and the great toe is considerably smaller than in the various species formerly assigned to Lemur, which are more arboreal."
  ), collapse = "\n"),
  anatomy = paste(c(
    "According to Simons and Rumpler (1988), Lemur resembles Hapalemur but differs from Eulemur in having an antebrachial (carpal) gland on the forearm as well as brachial glands. Males rub fatty secretions from these various glands onto the tail in order to disperse a scent during agonistic interaction. The karyotype of Lemur also resembles that of Hapalemur and differs from that of Eulemur. Tattersall and Schwartz (1991) suggested that the resemblance of Lemur and Hapalemur was the result of parallel evolution and that numerous cranial and dental characters indicate that Lemur is more closely related to Eulemur. Among the characters shared by Lemur, Eulemur, and Varecia are a laterally swollen, prenasopalatine portion of the palatine bone and at least some posterior expansion of this element; a paranasal sinus; at least some obscuring of the maxilla in the lateral part of the orbital floor; an infraorbital foramen lying anterior to the lacrimal foramen; the maxilla unexposed in the medial orbital wall; and some cingular development on the first and second upper molars."
  ), collapse = "\n"),
  ecology = paste(c(
    "The ring-tailed lemur is capable of arboreal activity but is partly terrestrial and sometimes is found in thinly wooded country. It ranges farther into the interior highlands of Madagascar than any other lemur. In a study in southwestern Madagascar, Sussman (1975, 1977) observed L. catta to spend more time on the ground than within any one level of the trees. Groups foraged intensively, covering 900\u20131,000 meters a day, and took only a short rest at midday. Jolly (1966) reported that L. catta may be moderately"
  ), collapse = "\n"),
  plate_514 = paste(c(
    "Ring-tailed lemur (Lemur catta), photo by Bernhard Grzimek."
  ), collapse = "\n"),
  ecology_514 = paste(c(
    "active at any time of the night, though like most species of Lemur, it is primarily diurnal. The diet includes mostly fruits, some leaves and other plant parts, and only rarely insects (Hladik 1979)."
  ), collapse = "\n"),
  density_home_range = paste(c(
    "Most reported population densities are from about 150/sq km to 350/sq km, though there is one estimate of only 17.4/sq km in an area of disturbed forest (Harcourt and Thornback 1990; Pollock 1979; Sussman 1975, 1977; Sussman and Richard 1974). Jolly (1966) found a group of 20 to have a home range of 5.7 ha. In southwestern Madagascar groups used home ranges of 6.0\u20138.8 ha. (Sussman 1977; Sussman and Richard 1974). Budnitz and Dainis (1975) reported that troops inhabiting closed canopy and open forest had home ranges of 6 ha. and 8.1 ha., whereas a troop occupying an area of brush, scrub, and open forest utilized 23.1 ha. Sauther and Sussman (1993) stated that known home range size is 6\u201335 ha., with those in wet habitats averaging about twice the size of those in drier areas. Group home ranges overlap, with few or no areas of exclusive use."
  ), collapse = "\n"),
  social = paste(c(
    "In her study of L. catta Jolly (1966) found group sizes of 12\u201324, no consistent group leadership, and considerable agonistic activity, including some fighting. The sexes had separate dominance hierarchies, and the females dominated the males. Budnitz and Dainis (1975) found group size to range from 5 to 22, averaging 12.8 before the birth season and 17.3 after. They reported basic troop to be organized around a core group of adult females and their infants, young juveniles, and sometimes 1 or more dominant males. The average troop comprised 6 adult females, 4 adult males, and 4 young. There was no constant leader in the troop, but adult females dominated others and seemed responsible for territorial defense, while males were generally peripheral to group activity. Females remained in the troop of their birth, but males moved among troops. Sauther and Sussman (1993) reported that males emigrate from their natal group upon reaching adulthood, that adult males usually change groups every 3\u20135 years, and that each group appears to have a single \"central male\" that interacts with the females at a greater rate than do other males and that is the first to mate."
  ), collapse = "\n"),
  territory = paste(c(
    "Jolly (1966) reported that troops of L. catta have well-defined, nonoverlapping territories within their overall home ranges. However, Sauther and Sussman (1993) questioned whether the species is truly territorial; there is almost total overlap of the ranges used by different groups, though certainly there is vigorous defense of areas being used at a given time. Resulting disputes generally involve two opposing groups of females running at each other and vocalizing, but direct physical contact is rare (Budnitz and Dainis 1975). Jolly (1966) identified 15 different vocalizations, including a howl audible to humans at a distance of 1,000 meters."
  ), collapse = "\n"),
  reproduction = paste(c(
    "Like other lemurs, L. catta mates from about April to June and gives birth from August to October, just before or at the beginning of the rainy season (Petter 1965; Pollock 1979). In any one area, however, mating and births may be synchronized to occur within a period of a few days (Jolly 1966). Most females give birth annually in the wild (Sauther and Sussman 1993). The estrous cycle averages 40 days, estrus lasts 1 day, and weight at birth is 50\u201380 grams (Hayssen, Van Tienhoven, and Van Tienhoven 1993). Doyle (1979) listed a precise gestation period of 136 days. According to Van Horn and Eaton (1979), females usually produce a single young, though twins are not rare. For the first two weeks of life the young clings to the underside of the mother and rides longitudinally; subsequently it rides on her back (Tattersall 1982). Infants may suckle until they are 5 months old, but they begin to take some solid food during the second month of life. Female L. catta first conceive at an average age of 19.56 months (Van Horn and Eaton 1979). Males are sexually mature at 2.5 years but may not be allowed to mate then by the older males (Budnitz and Dainis 1975). A captive specimen was still living at about 33 years (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995)."
  ), collapse = "\n"),
  status = paste(c(
    "According to Mittermeier et al. (1994), L. catta generally has been considered common, but its preferred habitats\u2014gallery forests along rivers and Euphorbia bush\u2014are disappearing rapidly because of fires, overgrazing by livestock, and cutting of trees for charcoal production. The species can only survive in primary vegetation. Recent surveys indicate that suitable habitat has been diminished alarmingly through human activity, that hunting pressure is severe, and that the species may be more threatened than was thought previously (Harcourt and Thornback 1990). Mittermeier et al. (1992) considered its conservation of high priority and estimated its total numbers at only 10,000\u2013100,000 individuals. L. catta now is classified as vulnerable by the IUCN and as endangered by the USDI and is on appendix 1 of the CITES."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Lemur account, pp. 513-514",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Lemur_snapshot.csv")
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
