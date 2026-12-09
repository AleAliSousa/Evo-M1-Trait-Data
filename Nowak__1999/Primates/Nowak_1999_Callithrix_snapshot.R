# Nowak_1999_Callithrix_snapshot.R
#
# Snapshot for item Nowak_1999_Callithrix: the genus CALLITHRIX account
# in Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 564-566 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Callithrix_pp564-566.md and this
# script embeds it verbatim. Words hyphenated across line breaks were
# joined by the transcriber, except the word split across the
# pp. 564-566 page turn (see below). Running heads are not part of the
# blocks (the p. 565 running head "CALLITHRIX" is not embedded).
#
# Layout of this snapshot: FIVE section blocks following the account's
# own paragraph structure -- "heading" (the order/family line, the
# genus heading, the common name, the 17-species list and the
# systematics paragraph, all p. 564), "description" (p. 564: the single
# long paragraph of measurements, pelage, habitat, diet, groups and
# home ranges, social system, vocal repertoire and scent glands,
# ending mid-word at the foot of p. 564 with "Data cited by Hayssen,
# Van Tienhoven, and Van Tien-"), "plate_565" (the p. 565 plate
# caption), "reproduction" (p. 566: the continuation "hoven (1993)
# indicate that...", the jacchus reproduction set, the litter-size
# sentence, the young-carrying sentence and the genus life-span
# sentence) and "status" (p. 566: the closing status paragraph).
#
# Printed forms kept exactly as printed:
# - Ranges in this account are printed with en dashes ("180\u2013300 mm",
#   "0.5\u201328.0 ha."), and the en dashes stand as printed; comma
#   thousands separators ("2,500 individuals") likewise.
# - The Hayssen-cited sentence breaks across the pp. 564-566 page turn
#   mid-word ("Van Tien-" / "hoven (1993)"), with the plate page
#   between the fragments; the fragments stand in their own blocks at
#   their printed positions, the plate block between them.
# - The gestation of C. jacchus stands in its compressed printed form
#   "130\u201350 days"; see the reader for how it is carried.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, description, plate_565, reproduction, status
#   locator       "Nowak 1999, Callithrix account, pp. 564-566" on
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
    "PRIMATES; CALLITRICHIDAE",
    "Genus CALLITHRIX Erxleben, 1777",
    "Marmosets",
    "There are 17 named species (Coimbra-Filho and Mittermeier 1973b; Ferrari and Lopes 1992; Mittermeier, Schwarz, and Ayres 1992; Muskin 1984; Natori 1990, 1994; Rylands, Coimbra-Filho, and Mittermeier 1993; Rylands, Mittermeier, and Luna 1995): C. jacchus, eastern Brazil; C. penicillata, inland east-central Brazil; C. kuhli, southern Bahia and northeastern Minas Gerais in coastal eastern Brazil; C. geoffroyi, states of Esp\u00edrito Santo and Minas Gerais in coastal eastern Brazil; C. flaviceps, southern Esp\u00edrito Santo and Minas Gerais in coastal southeastern Brazil; C. aurita, states of Minas Gerais, Rio de Janeiro, and S\u00e3o Paulo in coastal southeastern Brazil; C. argentata, south of the western part of the Amazon River in eastern Brazil; C. leucippe, a small area between the Cupar\u00ed and Tapaj\u00f3s rivers in central Brazil; C. melanura, eastern Bolivia, northeastern Paraguay, and adjacent parts of southwestern Brazil; C. emiliae, states of Par\u00e1 and Matto Grosso in central Brazil; C. nigriceps, along the Madeira River in the states of Amazonas and Rond\u00f4nia in west-central Brazil; C. marcai, known only from near the confluence of the Aripuan\u00e3 and Roosevelt rivers in the state of Amazonas in central Brazil; C. intermedia, Guariba River Basin in the state of Amazonas in west-central Brazil; C. humeralifer, south of the Amazon and between the Tapaj\u00f3s and Canuma rivers in central Brazil; C. chrysoleuca, between the Aripuan\u00e3 and Canuma rivers in the state of Amazonas in central Brazil; C. mauesi, between the Urari\u00e1 and Mau\u00e9s rivers in the state of Amazonas in central Brazil; C. saterei, central Amazon region of Brazil.",
    "Rylands, Coimbra-Filho, and Mittermeier (1993) pointed out that an additional species, as yet unnamed but related to C. melanura and C. emiliae, occurs in much of the state of Rond\u00f4nia in west-central Brazil. They noted also that a large part of the state of Bahia on the coast of east-central Brazil is apparently occupied by a hybrid zone involving C. jacchus, C. penicillata, and C. kuhli. Coimbra-Filho, Pissinatti, and Rylands (1993) reported that there also has been natural hybridization involving C. geoffroyi, C. flaviceps, and C. aurita and that experiments in captivity have produced fertile hybrids between a number of the eastern Brazilian species. Partly on the basis of such hybridization, Hershkovitz (1975a, 1977) recognized only three valid species: C. jacchus, which would include C. penicillata, C. geoffroyi, C. flaviceps, C. aurita, and C. kuhli; C. argentata, which would include C. leucippe, C. melanura, C. emiliae, and probably C. nigriceps; and C. humeralifer, which would include C. intermedia, C. chrysoleuca, and probably C. mauesi. Groves (in Wilson and Reeder 1993) included emiliae, intermedia, leucippe, and melanura in C. argentata, and chrysoleuca in C. humeralifer. Groves, like some other authorities, also included Cebuella (see account thereof) in Callithrix."
  ), collapse = "\n"),
  description = paste(c(
    "Head and body length is 180\u2013300 mm, tail length is 172\u2013405 mm, and weight is usually 230\u2013453 grams. The general coloration of C. jacchus is agouti gray; its tail has alternating broad blackish and narrow pale bands. There are long tufts in front of, and often above and behind, the base of the ears, and these tufts, along with other areas of the head, vary among species as follows: C. penicillata, blackish circumauricular tufts, crown, and temples; C. geoffroyi, blackish circumauricular tufts, white or creamy crown and sides of face; C. jacchus, mostly white or grayish circumauricular tufts, blackish or brown forehead and temples; C. aurita, small white ear tufts, black throat, head, and cheeks; and C. flaviceps, small yellow to ochraceous ear tufts, other areas of head the same color. In C. argentata, the black-tailed or silvery marmoset, the pelage is fine and silky and silvery white, sometimes washed with gray or yellowish gray, especially on the back. The tail is black, contrasting sharply with the color of the body. The face and ears are devoid of hair and reddish in color. There is a complete absence of tufts, plumes, or other adornments. In C. humeralifer there are pronounced tassels on the ears. The entire pelage is predominantly whitish in the western part of the range of the species. In the east the tassels are silvery or buffy, the back is black flecked with white, the tail is black banded with silver, and the underparts are orange. In this and in Cebuella the lower canines are incisiform, barely extending beyond the adjacent incisors. Callithrix differs from Cebuella in its larger size and in cranial and dental features. These generally live in tropical or subtropical forests. They run and hop in trees and bushes and are capable of leaping. Their movements are usually quick and jerky. They are diurnal, sleeping at night in tree holes or other shelters. The diet includes insects, spiders, small vertebrates, birds' eggs, fruits, and tree exudates. Like Cebuella, they have specialized short lower canines for perforating tree bark and inducing the flow of gums and sap (Coimbra-Filho and Mittermeier 1977b; Mittermeier and Coimbra-Filho 1977). Reportedly more than 70 percent of the foraging time of C. jacchus involves the collection of such exudates (Bouchardet da Fonseca and Lacher 1984). C. penicillata also depends heavily on exudates; however, other species are less adapted for exploitation of such resources, and C. humeralifer and C. argentata are highly frugivorous (Rylands and de Faria 1993). Information summarized by Sussman and Kinzey (1984) indicates that these live in groups of about 4\u201315 individuals that have overlapping home ranges of 0.5\u201328.0 ha. and do not defend territories. Studies in captivity suggest that groups are dominated by a monogamous pair, but the mating system in the wild may be comparable to that described above in the account of Saguinus. Groups may contain several adults of each sex; generally only the dominant female breeds, but groups of C. jacchus with two reproductively active females have been observed (Digby and Ferrari 1993). Observations of C. jacchus show that ovulation in subordinate females is inhibited through suppression of necessary hormone secretions, perhaps in response to pheromones from the dominant female (Abbott, Barrett, and George 1993). Groups of C. jacchus appear to be extended families, and emigration seems less significant than it is in Saguinus (Digby and Barreto 1993). Dominance is maintained through aggressive interaction. The vocal repertoire includes a soft \"phee\" for contact, a louder \"phee\" for territorial expression, a \"tsee-tsee-tsee\" as an aggressive threat, and a high-pitched whistle as a warning signal. Callithrix has scent glands and utilizes them in the same manner described above in the account of Saguinus (Epple et al. 1993). Data cited by Hayssen, Van Tienhoven, and Van Tien-"
  ), collapse = "\n"),
  plate_565 = paste(c(
    "Short-tusked marmosets (Callithrix): A. Black ear-tufted marmoset (C. penicillata), photo by Ernest P. Walker; B. Silky marmoset (C. chrysoleuca), photo by Harald Schultz; C. Geoffroy's marmoset (C. geoffroyi), photo by Bernhard Grzimek; D. Black-tailed marmoset (C. argentata); E & F. White ear-tufted marmosets (C. jacchus), photos by Ernest P. Walker."
  ), collapse = "\n"),
  reproduction = paste(c(
    "hoven (1993) indicate that breeding is year-round in captivity but that births of C. jacchus in Brazil occur in late October\u2013November and late March\u2013April. Interbirth interval in that species is about 6 months, the estrous cycle is about 30 days, estrus lasts 2\u20133 days, the gestation period is around 130\u201350 days, birth weight is 20\u201335 grams, lactation lasts up to 100 days, and sexual maturity is attained at 11\u201315 months by males and 14\u201324 months by females. Litter size in C. jacchus is 1\u20134, with more than half of recorded births resulting in twins (Hershkovitz 1977). Callithrix carries and provisions its young for a shorter period than does Saguinus, and there is less involvement in this function by adults other than the mother (Tardif, Harrison, and Simek 1993). Life span in the genus seems to be about 10 years in the wild and up to 16 years in captivity."
  ), collapse = "\n"),
  status = paste(c(
    "The species C. aurita and C. flaviceps, found only along the rapidly developing southeastern coast of Brazil and each numbering fewer than 2,500 individuals, are classified as endangered by the IUCN and the USDI and are on appendix 1 of the CITES; all other species are on appendix 2. The IUCN also classifies C. geoffroyi, C. nigriceps, C. leucippe, and C. chrysoleuca as vulnerable. All of these species are jeopardized through destruction of their habitat by people. Oliver and Santos (1991) reported that C. flaviceps has the most limited distribution of any marmoset but that C. kuhli and C. geoffroyi remain relatively widespread. The small ranges of C. leucippe, C. nigriceps, and C. humeralifer are bisected by the new Trans-Amazonian Highway in Brazil and are being subjected to much clear-cutting to make way for cattle ranches (Ferrari and Queiroz 1994; Rylands, Coimbra-Filho, and Mittermeier 1993; Thornback and Jenkins 1982). Recent studies of C. flaviceps indicate that although it has lost most of its original habitat, it is adaptable to secondary forest and can be expected to survive with proper protection (Ferrari and Mendes 1991)."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Callithrix account, pp. 564-566",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Callithrix_snapshot.csv")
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
