# Nowak_1999_Eulemur_snapshot.R
#
# Snapshot for item Nowak_1999_Eulemur: the genus EULEMUR account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 517-521 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Eulemur_pp517-521.md and this script
# embeds it verbatim. Words hyphenated across line breaks were joined
# by the transcriber. Running heads are not part of the blocks.
#
# Layout of this snapshot: FIVE section blocks following the account's
# own paragraph structure -- "heading" (p. 517: the order/family line,
# the genus heading, the common name, the five-species list with the
# Black lemurs photo caption at its printed position inside the list,
# and the systematics paragraph, which breaks off at the foot of
# p. 517 on the words "Tattersall (1993)"), "description" (p. 518:
# the Crowned lemur photo caption, the continuation of the
# systematics paragraph, the measurements paragraph with the mammae
# sentence, the distinguishing-characters paragraph and the
# habitat/behaviour paragraph), "ecology" (pp. 519-520: the
# Red-bellied lemur photo caption, the Sussman study and population
# density paragraph, the territorial/home-range paragraph, which
# breaks off at the foot of p. 519 on the words "a rich repertoire
# of", the Black lemurs photo caption, the Mongoose lemur photo
# caption, the calls paragraph with the opening of the
# social-organization text, the Brown lemur photo caption, and the
# social-organization continuation), "reproduction" (p. 520: the
# reproduction paragraph, with the Doyle gestation list, the Hayssen
# birth-weight and estrous figures, the Doyle weaning and maturity
# figures, the coronatus sentences and the longevity sentence) and
# "status" (p. 521: the Red-bellied lemur photo caption and the
# IUCN/USDI paragraph with the subspecies population estimates).
#
# Printed forms kept exactly as printed:
# - Ranges in this account are printed with plain hyphens
#   ("380-500 mm", "50-500/sq km", "4-17"), and the hyphens stand as
#   printed; comma thousands separators ("900-1,000/sq km",
#   "1,000-10,000") likewise.
# - The fulvus daily-foraging figure stands as printed, "about
#   125-50 meters" -- a probable misprint for 125-150, kept as
#   printed and never corrected (see the reader and README).
# - The account sometimes uses the old Lemur combinations for
#   Eulemur species ("L. coronatus", "L. rubriventer", "L. macaco
#   flavifrons", "L. mongoz"); they stand in the snapshot as printed.
#   The density sentence also names Lemur catta, which is not a
#   species of this account.
# - The photo captions stand at their printed positions, in the
#   plain form in which they stand in the filed transcription.
# - Two passages break across page turns mid-sentence and stand as
#   fragments in their own blocks: the systematics paragraph
#   (p. 517 "... Tattersall (1993)" -> p. 518 "and Tattersall and
#   Schwartz (1991) ...") and the repertoire sentence (p. 519
#   "... a rich repertoire of" -> p. 520 "calls for contact, ..."),
#   and the social-organization paragraph likewise breaks at the
#   p. 519/520 turn ("These groups appeared" -> "cohesive and
#   peaceful, ..."), with the Brown lemur caption between the
#   fragments at its printed position.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, description, ecology, reproduction, status
#   locator       "Nowak 1999, Eulemur account, pp. 517-521" on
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
    "PRIMATES; LEMURIDAE",
    "Genus EULEMUR",
    "Simons and Rumpler, 1988",
    "Lemurs",
    "There are five species (Harcourt and Thornback 1990; Mittermeier et al. 1994; Petter and Petter-Rousseaux 1979; Tattersall 1982, 1993):",
    "E. coronatus (crowned lemur), extreme northern Madagascar;",
    "E. rubriventer (red-bellied lemur), eastern rainforest zone of Madagascar;",
    "Black lemurs (Eulemur macaco), photo by Bernhard Grzimek.",
    "E. macaco (black lemur), northwestern Madagascar north of Narinda Bay;",
    "E. mongoz (mongoose lemur), northwestern Madagascar south of Narinda Bay, Moheli and Anjouan islands in the Comoros (probably introduced);",
    "E. fulvus (brown lemur), Madagascar, Mayotte Island in the Comoros (probably introduced).",
    "These species usually have been placed in the genus Lemur, but Simons and Rumpler (1988) concluded that they should be put in a genus different from the type species of Lemur, L. catta, and proposed the name Eulemur for such a genus. Almost simultaneously, Groves and Eaglen (1988) independently came to a similar conclusion, proposing the name Petterus for the same group of species. Most subsequent authorities, including Groves (in Wilson and Reeder 1993), have accepted Eulemur as the appropriate name, though Corbet and Hill (1991) used Petterus. Based on detailed analyses of craniodental characters, Tattersall (1993)"
  ), collapse = "\n"),
  description = paste(c(
    "Crowned lemur (Eulemur coronatus), photo by David Haring.",
    "and Tattersall and Schwartz (1991) recommended that the species of Eulemur be restored to the genus Lemur. However, Eulemur was maintained as a separate genus by Crovella, Montagnon, and Rumpler (1993), Shedd and Macedonia (1991), and Mittermeier et al. (1992, 1994). Matings between E. fulvus and some other species of Eulemur have resulted in fertile offspring (Ratomponirina, Andrianivo, and Rumpler 1982; Tattersall 1993).",
    "The species are allopatric, except for E. fulvus, which overlaps all the others and is well differentiated from them. According to Tattersall (1982), its head and body length is 380-500 mm, tail length is 465-600 mm, weight is 2.1-4.2 kg. In the other four species head and body length is 300-450 mm, tail length is 400-640 mm, weight is about 2-3 kg. The tail is slightly shorter than the head and body in some forms but longer in others. The fur is soft and relatively long, there is a pronounced ruff about the neck and ears. The coloration varies considerably. Some forms are speckled reddish brown or gray; others are more or less reddish, brownish, or blackish throughout. In E. macaco males are usually black, females, brown. The upper parts are usually gray or brown, the underparts are paler, the tail often darkens distally. The face is usually dark, though there may be light patches above the eyes. In some subspecies the head is mostly white or pale gray, in some the ears are tufted. All subspecies have mystacial, submental, superciliary, and carpal vibrissae, and in all the face is clothed in short hair except at the tip of the muzzle. The circumanal region is distinguished by an area of naked, wrinkled, glandular skin. Females have one or two pairs of mammae, though only the anterior pair are functional.",
    "According to Simons and Rumpler (1988), Eulemur differs from Varecia in having a hairy, not naked, scrotum. Eulemur lacks the antebrachial and brachial glands of Hapalemur but possesses perianal glands not seen in Varecia, Lemur, or Hapalemur. It is further distinguished from Lemur by a suite of dental characters that include smaller third upper and lower molars, distinct protostyle development on the first and second molars, a more developed anterior basin in the posterior lower premolars, and more continuous crests in the trigonids and talonids of the molars. Groves and Eaglen (1988) added that Eulemur is unique among the Lemuridae in having the paranasal air sinuses much dilated and the interorbital region projecting above the plane of the remainder of the skull roof, creating a bubblelike effect in its cranial profile. Eulemur resembles Varecia in the reduction of the anterior upper premolar and in lacking any lingual outlet for the talonid basin. Schwartz (1991) pointed out that Eulemur shares numerous other cranial and dental characters with Varecia and Lemur (see account thereof).",
    "All species are arboreal forest dwellers. L. coronatus occurs mainly in dry forest and L. rubriventer in rainforest, but all species show some adaptability to various habitats, including moderately disturbed areas (Harcourt and Thornback 1990). Lemurs are active, quadrupedal animals that run and walk on horizontal and diagonal branches and are capable of leaping to and from vertical and horizontal supports. Resting postures range from sitting upright to lying sprawled on a horizontal branch. Movement on the ground is normally quadrupedal walking, running, or galloping, but short bouts of bipedal running have been observed (Walker 1979). Most activity is diurnal, but all species are sometimes active at night. E. mongoz has been found to be exclusively nocturnal in some places in Madagascar and the Comoros but largely diurnal in others; its shift from day to night activity may coincide with the transition from the rainy to the dry season (Harcourt and Thornback 1990; Harrington 1978; Tattersall 1978a). The diet of Eulemur consists largely of flowers, fruits, and leaves (Tattersall 1982). E. macaco also is known to eat bark, E. mongoz feeds extensively on nectar (Harcourt and Thornback 1990). Captive E. macaco will accept meat (Kolar in Grzimek 1990)."
  ), collapse = "\n"),
  ecology = paste(c(
    "Red-bellied lemur (Eulemur rubriventer), photo by Russell A. Mittermeier.",
    "In a study in southwestern Madagascar, Sussman (1975, 1977) found E. fulvus to live in troops averaging 13.4 animals, each troop occupying a home range of about 25 ha., and covering about 125-50 meters in its daily foraging. The diet consisted predominantly of kily leaves; when available, fruit and flowers were preferred. The animals moved about mainly in the upper levels of the trees and only occasionally descended to the ground. It foraged mainly in the afternoon and slept at night in dense foliage (Sussman 1975, 1977). Based on home range estimates, Mittermeier et al. (1994) estimated population densities of 30/sq km for E. fulvus, 200/sq km for E. macaco, 100/sq km for E. mongoz, 50/sq km for E. rubriventer, and 200/sq km for Lemur catta; they pointed out that actual densities in E. rubriventer and Lemur catta would be higher (Mittermeier et al. 1994). Population densities of 50-500/sq km for E. fulvus have been reported in Madagascar and 900-1,000/sq km on Mayotte (Tattersall 1977a, 1982), 58-200/sq km for E. macaco (Colquhoun 1993; Tattersall 1982), 350/sq km for E. mongoz (Wolfheim 1983), and 50-500/sq km for E. coronatus (Harcourt and Thornback 1990; Mittermeier et al. 1994).",
    "Lemurs appear to be territorial. A group of 12 E. fulvus utilized an area of 7 ha. in northwestern Madagascar (Harrington 1975). Other studies of that species have indicated home ranges as large as 14 ha. (Mittermeier et al. 1994). Groups of 5-14 E. macaco occupied ranges of 3.5-7.0 ha. (Colquhoun 1993). In E. fulvus and E. mongoz home ranges overlap extensively, but troops avoid one another or engage in disputes over feeding areas through vocalization and gestures (Harrington 1975; Sussman 1975; Tattersall 1978a). There is a rich repertoire of",
    "Black lemurs (Eulemur macaco), Ernest P. Walker. Insets: E. mongoz, photos from Histoire physique, naturelle et politique de Madagascar, Alfred Grandidier.",
    "Mongoose lemur (Eulemur mongoz), photo by David Haring.",
    "calls for contact, greeting, territorial expression, threats, and alarm (Petter and Charles-Dominique 1979). Social organization in Eulemur is variable. In southwestern Madagascar 18 groups of E. fulvus contained an average of 9.4 (4-17) individuals. These groups appeared",
    "Brown lemur (Eulemur fulvus), photo by David Haring.",
    "cohesive and peaceful, agonistic activity was rare, and no dominance hierarchy was observed (Harrington 1975; Sussman 1975, 1977). On Mayotte Island, Tattersall (1977a) found group size to average 9.1 (2-29) individuals, but the groups changed in composition from day to day. Investigation of E. macaco indicates a group size of 4-15 individuals, leadership by a female, and some exchange of adults between troops (Pollock 1979). At least in some areas, E. mongoz has been found to live in small family groups comprising a permanently bonded adult pair and not more than 2 young (Pollock 1979; Tattersall 1978a). E. rubriventer has been observed in groups of 5 or fewer individuals (Pollock 1979). L. coronatus and L. rubriventer generally occur in groups of 2-10 animals, including several adults of both sexes (Harcourt and Thornback 1990)."
  ), collapse = "\n"),
  reproduction = paste(c(
    "It seems likely that all species of Eulemur throughout Madagascar mate from about April to June, have a gestation period of about 4.5 months, and give birth from August to October, just before or at the beginning of the rainy season (Petter 1965; Pollock 1979). In any one area, however, mating and births may be synchronized to occur within a period of a few days (Jolly 1966). Doyle (1979) listed the following precise gestation periods: E. fulvus, 117 days; E. macaco, 127 days; E. mongoz, 128 days; and E. rubriventer, 127 days. Hayssen, Van Tienhoven, and Van Tienhoven (1993) listed birth weights of 60-70 grams, estrous cycles of about 1 month, and estrus lengths of 1-2 days. There usually is a single young, though twins are not rare. The first four weeks of life the young grips the mother's fur and rides ventrally in a transverse position; subsequently it rides on her back (Tattersall 1982). Young E. rubriventer frequently are carried by the father (Mittermeier et al. 1994). Doyle (1979) reported weaning to occur at 135 days and sexual maturity to be attained at 548 days in E. fulvus and E. macaco. In L. coronatus, which seems to have a few unusual characteristics, gestation is 125 days, some births evidently occur in January and May, twins appear to be as common as singletons, and both males and females reach sexual maturity at 20 months (Harcourt and Thornback 1990). Lemurs thrive in captivity and are often exhibited in zoos. A specimen of E. fulvus lived to more than 36 years and a captive hybrid E. macaco X E. fulvus survived 39 years (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1992)."
  ), collapse = "\n"),
  status = paste(c(
    "Red-bellied lemur (Eulemur rubriventer), photo by David Haring.",
    "All species of Eulemur are listed as endangered by the USDI and on appendix 1 of the CITES. The IUCN classifies most species and subspecies of the genus. Those classifications, together with population estimates (Mittermeier et al. 1992, 1994), are: E. fulvus albifrons (found in northeast Madagascar), more than 100,000; E. fulvus albocollaris (southeast), endangered, 1,000-10,000; E. fulvus collaris (southeast), vulnerable, 10,000-100,000; E. fulvus fulvus (northwest and east-central), more than 100,000; E. fulvus mayottensis (Mayotte Island, not recognized as a valid taxon by Mittermeier et al.), fewer than 25,000; E. fulvus rufus (west and southeast), more than 100,000; E. fulvus sanfordi (extreme north), vulnerable, 10,000-100,000; E. macaco flavifrons, critically endangered, 100-1,000; E. macaco macaco, vulnerable, 10,000-100,000; E. mongoz, vulnerable, 1,000-10,000; E. coronatus, vulnerable, 10,000-100,000; E. rubriventer, vulnerable, 10,000-100,000. All of these populations are considered to be declining through loss of forest habitat to industrial activity, logging for local use and export, plantations, and slash-and-burn agriculture (Mittermeier et al. 1992, 1994; Richard and Sussman 1975; Wolfheim 1983). The relatively high population densities reported in field studies may be misleading in that they generally apply only to small, protected reserves. In addition to habitat destruction, certain forms are reportedly threatened by intensive hunting and trapping for use as food and because of their alleged raids on crops. Harcourt and Thornback (1990) reported the following for some of the most critically endangered forms: L. coronatus has less than 1,300 sq km of suitable habitat remaining, the area is rapidly being reduced and fragmented by logging, burning, and grazing, and poaching is rampant; L. macaco flavifrons has an even smaller area of natural habitat, most of which has been converted to agriculture; the mainland population of L. mongoz is declining as forests are cleared for pastures and charcoal production. The populations of E. mongoz and E. fulvus on the Comoro Islands, which probably were introduced through human agency long ago, face the same threats as those faced by the lemurs in Madagascar (Tattersall 1977b). In addition, there appears to have been a recent increase in the frequency of cyclones striking the islands, which have a devastating effect on the remaining natural vegetation (Harcourt and Thornback 1990). The estimated number of E. fulvus on Mayotte fell from about 50,000 in 1975 to less than half that in 1991 (Mittermeier et al. 1994)."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Eulemur account, pp. 517-521",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Eulemur_snapshot.csv")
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
