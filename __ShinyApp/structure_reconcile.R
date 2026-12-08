# =============================================================================
# structure_reconcile.R -- shared by the Evo-M1 app (__ShinyApp/app.R) and
# TraitExplorer (TraitExplorer/app.R). Keep the two copies identical.
#
# Two features, both pure data functions over one long table with columns
#   Species, Variable, Dataset, Source, Value_num  (and Hemispheres, if the table has it)
# plus the variable key _keys/variable_definitions.csv (label, domain,
# measure_class, Structure, Measure, Unit, poolable_group, poolable_family):
#
#   1. Brain-structure comparison WITHIN a species: every structure-level value
#      a species has for one kind of measurement (volume, mass, neuron number,
#      CMRgl, ...), on one unit, optionally as a percentage of a reference
#      structure the user picks.
#   2. Source reconciliation: candidate pairs of variables that look like the
#      same trait from different sources (same structure + measure + unit +
#      life-stage/sex scope, or the same name stem once the source tag is
#      removed), compared species by species.
#
# Neither feature pools, averages across variables, or edits a value. A
# disagreement is reported, never balanced. Decisions stay in
# __compiled/label_decisions.csv (decision = keep_separate / structure_alias; step 30,
# replacing _keys/variable_canonical.csv), which is read here only to SHOW the decision
# already on record for a pair.
# =============================================================================

# ---- Units ------------------------------------------------------------------
# Unit -> dimension + factor to that dimension's base unit. Volume base mm3,
# mass base g, area base mm2, length base mm. Anything not listed keeps its own
# unit as its "dimension" (so umol/100g/min only ever meets umol/100g/min).
# Cellular units (um, um2, um3, nm) are deliberately NOT listed: they keep their
# own unit, so a soma volume stays in um3 rather than becoming 1e-9 mm3.
SR_UNITS <- data.frame(
  unit = c("mm3", "mm^3", "cm3", "cc", "ml",
           "g", "mg", "kg",
           "mm2", "cm2",
           "mm", "cm",
           "count", "n", "%", "percent"),
  dim = c(rep("volume", 5), rep("mass", 3), rep("area", 2), rep("length", 2),
          "count", "count", "percent", "percent"),
  factor = c(1, 1, 1e3, 1e3, 1e3,
             1, 1e-3, 1e3,
             1, 100,
             1, 10,
             1, 1, 1, 1),
  stringsAsFactors = FALSE)
SR_BASE_UNIT <- c(volume = "mm3", mass = "g", area = "mm2", length = "mm",
                  count = "count", percent = "%")

# Unit for each label: the key's Unit, else "(unit)" at the end of the label,
# else a measure-code suffix (_Vol.mm3, _Mass.g, _N.n ...).
sr_unit_of <- function(labels, key_unit) {
  u <- ifelse(is.na(key_unit), "", trimws(key_unit))
  miss <- !nzchar(u)
  paren <- sub("^.*\\(([^()]*)\\)\\s*$", "\\1", labels)
  has_paren <- grepl("\\([^()]*\\)\\s*$", labels)
  u[miss & has_paren] <- paren[miss & has_paren]
  miss <- !nzchar(u)
  code <- regmatches(labels, regexpr("(Vol\\.mm3|Mass\\.g|Mass\\.mg|Mass\\.kg|Area\\.mm2|\\.n)$", labels))
  code_full <- rep("", length(labels))
  code_full[grepl("(Vol\\.mm3|Mass\\.g|Mass\\.mg|Mass\\.kg|Area\\.mm2|\\.n)$", labels)] <- code
  map <- c("Vol.mm3" = "mm3", "Mass.g" = "g", "Mass.mg" = "mg", "Mass.kg" = "kg",
           "Area.mm2" = "mm2", ".n" = "count")
  fill <- miss & nzchar(code_full)
  u[fill] <- unname(map[code_full[fill]])
  u
}

sr_unit_dim <- function(unit) {
  k <- tolower(trimws(unit))
  k <- gsub("\u00b3", "3", k, fixed = TRUE); k <- gsub("\u00b2", "2", k, fixed = TRUE)
  i <- match(k, SR_UNITS$unit)
  data.frame(dim = ifelse(is.na(i), ifelse(nzchar(k), k, "unitless"), SR_UNITS$dim[i]),
             factor = ifelse(is.na(i), 1, SR_UNITS$factor[i]),
             stringsAsFactors = FALSE)
}

# ---- Label metadata ---------------------------------------------------------
# Domains whose "structure" is not a brain structure (Body, hand, head ...):
# their labels go to the name-stem route of reconciliation, never to the
# brain-structure comparison.
SR_NONBRAIN_DOMAINS <- c("body size", "hand & limb morphology", "life history",
                         "diet & ecology", "behaviour & cognition", "behaviour",
                         "sleep & torpor", "dataset metadata", "sensory performance",
                         "sociality", "ecology", "communication", "sensory")
SR_NONBRAIN_STRUCT  <- c("body", "hand", "head", "eyevisualsystem")

# Life stage / sex qualifiers: two variables with different scope are never
# candidates for the same trait (adult vs neonate brain mass; female-only vs
# all-animal endocranial volume).
sr_scope <- function(labels) {
  vapply(labels, function(l) {
    s <- tolower(regmatches(l, gregexpr("(?i)(neonat[a-z]*|newborn|at_birth|adult|juvenile|infant|fetal|foetal|female|male)", l, perl = TRUE))[[1]])
    s <- sub("^neonat.*$", "neonate", s); s[s == "newborn"] <- "neonate"; s[s == "foetal"] <- "fetal"
    s <- unique(s)
    if ("female" %in% s) s <- setdiff(s, "male")
    paste(sort(s), collapse = "+")
  }, character(1), USE.NAMES = FALSE)
}

# Author-year tag that the supplementary merge appends to a source-specific
# view ("Home_range_Kamilar2013 (km2)" -> "Kamilar2013").
SR_TAG_RE <- "_?([A-Z][A-Za-z]+?)(_?et_?al)?_?((1[89]|20)[0-9]{2})[a-z]?(?=$|[_ (])"
sr_source_tag <- function(labels) {
  s <- sub("\\s*\\([^()]*\\)\\s*$", "", labels)
  m <- regexpr(SR_TAG_RE, s, perl = TRUE)
  out <- rep("", length(s))
  hit <- m > 0
  if (any(hit)) {
    tok <- regmatches(s, m)
    out[hit] <- gsub("[_ ]|et_?al", "", tok)
  }
  out
}

# Name stem used to match non-structure traits across sources: unit, method
# bracket and author-year tag removed, case and punctuation folded.
sr_stem <- function(labels) {
  s <- sub("\\s*\\([^()]*\\)\\s*$", "", labels)
  s <- gsub("\\s*\\[[^]]*\\]", "", s)
  s <- gsub(SR_TAG_RE, "", s, perl = TRUE)
  s <- sub("(?i)[._](g|kg|mg|mm3|mm2|mm|cm3|ml|days|d|yr|yrs|y|mo|mnths|months|h|pct|percent|n)$", "", s, perl = TRUE)
  s <- tolower(s)
  s <- gsub("[^a-z0-9]+", "_", s)
  s <- gsub("(^|_)maximum(_|$)", "\\1max\\2", s)
  s <- gsub("longevity", "lifespan", s, fixed = TRUE)
  s <- gsub("weight", "mass", s, fixed = TRUE)
  gsub("^_+|_+$", "", s)
}

# CMR labels carry their measure in the label, not the key (the key's Measure is
# "CMR.umol/100g/min" for both glucose and oxygen), so it is parsed here.
sr_measure_tag <- function(labels, dataset, key_measure) {
  tag <- rep("", length(labels))
  m <- regexpr("_(CMRgl|CMRglc|CMRO2|CBF)\\b", labels, perl = TRUE)
  tag[m > 0] <- sub("^_", "", regmatches(labels, m))
  cm <- dataset %in% "Cell type, size & morphology" & !nzchar(tag)
  if (any(cm)) {
    meth <- ifelse(grepl("\\[[^]]+\\]", labels[cm]),
                   sub("^.*\\[([^]]+)\\].*$", "[\\1]", labels[cm]), "")
    km <- ifelse(is.na(key_measure[cm]), "", key_measure[cm])
    tag[cm] <- paste0(km, meth)
  }
  tag
}

# What a measurement is, for grouping: volume and mass of a structure are one
# class each whatever the key calls them (structure_volume / volume / brain_size).
sr_key_class <- function(measure_class, dim) {
  mc <- ifelse(is.na(measure_class), "", measure_class)
  out <- mc
  out[mc %in% c("mass", "structure_mass") | (!nzchar(mc) & dim == "mass")] <- "mass"
  out[mc %in% c("structure_volume", "volume", "brain_size") | (!nzchar(mc) & dim == "volume")] <- "volume"
  out[mc %in% c("cortical_surface", "surface_area") | (!nzchar(mc) & dim == "area")] <- "surface_area"
  out[!nzchar(out)] <- dim[!nzchar(out)]
  out
}

SR_CLASS_LABEL <- c(
  volume = "Volume", mass = "Mass", neuron_number = "Neuron number",
  other_cell_number = "Non-neuronal cell number", total_cell_number = "Total cell number",
  neuron_density = "Neuron density", other_cell_density = "Non-neuronal cell density",
  other_cell_per_neuron = "Non-neuronal cells per neuron", neuron_fraction = "Neuron fraction",
  cerebral_metabolic_rate = "Cerebral metabolic rate", cerebral_perfusion = "Cerebral blood flow",
  cortical_surface = "Surface area", surface_area = "Surface area",
  microglia_number = "Microglia number", microglia_density = "Microglia density",
  microglia_per_cell = "Microglia per cell", endocranial_volume = "Endocranial volume",
  protein_concentration = "Protein concentration", cerebellar_folding = "Cerebellar folding")

# Text before the measure in a label: "Cerebellum_grey_matter" from
# "Cerebellum_grey_matter_Vol.mm3", "Neocortex" from
# "Neocortex_volume_Dunn2018 (mm3)", region + cell type from a cell-morphology
# label. NA when the label has no recognisable measure at its end (then the
# key's Structure is used).
SR_CODE_RE <- "_(Vol\\.mm3|Vol|volume|Mass\\.g|Mass\\.mg|Mass\\.kg|Mass|Surface_Area\\.mm2|N\\.n|O\\.n|C\\.n|I\\.n|N\\.p\\.mg|O\\.p\\.mg|O\\.p\\.N|I\\.p\\.mg|I\\.p\\.C|p\\.C\\.N|CMRgl|CMRglc|CMRO2|CBF)$"
sr_stated_structure <- function(labels, key_measure = rep(NA_character_, length(labels)),
                                dim = rep("", length(labels))) {
  s <- sub("\\s*\\([^()]*\\)\\s*$", "", labels)
  s <- trimws(gsub("\\s*\\[[^]]*\\]", "", s))
  s <- gsub(SR_TAG_RE, "", s, perl = TRUE)
  out <- rep(NA_character_, length(s))
  km <- ifelse(is.na(key_measure), "", key_measure)
  by_measure <- nzchar(km) & !grepl("[.]", km) & endsWith(s, paste0("_", km))
  out[by_measure] <- substr(s[by_measure], 1, nchar(s[by_measure]) - nchar(km[by_measure]) - 1)
  rest <- is.na(out) & grepl(SR_CODE_RE, s, perl = TRUE)
  # a volume code only ends a volume label and a mass code a mass label, so
  # "Brain_Mass_estimated_from_volume (g)" is not cut at "_volume"
  code <- sub("^.*_", "", regmatches(s, regexpr(SR_CODE_RE, s, perl = TRUE)))
  code_full <- rep("", length(s)); code_full[grepl(SR_CODE_RE, s, perl = TRUE)] <- code
  wrong <- (code_full %in% c("Vol.mm3", "Vol", "volume") & dim != "volume") |
    (startsWith(code_full, "Mass") & dim != "mass")
  rest <- rest & !wrong
  out[rest] <- sub(SR_CODE_RE, "", s[rest], perl = TRUE)
  out[!is.na(out) & !nzchar(out)] <- NA_character_
  out
}

# One row per label: structure, display name, unit, dimension, factor to base,
# comparison key and its human-readable name. `labels` and `datasets` are
# parallel (one dataset per label: the first it occurs in).
sr_label_meta <- function(labels, datasets, vardef) {
  labels <- as.character(labels)
  g <- function(col) {
    if (is.null(vardef) || !col %in% names(vardef)) return(rep(NA_character_, length(labels)))
    v <- trimws(as.character(vardef[[col]][match(labels, vardef$label)]))
    v[!is.na(v) & !nzchar(v)] <- NA_character_
    v
  }
  dom <- g("domain"); mc <- g("measure_class"); st <- g("Structure")
  km <- g("Measure"); ku <- g("Unit"); pg <- g("poolable_group"); pf <- g("poolable_family")
  unit <- sr_unit_of(labels, ku)
  ud <- sr_unit_dim(unit)
  # Structure as the LABEL states it. The key's Structure column is the
  # canonical (parent) structure -- Cerebellum for Cerebellum_white_matter_Vol.mm3
  # and for LateralCerebellum_Vol (mm3) alike -- which is right for grouping a
  # trait but wrong for telling sub-parts apart. So the stated structure is the
  # label cut at its measure (the key's Measure, else a known measure code at the
  # END of the label), and the key's Structure is kept as `structure_group`.
  stated <- sr_stated_structure(labels, km, ud$dim)
  group <- st
  basis <- ifelse(!is.na(stated), ifelse(is.na(st), "parsed from label", "label"),
                  ifelse(is.na(st), "", "key"))
  st <- ifelse(!is.na(stated), stated, st)
  st_norm <- gsub("[^a-z0-9]", "", tolower(ifelse(is.na(st), "", st)))
  st_norm[st_norm %in% c("brain", "wholebrain")] <- "wholebrain"
  is_brain <- !is.na(st) & !(dom %in% SR_NONBRAIN_DOMAINS) & !(st_norm %in% SR_NONBRAIN_STRUCT)
  mtag <- sr_measure_tag(labels, datasets, km)
  # a CMR label with no key row still is a cerebral metabolic rate / blood flow
  mc[is.na(mc) & mtag %in% c("CMRgl", "CMRglc", "CMRO2")] <- "cerebral_metabolic_rate"
  mc[is.na(mc) & mtag == "CBF"] <- "cerebral_perfusion"
  kc <- sr_key_class(mc, ud$dim)
  scope <- sr_scope(labels)
  base_unit <- unname(ifelse(ud$dim %in% names(SR_BASE_UNIT), SR_BASE_UNIT[ud$dim], unit))
  # Comparison key for the within-species view: same kind of measurement, same
  # unit dimension, same measure tag and scope. Structure is NOT part of it.
  cmp_key <- paste(kc, ud$dim, mtag, scope, sep = "|")
  cls <- unname(ifelse(kc %in% names(SR_CLASS_LABEL), SR_CLASS_LABEL[kc], gsub("_", " ", kc)))
  cmp_name <- paste0(cls, ifelse(nzchar(mtag), paste0(" - ", mtag), ""),
                     " (", base_unit, ")", ifelse(nzchar(scope), paste0(" [", scope, "]"), ""))
  # Display name of the structure as this label states it, e.g.
  # Cerebellum_grey_matter for Cerebellum_grey_matter_Vol.mm3.
  disp <- ifelse(is.na(st), "", st)
  data.frame(label = labels, dataset = datasets, domain = ifelse(is.na(dom), "", dom),
             measure_class = ifelse(is.na(mc), "", mc), structure = ifelse(is.na(st), NA_character_, st),
             structure_group = ifelse(is.na(group), "", group),
             structure_norm = st_norm, structure_basis = basis, is_brain = is_brain,
             unit = unit, dim = ud$dim, factor = ud$factor, base_unit = base_unit,
             key_class = kc, measure_tag = mtag, scope = scope,
             cmp_key = cmp_key, cmp_name = cmp_name, display = disp,
             pool_group = ifelse(is.na(pg), "", pg), pool_family = ifelse(is.na(pf), "", pf),
             source_tag = sr_source_tag(labels), stem = sr_stem(labels),
             stringsAsFactors = FALSE)
}

# ---- Hemispheres notes -------------------------------------------------------
# The compiled table's Hemispheres column says how a value relates to the two
# hemispheres: "" (nothing recorded: both hemispheres or the whole structure as
# published), "2 x one hemisphere (doubled by ...)", "mean of sources, one of
# them 2 x one hemisphere (...)", or "one hemisphere (as measured)". A doubled
# value is served so that it compares with both-hemisphere values; it must be
# said to be doubled wherever it is shown. A table without the column (built
# before 2026-11-23) reads as "" throughout.
sr_hemi_col <- function(d) {
  h <- if ("Hemispheres" %in% names(d)) as.character(d$Hemispheres) else rep("", nrow(d))
  h[is.na(h)] <- ""
  h
}
# The distinct non-empty notes of the rows behind ONE shown value. Where only
# some of those rows carry a note, it says how many.
sr_hemi_join <- function(h) {
  h <- as.character(h); h[is.na(h)] <- ""
  u <- unique(h[nzchar(h)])
  if (!length(u)) return("")
  n <- vapply(u, function(x) sum(h == x), integer(1))
  paste(ifelse(n < length(h), sprintf("%s [%d of %d values]", u, n, length(h)), u), collapse = " | ")
}
# Short form for a value cell: the note without its parenthesis
# ("2 x one hemisphere"), and the same as a suffix (" [2 x one hemisphere]").
sr_hemi_short <- function(h) { h <- as.character(h); h[is.na(h)] <- ""; sub("[[:space:]]*\\(.*$", "", h) }
sr_hemi_suffix <- function(h) { s <- sr_hemi_short(h); ifelse(nzchar(s), paste0(" [", s, "]"), "") }
# A one-hemisphere value is served under the both-hemisphere label with a
# _unilateral_, _left_ or _right_ token after the structure and before the measure word
# (Insula_left_Vol.mm3 beside Insula_Vol.mm3; Amygdala_unilateral_neuron_number (count) beside
# Amygdala_neuron_number (count)). sr_hemi_base() gives the label without the (first) token.
sr_hemi_base <- function(labels) sub("_(unilateral|left|right)(?=_|$)", "", labels, perl = TRUE)
# For the row(s) `d` of one shown value: the same species' value on the other
# footing, read from `data` (Species, Variable, Value, Hemispheres) -- the
# one-hemisphere value(s) behind a doubled value, or the both-hemisphere value
# beside a one-hemisphere value. One text line each; character(0) if `d` has
# no note; a line saying so if a doubled value has no one-hemisphere value.
sr_hemi_partners <- function(data, d) {
  h <- sr_hemi_col(d)
  out <- character(0)
  for (i in which(nzchar(h))) {
    x <- data[data$Species %in% d$Species[i], , drop = FALSE]
    xh <- sr_hemi_col(x)
    one <- grepl("^one hemisphere", h[i])
    hit <- if (one) x$Variable == sr_hemi_base(d$Variable[i]) & x$Variable != d$Variable[i]
           else grepl("^one hemisphere", xh) & sr_hemi_base(x$Variable) == d$Variable[i]
    hit[is.na(hit)] <- FALSE
    out <- c(out, if (any(hit)) sprintf("%s: %s = %s%s", if (one) "both hemispheres" else "one hemisphere",
                                        x$Variable[hit], x$Value[hit], sr_hemi_suffix(xh[hit]))
                  else if (!one) "no one-hemisphere value is recorded for this species and structure")
  }
  unique(out)
}

# ---- 1. Brain-structure comparison within a species -------------------------

# Numeric structure-level rows, each with its value in the base unit.
sr_structure_rows <- function(data, meta) {
  m <- meta[meta$is_brain, , drop = FALSE]
  keep <- data$Variable %in% m$label & is.finite(data$Value_num)
  d <- data[keep, c("Species", "Variable", "Dataset", "Source", "Value_num"), drop = FALSE]
  d$Hemispheres <- sr_hemi_col(data)[keep]
  if (!nrow(d)) return(data.frame())
  i <- match(d$Variable, m$label)
  d$structure <- m$structure[i]; d$display <- m$display[i]
  d$structure_group <- m$structure_group[i]
  d$cmp_key <- m$cmp_key[i]; d$cmp_name <- m$cmp_name[i]
  d$base_unit <- m$base_unit[i]; d$value_base <- d$Value_num * m$factor[i]
  d$structure_basis <- m$structure_basis[i]; d$pool_group <- m$pool_group[i]
  d
}

# Species that can be compared: at least two distinct structures on one key.
sr_species_choices <- function(srows) {
  if (!nrow(srows)) return(character(0))
  u <- unique(srows[, c("Species", "cmp_key", "structure")])
  n <- tapply(u$structure, paste(u$Species, u$cmp_key, sep = "\r"), length)
  ok <- names(n)[n >= 2]
  sp <- sort(unique(sub("\r.*$", "", ok)))
  nst <- tapply(srows$structure, srows$Species, function(x) length(unique(x)))
  setNames(sp, sprintf("%s  (%d structures)", sp, as.integer(nst[sp])))
}

# Keys available for one species, most structures first.
sr_keys_for <- function(srows, species) {
  d <- srows[srows$Species %in% species, , drop = FALSE]
  if (!nrow(d)) return(character(0))
  n <- tapply(d$structure, d$cmp_key, function(x) length(unique(x)))
  nm <- d$cmp_name[match(names(n), d$cmp_key)]
  o <- order(-n, nm)
  keep <- n[o] >= 1
  setNames(names(n)[o][keep], sprintf("%s  -  %d structure%s", nm[o][keep], n[o][keep],
                                      ifelse(n[o][keep] == 1, "", "s")))
}

# One row per (variable, dataset) for a species on one key: the value (mean of
# that variable's rows if a dataset carries several), its range and sources.
# Different variables are never averaged together: two labels for the same
# structure stay two rows, and the table says so.
sr_profile <- function(srows, species, key) {
  d <- srows[srows$Species %in% species & srows$cmp_key == key, , drop = FALSE]
  if (!nrow(d)) return(data.frame())
  grp <- paste(d$Species, d$Variable, d$Dataset, sep = "\r")
  idx <- split(seq_len(nrow(d)), grp)
  out <- do.call(rbind, lapply(idx, function(ix) {
    x <- d[ix, , drop = FALSE]
    data.frame(Species = x$Species[1], Structure = x$display[1],
               Structure_group = x$structure_group[1], Variable = x$Variable[1],
               Dataset = x$Dataset[1], Value = mean(x$value_base), Min = min(x$value_base),
               Max = max(x$value_base), N_values = nrow(x), Unit = x$base_unit[1],
               Hemispheres = sr_hemi_join(sr_hemi_col(x)),
               Sources = paste(unique(x$Source[!is.na(x$Source) & nzchar(x$Source)]), collapse = " | "),
               Structure_from = x$structure_basis[1], Basis = x$pool_group[1],
               stringsAsFactors = FALSE)
  }))
  rownames(out) <- NULL
  # Flag a structure stated by more than one variable/dataset: the rows are
  # shown side by side, not merged.
  k <- paste(out$Species, out$Structure, sep = "\r")
  out$Same_structure_rows <- as.integer(table(k)[k])
  out[order(out$Species, -out$Value), , drop = FALSE]
}

# Reference candidates for "% of reference": any series this species has in
# the same unit dimension (so a structure mass can be expressed against a
# weighed whole-brain mass, and the basis of that mass is named in the label).
sr_reference_choices <- function(data, meta, species, key) {
  dim <- sub("^[^|]*\\|([^|]*)\\|.*$", "\\1", key)
  labs <- meta$label[meta$dim == dim & meta$label %in% data$Variable[data$Species %in% species]]
  if (!length(labs)) return(character(0))
  d <- data[data$Species %in% species & data$Variable %in% labs & is.finite(data$Value_num), , drop = FALSE]
  if (!nrow(d)) return(character(0))
  ids <- unique(paste(d$Variable, d$Dataset, sep = " @ "))
  # wholes first, so the default reference is a whole brain where one exists
  whole <- grepl("(?i)whole.?brain|brain_mass|brain mass|total_brain|endocranial", ids, perl = TRUE)
  ids[order(!whole, ids)]
}

sr_reference_value <- function(data, meta, species, ref_id) {
  if (is.null(ref_id) || !nzchar(ref_id)) return(NA_real_)
  parts <- strsplit(ref_id, " @ ", fixed = TRUE)[[1]]
  d <- data[data$Species %in% species & data$Variable == parts[1] & data$Dataset == parts[2] &
              is.finite(data$Value_num), , drop = FALSE]
  if (!nrow(d)) return(NA_real_)
  f <- meta$factor[match(parts[1], meta$label)]
  mean(d$Value_num) * ifelse(is.na(f), 1, f)
}

# Which structures a species has, for which measurement keys (coverage matrix).
sr_species_matrix <- function(srows, species) {
  d <- unique(srows[srows$Species %in% species, c("display", "cmp_name")])
  if (!nrow(d)) return(data.frame())
  tb <- table(d$display, d$cmp_name)
  m <- as.data.frame.matrix(tb)
  m[] <- lapply(m, function(x) ifelse(x > 0, "\u2713", ""))
  out <- cbind(Structure = rownames(m), m, stringsAsFactors = FALSE)
  out$Measurements <- rowSums(tb > 0)
  rownames(out) <- NULL
  out[order(-out$Measurements, out$Structure), , drop = FALSE]
}

# ---- 2. Source reconciliation -------------------------------------------------
# A "series" is one variable as delivered by one dataset. A label that occurs in
# more than one compiled dataset (Cerebellum_Mass (g) from both the brain-part
# weights merge and the cell-count tables) is two series, because the app's
# species means would otherwise average them without saying so.
sr_series_table <- function(data, meta) {
  keep <- is.finite(data$Value_num) & data$Variable %in% meta$label
  d <- data[keep, c("Species", "Variable", "Dataset", "Source", "Value_num"), drop = FALSE]
  d$Hemispheres <- sr_hemi_col(data)[keep]
  if (!nrow(d)) return(d)
  n_ds <- tapply(d$Dataset, d$Variable, function(x) length(unique(x)))
  d$series <- ifelse(n_ds[d$Variable] > 1, paste0(d$Variable, " @ ", d$Dataset), d$Variable)
  d$value_base <- d$Value_num * meta$factor[match(d$Variable, meta$label)]
  d
}

# Candidate group key: brain structures by structure + class + unit + tag +
# scope; everything else by name stem + unit + scope.
sr_group_key <- function(meta) {
  ifelse(meta$is_brain,
         paste("S", meta$structure_norm, meta$key_class, meta$dim, meta$measure_tag, meta$scope, sep = "|"),
         paste("N", meta$stem, meta$dim, meta$scope, sep = "|"))
}

SR_VERDICTS <- c("same values", "agree within 10%", "median agrees, wide scatter",
                 "consistent offset", "disagree",
                 "different measurement basis", "too few shared species",
                 "no shared species (complementary coverage)")

sr_verdict <- function(r, pa, pb) {
  n <- length(r)
  if (!n) return("no shared species (complementary coverage)")
  if (nzchar(pa) && nzchar(pb) && pa != pb) return("different measurement basis")
  if (mean(abs(r - 1) <= 0.01) >= 0.9) return("same values")
  if (n < 3) return("too few shared species")
  lr <- log10(r)
  med <- stats::median(lr)
  iqr <- diff(stats::quantile(lr, c(0.25, 0.75), names = FALSE))
  if (abs(med) <= log10(1.1) && mean(abs(r - 1) <= 0.10) >= 0.75) return("agree within 10%")
  if (abs(med) <= log10(1.1)) return("median agrees, wide scatter")
  if (iqr <= 0.05) return("consistent offset")
  "disagree"
}

# Decision already recorded for a pair in __compiled/label_decisions.csv. Matched on the
# label stripped of its "(unit)", against label_a / label_b.
sr_decision_for <- function(a, b, decisions) {
  if (is.null(decisions) || !nrow(decisions)) return("")
  strip <- function(x) sub("\\s*\\([^()]*\\)\\s*$", "", sub(" @ .*$", "", x))
  A <- c(strip(a), sub(" @ .*$", "", a)); B <- c(strip(b), sub(" @ .*$", "", b))
  la <- trimws(as.character(decisions$label_a)); lb <- trimws(as.character(decisions$label_b))
  hit <- (la %in% A & lb %in% B) | (la %in% B & lb %in% A)
  if (!any(hit)) return("")
  r <- decisions[which(hit)[1], ]
  paste0(r$decision, if (!is.null(r$notes) && !is.na(r$notes) && nzchar(r$notes))
    paste0(": ", substr(as.character(r$notes), 1, 160)) else "")
}

# Candidate pairs with per-pair agreement statistics on species means.
sr_candidates <- function(data, meta, decisions = NULL) {
  st <- sr_series_table(data, meta)
  if (!nrow(st)) return(data.frame())
  ser <- unique(st[, c("series", "Variable", "Dataset")])
  mi <- match(ser$Variable, meta$label)
  ser$group <- sr_group_key(meta)[mi]
  ser$tag <- meta$source_tag[mi]; ser$pool <- meta$pool_group[mi]
  ser$domain <- meta$domain[mi]; ser$unit <- meta$base_unit[mi]
  groups <- split(ser, ser$group)
  groups <- groups[vapply(groups, nrow, integer(1)) >= 2]
  if (!length(groups)) return(data.frame())
  # species means only for series that are in a candidate group, one named vector
  # per series (species with data only). A series x species matrix built with
  # tapply() over both factors needed more than the 1 GB of a shinyapps.io
  # instance once the table held 10,000+ species (the apps were killed at start).
  in_grp <- unlist(lapply(groups, function(g) g$series), use.names = FALSE)
  st <- st[st$series %in% in_grp, , drop = FALSE]
  means <- lapply(split(st[, c("Species", "value_base")], st$series),
                  function(d) tapply(d$value_base, d$Species, mean))
  pair_vals <- function(sa, sb) {
    va <- means[[sa]]; vb <- means[[sb]]
    sp <- sort(intersect(names(va), names(vb)))
    list(na = sum(is.finite(va)), nb = sum(is.finite(vb)), a = unname(va[sp]), b = unname(vb[sp]))
  }
  rows <- list()
  for (g in groups) {
    g <- g[order(g$series), , drop = FALSE]
    pr <- utils::combn(nrow(g), 2)
    for (j in seq_len(ncol(pr))) {
      a <- g[pr[1, j], ]; b <- g[pr[2, j], ]
      # Parallel variables of ONE merge (Brain_Mass_measured vs the selection
      # built from it) are not two sources; the same label from two datasets is.
      if (a$Dataset == b$Dataset && a$tag == b$tag && a$Variable != b$Variable) next
      pv <- pair_vals(a$series, b$series); va <- pv$a; vb <- pv$b
      na_ <- pv$na; nb_ <- pv$nb
      ok <- is.finite(va) & is.finite(vb) & va > 0 & vb > 0
      r <- unname(vb[ok] / va[ok])
      rows[[length(rows) + 1L]] <- data.frame(
        Group = a$group, Domain = a$domain, Series_A = a$series, Series_B = b$series,
        Dataset_A = a$Dataset, Dataset_B = b$Dataset, Unit = a$unit,
        Species_A = na_, Species_B = nb_, Shared_species = length(r),
        Median_ratio_B_over_A = if (length(r)) round(stats::median(r), 4) else NA_real_,
        Pct_within_1pct = if (length(r)) round(100 * mean(abs(r - 1) <= 0.01), 1) else NA_real_,
        Pct_within_10pct = if (length(r)) round(100 * mean(abs(r - 1) <= 0.10), 1) else NA_real_,
        Verdict = sr_verdict(r, a$pool, b$pool),
        Decision_on_record = sr_decision_for(a$series, b$series, decisions),
        stringsAsFactors = FALSE)
    }
  }
  if (!length(rows)) return(data.frame())
  out <- do.call(rbind, rows)
  out$Verdict <- factor(out$Verdict, levels = SR_VERDICTS)
  out[order(out$Verdict, -out$Shared_species), , drop = FALSE]
}

# Species-by-species view of one pair: both values in base units, the ratio,
# and a flag where they differ by more than `tol`.
sr_pair_detail <- function(data, meta, series_a, series_b, tol = 0.10) {
  st <- sr_series_table(data, meta)
  one <- function(s) {
    x <- st[st$series == s, , drop = FALSE]
    if (!nrow(x)) return(data.frame(Species = character(0), v = numeric(0), src = character(0),
                                    hemi = character(0)))
    v <- tapply(x$value_base, x$Species, mean)
    src <- tapply(x$Source, x$Species, function(z) paste(unique(z[!is.na(z) & nzchar(z)]), collapse = " | "))
    hemi <- tapply(x$Hemispheres, x$Species, sr_hemi_join)
    data.frame(Species = names(v), v = as.numeric(v), src = as.character(src[names(v)]),
               hemi = as.character(hemi[names(v)]), stringsAsFactors = FALSE)
  }
  A <- one(series_a); B <- one(series_b)
  sp <- sort(union(A$Species, B$Species))
  out <- data.frame(Species = sp, stringsAsFactors = FALSE)
  out$Value_A <- A$v[match(sp, A$Species)]; out$Value_B <- B$v[match(sp, B$Species)]
  out$Ratio_B_over_A <- ifelse(is.finite(out$Value_A) & is.finite(out$Value_B) & out$Value_A > 0,
                               round(out$Value_B / out$Value_A, 4), NA_real_)
  out$Status <- ifelse(is.na(out$Value_A), "B only",
                ifelse(is.na(out$Value_B), "A only",
                ifelse(is.na(out$Ratio_B_over_A), "not comparable",
                ifelse(abs(out$Ratio_B_over_A - 1) <= 0.01, "same",
                ifelse(abs(out$Ratio_B_over_A - 1) <= tol, "within tolerance",
                       "DIFFERS")))))
  out$Hemispheres_A <- A$hemi[match(sp, A$Species)]; out$Hemispheres_B <- B$hemi[match(sp, B$Species)]
  for (cl in c("Hemispheres_A", "Hemispheres_B")) out[[cl]][is.na(out[[cl]])] <- ""
  out$Sources_A <- A$src[match(sp, A$Species)]; out$Sources_B <- B$src[match(sp, B$Species)]
  out[order(out$Status != "DIFFERS", -abs(log10(ifelse(is.na(out$Ratio_B_over_A) | out$Ratio_B_over_A <= 0, 1, out$Ratio_B_over_A))), out$Species), , drop = FALSE]
}

# Reconciled view of a whole candidate group: one column per series, the spread
# across series, and the value taken by the user's precedence order (first
# available wins), with the series it came from. Nothing is averaged across
# series; a species whose series disagree beyond `tol` is flagged.
sr_reconciled_view <- function(data, meta, series, precedence = series, tol = 0.10) {
  st <- sr_series_table(data, meta)
  st <- st[st$series %in% series, , drop = FALSE]
  if (!nrow(st)) return(data.frame())
  m <- tapply(st$value_base, list(st$Species, st$series), mean)
  sp <- rownames(m)
  out <- data.frame(Species = sp, stringsAsFactors = FALSE, check.names = FALSE)
  for (s in series) out[[s]] <- if (s %in% colnames(m)) unname(m[sp, s]) else NA_real_
  vals <- as.matrix(out[, series, drop = FALSE])
  out$N_series <- rowSums(is.finite(vals))
  lo <- suppressWarnings(apply(vals, 1, function(v) if (any(is.finite(v))) min(v[is.finite(v)]) else NA_real_))
  hi <- suppressWarnings(apply(vals, 1, function(v) if (any(is.finite(v))) max(v[is.finite(v)]) else NA_real_))
  out$Spread_pct <- ifelse(out$N_series >= 2 & lo > 0, round(100 * (hi / lo - 1), 1), NA_real_)
  prec <- c(intersect(precedence, series), setdiff(series, precedence))
  pick <- rep(NA_real_, length(sp)); from <- rep("", length(sp))
  for (s in rev(prec)) {
    v <- out[[s]]; ok <- is.finite(v)
    pick[ok] <- v[ok]; from[ok] <- s
  }
  out$Preferred_value <- pick; out$Taken_from <- from
  # hemisphere notes of the values in this row, named by series
  hm <- tapply(st$Hemispheres, list(st$Species, st$series), sr_hemi_join)
  out$Hemispheres <- vapply(sp, function(s) {
    cols <- intersect(series, colnames(hm))
    h <- setNames(as.character(hm[s, cols]), cols)
    h <- h[!is.na(h) & nzchar(h)]
    paste(sprintf("%s: %s", names(h), h), collapse = " | ")
  }, character(1))
  out$Flag <- ifelse(!is.na(out$Spread_pct) & out$Spread_pct > 100 * tol,
                     sprintf("series differ by %.0f%%", out$Spread_pct), "")
  out[order(out$Flag == "", -out$N_series, out$Species), , drop = FALSE]
}

# ---- Renamed and retired labels (data repository step 34) -----------------------------
# A label names the trait, never the source (owner, 8 December 2026). A label that was renamed or retired stays
# findable: __compiled/label_renames.csv (old_label, new_label, step, kind, reason, replaced_by, date) names, for each
# old label, the label that serves the trait now (kind rename / folded: new_label; kind retired_copy: replaced_by, or
# 'derived: A + B' when the trait is computed from other labels). Both apps resolve an old name that is typed in a
# search box or given in the address (?label=OLD; several labels separated by |) and say that it was renamed.
# These functions are pure (no file or network access); each app reads the register itself. Keep the two copies identical.
SR_RENAME_COLS <- c("old_label", "new_label", "step", "kind", "reason", "replaced_by", "date")

# The register as a clean data frame (character columns, no NA), or NULL when it is missing or has other columns.
sr_label_register <- function(reg) {
  if (is.null(reg) || !is.data.frame(reg) || !nrow(reg) || !all(SR_RENAME_COLS %in% names(reg))) return(NULL)
  reg <- reg[SR_RENAME_COLS]
  for (k in names(reg)) { reg[[k]] <- as.character(reg[[k]]); reg[[k]][is.na(reg[[k]])] <- "" }
  reg <- reg[nzchar(trimws(reg$old_label)), , drop = FALSE]
  if (!nrow(reg)) return(NULL)
  rownames(reg) <- NULL
  reg
}

# What each name in x is now. One row per name: input, label (the label that serves the trait now; NA when it is computed
# from other labels), status (current = not in the register; renamed; retired = a copy of another label; derived = retired,
# computed from other labels; unresolved = the register points at a label the table does not serve, when `served` is given;
# a name that `served` lists is always current),
# kind, step, note (one sentence for the user). A chain old -> newer -> newest is followed to its end. A name is matched
# exactly, then without regard to case.
sr_resolve_labels <- function(x, reg, served = NULL) {
  x <- as.character(x); n <- length(x)
  out <- data.frame(input = x, label = x, status = rep("current", n), kind = rep("", n), step = rep("", n),
                    note = rep("", n), stringsAsFactors = FALSE)
  if (is.null(reg) || !n) return(out)
  find <- function(v) { j <- match(v, reg$old_label); if (is.na(j)) j <- match(tolower(v), tolower(reg$old_label)); j }
  for (i in seq_len(n)) {
    cur <- trimws(x[i]); if (is.na(cur) || !nzchar(cur)) next
    if (!is.null(served) && cur %in% served) next          # a label the table serves is current, whatever the register says
    j <- find(cur); if (is.na(j)) next
    seen <- character(0); first <- reg[j, , drop = FALSE]; derived <- NULL
    while (!is.na(j) && !(reg$old_label[j] %in% seen) && length(seen) < 10L) {
      seen <- c(seen, reg$old_label[j])
      tgt <- if (nzchar(reg$new_label[j])) reg$new_label[j] else reg$replaced_by[j]
      if (startsWith(tgt, "derived:")) { derived <- sub("^derived:\\s*", "", tgt); cur <- NA_character_; break }
      cur <- tgt; j <- match(cur, reg$old_label)
    }
    old <- first$old_label; stp <- first$step
    out$kind[i] <- first$kind; out$step[i] <- stp
    if (!is.null(derived)) {
      out$label[i] <- NA_character_; out$status[i] <- "derived"
      out$note[i] <- sprintf("The label '%s' was retired in step %s: its values are computed from other labels (%s).", old, stp, derived)
    } else {
      out$label[i] <- cur
      if (!is.null(served) && !cur %in% served) {
        out$status[i] <- "unresolved"
        out$note[i] <- sprintf("The label '%s' was %s in step %s; the register points at '%s', which this table does not serve.",
                               old, if (first$kind == "retired_copy") "retired" else "renamed", stp, cur)
      } else if (first$kind == "retired_copy") {
        out$status[i] <- "retired"
        out$note[i] <- sprintf("The label '%s' was retired in step %s: it repeated values that '%s' serves.", old, stp, cur)
      } else {
        out$status[i] <- "renamed"
        out$note[i] <- sprintf("The label '%s' was %s '%s' in step %s.", old,
                               if (first$kind == "folded") "pooled into" else "renamed", cur, stp)
      }
    }
  }
  out
}

# A search text with old labels replaced by the labels that serve the trait now. The whole text may be one old label
# (with or without its unit), or an old label may stand inside a longer text ("Pan troglodytes Body_mass_Galan2019 (g)").
# Returns list(query = the text to search, notes = one sentence per label replaced or retired). Without a register the
# text is returned unchanged.
sr_rewrite_label_query <- function(query, reg, served = NULL) {
  res <- list(query = query, notes = character(0))
  if (is.null(reg) || is.null(query) || length(query) != 1L || is.na(query) || !nzchar(trimws(query))) return(res)
  strip_unit <- function(l) sub("\\s*\\([^()]*\\)\\s*$", "", l)
  r0 <- sr_resolve_labels(trimws(query), reg, served)
  if (r0$status != "current") {
    if (!is.na(r0$label)) res$query <- r0$label
    res$notes <- r0$note; return(res)
  }
  q <- query
  keys <- reg$old_label; unit_free <- strip_unit(keys)
  # the label without its unit only where that stem names one old label
  stem_ok <- nchar(unit_free) >= 8L & !(unit_free %in% unit_free[duplicated(unit_free)]) & !(unit_free %in% keys)
  cand <- data.frame(key = c(keys, unit_free[stem_ok]), old = c(keys, keys[stem_ok]), stem = c(rep(FALSE, length(keys)), rep(TRUE, sum(stem_ok))),
                     stringsAsFactors = FALSE)
  cand <- cand[order(-nchar(cand$key)), , drop = FALSE]
  for (k in seq_len(nrow(cand))) {
    pos <- regexpr(tolower(cand$key[k]), tolower(q), fixed = TRUE)
    if (pos < 1L) next
    r <- sr_resolve_labels(cand$old[k], reg, served)
    if (r$status == "current") next
    res$notes <- c(res$notes, r$note)
    if (is.na(r$label)) next
    new <- if (cand$stem[k]) strip_unit(r$label) else r$label
    q <- paste0(substr(q, 1L, pos - 1L), new, substr(q, pos + attr(pos, "match.length"), nchar(q)))
  }
  res$query <- q; res$notes <- unique(res$notes)
  res
}

# The labels of ?label=OLD|OLD2 in an address (a query string such as "?label=Body_mass_Galan2019%20(g)"), as a vector.
sr_labels_from_url <- function(search) {
  if (is.null(search) || length(search) != 1L || is.na(search) || !nzchar(search)) return(character(0))
  q <- shiny::parseQueryString(search)
  v <- q[["label"]]; if (is.null(v) || !nzchar(v)) return(character(0))
  v <- trimws(strsplit(v, "|", fixed = TRUE)[[1]]); v[nzchar(v)]
}
