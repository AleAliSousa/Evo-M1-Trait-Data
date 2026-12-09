# Nowak_1999_Pithecia_snapshot.R
#
# Snapshot for item Nowak_1999_Pithecia: the genus PITHECIA account
# in Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 545-546 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Pithecia_pp545-546.md and this
# script embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: NINE section blocks following the account's
# own structure and printed positions -- "heading" (p. 545: the
# order/family/genus line and author line, and the common name),
# "taxonomy" (p. 545: the five-species lead-in and list),
# "taxonomy_note" (p. 545: the Hershkovitz paragraph on the old names
# hirsuta and monachus), "description" (p. 545: the measurements
# paragraph), "colour" (p. 545: the colour paragraph), "ecology"
# (p. 545: the habitat line and the long natural-history paragraph,
# ending mid-word at the page turn, "... small family groups com-"),
# "plate_546" (the p. 546 photo caption, printed between the
# fragments), "ecology_546" (p. 546: the paragraph's continuation,
# from "prising an adult pair ..." through the Jones longevity
# sentence) and "status" (p. 546: the closing conservation
# paragraph). The natural-history paragraph is one printed paragraph
# split across the pp. 545-546 page turn mid-word ("com-" /
# "prising") with the plate_546 caption between its fragments; the
# fragments stand at their printed positions, so no token is gained
# or lost (the Arctocebus / Cheirogaleus split-paragraph precedents).
# The Chiropotes caption at the foot of p. 546 belongs to the
# following account and is not part of this snapshot.
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("300\u2013705 mm",
#   "255\u2013545 mm", "700\u20131,700 grams", "7.5\u201330.0/sq km",
#   "8\u201313.5 ha", "163\u201376 days"), and the dashes stand as
#   transcribed.
# - The gestation stands in the snapshot EXACTLY as printed:
#   "163\u201376 days", the compressed form; it is not expanded here --
#   the expansion to 163-176 lives only in the reader's extraction
#   layer (see the reader header and the README).
# - Accents stand as printed: "P\u00e9rez-Hern\u00e1ndez" and "Pur\u00fas"
#   carry theirs; "Hernandez-Camacho" is printed without one.
# - The account begins in the right-hand column of p. 545, below the
#   end of the ALOUATTA account, and ends on p. 546; the following
#   genus is CHIROPOTES. No word or number in the account needed to
#   be marked [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, taxonomy_note, description,
#                 colour, ecology, plate_546, ecology_546, status
#   locator       "Nowak 1999, Pithecia account, pp. 545-546" on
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
    "PRIMATES; CEBIDAE; Genus PITHECIA Desmarest, 1804",
    "Sakis"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "There are five species (Bodini and P\u00e9rez-Hern\u00e1ndez 1987; Hershkovitz 1979, 1987b): P. pithecia, southern and eastern Venezuela, Guianas, northeastern Brazil; P. monachus, Amazon Basin of southern Colombia, Ecuador, Peru, and northwestern Brazil; P. irrorata, south of the Amazon River in western Brazil, southeastern Peru, and northern Bolivia; P. aequatorialis, known only from three areas in the upper Amazon Basin of eastern Ecuador and northeastern Peru; P. albicans, south bank of the Amazon between the Jurua and Pur\u00fas rivers in western Brazil."
  ), collapse = "\n"),
  taxonomy_note = paste(c(
    "According to Hershkovitz (1987b), the species now known as P. monachus was long called P. hirsuta, and the species now known as P. aequatorialis was previously identified as P. monachus."
  ), collapse = "\n"),
  description = paste(c(
    "Head and body length is 300\u2013705 mm, tail length is 255\u2013545 mm, and adult weight is generally 700\u20131,700 grams."
  ), collapse = "\n"),
  colour = paste(c(
    "P. monachus, P. irrorata, and P. aequatorialis are generally dark agouti in color with pale hands and feet. The underparts of P. aequatorialis vary from pale yellowish brown to rufescent; those of P. monachus and P. irrorata are predominantly blackish. The crown pelage of P. aequatorialis is short and stiff in males and long and lax in females, and the hood partly conceals the ears and face. P. albicans has a predominantly black back and tail, and the rest of the body is buffy to reddish. Male P. pithecia are uniformly blackish except that the crown, face, and throat are whitish to reddish; the hood does not cover the face. Female P. pithecia are predominantly blackish or brownish agouti and have a bright stripe extending from beneath each eye to the corner of the mouth or chin."
  ), collapse = "\n"),
  ecology = paste(c(
    "Sakis inhabit forests, usually at elevations of 210\u2013750 meters.",
    "They are essentially diurnal and wholly arboreal but sometimes descend to lower limbs of trees or even to bushes in search of food. Happel (1982) reported P. monachus to rest and feed mainly in the upper, emergent layers of the forest canopy, at heights of 15\u201324 meters, but to travel mostly at 10\u201319 meters. Sakis descend vertical supports tail first. They usually move about on all fours, but they are capable of making long leaps in trees and also have been observed running on horizontal branches in an erect posture with their arms held upward and their fingers extended. When alarmed, they can travel through trees with considerable speed. The pale-headed saki in its sleeping position coils up on a branch like a cat. Sakis, like many other monkeys, sometimes hang by their hind limbs when feeding. The diet consists of berries and other fruits, honey, leaves, flowers, small mammals such as mice and bats, and small birds. Sakis tear mammals and birds apart with their hands before eating them. In the Guianas, sakis have been observed going into tree hollows to collect bats, which they tore apart and skinned before eating. Neville et al. (1976) reported a population density of 7.5\u201330.0/sq km in Peru. Oliveira et al. (1985) reported that P. pithecia occurred at a density of 40/sq km in Brazil and that groups used home ranges of 8\u201313.5 ha. These authorities and others (Hernandez-Camacho and Cooper 1976; Izawa 1976; Mittermeier and Coimbra-Filho 1977) indicate that sakis may occur alone or in small family groups com-"
  ), collapse = "\n"),
  plate_546 = paste(c(
    "Saki (Pithecia pithecia), male, photo by Ernest P. Walker. Inset: saki (P. monachus), female, photo from Zoological Society of Philadelphia."
  ), collapse = "\n"),
  ecology_546 = paste(c(
    "prising an adult pair and several young. In Guyana, Vessey, Mortenson, and Muckenhirn (1978) found group size of P. pithecia to average 3.3 and range from 1 to 5 individuals. In Peru, Happel (1982) observed four groups of P. monachus with a mean size of 4.5. Sakis are usually silent in captivity but emit a loud and penetrating call in the wild. Nervous and melancholy in appearance, they are essentially gentle in disposition and have made affectionate pets. Well-developed young have been observed in Surinam at the beginning of the rainy season. Oliveira et al. (1985) indicated that a birth of P. pithecia evidently took place in late November or December. Johns (1986) recorded births of P. albicans in March, June, November, and December and noted that the young became totally independent after 6 months. Shoemaker (1982b) reported births of P. pithecia to occur throughout the year in captivity. He estimated the estrous cycle to last 18 days. A single young is produced. One infant was born to a male about 35 months old and a female about 26 months old. The gestation period of P. pithecia is 163\u201376 days (Eisenberg 1989). A specimen of P. pithecia living in the Pittsburgh Zoo at the end of 1994 was approximately 35 years old (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995)."
  ), collapse = "\n"),
  status = paste(c(
    "These monkeys are hunted for food and captured for use as pets but do not appear to be endangered in Brazil (Mittermeier and Coimbra-Filho 1977). Even P. albicans, with its very limited range, is reported to be common and not threatened (Johns 1986), though Mittermeier et al. (1986) warned that it should be carefully watched. All species are on appendix 2 of the CITES, and the IUCN classifies the subspecies P. monachus milleri, of Colombia, as vulnerable."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Pithecia account, pp. 545-546",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Pithecia_snapshot.csv")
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
