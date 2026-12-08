# Nowak_1999_Bos_snapshot.R
#
# Snapshot for item Nowak_1999_Bos: the genus BOS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 1153-1161 (volume 2).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0002nowa_d2q4).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-07), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Bos_pp1153-1161.md and this script
# embeds it verbatim. Line-break hyphenations were joined by the
# transcriber. Running heads are not part of the blocks.
#
# Layout of this snapshot: ONE block per species section, in printed
# order -- the genus heading and species list first, then the five
# species sections (taurus, javanicus, gaurus, sauveli, grunniens;
# the account itself states "Additional information is provided
# separately for each species"). Photo captions are included as their
# own lines at their printed positions. Five paragraphs are split by
# photo pages and their fragments stand either side of the caption
# line, in printed order: the aurochs description (split by the
# p. 1156 plate), the javanicus conservation paragraph (p. 1158
# photograph), the gaurus herd paragraph (p. 1159 photograph), the
# sauveli habitat paragraph (p. 1160 photograph) and the grunniens
# domestication paragraph (p. 1161 photograph). The species list is
# split across pp. 1153-1154 mid-sentence ("... in most of Asia
# except the far north" / "and the southeastern region, ...") and is
# rejoined here with a space. The p. 1155 photograph caption stands
# at the head of the taurus block, its printed position at the top
# of the species' first page.
#
# Printed oddities kept exactly as printed:
# - The domestic-cattle gestation reads "277-90 days" (p. 1157) and
#   the gaur gestation "270-80 days" (p. 1159) -- descending ranges,
#   apparent misprints; NOT corrected here or in the reader.
# - The species list gives NO author/year per species: only the
#   genus heading ("BOS Linnaeus, 1758") and the four subgenus
#   headings carry author/year.
# - Ranges keep the transcription's en dashes and comma thousands
#   separators (e.g. 1,750-1,850 with an en dash), as printed.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taurus, javanicus, gaurus, sauveli, grunniens
#   locator       "Nowak 1999, Bos account, pp. 1153-1161" on every row
#   section_text  the section's account text, verbatim, "\n" between lines
#
# Freeze rule: if the snapshot CSV already exists with different bytes, this
# script stops; a human must reconcile and replace it deliberately.
#
# Who read the values: AI assistant (Buddy), 2026-12-07, from the BookReader
# page images, per the method note above.
# Human visual check of snapshot: Pending human RA.

sections <- list(
  heading = paste(c(
    "ARTIODACTYLA; BOVIDAE; Genus BOS",
    "Linnaeus, 1758",
    "Oxen",
    "There are four subgenera and five species (Buchholtz in Grzimek 1990; Corbet 1978; Corbet and Hill 1992; Heptner, Nasimovich, and Bannikov 1988):",
    "subgenus Bos Linnaeus, 1758",
    "B. taurus (aurochs and domestic cattle), originally found throughout Europe, in most of Asia except the far north and the southeastern region, and in northern Africa from Mauritania to Egypt;",
    "subgenus Novibos Coolidge, 1940",
    "B. sauveli (kouprey), northern Cambodia and adjacent parts of Thailand and Laos, southern Viet Nam;",
    "subgenus Bibos Hodgson, 1837",
    "B. javanicus (banteng and domestic Bali cattle), originally found in Burma, Thailand, Indochina, Malay Peninsula, Java, and Borneo;",
    "B. gaurus (gaur, or seladang), Nepal and India to Indochina and Malay Peninsula;",
    "subgenus Poephagus Gray, 1843",
    "B. grunniens (yak), originally found in highlands of southern Siberia, Sinkiang and adjacent areas to the west, Qinghai Province in western China, Tibet and adjacent areas to the east, and Himalayan region.",
    "Domestic bull, near aurochs (Bos taurus), photo from West Berlin Zoo.",
    "Each subgenus sometimes has been considered a full genus. Groves (1981b) suggested that Bos (Poephagus) grunniens has affinity to Bison and that the latter should be placed in genus Bos. A morphological analysis by Geraads (1992) also indicates close relationship between B. grunniens and Bison, and analyses of nuclear-ribosomal DNA by Wall, Davis, and Read (1992) indicate very close affinity between Bison and Bos taurus, but biochemical studies by Hartl et al. (1988) suggest that B. grunniens is more closely related to Bos taurus than to Bison. Olsen (1990) supported generic status for Poephagus. Since the names B. taurus and B. grunniens actually were first applied to domestic animals, some authorities use the names B. primigenius and B. mutus, respectively, in their place. The names B. sondaicus and B. banteng sometimes have been used in place of B. javanicus. The zebu, a form of cattle in India, and the gayal, a form of gaur in eastern India and Burma, sometimes have been given the respective scientific names B. indicus (or B. namadicus) and B. frontalis. Corbet and Hill (1991, 1992) considered B. taurus, B. frontalis, and B. grunniens to be species, fully distinct from the respective wild species B. primigenius, B. gaurus, and B. mutus. Although those authorities did not list the zebu as a separate species, they did consider it likely that it had been domesticated independently of other B. taurus. Based on an ornament found at an archeological site dating from the Han Dynasty (206 B.C.\u2014A.D. 220), Hoffmann (1986a) suggested that the range of B. sauveli once extended as far north as Yunnan, though Dioli (1997) suggested that there is some confusion in distinguishing that species from the newly described genus Pseudonovibos (see account thereof).",
    "According to Lekagul and McNeely (1977), Bos is characterized by large size, massive body, stout limbs, and a tail that is long and usually tufted at the tip. There are no suborbital, inguinal, or interdigital glands. Horns, borne by both sexes, are larger in males, inserted rather far apart on each extremity of the top of the skull, and approximately oval in cross section. Occipital area of the skull forms an acute angle with the face, not a right angle as in Bubalus. Additional information is provided separately for each species."
  ), collapse = "\n"),
  taurus = paste(c(
    "Top, Scottish highland cattle (Bos taurus). Bottom, British park cattle (Bos taurus). Photos by Ernest P. Walker.",
    "Bos taurus (aurochs and domestic cattle)",
    "According to Grzimek (1975), the wild aurochs, ancestor of domestic cattle, had a head and body length of up to 3,100 mm, a shoulder height of 1,750\u20131,850 mm in males, and a weight of 800\u20131,000 kg. Males were about one-fourth larger and heavier than females. The anterior part of the body was more massive than the hindquarters, the legs",
    "A. Zebu (Bos taurus), photo by R. Pucholt. B. Ankole cattle (Bos taurus), photo by C. A. Spinage.",
    "were rather long, the back was straight, and the head was slender. The pointed, sturdy horns were as long as 800 mm. The short, smooth coat was denser in winter. The general coloration was some shade of brown. The original habitat was open forest and meadows. Activity was probably mainly diurnal. The diet included grass, leaves, and acorns. Herds consisted of a bull, several females, and their young. During the mating season, in August and September, males had severe fights. The young were born in May and June after a gestation period of about nine months. The aurochs apparently had disappeared in southern Asia and northern Africa by about 2,000 years ago but survived in western and central Europe until the Middle Ages. The decline was associated with habitat alteration and hunting by people. Efforts were made to protect the last known herd, which lived in Poland, but all the animals had died by 1627. Harrison (1972) referred to a highly doubtful report that the aurochs may have survived in northern Iraq until the early twentieth century.",
    "The aurochs was domesticated by people about 8,000 years ago and gave rise to the numerous breeds of cattle now used for the production of milk, meat, leather, fertilizer, and other items. In Europe there are still some primitive breeds that resemble the aurochs in certain external characters. These forms include the Spanish fighting oxen, the Corsican country cattle, the Scottish highland cattle, and the English park cattle (Grzimek 1975). Some of these kinds have been used experimentally in efforts to breed animals that look like the original aurochs (see accompanying photograph). The English park cattle of the Chillingham and Chartley estates are generally white in color but resemble the aurochs in build and behavior. Their precise origin is unknown. The Chillingham herd has been kept fenced, but in a semiwild state, since about A.D. 1220. The only change in this herd over the centuries, at least in external appearance, has been a slight decrease in size. The herd is an absolute monarchy, the \"king\" bull being the only male that mates with the females. He usually reigns for two or three years, or until he is deposed by another bull.",
    "Modern domestic cattle usually have a shoulder height of 900\u20131,100 mm and a weight of 450\u20131,000 kg. The body is usually covered with short hair. Coloration depends on breed, ranges from white to black, and is often marked with spots and blotches. Cattle graze approximately 8 hours a day, during which time they consume about 70 kg of grass. The remaining time is spent resting or chewing the cud. Mating takes place throughout the year, and a single offspring (occasionally twins) is born after a gestation of 277\u201390 days. Females attain sexual maturity at 18 months and remain fertile for about 12 years. The life span may be more than 20 years. About 1.3 billion cattle are now maintained throughout the world (FAO 1995), and Bos taurus thus is the most abundant domestic mammal and probably the most numerous of all species of large mammals other than Homo sapiens.",
    "Some authorities consider the zebu, the sacred cattle of India, to represent a distinct species, B. indicus, but Epstein and Mason (1984) argued that it did not originate independently of other domestic forms of cattle. Of the 30 or more breeds, each of which originated in a province of India, 4 main strains have been introduced to the United States. Zebus have a characteristic hump over the shoulder, drooping ears, and a large dewlap. The coloration is pale fawn, bay, gray, or black. In India they are allowed to roam the streets and villages without molestation. They interbreed readily with other kinds of cattle, and both they and their hybrids are valued for their ability to resist heat, ticks, and insects. A breed known as Santa Gertrudis, recognized in 1940, was developed on the King Ranch of Texas by crossing zebu bulls with stock that originated from Texas longhorns, herefords, and shorthorns.",
    "The Texas longhorn itself is one of a number of old breeds of cattle that now are attracting renewed attention from both a conservation and a commercial standpoint (Vietmeyer 1983). Of the 1,085 recognized breeds and varieties of cattle, 224 are thought to have become extinct within the last 100 years (Hall and Ruane 1993). Introduced to the American West by the Spanish, the longhorn numbered in the millions during the nineteenth century and then declined to a few thousand individuals as it was replaced by more modern breeds. Now considered a valuable genetic resource that may lead to the breeding of hardier cattle, its numbers have increased to 62,000 registered individuals. There once were large feral herds of longhorns in the West, and there were vast numbers of free-living cattle in other parts of the world, notably on the pampas of Argentina (Jackson and Langguth 1987). Today there are scattered herds of feral cattle in both the western and eastern United States as well as in Europe and on many islands, but the largest number, 58,000\u2013129,000, are in Australia (Lever 1985)."
  ), collapse = "\n"),
  javanicus = paste(c(
    "Bos javanicus (banteng)",
    "Head and body length is 1,800\u20132,250 mm, tail length is 650\u2013700 mm, shoulder height is 1,200\u20131,900 mm, and weight is 400\u2013900 kg. Coloration varies, the females usually being brown or reddish brown and the males blackish brown or blue-black. The banteng has white stockings and a white rump patch. The horns of bulls are angular, turning out and then up, with inward-pointing tips and a spread of 600\u2013750 mm; the horns of cows are short and crescent-shaped (Grzimek 1975; Lekagul and McNeely 1977; Popenoe 1983).",
    "The banteng is usually found in drier, more open areas than B. gaurus. Nonetheless, it depends on dense thickets and forest for shelter. It may be active at any hour but has become nocturnal in areas where molested by people (Lekagul and McNeely 1977). It sometimes feeds continuously through the night, with many pauses for rest and chewing. It is extremely wary and shy. During the monsoon season herds may leave the lowlands and drift up into the hill forests, where they feed on tender new herbage, including bamboo shoots. In the dry season they return to the valleys and more open wooded districts, where they feed on grass. Bos javanicus apparently does not have to drink as often as B. gaurus.",
    "The banteng is usually found in groups of 2\u201340 animals. Generally there is only a single fully adult bull per herd. Other males either are solitary or live in unisexual groups. Mating may occur at any time of year in captivity but takes place in May and June in the wild in Thailand. Females are capable of giving birth each year. The estrous cycle lasts 3\u20134 weeks, the gestation period is 9.5\u201310.0 months, there are one or two offspring per birth, nursing lasts up to 9 months, females attain sexual maturity at 2 years (Hayssen, Van Tienhoven, and Van Tienhoven 1993; Lekagul and McNeely 1977; Van Bemmel 1967). A captive banteng was living at 26 years and 7 months (Jones 1993).",
    "The banteng is classified as endangered by the IUCN and the USDI. It has disappeared in many areas through loss of habitat to the expanding human population, hunting pressure, commercial trade, hybridization with and transmission of disease from domestic cattle. The IUCN (1978) reported that several thousand individuals were still thought to survive from Burma to Java and Borneo but numbers were decreasing. Ashby and Santiapillai (1988) suggested that numbers on Java had remained at about",
    "Banteng (Bos javanicus), photo from West Berlin Zoo.",
    "1,000 since 1960. Heinen and Srikosamatara (1996) noted that the mainland subspecies, B. javanicus birmanicus, is critically endangered.",
    "In contrast, there now are an estimated 1.5 million domestic banteng (also known as Bali cattle), which are used as work animals and for the production of excellent meat. They are generally smaller than wild banteng and can reproduce more rapidly. Domestication may have occurred in prehistoric times on Java or in some other part of the natural range, but the major development of the breed resulted from animals introduced to Bali. From there the cattle were brought to Sumatra, Java, Borneo, Sulawesi, Lombok, Sumbawa, Timor, and other small islands in the East Indies. In 1849, 20 Bali cattle were imported to the Cobourg Peninsula at the northern tip of Australia. They became feral, and a population of about 1,000 now inhabits the area. Feral herds also are present in Java and possibly some other areas. Mating between B. javanicus and B. taurus occurs freely and sometimes yields fertile offspring; nearly all of the 575,000 domestic cattle on the island of Madura, off northern Java, are part of a population resulting from ancient hybridization between the banteng and the Indian zebu (see above; see also Lever 1985, Popenoe 1983, and Rollinson 1984)."
  ), collapse = "\n"),
  gaurus = paste(c(
    "Bos gaurus (gaur, or seladang)",
    "Head and body length is 2,500\u20133,300 mm, tail length is 700\u20131,050 mm, shoulder height is 1,650\u20132,200 mm, weight is 650\u20131,000 kg, and horn length is 600\u20131,150 mm. Males are approximately one-fourth larger and heavier than females (Grzimek 1975). The general coloration is dark reddish brown to almost blackish brown, and there are white stockings. In adult males there is a large hump over the shoulders.",
    "The gaur inhabits forested hills and associated grassy clearings up to elevations of 1,800 meters. It requires water for drinking and bathing but seems not to wallow (Grzimek 1975). It is not excessively wary, but when startled, it crashes off through the jungle at high speed. In some areas it is basically diurnal, feeding in the morning and late afternoon and resting during the hot hours of the day. In other areas it has become largely nocturnal because of molestation by people (Lekagul and McNeely 1977). In a study in central India, Schaller (1967) found most activity at night; the animals filed from the meadows to the forest at dawn and were rarely seen in the open after 0800 hours. Most herds remained in a relatively small area until the beginning of the monsoon and then dispersed into the hills. The gaur was found to be both a grazer and a browser, preferring green grass when it was available but otherwise eating coarse, dry grasses and forbs and leaves.",
    "In a radio-tracking study in peninsular Malaysia, Conry (1989) found an adult male to move an average of 1.6 km/day, mostly within two disjunct ranges with a total area of 70.2 sq km. In Schaller's (1967) study area population density was about 0.6/sq km, overall home range of a herd was around 78 sq km. Groups contained 2\u201340 individuals, usually about 8\u201311. There generally was not more",
    "Gaur (Bos gaurus), photo from West Berlin Zoo.",
    "than a single fully mature bull in a herd. Some males lived alone or in bachelor groups. At the peak of the mating season the bulls wandered widely in search of estrous females and did not spend more than a few days in any one herd. They competed and sparred with one another, but serious fighting was not observed. Dominance seemed to be based primarily on size. Schaller described the mating call of the bull as a pleasant song composed of clear resonant tones, each successively lower, that carries about 1.6 km. The gaur has also been reported to have a whistling snort as an alarm call and to bellow and \"moo\" like domestic cattle.",
    "Reproduction takes place throughout the year, but in central India mating seems to occur mainly from December to June and births in November and January. The interbirth interval is 12\u201315 months, the estrous cycle lasts about 3 weeks, estrus is 1\u20134 days, and the gestation period is 270\u201380 days. There is normally a single offspring weighing about 23 kg at birth; it is nursed for as long as 9 months. Females attain sexual maturity in their second or third year of life (Grzimek 1975; Hayssen, Van Tienhoven, and Van Tienhoven 1993; Medway 1978; Schaller 1967). A captive gaur lived 26 years and 2 months (Jones 1982).",
    "The gaur is classified as vulnerable by the IUCN (1976) and as endangered by the USDI and is on appendix 1 of the CITES. It still is found in scattered areas from India to Indochina and the Malay Peninsula but has declined drastically through hunting and habitat alteration by people and exposure to the diseases of domestic cattle. The total number remaining in the wild has been estimated at approximately 1,000 (Hutchins et al. 1991). The gaur has been reported occasionally to ambush and kill persons that pursue it (Lekagul and McNeely 1977). The gayal (or mithan), a domestic form of gaur, is smaller than the wild animal, is said to be far more gentle, has shorter legs and a less prominent dorsal hump, and is used for work and meat production (Grzimek 1975). A gestation period of 293\u2013303 days has been reported for the gayal (Scheurmann 1975). It occurs only in the forested hills of Bhutan, extreme eastern India, and adjacent parts of Burma and commonly is allowed to range freely for extended periods (Simoons 1984)."
  ), collapse = "\n"),
  sauveli = paste(c(
    "Bos sauveli (kouprey)",
    "Except as noted, the information for the account of this species was taken from Lekagul and McNeely (1977). Head and body length is 2,100\u20132,225 mm, tail length is 1,000\u20131,100 mm, shoulder height is 1,710\u20131,900 mm, and weight is 700\u2013900 kg. In females and young animals the general coloration is gray, the underparts are lighter, and the chest, neck, and forelegs are darker. Old males are very rich, dark brown. The lower legs are white or grayish. From the neck hangs a very long dewlap, which in old males almost reaches the ground. The tail is longer than in B. gaurus and B. javanicus and has a bushier tip. Suggestions that the kouprey is only a hybrid between B. javanicus and either B. gaurus, B. taurus, or Bubalus bubalis do not appear to be valid. There is considerable difference between the horns of the sexes. In females the horns are lyre-shaped and corkscrew upward in a manner resembling those of Tragelaphus imberbis, of Africa. In males the horns are much larger, spread outward and downward from the base, and then curve forward and upward. When the bulls are about three years old the horns split at the tip, and as the horns grow larger the split pieces also continue to grow. This fraying of the horn tips is said to be caused largely by their being used for digging into the earth or thrusting into tree stumps.",
    "The kouprey inhabits low, rolling hills covered by open country interrupted by patches of forest. It generally grazes in the open areas and enters the forest for shelter from the sun, for refuge from predators, and to seek food when the grasslands are dry. The kouprey moves considerably more than B. javanicus, covering up to 15 km in a day's undisturbed feeding. Herds often contain more than 20 individuals, including several adult males. The herds are not",
    "Kouprey (Bos sauveli), young male with horns not fully developed, photo from Paris Zoo.",
    "particularly cohesive. Males are sometimes found alone or in groups of their own. Mating takes place in April, and births in December and January. A mother and calf may stay away from the herd for about a month. The kouprey is classified as critically endangered by the IUCN, is listed as endangered by the USDI, and is on appendix 1 of the CITES. It did not become known to science until 1937. Since its discovery its limited range has been the scene of almost constant human warfare. Little information about the species has emerged except that it is one of the world's most endangered mammals. Its total numbers were estimated at 1,000 in 1940, 500 in 1951, and 100 in 1969; at times it was feared extinct (IUCN 1976). Surveys in 1986 obtained reliable reports indicating that small, fragmented populations still survived throughout most of the original known range of the species, and development of an international conservation program was initiated by the World Wildlife Fund and other organizations (Stuart 1988; Thouless 1987). The species has not been observed since 1988 but is thought to persist based on the occasional finding of tracks and of skulls for sale in local markets (Heinen and Srikosamatara 1996)."
  ), collapse = "\n"),
  grunniens = paste(c(
    "Bos grunniens (yak)",
    "In the wild males head and body length is up to 3,250 mm, shoulder height may be more than 2,000 mm, and weight is about 1,000 kg; females weigh only one-third as much (Grzimek 1975). Long hairs that reach almost to the ground form a fringe around the lower part of the shoulders, the sides of the body, and the flanks and thighs. The tail also has long hairs. The general coloration is blackish brown. The large black horns curve upward and forward in the males. The domestic yak is much smaller than the wild form, has weaker horns, and has more varied coloration, being red, mottled, brown, or black.",
    "The yak inhabits desolate steppes at elevations of up to 6,100 meters. In spite of its awkward appearance, it is an expert climber, sure-footed, and sturdy. According to Grzimek (1975), the yak stays in high areas with permanent snow during the relatively warm months of August and September and spends the rest of the year at lower elevations, feeding on grass, herbs, and lichens. Females and young congregate in large herds, which formerly were reported sometimes to contain thousands of individuals, and adult males spend most of the year alone or in groups of as many as 12. The mating season begins in September, and for the next several weeks the bulls join the herds and fight one another for the females. At this time the wild yak utters a strange grunting sound, but domestic animals emit this call throughout the year. In the wild, births occur in June, the gestation period is 9 months, females have a single calf every other year, independence is attained after 1 year of life, full size is reached at 6\u20138 years, and maximum longevity is 25 years. Domestic females have a less regular reproductive cycle and may give birth every year.",
    "Domestication sometimes is reported to have occurred in the Neolithic (4,000\u20137,000 years ago) but more likely took place only during the first millennium B.C. in Tibet (Herre and R\u00f6hrs in Grzimek 1990). The domestic yak now occurs throughout the high plateaus and mountains of Central Asia in association with people; it numbers about 12.7 million individuals (Pal 1993). Its utilization nearly 2,000 years ago has been recorded on murals in Buddhist monasteries in Tibet, and its horns still have a ritualistic significance (Olsen 1990). This docile but powerful animal is the most useful of domestic mammals at elevations above",
    "Yak (Bos grunniens), photo from U.S. National Zoological Park.",
    "2,000 meters. It serves as a mount and a beast of burden, is used for milk and meat production, and is sheared for its wool (Grzimek 1975). It can be crossed with domestic cattle, and hybrids of the yak and zebu are widespread on the southern slopes of the Himalayas (Bonnemaire 1984).",
    "The wild yak is classified as vulnerable by the IUCN, is listed as endangered by the USDI, and is on appendix 1 of the CITES. Although it is officially protected in China, numbers and distribution have declined drastically through uncontrolled hunting. It now is restricted largely to a chain of mountains extending from eastern Kashmir, along the border of Sinkiang and Tibet, and into the Chinese province of Qinghai. Although current numbers sometimes have been estimated to be as low as a few hundred (Alexander 1987), they may still be in the thousands. Harris (1993) reported that about 1,200 are present in a 3,900-sq-km area appropriately known as \"Wild Yak Valley,\" near the eastern edge of the present range in Qinghai, and also cited an estimate of 1,500 in a more westerly part of that province. Fox, Nurbu, and Chundawat (1991a) reported that a small population still utilizes Changchenmo Valley in eastern Kashmir, at the northern tip of India."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Bos account, pp. 1153-1161",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Bos_snapshot.csv")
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
