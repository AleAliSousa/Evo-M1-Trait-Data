## West_Slomianka_1998_Table1_internal_check.R -- the paper checked against itself (build HOWTO sec. 7b)
##
## Compares Table 1 ("Subjects Used in Study", printed p. 70; the item's frozen snapshot
## West_Slomianka_1998_Table1_snapshot.csv) with the Methods text of the same article, typed below with its
## locus (constants, not data): Materials and Methods, "Cortical Material" (printed pp. 69-70): the left
## temporal lobes "of the brains of five males ranging in age from 19 to 58 years".
## Only reads; never writes a snapshot, CSV or TSV; never changes a value. Writes
## internal_checks/West_Slomianka_1998_Table1_internal_check.csv (one row per check).
##
## Outputs of 2026-12-05 were written by a Python mirror of this script (R run 2026-12-05: outputs byte-identical).

.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and Source (save first).", call. = FALSE)
})
check_dir <- dirname(.sp)
folder    <- dirname(check_dir)                                          # the paper folder
item_name <- sub("_internal_check$", "", tools::file_path_sans_ext(basename(.sp)))

## ---- 1. Table 1 (the item's frozen snapshot), parsed as in West_Slomianka_1998_Table1.R ----
snap <- read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), check.names = FALSE,
                 stringsAsFactors = FALSE, colClasses = "character", encoding = "UTF-8")
stopifnot(identical(names(snap), c("Subject", "Age", "Sex", "Brain weight (g)",
                                   "Body weight (kg)", "Height (cm)", "Cause of death")),
          nrow(snap) == 5L, identical(snap$Subject, as.character(1:5)))
age_years <- as.numeric(snap$Age)
sex       <- ifelse(snap$Sex == "M", "male", snap$Sex)

## ---- 2. Values printed elsewhere in the article (typed here; constants, not data) ----
## Materials and Methods, "Cortical Material" (printed pp. 69-70): "brains of five males ranging in age from 19 to
## 58 years".
methods_n_donors <- 5
methods_n_male   <- 5
methods_age      <- c(min = 19, max = 58)

## ---- 3. Checks (Methods text; nothing in the table is derived) ----
tc <- list()
add_check <- function(check_id, basis, observed, printed, tolerance, note = "")
  tc[[length(tc) + 1L]] <<- data.frame(check_id = check_id, basis = basis, observed = observed,
    printed = printed, difference = round(observed - printed, 6), tolerance = tolerance,
    status = ifelse(abs(observed - printed) <= tolerance + 1e-9, "pass", "mismatch"), note = note,
    stringsAsFactors = FALSE)
add_check("n donors", "Methods: brains of five males", nrow(snap), methods_n_donors, 0)
add_check("n male", "Methods: all five are males", sum(sex == "male"), methods_n_male, 0)
add_check("age min", "Methods: ages ranging from 19 years", min(age_years), methods_age[["min"]], 0)
add_check("age max", "Methods: ages ranging to 58 years", max(age_years), methods_age[["max"]], 0)

internal_check <- do.call(rbind, tc)
write.csv(internal_check, file.path(check_dir, paste0(item_name, "_internal_check.csv")), row.names = FALSE, na = "",
          fileEncoding = "UTF-8")
if (any(internal_check$status == "mismatch"))
  warning(sum(internal_check$status == "mismatch"), " internal check(s) did not pass -- values kept as printed", call. = FALSE)
message(item_name, " internal check: ", paste(names(table(internal_check$status)), table(internal_check$status),
                                              sep = " = ", collapse = ", "))
