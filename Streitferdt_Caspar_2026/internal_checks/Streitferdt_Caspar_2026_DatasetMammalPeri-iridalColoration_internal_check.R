## Streitferdt_Caspar_2026_DatasetMammalPeri-iridalColoration_internal_check.R -- the dataset against the article and README.txt
##
## Streitferdt, C. S., & Caspar, K. R. (2026). Photoprotective demands predict external eye pigmentation in terrestrial
##   mammals. Ecology and Evolution, 16, e74783. https://doi.org/10.1002/ece3.74783 (data: https://doi.org/10.17605/OSF.IO/VMPYC)
##
## Checks dataset_mammal_peri-iridal_coloration.csv against what the article and the deposit's README.txt print about it:
##   Abstract/Methods/Results: 62 species, n = 930 (the interspecific sample), "15 pictures per species"; lions and elephants
##   with n = 15 inside and outside their native range; native-range status 46% (n = 428) within, 20% (n = 189) outside,
##   34% (n = 313) ambiguous (Results); meerkat eye 10.5 mm (Discussion); eye-size substitutes (Cynictis penicillata from
##   Suricata suricatta, Nasua narica from Nasua nasua) and Puma concolor from eye weight (Methods 2.3); Urva auropunctata and
##   the reindeer (Rangifer tarandus, the only domesticated form) in the sample (Methods); README.txt: 14 variables,
##   960 rows, "id: Unique ID given to the subject", "Missing data codes: None".
## Printed values are typed below as constants with their locus. Only reads; writes this check's CSV.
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

d <- rd("dataset_mammal_peri-iridal_coloration.csv", "CP1252")
sp <- txt(d[["species"]]); nt <- txt(d[["notes"]]); st <- txt(d[["native_lat._range"]])
inter <- is.na(nt) | nt != "Only used for intraspecific comparison"
count_check("text_species_62", "species vs '62 terrestrial non-primate mammal species' (Abstract; Methods 2.1; Results)", length(unique(sp)), 62L)
count_check("text_n_930", "rows of the interspecific sample vs 'n = 930' (Abstract; Results)", sum(inter), 930L,
            "the 30 rows marked 'Only used for intraspecific comparison' are left out")
per <- table(sp[inter])
count_check("text_15_per_species", "species with 15 photographs in the interspecific sample vs 'We collected 15 pictures per species' (Methods 2.1)",
            sum(per == 15L), length(per), paste0("not 15: ", paste(names(per)[per != 15L], as.integer(per[per != 15L]), collapse = ", ")))
for (s in c("Panthera_leo", "Loxodonta_africana")) for (r in c("yes", "no"))
  count_check(paste0("text_", s, "_native_", r), paste0(s, " photographs with native_lat._range = '", r, "' vs 'n = 15' (Methods 2.1)"),
              sum(sp == s & st == r), 15L, if (r == "no") "all marked 'Only used for intraspecific comparison'" else "")
stat_n <- c(yes = 428L, no = 189L, ambiguous = 313L); stat_p <- c(yes = 46L, no = 20L, ambiguous = 34L)
lab <- c(yes = "within", no = "outside", ambiguous = "ambiguous")
for (r in names(stat_n)) {
  k <- sum(inter & st == r)
  count_check(paste0("text_native_range_", r, "_n"), paste0("interspecific photographs ", lab[[r]], " the native range vs 'n = ", stat_n[[r]], "' (Results)"), k, stat_n[[r]])
  count_check(paste0("text_native_range_", r, "_pct"), paste0("share ", lab[[r]], " the native range vs '", stat_p[[r]], "%' (Results)"),
              round(100 * k / sum(inter)), stat_p[[r]], sprintf("%.1f%%", 100 * k / sum(inter)))
}
eye <- as.numeric(txt(d[["eye_size"]])); refe <- txt(d[["reference_eye_size"]])
add("text_meerkat_eye_10_5", "Suricata suricatta eye_size vs '10.5 mm axial diameter' (Discussion)", paste(unique(eye[sp == "Suricata_suricatta"]), collapse = ";"),
    "10.5", unique(eye[sp == "Suricata_suricatta"])[1] - 10.5, 0, identical(unique(eye[sp == "Suricata_suricatta"]), 10.5))
add("text_cynictis_from_suricata", "Cynictis penicillata eye_size equals the Suricata suricatta value (Methods 2.3)",
    paste(unique(eye[sp == "Cynictis_penicillata"]), collapse = ";"), paste(unique(eye[sp == "Suricata_suricatta"]), collapse = ";"), NA_real_, NA_real_,
    identical(unique(eye[sp == "Cynictis_penicillata"]), unique(eye[sp == "Suricata_suricatta"])),
    paste0("reference_eye_size: '", unique(refe[sp == "Cynictis_penicillata"]), "'"))
add("text_nasua_from_nasua_nasua", "Nasua narica eye-size reference names Nasua nasua (Methods 2.3: values from Nasua nasua)",
    as.character(all(grepl("Nasua nasua", refe[sp == "Nasua_narica"], fixed = TRUE))), "TRUE", NA_real_, NA_real_,
    all(grepl("Nasua nasua", refe[sp == "Nasua_narica"], fixed = TRUE)), "")
add("text_puma_from_eye_mass", "Puma concolor eye-size reference says the diameter was estimated from eye mass (Methods 2.3)",
    as.character(all(grepl("eye ball mass", refe[sp == "Puma_concolor"], fixed = TRUE))), "TRUE", NA_real_, NA_real_,
    all(grepl("eye ball mass", refe[sp == "Puma_concolor"], fixed = TRUE)), "")
for (s in c("Urva_auropunctata", "Rangifer_tarandus"))
  add(paste0("text_in_sample_", s), paste0(s, " in the sample (Methods)"), as.character(sum(sp == s)), "> 0", NA_real_, NA_real_, sum(sp == s) > 0L, "")
count_check("readme_variables_14", "columns vs 'Number of variables: 14' (README.txt)", ncol(d), 14L)
count_check("readme_rows_960", "data rows vs 'Number of individuals/rows: 960' (README.txt)", nrow(d), 960L)
ids <- txt(d[["id"]]); shared <- unique(ids[duplicated(ids)])
count_check("readme_id_unique", "ids used by more than one row vs 'id: Unique ID given to the subject' (README.txt)", length(shared), 0L,
            paste0(length(shared), " ids are used once each by two species (e.g. ", paste(head(sort(shared, method = "radix"), 3), collapse = ", "),
                   "); species + id is unique"))
blank <- sum(vapply(setdiff(names(d), "notes"), function(h) sum(is.na(txt(d[[h]]))), integer(1)))
count_check("readme_no_missing", "blank fields outside 'notes' vs 'Missing data codes: None' (README.txt)", blank, 0L,
            "'notes' is a free remark (blank on 874 rows)")

internal_checks <- do.call(rbind, ck)
write.csv(internal_checks, file.path(check_dir, paste0(item_name, "_internal_check.csv")), row.names = FALSE, na = "", fileEncoding = "UTF-8")
if (any(internal_checks$status == "mismatch"))
  warning(sum(internal_checks$status == "mismatch"), " internal check(s) did not pass -- values kept as printed", call. = FALSE)
message(item_name, " internal check: ", paste(names(table(internal_checks$status)), table(internal_checks$status), sep = " = ", collapse = ", "))
