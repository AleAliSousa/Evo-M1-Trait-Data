# Nowak_1999_Loris_snapshot.R
#
# Snapshot for item Nowak_1999_Loris: the genus LORIS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 496-497 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Loris_pp496-497.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: SEVEN section blocks following the account's
# own structure and printed positions -- "plate_496" (the photo caption
# at the top of p. 496, printed above the account heading),
# "heading" (p. 496: the order/family/genus line and author line, the
# common name, and the taxonomy paragraph), "description" (p. 496: the
# measurements and colour paragraph), "ecology" (p. 496: the habitat
# paragraph, with the Hladik individual range), "reproduction"
# (p. 496: the social-habits paragraph -- the estrus, the mating and
# birth seasons, the narrative litter statement, and the Izard and
# Rasmussen captive-colony parameter list, which breaks off
# mid-word at the page turn with "in fe-"), "reproduction_497"
# (p. 497: the continuation -- the male maturity age and the Jones
# longevity sentence) and "status" (p. 497: the closing paragraph).
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("175\u2013264 mm",
#   "85\u2013348 grams", "29\u201340 days", "6\u20137 months"), and the
#   dashes stand as transcribed; the gestation stands in its
#   compressed printed form "166\u201369 days" (see the reader for its
#   expansion to 166-169).
# - The tail prints no measurement: "there is no external tail"
#   stands in the description block, and the tail is carried as zero
#   by the reader (see the reader).
# - One break crosses the pp. 496-497 turn: the colony parameter
#   sentence breaks mid-word ("10 months in fe-" / "males and about
#   18 months in males."). The fragments stand in their own blocks at
#   their printed positions.
# - The second slender-loris caption on p. 494 belongs to the
#   Pseudopotto/Arctocebus sequence and is NOT part of this account;
#   only the p. 496 caption stands here.
#
# The frozen snapshot is a CSV with one row per section:
#   section       plate_496, heading, description, ecology,
#                 reproduction, reproduction_497, status
#   locator       "Nowak 1999, Loris account, pp. 496-497" on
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
  plate_496 = paste(c(
    "Slender loris (Loris tardigradus), photo from New York Zoological Society."
  ), collapse = "\n"),
  heading = paste(c(
    "PRIMATES; LORISIDAE; Genus LORIS",
    "E. Geoffroy St.-Hilaire, 1796",
    "Slender Loris",
    "Petter and Petter-Rousseaux (1979) and Corbet and Hill (1992) recognized a single species, L. tardigradus, occurring in southern India below about 15\u00b0 N and in Sri Lanka. Groves (1989 and in Wilson and Reeder 1993) suggested that the three subspecies in Sri Lanka are sharply distinct and might represent full species. Goonan (1993) noted an apparent loss of reproductive viability when individuals from two of the Sri Lankan subspecies were joined in a captive group."
  ), collapse = "\n"),
  description = paste(c(
    "Head and body length is 175\u2013264 mm, there is no external tail, and weight is 85\u2013348 grams. The fur is soft, thick, and woolly and varies in coloration from yellowish gray to dark brown above, while the underparts are silvery gray to buff. Superficially this animal resembles the better-known slow loris (Nycticebus), but it is smaller and much more slenderly built. The great toes and thumbs are opposable to the other toes and fingers, thereby producing highly efficient grasping organs, and the limbs are very slender. The eyes are round and large, and the prominent ears are thin, rounded, and naked at the edges."
  ), collapse = "\n"),
  ecology = paste(c(
    "In Sri Lanka this species occurs both in montane forest, where temperatures are relatively low, and in deciduous forest in thick vegetation (Hladik 1979). The loris is arboreal and nocturnal, spending daylight hours sleeping on branches. It moves with a slow, stealthy climb, at least three limbs always grasping a support. It is almost always found on top of side branches, whereas Arctocebus sometimes rests by hanging below (Walker 1979). According to Roonwal and Mohnot (1977), it is capable of running at a fair pace on the ground but cannot swim. The diet is chiefly insectivorous but also includes shoots, young leaves, fruits with hard rinds, birds' eggs, and small vertebrates. When trying to catch prey, its method of attack is usually a cautious stalk followed by a quick grab with both hands. In Sri Lanka each individual utilizes approximately 1 ha. of forest (Hladik 1979)."
  ), collapse = "\n"),
  reproduction = paste(c(
    "According to Roonwal and Mohnot (1977), the slender loris usually lives alone or with a mate. Most reports indicate that it is aggressive, and when several individuals are kept together there initially is constant squealing and fighting, sometimes resulting in death. Eventually the animals become more tolerant of one another. Reported vocalizations are a \"growl\" indicating disturbance, a \"screech\" heard at night, a \"whistle\" probably expressing satisfaction upon meeting a mate, and loud distress and warning calls. Females apparently enter estrus twice a year and are receptive for about a week. In southern India mating reportedly takes place in April\u2013May and October\u2013November, and in Sri Lanka births have been recorded in May and December. There may be one or two young per birth. Studies of a captive colony (Izard and Rasmussen 1985) indicated no reproductive seasonality and the following parameters: estrous cycle, 29\u201340 days; gestation, 166\u201369 days; interbirth interval, 9.5 months; litter size, 1 young; lactation, 6\u20137 months; and sexual maturity, 10 months in fe-"
  ), collapse = "\n"),
  reproduction_497 = paste(c(
    "males and about 18 months in males. According to Marvin L. Jones (Zoological Society of San Diego, pers. comm., 1995), one individual lived in captivity for 15 years and 5 months and another was still living after 14 years and 5 months."
  ), collapse = "\n"),
  status = paste(c(
    "Schulze and Meier (1994) indicated that Loris may be endangered in India because its forest habitat has been reduced to isolated fragments and it is hunted for body parts that have alleged medicinal use. Much of its habitat in Sri Lanka also has been destroyed and it is absent from most areas even where suitable habitat seems to remain. Loris currently is classified as vulnerable by the IUCN and is on appendix 2 of the CITES."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Loris account, pp. 496-497",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Loris_snapshot.csv")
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
