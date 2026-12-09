# =============================================================================
# __compiled/datapoints.R  --  the one route: item columns -> data points -> species values
#
# Sourced by __compiled/build_compiled.R. No merge folder is read.
#
#   1. The map, __compiled/item_columns.csv: one row per included source column. It names the
#      registered item (or a repo path for a table that is not registered), the species column,
#      the value column, the trait label and unit, and optionally specimen and n columns. A
#      table whose species column is the item builder's identification (the table prints common
#      names, say) names the column with the name as printed in printed_col; both are kept. A
#      column or an R expression over the table's columns may be given for species_col,
#      value_col and n_col; a value computed by an expression is marked in `derived`.
#      `label` may contain {column} placeholders, filled from the row (e.g. the area name).
#      `value_type` is "number" (default), "text" (a category, served as words) or "interval"
#      (a value printed as an interval or a bound, "10–20", ">1000": served as printed, not as a
#      number, in a label whose other points may be numbers; owner, 3 December 2026).
#   2. Data points: one row per mapped source cell that holds a value -- as printed, never
#      averaged here. Written beside the table as datapoints.csv.gz (the provenance table).
#   3. Rules, applied to every data point in the same order (owner's rules):
#        taxon        resolve_species() (the house resolver; unresolved names are kept under
#                     the cleaned printed name, species_basis "unresolved"); a subspecies keeps its
#                     printed name for the subspecies rule of build_compiled.R (filed under its
#                     species by default; owner, 26 November 2026). species_accepted (in
#                     datapoints.csv.gz) is the name the table files the point under. Then the
#                     served name (build_compiled.R: aliases, one name per NCBI taxon) replaces
#                     the resolver's, kept as species_resolved.
#        species value  within a report (one item), its points for a species and trait are
#                     pooled first (numbers: the mean over source rows of the row means; text: its
#                     distinct values); across reports a number is the plain mean of the independent
#                     reports (owner, 25 November 2026: "mean of independent reports"; arithmetic
#                     mean everywhere, 26 November 2026). A text trait (value_type "text" in the map,
#                     e.g. diet or activity categories) is served as words: reports that agree give
#                     one value; reports that differ give all their values, sorted, "a; b", and
#                     Source_details says "the reports differ" ("the values differ" when the
#                     values come from one report) (owner, 26 November 2026).
#                     N_sources = number of reports.
#        roles        primary / secondary / both, per data point: from the map (a literal, or an
#                     expression over the row) or from __compiled/point_decisions.csv
#        point decisions  act on the points of their item, printed species and column (and printed
#                     value, if given); a filled trait limits a decision to that trait (step 27b:
#                     one value column of a long table, e.g. PanTHERIA's, feeds several traits)
#        which report counts  (owner, 26 November 2026 "Same animals, which report counts"; 3 December
#                     2026 "One report per team"; step 26) a row of _keys/source_relationships.csv
#                     adopted by a step (route_step) sets aside, in the cells its route_traits and
#                     route_species cover, the report it replaces: supersedes -> the later report
#                     counts; reprints / derives_from -> the earlier, primary report; extends_sample ->
#                     the more complete later report (proposed). The reports set aside stay data points
#                     (status superseded / reprinted / derived / extended; same_as names the report that
#                     counts and the pair) and Source_details names them. Other relationships: no step
#                     (separate traits are the map's labels; independent reports both count).
#                     Applied after the point decisions, before the same-data rule.
#        same data    (owner, 24-25 November 2026) a copy counts once:
#                     - a relay (secondary point that cites a work) whose cited work has a report
#                       here for the species and trait: the same value (within 0.5 %, or equal to one
#                       of its specimens) is "same_data"; a different value is
#                       "differs_from_cited_source" and is not served (as step 14);
#                     - relays of a work that has no report here form one report on its behalf
#                       when they agree; when they differ, each relaying item is its own report,
#                       named "<work> via <item> (relays differ)" (owner, 26 November 2026);
#                     - a secondary point with no cited work equal to another report (or one of its
#                       specimens) is "same_data"; one that differs from every other report is
#                       "differs_from_other_reports" and is not served (owner, 25 November 2026);
#                       with no report here, compilations that agree form one report, and
#                       compilations that differ each count, named "<item> (source not given;
#                       compilations differ)" (owner, 26 November 2026: their mean, marked).
#                     Text values are the same when their words are (case and spacing aside).
#                     A number and an interval are the same data when the number lies in the
#                     interval (within 0.5 % of its bounds); two intervals when they print alike.
#                     A species value from interval reports alone is the printed interval(s); with
#                     numbers from other reports, every report's value is listed, "a; b", and
#                     Source_details says "the reports differ" (owner, 3 December 2026).
#        not served   point decisions with serve = no (reason and evidence in the file)
#        hemispheres  (step 28) __compiled/laterality_known.csv names the source columns a source printed as 2 x one
#                     hemisphere (doubling by_source; none = an exception); the points carry it in `doubling`, and a
#                     dataset whose _keys/hemisphere_basis.csv row names the register takes its flags from them
#                     (step 29) doubling by_project: the map row's value column is this project's 2 x one side
#                     ("2 x one hemisphere (doubled by this project)")
#        derived traits  (step 28) __compiled/derived_traits.csv: a selection (rule first: per species the first
#                     member with a value) or a pooled trait (rule mean: the plain mean of the members' counted
#                     reports, each times its factor; one work counts once, rules R1 and R2); no new data points
#                     (step 29) also sums of parts (rule sum: per work, team, species or specimen; one_side double: a
#                     group with one of two sides gives 2 x that side, marked), products and ratios (rules product,
#                     ratio), fill-only labels (fill yes: the label's own values win) and doublings made here (member
#                     doubling by_project)
#      A report's value is the mean over its source rows of the row means (the hemispheres of one
#      specimen row are averaged first).
#   The rows returned carry the table's columns; build_compiled.R treats them like any other
#   rows (species display aliases, Hemispheres, subspecies rule, population verdict, keys).
# =============================================================================

## Numbers are written with 15 significant digits (the precision of a stored number), one at a time:
## a single data point is served as printed, a mean is not rounded.
dp_fmt <- function(x) vapply(x, function(v)
  if (is.na(v)) NA_character_ else format(v, scientific = FALSE, trim = TRUE, digits = 15), character(1))


DP_ROLES <- c("primary", "secondary", "both")
## Owner, 25 November 2026: a value of a compilation that names no source and differs from every other
## report of the species is not served.
DP_SERVE_UNCITED_DIFFERING <- FALSE
## Route features of step 27 (route track), each switched on by its own line; all off gives the step-26 route.
DP_CHAIN    <- "chain"   # copies of copies: "off"; "relay2" (a report formed by relays also stands for the relaying
                       # publications; step-26 proposal C-13); "chain" (also: a relay tested against the work it
                       # cites is a middle link, so a relay of that relay is tested against the same report)
DP_RELAYGRP <- FALSE   # relays that differ: relaying items that agree form one report per value (step-26 C-14)
DP_MULTI    <- "missing"   # a relay citing several works (cites "A + B"): "off" (one combined key, never tested);
                       # "missing" (same data when equal to a cited report or their mean; differs when every
                       # cited work has a report here; else it stands for the works with no report here); "drop"
                       # (as "missing", but not served when it differs from the cited reports here)
DP_MULTICHAIN <- TRUE # a relay naming several works whose named work is a middle link (DP_CHAIN "chain"): the
                       # link stands for the report it relays (wave 3; needs DP_CHAIN "chain" and DP_MULTI on)
DP_FALLBACK <- "cell"   # range midpoints and modes (value types midpoint, mode): "off" (they enter like numbers);
                       # "report" (set aside where the same report has a mean or single value); "cell" (set
                       # aside where any report of the species has one)
DP_PARTS    <- TRUE   # a table split into parts (map rows of one item reading several files): source rows are
                       # numbered across the parts, in the order of the paths, so point ids are unique and do not
                       # depend on where the table was cut
DP_FEATURE_DATASETS <- c("Life history", "Additional published datasets", "Endocranial volume", "Sensory performance")   # where DP_CHAIN, DP_RELAYGRP, DP_MULTI
                       # and DP_FALLBACK act (NULL: every dataset); Body keeps the step-26 rules (C-12 to C-14)
DP_VTYPES   <- c("number", "text", "interval", "midpoint", "mode")
dp_close <- function(a, b) abs(a - b) <= 0.005 * pmax(abs(a), abs(b)) + 1e-12   # same value: within 0.5 %
## An interval as printed -> its bounds (lo, hi): "10–20", "10-20", ">1000", ">=5", "≥5", "<0.1", "≤0.1".
## NA bounds when the text is not an interval (dp_points stops on such a value).
dp_interval <- function(s) {
  s <- gsub("[[:space:]]+", "", as.character(s)); s <- gsub("\u2212", "-", s, fixed = TRUE)
  num <- "([0-9]*\\.?[0-9]+(?:[eE][-+]?[0-9]+)?)"
  lo <- hi <- rep(NA_real_, length(s))
  r <- regmatches(s, regexec(paste0("^", num, "(?:\u2013|-)", num, "$"), s, perl = TRUE))
  for (i in which(lengths(r) == 3L)) { lo[i] <- as.numeric(r[[i]][2]); hi[i] <- as.numeric(r[[i]][3]) }
  r <- regmatches(s, regexec(paste0("^(>=|\u2265|>)", num, "$"), s, perl = TRUE))
  for (i in which(lengths(r) == 3L)) { lo[i] <- as.numeric(r[[i]][3]); hi[i] <- Inf }
  r <- regmatches(s, regexec(paste0("^(<=|\u2264|<)", num, "$"), s, perl = TRUE))
  for (i in which(lengths(r) == 3L)) { lo[i] <- -Inf; hi[i] <- as.numeric(r[[i]][3]) }
  cbind(lo = lo, hi = hi)
}
## a number lies in one of the printed intervals (within 0.5 % of a bound)
dp_inside <- function(v, s) {
  b <- dp_interval(s)
  any(v >= b[, "lo"] - 0.005 * abs(b[, "lo"]) - 1e-12 & v <= b[, "hi"] + 0.005 * abs(b[, "hi"]) + 1e-12, na.rm = TRUE)
}

dp_read_decisions <- function(repo) {
  f <- file.path(repo, "__compiled", "point_decisions.csv")
  if (!file.exists(f)) return(data.frame())
  d <- read.csv(f, colClasses = "character", check.names = FALSE, na.strings = character(0), encoding = "UTF-8")
  need <- c("item", "species_printed", "value_col", "value_printed", "role", "cites", "serve", "reason", "evidence", "decided_by", "date")
  miss <- setdiff(need, names(d))
  if (length(miss)) stop("__compiled/point_decisions.csv lacks column(s): ", paste(miss, collapse = ", "), call. = FALSE)
  if (!"trait" %in% names(d)) d$trait <- ""   # optional (step 27b): empty = every trait of the points
  d
}

## Per-point decisions, then the same-data rule for every species and trait.
## Owner's rules (24-26 November 2026). Within one report (one item) the points of a species are pooled
## first: numbers by the mean over source rows of the row means, text by its distinct values. Then:
##   - a relay whose cited work has a report here: same value (within 0.5 %, or equal to one of its rows) is
##     "same_data"; a different value is "differs_from_cited_source", not served;
##   - relays of a work with no report here: if the relaying items agree, one report on the work's behalf;
##     if they differ, each relaying item is its own report, named "<work> via <item> (relays differ)";
##   - a point with no stated source equal to a report here is "same_data"; one that differs from every
##     report is "differs_from_other_reports", not served; with no report here, the items that give such
##     values form one report if they agree, else each item is its own report, named
##     "<item> (source not given; compilations differ)" (owner, 26 November 2026: their mean, marked).
## Text values agree when they are the same words (case and spacing aside).
dp_rules <- function(p, dec, rel = NULL) {
  ## point decisions (speed, step 27: the points are indexed once by item, printed species and column, and
  ## the columns are changed as plain vectors; the decisions act in file order, a later row over an earlier one)
  if (nrow(dec)) {
    role <- p$role; cites <- p$cites; status <- p$status
    pidx <- split(seq_len(nrow(p)), paste(p$item, p$species_printed, p$value_col, sep = "\r"))
    for (i in seq_len(nrow(dec))) {
      x <- dec[i, ]
      cand <- pidx[[paste(x$item, x$species_printed, x$value_col, sep = "\r")]]
      sel <- if (is.null(cand)) integer(0) else if (nzchar(x$value_printed)) cand[p$value_printed[cand] == x$value_printed] else cand
      if (nzchar(x$trait)) sel <- sel[p$trait[sel] == x$trait]
      if (!length(sel)) stop("__compiled/point_decisions.csv row ", i + 1L, " (", x$item, ", ", x$species_printed,
                             if (nzchar(x$trait)) paste0(", ", x$trait) else "", ") matches no data point", call. = FALSE)
      if (nzchar(x$role)) role[sel] <- x$role
      if (nzchar(x$cites)) cites[sel] <- x$cites
      if (tolower(x$serve) %in% c("no", "false")) status[sel] <- paste0("not_served: ", x$reason)
    }
    p$role <- role; p$cites <- cites; p$status <- status
  }
  p <- dp_relationships(p, rel)   # which report counts (_keys/source_relationships.csv; step 26)
  norm <- function(v) tolower(gsub("[[:space:]]+", " ", trimws(v)))
  key <- paste(p$species, p$trait, sep = "\r")
  ## A species and trait served by one item, with no relay and one kind of role, needs no comparison:
  ## its points are one report (the item; "(source not given)" for a compilation). Done for all such
  ## keys at once; the loop below handles the rest.
  sv <- p$status == "served"; prim0 <- p$role %in% c("primary", "both"); rel0 <- !prim0 & nzchar(p$cites)
  ks <- key[sv]
  one_item <- tapply(p$item[sv], ks, function(v) length(unique(v)) == 1L)
  no_rel   <- tapply(rel0[sv], ks, function(v) !any(v))
  one_kind <- tapply(prim0[sv], ks, function(v) all(v) || !any(v))
  easy <- names(one_item)[one_item & no_rel & one_kind]
  e <- sv & key %in% easy
  p$report[e] <- ifelse(prim0[e], p$item[e], paste(p$item[e], "(source not given)"))
  groups <- split(seq_len(nrow(p)), key)
  groups <- groups[!names(groups) %in% easy]
  ## the loop works on plain vectors (speed, step 27); written back into p after the loop
  P_item <- p$item; P_cites <- p$cites; P_role <- p$role; P_vt <- p$value_type; P_vp <- p$value_printed
  P_v <- p$value; P_sr <- p$source_row; P_pub <- p$source_publication; P_ds <- p$dataset
  st <- p$status; rp <- p$report; sa <- p$same_as
  for (k in names(groups)) {
    ix <- groups[[k]]; ix <- ix[st[ix] == "served"]; if (!length(ix)) next
    ## the step-27 features act in the datasets DP_FEATURE_DATASETS names (NULL: every dataset)
    fx <- is.null(DP_FEATURE_DATASETS) || P_ds[ix[1]] %in% DP_FEATURE_DATASETS
    m_chain <- if (fx) DP_CHAIN else "off"; m_multi <- if (fx) DP_MULTI else "off"; m_grp <- fx && DP_RELAYGRP
    m_mch <- fx && DP_MULTICHAIN && m_chain == "chain" && m_multi != "off"
    qi <- P_item[ix]; qc <- P_cites[ix]; qr <- P_role[ix]; qt <- P_vt[ix]; qp <- P_vp[ix]; qv <- P_v[ix]; qs <- P_sr[ix]; qb <- P_pub[ix]
    text <- identical(qt[1], "text"); is_int <- qt == "interval"
    if (!any(is_int)) {
      same <- function(v, w) if (text) any(norm(v) == norm(w)) else any(dp_close(v, w))
      same_j <- function(jj, w) same(if (text) qp[jj] else qv[jj], w)
      ## the value(s) a set of points of one item gives: text -> distinct values; numbers -> the report
      ## mean followed by its row means (a copy may equal the mean or one of the rows)
      ival <- function(j) if (text) sort(unique(norm(qp[j]))) else {
        rv <- tapply(qv[j], qs[j], mean); c(mean(rv), unname(rv)) }
      agree <- function(vals) if (text) length(unique(vapply(vals, paste, "", collapse = "\r"))) == 1L else
        all(dp_close(vapply(vals, `[`, 0, 1), vals[[1]][1]))
      pool <- function(vals) unique(unlist(vals))
    } else {
      ## a key with interval points (owner, 3 December 2026): a report's values are its numbers (mean,
      ## then row means) and its printed intervals; a number is the same as an interval it lies in
      ival <- function(j) { jn <- j[!is_int[j]]; ji <- j[is_int[j]]
        list(num = if (length(jn)) { rv <- tapply(qv[jn], qs[jn], mean); c(mean(rv), unname(rv)) } else numeric(0),
             int = sort(unique(norm(qp[ji])))) }
      same_j <- function(jj, w) if (is_int[jj]) {
          s <- norm(qp[jj]); s %in% w$int || (length(w$num) > 0L && any(vapply(w$num, dp_inside, TRUE, s = s)))
        } else (length(w$num) > 0L && any(dp_close(qv[jj], w$num))) || (length(w$int) > 0L && dp_inside(qv[jj], w$int))
      agree <- function(vals) {
        ints <- vapply(vals, function(x) paste(x$int, collapse = "\r"), ""); nums <- lapply(vals, `[[`, "num")
        has <- lengths(nums) > 0L
        length(unique(ints)) == 1L && (all(!has) || (all(has) && all(dp_close(vapply(nums, `[`, 0, 1), nums[[1]][1]))))
      }
      pool <- function(vals) list(num = unique(unlist(lapply(vals, `[[`, "num"))), int = sort(unique(unlist(lapply(vals, `[[`, "int")))))
    }
    prim <- qr %in% c("primary", "both"); rel <- !prim & nzchar(qc); unc <- !prim & !nzchar(qc)
    reps <- list()
    for (it in unique(qi[prim])) {
      j <- which(prim & qi == it)
      reps[[it]] <- list(vals = ival(j), origin = c(it, qb[j[1]]))
      rp[ix[j]] <- it
    }
    ## relays of a work with no report here: one report on its behalf when the relaying items agree, else
    ## one per item ("relays differ"; with DP_RELAYGRP one per group of agreeing items). With DP_CHAIN the
    ## report also stands for the relaying publications (a copy of the relay is then tested against it).
    rel_report <- function(cw, j, label = cw) {
      its <- unique(qi[j]); iv <- lapply(its, function(it) ival(j[qi[j] == it]))
      if (agree(iv)) {
        reps[[label]] <<- list(vals = pool(iv), origin = unique(c(label, cw, if (m_chain != "off") unique(qb[j]))))
        rp[ix[j]] <<- label
      } else if (m_grp) {
        grp <- integer(length(its)); g <- 0L
        for (n in seq_along(its)) if (!grp[n]) { g <- g + 1L
          for (m in n:length(its)) if (!grp[m] && agree(list(iv[[n]], iv[[m]]))) grp[m] <- g }
        for (G in seq_len(g)) {
          gi <- which(grp == G); jn <- j[qi[j] %in% its[gi]]
          nm <- paste0(label, " via ", paste(its[gi], collapse = " + "), " (relays differ)")
          reps[[nm]] <<- list(vals = pool(iv[gi]), origin = unique(c(nm, cw, if (m_chain != "off") unique(qb[jn]))))
          rp[ix[jn]] <<- nm
        }
      } else for (n in seq_along(its)) {
        nm <- paste0(label, " via ", its[n], " (relays differ)"); jn <- j[qi[j] == its[n]]
        reps[[nm]] <<- list(vals = iv[[n]], origin = unique(c(nm, cw, if (m_chain != "off") unique(qb[jn]))))
        rp[ix[jn]] <<- nm
      }
    }
    hit_of <- function(w) { h <- Filter(function(nm) w %in% reps[[nm]]$origin, names(reps)); if (length(h)) h[1] else "" }
    cws <- unique(qc[rel])
    ## the order of the cited works (step 27): a relay naming several works ("A + B"; DP_MULTI) after the works
    ## it names; a work whose relays include a publication that other relays cite before that publication
    ## (DP_CHAIN), so the copy of a copy finds what its source counted for
    if (length(cws) > 1L && (m_chain != "off" || m_multi != "off")) {
      multi <- m_multi != "off" & grepl(" + ", cws, fixed = TRUE); cws <- c(cws[!multi], cws[multi])
      cws <- dp_chain_order(cws, lapply(cws, function(cw) unique(qb[rel & qc == cw])), m_chain, m_multi, m_mch)
    }
    mids <- list()
    for (cw in cws) {
      j <- which(rel & qc == cw)
      hit <- hit_of(cw)
      if (nzchar(hit)) {
        for (jj in j) if (same_j(jj, reps[[hit]]$vals)) { st[ix[jj]] <- "same_data"; sa[ix[jj]] <- hit }
                      else st[ix[jj]] <- "differs_from_cited_source"
        ## the relaying publications become middle links (DP_CHAIN "chain"): a relay that cites one of them
        ## is tested against the report it relays (a copy of a copy)
        if (m_chain == "chain") for (sp in unique(qb[j])) if (!sp %in% names(mids)) {
          jm <- j[qb[j] == sp]
          mids[[sp]] <- list(vals = ival(jm), root = hit, ok = any(st[ix[jm]] == "same_data"))
        }
      } else if (m_chain == "chain" && cw %in% names(mids)) {
        mi <- mids[[cw]]
        for (jj in j) {
          if (same_j(jj, reps[[mi$root]]$vals) || (mi$ok && same_j(jj, mi$vals))) {
            st[ix[jj]] <- "same_data"; sa[ix[jj]] <- paste0(mi$root, " (via ", cw, ")")
          } else {
            st[ix[jj]] <- "differs_from_cited_source"
            sa[ix[jj]] <- if (same_j(jj, mi$vals)) paste0("copies ", cw, ", which differs from ", mi$root)
                          else paste0("differs from ", cw, " (a relay of ", mi$root, ")")
          }
        }
      } else if (m_multi != "off" && grepl(" + ", cw, fixed = TRUE)) {
        ## a relay naming several works: tested against each work that has a report here (never against the
        ## relaying publication itself); also against their mean when every named work has one
        ws <- strsplit(cw, " + ", fixed = TRUE)[[1]]; own <- unique(qb[j])
        hw <- vapply(ws, function(w) if (w %in% own) "" else hit_of(w), "")
        ## DP_MULTICHAIN (wave 3): a named work with no report here that is a middle link (its own points in this cell
        ## relay a work that has a report) stands for the report it relays, as a single-work relay of it would
        mw <- if (m_mch) !(ws %in% own) & !nzchar(hw) & ws %in% names(mids) else rep(FALSE, length(ws))
        if (any(mw)) hw[mw] <- vapply(ws[mw], function(w) mids[[w]]$root, "")
        if (!any(nzchar(hw))) rel_report(cw, j)
        else {
          hn <- unique(hw[nzchar(hw)]); cand <- lapply(hn, function(nm) reps[[nm]]$vals); cn <- hn
          if (!any(mw)) {
            if (all(nzchar(hw)) && length(hn) > 1L && !text && !any(is_int)) {
              cand <- c(cand, list(mean(vapply(cand, `[`, 0, 1)))); cn <- c(cn, paste(hn, collapse = "; ")) }
          } else {
            ## a middle link that was the same data as its report also offers its own value(s); the mean of the named
            ## works (a report's mean, a middle link's own value) when every one is a report or such a middle link
            okm <- vapply(ws, function(w) w %in% names(mids) && mids[[w]]$ok, TRUE)
            for (i in which(mw & okm)) { cand <- c(cand, list(mids[[ws[i]]]$vals)); cn <- c(cn, paste0(hw[i], " (via ", ws[i], ")")) }
            if (all(nzchar(hw) & (!mw | okm)) && length(ws) > 1L && !text && !any(is_int)) {
              v1 <- vapply(seq_along(ws), function(i) if (mw[i]) mids[[ws[i]]]$vals[1] else reps[[hw[i]]]$vals[1], 0)
              cand <- c(cand, list(mean(v1))); cn <- c(cn, paste0(paste(unique(hw), collapse = "; "), " (mean of ", cw, ")")) }
          }
          left <- integer(0)
          for (jj in j) {
            m1 <- which(vapply(cand, function(w) same_j(jj, w), TRUE))
            if (length(m1)) { st[ix[jj]] <- "same_data"; sa[ix[jj]] <- cn[m1[1]] }
            else if (all(nzchar(hw)) || m_multi == "drop") {
              st[ix[jj]] <- "differs_from_cited_source"
              if (any(mw)) sa[ix[jj]] <- paste0("differs from ", paste(ws[mw], collapse = " + "), " (relays of ", paste(unique(hw[mw]), collapse = "; "), ")")
            } else left <- c(left, jj)
          }
          if (m_chain == "chain") for (sp in own) if (!sp %in% names(mids)) {
            jm <- setdiff(j[qb[j] == sp], left)
            if (length(jm)) mids[[sp]] <- list(vals = ival(jm), root = hn[1], ok = any(st[ix[jm]] == "same_data"))
          }
          ## DP_MULTI "missing": a relay that differs from the cited works here stands for the works not here
          if (length(left)) {
            rk <- paste(ws[!nzchar(hw)], collapse = " + "); h2 <- if (all(ws[!nzchar(hw)] %in% own)) "" else hit_of(rk)
            if (nzchar(h2)) for (jj in left) {
              if (same_j(jj, reps[[h2]]$vals)) { st[ix[jj]] <- "same_data"; sa[ix[jj]] <- h2 }
              else st[ix[jj]] <- "differs_from_cited_source"
            } else rel_report(rk, left, label = paste0(rk, " (cites ", cw, ")"))
          }
        }
      } else rel_report(cw, j)
    }
    left <- integer(0)
    for (jj in which(unc)) {
      hit <- Filter(function(nm) same_j(jj, reps[[nm]]$vals), names(reps))
      if (length(hit)) { st[ix[jj]] <- "same_data"; sa[ix[jj]] <- paste(hit, collapse = "; ") }
      else left <- c(left, jj)
    }
    if (length(left)) {
      if (length(reps) && !DP_SERVE_UNCITED_DIFFERING) { st[ix[left]] <- "differs_from_other_reports"; next }
      if (length(reps)) { rp[ix[left]] <- paste(qi[left], "(source not given)"); next }
      its <- sort(unique(qi[left])); iv <- lapply(its, function(it) ival(left[qi[left] == it]))
      if (agree(iv)) rp[ix[left]] <- paste(paste(its, collapse = " + "), "(source not given)")
      else for (n in seq_along(its)) {
        jn <- left[qi[left] == its[n]]
        rp[ix[jn]] <- paste(its[n], "(source not given; compilations differ)")
      }
    }
  }
  p$status <- st; p$report <- rp; p$same_as <- sa
  ## range midpoints and modes (value types midpoint, mode; owner, step list item 1: "they enter a species
  ## value only when no mean or single value exists for it"; DP_FALLBACK, step 27). "report": set aside where
  ## the same report has a served mean or single value for the species and trait; "cell": where any report has.
  if (DP_FALLBACK != "off") {
    fb <- p$value_type %in% c("midpoint", "mode") & (is.null(DP_FEATURE_DATASETS) | p$dataset %in% DP_FEATURE_DATASETS)
    if (any(fb)) {
      sv <- p$status == "served"; g <- if (DP_FALLBACK == "report") paste(key, p$report, sep = "\r") else key
      single <- unique(g[sv & p$value_type == "number"])
      aside <- fb & sv & g %in% single
      p$status[aside] <- ifelse(p$value_type[aside] == "midpoint", "midpoint_not_used", "mode_not_used")
      p$same_as[aside] <- ifelse(DP_FALLBACK == "report", "a mean or single value in the same report",
                                 "a mean or single value in a report of the species")
    }
  }
  p
}

## The order in which the cited works of one species and trait are taken (DP_CHAIN, DP_MULTI; step 27): a work
## whose relays here include a publication that other relays cite comes before that publication (the copy of a
## copy finds the report its source counted for); a relay naming several works comes after the works it names
## (other than its own publication), and with DP_MULTICHAIN after the works whose relays include one of its named works.
## pubs[[i]]: the publications of the relays of cws[i]. A cycle keeps the order.
dp_chain_order <- function(cws, pubs, chain = DP_CHAIN, multi = DP_MULTI, mch = FALSE) {
  n <- length(cws); idx <- seq_len(n)
  works <- lapply(cws, function(cw) if (multi != "off" && grepl(" + ", cw, fixed = TRUE)) strsplit(cw, " + ", fixed = TRUE)[[1]] else character(0))
  before <- lapply(idx, function(b) unique(c(
    if (chain != "off") which(vapply(pubs, function(pp) cws[b] %in% pp, TRUE) & idx != b),
    which(cws %in% setdiff(works[[b]], pubs[[b]]) & idx != b),
    ## DP_MULTICHAIN: a relay naming several works comes after the works whose relays include one of its named works
    if (mch && length(works[[b]])) which(vapply(pubs, function(pp) any(setdiff(works[[b]], pubs[[b]]) %in% pp), TRUE) & idx != b))))
  done <- logical(n); out <- integer(0)
  repeat {
    ready <- which(!done & vapply(before, function(a) all(done[a]), TRUE))
    if (!length(ready)) { out <- c(out, which(!done)); break }
    out <- c(out, ready); done[ready] <- TRUE
    if (all(done)) break
  }
  cws[out]
}

## Which report counts (owner, 26 November 2026, "Same animals, which report counts"; 3 December 2026,
## "One report per team"; step 26): the relationship two papers declare, from _keys/source_relationships.csv.
##   supersedes      -> the later report supplies the value; the earlier one is "superseded"
##   reprints        -> the earlier, primary report counts; the copy is "reprinted"
##   derives_from    -> the primary report counts; the recalculation is "derived"
##   extends_sample  -> the more complete later report counts (proposed); the earlier one is "extended"
##   same_specimens_different_method, redefines_structure -> separate traits (the map's labels); no step here
##   independent_remeasurement, unrelated_overlap, direction "none" or "split" -> both count; no step here
## A row acts when its status is drafted or confirmed (drafted rows are used now), its direction is
## "<winner> over <loser>" naming its two papers, route_traits lists the trait labels it covers (its scope
## made exact, ";"-separated) and, with DP_REL_ADOPTED = "step", route_step names the step that adopted it
## (every step lists the rows it used). route_species (";"-separated served names), when filled, limits it.
## A paper is matched to data points by the map's source_publication, and to relays by their cites.
DP_REL_STATUS <- c(supersedes = "superseded", reprints = "reprinted", derives_from = "derived",
                   extends_sample = "extended")
DP_REL_ADOPTED <- "step"   # "step": rows with route_step; "all": every row with route_traits
dp_read_relationships <- function(repo) {
  f <- file.path(repo, "_keys", "source_relationships.csv")
  if (!file.exists(f)) return(NULL)
  r <- read.csv(f, colClasses = "character", check.names = FALSE, na.strings = character(0), encoding = "UTF-8")
  for (cl in c("route_traits", "route_species", "route_step")) if (!cl %in% names(r)) r[[cl]] <- ""
  use <- r$relationship %in% names(DP_REL_STATUS) & r$status %in% c("drafted", "confirmed") &
         nzchar(trimws(r$route_traits)) & (DP_REL_ADOPTED == "all" | nzchar(trimws(r$route_step)))
  r <- r[use, , drop = FALSE]
  if (!nrow(r)) return(NULL)
  w <- sub("^([^ ]+) over .*$", "\\1", r$direction)
  l <- ifelse(w == r$paper_a, r$paper_b, r$paper_a)
  ok <- grepl("^[^ ]+ over [^ ]+", r$direction) & (w == r$paper_a | w == r$paper_b) &
        startsWith(sub("^[^ ]+ over ", "", r$direction), l)
  if (any(!ok)) stop("_keys/source_relationships.csv: a row the route uses needs direction \"<winner> over <loser>\" ",
                     "naming its two papers: ", paste(r$pair_id[!ok], collapse = ", "), call. = FALSE)
  data.frame(pair_id = r$pair_id, winner = w, loser = l, kind = unname(DP_REL_STATUS[r$relationship]),
             traits = r$route_traits, species = r$route_species, stringsAsFactors = FALSE)
}
## Set aside the reports a relationship replaces, in the cells (species x trait) its scope covers where the
## winner offers the cell (a point of its own, or a relay that cites it). Every row is read against the
## points served after the point decisions. The loser's points (and relays that cite the loser) get the
## row's status; same_as names the report that counts and the pair. A point the map already declares a
## relay of the winner (cites = winner) is left to the same-data rule. Two rows that make each paper win
## in one cell, or a cell left with no served point, stop the build.
dp_relationships <- function(p, rel) {
  if (is.null(rel) || !nrow(rel)) return(p)
  key <- paste(p$species, p$trait, sep = "\r"); sv <- p$status == "served"
  splt <- function(s) { v <- trimws(strsplit(s, ";", fixed = TRUE)[[1]]); v[nzchar(v)] }
  hits <- list()
  for (i in seq_len(nrow(rel))) {
    x <- rel[i, ]; spp <- splt(x$species)
    insc <- sv & p$trait %in% splt(x$traits) & (!length(spp) | p$species %in% spp)
    if (!any(insc)) next
    kw <- unique(key[insc & (p$source_publication == x$winner | p$cites == x$winner)])
    lo <- insc & key %in% kw & ((p$source_publication == x$loser & p$cites != x$winner) |
                                (p$cites == x$loser & p$source_publication != x$winner))
    if (any(lo)) hits[[length(hits) + 1L]] <- data.frame(ix = which(lo), key = key[lo], pair = x$pair_id,
      kind = x$kind, winner = x$winner, loser = x$loser, stringsAsFactors = FALSE)
  }
  if (!length(hits)) return(p)
  h <- do.call(rbind, hits)
  wl <- unique(h[, c("key", "winner", "loser", "pair")])
  cy <- merge(wl, wl, by.x = c("key", "winner", "loser"), by.y = c("key", "loser", "winner"))
  if (nrow(cy)) stop("_keys/source_relationships.csv: rows ", paste(unique(c(cy$pair.x, cy$pair.y)), collapse = ", "),
                     " make each paper win over the other for ", sub("\r", " / ", cy$key[1]), call. = FALSE)
  h <- h[order(h$ix, match(h$kind, DP_REL_STATUS), h$pair), ]
  for (ix in unique(h$ix)) {
    g <- h[h$ix == ix, ]
    p$status[ix] <- g$kind[1]
    p$same_as[ix] <- paste(unique(paste0(g$winner, " [", g$pair, "]")), collapse = "; ")
  }
  gone <- setdiff(unique(key[sv]), unique(key[p$status == "served"]))
  if (length(gone)) stop("_keys/source_relationships.csv sets aside every report of ",
                         sub("\r", " / ", sort(gone)[1]), call. = FALSE)
  p
}

dp_read_map <- function(repo) {
  m <- read.csv(file.path(repo, "__compiled", "item_columns.csv"), colClasses = "character",
                check.names = FALSE, na.strings = character(0), encoding = "UTF-8")
  need <- c("item", "path", "source_publication", "team", "dataset", "species_col", "printed_col", "filter",
            "value_col", "label", "unit", "role", "cites", "hemisphere", "specimen_col", "n_col", "derived", "note")
  miss <- setdiff(need, names(m))
  if (length(miss)) stop("__compiled/item_columns.csv lacks column(s): ", paste(miss, collapse = ", "), call. = FALSE)
  ## value_type: "number" (default) or "text" (categories, served as words; owner, 26 November 2026)
  if (!"value_type" %in% names(m)) m$value_type <- ""
  m$value_type[!nzchar(m$value_type)] <- "number"
  ## a value_type that is not one of the words is an R expression over the table's columns giving one of them
  ## per row (e.g. midpoint for a range, mode for a mode; step 27)
  bad <- !m$value_type %in% DP_VTYPES & !grepl("[(]", m$value_type)
  if (any(bad))
    stop("__compiled/item_columns.csv: value_type must be number, text, interval, midpoint, mode or an expression: ", paste(unique(m$value_type[bad]), collapse = ", "), call. = FALSE)
  ## cell_col (optional; step 27): a column or expression naming the printed cell a row belongs to; rows of one
  ## item with the same cell and trait are one data point (a cell printed with several references)
  if (!"cell_col" %in% names(m)) m$cell_col <- ""
  m
}

dp_read_source <- function(repo, m, enc_of) {
  rd_tsv <- function(p) read.delim(p, colClasses = "character", check.names = FALSE,
                                   na.strings = character(0), encoding = "UTF-8")
  if (nzchar(m$path)) {
    p <- file.path(repo, m$path)
    if (!file.exists(p)) stop("item_columns.csv: missing source file ", m$path, call. = FALSE)
    if (grepl("\\.tsv$", p)) return(rd_tsv(p))
    return(read.csv(p, colClasses = "character", check.names = FALSE, na.strings = character(0), encoding = "UTF-8"))
  }
  enc <- unname(enc_of[m$item])
  if (length(enc) != 1L || is.na(enc) || !nzchar(enc))
    stop("item_columns.csv: item not in __ReadMe.xlsx: ", m$item, call. = FALSE)
  p <- file.path(repo, "__Public", "comparative-data", paste0(sub("\\.tsv$", "", enc), ".tsv"))
  if (!file.exists(p)) stop("item_columns.csv: public TSV missing for ", m$item, ": ", p, call. = FALSE)
  rd_tsv(p)
}

## A column name, else an R expression over the table's columns (typed: numbers as numbers).
dp_eval <- function(spec, d, typed, what, item) {
  if (spec %in% names(d)) return(d[[spec]])
  tryCatch(eval(parse(text = spec), envir = typed), error = function(e)
    stop(item, ": ", what, " is neither a column nor a valid expression: ", spec, "\n  ",
         conditionMessage(e), call. = FALSE))
}

dp_points <- function(repo, rename = identity) {
  map <- dp_read_map(repo)
  reg <- suppressWarnings(readxl::read_excel(file.path(repo, "__ReadMe.xlsx"), sheet = 1))
  enc_of <- setNames(as.character(reg[["Item encoded"]]), as.character(reg[["Item name"]]))
  cache <- list(); tcache <- list(); out <- vector("list", nrow(map))
  ## parts of one table (DP_PARTS): the files of an item, in path order, and the rows before each
  off <- list()
  if (DP_PARTS) {
    ip <- unique(map[nzchar(map$path), c("item", "path")])
    for (it in unique(ip$item[duplicated(ip$item)])) {
      ps <- sort(unique(ip$path[ip$item == it]), method = "radix"); n0 <- 0L
      for (pp in ps) {
        if (is.null(cache[[pp]])) cache[[pp]] <- dp_read_source(repo, map[match(pp, map$path), ], enc_of)
        off[[pp]] <- n0; n0 <- n0 + nrow(cache[[pp]])
      }
    }
  }
  for (i in seq_len(nrow(map))) {
    m <- map[i, ]
    key <- if (nzchar(m$path)) m$path else m$item
    if (is.null(cache[[key]])) cache[[key]] <- dp_read_source(repo, m, enc_of)
    d <- cache[[key]]
    if (is.null(tcache[[key]])) tcache[[key]] <- utils::type.convert(d, as.is = TRUE, na.strings = c("", "NA"))
    typed <- tcache[[key]]
    row <- seq_len(nrow(d)) + (if (is.null(off[[key]])) 0L else off[[key]])
    if (nzchar(m$filter)) {
      keep <- dp_eval(m$filter, d, typed, "filter", m$item); keep <- !is.na(keep) & keep
      d <- d[keep, , drop = FALSE]; typed <- typed[keep, , drop = FALSE]; row <- row[keep]
    }
    sp <- trimws(as.character(dp_eval(m$species_col, d, typed, "species_col", m$item)))
    pr <- if (nzchar(m$printed_col)) trimws(as.character(dp_eval(m$printed_col, d, typed, "printed_col", m$item))) else sp
    v  <- dp_eval(m$value_col, d, typed, "value_col", m$item)
    vtxt <- trimws(as.character(v)); vtxt[is.na(v) | is.nan(suppressWarnings(as.numeric(v)))] <- NA
    vtxt[vtxt %in% c("", "NA", "NaN", "na", "n/a", "N/A")] <- NA
    n <- if (nzchar(m$n_col)) as.character(dp_eval(m$n_col, d, typed, "n_col", m$item)) else rep(NA_character_, nrow(d))
    spec <- if (nzchar(m$specimen_col)) as.character(dp_eval(m$specimen_col, d, typed, "specimen_col", m$item)) else rep("", nrow(d))
    role <- if (m$role %in% DP_ROLES) rep(m$role, nrow(d)) else as.character(dp_eval(m$role, d, typed, "role", m$item))
    if (any(!role %in% DP_ROLES)) stop(m$item, ": role must be primary, secondary or both: ", paste(unique(role[!role %in% DP_ROLES]), collapse = ", "), call. = FALSE)
    cites <- if (!nzchar(m$cites)) rep("", nrow(d)) else if (m$cites %in% names(d) || grepl("[(\\[]", m$cites))
      as.character(dp_eval(m$cites, d, typed, "cites", m$item)) else rep(m$cites, nrow(d))
    cites[is.na(cites)] <- ""
    vt <- if (m$value_type %in% DP_VTYPES) rep(m$value_type, nrow(d)) else as.character(dp_eval(m$value_type, d, typed, "value_type", m$item))
    if (any(!vt %in% DP_VTYPES)) stop(m$item, ": value_type gives ", paste(unique(vt[!vt %in% DP_VTYPES]), collapse = ", "), call. = FALSE)
    cell <- if (nzchar(m$cell_col)) as.character(dp_eval(m$cell_col, d, typed, "cell_col", m$item)) else rep("", nrow(d))
    labs <- rep(m$label, nrow(d))
    for (ph in regmatches(m$label, gregexpr("\\{[^}]+\\}", m$label))[[1]]) {
      col <- substr(ph, 2, nchar(ph) - 1)
      if (!col %in% names(d)) stop(m$item, ": label placeholder names no column: ", ph, call. = FALSE)
      labs <- mapply(function(l, x) sub(ph, x, l, fixed = TRUE), labs, trimws(d[[col]]), USE.NAMES = FALSE)
    }
    ok <- !is.na(vtxt) & nzchar(sp) & !sp %in% c("NA", "")
    if (!any(ok)) { message("  (no values) ", m$item, " / ", m$value_col); next }
    if (any(ok & vt == "interval")) {
      bad <- ok & vt == "interval" & is.na(dp_interval(vtxt)[, "lo"])
      if (any(bad)) stop(m$item, ": value_type interval, but not an interval: ", vtxt[bad][1], call. = FALSE)
    }
    out[[i]] <- data.frame(
      item = m$item, team = m$team, dataset = m$dataset, source_publication = m$source_publication,
      source_row = row[ok], value_col = m$value_col, trait = labs[ok], unit = m$unit,
      species_printed = pr[ok], species_named = sp[ok], value_printed = vtxt[ok],
      value = { vv <- suppressWarnings(as.numeric(vtxt[ok])); vv[vt[ok] %in% c("text", "interval")] <- NA_real_; vv }, n = n[ok], specimen = spec[ok], hemisphere = m$hemisphere,
      role = role[ok], cites = cites[ok], derived = m$derived, value_type = vt[ok], cell = cell[ok], stringsAsFactors = FALSE)
  }
  p <- do.call(rbind, out)
  if (is.null(p) || !nrow(p)) stop("item_columns.csv produced no data points", call. = FALSE)
  ## one printed cell, several rows (cell_col): one data point citing every work named ("A + B", sorted)
  if (any(nzchar(p$cell))) {
    g <- ifelse(nzchar(p$cell), paste(p$item, p$cell, p$trait, sep = "\r"), paste0("\r", seq_len(nrow(p))))
    dup <- duplicated(g) | duplicated(g, fromLast = TRUE)
    if (any(dup)) {
      bad <- tapply(p$value_printed[dup], g[dup], function(v) length(unique(v)) > 1L)
      if (any(bad)) stop("cell_col: the rows of one cell print different values: ", sub("\r.*$", "", names(bad)[bad][1]), call. = FALSE)
      cj <- tapply(p$cites[dup], g[dup], function(v) paste(sort(unique(v[nzchar(v)]), method = "radix"), collapse = " + "))
      first <- !duplicated(g); p$cites[dup & first] <- unname(cj[g[dup & first]]); p <- p[first, , drop = FALSE]
    }
  }
  rs <- resolve_species(p$species_named, source_publication = p$source_publication)
  ## A subspecies keeps its printed name here, so that the subspecies rule of build_compiled.R
  ## (_keys/species_pooling.csv; owner, step 5) files it under its species and fills the Subspecies
  ## column, as for every other row of the table. The resolver alone would drop the subspecies.
  sub <- rs$species_basis == "subspecies_assign"
  p$species <- ifelse(sub, species_normalise(p$species_named), rs$accepted_name); p$species_basis <- rs$species_basis
  p$species_accepted <- rs$accepted_name   # the species a subspecies is filed under (build_compiled.R)
  ## The name each species is served under (build_compiled.R: the aliases, then one name per NCBI
  ## taxon), applied before the rules, so reports of one species under two names are compared as one
  ## species. species_resolved keeps the resolver's name.
  p$species_resolved <- p$species
  p$species <- rename(p$species); p$species_accepted <- rename(p$species_accepted)
  p$point_id <- paste(p$item, ifelse(nzchar(p$cell), p$cell, p$source_row), p$trait, sep = " # ")
  p$point_id <- ifelse(nzchar(p$hemisphere), paste(p$point_id, p$hemisphere, sep = " # "), p$point_id)
  if (anyDuplicated(p$point_id)) stop("duplicate data point id: ", p$point_id[anyDuplicated(p$point_id)], call. = FALSE)
  p$status <- "served"; p$report <- ""; p$same_as <- ""
  p <- dp_laterality(p, dp_read_laterality(repo))   # hemispheres (step 28): `doubling`, only with register rows
  p <- dp_rules(p, dp_read_decisions(repo), dp_read_relationships(repo))
  p[, c("point_id", "item", "source_publication", "team", "dataset", "source_row", "value_col", "trait", "unit",
        "species_printed", "species_named", "species_resolved", "species", "species_basis", "species_accepted", "value_printed", "value",
        "value_type", "n", "specimen", "hemisphere", "role", "cites", "derived", "status", "report", "same_as",
        if (any(nzchar(p$cell))) "cell", if ("doubling" %in% names(p)) "doubling")]
}

## One row per species and trait, in the table's columns: the mean of the reports (numbers); for text,
## the one value the reports agree on, or every distinct value, listed (owner, 26 November 2026).
dp_species_values <- function(p) {
  s <- p[p$status == "served", , drop = FALSE]
  num <- s$value_type %in% c("number", "midpoint", "mode")
  if (anyNA(s$value[num])) stop("a served data point has a value that is not a number: ",
                                s$point_id[num & is.na(s$value)][1], call. = FALSE)
  key <- paste(s$species, s$trait, sep = "\r")
  ## a species and trait with one data point is served as that point (most rows; done at once)
  one <- !(duplicated(key) | duplicated(key, fromLast = TRUE)); a <- s[one, , drop = FALSE]; at <- a$value_type %in% c("text", "interval")
  fast <- data.frame(Species = a$species, Dataset = a$dataset, Variable = a$trait,
                     Value = ifelse(at, trimws(a$value_printed), dp_fmt(a$value)),
                     Value_num = ifelse(at, NA_real_, suppressWarnings(as.numeric(dp_fmt(a$value)))),
                     Source = a$item, Items = a$item,
                     Source_details = paste0("1 data point (", a$role, ")", ifelse(nzchar(a$derived), paste0("; derived: ", a$derived), ""),
                                             ifelse(a$value_type == "midpoint", "; a range midpoint", ifelse(a$value_type == "mode", "; a mode", ""))),
                     Teams = a$team, N_sources = rep(1L, nrow(a)),
                     Variable_raw = a$trait, Unit = a$unit, Unit_raw = a$unit, stringsAsFactors = FALSE)
  s <- s[!one, , drop = FALSE]; key <- key[!one]
  S <- as.list(s)
  rows <- lapply(split(seq_len(nrow(s)), key), function(ii) {
    x <- lapply(S, `[`, ii)
    vt <- unique(ifelse(x$value_type %in% c("midpoint", "mode"), "number", x$value_type))
    if (length(unique(x$dataset)) != 1L || length(unique(x$unit)) != 1L ||
        (length(vt) != 1L && !all(vt %in% c("number", "interval"))))
      stop("trait ", x$trait[1], " has more than one dataset, unit or value type in item_columns.csv", call. = FALSE)
    np <- length(ii); roles <- paste(sort(unique(x$role)), collapse = "; ")
    isn <- x$value_type %in% c("number", "midpoint", "mode")
    if (any(vt == "interval")) {
      ## interval reports (with numbers from other reports, if any): each report's value as printed
      ## (a number report: its mean), listed when they differ (owner, 3 December 2026)
      rvals <- vapply(split(seq_len(np), x$report), function(r) if (all(x$value_type[r] == "interval"))
        paste(unique(trimws(x$value_printed[r])), collapse = "; ") else { r <- r[isn[r]]
        dp_fmt(mean(tapply(x$value[r], paste(x$item[r], x$source_row[r]), mean))) }, "")
      words <- unique(rvals); words <- words[order(tolower(words), method = "radix")]
      k <- length(rvals); v_chr <- paste(words, collapse = "; "); v_num <- NA_real_
      det <- sprintf("%d data points in %d report%s%s (%s)%s", np, k, if (k > 1) "s" else "",
                     if (k > 1) paste0(" (", paste(sort(names(rvals)), collapse = "; "), ")") else "",
                     roles, if (length(words) < 2) "" else if (k > 1) "; the reports differ" else "; the values differ")
    } else if (x$value_type[1] == "text") {
      tv <- trimws(x$value_printed); lv <- tolower(gsub("[[:space:]]+", " ", tv))
      words <- tv[!duplicated(lv)]; words <- words[order(tolower(words), method = "radix")]
      k <- length(unique(x$report)); v_chr <- paste(words, collapse = "; "); v_num <- NA_real_
      det <- if (np == 1L) sprintf("1 data point (%s)", roles)
             else sprintf("%d data points in %d report%s%s (%s)%s", np, k, if (k > 1) "s" else "",
                          if (k > 1) paste0(" (", paste(sort(unique(x$report)), collapse = "; "), ")") else "",
                          roles, if (length(words) < 2) "" else if (k > 1) "; the reports differ" else "; the values differ")
    } else {
      rv <- vapply(split(seq_len(np), x$report), function(r) mean(tapply(x$value[r], paste(x$item[r], x$source_row[r]), mean)), numeric(1))
      k <- length(rv); v <- mean(rv); v_chr <- dp_fmt(v); v_num <- suppressWarnings(as.numeric(dp_fmt(v)))
      det <- if (np == 1L) sprintf("1 data point (%s)", roles)
             else sprintf("%d data points in %d report%s%s; range %s to %s (%s)", np, k, if (k > 1) "s" else "",
                          if (k > 1) paste0(" (", paste(sort(names(rv)), collapse = "; "), ")") else "",
                          dp_fmt(min(x$value)), dp_fmt(max(x$value)), roles)
    }
    der <- unique(x$derived[nzchar(x$derived)])
    if (length(der)) det <- paste0(det, "; derived: ", paste(der, collapse = "; "))
    nfb <- c(sum(x$value_type == "midpoint"), sum(x$value_type == "mode"))
    if (any(nfb > 0L)) det <- paste0(det, "; ", paste(c(if (nfb[1]) sprintf("%d range midpoint%s", nfb[1], if (nfb[1] > 1) "s" else ""),
                                                       if (nfb[2]) sprintf("%d mode%s", nfb[2], if (nfb[2] > 1) "s" else "")), collapse = " and "))
    items <- paste(sort(unique(x$item)), collapse = "; ")
    list(Species = x$species[1], Dataset = x$dataset[1], Variable = x$trait[1],
         Value = v_chr, Value_num = v_num, Source = items, Items = items, Source_details = det,
         Teams = paste(sort(unique(x$team)), collapse = "; "), N_sources = k,
         Variable_raw = x$trait[1], Unit = x$unit[1], Unit_raw = x$unit[1])
  })
  ## the cells of several points, assembled column-wise (speed, step 27; was one data frame per cell)
  if (length(rows)) {
    slow <- as.data.frame(lapply(setNames(names(fast), names(fast)), function(cn) unlist(lapply(rows, `[[`, cn), use.names = FALSE)),
                          stringsAsFactors = FALSE)
    out <- rbind(fast, slow)
  } else out <- fast
  rownames(out) <- NULL
  out$N_sources <- as.integer(out$N_sources)
  ## reports set aside by _keys/source_relationships.csv are named in Source_details (step 26)
  ra <- p[p$status %in% DP_REL_STATUS, , drop = FALSE]
  if (nrow(ra)) {
    rk <- paste(ra$species, ra$trait, sep = "\r")
    note <- tapply(seq_len(nrow(ra)), rk, function(j)
      paste(unique(paste0(ra$item[j], " ", ra$status[j], " (counts: ", ra$same_as[j], ")")), collapse = "; "))
    m <- match(paste(out$Species, out$Variable, sep = "\r"), names(note))
    out$Source_details[!is.na(m)] <- paste0(out$Source_details[!is.na(m)],
                                            "; set aside by source_relationships.csv: ", note[m[!is.na(m)]])
  }
  out[order(out$Species, out$Variable, method = "radix"), ]
}

# ---- step 28: hemispheres on the route; derived traits (selection and pooled) ------------------------------
# ---- step 29: values doubled by this project; derived sums, products and ratios; fill-only labels -----------
## Hemispheres (survey F11; _keys/README_hemisphere_basis.md, owner rule of 23 November 2026). The route's laterality
## register, __compiled/laterality_known.csv, names the source columns whose values the source printed as 2 x one
## hemisphere, as each merge's laterality_known.csv did: one row per item and value column (trait and printed species
## are optional limits); doubling "by_source" marks the points, "none" takes the mark off (an exception, e.g. a species
## the source measured on both sides). Rows act in file order, a later row over an earlier one; a row that matches no
## data point stops the build. The points carry the mark in the column `doubling` of datapoints.csv.gz (written only
## when the register has rows). A dataset whose row in _keys/hemisphere_basis.csv names this file as its flags file
## takes its flags from its served points (dp_hemisphere_flags). Absent or empty register: no effect.
## Step 29 (survey F5): doubling "by_project" marks a column whose map row makes this project's both-hemisphere
## estimate from one side (value_col an expression, 2 x the printed one-side value; the merges'
## estimated_bilateral_from_unilateral: IF merge sec 3.5, volumes merge step 7); a derived trait marks its own
## doubling (derived_traits.csv: member doubling by_project, or rule sum with one_side double). Values measured on
## one side are served as printed under a label with a one-side token (_left_, _right_, _unilateral_, after the
## structure and before the measure word, step 32), marked by
## the builder from the dataset's one_side_suffixes (_keys/hemisphere_basis.csv), as for a merge.
DP_DOUBLING <- c("by_source", "none", "by_project")
DP_LATERALITY <- "__compiled/laterality_known.csv"
dp_read_laterality <- function(repo) {
  f <- file.path(repo, DP_LATERALITY)
  if (!file.exists(f)) return(data.frame())
  d <- read.csv(f, colClasses = "character", check.names = FALSE, na.strings = character(0), encoding = "UTF-8")
  need <- c("item", "value_col", "trait", "species_printed", "doubling", "note", "evidence")
  miss <- setdiff(need, names(d))
  if (length(miss)) stop(DP_LATERALITY, " lacks column(s): ", paste(miss, collapse = ", "), call. = FALSE)
  bad <- !d$doubling %in% DP_DOUBLING
  if (any(bad)) stop(DP_LATERALITY, ": doubling must be by_source, by_project or none: ", paste(unique(d$doubling[bad]), collapse = ", "), call. = FALSE)
  d
}
dp_laterality <- function(p, lat) {
  if (!nrow(lat)) return(p)
  dbl <- rep("", nrow(p))
  for (i in seq_len(nrow(lat))) {
    x <- lat[i, ]
    sel <- p$item == x$item & p$value_col == x$value_col
    if (nzchar(x$trait)) sel <- sel & p$trait == x$trait
    if (nzchar(x$species_printed)) sel <- sel & p$species_printed == x$species_printed
    if (!any(sel)) stop(DP_LATERALITY, " row ", i + 1L, " (", x$item, ", ", x$value_col,
                        if (nzchar(x$trait)) paste0(", ", x$trait) else "",
                        if (nzchar(x$species_printed)) paste0(", ", x$species_printed) else "",
                        ") matches no data point", call. = FALSE)
    dbl[sel] <- if (x$doubling == "none") "" else x$doubling
  }
  p$doubling <- dbl
  p
}
## The hemisphere flags of one dataset, from its served points and the points its derived rows rest on: a value
## whose reports are all marked by the source gets "published value is 2x one hemisphere ..."; one where some are, "a
## contributing source publishes ..." (build_compiled.R reads these first words, as it does in the merges' flags files).
## Step 29: a value whose reports are all doubled by this project (register doubling by_project, or a derived doubling)
## gets flag estimated_bilateral_from_unilateral, "both-hemisphere estimated as 2x one side as measured (doubled by this
## project) ..."; one where only some reports are doubled and one of them by this project, "a contributing report is
## 2x one hemisphere, doubled by this project ..." (the builder's HEMI_MEAN_P wording).
dp_hemisphere_flags <- function(p, dataset, dpts = NULL) {
  none <- data.frame(Species = character(0), Variable = character(0), flag = character(0), detail = character(0),
                     stringsAsFactors = FALSE)
  reg <- "doubling" %in% names(p)
  prj_d <- !is.null(dpts) && nrow(dpts) > 0L && "dbl" %in% names(dpts) && any(dpts$dbl %in% "by_project")
  if (!reg && !prj_d) return(none)
  s <- p[p$status == "served" & p$dataset == dataset, , drop = FALSE]
  cells <- data.frame(Species = s$species, Variable = s$trait, rep = s$report, point_id = s$point_id, dbl = rep("", nrow(s)),
                      stringsAsFactors = FALSE)
  if (!is.null(dpts) && nrow(dpts)) {
    q <- dpts[dpts$Dataset == dataset, , drop = FALSE]
    if (!"dbl" %in% names(q)) q$dbl <- rep("", nrow(q))
    cells <- rbind(cells, q[, c("Species", "Variable", "rep", "point_id", "dbl")])
  }
  if (!nrow(cells)) return(none)
  ix <- match(cells$point_id, p$point_id)
  pd <- if (reg) p$doubling[ix] else rep(NA_character_, nrow(cells))
  src <- !is.na(ix) & pd %in% "by_source"   # a feed report has no point: not marked
  prj <- (!is.na(ix) & pd %in% "by_project") | cells$dbl %in% "by_project"
  ## nothing is doubled twice (the merges' check_laterality_doubling.R check 4): a point the source printed as 2 x one
  ## hemisphere is not doubled again by a derived label
  twice <- src & cells$dbl %in% "by_project"
  if (any(twice)) stop("hemispheres: a value the source printed as 2 x one hemisphere is doubled again by ", DP_DERIVED, ": ",
                       cells$Variable[twice][1], " (", cells$point_id[twice][1], ")", call. = FALSE)
  d <- src | prj
  key <- paste(cells$Species, cells$Variable, sep = "\r")
  hit <- unique(key[d])
  if (!length(hit)) return(none)
  wh <- function(jj) paste(unique(sprintf("%s, column '%s'", p$item[ix[jj]], p$value_col[ix[jj]])), collapse = "; ")
  do.call(rbind, lapply(hit, function(k) {
    j <- which(key == k); all_d <- tapply(d[j], cells$rep[j], all); any_d <- tapply(d[j], cells$rep[j], any)
    jj <- j[d[j]]
    what <- wh(jj)
    if (!any(prj[j])) {
      flag <- "published_bilateral_estimate"
      detail <- if (all(all_d))
        sprintf("published value is 2x one hemisphere, doubled by the source (not by this project): %s -- see %s", what, DP_LATERALITY)
      else
        sprintf("a contributing source publishes 2x one hemisphere (doubled by that source, not by this project): %s; %d of %d reports -- see %s",
                what, sum(any_d), length(any_d), DP_LATERALITY)
    } else {
      flag <- "estimated_bilateral_from_unilateral"
      jp <- j[prj[j]]; js <- j[src[j]]
      ref <- paste(c(if (any(!is.na(ix[jp]) & pd[jp] %in% "by_project") | any(src[j])) DP_LATERALITY,
                     if (any(cells$dbl[jp] %in% "by_project")) DP_DERIVED), collapse = " and ")
      also <- if (length(js)) paste0("; doubled by the source: ", wh(js)) else ""
      detail <- if (all(all_d))
        sprintf("both-hemisphere estimated as 2x one side as measured (doubled by this project): %s%s -- see %s", wh(jp), also, ref)
      else
        sprintf("a contributing report is 2x one hemisphere, doubled by this project: %s%s; %d of %d reports -- see %s",
                wh(jp), also, sum(any_d), length(any_d), ref)
    }
    data.frame(Species = cells$Species[j[1]], Variable = cells$Variable[j[1]], flag = flag,
               detail = detail, stringsAsFactors = FALSE)
  }))
}

## Derived traits (survey F3 and F12; step 28): __compiled/derived_traits.csv, one row per derived label and member
## (columns label, dataset, unit, rule, rank, member, factor, method, note, evidence; optional member_dataset,
## member_only, same_work, species_exclude). A member is a trait label of the data points or an earlier derived label.
##   rule "first" (a selection, F3): per species the value of the first member, by rank, that has one; the row copies
##       that member's Value, Source, Items, Teams and N_sources; Source_details starts with the member's method.
##   rule "mean" (a pooled trait, F12): the plain mean over the members' counted reports; a report's value is the
##       member's within-report value (the mean over its source rows of the row means) times the member's factor
##       ("a" or "a/b": value * a / b). Only served points enter, so each member keeps its own outcome of the rules.
##       Inside the derived label only, one work counts once:
##         R1 a report made of relays of a work W (no primary point; cites W) where W has its own report in another
##            member of the same scope for the species is not counted (W's report counts): "same data" when one of its
##            values (mean or a row mean) equals one of W's within 0.5 %, before the factors or after their ratio; else
##            "differs from cited source" (relay_differs "drop", default; "count": a differing relay keeps its member
##            outcome and is counted, R2 aside). Where W has no own report there but its points are relays in another member (W a middle
##            link, the chain rule of step 27), the report they form stands for W ("(via W)");
##         R2 reports of one work in several members (the work: source_publication of primary/both points, cites of
##            relay points, a cited item read as its publication): same_work "first" (default): the member where the work
##            has its own report counts, else the member of the lowest rank; "mean": one report, the mean of their
##            converted values; "both": each counts.
##       A derived member gives its counted reports (a single derived member: Value = its value * a / b). A member
##       whose member_dataset is not a route dataset is a feed (fallback): each served row of that label is one report
##       with no work.
##   member_only "yes": the member label is not served on its own (its points still enter the rules and the derived
##       labels). species_exclude: an R regular expression; a species whose name matches gets no row of the label.
##   scope (per member, e.g. "female"): R1 compares a relay only with a report of a member of the same scope (empty =
##       both sexes / unstated). weight (per label): empty = the plain mean (owner rule); "n" = each report weighted by
##       its sample size (the sum over its source rows of the printed n, 1 where none), only to measure that option.
## Step 29 (survey F4, F9; the volumes merge step 7 and Hakeem 2005 totals, the IF merge sec 1.11, 3.5 and 9.1):
##   rule "sum" (sum of parts): within one group (column per: "work" (default) = one publication, the points'
##       source_publication or, for relays, the cited work; "team"; "species" = the members' species values;
##       "specimen" = one specimen of one work, a member's value being the SUM over its source rows of that specimen,
##       e.g. the tissue pieces of one hemisphere), the sum of every member's value (the mean of the group's reports of
##       that member) times its factor. A group that lacks a member gives no sum (one_side "double", two members only:
##       a group with one of the two gives 2 x that member, a both-hemisphere estimate made here, marked doubled by this
##       project); with per "specimen", a specimen with a point of that trait not served gives no sum (no partial total).
##       The species value is the plain mean over the groups. Species are taken as the builder files them (a
##       subspecies the resolver assigns counts as its species), so the parts of one species printed under two names meet.
##   rule "product" / "ratio" (two members, rank 1 = a, rank 2 = b): per group (per, default "species"), (a x factor)
##       times or divided by (b x factor); a group without both, or a ratio whose b is not above 0, gives no value.
##   fill "yes" (per label): the label is served from these rules only for species where it has no value of its own
##       (its own data points are allowed and win; the merges' fill-only estimates); species are compared as the builder
##       files them (a subspecies the resolver assigns counts as its species).
##   doubling "by_project" (per member): the member's converted value (factor 2) is a both-hemisphere estimate made
##       here from one side; the derived rows that rest on it are marked (dp_hemisphere_flags).
##   member_only "yes" on a member that is itself a derived label: that label is computed but not served on its own.
## No new data points: the rows name their reports in Source_details; attributes "points" (the points each derived
## row rests on, for the hemisphere flags; column dbl marks a doubling made here) and "species_names" (for the
## species-name register). Absent or empty: no effect.
DP_DERIVED <- "__compiled/derived_traits.csv"
DP_DERIVED_RULES <- c("first", "mean", "sum", "product", "ratio")
dp_derived_points <- NULL
dp_derived_names <- data.frame(Species = character(0), Dataset = character(0), stringsAsFactors = FALSE)
dp_read_derived <- function(repo) {
  f <- file.path(repo, DP_DERIVED)
  if (!file.exists(f)) return(data.frame())
  d <- read.csv(f, colClasses = "character", check.names = FALSE, na.strings = character(0), encoding = "UTF-8")
  need <- c("label", "dataset", "unit", "rule", "rank", "member", "factor", "method", "note", "evidence")
  miss <- setdiff(need, names(d))
  if (length(miss)) stop(DP_DERIVED, " lacks column(s): ", paste(miss, collapse = ", "), call. = FALSE)
  for (cl in c("member_dataset", "member_only", "same_work", "species_exclude", "relay_differs", "weight", "scope",
               "fill", "per", "one_side", "doubling"))
    if (!cl %in% names(d)) d[[cl]] <- ""
  if (!nrow(d)) return(d)
  d$same_work[!nzchar(d$same_work)] <- "first"; d$relay_differs[!nzchar(d$relay_differs)] <- "drop"
  bad <- !d$rule %in% DP_DERIVED_RULES
  if (any(bad)) stop(DP_DERIVED, ": rule must be first, mean, sum, product or ratio: ", paste(unique(d$rule[bad]), collapse = ", "), call. = FALSE)
  bad <- !d$same_work %in% c("first", "mean", "both")
  if (any(bad)) stop(DP_DERIVED, ": same_work must be first, mean or both", call. = FALSE)
  if (any(!d$relay_differs %in% c("drop", "count"))) stop(DP_DERIVED, ": relay_differs must be drop, count or empty", call. = FALSE)
  if (any(!d$weight %in% c("", "n"))) stop(DP_DERIVED, ": weight must be empty or n", call. = FALSE)
  bad <- !tolower(d$member_only) %in% c("", "yes", "no")
  if (any(bad)) stop(DP_DERIVED, ": member_only must be yes, no or empty", call. = FALSE)
  if (any(!tolower(d$fill) %in% c("", "yes", "no"))) stop(DP_DERIVED, ": fill must be yes, no or empty", call. = FALSE)
  if (any(!d$doubling %in% c("", "by_project"))) stop(DP_DERIVED, ": doubling must be by_project or empty", call. = FALSE)
  if (any(!d$one_side %in% c("", "double"))) stop(DP_DERIVED, ": one_side must be double or empty", call. = FALSE)
  if (any(!d$per %in% c("", "work", "team", "species", "specimen"))) stop(DP_DERIVED, ": per must be work, team, species, specimen or empty", call. = FALSE)
  if (any(nzchar(d$per) & d$rule %in% c("first", "mean"))) stop(DP_DERIVED, ": per applies to rules sum, product and ratio", call. = FALSE)
  if (any(nzchar(d$one_side) & d$rule != "sum")) stop(DP_DERIVED, ": one_side applies to rule sum", call. = FALSE)
  if (any(d$per == "specimen" & d$rule != "sum")) stop(DP_DERIVED, ": per specimen applies to rule sum", call. = FALSE)
  d$per[!nzchar(d$per) & d$rule == "sum"] <- "work"; d$per[!nzchar(d$per) & d$rule %in% c("product", "ratio")] <- "species"
  for (cl in c("dataset", "unit", "rule", "same_work", "species_exclude", "relay_differs", "weight", "fill", "per", "one_side")) {
    k <- tapply(d[[cl]], d$label, function(v) length(unique(v)) > 1L)
    if (any(k)) stop(DP_DERIVED, ": label ", names(k)[k][1], " has more than one ", cl, call. = FALSE)
  }
  nmem <- tapply(d$member, d$label, length)
  two <- unique(d$label[d$rule %in% c("product", "ratio") | d$one_side == "double"])
  if (any(nmem[two] != 2L)) stop(DP_DERIVED, ": label ", two[nmem[two] != 2L][1], " needs exactly two members (rule product or ratio, or one_side double)", call. = FALSE)
  s1 <- unique(d$label[d$rule == "sum" & d$per != "specimen"])
  if (any(nmem[s1] < 2L)) stop(DP_DERIVED, ": label ", s1[nmem[s1] < 2L][1], " (rule sum) needs two or more members", call. = FALSE)
  d$rank_n <- suppressWarnings(as.numeric(d$rank))
  if (anyNA(d$rank_n)) stop(DP_DERIVED, ": rank must be a number", call. = FALSE)
  if (anyDuplicated(paste(d$label, d$member_dataset, d$member, sep = "\r")))
    stop(DP_DERIVED, ": a member is named twice for one label", call. = FALSE)
  num <- "[0-9]*\\.?[0-9]+(?:[eE][-+]?[0-9]+)?"
  ok <- !nzchar(d$factor) | grepl(paste0("^", num, "(/", num, ")?$"), d$factor, perl = TRUE)
  if (any(!ok)) stop(DP_DERIVED, ": factor must be a number or a/b: ", d$factor[!ok][1], call. = FALSE)
  fa <- ifelse(nzchar(d$factor), d$factor, "1"); d$factor <- fa
  d$f_num <- as.numeric(sub("/.*$", "", fa)); d$f_den <- ifelse(grepl("/", fa, fixed = TRUE), as.numeric(sub("^.*/", "", fa)), 1)
  if (any(d$rule == "first" & (d$f_num != 1 | d$f_den != 1)))
    stop(DP_DERIVED, ": a selection (rule first) copies a value; its factors must be 1", call. = FALSE)
  if (any(d$rule == "first" & nzchar(d$doubling)))
    stop(DP_DERIVED, ": a selection (rule first) copies a value; mark the doubling on the member it selects", call. = FALSE)
  labs <- unique(d$label)
  for (i in seq_len(nrow(d))) if (d$member[i] %in% labs && match(d$member[i], labs) >= match(d$label[i], labs))
    stop(DP_DERIVED, ": member ", d$member[i], " of ", d$label[i], " is a derived label that does not come before it", call. = FALSE)
  if (any(d$per == "specimen" & d$member %in% labs))
    stop(DP_DERIVED, ": rule sum per specimen takes data-point labels as members, not derived labels", call. = FALSE)
  d
}
## report tables: named lists of equal-length vectors (list columns: rows, items, teams, roles, ids, names)
dp_rt_bind <- function(a, b) if (is.null(a)) b else if (is.null(b)) a else Map(c, a, b[names(a)])
dp_rt_sub <- function(t, i) lapply(t, `[`, i)
DP_RT_SC <- c("species", "report", "work", "own", "relays", "v", "w", "dbl")
DP_RT_LC <- c("rows", "items", "teams", "roles", "ids", "names", "pubs")
dp_rt_cols <- function(e) {
  t <- lapply(setNames(DP_RT_SC, DP_RT_SC), function(cn) unname(vapply(e, `[[`, if (cn == "own") NA else if (cn %in% c("v", "w")) 0 else "", cn)))
  for (cn in DP_RT_LC) t[[cn]] <- unname(lapply(e, `[[`, cn))
  t
}
dp_derived_values <- function(rows, p, der, feed = NULL) {
  cols <- c("Species", "Dataset", "Variable", "Value", "Value_num", "Source", "Items", "Source_details", "Teams",
            "N_sources", "Variable_raw", "Unit", "Unit_raw")
  empty <- data.frame(Species = character(0), stringsAsFactors = FALSE)
  sv <- p[p$status == "served", , drop = FALSE]
  fill_l <- unique(der$label[tolower(der$fill) == "yes"])
  own <- intersect(setdiff(unique(der$label), fill_l), unique(sv$trait))
  if (length(own)) stop(DP_DERIVED, ": derived label ", own[1], " also has data points of its own; map them to a member label",
                        " (or fill = yes: the label's own values win)", call. = FALSE)
  rds <- unique(p$dataset)
  pub_of <- tapply(p$source_publication, p$item, `[`, 1)
  srt <- function(x) sort(unique(x[nzchar(x)]), method = "radix")
  ## fill (step 29) compares species as the builder files them: a subspecies name under its species (species_accepted)
  acc_of <- local({ k <- nzchar(p$species_accepted) & p$species_accepted != p$species
                    m <- setNames(p$species_accepted[k], p$species[k]); m <- m[!duplicated(names(m))]
                    function(x) { y <- unname(m[x]); ifelse(is.na(y), x, y) } })
  ## the reports of a route member trait: one entry per species and report
  member_reports <- function(trait) {
    s <- sv[sv$trait == trait, , drop = FALSE]
    if (!nrow(s)) return(NULL)
    if (any(!s$value_type %in% c("number", "midpoint", "mode")))
      stop(DP_DERIVED, ": member ", trait, " has values that are not numbers", call. = FALSE)
    g <- split(seq_len(nrow(s)), paste(s$species, s$report, sep = "\r"))
    e <- lapply(g, function(j) {
      rk <- paste(s$item[j], s$source_row[j]); rv <- tapply(s$value[j], rk, mean)
      nn <- suppressWarnings(as.numeric(s$n[j])); nn[is.na(nn) | nn <= 0] <- NA
      wr <- tapply(nn, rk, function(x) if (all(is.na(x))) 1 else x[!is.na(x)][1])
      pr <- s$role[j] %in% c("primary", "both"); ct <- s$cites[j]
      if (any(pr)) { w <- s$source_publication[j][pr][1]; ow <- TRUE; rl <- "" }
      else if (any(nzchar(ct))) { rl <- ct[nzchar(ct)][1]; w <- if (rl %in% names(pub_of)) unname(pub_of[rl]) else rl; ow <- FALSE }
      else { w <- s$source_publication[j][1]; ow <- TRUE; rl <- "" }
      list(species = s$species[j[1]], report = s$report[j[1]], work = w, own = ow, relays = rl, v = mean(rv), w = sum(wr), dbl = "",
           rows = unname(rv), items = unique(s$item[j]), teams = unique(s$team[j]), roles = unique(s$role[j]),
           ids = s$point_id[j], names = unique(s$species_resolved[j]), pubs = unique(s$source_publication[j]))
    })
    dp_rt_cols(e)
  }
  ## step 29, rule sum per specimen: one entry per species, work and specimen; the value is the SUM over the source rows
  ## of that specimen (row means first); a specimen with a point of the trait not served gives no entry
  member_specimens <- function(trait) {
    s <- sv[sv$trait == trait, , drop = FALSE]
    if (!nrow(s)) return(NULL)
    if (any(!s$value_type %in% c("number", "midpoint", "mode")))
      stop(DP_DERIVED, ": member ", trait, " has values that are not numbers", call. = FALSE)
    wk_of <- function(x) ifelse(x$role %in% c("primary", "both") | !nzchar(x$cites), x$source_publication,
                                ifelse(x$cites %in% names(pub_of), unname(pub_of[x$cites]), x$cites))
    spc_of <- function(x) ifelse(nzchar(x$specimen), x$specimen, paste("row", x$source_row))
    a <- p[p$trait == trait, , drop = FALSE]
    bad <- unique(paste(a$species, wk_of(a), spc_of(a), sep = "\r")[a$status != "served"])
    gk <- paste(s$species, wk_of(s), spc_of(s), sep = "\r")
    g <- split(seq_len(nrow(s)), gk)
    g <- g[!names(g) %in% bad]
    if (!length(g)) return(NULL)
    e <- lapply(g, function(j) {
      rv <- tapply(s$value[j], paste(s$item[j], s$source_row[j]), mean)
      w <- wk_of(s[j[1], , drop = FALSE]); sp <- spc_of(s[j[1], , drop = FALSE])
      list(species = s$species[j[1]], report = paste0(w, " [", sp, "]"), work = w, own = TRUE, relays = "", v = sum(rv), w = 1, dbl = "",
           rows = unname(rv), items = unique(s$item[j]), teams = unique(s$team[j]), roles = unique(s$role[j]),
           ids = s$point_id[j], names = unique(s$species_resolved[j]), pubs = unique(s$source_publication[j]))
    })
    dp_rt_cols(e)
  }
  ## a feed member (fallback): each served row is one report, with no work and no points
  feed_reports <- function(ds, lab) {
    if (is.null(feed)) return(NULL)
    x <- feed[feed$Dataset == ds & feed$Variable == lab & !is.na(feed$Value_num), , drop = FALSE]
    if (!nrow(x)) return(NULL)
    n <- nrow(x); spl <- function(v) lapply(ifelse(is.na(v), "", v), function(s) trimws(strsplit(s, ";", fixed = TRUE)[[1]]))
    list(species = x$Species, report = paste0(ds, " row (", x$Items, ")"), work = rep("", n), own = rep(TRUE, n),
         relays = rep("", n), v = x$Value_num, w = rep(1, n), dbl = rep("", n), rows = as.list(x$Value_num), items = spl(x$Items), teams = spl(x$Teams),
         roles = rep(list("feed row"), n), ids = rep(list(character(0)), n), names = rep(list(character(0)), n),
         pubs = rep(list(character(0)), n))
  }
  out <- list(); pts <- list(); nms <- list(); drep <- list(); dval <- list(); drows <- list()
  for (L in unique(der$label)) {
    mr <- der[der$label == L, , drop = FALSE]; mr <- mr[order(mr$rank_n, method = "radix"), , drop = FALSE]
    ds <- mr$dataset[1]; un <- mr$unit[1]; ex <- mr$species_exclude[1]
    order_txt <- paste(mr$member, collapse = " > ")
    ## fill-only (step 29): species where the label has a value of its own keep it
    own_sp <- if (tolower(mr$fill[1]) == "yes") unique(acc_of(rows$Species[rows$Variable == L & rows$Dataset == ds])) else character(0)
    if (mr$rule[1] == "first") {
      C <- NULL
      for (i in seq_len(nrow(mr))) {
        mi <- mr[i, ]
        x <- if (mi$member %in% names(drows)) drows[[mi$member]] else
          rows[rows$Variable == mi$member & (!nzchar(mi$member_dataset) | rows$Dataset == mi$member_dataset), cols, drop = FALSE]
        if (!nrow(x)) { message("derived trait ", L, ": member ", mi$member, " has no values"); next }
        if (any(x$Unit != un)) stop(DP_DERIVED, ": ", L, ": member ", mi$member, " is not in ", un, call. = FALSE)
        x$rank_ <- mi$rank_n; x$member_ <- mi$member; x$method_ <- mi$method
        C <- rbind(C, x)
      }
      if (is.null(C)) next
      C <- C[order(C$Species, C$rank_, method = "radix"), , drop = FALSE]; C <- C[!duplicated(C$Species), , drop = FALSE]
      if (nzchar(ex)) C <- C[!grepl(ex, C$Species, perl = TRUE), , drop = FALSE]
      if (length(own_sp)) C <- C[!acc_of(C$Species) %in% own_sp, , drop = FALSE]
      if (!nrow(C)) next
      res <- data.frame(Species = C$Species, Dataset = ds, Variable = L, Value = C$Value, Value_num = C$Value_num,
                        Source = C$Source, Items = C$Items,
                        Source_details = paste0(ifelse(nzchar(C$method_), paste0(C$method_, "; "), ""), "selected: ", C$member_,
                                                " (the first available of ", order_txt, ")",
                                                ifelse(nzchar(C$Source_details), paste0("; ", C$Source_details), "")),
                        Teams = C$Teams, N_sources = as.integer(C$N_sources), Variable_raw = L, Unit = un, Unit_raw = un,
                        stringsAsFactors = FALSE)
      ## the points a selected value rests on
      dm <- C$member_ %in% names(drows)
      k_sv <- paste(sv$species, sv$trait, sep = "\r"); k_c <- paste(C$Species, C$member_, sep = "\r")
      hit <- k_sv %in% k_c[!dm]
      pp <- data.frame(Dataset = ds, Species = sv$species[hit], Variable = L, rep = paste(sv$trait[hit], sv$report[hit]),
                       point_id = sv$point_id[hit], dbl = rep("", sum(hit)), stringsAsFactors = FALSE)
      nn <- data.frame(Species = sv$species_resolved[hit], Dataset = ds, stringsAsFactors = FALSE)
      for (mm in unique(C$member_[dm])) if (!is.null(pts[[mm]])) {
        q <- pts[[mm]]; q <- q[q$Species %in% C$Species[C$member_ == mm], , drop = FALSE]
        if (nrow(q)) { q$Dataset <- ds; q$Variable <- L; pp <- rbind(pp, q) }
        n2 <- nms[[mm]]; if (!is.null(n2)) nn <- rbind(nn, data.frame(Species = n2$Species, Dataset = ds, stringsAsFactors = FALSE))
      }
      out[[L]] <- res; drows[[L]] <- res; pts[[L]] <- pp; nms[[L]] <- unique(nn)
      next
    }
    if (mr$rule[1] %in% c("sum", "product", "ratio")) {
      ## step 29: sums of parts, products and ratios, per group (work, team, species values or specimen)
      rl <- mr$rule[1]; per <- mr$per[1]; os <- mr$one_side[1]; mem <- mr$member
      E <- NULL
      for (i in seq_len(nrow(mr))) {
        mi <- mr[i, ]
        t <- if (per == "specimen") member_specimens(mi$member) else if (mi$member %in% names(drep)) drep[[mi$member]]
             else if (nzchar(mi$member_dataset) && !mi$member_dataset %in% rds) feed_reports(mi$member_dataset, mi$member)
             else member_reports(mi$member)
        if (is.null(t) || !length(t$species)) { message("derived trait ", L, ": member ", mi$member, " has no values"); next }
        n <- length(t$species)
        t$grp <- switch(per, work = t$work, specimen = t$report, species = rep("species values", n),
                        team = vapply(t$teams, function(x) paste(srt(x), collapse = "; "), ""))
        t$member <- rep(mi$member, n); t$cv <- t$v * mi$f_num / mi$f_den; t$ftxt <- rep(mi$factor, n)
        if (mi$doubling == "by_project") t$dbl <- rep("by_project", n)
        E <- dp_rt_bind(E, t)
      }
      if (is.null(E)) next
      by_sp <- split(seq_along(E$species), acc_of(E$species))   # at the species a subspecies is filed under (step 29)
      if (nzchar(ex)) by_sp <- by_sp[!grepl(ex, names(by_sp), perl = TRUE)]
      if (length(own_sp)) by_sp <- by_sp[!acc_of(names(by_sp)) %in% own_sp]
      res <- list(); rp_all <- list(); pp_all <- list(); nn_all <- list(); dv_sp <- numeric(0)
      op_txt <- c(sum = " + ", product = " x ", ratio = " / ")[[rl]]
      for (sp in names(by_sp)) {
        j <- by_sp[[sp]]; gv <- numeric(0); ent <- character(0); lack <- character(0); gk <- list()
        for (G in split(j, E$grp[j])) {
          gname <- E$grp[G[1]]
          mv <- vapply(mem, function(m) { q <- G[E$member[G] == m]; if (length(q)) mean(E$cv[q]) else NA_real_ }, 0)
          have <- !is.na(mv); dbl_g <- any(E$dbl[G] %in% "by_project")
          if (all(have) && !(rl == "ratio" && !(mv[2] > 0))) {
            val <- switch(rl, sum = sum(mv), product = mv[1] * mv[2], ratio = mv[1] / mv[2])
            how <- paste0(paste(sprintf("%s %s", mem, dp_fmt(mv)), collapse = op_txt), " = ", dp_fmt(val))
          } else if (rl == "sum" && os == "double" && sum(have) == 1L) {
            val <- 2 * mv[have]; dbl_g <- TRUE
            how <- sprintf("2 x %s %s = %s (only one of the two parts; doubled by this project)", mem[have], dp_fmt(mv[have]), dp_fmt(val))
          } else { lack <- c(lack, sprintf("%s (lacks %s)", gname, paste(mem[!have | (rl == "ratio" & seq_along(mem) == 2L)], collapse = ", "))); next }
          gv[gname] <- val; ent <- c(ent, sprintf("%s: %s", gname, how))
          gk[[gname]] <- list(G = G, dbl = if (dbl_g) "by_project" else "")
        }
        if (!length(gv)) next
        v <- mean(gv); dv_sp[sp] <- v
        jj <- unlist(lapply(gk, `[[`, "G"), use.names = FALSE)
        mth <- unique(paste0(E$member[jj], ": ", mr$method[match(E$member[jj], mr$member)])[nzchar(mr$method[match(E$member[jj], mr$member)])])
        word <- c(sum = "sum of parts", product = "product", ratio = "ratio")[[rl]]
        det <- paste0(if (length(gv) > 1L) sprintf("mean of %d values, each a %s within one %s; ", length(gv), word, if (per == "species values") "species" else per)
                      else sprintf("%s within one %s; ", word, if (per == "species") "species (the members' species values)" else per),
                      paste(ent, collapse = "; "),
                      if (length(lack)) paste0("; not made: ", paste(lack, collapse = "; ")) else "",
                      if (length(mth)) paste0("; ", paste(mth, collapse = "; ")) else "")
        items <- srt(unlist(E$items[jj])); teams <- srt(unlist(E$teams[jj]))
        res[[sp]] <- list(Species = sp, Dataset = ds, Variable = L, Value = dp_fmt(v), Value_num = suppressWarnings(as.numeric(dp_fmt(v))),
                          Source = paste(items, collapse = "; "), Items = paste(items, collapse = "; "), Source_details = det,
                          Teams = paste(teams, collapse = "; "), N_sources = length(gv), Variable_raw = L, Unit = un, Unit_raw = un)
        for (gname in names(gk)) {
          G <- gk[[gname]]$G
          rp_all[[length(rp_all) + 1L]] <- list(species = sp, report = paste0(L, " (", gname, ")"), work = if (per == "work") gname else "",
            own = TRUE, relays = "", v = unname(gv[gname]), w = 1, dbl = gk[[gname]]$dbl, rows = unname(gv[gname]),
            items = unique(unlist(E$items[G])), teams = unique(unlist(E$teams[G])), roles = unique(unlist(E$roles[G])),
            ids = unlist(E$ids[G]), names = unique(unlist(E$names[G])), pubs = unique(unlist(E$pubs[G])))
          ids <- unlist(E$ids[G])
          if (length(ids)) pp_all[[length(pp_all) + 1L]] <- data.frame(Dataset = ds, Species = sp, Variable = L, rep = gname,
                                                                     point_id = ids, dbl = gk[[gname]]$dbl, stringsAsFactors = FALSE)
        }
        nm <- unique(unlist(E$names[jj]))
        if (length(nm)) nn_all[[length(nn_all) + 1L]] <- data.frame(Species = nm, Dataset = ds, stringsAsFactors = FALSE)
      }
      if (!length(res)) next
      df <- as.data.frame(lapply(setNames(cols, cols), function(cn) unlist(lapply(res, `[[`, cn), use.names = FALSE)), stringsAsFactors = FALSE)
      df$N_sources <- as.integer(df$N_sources)
      out[[L]] <- df; drows[[L]] <- df; dval[[L]] <- dv_sp; drep[[L]] <- dp_rt_cols(rp_all)
      pts[[L]] <- if (length(pp_all)) do.call(rbind, pp_all) else NULL
      nms[[L]] <- if (length(nn_all)) unique(do.call(rbind, nn_all)) else NULL
      next
    }
    ## rule "mean"
    R <- NULL
    for (i in seq_len(nrow(mr))) {
      mi <- mr[i, ]
      t <- if (mi$member %in% names(drep)) drep[[mi$member]]
           else if (nzchar(mi$member_dataset) && !mi$member_dataset %in% rds) feed_reports(mi$member_dataset, mi$member)
           else member_reports(mi$member)
      if (is.null(t) || !length(t$species)) { message("derived trait ", L, ": member ", mi$member, " has no values"); next }
      n <- length(t$species)
      t$member <- rep(mi$member, n); t$rank <- rep(mi$rank_n, n); t$fnum <- rep(mi$f_num, n); t$fden <- rep(mi$f_den, n)
      t$ftxt <- rep(mi$factor, n); t$method <- rep(mi$method, n); t$cv <- t$v * mi$f_num / mi$f_den; t$scope <- rep(mi$scope, n)
      t$is_der <- rep(mi$member %in% names(drep), n)
      if (mi$doubling == "by_project") t$dbl <- rep("by_project", n)
      R <- dp_rt_bind(R, t)
    }
    if (is.null(R)) next
    sw <- mr$same_work[1]; rdf <- mr$relay_differs[1]; wt <- mr$weight[1]
    by_sp <- split(seq_along(R$species), R$species)
    if (nzchar(ex)) by_sp <- by_sp[!grepl(ex, names(by_sp), perl = TRUE)]
    if (length(own_sp)) by_sp <- by_sp[!acc_of(names(by_sp)) %in% own_sp]
    res <- vector("list", length(by_sp)); rp_all <- list(); pp_all <- list(); nn_all <- list(); dv_sp <- numeric(0)
    for (si in seq_along(by_sp)) {
      sp <- names(by_sp)[si]; j <- by_sp[[si]]
      cnt <- rep(TRUE, length(j)); why <- rep("", length(j)); grp <- seq_along(j); exempt <- rep(FALSE, length(j)); kept <- character(0)
      ## R1: a report of relays of W, where W has its own report in another member
      for (a in seq_along(j)) {
        ja <- j[a]; if (R$own[ja] || !nzchar(R$relays[ja])) next
        sc_ok <- R$scope[j] == R$scope[ja]
        hb <- which(R$own[j] & R$work[j] == R$work[ja] & R$member[j] != R$member[ja] & sc_ok); via <- ""
        if (!length(hb)) {   # W a middle link in another member: the report its points form stands for it
          hb <- which(R$member[j] != R$member[ja] & sc_ok & vapply(R$pubs[j], function(x) R$work[ja] %in% x, TRUE))
          if (length(hb)) via <- paste0(" (via ", R$work[ja], ")")
        }
        if (!length(hb)) next
        jb <- j[hb[1]]
        va <- c(R$v[ja], R$rows[[ja]]); vb <- c(R$v[jb], R$rows[[jb]])
        ratio <- (R$fnum[jb] / R$fden[jb]) / (R$fnum[ja] / R$fden[ja])
        same <- any(outer(va, vb, dp_close)) || any(outer(va, vb * ratio, dp_close))
        if (!same && rdf == "count") {   # owner option: a differing relay keeps its member outcome (and is left out of R2)
          exempt[a] <- TRUE; kept <- c(kept, sprintf("%s [%s] (differs from cited source %s [%s]%s)", R$report[ja], R$member[ja], R$report[jb], R$member[jb], via))
          next
        }
        cnt[a] <- FALSE
        why[a] <- paste0(if (same) "same data as " else "differs from cited source ", R$report[jb], " [", R$member[jb], "]", via)
      }
      ## R2: one work in several members
      if (sw != "both") {
        live <- which(cnt & !exempt); wk <- R$work[j[live]]
        for (w in unique(wk[nzchar(wk)])) {
          q <- live[wk == w]
          if (length(unique(R$member[j[q]])) < 2L) next
          if (sw == "first") {   # the work's own report first (the primary source wins), then the lowest rank
            q1 <- c(q[R$own[j[q]]], q[!R$own[j[q]]])[1]
            m1 <- R$member[j[q1]]; dq <- q[R$member[j[q]] != m1]
            cnt[dq] <- FALSE; why[dq] <- paste0("same publication as ", R$report[j[q1]], " [", m1, "]")
          } else grp[q] <- grp[q[1]]
        }
      }
      jj <- j[cnt]; g <- grp[cnt]
      if (!length(jj)) next
      rv <- tapply(R$cv[jj], g, mean); rw <- tapply(R$w[jj], g, sum)
      v <- if (all(R$is_der[jj]) && length(unique(R$member[jj])) == 1L) {
        m0 <- R$member[jj[1]]; dval[[m0]][[sp]] * R$fnum[jj[1]] / R$fden[jj[1]] } else if (wt == "n") sum(rv * rw) / sum(rw) else mean(rv)
      dv_sp[sp] <- v
      ent <- sprintf("%s x%s: %s %s -> %s", R$member[jj], R$ftxt[jj], R$report[jj], dp_fmt(R$v[jj]), dp_fmt(R$cv[jj]))
      one <- unlist(lapply(split(R$report[jj], g), function(x) if (length(x) > 1L) paste(x, collapse = " + ") else NULL))
      nc <- j[!cnt]
      mth <- unique(paste0(R$member[jj], ": ", R$method[jj])[nzchar(R$method[jj])])
      det <- paste0(sprintf("%s of %d report%s after conversion; ", if (wt == "n") "sample-size-weighted mean" else "mean", length(rv), if (length(rv) > 1L) "s" else ""),
                    paste(ent, collapse = "; "),
                    if (length(one)) paste0("; one report (same publication): ", paste(one, collapse = "; ")) else "",
                    if (length(nc)) paste0("; not counted: ", paste(sprintf("%s [%s] (%s)", R$report[nc], R$member[nc], why[!cnt]), collapse = "; ")) else "",
                    if (length(kept)) paste0("; counted although it differs: ", paste(kept, collapse = "; ")) else "",
                    if (length(mth)) paste0("; ", paste(mth, collapse = "; ")) else "")
      items <- srt(unlist(R$items[jj])); teams <- srt(unlist(R$teams[jj]))
      res[[si]] <- list(Species = sp, Dataset = ds, Variable = L, Value = dp_fmt(v), Value_num = suppressWarnings(as.numeric(dp_fmt(v))),
                        Source = paste(items, collapse = "; "), Items = paste(items, collapse = "; "), Source_details = det,
                        Teams = paste(teams, collapse = "; "), N_sources = length(rv), Variable_raw = L, Unit = un, Unit_raw = un)
      ## counted reports (for a later label that names this one), the points and names they rest on
      for (gg in unique(g)) {
        k <- jj[g == gg]
        rp_all[[length(rp_all) + 1L]] <- list(species = sp, report = paste(R$report[k], collapse = " + "), work = R$work[k[1]],
          own = any(R$own[k]), relays = "", v = unname(rv[as.character(gg)]), w = unname(rw[as.character(gg)]),
          dbl = if (any(R$dbl[k] %in% "by_project")) "by_project" else "", rows = R$cv[k], items = unique(unlist(R$items[k])),
          teams = unique(unlist(R$teams[k])), roles = unique(unlist(R$roles[k])), ids = unlist(R$ids[k]), names = unique(unlist(R$names[k])),
          pubs = unique(unlist(R$pubs[k])))
      }
      ids <- unlist(R$ids[jj]); rps <- rep(paste(R$member[jj], R$report[jj]), lengths(R$ids[jj]))
      if (length(ids)) pp_all[[length(pp_all) + 1L]] <- data.frame(Dataset = ds, Species = sp, Variable = L, rep = rps,
                                                                 point_id = ids, dbl = rep(R$dbl[jj], lengths(R$ids[jj])),
                                                                 stringsAsFactors = FALSE)
      nm <- unique(unlist(R$names[jj]))
      if (length(nm)) nn_all[[length(nn_all) + 1L]] <- data.frame(Species = nm, Dataset = ds, stringsAsFactors = FALSE)
    }
    res <- res[!vapply(res, is.null, TRUE)]
    if (!length(res)) next
    df <- as.data.frame(lapply(setNames(cols, cols), function(cn) unlist(lapply(res, `[[`, cn), use.names = FALSE)), stringsAsFactors = FALSE)
    df$N_sources <- as.integer(df$N_sources)
    out[[L]] <- df; drows[[L]] <- df; dval[[L]] <- dv_sp
    drep[[L]] <- dp_rt_cols(rp_all)
    pts[[L]] <- if (length(pp_all)) do.call(rbind, pp_all) else NULL
    nms[[L]] <- if (length(nn_all)) unique(do.call(rbind, nn_all)) else NULL
  }
  ## a derived label named member_only (step 29) is computed for the labels that name it, not served on its own
  mo_all <- unique(der$member[tolower(der$member_only) == "yes"])
  srv <- setdiff(names(out), mo_all)
  out <- out[srv]; pts <- pts[intersect(names(pts), srv)]; nms <- nms[intersect(names(nms), srv)]
  res <- if (length(out)) do.call(rbind, unname(out)) else {
    z <- as.data.frame(setNames(rep(list(character(0)), length(cols)), cols), stringsAsFactors = FALSE)
    z$Value_num <- numeric(0); z$N_sources <- integer(0); z }
  rownames(res) <- NULL
  res <- res[order(res$Species, res$Variable, method = "radix"), , drop = FALSE]
  pp <- Filter(Negate(is.null), pts); nn <- Filter(Negate(is.null), nms)
  attr(res, "points") <- if (length(pp)) do.call(rbind, unname(pp)) else NULL
  attr(res, "species_names") <- if (length(nn)) unique(do.call(rbind, unname(nn))) else dp_derived_names
  attr(res, "member_only") <- setdiff(mo_all, unique(der$label))
  res
}

dp_write_points <- function(p, out_dir) {
  f <- file.path(out_dir, "datapoints.csv.gz"); tmp <- paste0(f, ".tmp")
  q <- p; q$value <- dp_fmt(q$value)
  con <- gzfile(tmp, open = "wb", compression = 9)
  utils::write.csv(q[order(q$item, q$source_row, q$trait, method = "radix"), ], con, row.names = FALSE, na = "", fileEncoding = "UTF-8")
  close(con)
  if (!file.rename(tmp, f)) stop("Could not move ", f, " into place", call. = FALSE)
  invisible(f)
}
