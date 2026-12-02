# Felleman & Van Essen (1991), Table 3, printed p. 10.
script_path <- local({
  for (frame in rev(sys.frames())) {
    if (!is.null(frame$ofile)) return(normalizePath(frame$ofile))
  }
  arg <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(arg)) return(normalizePath(sub("^--file=", "", arg[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    path <- rstudioapi::getSourceEditorContext()$path
    if (nzchar(path)) return(normalizePath(path))
  }
  stop("Run with Rscript or source().", call. = FALSE)
})
folder <- dirname(script_path)
item_name <- tools::file_path_sans_ext(basename(script_path))
grid <- read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), check.names = FALSE,
                 colClasses = "character", na.strings = NULL, stringsAsFactors = FALSE)
areas <- grid[["From"]]
targets <- names(grid)[-1]
stopifnot(length(areas) == 35L, !anyDuplicated(areas), identical(areas, targets))
from <- rep(areas, each = length(targets))
to <- rep(targets, times = length(areas))
mark <- as.vector(t(as.matrix(grid[-1])))
diagonal <- mark == "(shaded)"
present <- mark %in% c("+ (large)", "+ (small)")
absent <- mark %in% c(".", "NR", "NR?")
stopifnot(all(diagonal == (from == to)), all(diagonal | present | absent | mark %in% c("", "?")))

# Keep the established analytical symbol codes. The size carried by the
# snapshot determines the evidence tier following the printed caption.
symbol <- mark
symbol[present] <- "+"
symbol[diagonal] <- "DIAG"
code <- rep(NA_integer_, length(mark))
code[present] <- 1L
code[absent] <- 0L
tier <- rep("", length(mark))
tier[mark == "+ (large)"] <- "manuscript"
tier[mark == "+ (small)"] <- "abstract_or_unpublished"
clean <- data.frame(from_area = from, to_area = to, symbol_as_published = symbol,
                    is_diagonal_intrinsic = diagonal, connection_code = code,
                    evidence_tier = tier, uncertain_existence = mark %in% c("?", "NR?"),
                    nonreciprocal_flag = mark %in% c("NR", "NR?"), stringsAsFactors = FALSE)
write.csv(clean, file.path(folder, paste0(item_name, ".csv")), row.names = FALSE, na = "NA")

root <- folder
while (!file.exists(file.path(root, "__ReadMe.xlsx")) && dirname(root) != root) root <- dirname(root)
if (file.exists(file.path(root, "__ReadMe.xlsx"))) {
  registry <- readxl::read_excel(file.path(root, "__ReadMe.xlsx"), sheet = "Sheet1")
  code <- registry[["Item encoded"]][match(item_name, registry[["Item name"]])]
  if (!is.na(code) && nzchar(code)) {
    write.table(clean, file.path(root, "__Public", "comparative-data", paste0(code, ".tsv")),
                sep = "\t", row.names = FALSE, na = "NA")
  } else {
    warning("Registry row pending for ", item_name, "; public TSV skipped.")
  }
}
message(item_name, ": ", nrow(clean), " rows written")
