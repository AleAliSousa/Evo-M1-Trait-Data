# Keep differently headed source sections stacked, with each section's own
# columns. Joining their columns belongs in the item reader, not its snapshot.
sectioned_source_grid <- function(data, sections, caption) {
  widths <- vapply(sections, function(s)
    length(s$text) + length(s$num) + as.integer(s$status) + as.integer(s$notes), 0L)
  width <- max(widths)
  pad <- function(x) { length(x) <- width; x[is.na(x)] <- ""; x }
  out <- list(pad(caption))
  for (name in names(sections)) {
    spec <- sections[[name]]
    cols <- c(spec$text, if (spec$status) "Status", spec$num,
              if (spec$notes) "Notes")
    part <- data[data$section == name, cols, drop = FALSE]
    out[[length(out) + 1L]] <- pad(name)
    out[[length(out) + 1L]] <- pad(cols)
    for (i in seq_len(nrow(part)))
      out[[length(out) + 1L]] <- pad(unname(as.character(part[i, ])))
    out[[length(out) + 1L]] <- pad(character())
  }
  do.call(rbind, out)
}

read_sectioned_source_grid <- function(path, sections, expected_rows) {
  grid <- read.csv(path, header = FALSE, check.names = FALSE,
                   colClasses = "character", na.strings = character(), fill = TRUE,
                   stringsAsFactors = FALSE, encoding = "UTF-8")
  starts <- which(grid[[1]] %in% sections)
  stopifnot(length(starts) == length(sections),
            identical(grid[[1]][starts], sections))
  out <- list()
  for (k in seq_along(starts)) {
    a <- starts[k]; b <- if (k < length(starts)) starts[k + 1L] - 1L else nrow(grid)
    header <- as.character(unlist(grid[a + 1L, ], use.names = FALSE))
    used <- which(nzchar(header))
    stopifnot(length(used) > 1L, used[1] == 1L,
              !anyDuplicated(header[used]))
    body <- grid[seq.int(a + 2L, b), used, drop = FALSE]
    body <- body[nzchar(body[[1]]), , drop = FALSE]
    names(body) <- header[used]
    body$section <- sections[k]
    out[[k]] <- body
  }
  cols <- unique(unlist(lapply(out, names), use.names = FALSE))
  cols <- c("section", intersect("Class", cols), setdiff(cols, c("section", "Class")))
  out <- lapply(out, function(x) {
    x[setdiff(cols, names(x))] <- ""
    x[cols]
  })
  result <- do.call(rbind, out)
  rownames(result) <- NULL
  stopifnot(nrow(result) == expected_rows)
  result
}
