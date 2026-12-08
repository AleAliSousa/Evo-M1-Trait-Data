## Manger_etal_2010_TABLE1_snapshot.R -- writes the frozen snapshot of
## Table 1 (journal pp. 816-817) of Manger et al. 2010.
##
## Snapshot HOWTO method 5 (hand transcription): the printed table is typed
## below VERBATIM, in printed layout (group heading rows kept as rows with
## empty value cells; wrapped species names joined onto one line; values
## exactly as printed, including the Pinnipedia brain masses printed without
## decimals and the manatee spelled "Trichechus inguinus"). The script
## writes the block to the snapshot CSV once and then REFUSES to overwrite
## a differing frozen copy (freeze-guard, Heiss_etal_1985 /
## Jacobs_etal_2018 pattern).
## Transcribed from the PDF text layer by an AI assistant (Buddy) on
## 2026-12-07 and verified cell by cell against the rendered page images
## of journal pp. 816 and 817 at 200 dpi, which agreed throughout.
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
## Table 1. Brain masses and corpus callosum mid-sagittal cross-sectional
## areas used for analysis in the current study. Columns: Species | Brain
## mass (g) | Corpus callosum area (cm2) | CCA:Bm ratio | Source.
## Source key (printed at the foot of the table, journal p. 817):
## 1, this study; 2, Hakeem et al., 2005; 3, Anthony, 1938; 4, Shoshani
## et al., 2006; 5, Rilling and Insel, 1999; 6, Fears et al., 2009,
## weighted means; 7, Bauchot and Stephan, 1961; 8, Saban et al., 1990;
## 9, Tarpley and Ridgway, 1994; 10, Keogh and Ridgway, 2008; 11, Stephan
## et al., 1991.
printed <- c(
  "Elephants,,,,",
  "\"Loxodonta africana, LA1, male\",5145.00,8.515,0.17,1",
  "\"Loxodonta africana, LA2, male\",5250.00,10.192,0.18,1",
  "\"Loxodonta africana, LA3, male\",4835.00,9.191,0.18,1",
  "\"Loxodonta africana, female\",4026.60,12.800,0.23,2",
  "\"Elephas maximus, male\",4460.00,8.085,0.17,3",
  "\"Elephas maximus, female\",5220.00,12.570,0.20,4",
  "Primates,,,,",
  "Homo sapiens,1345.66,6.900,0.24,5",
  "Pan paniscus,322.40,2.733,0.24,5",
  "Pan troglodytes,349.44,2.767,0.24,5",
  "Gorilla gorilla,397.31,2.961,0.23,5",
  "Pan pygmaeus,421.55,3.191,0.24,5",
  "Hylobates lar,85.99,1.071,0.24,5",
  "Papio cynocephalus,148.46,1.242,0.21,5",
  "Macaca mulatta,81.95,1.031,0.23,5",
  "Cercocebus atys,102.77,1.015,0.22,5",
  "Cebus apella,68.89,0.788,0.22,5",
  "Saimiri sciureus,23.93,0.437,0.23,5",
  "Chlorocebus aethiops,70.29,0.890,0.23,6",
  "Galago demidovii,3.38,0.032,0.12,7",
  "Perodicticus potto,14.00,0.161,0.17,7",
  "Lemur macaco,23.60,0.210,0.16,8",
  "Daubentonia madagascariensis,45.15,0.370,0.17,8",
  "Lagothrix lagothrica,101.00,0.390,0.13,8",
  "Papio hamadryas,201.00,1.160,0.18,8",
  "Cetacea,,,,",
  "Cephalorhynchus commersonii,747.66,1.744,0.15,9",
  "Delphinus delphis,724.60,1.547,0.14,9",
  "Globicephala macrorhynchus,2549.33,4.104,0.15,9",
  "Lissodelphis borealis,1162.00,1.600,0.11,9",
  "Lagenorhynchus obliquidens,1217.50,2.182,0.14,9",
  "Orcinus orca,6060.33,5.653,0.13,9",
  "Orcinus orca,6052.00,5.350,0.13,10",
  "Pseudorca crassidens,4444.50,4.569,0.13,9",
  "Stenella attenuata,739.75,1.699,0.14,9",
  "Stenella longirostris,644.50,1.611,0.15,9",
  "Steno bredanensis,1539.00,2.083,0.13,9",
  "Inia geoffrensis,630.00,1.393,0.14,10",
  "Tursiops truncatus,1508.63,2.624,0.14,10",
  "Tursiops truncatus,1567.00,2.835,0.15,9",
  "Balaenoptera acutorostrata,2217.00,3.348,0.14,9",
  "Sirenia,,,,",
  "Trichechus inguinus,188.00,0.895,0.17,3",
  "Pinnipedia,,,,",
  "Odobenus rosmarus,1250,1.887,0.13,9",
  "Phocarctos hookeri,488,1.75,0.17,3",
  "Monachus albiventer,345,1.01,0.14,3",
  "Insectivora,,,,",
  "Tenrec ecaudatus,2.59,0.009,0.07,11",
  "Setifer setosus,1.52,0.007,0.07,11",
  "Hemicentetes semispinosus,0.84,0.005,0.08,11",
  "Echinops telfairi,0.62,0.002,0.06,11",
  "Geogale aurita,0.13,0.001,0.05,11",
  "Oryzorictes talpoides,0.58,0.007,0.10,11",
  "Microgale dobsoni,0.56,0.007,0.10,11",
  "Microgale talazaci,0.77,0.009,0.10,11",
  "Limnogale mergulus,1.15,0.017,0.12,11",
  "Potamogale velox,4.15,0.062,0.16,11",
  "Micropotamogale ruwenzorii,1.13,0.011,0.10,11",
  "Chrysochloris stuhlmanni,0.74,0.008,0.10,11",
  "Solenodon paradoxus,4.72,0.027,0.10,11",
  "Echinosorex gymnurus,6.08,0.070,0.15,11",
  "Hylomys suillus,1.20,0.014,0.11,11",
  "Atelerix algirus,3.26,0.025,0.11,11",
  "Erinaceus europaeus,3.37,0.015,0.09,11",
  "Hemiechinus auritus,1.88,0.016,0.10,11",
  "Desmana moschata,4.00,0.051,0.14,11",
  "Galemys pyrenaicus,1.33,0.021,0.13,11",
  "Talpa europaea,1.02,0.011,0.11,11",
  "Parascalops breweri,0.88,0.007,0.09,11",
  "Scalopus aquaticus,1.31,0.019,0.13,11",
  "Sorex alpinus,0.26,0.004,0.10,11",
  "Sorex araneus,0.22,0.003,0.09,11",
  "Sorex cinereus,0.17,0.003,0.10,11",
  "Sorex fumeus,0.24,0.005,0.12,11",
  "Sorex minutus,0.12,0.002,0.09,11",
  "Microsorex hoyi,0.10,0.002,0.10,11",
  "Neomys anomalus,0.28,0.003,0.09,11",
  "Neomys fodiens,0.33,0.004,0.09,11",
  "Blarina brevicauda,0.39,0.005,0.10,11",
  "Cryptotis parva,0.25,0.003,0.09,11",
  "Anourosorex squamipes,0.39,0.003,0.08,11",
  "Crocidura flavescens,0.41,0.004,0.08,11",
  "Crocidura russula,0.20,0.002,0.09,11",
  "Suncus etruscus,0.06,0.001,0.08,11",
  "Suncus murinus,0.38,0.004,0.09,11",
  "Scutisorex somereni,0.64,0.006,0.09,11",
  "Sylvisorex granti,0.17,0.002,0.08,11",
  "Sylvisorex megalura,0.19,0.002,0.07,11",
  "Ruwenzorisorex suncoides,0.37,0.005,0.10,11",
  "Myosorex babaulti,0.36,0.006,0.11,11",
  "Tupaiidae,,,,",
  "Tupaia glis,3.20,0.033,0.12,7",
  "Myrmecophaga,,,,",
  "Myrmecophaga jubata,87.00,0.605,0.18,3",
  "Perissodactyla,,,,",
  "Diceros bicornis,531.00,2.515,0.20,1",
  "Diceros bicornis,550.00,2.385,0.19,3",
  "Equus caballus,585.00,2.425,0.19,3",
  "Artiodactyla,,,,",
  "Hippopotamus amphibius,530.00,1.790,0.17,3",
  "Camelus dromedarius,526.00,1.735,0.16,3",
  "Giraffa camelopardalis,509.00,1.801,0.17,1",
  "Rangifer tarandus,287.00,1.345,0.18,3",
  "Oryx dammah,244.00,1.173,0.17,1",
  "Macroscelididae,,,,",
  "Elephantulus myurus,1.27,0.015,0.11,1",
  "Chiroptera,,,,",
  "Rousettus aegyptiacus,2.60,0.017,0.10,1",
  "Miniopterus schreibersii,0.27,0.004,0.10,1",
  "Rodentia,,,,",
  "Tatera brantsii,1.61,0.027,0.14,1",
  "Thryonomys swinderianus,13.75,0.132,0.15,1",
  "Hystrix africaeaustralis,38.87,0.379,0.18,1",
  "Hydrochaeris hydrochaeris,60.00,0.445,0.17,3",
  "Carnivora,,,,",
  "Panthera leo,231.00,1.160,0.18,3",
  "Hyaena striata,198.00,0.815,0.20,3",
  "Felis caracal,54.00,0.425,0.17,3",
  "Ursus arctos,400.00,2.370,0.21,3",
  "Ursus maritimus,470.00,2.330,0.20,3",
  "Helarctos malayanus,217.00,1.155,0.18,3",
  "Canis lupus,130.00,0.975,0.20,3",
  "Canis vulpes,44.00,0.495,0.20,3",
  "Lutra lutra,34.00,0.370,0.19,3",
  "Mustela putorius,8.30,0.072,0.13,1"
)

snap <- utils::read.csv(text = paste(c("Species,Brain mass (g),Corpus callosum area (cm2),CCA:Bm ratio,Source", printed), collapse = "\n"),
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
