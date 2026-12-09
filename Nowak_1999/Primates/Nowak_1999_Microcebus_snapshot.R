# Nowak_1999_Microcebus_snapshot.R
#
# Snapshot for item Nowak_1999_Microcebus: the genus MICROCEBUS
# account in Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press, printed pp. 505-507
# (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Microcebus_pp505-507.md and this
# script embeds it verbatim. Words hyphenated across line breaks were
# joined by the transcriber. Running heads are not part of the blocks.
#
# Layout of this snapshot: SIX section blocks following the account's
# own paragraph structure -- "heading" (p. 505: the order/family line,
# the genus heading, the author line, the common name, the 3-species
# list, and the first fragment of the systematics paragraph, which the
# page turn splits mid-sentence), "plate_506" (the p. 506 photo
# caption, printed between the two fragments of that sentence),
# "description" (p. 506: the systematics continuation, the
# measurements paragraph, the habitat paragraph, and the
# torpor-and-diet paragraph), "ecology" (p. 506: the density,
# home-range and group paragraph), "reproduction" (p. 506: the
# vocalizations and reproduction paragraph) and "status" (pp. 506-507:
# the closing conservation paragraph, split across the page turn
# mid-word -- "vulnera-" / "ble." -- the two fragments standing as
# separate lines, as filed).
#
# Printed forms kept exactly as printed:
# - Ranges in this account are printed with plain hyphens
#   ("125-50 mm", "39-98 grams", "1,300-2,600/sq km"), and the
#   hyphens stand as printed.
# - The head-body length of M. murinus and M. rufus is printed in
#   DESCENDING order, "usually 125-50 mm"; it stands as printed and
#   is never reordered or corrected (see the reader).
# - The systematics paragraph breaks across the pp. 505-506 page
#   turn mid-sentence ("...M. coquereli, is" / "here assigned to the
#   separate genus Mirza..."), with the photo caption printed
#   between the fragments; the fragments and the caption stand at
#   their printed positions.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, plate_506, description, ecology,
#                 reproduction, status
#   locator       "Nowak 1999, Microcebus account, pp. 505-507" on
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
    "PRIMATES; CHEIROGALEIDAE; Genus MICROCEBUS",
    "E. Geoffroy St.-Hilaire, 1828",
    "Mouse Lemurs",
    "There are three species (Mittermeier et al. 1994; Petter and Petter-Rousseaux 1979; Schmid and Kappeler 1994):",
    "M. murinus, western and southern Madagascar;",
    "M. myoxinus, west-central Madagascar;",
    "M. rufus, northern and eastern Madagascar.",
    "The distinction of M. myoxinus from M. murinus was recognized only recently. Still another species, M. coquereli, is"
  ), collapse = "\n"),
  plate_506 = paste(c(
    "Mouse lemur (Microcebus murinus), photo by Howard E. Uible."
  ), collapse = "\n"),
  description = paste(c(
    "here assigned to the separate genus Mirza (see account thereof) but has been retained in Microcebus by Groves (in Wilson and Reeder 1993) and some other authorities.",
    "In M. murinus and M. rufus head and body length is usually 125-50 mm, tail length is about the same, and weight is 39-98 grams. M. myoxinus, with a total length of 178-219 mm and a weight of 24-38 grams, is evidently the smallest of primates. All species usually have soft fur, a short snout, a rounded skull, prominent eyes and ears, long hind limbs, and a long tail. The upper parts are generally grayish in M. murinus, rufous brown with an orange tinge in M. myoxinus, and brownish in M. rufus. There is a dorsal stripe along the middle of the back, which is not always distinct, and a distinct white median nasal stripe. The underparts are white.",
    "Mouse lemurs live in forests and are associated with trees. They have been found to be most common in secondary forest and to construct spherical leaf nests in foliage or nest in hollow trees (Martin 1973). Mouse lemurs are agile and active at night, usually traveling along branches on all four legs, leaping at times, and using the tail as a balancing organ. On the ground M. murinus moves with frog-like hops (Martin 1973).",
    "Microcebus does not undergo true hibernation, but there is a decline in activity during the winter (June-September). From July to December fat accumulates in the tail, and then in the dry season the animals experience short periods of torpor with a decline in body temperature. The diet consists of insects, spiders, occasionally small frogs and lizards, a large amount of fruit, flowers, nectar, some gums and insect secretions, and leaves (Hladik 1979)."
  ), collapse = "\n"),
  ecology = paste(c(
    "Petter (1978) reported population densities of about 300-400/sq km for M. murinus. Pollock (1979) listed densities of up to 262/sq km for M. rufus and 1,300-2,600/sq km for M. murinus. Martin (1973) stated that the individual home range of both species is not more than 50 meters in diameter. Hladik, Charles-Dominique, and Petter (1980) reported home range not to exceed 2 ha. in dry forest and to be smaller in humid areas. Females form relatively stable groups, usually comprising two to nine individuals, that share a sleeping nest but forage alone at night. A male occasionally may be found with a group of females even outside of the breeding season. Males usually nest alone or in pairs (Martin 1973; Pollock 1979). A male's home range may overlap those of several females; ranges often are scent-marked with urine and feces (Mittermeier et al. 1994)."
  ), collapse = "\n"),
  reproduction = paste(c(
    "The vocalizations of M. murinus are very high-pitched but are known to include a variety of calls for seeking contact, mating, distant communication, alarm, and distress (Petter and Charles-Dominique 1979). Reproduction seems to be well known only for M. murinus (Doyle 1979; Hayssen, Van Tienhoven, and Van Tienhoven 1993; Van Horn and Eaton 1979). There is a restricted breeding season from August to March in Madagascar, but it shifts to the other half of the year among captive animals in the Northern Hemisphere. The estrous cycle usually lasts about 45-55 days, estrus 1-5 days. Gestation averages 60 (54-68) days. Litter size is normally two or three, the newborn weigh 5 grams each, and weaning occurs after 25 days. Sexual maturity is attained at 10-29 months by females and at 7-19 months by males. A captive M. murinus reportedly lived to an age of 15 years and 5 months (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995)."
  ), collapse = "\n"),
  status = paste(c(
    "Because of the general concern about the pace of habitat destruction in Madagascar, all species of Microcebus are listed as endangered by the USDI and are on appendix 1 of the CITES. The IUCN classifies M. myoxinus as vulnera-",
    "ble. Although M. murinus and M. rufus are still relatively common and may be the only Malagasy lemurs not undergoing a general decline, they are apparently losing habitat in some areas through logging and excessive grazing by cattle and goats (Richard and Sussman 1975). Information compiled by Mittermeier et al. (1992, 1994) suggests that M. murinus may still number in the hundreds of thousands, if not millions, of individuals but that M. myoxinus, which occupies a much smaller known range, may be vulnerable to extinction."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Microcebus account, pp. 505-507",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Microcebus_snapshot.csv")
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
