## Elston_etal_1999_ResultsText_internal_check.R -- the paper checked against itself (build HOWTO sec. 7b)
##
## Compares values stated in the Results text (the item's constructed snapshot,
## Elston_etal_1999_ResultsText_snapshot.csv) with the same quantities printed in three sibling tables, each read from
## its frozen snapshot in the paper folder (every value comes from a snapshot, except the two typed constants of
## section 5, which are the one exception):
##   - X05, Results p.38, "441 neurones satisfied the above criteria": the sum of n over the 17 case x area rows of
##     TABLE 5 (Elston_etal_1999_TABLE5_snapshot.csv) and of TABLE 1 (Elston_etal_1999_TABLE1_snapshot.csv);
##   - X06 and X07, Results p.38, basal dendritic field areas of V1 and V2 cells ("30.6 x 10^3 +/- 1.0 x 10^3 um^2"
##     and "51.1 x 10^3 +/- 2.1 x 10^3 um^2"): the mean and SEM (x 10^4) that TABLE 1 prints for case CJ715 (the only
##     case with V1 cells; the sentence names no case, so CJ715 is used for V2 as well), and the average dendritic
##     field area (x 10^3) that TABLE 6 prints (Elston_etal_1999_TABLE6_snapshot.csv).
##   - typed constants (decision, 2026-12-05), Results ("Somal areas") p.41, "Neurones in V1 had relatively small
##     somata (111.9 +/- 3.5 um^2)": the mean and SEM that TABLE 5 prints for case CJ715, V1 (the only case with V1
##     cells; the sentence names no case). The two constants are typed in the code in section 5 -- they are not
##     records of the ResultsText snapshot -- and were verified against the paper PDF on 2026-12-05.
## Areas are compared in whole um^2 and reported in x 10^3 um^2 (the somata checks are reported in whole um^2,
## unscaled). Tolerance: half a unit of the last printed digit of each value compared; counts must agree exactly.
## Only reads; never writes a snapshot, CSV or TSV; never changes a value. Writes
## internal_checks/Elston_etal_1999_ResultsText_internal_check.csv (one row per check).
##
## Outputs of 2026-12-05 were written by a Python mirror of this script (R run 2026-12-05: outputs byte-identical).
## Extended the same day with the two typed-constant checks of section 5 (decision (i)); re-run in R 2026-12-05:
## the eight pre-existing rows are unchanged.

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
paper     <- sub("_[^_]+$", "", item_name)                               # prefix shared by the paper's items
read_snapshot <- function(file) utils::read.csv(file.path(folder, file), header = FALSE,
  colClasses = "character", na.strings = character(), check.names = FALSE, fileEncoding = "UTF-8")

## ---- 1. Results text (the item's constructed snapshot; parse copied from its reader) ----
snapshot <- read_snapshot(paste0(item_name, "_snapshot.csv"))
recs <- stats::setNames(snapshot[-1, , drop = FALSE], unlist(snapshot[1, ]))
rownames(recs) <- NULL
if (!identical(names(recs)[1:3], c("record_id", "source_section", "source_page"))) stop("Snapshot header differs.", call. = FALSE)
rec <- function(id) {
  r <- recs[recs$record_id == id, , drop = FALSE]
  if (nrow(r) != 1L) stop("Record ", id, " not found once in the snapshot.", call. = FALSE)
  r
}
included <- rec("X05")
areas <- list(rec("X06"), rec("X07"))
if (included$measure != "neurons_included" ||
    !identical(vapply(areas, function(r) r$cortical_area_as_printed, ""), c("V1", "V2")) ||
    any(vapply(areas, function(r) r$scale_as_printed, "") != "\u00d7 10\u00b3"))
  stop("Records X05-X07 differ from what this check expects.", call. = FALSE)
pm <- function(u) {                                        # "1.0 x 10^3" -> "1.0" (as the reader's parse_unc)
  p <- trimws(strsplit(u, "\u00d7", fixed = TRUE)[[1]])
  if (length(p) != 2L || p[2] != "10\u00b3") stop("Unexpected uncertainty scale: ", u, call. = FALSE)
  p[1]
}

## ---- 2. TABLE 1 and TABLE 5: "Case <label>" heading rows, then one row per visual area (copied from their readers) ----
case_table <- function(file) {
  snapshot <- read_snapshot(file)
  body <- snapshot[3:(nrow(snapshot) - 1L), , drop = FALSE]
  if (!identical(unname(unlist(snapshot[2, 1:2])), c("Visual area", "n"))) stop(file, ": snapshot header differs.", call. = FALSE)
  is_case <- startsWith(body[[1]], "Case ")
  case_label <- sub("^Case ", "", body[[1]][is_case])[cumsum(is_case)]
  data <- body[!is_case, , drop = FALSE]; case_label <- case_label[!is_case]
  if (nrow(data) != 17L) stop(file, ": expected 17 area rows.", call. = FALSE)
  names(data) <- c("visual_area", "n", "mean", "sd", "sem", "minimum", "maximum")
  data$case_label <- case_label
  attr(data, "heading") <- unname(unlist(snapshot[2, ]))
  data
}
t1 <- case_table(paste0(paper, "_TABLE1_snapshot.csv"))
t5 <- case_table(paste0(paper, "_TABLE5_snapshot.csv"))
if (!identical(attr(t1, "heading")[c(3, 5)], c("Mean (\u00d710\u2074)", "SEM (\u00d710\u2074)")))
  stop("TABLE 1 mean/SEM headings differ (x 10^4 expected).", call. = FALSE)

## ---- 3. TABLE 6: one row per visual area (copied from its reader) ----
t6_snapshot <- read_snapshot(paste0(paper, "_TABLE6_snapshot.csv"))
t6 <- t6_snapshot[3:7, , drop = FALSE]
if (!identical(t6[[1]], c("V1", "V2", "MT", "DM", "DA")) ||
    t6_snapshot[2, 3] != "Average dendritic field area (\u00d710\u00b3 \u00b5m\u00b2)")
  stop("TABLE 6 snapshot layout differs.", call. = FALSE)
t6_area <- stats::setNames(t6[[3]], t6[[1]])

## ---- 4. Checks ----
## Printed numbers become whole um^2 (or whole counts) before they are compared, so floating point cannot blur a
## result (build HOWTO sec. 7a); areas are reported in x 10^3 um^2.
dec  <- function(x) ifelse(grepl(".", x, fixed = TRUE), nchar(sub("^[^.]*\\.", "", x)), 0)
um2  <- function(x, p10) round(as.numeric(x) * 10^dec(x)) * 10^(p10 - dec(x))   # value printed 'x 10^p10', in um^2
half <- function(x, p10) 0.5 * 10^(p10 - dec(x))                                 # half a unit of its last digit, um^2
tc <- list()
add_check <- function(check_id, basis, observed, printed, difference, tolerance, note = "") {
  status <- if (is.na(difference)) "not_evaluable" else if (abs(difference) <= tolerance + 1e-12) "pass" else "mismatch"
  tc[[length(tc) + 1L]] <<- data.frame(check_id = check_id, basis = basis, observed = observed, printed = printed,
    difference = difference, tolerance = tolerance, status = status, note = note, stringsAsFactors = FALSE)
}

## X05: neurones included vs the n of the two tables that list every case x area row
n_text <- as.numeric(included$value_as_printed)
for (tab in c("TABLE5", "TABLE1")) {
  n_tab <- as.numeric((if (tab == "TABLE5") t5 else t1)$n)
  add_check(paste0("included_vs_", tab, "_n_sum"),
            paste0(included$record_id, " (Results p.", included$source_page, "): '", included$value_as_printed,
                   " neurones satisfied the above criteria' vs the sum of n over the ", length(n_tab),
                   " case x area rows of ", sub("TABLE", "TABLE ", tab)),
            sum(n_tab), n_text, sum(n_tab) - n_text, 0,
            if (tab == "TABLE5") "counts; no rounding allowed" else
              "counts; no rounding allowed; TABLE 1 and TABLE 5 differ only for DM, case CJ715 (Elston_etal_1999_TABLE1_internal_check)")
}

## X06, X07: V1 and V2 basal dendritic field area, mean and +/- (x 10^3 um^2 in the text)
for (x in areas) {
  area <- x$cortical_area_as_printed
  r1 <- t1[t1$case_label == "CJ715" & t1$visual_area == area, , drop = FALSE]
  if (nrow(r1) != 1L) stop("TABLE 1: no single CJ715 row for ", area, call. = FALSE)
  others <- t1[t1$visual_area == area & t1$case_label != "CJ715", , drop = FALSE]
  case_note <- if (nrow(others)) paste0("the sentence names no case: CJ715 as for V1 (TABLE 1 also prints ", area, " for ",
                 paste0("case ", others$case_label, ": ", others$mean, ", SEM ", others$sem, collapse = "; "), ")") else
                 paste0("TABLE 1 prints ", area, " for case CJ715 only")
  m_txt <- x$value_as_printed; pm_txt <- pm(x$uncertainty_as_printed); m_t6 <- t6_area[[area]]
  where <- paste0(x$record_id, " (Results p.", x$source_page, "): ", area, " ")
  o <- um2(r1$mean, 4); p <- um2(m_txt, 3)
  add_check(paste0("dendritic_field_", area, "_vs_TABLE1_CJ715_mean"),
            paste0(where, m_txt, " x 10^3 um^2 vs TABLE 1 mean, case CJ715, ", area, " (", r1$mean, " x 10^4)"),
            o / 1000, p / 1000, (o - p) / 1000, (half(r1$mean, 4) + half(m_txt, 3)) / 1000,
            paste0("x 10^3 um^2; half a unit of each value's last printed digit; ", case_note))
  o <- um2(r1$sem, 4); p <- um2(pm_txt, 3)
  add_check(paste0("dendritic_field_", area, "_pm_vs_TABLE1_CJ715_SEM"),
            paste0(where, "+/- ", pm_txt, " x 10^3 um^2 vs TABLE 1 SEM, case CJ715, ", area, " (", r1$sem, " x 10^4)"),
            o / 1000, p / 1000, (o - p) / 1000, (half(r1$sem, 4) + half(pm_txt, 3)) / 1000,
            paste0("x 10^3 um^2; the text does not say what +/- is (TABLE 1 SD ", r1$sd, " x 10^4); ", case_note))
  o <- um2(m_t6, 3); p <- um2(m_txt, 3)
  add_check(paste0("dendritic_field_", area, "_vs_TABLE6"),
            paste0(where, m_txt, " x 10^3 um^2 vs TABLE 6 average dendritic field area, ", area, " (", m_t6, " x 10^3)"),
            o / 1000, p / 1000, (o - p) / 1000, (half(m_t6, 3) + half(m_txt, 3)) / 1000,
            "x 10^3 um^2; half a unit of each value's last printed digit; TABLE 6 averages the TABLE 1 cases (Elston_etal_1999_TABLE6_internal_check)")
}

## ---- 5. Typed constants: the V1 somata values of the Results text (not records of the snapshot) ----
## Results ("Somal areas"), p.41: "Neurones in V1 had relatively small somata (111.9 +/- 3.5 um^2) compared to
## those in V2 (159.9 +/- 9.0 um^2 [CJ715] and 166.0 +/- 5.2 um^2 [BS10]; Fig 12, Table 5)". Wording and numbers
## verified against the paper PDF on 2026-12-05 (decision (i): typed-constant checks). The sentence names no case;
## TABLE 5 prints V1 for case CJ715 only. Soma areas carry no x 10 scale, so the helpers are used with p10 = 0 and
## the results are reported in whole um^2, not divided by 1000.
r5 <- t5[t5$case_label == "CJ715" & t5$visual_area == "V1", , drop = FALSE]
if (nrow(r5) != 1L) stop("TABLE 5: no single CJ715 row for V1.", call. = FALSE)
typed_where <- "typed constant (Results: Somal areas, p.41): V1 somata "
o <- um2(r5$mean, 0); p <- um2("111.9", 0)
add_check("typed_soma_area_V1_vs_TABLE5_CJ715_mean",
          paste0(typed_where, "111.9 um^2 vs TABLE 5 mean, case CJ715, V1 (", r5$mean, ")"),
          o, p, o - p, half(r5$mean, 0) + half("111.9", 0),
          "um^2; half a unit of each value's last printed digit; TABLE 5 prints V1 for case CJ715 only; typed from the Results text, not a snapshot record")
o <- um2(r5$sem, 0); p <- um2("3.5", 0)
add_check("typed_soma_area_V1_pm_vs_TABLE5_CJ715_SEM",
          paste0(typed_where, "+/- 3.5 um^2 vs TABLE 5 SEM, case CJ715, V1 (", r5$sem, ")"),
          o, p, o - p, half(r5$sem, 0) + half("3.5", 0),
          paste0("um^2; the text does not say what +/- is (TABLE 5 SD ", r5$sd, "); TABLE 5 prints V1 for case CJ715 only; typed from the Results text, not a snapshot record"))

internal_check <- do.call(rbind, tc)
write.csv(internal_check, file.path(check_dir, paste0(item_name, "_internal_check.csv")), row.names = FALSE, na = "",
          fileEncoding = "UTF-8")
if (any(internal_check$status == "mismatch"))
  warning(sum(internal_check$status == "mismatch"), " internal check(s) did not pass -- values kept as printed", call. = FALSE)
message(item_name, " internal check: ", paste(names(table(internal_check$status)), table(internal_check$status),
                                              sep = " = ", collapse = ", "))
