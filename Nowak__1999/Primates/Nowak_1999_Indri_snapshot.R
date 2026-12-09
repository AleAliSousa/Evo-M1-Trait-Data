# Nowak_1999_Indri_snapshot.R
#
# Snapshot for item Nowak_1999_Indri: the genus INDRI account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 524-525 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Indri_pp524-525.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: EIGHT section blocks following the
# account's own structure and printed positions -- "heading"
# (p. 524: the order/family/genus line with the author line, and the
# common name), "taxonomy" (p. 524: the single-species paragraph),
# "description" (p. 524: the measurements and pelage paragraph),
# "ecology" (p. 524: the habitat paragraph, ending mid-sentence at
# the page turn -- "... a melodious song can be heard"),
# "plate_525" (the p. 525 photo caption, "Indris (Indri indri),
# photos by Russell A. Mittermeier.", printed beneath the two
# photographs at the top of p. 525, BEFORE the continuation of the
# ecology paragraph), "ecology_525" (p. 525: the paragraph's
# continuation, from "by humans up to 2 km away." through the group
# paragraph, "... the female moves to a safe location."),
# "reproduction" (p. 525: from "A single young is born to the female
# at two- to three-year intervals." through the Doyle gestation and
# weaning sentence) and "status" (p. 525: the closing sentences,
# from "The indri is classified as endangered by the IUCN ..." to
# the end of the account). The ecology paragraph is one printed
# paragraph split across the pp. 524-525 page turn with the
# plate_525 caption standing between its fragments on the printed
# page; the fragments stand at their printed positions, so no token
# is gained or lost (the Arctocebus / Brachyteles split-paragraph
# precedents). The p. 525 matter after the continuation is split at
# sentence boundaries into ecology_525 / reproduction / status (the
# Brachyteles precedent). NOTE on the caption: in the filed
# transcription the caption is written after the account text; in
# this snapshot it stands at its PRINTED position, at the top of
# p. 525 before the continuation text.
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("610\u2013900 mm",
#   "50\u201364 mm", "6\u201310 kg", "9\u201316/sq km",
#   "17.7 ha. and 18.0 ha.", "300\u2013700 meters",
#   "40\u2013240 seconds", "1,000\u201310,000 individuals"), and
#   the dashes stand as transcribed.
# - The vocalization sentence spanning the page turn stands EXACTLY
#   as printed: "The most characteristic vocalization of the indri
#   is a melodious song can be heard by humans up to 2 km away" --
#   no relative pronoun is printed before "can be heard", and none
#   is supplied.
# - "ha." is printed with a full stop after "ha" in "17.7 ha. and
#   18.0 ha.", and the full stops stand.
# - The account begins on p. 524, below the Family Indriidae
#   introduction on the same page, and ends on p. 525; the
#   following genus is AVAHI. No word or number in the account
#   needed to be marked [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description, ecology,
#                 plate_525, ecology_525, reproduction, status
#   locator       "Nowak 1999, Indri account, pp. 524-525" on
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
    "PRIMATES; INDRIIDAE; Genus INDRI E. Geoffroy St.-Hilaire and G. Cuvier, 1796",
    "Indri"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "The single species, I. indri, now occurs in northeastern Madagascar from the vicinity of Sambava to the Mangoro River. Subfossil remains indicate that the range of this species once extended as far west as the Itasy Massif in central Madagascar and north to the Ankarana Range (Mittermeier et al. 1994)."
  ), collapse = "\n"),
  description = paste(c(
    "This is the largest living prosimian. Head and body length is 610\u2013900 mm, tail length is 50\u201364 mm, and weight is about 6\u201310 kg. The body is thickly covered with long, silky fur above, which becomes shorter beneath. Coloration is usually in patterns of grays, browns, and blacks, but there is variation. Some individuals are black, while others are almost or entirely white. The head, ears, shoulders, back, and arms are usually black. On the rump there is a large triangular patch of white, usually surrounded by black. The great toe is long and opposable, and the remaining toes are joined by a web as far as the ends of the first joint. The muzzle is small and nearly naked, the eyes are large, and the skin is black. Females have two mammae."
  ), collapse = "\n"),
  ecology = paste(c(
    "The indri inhabits coastal and montane rainforest from sea level to about 1,800 meters. It is diurnal and arboreal. It moves mainly by powerful leaps between large vertical stems and trunks (Walker 1979). On the ground it stands erect and usually progresses by jumps, holding its relatively short arms above its body. It is generally found in trees at heights of 2\u201340 meters, and 30\u201360 percent of its activity involves feeding. Activity begins two to three hours after dawn and continues until two to three hours before dusk, the period of daily activity being shorter in winter than in summer. Groups move 300\u2013700 meters in a day. The diet consists of leaves, flowers, and fruits (Pollock 1977, 1979). Population densities have been estimated at 9\u201316/sq km but are thought to be lower in some areas. The ranging areas of two groups were 17.7 ha. and 18.0 ha. A large central part of each ranging area constitutes a defended territory from which other groups are excluded. Defense is by adult males, which mark territories with urine and secretions from glands on the muzzle. The most characteristic vocalization of the indri is a melodious song can be heard"
  ), collapse = "\n"),
  plate_525 = paste(c(
    "Indris (Indri indri), photos by Russell A. Mittermeier."
  ), collapse = "\n"),
  ecology_525 = paste(c(
    "by humans up to 2 km away. Often there are loud singing sessions by several members of a group, with each song lasting 40\u2013240 seconds and consisting of a series of cries or howls. These calls probably function to unite groups, express territoriality, and convey information relative to age, sex, and reproductive availability of individuals (Pollock 1975, 1977, 1979, 1986). According to Pollock (1977), groups comprise two to five individuals, apparently small families with a mated adult pair and their offspring. There is frequent intragroup agitation and competition for food, and it has been observed that the female and young are dominant in such situations, easily displacing the adult male. Nonetheless, it is the male that is responsible for territorial defense, and during encounters with intruders the female moves to a safe location."
  ), collapse = "\n"),
  reproduction = paste(c(
    "A single young is born to the female at two- to three-year intervals. It is carried ventrally by the mother for a month or more and then rides on her back until about eight months. Adult size, and presumably full reproductive maturity, is attained at seven to nine years. Thalmann et al. (1993) indicated that births occur in May in the southern part of the range but in December and onward at one site near the northern edge of the range. Doyle (1979) listed the gestation period as 137 days and the time to weaning as 180 days after the birth."
  ), collapse = "\n"),
  status = paste(c(
    "The indri is classified as endangered by the IUCN and the USDI and is on appendix 1 of the CITES. Its range has been reduced and fragmented through the spread of slash-and-burn agriculture and the commercial logging of the forests on which it depends. Like other prosimians, it is protected by law in the Malagasy Republic, but unlike most others, it is also still protected through local custom in some areas (Harcourt and Thornback 1990). With a total wild population estimated at only 1,000\u201310,000 individuals and no captives being maintained, the indri was considered to be the highest priority for conservation attention by Mittermeier et al. (1992)."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Indri account, pp. 524-525",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Indri_snapshot.csv")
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
