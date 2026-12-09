# Nowak_1999_Cheirogaleus_snapshot.R
#
# Snapshot for item Nowak_1999_Cheirogaleus: the genus CHEIROGALEUS
# account in Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press, printed pp. 507-509
# (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Cheirogaleus_pp507-509.md and this
# script embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: TEN section blocks following the account's
# own structure and printed positions -- "heading" (p. 507: the
# order/family/genus line with the author line, and the common name),
# "taxonomy" (p. 507: the two-species lead-in, ending with a colon at
# the foot of the page), "plate_508a" (the p. 508 photo caption,
# printed between the taxonomy lead-in and the species list it
# introduces), "species_list" (p. 508: the two species with their
# distributions), "taxonomy_note" (p. 508: the Groves crossleyi
# paragraph), "description" (p. 508: the measurements and pelage
# paragraph), "ecology" (p. 508: the long natural-history paragraph's
# first fragment, through "... lactation about 45 days (Hayssen, Van
# Tienhoven, and Van Tienhoven 1993). In a" -- the fragment also
# carries the wild litter-size sentence and the Hayssen C. major
# sentence), "plate_508b" (the p. 508 photo caption, printed between
# the fragments), "reproduction" (p. 509: the paragraph's continuation,
# from "captive colony of C. medius in North Carolina ..." through the
# Jones longevity sentence) and "status" (p. 509: the closing
# sentences, from "According to Richard and Sussman (1975) ..." to the
# end of the account). The natural-history paragraph is one printed
# paragraph split across the pp. 508-509 page turn with the plate_508b
# caption between its fragments; the fragments stand at their printed
# positions, so no token is gained or lost (the Arctocebus /
# Brachyteles split-paragraph precedents).
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("167\u2013264 mm",
#   "195\u2013310 mm", "177\u2013600 grams", "75\u2013110/sq km",
#   "2\u20133", "3\u20135", "10\u201314 months"), and the dashes stand
#   as transcribed.
# - "arboreal heights" stands as printed (it reads oddly, but enlarged
#   crops show "heights" clearly); the estrous cycle "19.7 days" was
#   verified against the images (the text layer reads it as "1%7");
#   "in C. major" in the estrus sentence and "captive" in the
#   longevity sentence are present in print though the text layer
#   omits both.
# - The account begins at the foot of p. 507, after the end of the
#   Mirza account, and ends in the left-hand column of p. 509; the
#   following genus is ALLOCEBUS. No word or number in the account
#   needed to be marked [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, plate_508a, species_list,
#                 taxonomy_note, description, ecology, plate_508b,
#                 reproduction, status
#   locator       "Nowak 1999, Cheirogaleus account, pp. 507-509" on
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
    "PRIMATES; CHEIROGALEIDAE; Genus CHEIROGALEUS E. Geoffroy St.-Hilaire, 1812",
    "Dwarf Lemurs"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "There are two species (Petter and Petter in Meester and Setzer 1977; Petter and Petter-Rousseaux 1979):"
  ), collapse = "\n"),
  plate_508a = paste(c(
    "Dwarf lemur (Cheirogaleus medius), photo by David Haring."
  ), collapse = "\n"),
  species_list = paste(c(
    "C. major, northern and eastern Madagascar, possibly one restricted area in west-central Madagascar; C. medius, western and extreme southern Madagascar."
  ), collapse = "\n"),
  taxonomy_note = paste(c(
    "Groves (1989) also recognized C. crossleyi of northeastern Madagascar as a separate species, but subsequently (in Wilson and Reeder 1993) he included it within C. major."
  ), collapse = "\n"),
  description = paste(c(
    "Head and body length is 167\u2013264 mm, tail length is 195\u2013310 mm, and weight is 177\u2013600 grams (Tattersall 1982). The fur is soft, woolly, and sometimes silky. The upper parts vary from buffy or gray to reddish brown; the underparts are whitish, often tinged with yellow. The ears are thin, membranous, and naked. The eyes are large, lustrous, and surrounded by dark rings. Females have two pairs of mammae."
  ), collapse = "\n"),
  ecology = paste(c(
    "These dwarf lemurs live in forests. They are nocturnal, spending the daylight hours in globular nests that they construct of twigs and leaves in hollow tree trunks or in the tops of trees. They move about their arboreal heights on all fours, but they sit up to eat, holding the food in their hands. The diet consists mainly of fruits, flowers, nectar, and insects (Hladik 1979). Those living in areas subject to periodic dry seasons store up quantities of fat in the basal portion of the tail during the wet season and estivate when food is scarce. In a study in western Madagascar Petter (1978) found that C. medius gained weight from November to March, went into torpor within hollow tree trunks in April, and emerged in October or November, at the start of the rainy season. Individuals could lose 100 grams of body weight during estivation. Pollock (1979) reported a population density of 75\u2013110/sq km for C. major. Hladik, Charles-Dominique, and Petter (1980) found densities of 200/sq km and 350/sq km for C. medius and determined that most individuals did not have ranges of more than 200 meters in diameter. There was much overlap of these areas and no evidence of territoriality; groups of 3\u20135 estivated together. Nonetheless, these animals are usually solitary, and captives are generally intolerant of others of the same sex. They are relatively quiet but have a number of weak calls for contact and a louder cry in agonistic situations (Petter and Charles-Dominique 1979). Captive individuals reportedly are easy to tame, and at least one became quite affectionate, enjoyed being handled, and would come when called by name. Limited data indicate that in the wild mating occurs in October or November, births take place in January or February, and litter size is 2\u20133 (Klopfer and Boskoff 1979; Mittermeier et al. 1994; Van Horn and Eaton 1979). Estrus lasts 2\u20133 days in C. major, gestation 70 days, and lactation about 45 days (Hayssen, Van Tienhoven, and Van Tienhoven 1993). In a"
  ), collapse = "\n"),
  plate_508b = paste(c(
    "Dwarf lemur (Cheirogaleus major), photo by Howard E. Uible. Insets: hand and foot of dwarf lemur, photos from Proc. Zool. Soc. London."
  ), collapse = "\n"),
  reproduction = paste(c(
    "captive colony of C. medius in North Carolina mating takes place from April to early June, births occur from June to August, the estrous cycle averages 19.7 days, and males compete fiercely for the estrous females. Gestation lasts 61 days, and litter size is one to four. The newborn are fully furred and have their eyes open. Females reach sexual maturity at 10\u201314 months (Foerg 1982). One captive specimen was still living at 19 years and 2 months (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995)."
  ), collapse = "\n"),
  status = paste(c(
    "According to Richard and Sussman (1975), both species of Cheirogaleus are declining because of loss of forest habitat. Both are listed as endangered by the USDI and are on appendix 1 of the CITES. Mittermeier et al. (1992, 1994) suggested that each species probably numbers more than 100,000 individuals."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Cheirogaleus account, pp. 507-509",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Cheirogaleus_snapshot.csv")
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
