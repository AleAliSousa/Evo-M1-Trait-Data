## Maseko_etal_2012_TABLE2_snapshot.R -- writes the frozen snapshot of
## Table 2 (journal p. 664; PDF page 4) of Maseko et al. 2012.
##
## Snapshot HOWTO method 5 (hand transcription): the printed table is typed
## below VERBATIM, in printed layout (group heading rows kept as rows with
## empty value cells, exactly where they stand in the printed table;
## values exactly as printed, including the three printed misspellings
## "Aloutta seniculus", "Cercopithecus ascianus" and "Pantera leo", the
## integer brain masses printed without decimals, and the Aotus
## trivirgatus hemispheric cell printed as "1.21; 98"). The script writes
## the block to the snapshot CSV once and then REFUSES to overwrite a
## differing frozen copy (freeze-guard, Heiss_etal_1985 /
## Jacobs_etal_2018 pattern).
## Transcribed from the PDF text layer and verified cell by cell against
## the rendered page image at 200 dpi by an AI assistant (Buddy) on
## 2026-12-07; the text layer and the page image agreed on every cell,
## including "1.21; 98", which is genuinely what is printed.
## Human visual check: pending human RA.

## ---- paths: self-contained (Rscript or RStudio; full repo or lone folder) ----
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)             # Rscript file.R
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path                    # RStudio: Source
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path  # RStudio: Run
    if (nzchar(p)) return(normalizePath(p))
  }
  ## sourced by the dataset builder (sys.source): locate via the calling frame
  fr <- sys.frames()
  for (k in rev(seq_along(fr))) {
    of <- tryCatch(fr[[k]]$ofile, error = function(e) NULL)
    if (is.character(of) && length(of) == 1L && file.exists(of)) return(normalizePath(of))
  }
  stop("Run with Rscript file.R, or open in RStudio and click Source (save first).", call. = FALSE)
})
folder <- paper_dir <- dirname(.sp)                                   # this paper's folder
item_name <- table_name <- sub("_snapshot$", "", tools::file_path_sans_ext(basename(.sp)))  # = file name minus _snapshot (matches __ReadMe.xlsx)
setwd(folder)

snapshot_csv <- file.path(paper_dir, paste0(table_name, "_snapshot.csv"))

## ---- the printed table, verbatim -------------------------------------------
## Table 2. Brain mass, vermal, and hemispheric volume of a range of
## eutherian mammals. Columns: Species | Common name | Brain mass (g) |
## Vermal vol (mL) | Hemispheric vol (mL) | Source.
## Sources of data (printed footnote): (1) this study; (2) this study
## using sections available at www.brainmuseum.org; (3) Smaers et al.
## (2011).
printed <- c(
  "Proboscideans,,,,,",
  "Loxodonta africana,African elephant (LA1),5145.00,85.23,861.13,1",
  "Loxodonta africana,African elephant (LA2),5250.00,82.41,859.13,1",
  "Loxodonta africana,African elephant (LA3),4835.00,89.49,812.79,1",
  "Primates,,,,,",
  "Nycticebus coucang,Slow loris,13.35,0.73,0.69,2",
  "Aotus trivirgatus,Owl monkey,18.00,1.21,1.21; 98,2",
  "Eulemur mongoz,Mongoose Lemur,21.80,0.70,0.81,2",
  "Saimiri sciureus,Squirrel monkey,22.68,0.93,1.21,2",
  "Macaca mulatta,Rhesus monkey,90.00,2.50,4.93,2",
  "Mandrillus sphinx,Mandrill,155.90,3.51,12.72,2",
  "Pan troglodytes,Common chimpanzee,405.50,4.88,36.51,2",
  "Cebus albifrons,White-fronted capuchin,79.8,2.00,5.37,3",
  "Pithecia monachus,Monk saki,34,1.32,2.26,3",
  "Lagotricha lagotricha,Common woolly monkey,91.3,5.39,6.60,3",
  "Ateles geoffroyi,Geoffroy's spider monkey,106.4,2.80,8.36,3",
  "Aloutta seniculus,Red howler monkey,46.8,1.98,3.41,3",
  "Procolobus badius,Western red colobus,78.7,2.69,5.74,3",
  "Nasalis larvatus,Proboscis monkey,64.25,2.63,5.02,3",
  "Miopithecus talapoin,Angolan talapoin,41.1,1.25,2.45,3",
  "Erythrocebus patas,Patas monkey,97.1,2.28,5.31,3",
  "Cercopithecus ascianus,Red-tailed monkey,61.5,1.73,3.21,3",
  "Cercopithecus mitis,Diademed monkey,75,2.00,3.84,3",
  "Cercocebus albigena,Gray-cheeked mangabey,110.5,3.31,6.83,3",
  "Papio anubis,Olive baboon,191,5.19,12.52,3",
  "Hylobates lar,Lar gibbon,102,2.46,9.53,3",
  "Pongo pygmaeus,Bornean orangutan,440,3.79,60.98,3",
  "Gorilla gorilla,Lowland gorilla,450,6.22,52.46,3",
  "Pan paniscus,Bonobo,392,5.11,46.89,3",
  "Pan troglodytes,Common chimpanzee,461,5.02,37.49,3",
  "Homo sapiens,Human,1470,11.09,127.98,3",
  "Carnivores,,,,,",
  "Mustela erminea,Ermine,4.00,0.18,0.22,2",
  "Mustela putorius,European polecat,8.30,0.54,0.58,2",
  "Neovison vison,American mink,8.50,0.51,0.66,2",
  "Cynictis penicillata,Yellow mongoose,14.48,0.73,0.61,2",
  "Bassariscus astutus,Ringtail,20.70,0.92,1.08,2",
  "Galictis vittata,Greater grisson,24.30,0.74,1.03,2",
  "Felis catus,Domestic cat,36.90,1.88,2.31,2",
  "Nasua narica,White-nosed coati,37.00,1.10,2.39,2",
  "Ailurus fulgens,Lesser panda,41.68,1.68,3.20,2",
  "Vulpes vulpes,Red fox,43.50,1.61,2.98,2",
  "Crocuta crocuta,Spotted hyena,162.50,6.06,9.78,2",
  "Pantera leo,African lion,258.00,9.87,16.67,2",
  "Phoca vitulina,Harbour seal,275.00,3.93,20.08,2",
  "Zalophus californianus,California sea lion,379.13,6.68,51.51,2",
  "Ursus maritimus,Polar bear,458.60,13.87,38.08,2",
  "Cetartiodactyls,,,,,",
  "Sus scrofa,Domestic pig,95.30,4.47,4.81,2",
  "Odocoileus virginianus,White tailed deer,160.00,10.96,7.79,2",
  "Lama glama,Llama,200.30,9.39,13.07,2",
  "Bos taurus indicus,Zebu,520.50,16.26,17.45,2",
  "Phocoena phocoena,Harbor porpoise,486.00,5.88,60.96,1",
  "Phocoena phocoena,Harbor porpoise,503.00,5.73,68.35,1",
  "Tursiops truncatus,Bottlenose dolphin,1500.00,22.42,236.33,2"
)

snap <- utils::read.csv(text = paste(c("Species,Common name,Brain mass (g),Vermal vol (mL),Hemispheric vol (mL),Source", printed), collapse = "\n"),
                        colClasses = "character", check.names = FALSE)

## ---- freeze-guard: write once; never silently overwrite --------------------
if (file.exists(snapshot_csv)) {
  old <- utils::read.csv(snapshot_csv, colClasses = "character", check.names = FALSE)
  if (!identical(old, snap))
    stop("Frozen snapshot already exists and DIFFERS from the transcription in this script: ",
         snapshot_csv, "\nDo not overwrite; resolve the difference against the paper first.",
         call. = FALSE)
  message("Snapshot already frozen and identical: ", snapshot_csv)
} else {
  utils::write.csv(snap, snapshot_csv, row.names = FALSE)
  message("Wrote frozen snapshot: ", snapshot_csv, "  (", nrow(snap), " rows)")
}
