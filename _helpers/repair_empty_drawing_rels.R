# openxlsx 4.2.8 writes drawing/VML relationships even when this workbook has
# no drawings. Remove those dangling links so the saved grid opens normally.
repair_empty_drawing_rels <- function(path, dimension = NULL) {
  stopifnot(file.exists(path), requireNamespace("zip", quietly = TRUE))
  d <- tempfile("snapshot_xlsx_")
  dir.create(d)
  on.exit(unlink(d, recursive = TRUE), add = TRUE)
  utils::unzip(path, exdir = d)
  rel <- file.path(d, "xl", "worksheets", "_rels", "sheet1.xml.rels")
  if (!file.exists(rel)) return(invisible(path))
  value <- paste(readLines(rel, warn = FALSE), collapse = "")
  for (kind in c("drawing", "vmlDrawing")) {
    value <- gsub(paste0('<Relationship[^>]+Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/',
                         kind, '"[^>]*/>'), "", value, perl = TRUE)
  }
  writeLines(value, rel, useBytes = TRUE)
  if (!is.null(dimension)) {
    stopifnot(length(dimension) == 1L, grepl("^[A-Z]+[1-9][0-9]*$", dimension))
    sheet <- file.path(d, "xl", "worksheets", "sheet1.xml")
    xml <- paste(readLines(sheet, warn = FALSE), collapse = "")
    stopifnot(grepl('<dimension ref="A1"/>', xml, fixed = TRUE))
    xml <- sub('<dimension ref="A1"/>', paste0('<dimension ref="A1:', dimension, '"/>'),
               xml, fixed = TRUE)
    writeLines(xml, sheet, useBytes = TRUE)
  }
  fixed <- tempfile("snapshot_xlsx_", fileext = ".xlsx")
  on.exit(unlink(fixed), add = TRUE)
  zip::zipr(fixed, files = c("[Content_Types].xml", "_rels", "docProps", "xl"),
            root = d, mode = "mirror")
  stopifnot(file.copy(fixed, path, overwrite = TRUE))
  invisible(path)
}
