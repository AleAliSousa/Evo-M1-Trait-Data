# =============================================================================
# vocabulary_columns.R -- carry the vocabulary links into the table (step 31)
#
# Sourced by __compiled/build_compiled.R. Defines vocab_build(); it reads
#   _keys/vocabulary/vocabulary_links.csv        one row per project term x ontology term
#   _keys/vocabulary/vocabulary_term_labels.csv  which labels use which project term
#   _keys/variable_domain.csv                    structure_qualifier of each label (layer links only)
# as they stand, so it works for any set of links the files hold, and returns
#   $table      one row per label: the id columns and vocabulary_relation
#   $labelfile  __compiled/label_vocabulary.csv: every accepted link of every label
#   $stats      numbers the build prints
#
# RULES (owner, 8 December 2026)
#  1. A label's terms: its rows in vocabulary_term_labels.csv (extend = FALSE uses only these), plus the terms the
#     key gives by the rule the file records (the extension), from the label's row in _keys/variable_definitions.csv:
#     structure = Structure (= canonical_structure), unit = Unit, measure_class = measure_class, domain = domain,
#     measure_code = Measure (only where that Measure is a measure_code term of the links file). So a label the
#     file lacks still gets its structure, unit and measure class. structure, unit and domain have one value per
#     label in the key, which is the live source: a file row naming another term (the key changed after the file
#     was made) is replaced and counted; measure_class keeps the file's rows (measured quantities) and adds the key's.
#  2. Accepted links only: mapping_status "accepted" and review_decision not "rejected". `none` gives no id.
#  3. One id per label and kind: the single best link of all the label's terms of that kind: relation
#     exact > close > narrow > broad > related, then confidence high > medium > low, then the row's order in
#     vocabulary_links.csv. A "Qualifier row:" link never competes for structure_id (it describes the layer).
#  4. vocabulary_relation: `kind:relation` of each id present, in column order, joined by `;`.
# Identifiers are copied from the links file as they stand; none is made here.
# Options (environment variable EVOM1_VOCAB_EXTRA, comma list; default none):
#   molecule, process  -> molecule_id / process_id columns (owner has not approved them)
#   layer              -> layer_id column (the qualifier row's link, where the label's own structure_qualifier is that layer)
# =============================================================================
VOC_KIND_ORDER <- c("domain", "structure", "trait", "cell_type", "molecule", "process", "measure_class", "measure_code", "unit")
VOC_TABLE_KINDS <- c("structure", "trait", "cell_type", "molecule", "process", "measure_class", "unit")   # column order
VOC_DEFAULT_KINDS <- c("structure", "trait", "cell_type", "measure_class", "unit")
VOC_REL_RANK  <- c(exact = 1L, close = 2L, narrow = 3L, broad = 4L, related = 5L)
VOC_CONF_RANK <- c(high = 1L, medium = 2L, low = 3L)

voc_read <- function(f, need) {
  if (!file.exists(f)) stop("vocabulary_columns: ", f, " does not exist.", call. = FALSE)
  x <- read.csv(f, colClasses = "character", na.strings = character(0), check.names = FALSE,
                stringsAsFactors = FALSE, fileEncoding = "UTF-8-BOM")
  if (!all(need %in% names(x))) stop("vocabulary_columns: ", f, " lacks column(s) ", paste(setdiff(need, names(x)), collapse = ", "), call. = FALSE)
  x[] <- lapply(x, enc2utf8)
  x
}

# layer named by a qualifier row ("... restricted to cortical layer V; ...") and a label's structure_qualifier, normalised
voc_row_layer <- function(reason) {
  m <- regmatches(reason, regexec("restricted to (?:cortical )?layer ([^;,. ]+)", reason, perl = TRUE))
  vapply(m, function(z) if (length(z) == 2L) toupper(z[2]) else "", "")
}
voc_label_layer <- function(sq) toupper(trimws(sub("^(layer|lamina)[ _]*", "", trimws(sq), ignore.case = TRUE, perl = TRUE)))

vocab_build <- function(repo, labels, vardef, extra = character(0), extend = TRUE, quiet = FALSE) {
  say <- function(...) if (!quiet) cat(sprintf(...), "\n", sep = "")
  extra <- trimws(extra[nzchar(trimws(extra))])
  if (length(setdiff(extra, c("molecule", "process", "layer"))))
    stop("vocabulary_columns: unknown option(s) ", paste(setdiff(extra, c("molecule", "process", "layer")), collapse = ", "), call. = FALSE)
  kinds <- VOC_TABLE_KINDS[VOC_TABLE_KINDS %in% c(VOC_DEFAULT_KINDS, extra)]
  labels <- sort(unique(labels), method = "radix")
  vdir <- file.path(repo, "_keys", "vocabulary")

  # ---- links -------------------------------------------------------------
  lk <- voc_read(file.path(vdir, "vocabulary_links.csv"),
                 c("term_kind", "project_term", "ontology", "ontology_id", "ontology_label", "relation", "confidence", "reason", "mapping_status"))
  if (!"review_decision" %in% names(lk)) lk$review_decision <- ""
  lk$ord <- seq_len(nrow(lk))
  bad <- !lk$relation %in% c(names(VOC_REL_RANK), "none")
  if (any(bad)) stop("vocabulary_columns: unknown relation '", lk$relation[bad][1], "' in vocabulary_links.csv row ", lk$ord[bad][1] + 1L, call. = FALSE)
  lk$accepted <- lk$mapping_status == "accepted" & lk$review_decision != "rejected"
  st_excl <- table(lk$mapping_status[!lk$accepted | lk$review_decision == "rejected"])
  lk$role <- ifelse(grepl("^Qualifier row:", lk$reason), "qualifier", "term")
  ok_id <- lk$accepted & lk$relation != "none"
  if (any(ok_id & !nzchar(trimws(lk$ontology_id))))
    stop("vocabulary_columns: accepted link without ontology_id (row ", lk$ord[ok_id & !nzchar(trimws(lk$ontology_id))][1] + 1L, "); no identifier is invented.", call. = FALSE)
  if (any(ok_id & !lk$confidence %in% names(VOC_CONF_RANK)))
    stop("vocabulary_columns: accepted link with confidence other than high/medium/low (row ", lk$ord[ok_id & !lk$confidence %in% names(VOC_CONF_RANK)][1] + 1L, ").", call. = FALSE)
  odd_id <- ok_id & !grepl("^[A-Za-z][A-Za-z0-9_]*:[A-Za-z0-9_.-]+$", lk$ontology_id)
  lower_prefix <- ok_id & grepl("^[a-z]", lk$ontology_id)
  lk$ontology_id <- trimws(lk$ontology_id)
  L1 <- lk[ok_id, , drop = FALSE]
  L1$rr <- unname(VOC_REL_RANK[L1$relation]); L1$cr <- unname(VOC_CONF_RANK[L1$confidence])
  none_key <- unique(paste(lk$term_kind, lk$project_term, sep = "\r")[lk$accepted & lk$relation == "none"])
  any_key  <- unique(paste(lk$term_kind, lk$project_term, sep = "\r"))

  # ---- terms of each label -----------------------------------------------
  tl <- voc_read(file.path(vdir, "vocabulary_term_labels.csv"), c("label", "term_kind", "project_term"))
  t0 <- unique(tl[tl$label %in% labels, c("label", "term_kind", "project_term")])
  t0$term_source <- rep("term_labels", nrow(t0))
  vget <- function(col) {
    x <- if (col %in% names(vardef)) trimws(as.character(vardef[[col]])) else rep("", nrow(vardef))
    x[is.na(x)] <- ""; x[match(labels, vardef$label)] -> y; y[is.na(y)] <- ""; y
  }
  drv <- do.call(rbind, lapply(list(c("structure", "Structure"), c("unit", "Unit"), c("measure_class", "measure_class"),
                                    c("domain", "domain"), c("measure_code", "Measure")), function(z) {
    d <- data.frame(label = labels, term_kind = z[1], project_term = vget(z[2]), stringsAsFactors = FALSE)
    d <- d[nzchar(d$project_term), , drop = FALSE]
    if (z[1] == "measure_code") d <- d[paste(d$term_kind, d$project_term, sep = "\r") %in% any_key, , drop = FALSE]
    d }))
  drv$term_source <- rep("derived", nrow(drv))
  # structure, unit and domain have one value per label in the key, and the key is the live source: where the
  # file's row of that kind names another term (the key changed after the file was made), the key's term replaces it.
  # measure_class: the file also holds measured quantities (N.n, neuron_number), so the key's class is added.
  single <- c("structure", "unit", "domain")
  kd <- paste(drv$label, drv$term_kind, sep = "\r")[drv$term_kind %in% single]
  stale <- t0$term_kind %in% single & paste(t0$label, t0$term_kind, sep = "\r") %in% kd &
           !paste(t0$label, t0$term_kind, t0$project_term, sep = "\r") %in% paste(drv$label, drv$term_kind, drv$project_term, sep = "\r")
  drift <- t0[stale, , drop = FALSE]
  t1 <- t0[!stale, , drop = FALSE]
  lt <- if (extend) rbind(t1, drv) else t0
  lt <- lt[!duplicated(paste(lt$label, lt$term_kind, lt$project_term, sep = "\r")), , drop = FALSE]
  lt$korder <- match(lt$term_kind, VOC_KIND_ORDER); lt$korder[is.na(lt$korder)] <- length(VOC_KIND_ORDER) + 1L

  # ---- candidate links (label x term x link) -------------------------------
  cand <- merge(lt, L1[, c("term_kind", "project_term", "role", "ontology", "ontology_id", "ontology_label", "relation", "confidence", "rr", "cr", "ord")],
                by = c("term_kind", "project_term"), all = FALSE)
  # a qualifier link belongs to a label only where the label's own structure_qualifier is the layer the row names
  vd_f <- file.path(repo, "_keys", "variable_domain.csv")
  sq <- setNames(rep("", length(labels)), labels)
  if (file.exists(vd_f)) {
    vdo <- voc_read(vd_f, c("label", "structure_qualifier")); sq[labels] <- vdo$structure_qualifier[match(labels, vdo$label)]; sq[is.na(sq)] <- ""
  }
  isq <- cand$role == "qualifier"
  q_all <- sum(isq); q_match <- 0L
  if (any(isq)) {
    lay_row <- voc_row_layer(lk$reason[match(cand$ord[isq], lk$ord)])
    keep <- voc_label_layer(unname(sq[cand$label[isq]])) == lay_row & nzchar(lay_row)
    q_match <- sum(keep)
    drop_idx <- which(isq)[!keep]
    if (length(drop_idx)) cand <- cand[-drop_idx, , drop = FALSE]
  }
  cand <- cand[order(cand$label, cand$korder, cand$role == "qualifier", cand$rr, cand$cr, cand$ord, method = "radix"), , drop = FALSE]
  cand <- cand[!duplicated(paste(cand$label, cand$term_kind, cand$project_term, cand$role, cand$ontology_id, cand$relation, cand$confidence, sep = "\r")), , drop = FALSE]
  rownames(cand) <- NULL
  # the single best link per label and kind (qualifier links are not in the competition)
  ct <- cand[cand$role == "term", , drop = FALSE]
  best <- ct[!duplicated(paste(ct$label, ct$term_kind, sep = "\r")), , drop = FALSE]
  bq <- cand[cand$role == "qualifier", , drop = FALSE]; bq <- bq[!duplicated(bq$label), , drop = FALSE]
  # what the competition would have picked had qualifier links competed (for the notes)
  allq <- merge(lt[lt$term_kind == "structure", ], L1[, c("term_kind", "project_term", "role", "ontology_id", "rr", "cr", "ord")], by = c("term_kind", "project_term"))
  allq <- allq[order(allq$label, allq$rr, allq$cr, allq$ord, method = "radix"), , drop = FALSE]; allq <- allq[!duplicated(allq$label), , drop = FALSE]
  q_would_win <- sum(allq$role == "qualifier")

  # ---- the table's columns -------------------------------------------------
  tab <- data.frame(label = labels, stringsAsFactors = FALSE)
  rel <- matrix("", nrow = length(labels), ncol = length(kinds) + as.integer("layer" %in% extra))
  idcols <- character(0)
  for (j in seq_along(kinds)) {
    k <- kinds[j]; b <- best[best$term_kind == k, , drop = FALSE]; m <- match(labels, b$label)
    tab[[paste0(k, "_id")]] <- ifelse(is.na(m), "", b$ontology_id[m]); idcols <- c(idcols, paste0(k, "_id"))
    rel[, j] <- ifelse(is.na(m), "", paste0(k, ":", b$relation[m]))
  }
  if ("layer" %in% extra) {
    m <- match(labels, bq$label); tab$layer_id <- ifelse(is.na(m), "", bq$ontology_id[m]); idcols <- c(idcols, "layer_id")
    rel[, ncol(rel)] <- ifelse(is.na(m), "", paste0("layer:", bq$relation[m]))
  }
  tab$vocabulary_relation <- vapply(seq_along(labels), function(i) paste(rel[i, nzchar(rel[i, ])], collapse = ";"), "")

  # ---- the label file ------------------------------------------------------
  colname_of <- function(k, role) ifelse(role == "qualifier", ifelse("layer" %in% extra, "layer_id", ""),
                                         ifelse(k %in% kinds, paste0(k, "_id"), ""))
  is_best <- logical(nrow(cand))
  ti <- which(cand$role == "term"); is_best[ti] <- !duplicated(paste(cand$label[ti], cand$term_kind[ti], sep = "\r"))
  qi <- which(cand$role == "qualifier"); is_best[qi] <- !duplicated(cand$label[qi])
  lf1 <- data.frame(label = cand$label, term_kind = cand$term_kind, project_term = cand$project_term, link_role = cand$role,
                    ontology = cand$ontology, ontology_id = cand$ontology_id, ontology_label = cand$ontology_label,
                    relation = cand$relation, confidence = cand$confidence, term_source = cand$term_source,
                    table_column = ifelse(is_best, colname_of(cand$term_kind, cand$role), ""),
                    korder = cand$korder, rank = cand$rr * 10L + cand$cr, ord = cand$ord, stringsAsFactors = FALSE)
  linked <- paste(cand$label, cand$term_kind, cand$project_term, sep = "\r")
  nolink <- lt[!paste(lt$label, lt$term_kind, lt$project_term, sep = "\r") %in% linked, , drop = FALSE]
  lf0 <- data.frame(label = nolink$label, term_kind = nolink$term_kind, project_term = nolink$project_term, link_role = "term",
                    ontology = "", ontology_id = "", ontology_label = "",
                    relation = ifelse(paste(nolink$term_kind, nolink$project_term, sep = "\r") %in% none_key, "none",
                                      "unmapped"), confidence = "", term_source = nolink$term_source, table_column = "",
                    korder = nolink$korder, rank = 99L, ord = 0L, stringsAsFactors = FALSE)
  lf <- rbind(lf1, lf0)
  lf <- lf[order(lf$label, lf$korder, lf$link_role == "qualifier", lf$rank, lf$ord, lf$project_term, method = "radix"), , drop = FALSE]
  lf <- lf[, c("label", "term_kind", "project_term", "link_role", "ontology", "ontology_id", "ontology_label", "relation", "confidence", "term_source", "table_column")]
  rownames(lf) <- NULL
  # every label of the table is in the file
  miss <- setdiff(labels, lf$label)
  if (length(miss)) lf <- rbind(lf, data.frame(label = miss, term_kind = "", project_term = "", link_role = "term", ontology = "", ontology_id = "",
                                              ontology_label = "", relation = "unmapped", confidence = "", term_source = "", table_column = "", stringsAsFactors = FALSE))
  lf <- lf[order(lf$label, method = "radix"), , drop = FALSE]  # stable for ties: radix keeps order
  rownames(lf) <- NULL

  # ---- numbers -------------------------------------------------------------
  src_of <- function(k) { b <- best[best$term_kind == k, , drop = FALSE]; table(factor(b$term_source, c("term_labels", "derived"))) }
  stats <- list(
    kinds = kinds, idcols = idcols, n_labels = length(labels),
    with_id = vapply(idcols, function(cn) sum(nzchar(tab[[cn]])), 0L),
    relation_counts = lapply(setNames(kinds, kinds), function(k) { b <- best[best$term_kind == k, , drop = FALSE]; table(b$relation) }),
    qualifier_rows_candidate = q_all, qualifier_rows_attached = q_match, qualifier_would_win_structure = q_would_win,
    excluded_status = st_excl, links_rows = nrow(lk), links_accepted_with_id = nrow(L1),
    drift = drift, odd_id = lk$ontology_id[odd_id], lower_prefix = lk$ontology_id[lower_prefix],
    n_term_label_rows = nrow(tl), term_rows_used = nrow(lt),
    unlinked_terms = unique(lf0[lf0$relation == "unmapped", c("term_kind", "project_term")]),
    labelfile_rows = nrow(lf))
  say("vocabulary: %d links rows (%d accepted with an identifier; not accepted: %s), %d term-label rows, %d labels",
      nrow(lk), nrow(L1), if (length(st_excl)) paste(names(st_excl), st_excl, sep = " ", collapse = ", ") else "none", nrow(tl), length(labels))
  say("vocabulary: labels with an id: %s", paste(sub("_id$", "", idcols), stats$with_id, sep = " ", collapse = ", "))
  if (nrow(drift)) say("vocabulary: %d term-label row(s) replaced because variable_definitions.csv names another term (%s)", nrow(drift), paste(unique(drift$label), collapse = "; "))
  if (length(stats$lower_prefix)) say("vocabulary: identifier with a lower-case prefix, copied as it stands: %s", paste(unique(stats$lower_prefix), collapse = ", "))
  if (nrow(stats$unlinked_terms)) say("vocabulary: %d (kind, term) pair(s) of the table's labels have no accepted link", nrow(stats$unlinked_terms))
  if (extend) {
    t_old <- vocab_build(repo, labels, vardef, extra = extra, extend = FALSE, quiet = TRUE)$table
    stats$id_without_extension <- vapply(idcols, function(cn) sum(nzchar(t_old[[cn]])), 0L)
    stats$gained_by_extension  <- vapply(idcols, function(cn) sum(nzchar(tab[[cn]]) & !nzchar(t_old[[cn]])), 0L)
    stats$id_changed_by_extension <- vapply(idcols, function(cn) sum(nzchar(tab[[cn]]) & nzchar(t_old[[cn]]) & tab[[cn]] != t_old[[cn]]), 0L)
    say("vocabulary: labels with an id without / with the key extension: %s",
        paste0(sub("_id$", "", idcols), " ", stats$id_without_extension, "/", stats$with_id, collapse = ", "))
  }
  list(table = tab, labelfile = lf, stats = stats)
}
