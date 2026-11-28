## Load Libraries

## ---- paths: self-contained (Rscript or RStudio; full repo or lone folder) ----
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)             # Rscript file.R
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path                    # RStudio: Source
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path  # RStudio: Run
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and click Source (save first).", call. = FALSE)
})
folder <- paper_dir <- dirname(.sp)                                   # this paper's folder
item_name <- table_name <- tools::file_path_sans_ext(basename(.sp))  # = file name (matches __ReadMe.xlsx)
base <- dataset_root <- local({                                      # repo root; NA if run as a lone folder
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})
setwd(folder)

library(readxl)
library(rstudioapi)

#1. Source
setwd(paste0(base, "/"))
setwd(paste0(base, "/"))

#2. Table 4
##1. Read direct from xl
folder_path <- paste0(folder, "/")
tabledirectxl <- read_excel(paste0(folder_path,"Iwaniuk_etal_2001_Table4_snapshot.xlsx"), skip = 2, n_max = 64)

##2. Update Species Names
tabledirectxl[which(tabledirectxl$Species == "C. capucinus"), "Species"] <- "Cebus capucinus"
tabledirectxl[which(tabledirectxl$Species == "C. diana"), "Species"] <- "Cercopithecus diana"
tabledirectxl[which(tabledirectxl$Species == "C. neglectus"), "Species"] <- "Cercopithecus neglectus"
tabledirectxl[which(tabledirectxl$Species == "C. guereza"), "Species"] <- "Colobus guereza"
tabledirectxl[which(tabledirectxl$Species == "M.fuscata"), "Species"] <- "Macaca fuscata"
tabledirectxl[which(tabledirectxl$Species == "M. mulatta"), "Species"] <- "Macaca mulatta"
tabledirectxl[which(tabledirectxl$Species == "M. nigra"), "Species"] <- "Macaca nigra"
tabledirectxl[which(tabledirectxl$Species == "M. radiata"), "Species"] <- "Macaca radiata"
tabledirectxl[which(tabledirectxl$Species == "P. cynocephalus"), "Species"] <- "Papio cynocephalus"
tabledirectxl[which(tabledirectxl$Species == "P. hamadrayas"), "Species"] <- "Papio hamadrayas"
tabledirectxl[which(tabledirectxl$Species == "P. ursinus"), "Species"] <- "Papio ursinus"
tabledirectxl[which(tabledirectxl$Species == "P. johnii"), "Species"] <- "Presbytis johnii"
tabledirectxl[which(tabledirectxl$Species == "H. syndactylus"), "Species"] <- "Hylobates syndactylus"
tabledirectxl[which(tabledirectxl$Species == "P. troglodytes"), "Species"] <- "Pan troglodytes"
tabledirectxl[which(tabledirectxl$Species == "A. occidentalis"), "Species"] <- "Avahi occidentalis"
tabledirectxl[which(tabledirectxl$Species == "E. mongoz"), "Species"] <- "Eulemur mongoz"
tabledirectxl[which(tabledirectxl$Species == "T. syrichta"), "Species"] <- "Tarsius syrichta"

##3. Adding Family 
tabledirectxl$Family[2:12] <- "Atelidae"
tabledirectxl$Family[14:17] <- "Callitrichidae"
tabledirectxl$Family[19:38] <- "Cercopithecidae"
tabledirectxl$Family[40] <- "Cheirogaleidae"
tabledirectxl$Family[43:48] <- "Hominidae"
tabledirectxl$Family[50:51] <- "Indridae"
tabledirectxl$Family[53:56] <- "Lemuridae"
tabledirectxl$Family[58:62] <- "Loridae"
tabledirectxl$Family[64] <- "Tarsiidae"

##4. Correction - Spelling Error
tabledirectxl[which(tabledirectxl$Species == "Galago sengalensis"), "Species"] <- "Galago senegalensis"

#3. Save
## Finalize dataframe (UPDATE!!!)
final.dataframe <- tabledirectxl

## Get Item name: Get Path of the current script, Extract the file name, Remove the ".R" extension
item_name <- gsub("\\.R$", "", basename(.sp))

## Get Item encoded
filecodes <- read_excel(file.path(base, "__ReadMe.xlsx"), sheet = "Sheet1")
item_encoded <- filecodes$"Item encoded"[match(item_name, filecodes$"Item name")]

## Save dataframe to a CSV file
write.csv(final.dataframe, file = paste0(folder_path, item_name, ".csv"), row.names = FALSE)

## Save dataframe to a TSV file in the online database
tsv_file_path <- paste0(file.path(base, "__Public", "comparative-data"), "/")
write.table(final.dataframe, file = paste0(tsv_file_path, item_encoded, ".tsv"), sep = "\t", row.names = FALSE)
