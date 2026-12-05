suppressPackageStartupMessages(library(readr))
a<-grep("^--file=",commandArgs(FALSE),value=TRUE)
here<-if(length(a))dirname(normalizePath(sub("^--file=","",a[1])))else getwd()
repo<-dirname(here)
catalog<-read_csv(file.path(here,"ManyPrimates_built_items.csv"),show_col_types=FALSE)
# Select the identity workbook for each batch until registered in the live workbook.
for(i in seq_len(nrow(catalog))){
 it<-catalog$item[i];supp<-it%in%c("Kamilar_Cooper_2013_S2","Nunn_Samson_2018_SupplementaryTable1","Grueter_etal_2013_TableS1")
 # Batch identity workbooks were a stand-in until these items reached __ReadMe.xlsx; once one is
 # gone the live registry is the authority, so DATASET_REGISTRY stays unset for that item.
 wb<-file.path(here,if(grepl("^(Chivers__1984|Gautier__1988)_",it))"ManyPrimates_Chivers_Gautier_build_registry.xlsx"else if(supp)"ManyPrimates_supplements_build_registry.xlsx"else"ManyPrimates_all_items_build_registry.xlsx")
 if(file.exists(wb))Sys.setenv(DATASET_REGISTRY=wb)else Sys.unsetenv("DATASET_REGISTRY")
 source(file.path(repo,catalog$reader[i]),local=new.env())
}
Sys.unsetenv("DATASET_REGISTRY")
# Step 27: the supplementary merge is retired; the one route rebuilds the table (run, not sourced: it finds
# the repository from its own path).
if(system2(file.path(R.home("bin"),"Rscript"),shQuote(file.path(repo,"__compiled/build_compiled.R")))!=0)stop("Build failed: __compiled/build_compiled.R")
