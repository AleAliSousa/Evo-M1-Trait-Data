# Nowak_1999_Hypogeomys_snapshot.R
#
# Snapshot for item Nowak_1999_Hypogeomys: the genus HYPOGEOMYS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed p. 1437 (volume 2).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0002nowa_d2q4).
# This account was transcribed from the PAGE IMAGE only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Hypogeomys_p1437.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: FIVE section blocks for a SINGLE-PAGE account.
# The account is a single-species genus account (H. antimena) with no
# per-species sections; the blocks follow the account's own paragraph
# structure -- "heading" (the photo caption, which PRECEDES the genus
# heading on the printed page, then the heading and the common name),
# "description" (the occurrence, measurement and pelage paragraph),
# "ecology" (the habitat, burrow and diet paragraph),
# "social_reproduction" (the Cook et al. 1991 social-unit, territory and
# density paragraph, with the captive gestation and litter sentences) and
# "status" (the decline and range paragraph).
#
# Printed oddities kept exactly as printed:
# - The tail length "210-50 mm" is a DESCENDING range, evidently a
#   misprint; it stands verbatim and the reader carries it with no
#   numeric bounds.
# - The gestation "around 102-38 days" is likewise a descending range
#   as printed; kept verbatim, no numeric bounds.
# - The weight is printed in GRAMS ("about 1,000-1,500 grams"); the
#   reader converts it to kilograms under AdultBodyMass_kg with the
#   gram wording preserved (the Sus birth-weight precedent).
# - The territory (about 3.5 ha) and the density (48/ha) are printed
#   in hectares and are carried in hectares (HomeRange_ha; the
#   PopulationDensity_n_per_ha form of the Petaurus item), with no
#   conversion.
# - Ranges keep the transcription's en dashes and comma thousands
#   separators, as printed.
# - The printed list gives NO author/year for the single species: only
#   the genus heading ("HYPOGEOMYS Grandidier, 1869") carries
#   author/year.
# - The heading prints the family as MURIDAE, as in 1999; the modern
#   placement (Nesomyidae) stands in the worklist only, not here.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, description, ecology, social_reproduction,
#                 status
#   locator       "Nowak 1999, Hypogeomys account, p. 1437" on every row
#   section_text  the section's account text, verbatim, "\n" between
#                 lines
#
# Freeze rule: if the snapshot CSV already exists with different bytes, this
# script stops; a human must reconcile and replace it deliberately.
#
# Who read the values: AI assistant (Buddy), 2026-12-08, from the BookReader
# page image, per the method note above.
# Human visual check of snapshot: Pending human RA.

sections <- list(
  heading = paste(c(
    "Malagasy giant rat (Hypogeomys antimena), photo by F. Petter.",
    "RODENTIA; MURIDAE; Genus HYPOGEOMYS",
    "Grandidier, 1869",
    "Malagasy Giant Rat"
  ), collapse = "\n"),
  description = paste(c(
    "The single species, H. antimena, occurs around Morondava on the western coast of Madagascar (Misonne in Meester and Setzer 1977). This is the largest rodent in Madagascar. Head and body length is 300\u2013350 mm and tail length is 210\u201350 mm. Weight is about 1,000\u20131,500 grams (Veal 1992). The ears are large (50\u201360 mm). The pelage is harsh. The upper parts are gray, grayish brown, or reddish; the head is darkest. The limbs, hands, feet, and underparts are white. The dark tail is covered with stiff, short hairs. The hind foot is quite long and has relatively well developed claws."
  ), collapse = "\n"),
  ecology = paste(c(
    "This giant rat is known only from sandy coastal forests. It is a jumping and running rodent, strictly nocturnal in habit (Petter 1972). It apparently has about the same ecological role as a rabbit. It builds long, deep burrows and is thought to feed mainly on fallen fruit in the wild. Captives also have eaten other vegetation and invertebrates (Veal 1992)."
  ), collapse = "\n"),
  social_reproduction = paste(c(
    "In a study involving radio tracking and marking Cook et al. (1991) found Hypogeomys to apparently live in social units consisting of a mated pair plus their most recent offspring, which occupy the same burrow and use an exclusive territory averaging about 3.5 ha. A typical active burrow complex was about 5 meters in diameter and had one to six holes. Minimum population density in favorable habitat was 48/ha. Observations in captivity (Veal 1992) suggest a gestation period of around 102\u201338 days. The usual number of offspring seems to be one."
  ), collapse = "\n"),
  status = paste(c(
    "Unfortunately, the numbers and distribution of this unique mammal have declined sharply, because suitable habitat has been reduced through the cutting and burning of virgin forests (Grzimek 1975). Its total range is not more than 1,000 sq km (Cook et al. 1991). The IUCN now classifies it as endangered."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Hypogeomys account, p. 1437",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Hypogeomys_snapshot.csv")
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
