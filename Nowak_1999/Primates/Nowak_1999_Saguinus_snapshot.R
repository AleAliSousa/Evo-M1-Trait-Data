# Nowak_1999_Saguinus_snapshot.R
#
# Snapshot for item Nowak_1999_Saguinus: the genus SAGUINUS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 560-563 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Saguinus_pp560-563.md and this script
# embeds it verbatim. Words hyphenated across line breaks were joined
# by the transcriber. Running heads are not part of the blocks.
#
# Layout of this snapshot: SIX section blocks following the account's
# own paragraph structure -- "heading" (p. 560: the order/family line,
# the genus heading, the common name, and the first two entries of the
# 12-species list), "description" (p. 561: the remaining ten species
# entries, the systematics paragraph, the measurements paragraph with
# Hershkovitz's sections and groups, the cranial-groupings paragraph,
# the habitat paragraph, and the ranging, density and home-range
# paragraph that breaks off mid-sentence at the foot of p. 561),
# "plate_562" (the p. 562 multi-species plate caption), "social"
# (p. 563: the one-word continuation "common." of the group-size
# sentence, the nigricollis assemblies sentence, the reported
# group-sizes paragraph, and the mystax social-structure paragraph
# with the scent-gland sentences), "reproduction" (p. 563: the
# reproductive-suppression paragraph, the Eisenberg / Gengozian
# reproduction paragraph closing with the genus birth weight, and the
# young-care paragraph closing with the three Jones longevity
# records) and "status" (p. 563: the closing USDI / IUCN paragraph).
#
# Printed forms kept exactly as printed:
# - Ranges in this account are printed with en dashes
#   ("175-310 mm", "10-13/sq km", "140-50 days"), and the en dashes
#   stand as printed; comma thousands separators ("1,000-2,000
#   meters") likewise.
# - One sentence breaks across the plate page: the oedipus group-size
#   sentence ends p. 561 with "with about 3-9 being most" and resumes
#   on p. 563 with "common."; the fragments stand in their own blocks
#   at their printed positions, with the plate block between them.
# - The fuscicollis gestation is printed in the compressed form
#   "140-50 days" (Gengozian, Batson, and Smith 1977); it stands as
#   printed in the snapshot (see the reader for how it is carried).
# - The geoffroyi home ranges are printed as two separate group
#   values ("26 ha. and 32 ha.", Dawson 1977) and the oedipus home
#   ranges as three ("7.8, 7.8, and 10 ha.", Neyman 1977); both stand
#   as printed (see the reader).
# - CORRECTION (2026-12-08): the status block's CITES sentence was
#   first transcribed ending at "appendix 1 of the CITES."; visual
#   re-verification against the p. 563 page image confirmed the
#   printed sentence continues ", and all other species are on
#   appendix 2." The snapshot text now carries the full sentence,
#   matching the corrected filed transcription.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, description, plate_562, social,
#                 reproduction, status
#   locator       "Nowak 1999, Saguinus account, pp. 560-563" on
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
    "PRIMATES; CALLITRICHIDAE; Genus SAGUINUS Hoffmannsegg, 1807",
    "Long-tusked Tamarins",
    "There are 12 species (Hershkovitz 1977; Moore and Cheverud 1992; Natori and Hanihara 1988; Rylands, Coimbra-Filho, and Mittermeier 1993; Skinner 1991; Thorington 1988; Wolfheim 1983):",
    "S. nigricollis, eastern Ecuador, southern Colombia, northeastern Peru, a small part of northwestern Brazil;",
    "S. fuscicollis, upper Amazonian region of eastern Ecuador, southern Colombia, eastern Peru, western Brazil, and northern Bolivia;"
  ), collapse = "\n"),
  description = paste(c(
    "S. tripartitus, eastern Ecuador, northeastern Peru, possibly Colombia;",
    "S. labiatus, middle Amazonian region of Brazil and adjacent fringes of southeastern Peru and northwestern Bolivia;",
    "S. mystax, eastern Peru, western Brazil, northwestern Bolivia, possibly southern Colombia;",
    "S. imperator, southeastern Peru, northwestern Bolivia, and adjacent parts of western Brazil;",
    "S. midas, Guianas, northern Brazil;",
    "S. inustus, southeastern Colombia and adjacent part of Brazil;",
    "S. bicolor, an area north of the Amazon in north-central Brazil;",
    "S. leucopus, north-central Colombia;",
    "S. oedipus, northwestern Colombia;",
    "S. geoffroyi, southeastern Costa Rica to extreme northwestern Colombia.",
    "Until recently this genus sometimes was known as Tamarin Gray, 1870, or Leontocebus Wagner, 1840. Rylands, Coimbra-Filho, and Mittermeier (1993) suggested that S. melanoleucus of the upper Juru\u00e1 River is specifically distinct from S. fuscicollis and that S. niger to the south of the Amazon River is specifically distinct from S. midas to the north, but they did not actually proceed with such designations. Morphological and genetic differentiation between the various subspecies of S. fuscicollis was discussed by Cheverud, Jacobs, and Moore (1993), Cheverud and Moore (1990), and Moore and Cheverud (1992) and was found to be pronounced in some cases, but no divisions at the specific level were indicated. Additional modifications of the above list as suggested by the work of Natori (1988) and Natori and Hanihara (1988, 1992) are discussed below.",
    "Head and body length is 175\u2013310 mm, tail length is 250\u2013440 mm, and weight is usually 225\u2013900 grams. Hershkovitz (1977) divided the species into a number of sections and groups depending largely on pelage. The following brief descriptions are based mainly on his detailed analysis. In the hairy-faced tamarin section the forehead, crown, cheeks, and temples are covered with long hairs. In the S. nigricollis group of this section there is no development of a mustache, but an area around the mouth is covered with short white hairs. The species of this group include S. nigricollis, which has uniformly dark-colored upper parts, and S. fuscicollis, which, except for extreme albinistic races, has upper parts with a trizonal pattern, there being a sharp division between the colorations of the mantle, saddle, and rump. According to Thorington (1988), S. tripartitus, which Hershkovitz considered to be a subspecies of S. fuscicollis, is distinguished from the latter by a golden, rather than dark red, mantle and a prominent chevron between and above the eyes. The S. mystax group of the hairy-faced tamarin section has a mustache as well as a white area around the mouth. The three species of this group are S. labiatus, with a poorly developed mustache, a black back marbled with silver, a golden or reddish crown, and mostly reddish underparts; S. mystax, with a well-developed but not particularly elongate mustache and a black crown and underparts; and S. imperator, the emperor tamarin, with a long white mustache that extends to the shoulders when laid back. The S. midas group of this section, with the one species S. midas, lacks the white area around the mouth and has a blackish face and orange or yellowish hands and feet.",
    "The mottled-face tamarin section includes only the species S. inustus. Its crown is densely haired, but the cheeks and sides of the face are naked, or nearly so. The face is mostly unpigmented and the pelage is melanistic.",
    "The bare-faced tamarin section also has a densely haired crown. The mostly naked face is black. The S. bicolor group of this section contains two species: S. bicolor, with yellowish or white forequarters sharply defined from the grayish brown hindquarters; and S. leucopus, with silvery hairs on the head, buffy brown upper parts, and white limbs. The S. oedipus group of this section, with the cotton-top marmosets S. oedipus and S. geoffroyi, has a general agouti pelage but a prominent crest of white hairs extending back over the head.",
    "Somewhat different groupings than those set forth by Hershkovitz are suggested by analyses of cranial and dental characters (Natori 1988; Natori and Hanihara 1988, 1992). These analyses place S. oedipus, S. geoffroyi, S. bicolor, and S. midas in one group of related species. Within that group, S. oedipus and S. geoffroyi have affinity with one another and S. bicolor and S. midas seem immediately related. The other eight species are placed in another group, with S. leucopus, S. imperator, S. nigricollis, S. fuscicollis, and S. tripartitus forming one monophyletic subgroup and S. inustus, S. labiatus, and S. mystax forming a second such subgroup of related taxa.",
    "Saguinus inhabits tropical forests, open woodlands, and secondary growth. It is diurnal and arboreal, moving through trees with rather quick and jerky movements. An individual S. midas jumped 20 meters from the top of a tree to the ground without injury. Neyman (1977) reported that S. oedipus slept in broad tree forks, began moving about 80 minutes after dawn, and entered the sleeping tree at 1630 to 1830 hours. Data from studies of different species summarized by Buchanan-Smith (1991) and Garber (1993) indicate that groups move about 1,000\u20132,000 meters per day. Garber also reported that the primary components of the diet of Saguinus now are known to be insects (especially large orthopterans), ripe fruits, plant exudates (sap, gums, resin), and nectar. Other foods include some tender vegetation, spiders, small vertebrates, and probably birds' eggs. With the exception of some of the smaller prey, animals are killed by a bite on the head.",
    "Freese, Freese, and Castro (1977) reported a population density of 30/sq km for S. fuscicollis in eastern Peru. Density of S. nigricollis in the upper Amazon of Colombia was 10\u201313/sq km, and groups had extensively overlapping home ranges of about 0.3\u20130.5 sq km (Izawa 1978). In a study of S. geoffroyi in the Panama Canal Zone, Dawson (1977) found a density of 20\u201330/sq km and home ranges of 26 ha. and 32 ha. In Colombia, Neyman (1977) estimated densities of 30\u2013180/sq km for S. oedipus and found well-defined home ranges of 7.8, 7.8, and 10 ha. Neighboring home ranges overlapped substantially, but contact between groups was agonistic. Hershkovitz (1977) observed that each troop of S. oedipus has a defended territory. Defense of an area is associated with its importance as a feeding site; overall reported group home range size for the various species is 8\u2013120 ha., with about 10\u201383 percent overlap between such ranges (Garber 1993). The investigations of Neyman (1977) indicate that groups of S. oedipus do not represent extended families. Such groups may consist of a dominant mated pair, their young of the year, and a transient complement of subordinate, probably young animals of both sexes. These subordinates sometimes form small groups of their own within the home range of the main groups. They enter and leave the main groups and possibly sometimes remain and rise to breeding position. The overall size range reported for groups of S. oedipus is 1\u201319, with about 3\u20139 being most"
  ), collapse = "\n"),
  plate_562 = paste(c(
    "Long-tusked marmosets, or tamarins (Saguinus): A. Pied marmoset (S. bicolor), photo by Harald Schultz; B. White-lipped marmoset (S. nigricollis), photo by Ernest P. Walker; C. Geoffroy's marmoset (S. geoffroyi), photo from New York Zoological Society; D. Emperor marmoset (S. imperator), photo from New York Zoological Society; E. Yellow-handed marmoset (S. midas), photo by Ernest P. Walker; F. Cotton-top marmoset (S. oedipus), photo by Ernest P. Walker."
  ), collapse = "\n"),
  social = paste(c(
    "common. Izawa (1978) reported much the same social arrangement for S. nigricollis and observed that 2\u20133 family groups often joined to form assemblies of 10\u201320 individuals that usually remained together for less than a day.",
    "Reported group sizes in some other species of Saguinus are: S. nigricollis, 5\u201310; S. fuscicollis, 2\u201340; S. labiatus, 5\u201310; S. imperator, 1\u20133; S. midas, 1\u201320; and S. leucopus, 3\u201312 (Buchanan-Smith 1991; Freese, Freese, and Castro 1977; Hernandez-Camacho and Cooper 1976; Neyman 1977). Castro and Soini (1977) stated that S. mystax lives in parental groups of 2\u20136 individuals, the largest comprising an adult pair, 2 subadults, and 2 dorsally carried young. Garber, Moya, and Malaga (1984) and Garber (1993) reported a somewhat different social structure for this species, with groups of 3\u201311 individuals, including a single breeding female and 1 or 2 other adult females but up to 3 reproductively active males. The female may mate with each of the males, and all of the latter assist in caring for the young. There is frequent migration of adults and subadults between groups. Most troops of S. mystax have been observed to travel together with bands of S. fuscicollis in apparently stable associations. Garber and Teaford (1986) suggested that such mixed troops were able to utilize information obtained by both species relative to location and productivity of food sources and thus to increase foraging efficiency. Epple et al. (1993) reported that Saguinus possesses specialized scent glands in the gular-sternal region of the mid-chest and the area surrounding the genitalia. Secretions from these glands, together with urine and other discharges, are rubbed or deposited in various places to mark territories and convey information about identity, social status, sexual receptivity, and other factors."
  ), collapse = "\n"),
  reproduction = paste(c(
    "A common characteristic of tamarin groups is the suppression of reproductive activity in all but the dominant female member. This effect results from a combination of inhibitory behavior by the dominant and loss of ovulatory capacity in the subordinate (Abbott, Barrett, and George 1993). Nonetheless, tamarins generally display minimal intragroup aggression, with a marked degree of cooperation and tolerance, even by sexually active males towards one another (Caine 1993). Hernandez-Camacho and Cooper (1976) stated that there is a tendency to seasonal reproduction in the species S. leucopus and S. oedipus. Hershkovitz (1977) noted that in many years of observation of S. geoffroyi in Panama and Colombia pregnant females and suckling young were found only from January to June. Eisenberg (1977) cited studies showing that the estrous cycle in this species is about 15 days, gestation lasts about 140 days, litter size is usually 2, and sexual maturity is attained at about 18 months in females and 24 months in males. According to Gengozian, Batson, and Smith (1977), gestation in S. fuscicollis is estimated at 140\u201350 days; births in captivity have occurred in every month, with a peak from March to May; and 75 percent of births have been of twins, 20 percent single, and 5 percent triplets. Birth weight in Saguinus is 25\u201355 grams (Hayssen, Van Tienhoven, and Van Tienhoven 1993).",
    "In Saguinus the father and sometimes other adult members of a group assist at birth, receiving and washing the young. The newborn have a coat of short hair and are helpless. They cling tightly with their hands and feet to the body of the mother or father. The father transfers the young to the mother at feeding time and then accepts them from the mother again after feeding. This behavior, which is common among callitrichids, takes place every two to three hours and lasts about half an hour. At about 21 days the young begin to explore nearby surroundings, but they continue to ride on the backs of the parents until they are about 6\u20137 weeks of age. At 4 weeks they begin to accept soft food in addition to their mother's milk. Several members of a group besides the mother and father may help carry and provision the young, such communal roles apparently being more important in Saguinus than in Callithrix (Tardif, Harrison, and Simek 1993). According to Marvin L. Jones (Zoological Society of San Diego, pers. comm., 1995), a captive specimen of S. imperator lived for more than 20 years, one of S. fuscicollis lived for about 24 years, and one of S. oedipus lived for nearly 25 years."
  ), collapse = "\n"),
  status = paste(c(
    "The USDI lists the species S. bicolor, S. oedipus, and S. geoffroyi as endangered and S. leucopus as threatened. Those four species also are on appendix 1 of the CITES, and all other species are on appendix 2. The IUCN classifies the species S. oedipus and the subspecies S. bicolor bicolor, of central Brazil, as endangered, noting that each has a population of fewer than 2,500 individuals and is continuing to decline. The IUCN also designates the species S. leucopus and the subspecies S. nigricollis hernandezi, of southern Colombia, and S. imperator imperator, found in a small area where Bolivia, Brazil, and Peru come together, as vulnerable; each has an estimated surviving population of fewer than 10,000. Clearing of forest habitat by people is the main problem for all these forms, and populations of S. oedipus also were depleted through taking for the animal trade. S. oedipus already has lost most of its habitat, and it is unlikely that many remaining tracts of forest are large enough to maintain populations (Thornback and Jenkins 1982). Rylands, Coimbra-Filho, and Mittermeier (1993) expressed particular concern for S. bicolor bicolor, which occupies a very small range near the large city of Manaus. They also considered the subspecies S. fuscicollis melanoleucus and S. f. acrensis, confronted with rapid development in the Brazilian state of Acre, as vulnerable."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Saguinus account, pp. 560-563",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Saguinus_snapshot.csv")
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
