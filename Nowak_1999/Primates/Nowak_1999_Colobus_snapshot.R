# Nowak_1999_Colobus_snapshot.R
#
# Snapshot for item Nowak_1999_Colobus: the genus COLOBUS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 604-606 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Colobus_pp604-606.md and this script
# embeds it verbatim. Words hyphenated across line breaks were joined
# by the transcriber, except the word split across the pp. 604-605
# page turn (see below). Running heads are not part of the blocks.
#
# Layout of this snapshot: NINE section blocks following the account's
# own paragraph structure and printed positions -- "heading" (the
# order/family line, the genus heading, the common name, the
# five-species list and the systematics paragraph, all p. 604),
# "description_604" (p. 604: the measurements and pelage paragraph,
# ending mid-word at the foot of p. 604 with "a con-"), "plate_604"
# (the p. 604 photo caption), "plate_605" (the p. 605 photo caption),
# "description" (p. 605: the continuation "spicuous white mantle ..."
# and the anatomy paragraph), "ecology" (p. 605: the habitat, diet and
# density paragraph; the Oates 1994 social-groups and home-range
# paragraph; the guereza groups paragraph closing with the McKey and
# Waterman satanas sentences), "reproduction" (p. 605: the
# reproduction paragraph, ending mid-sentence with "C. Hill (1975)
# reported that a specimen of C. polykomos died after"),
# "reproduction_606" (p. 606: the completion "spending 23 years and
# 6 months ...") and "status" (p. 606: the closing status paragraph).
#
# Printed forms kept exactly as printed:
# - Ranges in this account are printed with en dashes ("450\u2013720 mm",
#   "520\u20131,000 mm", "100\u2013500/sq km"), and the en dashes stand
#   as printed; comma thousands separators ("1,000 mm", "3,300
#   meters") likewise.
# - The pelage paragraph breaks across the pp. 604-605 page turn
#   mid-word ("a con-" / "spicuous"), with the two photo captions at
#   their printed positions around the fragments; the fragments stand
#   in their own blocks.
# - The C. Hill (1975) longevity sentence breaks across the
#   pp. 605-606 page turn mid-sentence ("died after" / "spending
#   23 years and 6 months ..."); both fragments stand in their own
#   blocks at their printed positions.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, description_604, plate_604, plate_605,
#                 description, ecology, reproduction,
#                 reproduction_606, status
#   locator       "Nowak 1999, Colobus account, pp. 604-606" on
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
    "PRIMATES; CERCOPITHECIDAE; Genus COLOBUS",
    "Illiger, 1811",
    "Black-and-white Colobus Monkeys",
    "There are five species (Dandelot in Meester and Setzer 1977; Oates and Trocco 1983; Rahm 1970a):",
    "C. satanas (black colobus), southern Cameroon, Equatorial Guinea, Gabon, island of Bioko (Fernando Poo);",
    "C. angolensis, northern Angola, Zaire, Uganda, Rwanda, Burundi, southern Kenya, Tanzania, northern Zambia;",
    "C. polykomos, Gambia to Ivory Coast;",
    "C. vellerosus, Ivory Coast to southwestern Nigeria;",
    "C. guereza (guereza), eastern Nigeria to Ethiopia and Tanzania.",
    "Some authorities regard Piliocolobus and/or Procolobus (see accounts thereof) as subgenera of Colobus. Most recent authorities, including Groves (in Wilson and Reeder 1993), have regarded C. vellerosus as a subspecies of C. polykomos, but Oates and Trocco (1983), on the basis of vocalizations and morphology, considered C. vellerosus to be a full species most closely related to C. guereza. Groves, Angst, and Westwood (1993) explained further that the supposed subspecies dollmani between the Sassandra and Bandama rivers in Ivory Coast, which has been reported to be morphologically intermediate to C. polykomos and C. vellerosus, actually represents a hybrid swarm formed when the latter species extended its range westward, genetically swamping the original population of C. polykomos."
  ), collapse = "\n"),
  description_604 = paste(c(
    "Head and body length is 450\u2013720 mm, tail length is 520\u20131,000 mm, and weight is 5.4\u201314.5 kg (Brandon-Jones 1984). C. satanas is entirely black; the other four species have some white markings. In C. polykomos the whiskers and chest are white, the rest of the body is black, and the tail is entirely white and not tufted. In C. vellerosus most of the body is black, but there are white thigh patches, the face is framed in a white mane, and the tail is entirely white and not tufted. In C. guereza there is a white beard, a con-"
  ), collapse = "\n"),
  plate_604 = paste(c(
    "Colobus monkeys (Colobus guereza), photo from San Diego Zoological Garden. Inset: C. guereza, photo from Bull. Amer. Mus. Nat. Hist."
  ), collapse = "\n"),
  plate_605 = paste(c(
    "Guereza (Colobus guereza), photo by Bernhard Grzimek."
  ), collapse = "\n"),
  description = paste(c(
    "spicuous white mantle extending from the shoulders to the lower back, and a large white tuft on the end of the tail. And in C. angolensis there are long white hairs around the face and on the shoulders, and the tail ends in a small white tuft. Infants are pure white at birth but gain the full adult markings by about 3.5 months of age (Napier and Napier 1985).",
    "Colobus has a slender body, a long tail, and prominent rump callosities. As in the langurs of Asia, a complex stomach is present and cheek pouches are absent. The thumb, which is small but present in the langurs, is suppressed and represented only by a tubercle in Colobus. The skull is somewhat prognathous, and the orbits are oval with narrow superciliary ridges (Napier and Napier 1967). The nostrils are more or less lengthened by an extension of the nasal skin and may nearly reach the mouth (Dandelot in Meester and Setzer 1977)."
  ), collapse = "\n"),
  ecology = paste(c(
    "Colobus monkeys are generally diurnal, highly arboreal residents of deep forests, but there is some variation. C. guereza may be found in dry, moist, or riparian forest either in lowlands or up to 3,300 meters; it is most abundant in secondary forest or along rivers. Where trees are not densely packed it frequently feeds and travels on the ground (Oates 1977b, 1977c). Colobus spends much of the day resting, and groups generally have a daily foraging path of only about 500 meters (Oates 1994). The diet consists mostly of leaves, but fruits and flowers are at least seasonally important. Population densities of 100\u2013500/sq km have been reported for C. guereza (Oates 1977a).",
    "According to Oates (1994), most populations of Colobus live in relatively small social groups, normally with a single fully adult male and 2\u20136 adult females. Groups with more than one male tend to be larger. Temporary aggregations of more than 300 C. angolensis have been observed. Permanent groups use a home range of up to 84 ha., at least part of which is a defended territory.",
    "Oates (1977b, 1977c) found C. guereza to live in small, highly cohesive social groups. There were usually 3\u201315 individuals per group, averaging about 9 in large forest blocks and 7 in riparian forest and small patches of forest. Most groups had a single fully adult male, but sometimes more than 1 male was present. There generally were also 3\u20134 adult females, plus young. The female membership seemed stable, but adult males sometimes were ousted by younger males that had either grown up within the group or moved in from the outside. Intragroup relations normally were friendly and were reinforced by considerable mutual grooming. Infants often were handled by individuals other than the mother. Relatively small home ranges were utilized, that of one group being about 15 ha. Either the entire home range or a core area therein was vigorously defended as a territory. Intergroup relations were usually agonistic, with most hostility being expressed by the adult males through gestures, vocalizations, displays of leaping, and occasional chasing and fighting. Some groups, however, did share water holes and other resources. There were loud nocturnal and dawn roaring choruses by adult males, probably as a means of spacing groups. McKey and Waterman (1982) reported an absence of early morning roaring in C. satanas. The annual home range in that species was found to be about 60 ha., and groups averaged about 15 individuals."
  ), collapse = "\n"),
  reproduction = paste(c(
    "There seems to be little or no reproductive seasonality in most populations of Colobus that have been studied. Sabater Pi (1973), however, reported that in Equatorial Guinea there apparently was a birth season in C. satanas extending from December to early April, coincident with the period of greatest fruit production. Oates (1977b) stated that each adult female C. guereza produced one young every 20 months. Hayssen, Van Tienhoven, and Van Tienhoven (1993) listed an estrus of 1\u20133 days, a gestation period of about 175 days, a birth weight of 820 grams, a lactation period of 6 months, and an age at sexual maturity of about 2 years for C. polykomos. Oates (1977c) determined that the age of full sexual maturity in C. guereza was at least 6 years for males and 4 years for females. C. Hill (1975) reported that a specimen of C. polykomos died after"
  ), collapse = "\n"),
  reproduction_606 = paste(c(
    "spending 23 years and 6 months in the San Diego Zoo and that the animal probably had been brought into captivity when it was 4\u20137 years old."
  ), collapse = "\n"),
  status = paste(c(
    "Oates (1977b) reported that all species of Colobus had declined drastically over the last 100 years, though C. guereza was not as seriously threatened as C. polykomos and C. satanas. The decline was caused initially by the international fur trade in the nineteenth century and subsequently by rapid human population growth and habitat destruction in Africa. All species are on appendix 2 of the CITES; the IUCN classifies C. satanas, C. vellerosus, and C. angolensis ruwenzorii (Rwanda, Uganda, eastern Zaire) as vulnerable, C. polykomos as near threatened; and the USDI lists C. satanas as endangered. This last species, according to Lee, Thornback, and Bennett (1988), has the most limited distribution of any species in the genus and is declining as a result of hunting for its meat and skin and loss of habitat to logging and agriculture. It seems unable to survive in secondary forest. According to Oates (1996), both C. satanas and C. vellerosus are among the most threatened primate species in Africa."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Colobus account, pp. 604-606",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Colobus_snapshot.csv")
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
