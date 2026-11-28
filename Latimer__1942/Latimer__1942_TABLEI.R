.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  stop("Run with Rscript file.R", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))
base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})
setwd(folder)

## ---- read source-shaped Panel A: adjacent male/female blocks, p. 43 ----
grid <- read.csv("Latimer__1942_TABLEI_snapshot.csv", header=FALSE,
                 colClasses="character", fill=TRUE, na.strings=character(),
                 check.names=FALSE, stringsAsFactors=FALSE)
stopifnot(ncol(grid)==6L, nrow(grid)==18L,
          grid[1,1]=="TABLE I", grid[5,1]=="A. Weights and linear measurements",
          grid[3,2]=="162 male dogs", grid[3,4]=="159 female dogs")
source_rows <- grid[6:18,,drop=FALSE]
source_rows <- source_rows[nzchar(source_rows[[1]]),,drop=FALSE]
stopifnot(nrow(source_rows)==12L)
split_pair <- function(value) {
 parts <- strsplit(value, " ± ", fixed=TRUE)[[1]]
 if(length(parts)!=2L || anyNA(suppressWarnings(as.numeric(parts))))
  stop("Invalid printed mean ± SE pair: ",value,call.=FALSE)
 as.numeric(parts)
}
parse_sex <- function(sex,mean_col,cv_col,n) {
 out <- lapply(seq_len(nrow(source_rows)), function(i) {
  label <- source_rows[i,1]
  unit <- if(label=="Body weight (kilos)") "kg" else if(grepl("\\(cm\\)$",label)) "cm" else "g"
  structure <- sub(" \\(cm\\)$| \\(kilos\\)$","",label)
  avg <- split_pair(source_rows[i,mean_col]); cv <- split_pair(source_rows[i,cv_col])
  data.frame(structure_as_published=structure,
             measure=if(unit=="cm") "length" else "mass",
             unit_as_published=unit,sex=sex,n=n,
             value_mean=avg[1],value_se=avg[2],
             cv_pct=cv[1],cv_se_pct=cv[2],stringsAsFactors=FALSE)
 })
 do.call(rbind,out)
}
x <- rbind(parse_sex("male",2L,3L,162L),parse_sex("female",4L,5L,159L))

## ---- species harmonisation via the Stephan-collection key (Latimer1942 token) ----
key <- readr::read_csv(file.path(base, "_keys", "Stephan", "species_key.csv"), show_col_types = FALSE)
key_lat <- key[key$source_publication == "Latimer__1942", ]
if (nrow(key_lat) == 0L)
  stop("No species_key.csv rows for source_publication == \"Latimer__1942\" -- key rows are scoped to the paper folder name (_keys/SPECIES_NAMING.md sec 3b)", call. = FALSE)
lk <- setNames(key_lat$accepted_name, tolower(key_lat$variant_name))
x$Species <- lk[["dog"]]
x$species_as_published <- "dog"

## ---- project units: mass -> mg (g x1000, kg x1,000,000); length stays cm (no project-unit
## conversion defined for length in __HOWTO_build_a_dataset_file.md sec.6) ----
x$value_mean_mg <- ifelse(x$measure == "mass" & x$unit_as_published == "g",  x$value_mean * 1000,
                    ifelse(x$measure == "mass" & x$unit_as_published == "kg", x$value_mean * 1e6, NA))
x$value_se_mg   <- ifelse(x$measure == "mass" & x$unit_as_published == "g",  x$value_se * 1000,
                    ifelse(x$measure == "mass" & x$unit_as_published == "kg", x$value_se * 1e6, NA))
x$value_mean_cm <- ifelse(x$measure == "length", x$value_mean, NA)
x$value_se_cm   <- ifelse(x$measure == "length", x$value_se, NA)

x$source_location <- "Table I panel A, p. 43"
x$data_role       <- "primary"

out <- x[, c("Species", "species_as_published", "sex", "n", "structure_as_published", "measure",
             "value_mean_mg", "value_se_mg", "value_mean_cm", "value_se_cm",
             "cv_pct", "cv_se_pct", "source_location", "data_role")]

readr::write_csv(out, "Latimer__1942_TABLEI.csv", na = "")
message(item_name, ": ", nrow(out), " rows written")

## ---- public TSV ----
tsv_dir      <- file.path(base, "__Public", "comparative-data")
item_encoded <- if (!is.na(base) && file.exists(file.path(base, "__ReadMe.xlsx"))) {
  fc <- readxl::read_excel(file.path(base, "__ReadMe.xlsx"), sheet = "Sheet1")
  fc$`Item encoded`[match(item_name, fc$`Item name`)][1]
} else NA_character_
if (length(item_encoded) == 0 || is.na(item_encoded) || !nzchar(item_encoded)) {
  warning("No 'Item encoded' for '", item_name, "'; TSV skipped.")
} else if (dir.exists(path.expand(tsv_dir))) {
  write.table(out, file.path(path.expand(tsv_dir), paste0(item_encoded, ".tsv")), sep = "\t", row.names = FALSE)
  message("Wrote TSV: ", item_encoded)
}
