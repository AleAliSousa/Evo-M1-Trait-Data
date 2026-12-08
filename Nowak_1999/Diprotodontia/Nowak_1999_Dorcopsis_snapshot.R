# Nowak_1999_Dorcopsis_snapshot.R
#
# Snapshot for item Nowak_1999_Dorcopsis: the genus DORCOPSIS
# account in Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press, printed pp. 106-107
# (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-07), because this
# scan's text layer is not trusted for names or figures. Line-break
# hyphenations were joined by the transcriber. Running heads are not
# part of the block. The preceding Lagostrophus account ends on
# p. 106 and the following Dorcopsulus account begins on p. 107. The
# taxonomy paragraph is split by the page break: p. 106 ends mid-
# sentence at "accepted by Groves and" and p. 107 completes it with
# "Flannery (1989)." after the photograph. A photograph stands at the
# top of p. 107; its caption is transcribed here at its printed
# position and no statements are extracted from it.
#
# The printed species list gives NO author/year for the individual
# species, only their distributions; it is kept as printed.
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
  "106" = paste(c(
    "DIPROTODONTIA; MACROPODIDAE; Genus DORCOPSIS Schlegel and M\u00fcller, 1842",
    "New Guinean Forest Wallabies",
    "Four species now are recognized (Groves and Flannery 1989):",
    "D. luctuosa, coastal lowlands of southeastern New Guinea;",
    "D. muelleri, lowlands of western New Guinea, including Misool, Salawatti, and Japen islands;",
    "D. hageni, lowlands of northern New Guinea;",
    "D. atrata, Goodenough Island off southeastern New Guinea.",
    "The genus Dorcopsulus (see account thereof) sometimes has been considered a subgenus or synonym of Dorcopsis. The name D. veterum sometimes has been used in place of D. muelleri, but the latter designation was recommended by George and Sch\u00fcrer (1978) and accepted by Groves and"
  ), collapse = "\n"),
  "107" = paste(c(
    "New Guinean forest wallaby (Dorcopsis sp.), photo from Zoological Society of London.",
    "Flannery (1989). Groves (in Wilson and Reeder 1993) reported the range of D. muelleri to extend to the Aru Islands. Skeletal remains indicate that D. muelleri or a closely related species was present on Halmahera Island in the North Moluccas until at least 1,870 years B.P. (Flannery, Bellwood, et al. 1995).",
    "Head and body length is 340\u2013970 mm and tail length is 270\u2013550 mm. Flannery (1990b) listed weights of 3.6\u201311.6 kg for D. luctuosa, 5.0 kg for D. muelleri, and 5.0\u20136.0 kg for D. hageni. Adults of D. atrata, a medium-sized species, weigh about 3.9\u20137.5 kg.",
    "The pelage is short and sparse in D. hageni but long and thick in the other species. In D. muelleri the coloration of the upper parts is dull brown or blackish brown tipped with light buff and the underparts are gray or white. D. hageni is light brown or fuscous above with a narrow white dorsal stripe and grayish white below. D. luctuosa is dark gray above and drab gray to creamy orange below. In D. atrata the upper parts are black or blackish brown and the underparts are also blackish brown. In all species the nose is large, broad, and naked; the ears are small and rounded; and the hairs are reversed on the nape. The tail is evenly haired except for a fifth or less of the terminal half, which is naked. Females have four mammae and a well-developed pouch that opens forward.",
    "On New Guinea these wallabies generally inhabit lowland rainforests up to 400 meters in elevation. D. atrata of Goodenough Island lives in oak forest at elevations of 1,000\u20131,800 meters in the forested mountains (Flannery 1995). These animals do not appear to be as adapted for hopping as most other wallabies. They are presumed to be mainly nocturnal, but there is some evidence that they move about in daytime in dense forest. Observations of a captive colony revealed a crepuscular pattern of activity (Bourke 1989). The diet consists of roots, leaves, grasses, and fruit. Ganslosser (in Grzimek 1990) pointed out a number of unusual behaviors of Dorcopsis. When it is sitting or hopping slowly only the end of the tail is in contact with the ground. During mating the male bites the female's neck, a primitive habit also seen in the Didelphidae and Dasyuridae.",
    "Observations of D. luctuosa in captivity indicated little agonistic behavior and a tendency to form social groups (Bourke 1989). Females usually give birth to one young at a time (Collins 1973). D. muelleri and D. atrata may breed throughout the year (Flannery 1995). According to Flannery (1990b), naked pouch young of D. hageni were found in January and April, a captive male D. luctuosa first emerged from the pouch on 22 May 1983 and reached sexual maturity by June 1985, and a specimen of D. muelleri was born in captivity on 16 October, first left the pouch on 13 April, and permanently left on 17 May. Another captive D. muelleri lived for 7 years and 7 months (Jones 1982).",
    "Natives on Goodenough Island regard D. atrata as a valuable food animal. G. G. George (1979) considered it a threatened species, and the IUCN now classifies it as endangered. Thornback and Jenkins (1982) indicated that it is susceptible to hunting and possibly habitat destruction. Flannery (1995) noted that it occupies less than 100 sq km of habitat and is heavily hunted but may still be common."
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

out <- file.path(item_dir, "Nowak_1999_Dorcopsis_snapshot.csv")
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
