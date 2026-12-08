## Streitferdt_Caspar_2026_Tanning_internal_check.R -- tanning.csv against the article, README.txt and the main dataset
##
## Streitferdt, C. S., & Caspar, K. R. (2026). Photoprotective demands predict external eye pigmentation in terrestrial
##   mammals. Ecology and Evolution, 16, e74783. https://doi.org/10.1002/ece3.74783 (data: https://doi.org/10.17605/OSF.IO/VMPYC)
##
## Checks tanning.csv against README.txt ("an excerpt from dataset_mammal_peri-iridal_coloration.csv"; 3 variables, 60 rows),
## the sibling file (the values of lions and elephants by native-range status), and the article: Results, "differences between
## these groups were significant in lions (W = 166, p = 0.03), but not in elephants (W = 131.5, p = 0.44)", and Table A3,
## the linear model sqrt(brightness) ~ status + species (Intercept 7.49, SE 0.53, t 14.22, p < 0.001; Status (native) -1.34,
## 0.61, -2.20, 0.032; Species (lion) 0.95, 0.61, 1.60, 0.122). W is the rank-sum statistic of the outside-range group
## against the inside-range group (R: wilcox.test(non-native, native); exact p without ties, normal approximation with
## continuity correction with ties).
##
## Outputs of 2026-12-08 were written by a Python mirror of this script: R NOT RUN (Python parity).

options(scipen = 999)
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
check_dir <- dirname(.sp)                                     # <Paper>/internal_checks
folder    <- dirname(check_dir)                               # the paper folder
item_name <- sub("_internal_check$", "", tools::file_path_sans_ext(basename(.sp)))
rd <- function(f, enc) {
  p <- file.path(folder, f)
  if (!file.exists(p)) stop("missing: ", p, call. = FALSE)
  utils::read.table(p, sep = ";", header = TRUE, quote = "\"", colClasses = "character", check.names = FALSE, fileEncoding = enc,
                    comment.char = "", na.strings = character(0), strip.white = FALSE, blank.lines.skip = TRUE, stringsAsFactors = FALSE)
}
txt <- function(x) { x <- trimws(gsub("[[:space:]]+", " ", gsub("\u00a0", " ", x, fixed = TRUE))); x[!is.na(x) & x == ""] <- NA_character_; x }
ck <- list()
add <- function(check_id, basis, observed, printed, difference, tolerance, ok, note = "")
  ck[[length(ck) + 1L]] <<- data.frame(check_id = check_id, basis = basis, observed = observed, printed = printed,
    difference = difference, tolerance = tolerance, status = ifelse(is.na(ok), "not_evaluable", ifelse(ok, "pass", "mismatch")),
    note = note, stringsAsFactors = FALSE)
count_check <- function(id, basis, obs, prn, note = "") add(id, basis, as.character(obs), as.character(prn), obs - prn, 0, obs == prn, note)
## a statistic passes when it rounds to the printed value: tolerance = half a unit of the printed last decimal
stat_check <- function(id, basis, x, printed, note = "") {
  p <- as.numeric(printed); d <- nchar(sub("^[^.]*[.]?", "", printed)); tol <- 0.5 * 10^(-d)
  add(id, basis, sprintf("%.4f", x), printed, round(x - p, 4), tol, abs(x - p) < tol + 1e-9, note)
}

t <- rd("tanning.csv", "UTF-8"); d <- rd("dataset_mammal_peri-iridal_coloration.csv", "CP1252")
tsp <- txt(t[["species"]]); trg <- txt(t[["range"]]); tb <- as.numeric(t[["brightness"]])
dsp <- txt(d[["species"]]); dst <- txt(d[["native_lat._range"]]); db <- as.numeric(d[["peri-iridal_brightness"]])
key <- c(lion = "Panthera_leo", elephant = "Loxodonta_africana"); stat <- c(native = "yes", `non-native` = "no")
for (s in names(key)) for (r in names(stat)) {
  a <- sort(tb[tsp == s & trg == r]); b <- sort(db[dsp == key[[s]] & dst == stat[[r]]])
  add(paste0("excerpt_", s, "_", r), paste0(s, ", ", r, ": the 15 values = ", key[[s]], " rows with native_lat._range = '", stat[[r]], "' in the dataset (as sets)"),
      as.character(sum(a %in% b)), as.character(length(a)), NA_real_, 0, length(a) == length(b) && all(a == b), "compared as sorted values")
}
for (s in names(key)) {
  w <- suppressWarnings(stats::wilcox.test(tb[tsp == s & trg == "non-native"], tb[tsp == s & trg == "native"]))
  W <- unname(w$statistic); pw <- w$p.value
  prn <- if (s == "lion") c("166", "0.03") else c("131.5", "0.44")
  add(paste0("results_wilcoxon_W_", s), paste0(s, ": Wilcoxon rank-sum W vs 'W = ", prn[1], "' (Results)"), format(W, digits = 15), prn[1], W - as.numeric(prn[1]), 0,
      W == as.numeric(prn[1]), "outside-range group first")
  stat_check(paste0("results_wilcoxon_p_", s), paste0(s, ": Wilcoxon p vs 'p = ", prn[2], "' (Results)"), pw, prn[2],
             if (anyDuplicated(tb[tsp == s])) "ties: normal approximation with continuity correction" else "no ties: exact p")
}
tt <- data.frame(y = sqrt(tb), status = relevel(factor(trg), ref = "non-native"), species = relevel(factor(tsp), ref = "elephant"))
co <- summary(stats::lm(y ~ status + species, data = tt))$coefficients
printed <- list(c("(Intercept)", "Intercept", "7.49", "0.53", "14.22", "< 0.001"), c("statusnative", "Status (native)", "-1.34", "0.61", "-2.20", "0.032"),
                c("specieslion", "Species (lion)", "0.95", "0.61", "1.60", "0.122"))
for (pr in printed) {
  id <- gsub("[^a-z]+", "_", tolower(pr[2])); id <- gsub("^_|_$", "", id)
  stat_check(paste0("tableA3_estimate_", id), paste0("Table A3, ", pr[2], ": estimate vs '", pr[3], "'"), co[pr[1], 1], pr[3])
  stat_check(paste0("tableA3_se_", id), paste0("Table A3, ", pr[2], ": standard error vs '", pr[4], "'"), co[pr[1], 2], pr[4])
  stat_check(paste0("tableA3_t_", id), paste0("Table A3, ", pr[2], ": t vs '", pr[5], "'"), co[pr[1], 3], pr[5],
             if (pr[1] == "specieslion") "the printed estimate / SE give 0.95 / 0.61 = 1.56" else "")
  if (pr[6] == "< 0.001") {
    add(paste0("tableA3_p_", id), paste0("Table A3, ", pr[2], ": p vs '< 0.001'"), sprintf("%.4f", co[pr[1], 4]), "< 0.001", NA_real_, NA_real_, co[pr[1], 4] < 0.001, "")
  } else stat_check(paste0("tableA3_p_", id), paste0("Table A3, ", pr[2], ": p vs '", pr[6], "'"), co[pr[1], 4], pr[6])
}
count_check("readme_variables_3", "columns vs 'Number of variables: 3' (README.txt)", ncol(t), 3L)
count_check("readme_rows_60", "data rows vs 'Number of individuals/rows: 60' (README.txt)", nrow(t), 60L)

internal_checks <- do.call(rbind, ck)
write.csv(internal_checks, file.path(check_dir, paste0(item_name, "_internal_check.csv")), row.names = FALSE, na = "", fileEncoding = "UTF-8")
if (any(internal_checks$status == "mismatch"))
  warning(sum(internal_checks$status == "mismatch"), " internal check(s) did not pass -- values kept as printed", call. = FALSE)
message(item_name, " internal check: ", paste(names(table(internal_checks$status)), table(internal_checks$status), sep = " = ", collapse = ", "))
