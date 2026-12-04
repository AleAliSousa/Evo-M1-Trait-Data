## Gatome_etal_2010_a_Table2.R -- frozen printed table -> analysis CSV + public TSV
##
## Gatome, C. W., Slomianka, L., Mwangi, D. K., Lipp, H.-P., & Amrein, I. (2010). The entorhinal
## cortex of the Megachiroptera: A comparative study of Wahlberg's epauletted fruit bat and the
## straw-coloured fruit bat. Brain Structure and Function, 214(4), 375-393.
## https://doi.org/10.1007/s00429-010-0239-z
##
## TABLE 2 (printed p. 387, PDF p. 13): "Total number of neurons in MEA layer II" -- one
## optical-fractionator estimate and CE per animal (4 adult females per species).
## Source: the Springer PDF in this folder (added by the owner 3 Dec 2026). Snapshot in the printed
## layout (one row per animal, species label once per group, thousands separators kept). The
## values were first taken from the ZORA postprint (animals as columns there) and are identical.
## Results text (p. 387): E. helvum mean 62,022 (SD 8,469, CE = 0.08); E. wahlbergi 30,675
## (SD 2,470, CE = 0.09). Read as text and never edited here.

## 0. PATHS --------------------------------------------------------
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or source() the saved file.", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))   # "Gatome_etal_2010_a_Table2"
base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})
snapshot_csv <- file.path(folder, paste0(item_name, "_snapshot.csv"))
final_csv    <- file.path(folder, paste0(item_name, ".csv"))
checks_csv   <- file.path(folder, "reference_tables", paste0(item_name, "_checks.csv"))
tsv_dir      <- if (!is.na(base)) file.path(base, "__Public", "comparative-data") else NA
invisible(Sys.setlocale("LC_CTYPE", "en_US.UTF-8"))
if (!file.exists(snapshot_csv)) stop("Frozen manual snapshot missing: re-transcribe Table 2 from the PDF in this folder (p. 387).", call. = FALSE)

## 1. PACKAGES ------------------------------------------------------
library(readxl)

## 2. LOAD ----------------------------------------------------------
snap <- read.csv(snapshot_csv, check.names = FALSE, stringsAsFactors = FALSE,
                 colClasses = "character", encoding = "UTF-8")
stopifnot(identical(names(snap), c("Species", "Animal", "Estimated total cell number", "CE")),
          nrow(snap) == 8L, identical(snap$Species[c(1, 5)], c("E. helvum", "E. wahlbergi")),
          all(snap$Species[-c(1, 5)] == ""), identical(snap$Animal, as.character(rep(1:4, 2))))
species  <- rep(c("E. helvum", "E. wahlbergi"), each = 4)   # fill the printed once-per-group label
binomial <- c("E. helvum" = "Eidolon helvum", "E. wahlbergi" = "Epomophorus wahlbergi")

## 3. CLEAN (one row per animal) ----------------------------------------
final.dataframe <- data.frame(
  species_as_published = species, Species = unname(binomial[species]),
  animal_as_published = snap$Animal, sex = "female", age_class = "adult",
  region = "medial entorhinal area (MEA)", layer = "II",
  total_neurons = as.numeric(gsub(",", "", snap$`Estimated total cell number`, fixed = TRUE)),
  coefficient_of_error = as.numeric(snap$CE),
  total_as_printed = snap$`Estimated total cell number`, ce_as_printed = snap$CE,
  method = "optical fractionator (40 x 40 um frame, 10 um disector, number-weighted section thickness)",
  measure = "total neuron number", data_role = "primary",
  source_location = "Table 2, printed p. 387", stringsAsFactors = FALSE)
final.dataframe <- cbind(record_id = sprintf("r%04d", seq_len(nrow(final.dataframe))),
                         row_type = "data", final.dataframe, stringsAsFactors = FALSE)

## 4. CHECKS: Results text means/SD/CE ----------------------------------
ck <- list()
add <- function(id, basis, obs, exp, tol) ck[[length(ck) + 1]] <<- data.frame(
  check_id = id, basis = basis, observed = obs, expected = exp, difference = round(obs - exp, 6),
  tolerance = tol, status = ifelse(abs(obs - exp) <= tol + 1e-9, "pass", "mismatch"), stringsAsFactors = FALSE)
txt <- list("E. helvum" = c(62022, 8469, 0.08), "E. wahlbergi" = c(30675, 2470, 0.09))
for (s in names(txt)) {
  x <- final.dataframe[final.dataframe$species_as_published == s, ]
  add(paste("mean", s), "mean of 4 animals vs Results text", round(mean(x$total_neurons)), txt[[s]][1], 1)
  add(paste("sd", s), "SD (n-1) of 4 animals vs Results text", round(sd(x$total_neurons)), txt[[s]][2], 1)
  add(paste("ce_mean", s), "mean CE vs Results text (2 decimals)", round(mean(x$coefficient_of_error), 2), txt[[s]][3], 0.005)
}
checks <- do.call(rbind, ck)
if (any(checks$status != "pass")) warning(sum(checks$status != "pass"), " checks mismatch; printed values kept.")
cat("Checks:", sum(checks$status == "pass"), "pass /", nrow(checks), "\n")

## 5. WRITE CSV + CHECKS + PUBLIC TSV ----------------------------------
write.csv(final.dataframe, final_csv, row.names = FALSE, na = "", fileEncoding = "UTF-8")
dir.create(dirname(checks_csv), showWarnings = FALSE)
write.csv(checks, checks_csv, row.names = FALSE, na = "", fileEncoding = "UTF-8")
if (!is.na(tsv_dir) && dir.exists(tsv_dir)) {
  filecodes    <- read_excel(file.path(base, "__ReadMe.xlsx"), sheet = "Sheet1")
  item_encoded <- filecodes$`Item encoded`[match(item_name, filecodes$`Item name`)]
  if (length(item_encoded) != 1L || is.na(item_encoded) || !nzchar(item_encoded) ||
      grepl("_$|\\s", item_encoded))
    stop("No usable 'Item encoded' in __ReadMe.xlsx for ", item_name,
         " -- refusing to write NA.tsv.", call. = FALSE)
  write.table(final.dataframe, file.path(tsv_dir, paste0(item_encoded, ".tsv")),
              sep = "\t", row.names = FALSE, na = "", fileEncoding = "UTF-8")
} else warning("__Public not mounted; TSV not written -- copy later")
cat("Built", item_name, ":", nrow(final.dataframe), "rows x", ncol(final.dataframe), "cols\n")
