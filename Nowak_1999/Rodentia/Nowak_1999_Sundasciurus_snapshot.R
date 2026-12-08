# Nowak_1999_Sundasciurus_snapshot.R
#
# Snapshot for item Nowak_1999_Sundasciurus: the genus SUNDASCIURUS
# account in Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press, printed pp. 1286-1287
# (volume 2).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0002nowa_d2q4).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-07), because this
# scan's text layer splits the "rn" glyph pair and is not trusted for
# names or figures. Line-break hyphenations were joined by the
# transcriber. Running heads are not part of the block. The account
# begins mid-page p. 1286, after the Rubrisciurus account, and ends in
# the upper part of p. 1287, before the Genus TAMIOPS heading. p. 1286
# carries a photo plate headed "SUNDASCIURUS"; its caption is
# transcribed here at the end of the p. 1286 block for completeness and
# no statements are extracted from it.
#
# PAGE BREAK: the transcription does not mark where p. 1286 ends and
# p. 1287 begins. The break is placed here at the paragraph boundary
# before the final paragraph (habitat, group sizes, litter sizes,
# conservation), which is consistent with the account ending in the
# upper part of p. 1287; the human visual check should confirm the
# break against the printed pages. The genus authority is kept as
# printed ("Moore, 1958"), as are the two subgenus headings.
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
  "1286" = paste(c(
    "RODENTIA; SCIURIDAE; Genus SUNDASCIURUS Moore, 1958",
    "Sunda Tree Squirrels",
    "There are 2 subgenera and 15 species (Chasen 1940; Corbet and Hill 1992; Heaney 1979; Lekagul and McNeely 1977; Moore 1958a; Sanborn 1952; Taylor 1934):",
    "subgenus Aletesciurus Moore, 1958",
    "S. hippurus, Malay Peninsula, Riau Archipelago, Sumatra, Borneo;",
    "S. philippinensis, Mindanao and Basilan islands (Philippines);",
    "S. mindanensis, southern Philippines;",
    "S. samarensis, Samar Island (Philippines);",
    "S. davensis, Mindanao;",
    "S. steerii, Palawan and Balabac islands (Philippines);",
    "S. juvencus, Palawan Island;",
    "S. moellendorffi, Culion Island (Philippines);",
    "S. hoogstraali, Busuanga Island (Philippines);",
    "S. rabori, Palawan Island;",
    "subgenus Sundasciurus Moore, 1958",
    "S. lowii, Malay Peninsula, Riau Archipelago, Sumatra, Borneo and several small nearby islands, Natuna Islands;",
    "S. fraterculus, Mentawai Islands west of Sumatra;",
    "S. tenuis, Malay Peninsula and nearby islands, Riau Archipelago, Sumatra and nearby islands, Borneo, Natuna Islands;",
    "S. jentinki, Borneo;",
    "S. brookei, Borneo.",
    "Corbet and Hill (1992) treated S. mindanensis, S. samarensis, and S. davensis as subspecies of S. philippinensis, S. juvencus as a subspecies of S. steerii, S. hoogstraali as a subspecies of S. moellendorffi, and S. fraterculus as a subspecies of S. lowii. However, Hoffmann et al. (in Wilson and Reeder 1993) listed all as separate species.",
    "Head and body length is about 130\u2013290 mm and tail length is about 70\u2013290 mm. Medway (1978) listed the following weights: S. hippurus, 298\u2013420 grams; S. lowii, 65\u201369 grams; S. tenuis, 55\u201395 grams. These squirrels lack the striking pelage patterns found in some species of Callosciurus. The upper parts range from grayish through dark brown to blackish, and the underparts are usually paler. In certain species the tail is either darker than the back, reddish, or banded. The fur is usually short, soft, and dense. The genus was separated from Callosciurus on the basis of characters of the bullae. Females have two or three pairs of mammae.",
    "Sunda tree squirrel (Sundasciurus mindanensis), photo from Abh. Zool. Anthrop.-ethn. Mus. Dresden, \"S\u00e4ugetiere vom Celebes- und Philippinen-Archipel,\" Adolf B. Meyer. Inset: skull (S. lowii), photo by P. F. Wright of a specimen in U.S. National Museum of Natural History."
  ), collapse = "\n"),
  "1287" = paste(c(
    "These squirrels dwell mainly in forests but sometimes appear in brushland or cultivated areas. S. tenuis is arboreal and is usually found in the middle to upper levels of trees (Medway 1978). According to Davis (1962), S. hippurus is seen mostly about 3\u201312 meters up in the forest, whereas S. lowii lives mainly on the ground. The diet of these three species consists largely of fruits and other vegetation but also includes arthropods. S. hippurus usually occurs alone or in pairs, but S. tenuis usually associates in groups of two to five individuals (Medway 1978). Pregnant or lactating female S. lowii have been taken in Borneo in June and August; the known litter size of this species is two to three and that of S. tenuis is two to four (Davis 1962; Medway 1978). Rickart et al. (1993) reported that several specimens of S. samarensis collected in April were in reproductive condition. That species reportedly damages corn and sweet potatoes and consequently is hunted as a pest. IUCN now classifies it, as well as S. rabori and S. jentinki, as vulnerable and S. juvencus as endangered. All are expected to decline because of loss of restricted forest habitat. In addition, S. steerii, S. moellendorffi, and S. brookei are designated as near threatened."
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

out <- file.path(item_dir, "Nowak_1999_Sundasciurus_snapshot.csv")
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
