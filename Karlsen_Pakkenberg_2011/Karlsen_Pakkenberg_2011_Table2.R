## Karlsen & Pakkenberg 2011 - Table 2 : snapshot -> analysis-ready CSV
## The XLSX snapshot preserves the complete published Table 2; this script keeps numeric
## bilateral volume, surface area and cortical thickness for both groups.

.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and Source.", call. = FALSE)
})
folder <- dirname(.sp); setwd(folder); options(scipen = 999, stringsAsFactors = FALSE)
suppressMessages(library(readxl))

grid <- as.data.frame(read_excel("Karlsen_Pakkenberg_2011_Table2_snapshot.xlsx",
                                sheet = "Table 2", col_names = FALSE,
                                col_types = "text", .name_repair = "minimal"),
                      check.names = FALSE)
stopifnot(identical(dim(grid), c(23L, 11L)))
raw <- grid[5:22, , drop = FALSE]
names(raw) <- c("Region", "Group", "Volume", "Volume_CV", "Volume_2p",
                "Surface", "Surface_CV", "Surface_2p",
                "Thickness", "Thickness_CV", "Thickness_2p")
stopifnot(all(raw$Group %in% c("Control", "DS")))
# In print, the region is labelled on the Control row and blank on the DS row.
for (i in seq_len(nrow(raw))) if (is.na(raw$Region[i])) raw$Region[i] <- raw$Region[i - 1L]
num <- function(x) suppressWarnings(as.numeric(as.character(x)))
d <- data.frame(
  Region = trimws(raw$Region), Group = trimws(raw$Group),
  Volume.cm3 = num(raw$Volume), Surface.cm2 = num(raw$Surface), Thickness.mm = num(raw$Thickness),
  stringsAsFactors = FALSE)
write.csv(d, "Karlsen_Pakkenberg_2011_Table2.csv", row.names = FALSE, na = "NA")
cat("Table 2:", nrow(d), "analysis-ready rows\n")


## ---- public TSV (database online copy) ----
## Written into <repo-root>/__Public/comparative-data when run inside the repo (root = has __ReadMe.xlsx).
.tsv_base <- local({ d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_ })
if (!is.na(.tsv_base)) {
  .td <- file.path(.tsv_base, "__Public", "comparative-data")
  if (!dir.exists(.td)) dir.create(.td, recursive = TRUE)
  write.table(d, file.path(.td, "10.1093%2Fcercor%2Fbhr033_Table2.tsv"),
              sep = "\t", row.names = FALSE, quote = TRUE, na = "NA", eol = "\n")
}
