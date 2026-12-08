# Nowak_1999_Pseudochirulus_snapshot.R
#
# Snapshot for item Nowak_1999_Pseudochirulus: the genus PSEUDOCHIRULUS
# account in Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press, printed pp. 132-133
# (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-07), because this
# scan's text layer is not trusted for names or figures. Line-break
# hyphenations were joined by the transcriber. Running heads are not
# part of the block. The account is the first genus account of the
# family Pseudocheiridae: it follows the Burramyidae account (Burramys,
# p. 131) and the Pseudocheiridae family introduction (pp. 131-132),
# and Pseudocheirus begins mid-p. 133 after it. A photograph stands on
# each page (p. 132: Pseudochirulus forbesi; p. 133: Pseudochirulus
# mayeri); the captions are transcribed here at the end of their page
# blocks for completeness and no statements are extracted from them.
#
# PAGE BREAK: the transcription does not mark where p. 132 ends and
# p. 133 begins. The break is placed here at the paragraph boundary
# before the final (natural history) paragraph, so the heading,
# species list, taxonomic discussion and morphology stand on p. 132
# and the natural history paragraph on p. 133; the human visual check
# should confirm the break against the printed pages. The genus
# authority is kept as printed ("Matschie, 1915").
#
# The printed species list gives NO author or year for any species --
# only the name and distribution, as transcribed.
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
  "132" = paste(c(
    "DIPROTODONTIA; PSEUDOCHEIRIDAE; Genus PSEUDOCHIRULUS Matschie, 1915",
    "New Guinean and Queensland Ring-tailed Possums",
    "There are seven species (Flannery 1995; Flannery and Schouten 1994; Kirsch and Calaby 1977; Musser and Sommer 1992; Ride 1970; Ziegler 1977):",
    "P. canescens, New Guinea and Japen and Salawatti islands to the west;",
    "P. mayeri, Central Range of New Guinea;",
    "P. caroli, west-central New Guinea;",
    "P. schlegeli, known only by the type from the Vogelkop Peninsula of western New Guinea and by one other specimen probably from the same area;",
    "P. forbesi, New Guinea;",
    "P. herbertensis, from Kuranda to Ingham in northeastern Queensland;",
    "P. cinereus, from Mount Lewis to Thornton Peak in northeastern Queensland.",
    "These species long were placed in the genus Pseudocheirus together with P. peregrinus. However, Flannery and Schouten (1994), interpreting the molecular analyses of Baverstock (1984) and Baverstock et al. (1990), treated Pseudochirulus as a separate genus with a content as given above. Further studies suggest that P. forbesi might comprise several species (Musser and Sommer 1992).",
    "Head and body length is about 167\u2013368 mm, tail length is 151\u2013395 mm, and weight is 105\u20131,450 grams (Flannery and Schouten 1994; Winter in Strahan 1983). In most species the fur is dense, soft, woolly. The upper parts of the body are gray or brown, often very dark, and the underparts are white, yellowish, or almost as dark as the back. Some species have dark and light markings on the head, a median stripe on the back, or stripes around the thighs. The distal end of the tail is usually bare for some length on the undersurface and only sparsely haired on the upper surface. In most species the prehensile end of the tapered tail is usually curled into a ring, hence the common name of these possums. The first two digits of the forefoot are opposable to the other three digits. Females have four mammae, but normally only two are functional.",
    "New Guinean ring-tailed possum (Pseudochirulus forbesi), photo by Pavel German."
  ), collapse = "\n"),
  "133" = paste(c(
    "All species are arboreal forest dwellers. Their habits are not well known but are thought to be comparable to those of Pseudocheirus. Some species are known to build nests like those of Pseudocheirus or to shelter in hollow trees. The diet probably is largely folivorous (leaf-eating) and also includes fruit. P. herbertensis appears to be solitary except when males are attracted to estrous females. Mating may occur throughout the year but seems to peak in April and May. Usually two young are reared. They emerge from the pouch after four to five months and may then be carried on the mother's back for a short period; thereafter they are left in the nest and make increasingly longer forays alone (Winter in Strahan 1983). P. forbesi also appears to breed year-round but usually has only a single young (Flannery 1990b). P. herbertensis may be in jeopardy because of logging of its tropical forest habitat (Winter 1984a). That species, as well as P. cinereus of the same region, is designated as near threatened by the IUCN.",
    "New Guinean ring-tailed possum (Pseudochirulus mayeri), photo by Tim Flannery."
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

out <- file.path(item_dir, "Nowak_1999_Pseudochirulus_snapshot.csv")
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
