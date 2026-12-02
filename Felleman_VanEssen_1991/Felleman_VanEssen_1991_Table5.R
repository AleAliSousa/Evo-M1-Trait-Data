## Felleman & Van Essen (1991), Cerebral Cortex 1:1-47 -- Table 5.
## "Connectivity table for visual areas": laminar origin/termination/direction and
## hierarchical-relationship codes for 184 interareal pathway pairs. Transcribed by
## visual reading of the rendered page images (the laminar-code columns are mostly
## absent from the PDF's text layer). The six reference columns come from
## the facing pages. Asterisks delimit the printed italic citations.

options(scipen=999)
.sp<-local({a<-grep("^--file=",commandArgs(FALSE),value=TRUE);if(length(a))return(normalizePath(sub("^--file=","",a[1])));if(requireNamespace("rstudioapi",quietly=TRUE)&&rstudioapi::isAvailable()){p<-rstudioapi::getSourceEditorContext()$path;if(nzchar(p))return(normalizePath(p))};stop("Run with Rscript or Source in RStudio.",call.=FALSE)})
folder<-dirname(.sp);item_name<-tools::file_path_sans_ext(basename(.sp));base<-local({d<-folder;while(dirname(d)!=d&&!file.exists(file.path(d,"__ReadMe.xlsx")))d<-dirname(d);if(file.exists(file.path(d,"__ReadMe.xlsx")))d else NA_character_})

## Read the printed side-by-side Outputs / Inputs grid. The source repeats
## area names only at the start of a block; fill that context here for analysis.
grid<-read.csv(file.path(folder,paste0(item_name,"_snapshot.csv")),header=FALSE,
               skip=3L,colClasses="character",na.strings=NULL,check.names=FALSE)
page_row_counts <- c(55L, 49L, 53L, 27L)  # Printed pp. 18, 20, 22 and 24
stopifnot(nrow(grid)==sum(page_row_counts),ncol(grid)==18L)
from<-sub(" (cont'd)", "", grid[[1]], fixed=TRUE)
input_to<-sub(" (cont'd)", "", grid[[7]], fixed=TRUE)
for(i in seq_along(from)) if(!nzchar(from[i])) from[i]<-from[i-1L]
stopifnot(all(grid[[6]]==grid[[2]]),
          all(!nzchar(input_to) | input_to==from))
levels<-suppressWarnings(as.integer(grid[[12]]))
clean<-data.frame(from_area=from,to_area=grid[[2]],
                  Origin_out=grid[[3]],Term_out=grid[[4]],Dir_out=grid[[5]],
                  Origin_in=grid[[8]],Term_in=grid[[9]],Dir_in=grid[[10]],
                  HierRel=grid[[11]],Levels=levels,stringsAsFactors=FALSE)
references <- grid[13:18]
names(references) <- c("Origin_refs_out", "Term_refs_out", "Special_refs_out",
                       "Origin_refs_in", "Term_refs_in", "Special_refs_in")
clean <- cbind(clean, references)

stopifnot(
  !anyDuplicated(clean[c("from_area", "to_area")]),
  all(c("from_area","to_area","Origin_out","Term_out","Dir_out",
        "Origin_in","Term_in","Dir_in","HierRel","Levels") %in% names(clean)),
  !anyNA(clean$from_area), !anyNA(clean$to_area)
)

write.csv(clean,file.path(folder,paste0(item_name,".csv")),row.names=FALSE,na="NA")
if(!is.na(base)){fc<-readxl::read_excel(file.path(base,"__ReadMe.xlsx"),sheet="Sheet1");enc<-fc$`Item encoded`[match(item_name,fc$`Item name`)];if(!is.na(enc)&&nzchar(enc))write.table(clean,file.path(base,"__Public","comparative-data",paste0(enc,".tsv")),sep="\t",row.names=FALSE,na="NA")else warning("Registry row pending for ",item_name,"; public TSV skipped.")}
message(item_name,": ",nrow(clean)," rows written")
