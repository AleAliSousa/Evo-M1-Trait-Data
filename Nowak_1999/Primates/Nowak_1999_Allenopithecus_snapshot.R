# Nowak_1999_Allenopithecus_snapshot.R
#
# Snapshot for item Nowak_1999_Allenopithecus: the genus
# ALLENOPITHECUS account in Nowak, R. M. (1999) Walker's Mammals of
# the World, 6th edition, Johns Hopkins University Press, printed
# pp. 576-577 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Allenopithecus_pp576-577.md and this
# script embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: FIVE section blocks following the account's
# own structure and printed positions -- "heading" (p. 576: the
# order/family/genus line, the common name, the single-species line
# and the taxonomy paragraph), "description" (p. 576: the measurements
# and colour paragraph and the Groves (1989) differences paragraph),
# "ecology" (p. 576: the baboon-resemblance and Gautier troops
# paragraph), "plate_577" (the p. 577 photo caption, followed as
# printed by the two sentences about the National Zoo captives) and
# "reproduction" (p. 577: the closing paragraph -- the birth weight,
# the weaning age, the longevity record and the status sentences).
#
# Printed forms kept exactly as printed:
# - The measurement ranges stand with the plain hyphens of the page
#   ("400-510 mm", "350-520 mm"), as transcribed.
# - The Groves (1989) paragraph prints "there is some facial
#   elongation" TWICE (once before the molar-teeth clause and once
#   after it). The duplication is a feature of the printed text and
#   stands twice here; it is not a transcription error.
# - The p. 577 caption block includes, as printed, the two sentences
#   about the National Zoo captives that follow the caption line.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, description, ecology, plate_577,
#                 reproduction
#   locator       "Nowak 1999, Allenopithecus account, pp. 576-577"
#                 on every row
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
    "PRIMATES; CERCOPITHECIDAE; Genus ALLENOPITHECUS Lang, 1923",
    "Allen's Monkey",
    "The single species, A. nigroviridis, inhabits northeastern Congo and western Zaire.",
    "Dandelot (in Meester and Setzer 1977), Lernould (1988), and some other authorities regarded Allenopithecus as a subgenus of Cercopithecus, but Gautier (1985), Hershkovitz (1977), and Thorington and Groves (1970) treated it as distinct, and Groves (1989) placed it in a subfamily entirely separate from that containing Cercopithecus."
  ), collapse = "\n"),
  description = paste(c(
    "Head and body length is 400-510 mm and tail length is 350-520 mm (Van Hoof in Grzimek 1990). Gautier (1985) reported strong sexual dimorphism in size, with an average weight of about 6 kg for males and 3.5 kg for females. The hair is slightly longer on the nape and shoulders than on the back and scant on the underparts, hands, and feet. The skin of the face is dark grayish brown to black but lighter around the eyes. Hairs on the sides of the face extend outward to form a ruff from the ears to the mouth. The general coloration above is grayish to almost black, sometimes with a yellowish tinge, and the underparts are light gray or whitish, sometimes speckled with black and yellow. The tail is dark above and lighter below.",
    "Groves (1989) observed that Allenopithecus differs from Cercopithecus, and shows some resemblance to Papio, as follows: the sexual area of the female's skin\u2014vagina, perineum, anus\u2014undergoes cyclic enlargement, being maximally swollen around the time of ovulation (there is no sexual swelling in Cercopithecus); the ischial callosities of adult males are fused across the midline (they are smaller and discrete in male Cercopithecus); there is some facial elongation; the molar teeth are large and have well-developed flare, a convexity of the buccal and lingual surfaces; and there is some facial elongation. Also unlike in Cercopithecus, the first and third lower molars of Allenopithecus have a small buccal cusplet between the anterior and posterior cusps."
  ), collapse = "\n"),
  ecology = paste(c(
    "The body of Allenopithecus is rather heavy; in appearance it is similar to Cercopithecus, but anatomically it bears some resemblance to the baboons. Allenopithecus apparently forages on the ground as the baboons do. Its diet is primarily frugivorous and insectivorous (Lee, Thornback, and Bennett 1988). It frequents swampy areas and probably goes into water freely. In Zaire, Gautier (1985) observed troops in swamp forests, with regular sleeping sites on riverbanks. These groups comprised more than 40 individuals, including several adult males."
  ), collapse = "\n"),
  plate_577 = paste(c(
    "Allen's monkey (Allenopithecus nigroviridis), photo by Ernest P. Walker. Captives appeared to enjoy wading in shallow water at the National Zoo in Washington, D.C. The animals there were friendly and comparable to Cercopithecus in behavior."
  ), collapse = "\n"),
  reproduction = paste(c(
    "The single young weighs about 200 grams at birth (Van Hoof in Grzimek 1990). Weaning occurs at 2.5 months (Hayssen, Van Tienhoven, and Van Tienhoven 1993). The record known longevity for Allenopithecus is 23 years (Jones 1982). The genus is classified as near threatened by the IUCN and is on appendix 2 of the CITES. Its numbers are thought to have declined in recent years, and remaining populations are threatened by hunting and habitat loss (Lee, Thornback, and Bennett 1988)."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Allenopithecus account, pp. 576-577",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Allenopithecus_snapshot.csv")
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
