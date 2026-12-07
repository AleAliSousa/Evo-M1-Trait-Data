# Nowak_1999_Thylogale_snapshot.R
#
# Snapshot for item Nowak_1999_Thylogale: the genus THYLOGALE account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 111-112 (volume 1).
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026). This account was transcribed from
# the PAGE IMAGES only, because this scan's BookReader text layer is
# corrupted (it drops small words, duplicates paragraphs from other
# accounts, and carries figures that do not appear on the printed pages).
# An earlier text-layer harvest draft of this account is superseded by
# this transcription in full. Line-break hyphenations were joined by the
# transcriber. Running heads and the photo caption on p. 111 are not part
# of the block.
# Printed duplication kept as printed: the T. billardierii pouch-life and
# maturity figures appear twice on p. 112, in consecutive paragraphs with
# slightly different wording (the second is the Johnson-study summary
# paragraph). Both stand in the snapshot; the reader extracts them once.
#
# The frozen snapshot is a CSV with one row per printed page:
#   source_page  printed book page
#   page_text    the page's account text, verbatim, "\n" between paragraphs
#
# Freeze rule: if the snapshot CSV already exists with different bytes, this
# script stops; a human must reconcile and replace it deliberately.
#
# Who read the values: AI assistant (Buddy), 2026-12-07, from the BookReader
# page images, per the method note above.
# Human visual check of snapshot: Pending human RA.

printed <- list(
  "111" = paste(c(
    "DIPROTODONTIA; MACROPODIDAE; Genus THYLOGALE Gray, 1837",
    "Pademelons",
    "Six species are reported to exist (Flannery 1992, 1995; Ride 1970; Ziegler 1977): T. billardierii (red-bellied pademelon), southeastern South Australia, Victoria, Tasmania, islands of Bass Strait; T. thetis (red-necked pademelon), eastern Queensland, eastern New South Wales; T. stigmatica (red-legged pademelon), south-central New Guinea, eastern Queensland, eastern New South Wales; T. brunii (dusky pademelon), southern New Guinea, Aru and Kei Islands; T. browni, northern and eastern New Guinea, Bismarck Archipelago; T. calabyi, southeastern Papua New Guinea.",
    "Hope (1981) described an additional species, T. christenseni, from remains at an archeological deposit in western New Guinea and stated that both that species and T. brunii survived in that area until less than 5,000 years ago. Flannery (1990b) suggested the possibility that both might yet persist there. Maynes (1989) indicated that the presence of T. brunii on the Kei Islands and of T. browni on Umboi and New Britain in the Bismarck Archipelago might be attributable to introduction by people."
  ), collapse = "\n"),
  "112" = paste(c(
    "T. browni was brought by people to New Ireland in the Bismarck Archipelago about 7,000 years ago. Van Gelder (1977b), on the basis of captive hybridization between T. thetis and Macropus rufogriseus, recommended that Thylogale be considered a synonym of Macropus.",
    "Head and body length is about 290\u2013670 mm, tail length is 246\u2013510 mm, and weight is 1.8\u201312.0 kg (Flannery 1990b; K. A. Johnson in Strahan 1983; Johnson and Rose in Strahan 1983; P. M. Johnson in Strahan 1983). The fur is soft and thick. T. thetis is grizzled gray above, becoming rufous on the shoulders and neck, and often has a light hip stripe. In T. stigmatica the upper parts are mixed gray and russet and the yellowish hip stripe is conspicuous. T. brunii is gray brown to chocolate brown above with a dark cheek stripe from behind the eye to the corner of the mouth, above which is a white area; it also has a prominent hip stripe. The underparts in these three species are considerably paler than the dorsal parts. The species T. billardierii is grayish brown above tinged with olive; a yellowish hip stripe often is evident, and the undersurface is rufous or orange.",
    "This genus is distinguished by features of the incisor teeth; a groove on the third upper incisor is positioned almost at the rear of the crown (Flannery 1990b). The comparatively short tail is sparsely haired and thickly rounded.",
    "Pademelons are herbivorous, consuming grass, leaves, fungi, and other vegetation (Calaby 1971; Flannery 1990b; Johnson and Rose in Strahan 1983; Richardson 1987). They shelter in thick cover during the day and emerge to forage at night. Where ranges overlap they apparently occupy distinct habitats. T. billardierii inhabits dense scrub and wet forests; T. thetis, coastal scrub and wet eucalyptus forest; T. stigmatica, wet eucalyptus forest and vine thicket; T. brunii, swamps and grassy clearings; T. browni, montane and submontane rainforest; T. calabyi, montane rainforest (Flannery 1990b; Johnson and Rose in Strahan 1983). As with most other macropodids, pademelons are solitary except when a female is accompanied by young. Pademelons may not be territorial, but do occupy home ranges that vary in size with the nature and productivity of the habitat. A study of T. billardierii in Tasmania (Johnson 1987a) found home ranges to vary from 2.8 to 18.3 ha., with the largest ranges occurring in drier habitats. A study of T. stigmatica in Queensland found the mean size of home ranges to be about 6 ha. (Vernes et al. 1995). Pademelons are most active after dark; they may be observed grazing on grassy clearings near cover by day as well, but they tend to avoid open situations (Johnson 1980; Johnson and Rose in Strahan 1983; Richardson 1987).",
    "This species is a seasonal breeder in Tasmania, but T. stigmatica breeds throughout the year in northern Australia. According to Stoddart (1987), T. billardierii has an estrous cycle of 32 days, a nondelayed gestation of 29.6 days, and a period from the end of embryonic diapause to birth of 28.5 days. Young of T. billardierii remain in the pouch for about 202 days, permanently leave the pouch about 4 months after emerging, and become sexually mature at 14 months of age in females and 15 months of age in males. The length of the estrous cycle in T. stigmatica in Queensland is 29\u201332 days, and births can occur at any time of year. According to Johnson and Vernes (1994), T. stigmatica has a pouch life of about 6.5 months, a period of 8 months from birth to permanent departure from the pouch, and a mean age at sexual maturity of 341 days for females and 466 days for males.",
    "Except as noted, the following information was taken from a long-term study of T. billardierii by Johnson (1980), K. A. Johnson (1977), and K. A. Johnson in Strahan (1983). In T. billardierii the single young, usually born from April to June, is in the pouch for about 202 days, permanently leaves the pouch about 4 months after emerging, and becomes sexually mature at about 14 months of age in females and 15 months of age in males. Young of T. stigmatica in Queensland are born at any time of year, remain in the pouch for about 6.5 months, and become sexually mature at about 11 months of age in females and 15 months of age in males (Johnson and Vernes 1994).",
    "Johnson and Vernes (1994) maintained captive colonies of one adult male and eight adult female T. stigmatica and found births to occur throughout the year in captivity. Supplementary studies indicated that young were produced in the wild in Queensland from October to June. A postpartum estrus and mating generally followed birth. The estrous cycle was 29\u201332 days, gestation was 28\u201330 days, the pouch was permanently vacated at 184 days, weaning occurred an average of 66 days later, and mean age at sexual maturity was 341 days for females and 466 days for males.",
    "A specimen of T. billardierii lived in captivity for 8 years and 10 months (Collins 1973).",
    "The species T. billardierii disappeared from the mainland of Australia during the nineteenth century and also has been exterminated on some of the islands of Bass Strait. It still survives on other of these islands and is common in many parts of Tasmania (Calaby 1971), where it is sometimes considered a pest to agriculture and silviculture and is taken in large numbers for its skin (Ride 1970). Population levels now are thought to be high enough to sustain the regulated hunting and control operations that are carried out (Poole 1978). The distribution of T. thetis and T. stigmatica has been reduced in Australia by land clearance for agriculture, dairying, and forestry, but these two species still are common in some areas (Calaby 1971; Poole 1979). The status of the New Guinea populations seems to be worse, with widespread disappearances and range fragmentation, apparently caused by excessive hunting by people and their dogs (Flannery 1992). The IUCN now classifies T. brunii and T. browni as vulnerable and T. calabyi as endangered."
  ), collapse = "\n")
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

snap <- data.frame(
  source_page = as.integer(names(printed)),
  page_text = unname(unlist(printed)),
  stringsAsFactors = FALSE
)

csv_escape <- function(x) {
  needs <- grepl('["\r\n,]', x)
  x <- gsub('"', '""', x, fixed = TRUE)
  ifelse(needs, paste0('"', x, '"'), x)
}
lines_out <- c(
  "source_page,page_text",
  paste(snap$source_page, csv_escape(snap$page_text), sep = ",")
)
content <- paste0(paste(lines_out, collapse = "\n"), "\n")

out <- file.path(item_dir, "Nowak_1999_Thylogale_snapshot.csv")
if (file.exists(out)) {
  existing <- readBin(out, "raw", n = file.info(out)$size)
  fresh <- c(as.raw(c(0xEF, 0xBB, 0xBF)), charToRaw(enc2utf8(content)))
  if (!identical(existing, fresh)) {
    stop("Snapshot already exists with different content: ", out,
         " -- reconcile by hand; the frozen snapshot is not overwritten.")
  }
  message("Snapshot unchanged: ", out)
} else {
  con <- file(out, open = "wb")
  writeBin(as.raw(c(0xEF, 0xBB, 0xBF)), con)
  writeBin(charToRaw(enc2utf8(content)), con)
  close(con)
  message("Wrote snapshot: ", out, " (", nrow(snap), " pages)")
}
