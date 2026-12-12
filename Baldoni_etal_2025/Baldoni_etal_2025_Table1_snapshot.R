## Extract the printed table from the local PDF into a frozen source snapshot.
## step 42: publisher sources are read through ONE helper (_helpers/source_files.R); see _REPO_BOUNDARY.md
if (!exists("evom1_source_file", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  d <- if (length(a)) dirname(normalizePath(sub("^--file=", "", a[1]), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "source_files.R"))) d <- dirname(d)
  h <- file.path(d, "_helpers", "source_files.R")
  if (file.exists(h)) source(h, local = FALSE) else {   # a lone folder without the repository: the file must sit beside the script
    nm <- function(paper, name) stop("PRIVATE SOURCE NOT MOUNTED: ", paper, "/", name, call. = FALSE)
    assign("evom1_source_file", function(paper, name, ..., must_exist = TRUE) {
      p <- file.path(getwd(), name, ...); if (file.exists(p) || !must_exist) p else nm(paper, name) }, envir = globalenv())
    assign("evom1_source_dir", function(paper, ..., must_exist = TRUE) nm(paper, file.path(...)), envir = globalenv())
    assign("evom1_source_list", function(paper, ..., pattern = NULL, full.names = FALSE, ignore.case = FALSE)
      list.files(getwd(), pattern = pattern, full.names = full.names, ignore.case = ignore.case), envir = globalenv())
  }
})
me <- "Baldoni_etal_2025_Table1_snapshot.R"
args <- grep("^--file=", commandArgs(FALSE), value=TRUE)
if (!length(args) || basename(sub("^--file=", "", args[1])) != me) stop("Run this script with Rscript")
folder <- dirname(normalizePath(sub("^--file=", "", args[1])))
item_name <- sub("_snapshot\\.R$", "", me)
out <- file.path(folder, paste0(item_name, "_snapshot.csv"))
if (file.exists(out)) stop("Frozen snapshot already exists: ", out)
pdf <- evom1_source_list("Baldoni_etal_2025", must_exist = TRUE, pattern="^Baldoni-2025.*\\.pdf$", full.names=TRUE)
if (length(pdf) != 1L) stop("Expected one source PDF")
lines <- system2("pdftotext", c("-layout", shQuote(pdf), "-"), stdout=TRUE)
start <- grep("Table 1\\. Bayesian estimates of seasonal differences in regional brain volumes", lines)
end <- grep("^Estimated seasonal differences in regional brain volumes", lines)
stopifnot(length(start)==1L, length(end)==1L, end>start)
z <- lines[(start+1L):(end-1L)]
parts <- strsplit(trimws(z), "\\s{2,}", perl=TRUE)
parts <- Filter(function(p) length(p)==5L && p[1] != "Region", parts)
stopifnot(length(parts)==13L, all(lengths(parts)==5L))
dat <- as.data.frame(do.call(rbind, parts), stringsAsFactors=FALSE)
names(dat) <- c("Region", "Estimate (Δ winter − summer)", "Est. error", "95% CI lower", "95% CI upper")
foot <- lines[end]
foot <- paste(c(foot, lines[(end+1L):(end+3L)]), collapse=" ")
dat[nrow(dat)+1L,] <- c(foot, rep("",4))
utils::write.csv(dat, out, row.names=FALSE, na="", fileEncoding="UTF-8")
