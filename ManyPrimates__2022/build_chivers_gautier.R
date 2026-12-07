# Rebuild the seven new chapter tables and refresh only their distinct app labels.
a<-grep("^--file=",commandArgs(FALSE),value=TRUE)
stopifnot(length(a)==1)
here<-dirname(normalizePath(sub("^--file=","",a[1])));repo<-dirname(here)
catalog<-read.csv(file.path(here,"ManyPrimates_built_items.csv"))
selected<-grepl("^(Chivers__1984|Gautier__1988)_",catalog$item)
run<-function(p){status<-system2(file.path(R.home("bin"),"Rscript"),shQuote(p));if(status!=0)stop("Build failed: ",p)}
# The batch identity workbook was a stand-in until these items reached __ReadMe.xlsx; if it is
# gone, build against the live registry instead of pointing at a missing file.
wb<-file.path(here,"ManyPrimates_Chivers_Gautier_build_registry.xlsx")
if(file.exists(wb))Sys.setenv(DATASET_REGISTRY=wb)else Sys.unsetenv("DATASET_REGISTRY")
for(p in catalog$reader[selected])run(file.path(repo,p))
Sys.unsetenv("DATASET_REGISTRY")
# Step 27: the supplementary merge is retired; the one route rebuilds the table (__compiled/build_compiled.R).
run(file.path(repo,"__compiled/build_compiled.R"))
# The app reads the canonical merge through GH; do not recreate the removed
# data/ copy, which build_data.R rejects as a stale duplicate.
run(file.path(repo,"_keys/build_variable_definitions.R"))
# Step 30: _keys/trait_authority.csv is retired; the route check is _checks/check_label_datasets.R.
run(file.path(repo,"_checks/check_label_datasets.R"))
