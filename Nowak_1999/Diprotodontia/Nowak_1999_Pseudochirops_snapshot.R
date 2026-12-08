# Nowak_1999_Pseudochirops_snapshot.R
#
# Snapshot for item Nowak_1999_Pseudochirops: the genus PSEUDOCHIROPS
# account in Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press, printed pp. 134-135
# (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-07), because this
# scan's text layer misreads names (it renders "P. dahli" as
# "P. dahii") and drops words, and is not trusted for names or figures.
# Line-break hyphenations were joined by the transcriber. Running heads
# are not part of the block. The account begins mid-page on p. 134, in
# the right-hand column, after the Pseudocheirus account, and ends in
# the left-hand column of p. 135, before the Genus PETROPSEUDES
# heading. A photograph stands on p. 134 below the species list; its
# caption is transcribed here at the end of the p. 134 block for
# completeness and no statements are extracted from it.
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
  "134" = paste(c(
    "DIPROTODONTIA; PSEUDOCHEIRIDAE; Genus PSEUDOCHIROPS Matschie, 1915",
    "Coppery and Silvery Ring-tailed Possums",
    "There are five species (Flannery 1990b; Flannery and Schouten 1994; Kirsch and Calaby 1977; McKay in Bannister et al. 1988; Ride 1970; Ziegler 1977):",
    "P. cupreus, Central Range of New Guinea;",
    "P. albertisii, northern and western New Guinea and nearby Japen Island;",
    "P. coronatus, Arfak Mountains of far western New Guinea;",
    "P. corinnae, Central Range of New Guinea;",
    "P. archeri, northeastern Queensland.",
    "Coppery ring-tailed possum (Pseudochirops cupreus), photo by Pavel German."
  ), collapse = "\n"),
  "135" = paste(c(
    "Kirsch and Calaby (1977) and most other authorities once considered Pseudochirops to be a subgenus of Pseudocheirus and also to include the species P. dahli. More recent serological and morphological studies have suggested that Pseudochirops should be elevated to generic rank (Baverstock 1984) and that P. dahli should be placed in the separate genus Petropseudes (see account thereof). Corbet and Hill (1991) restricted the genus to the single species P. archeri, but Groves (in Wilson and Reeder 1993) accepted the general arrangement given above. P. coronatus usually was considered a synonym of P. albertisii until it was restored to specific rank by Flannery and Schouten (1994).",
    "Head and body length is 289\u2013410 mm, tail length is 258\u2013371 mm, weight is 640\u20132,250 grams (Flannery 1990b; Flannery and Schouten 1994; Winter in Strahan 1983). The upper parts are coppery or silvery green, the underparts are paler, and there are dark dorsal stripes and pale facial markings on some of the species. The tail is prehensile and has distally bare areas similar to those of Pseudocheirus. McKay (1989) characterized the genus as follows: fur short, dense, fine; tail shorter than head and body, tapering rapidly from a thickly furred base to a sparsely furred tip, friction pad long; pupil a vertical slit. Flannery (1990b) added that the molar teeth are larger and more complex than those of Pseudocheirus.",
    "The following natural history information was taken from Flannery (1990b) and Winter (in Strahan 1983). The New Guinea species are found mainly in undisturbed montane forests at elevations of 1,000\u20134,000 meters and may be declining in response to human habitat disruption. P. archeri, in Australia, lives in upland rainforest and seems to be able to survive in areas that have been partially logged over. Both P. archeri and P. corinnae are unusual in that they sleep on exposed branches rather than in a nest. In contrast, P. cupreus nests both in tree hollows and in burrows under tree roots. All species presumably are nocturnal but sometimes move about by day. All are primarily folivorous but may also eat fruit. P. archeri is solitary and breeds mainly in the latter half of the year. P. cupreus breeds throughout the year. A single young is normally produced. The IUCN classifies P. albertisii and P. corinnae of New Guinea as vulnerable; both are thought to be undergoing a substantial decline. P. archeri, of Australia, is designated near threatened."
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

out <- file.path(item_dir, "Nowak_1999_Pseudochirops_snapshot.csv")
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
