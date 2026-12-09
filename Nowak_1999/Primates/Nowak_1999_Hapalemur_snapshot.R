# Nowak_1999_Hapalemur_snapshot.R
#
# Snapshot for item Nowak_1999_Hapalemur: the genus HAPALEMUR
# account in Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press, printed pp. 512-513
# (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Hapalemur_pp512-513.md and this
# script embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: ELEVEN section blocks following the account's
# own structure and printed positions -- "plate_512a" (the first of the
# two p. 512 photo captions, printed ABOVE the account heading),
# "plate_512b" (the second p. 512 caption, also above the heading),
# "heading" (p. 512: the order/family/genus line with the author line,
# and the common name), "taxonomy" (p. 512: the three-species lead-in
# and the species list with distributions, one printed block),
# "description" (p. 512: the measurements and pelage paragraph),
# "anatomy" (p. 512: the wrist-gland paragraph), "ecology" (p. 512:
# the long natural-history paragraph -- the densities, territories,
# group sizes and the alaotrensis figures), "plate_513" (the p. 513
# photo caption, printed between the ecology and reproduction
# paragraphs), "reproduction" (p. 513: the griseus births paragraph,
# through the Jones longevity sentence), "status" (p. 513: the
# conservation paragraph) and "simus_status" (p. 513: the closing
# paragraph on H. simus). The captions stand at their printed
# positions, so no token is gained or lost.
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("260\u2013458 mm",
#   "240\u2013560 mm", "1.0\u20132.5 kg", "47\u2013120/sq km",
#   "6\u201315 ha.", "3\u20135", "2\u20136"), and the dashes stand
#   as transcribed.
# - The gestation stands in its COMPRESSED printed form
#   "135\u201350 days"; the expansion to 135-150 happens only in the
#   reader, with the printed form kept in value_as_printed (the
#   Galagoides / Saguinus expansion precedent).
# - "also known subfossil material" stands as printed in the simus
#   distribution (no "from" is printed before "subfossil"); the
#   sentence "extracting juice and pulp with" anomaly of Daubentonia
#   has no counterpart here, and no word or number in the account
#   needed to be marked [illegible].
# - The account runs from p. 512 to p. 513; the following genus is
#   LEMUR, whose account begins on p. 513.
#
# The frozen snapshot is a CSV with one row per section:
#   section       plate_512a, plate_512b, heading, taxonomy,
#                 description, anatomy, ecology, plate_513,
#                 reproduction, status, simus_status
#   locator       "Nowak 1999, Hapalemur account, pp. 512-513" on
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
  plate_512a = paste(c(
    "Bamboo lemur (Hapalemur griseus), photo by David Haring."
  ), collapse = "\n"),
  plate_512b = paste(c(
    "Gentle lemur (Hapalemur griseus), photo by David Haring."
  ), collapse = "\n"),
  heading = paste(c(
    "PRIMATES; LEMURIDAE; Genus HAPALEMUR I. Geoffroy St.-Hilaire, 1851",
    "Bamboo Lemurs, or Gentle Lemurs"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "There are three species (Meier et al. 1987; Petter and Petter-Rousseaux 1979; Rumpler and Dutrillaux 1978; Vuillaume-Randriamanantena, Godfrey, and Sutherland 1985; Wilson et al. 1989): H. griseus (bamboo lemur), eastern, northwestern, and west-central Madagascar; H. simus (broad-nosed gentle lemur), found in much of eastern Madagascar until at least 100 years ago, also known subfossil material from central and far northern Madagascar; H. aureus (golden lemur), southeastern Madagascar."
  ), collapse = "\n"),
  description = paste(c(
    "Head and body length is 260\u2013458 mm, tail length is 240\u2013560 mm, and weight is about 1.0\u20132.5 kg. The fur is soft and of moderate length. Coloration is brownish gray, reddish gray, orangish brown, grayish green, or reddish green above; it is darkest on top of the head. The underparts are whitish, buffy, gray, or yellowish. The head is globose, the muzzle is short, and the ears are short and hairy. The hands and feet are short and broad with large pads under the tips of the toes and fingers. All the teeth except the molars have a serrated cutting edge adapted for tough foods such as bamboo and other coarse vegetation."
  ), collapse = "\n"),
  anatomy = paste(c(
    "On the inner side of the wrist of H. griseus is a rough tract of skin over a gland. In the male this area is covered with spinelike processes, but in the female the processes are hairlike. H. simus does not possess such glandular areas."
  ), collapse = "\n"),
  ecology = paste(c(
    "Gentle lemurs seem to be restricted to humid forests and marshes where bamboos and reeds are abundant. They have been observed at all hours of the day but are most active in the evening and early morning. They can run quickly on the ground and jump considerable distances from branch to branch in the trees. H. simus is more terrestrial than H. griseus and often runs across the ground in the forest. The subspecies H. griseus alaotrensis, found at Lake Alaotra, apparently is semiaquatic and can swim well. The natural diet reportedly consists almost entirely of shoots and leaves (J.-J. Petter 1975; Petter and Peyrieras 1975). Population densities of 47\u2013120/sq km and defended group territories of 6\u201315 ha. have been reported for H. griseus, while a group of H. aureus maintained an exclusive territory of about 80 ha. (Harcourt and Thornback 1990). These animals are seen most frequently in groups of 3\u20135 individuals thought to be family units, comprising an adult male, 1 or 2 adult females, and 1 or 2 juveniles (Petter and Peyrieras 1975). H. griseus alaotrensis has been reported to form aggregations of up to 40 individuals when Lake Alaotra is at high water, though permanent group size may be no greater than that of other populations (Feistner and Rakotoarinosy 1993). Group sizes of 2\u20136 individuals and a mean group home range of 2 ha. for that subspecies were observed by Mutschler and Feistner (1995). There are numerous vocalizations, including a weak grunt to maintain group cohesion, a strong call for distant communication, and a very powerful \"creee\" in threat situations (Petter and Charles-Dominique 1979)."
  ), collapse = "\n"),
  plate_513 = paste(c(
    "Gentle lemur (Hapalemur griseus), photo by David Haring."
  ), collapse = "\n"),
  reproduction = paste(c(
    "Births of H. griseus in Madagascar have been reported to occur from late October to February and to always be of a single young (Harcourt and Thornback 1990; Petter and Peyrieras 1975). Records from Duke University, however, show that of four births in captivity one was of twins; gestation lasted 135\u201350 days (Klopfer and Boskoff 1979). One newborn weighed 32 grams (Hayssen, Van Tienhoven, and Van Tienhoven 1993). The young initially may be carried ventrally, but by 3 weeks of age they are riding on the mother's back. One captive infant was carried until 11 weeks and was weaned at 20 weeks (Steyn and Feistner 1994). A captive specimen was still living at 17 years (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995)."
  ), collapse = "\n"),
  status = paste(c(
    "All species of Hapalemur are listed as endangered by the USDI and are on appendix 1 of the CITES. The IUCN classifies H. simus, H. aureus, and H. griseus alaotrensis as critically endangered and H. griseus occidentalis, found in a small part of west-central Madagascar, as vulnerable. Mittermeier et al. (1994) estimated a population of more than 10,000 individuals for H. g. occidentalis, which is jeopardized by human destruction of forest habitat. The population of H. g. alaotrensis, consisting of about 7,500 animals, is threatened by burning of the reed beds in which it lives, draining of parts of Lake Alaotra for agricultural purposes, and hunting (Harcourt and Thornback 1990; Mutschler and Feistner 1995). H. g. alaotrensis also seems to be a popular pet (Feistner and Rakotoarinosy 1993). H. g. griseus, which occurs throughout the eastern forests of Madagascar, numbers more than 100,000; it is generally declining through loss of forest habitat and excessive hunting by people but may now occur at higher than original densities in certain areas where bamboo has replaced the original forest. A fourth subspecies (H. g. meridionalis) was recently reported to occur at one locality in the extreme southeast but was not accepted as a distinct form by Mittermeier et al. (1992, 1994) or Harcourt and Thornback (1990)."
  ), collapse = "\n"),
  simus_status = paste(c(
    "Skeletal remains indicate that H. simus may still have been present in the Ankarana region at the northern tip of Madagascar until less than 50 years ago, and there are some indications that it still exists there (Wilson et al. 1989). Otherwise H. simus and H. aureus are known to survive only in a few small areas east of Fianarantsoa in southeastern Madagascar, where they are critically endangered by logging, clearing of forest habitat for agriculture, and direct hunting by people (Meier and Rumpler 1987). Both species are estimated to number only about 1,000 individuals and are considered to be of the highest priority for conservation attention (Mittermeier et al. 1992)."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Hapalemur account, pp. 512-513",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Hapalemur_snapshot.csv")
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
