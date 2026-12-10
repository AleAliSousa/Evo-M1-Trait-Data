## Beecher__1974_Table1.R — reader for Beecher 1974, Table 1.
##
## Source: Beecher, M. D. (1974). Hearing in the owl monkey (Aotus
## trivirgatus): I. Auditory sensitivity. Journal of Comparative and
## Physiological Psychology, 86(5), 898-901. https://doi.org/10.1037/h0036416
##
## Table 1 (printed p. 900), "Summary Characteristics of Primate Audiograms",
## transcribed WHOLE into the frozen snapshot: all eight species/group rows,
## the Group column, the Nocturnal/Diurnal section rows and both footnotes.
## The three measures are as defined in Masterton et al. (1969) (table note);
## the high-frequency cutoff is the highest frequency audible at 70 dB SPL
## (confirmed in the text, printed p. 901).
##
## Provenance is per row: the owl-monkey row summarises this study's own
## Fig. 1 audiogram and is carried as data_role "derived statistic" (the
## Latimer 1938 Table 1 amendment precedent); every other row re-reports
## another study and is "secondary" with its printed citation. The squirrel
## monkey row's source is the companion paper (Beecher, in press), whose
## average curve is Fig. 2 of this article.
##
## Table checks stay in this reader as message()/warning() only and are never
## written to a file (repo rule).
##
## Run from the paper folder:
##   source("Beecher__1974_Table1.R")
##   Beecher__1974_Table1(dir = ".")

Beecher__1974_Table1 <- function(dir = ".") {
  snapshot_file <- file.path(dir, "Beecher__1974_Table1_snapshot.csv")
  out_file      <- file.path(dir, "Beecher__1974_Table1.csv")

  ## The snapshot's first line is the table caption/preamble; the header is
  ## its second line. Section rows and footnote rows carry no values.
  lines <- readLines(snapshot_file, warn = FALSE)
  tab <- read.csv(text = paste(lines[-1], collapse = "\n"),
                  stringsAsFactors = FALSE, check.names = FALSE)
  names(tab) <- c("row_label", "group", "cutoff_khz", "threshold_1khz_db",
                  "lowest_threshold_db")
  section <- ""
  sections <- character(0)
  for (i in seq_len(nrow(tab))) {
    lab <- tab$row_label[i]
    if (lab %in% c("Nocturnal", "Diurnal")) section <- lab
    sections[i] <- section
  }
  is_data <- !is.na(tab$cutoff_khz) & nzchar(trimws(tab$cutoff_khz)) &
    !tab$row_label %in% c("Nocturnal", "Diurnal")
  tab <- tab[is_data, ]
  tab$section <- sections[is_data]

  ## ---- registry lookup (repo convention) -----------------------------------
  registry_row <- NULL
  expected_public_tsv_stem <- "10.1037%2Fh0036416_Table1"
  repo_root <- normalizePath(file.path(dir, "..", ".."), mustWork = FALSE)
  registry_file <- file.path(repo_root, "__ReadMe.xlsx")
  if (file.exists(registry_file)) {
    if (requireNamespace("openxlsx", quietly = TRUE)) {
      reg <- openxlsx::read.xlsx(registry_file, sheet = 1)
      if (all(c("Citation", "Item name") %in% names(reg))) {
        hit <- which(
          grepl("Beecher", reg[["Citation"]], fixed = TRUE) &
            grepl("1974", reg[["Citation"]], fixed = TRUE) &
            reg[["Item name"]] == "Beecher__1974_Table1")
        if (length(hit) == 1L) {
          registry_row <- reg[hit, , drop = FALSE]
          message("registry: found Beecher__1974_Table1")
        } else {
          warning("registry: Beecher__1974_Table1 not found (or ambiguous)")
        }
      }
    } else {
      message("registry: openxlsx not available; skipping registry lookup")
    }
  } else {
    message("registry: __ReadMe.xlsx not found above the item folder; skipping")
  }

  ## ---- per-row provenance (from the citations printed in the table) ---------
  key <- data.frame(
    row_label = c(
      "Slow loris (Heffner & Masterton, 1970)",
      "Potto (Heffner & Masterton, 1970)",
      "Bushbaby (Heffner et al., 1969b)",
      "Owl monkey (Beecher, in press, and present article)",
      "Tree shrew (Heffner et al., 1969a)",
      "Ringtail lemur (Gillette et al., 1973)",
      "Squirrel monkey (Beecher, in press, and present article)",
      "Old World monkeys (Stebbins, 1973) [footnote b]"),
    species_as_published = c("Slow loris", "Potto", "Bushbaby", "Owl monkey",
                             "Tree shrew", "Ringtail lemur", "Squirrel monkey",
                             "Old World monkeys"),
    Species = c("Nycticebus coucang", "Perodicticus potto",
                "Galago senegalensis", "Aotus trivirgatus", "Tupaia glis",
                "Lemur catta", "Saimiri sciureus",
                paste("Macaca arctoides; Macaca fascicularis; Macaca mulatta;",
                      "Macaca nemestrina; Cercopithecus aethiops;",
                      "Erythrocebus patas; Papio papio")),
    source_reference = c("Heffner & Masterton (1970)", "Heffner & Masterton (1970)",
                         "Heffner et al. (1969b)", "this study",
                         "Heffner et al. (1969a)", "Gillette et al. (1973)",
                         "Beecher (in press)", "Stebbins (1973)"),
    data_role = c("secondary", "secondary", "secondary", "derived statistic",
                  "secondary", "secondary", "secondary", "secondary"),
    provenance_note = c(
      "As compiled in this table from Heffner & Masterton (1970), J Comp Physiol Psychol 71:175-182; not measured in this study.",
      "As compiled in this table from Heffner & Masterton (1970), J Comp Physiol Psychol 71:175-182; not measured in this study.",
      "As compiled in this table from Heffner, Ravizza & Masterton (1969b), J Auditory Research 9:19-23; not measured in this study.",
      "Summary of this study's own audiogram (Fig. 1; item Beecher__1974_audiogram): the cutoff is the highest frequency audible at 70 dB SPL (Masterton et al. 1969 definition; text p. 901); the 1 kHz threshold and lowest threshold are the two subjects' means as computed by the author.",
      "As compiled in this table from Heffner, Ravizza & Masterton (1969a), J Auditory Research 9:12-18; not measured in this study.",
      "As compiled in this table from Gillette et al. (1973), J Phys Anthropol 38:365-370; not measured in this study.",
      "From the companion paper, Beecher (in press), 'Pure-tone thresholds of the squirrel monkey (Saimiri sciureus)', J Acoust Soc Am; its average audibility function is Fig. 2 of this article. Not measured in this study.",
      "Stebbins (1973), Am J Phys Anthropol 38:357-364; a group average over the seven species of footnote b, used because interspecies differences were no greater than intraspecies differences."),
    stringsAsFactors = FALSE)
  m <- match(tab$row_label, key$row_label)
  if (any(is.na(m)))
    warning("table check: unmapped Table 1 row label(s): ",
            paste(tab$row_label[is.na(m)], collapse = "; "))

  measures <- list(
    list(col = "cutoff_khz",        measure = "high-frequency cutoff", unit = "kHz"),
    list(col = "threshold_1khz_db", measure = "threshold at 1 kHz",    unit = "dB SPL"),
    list(col = "lowest_threshold_db", measure = "lowest threshold",   unit = "dB SPL"))

  out <- list()
  n <- 0L
  for (i in seq_len(nrow(tab))) {
    for (ms in measures) {
      n <- n + 1L
      out[[n]] <- data.frame(
        record_id          = sprintf("r%04d", n),
        row_type           = "data",
        table_row_as_printed = tab$row_label[i],
        section_as_printed = tab$section[i],
        species_as_published = key$species_as_published[m[i]],
        Species            = key$Species[m[i]],
        group_as_printed   = tab$group[i],
        measure            = ms$measure,
        value              = as.numeric(tab[[ms$col]][i]),
        unit               = ms$unit,
        data_role          = key$data_role[m[i]],
        source_reference   = key$source_reference[m[i]],
        provenance_note    = key$provenance_note[m[i]],
        stringsAsFactors = FALSE)
    }
  }
  d <- do.call(rbind, out)

  ## ---- in-reader checks (message/warning only; never written to a file) -----
  if (nrow(tab) != 8L)
    warning("table check: expected 8 species/group rows in Table 1, got ", nrow(tab))
  if (nrow(d) != 24L)
    warning("table check: expected 24 analysis rows (8 rows x 3 measures), got ", nrow(d))
  owl <- d[d$species_as_published == "Owl monkey", ]
  owl_vals <- setNames(owl$value, owl$measure)
  if (!identical(unname(owl_vals[c("high-frequency cutoff", "threshold at 1 kHz",
                                   "lowest threshold")]), c(46, 6, -8)))
    warning("table check: owl-monkey row differs from the printed 46 / 6 / -8")
  roles <- table(d$data_role)
  if (!identical(unname(roles["derived statistic"]), 3L) ||
      !identical(unname(roles["secondary"]), 21L))
    warning("table check: expected 3 derived-statistic rows and 21 secondary rows, got ",
            paste(names(roles), roles, collapse = ", "))
  cutoffs <- d$value[d$measure == "high-frequency cutoff"]
  if (any(cutoffs < 40 | cutoffs > 70))
    warning("table check: a high-frequency cutoff lies outside the printed 43-66 kHz span")

  write.csv(d, out_file, row.names = FALSE, na = "")
  message("wrote ", out_file, " (", nrow(d), " rows)")

  ## ---- release the public TSV once the registry row exists ------------------
  if (!is.null(registry_row)) {
    pub_dir <- file.path(repo_root, "__Public", "comparative-data")
    if (dir.exists(pub_dir)) {
      tsv_file <- file.path(pub_dir, paste0(expected_public_tsv_stem, ".tsv"))
      write.table(d, tsv_file, sep = "\t", row.names = FALSE, quote = TRUE, na = "")
      message("wrote public TSV ", tsv_file)
    }
  }
  invisible(d)
}
