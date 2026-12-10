# Run from the repo root: Rscript _checks/shiny_species_regression.R
# Uses local canonical data only; does not rebuild or change any data files.
# 2026-10-31: brain-size predictor renamed from `Brain_Mass_mass_or_volume (g)` (dropped from the app on
# 2026-10-29, mixed-basis records go to review) to the pooled basis label `Brain mass (measured or estimated from volume) (g)`.
library(testthat)
Sys.setenv(EVOM1_SOURCE = "local")
repo <- normalizePath(getwd())
setwd(file.path(repo, "__ShinyApp"))
app <- new.env(parent = globalenv())
lines <- readLines("app.R")
eval(parse(text = lines[seq_len(grep("^shinyApp\\(", lines) - 1L)]), app)
# The app shows mammals only (owner, 3 December 2026). Taxonomy tests that look up
# other animals or labels with no order read every compiled label: the species
# shown plus those left out (app$left_out_species).
full_index <- rbind(app$species_index[c("Species", "Order", "Order_basis")],
                    app$left_out_species[c("Species", "Order", "Order_basis")])
full_order <- setNames(full_index$Order, full_index$Species)

test_that("taxonomy fallback is explicit and never resolves conflicting genera", {
  tx <- data.frame(Species = c("A one", "B one", "B two"), Order = c("First", "First", "Second"))
  x <- app$build_species_index(c("A one", "A two", "B three", "C one"), tx)
  expect_equal(x$Order, c("First", "First", "Unknown", "Unknown"))
  expect_match(x$Order_basis[2], "Inferred")
  tx <- data.frame(Species = c("Tree swallow", "Tree shrew"),
                   Order = c("Passeriformes", "Scandentia"), Genus = c("Tachycineta", "Tupaia"))
  x <- app$build_species_index(c("Tree swallow", "Tree shrew", "Tree unknown", "Tupaia new"), tx)
  expect_equal(x$Order[match(c("Tree swallow", "Tree shrew", "Tree unknown", "Tupaia new"), x$Species)],
               c("Passeriformes", "Scandentia", "Unknown", "Scandentia"))
})

test_that("coverage counts zeros and categories, not blank values or duplicates", {
  a <- "Body_Mass (g)"
  b <- "Activity_pattern (category)"
  expect_true(all(c(a, b) %in% app$meas_labels))
  d <- data.frame(Species = c("A one", "A one", "B two", "B two", "C three", "C three"),
                  Variable = c(a, a, a, b, a, b), Value = c("0", "0", "", "Diurnal", NA, " "))
  t <- app$trait_coverage(d, c("A one", "B two", "C three"))
  expect_equal(t$Species_with_data, c(1L, 1L))
  expect_equal(t$Selected_species, c(3L, 3L))
  expect_equal(nrow(app$trait_coverage(d, c("A one", "B two"), shared = TRUE)), 0L)
  m <- app$trait_value_matrix(d, c("A one", "B two"), c(a, b))
  expect_equal(m[["A one"]], c("0", NA))
  expect_equal(m[["B two"]], c(NA, "Diurnal"))
})

test_that("all Ctenomys records remain available under Rodentia", {
  sp <- grep("^Ctenomys ", app$sp_choices, value = TRUE)
  expect_gte(length(sp), 60L)
  expect_true(all(app$tax_order[sp] == "Rodentia"))
  t <- app$trait_coverage(app$compiled, sp)
  # 41 until 24 November 2026: EltonTraits genus and family averages (13 diet labels
  # for Ctenomys) are not served since then (owner's decision, commit 346a5cd).
  # 29 since step 34 (8 December 2026): the three Zhu 2023 Yes/No flags (Solitary, Pair, Group living; derivable from Social_organization) are retired; 32 before
  # 28 since step 35 (9 December 2026): Sexual_maturity_age is retired and Ctenomys opimus had no other maturity value; 29 after step 34, 32 before
  expect_gte(nrow(t), 28L)
  expect_true(all(t$Species_with_data <= length(sp)))
  shared <- app$trait_coverage(app$compiled, sp, shared = TRUE)
  expect_true(all(shared$Species_with_data == length(sp)))
  cat(sprintf("Ctenomys: %d species, %d traits, %d shared traits\n", length(sp), nrow(t), nrow(shared)))
})

test_that("published taxonomy completes orders across mammals and other animals", {
  expected <- c("Rhinopoma microphyllum" = "Chiroptera", "Nycteris thebaica" = "Chiroptera",
                "Craseonycteris thonglongyai" = "Chiroptera", "Thyroptera tricolor" = "Chiroptera",
                "Hirundo rustica" = "Passeriformes", "Camponotus herculeanus" = "Hymenoptera",
                "Tree shrew" = "Scandentia", "Lepomis macrochirus" = "Centrarchiformes")
  expect_equal(unname(full_order[names(expected)]), unname(expected))
  expect_true(all(nzchar(full_index$Order_basis[match(names(expected), full_index$Species)])))
})

test_that("NCBI gaps continue to other authorities and disambiguate full species", {
  expected <- c("Laonastes aenigmamus" = "Rodentia", "Nesophontes edithae" = "Eulipotyphla",
                "Acanthaster planci" = "Valvatida", "Myomys daltoni" = "Rodentia")
  # Myomys daltoni is served as Praomys daltoni (NCBI homotypic synonym, step 20):
  # the printed name is looked up through the app's served-name map.
  expect_equal(unname(full_order[app$unalias(names(expected))]), unname(expected))
  basis <- app$species_index$Order_basis[match("Laonastes aenigmamus", app$species_index$Species)]
  expect_match(basis, "https://www.ncbi.nlm.nih.gov/Taxonomy/")
  # Step 38 (owner, 10 December 2026): "Ariadne ariadne" had one value, a Haarlem family-mean body mass (a stand-in, not served), so it is no
  # longer a species of the table; "Hasora chromus" (order inferred from its genus, as Ariadne ariadne's was) takes its place.
  expect_equal(unname(full_order[c("Hasora chromus", "Sergia grandis")]),
               c("Lepidoptera", "Decapoda"))
  # The bare label "Aloutta palliata" is no longer in the compiled table; its subspecies
  # label keeps the reviewed spelling query (_keys/navigation_label_queries.csv). "L. chrysomelas"
  # (Redin-Hurtado et al. 2023 Table 1's abbreviation) is filed under Leontopithecus chrysomelas
  # since step 24 (a species-key row), so it is no longer a species of its own.
  # Step 36 (owner, 9 December 2026): "Ariadne ariadne ariadne" and "Aloutta palliata palliata" are filed as subspecies of Ariadne ariadne and
  # Alouatta palliata, and "Possum" is Trichosurus vulpecula (Meyer 1981 names the species), so they are no longer labels: the lookups use the species.
  expect_equal(unname(app$tax_order[c("Adapis parisiensis", "Trichosurus vulpecula", "Alouatta palliata")]),
               c("Primates", "Diprotodontia", "Primates"))
  expect_false("L. chrysomelas" %in% app$species_index$Species)
  fallback <- app$species_index$Order_basis[match("Adapis parisiensis", app$species_index$Species)]
  expect_match(fallback, "GBIF")
  # "not specified" was a Body row whose species column held a note; since step 26 the route reads the table's species
  # column, so the label is no longer in the compiled table.
  # "Neocortex" was a Brain mass label (Kruska & Roehrs 1974 Table 2 printed structure names where the species
  # goes); since step 28 those values are filed under Sus scrofa (Brain mass track), so it is no label at all.
  expect_false("Neocortex" %in% names(full_order))
  expect_false("not specified" %in% app$species_index$Species)
  expect_false(any(c("Acanthaster planci", "Neocortex") %in% app$species_index$Species))
})

test_that("regression bibliography stays attached to its measurement and finite records", {
  catalogue <- data.frame(item_name = c("Y_item", "X_item", "Control_item", "Bad_item"),
    file = c("Y;doi.tsv", "X.tsv", "Control.tsv", "Bad.tsv"), publication = paste0("Paper", 1:4),
    citation = paste0("Reference ", 1:4), url = paste0("https://example.org/", 1:4))
  d <- data.frame(Species = "Test one", Variable = c("Y", "X", "Control", "Y"),
    Value_num = c(1, 2, 3, NA), Items = c("Y_item", "X.tsv", "Paper3", "Bad_item"),
    Source = "Recorded source", Teams = "Contributor", Source_details = "Original references")
  sp <- data.frame(Species = "Test one", Y = 1, X = 2, Control = 3)
  out <- app$regression_sources(sp, c("Y", "X", "Control"), d, catalogue)
  expect_equal(out$Y_References, "Reference 1")
  expect_equal(out$X_References, "Reference 2")
  expect_equal(out$Control_References, "Reference 3")
  expect_equal(out$X_Reference_URLs, "https://example.org/2")
  expect_equal(out[names(sp)], sp)
  d$Items <- "Contributor"
  expect_equal(app$regression_sources(sp, "Y", d, catalogue)$Y_References, "")
  expect_equal(nrow(app$measurement_reference_columns(d[FALSE, ], catalogue)), 0L)
  expect_equal(app$measurement_references("Y;doi.tsv; X.tsv", "", catalogue)[["References"]],
               "Reference 1 | Reference 2")
})

test_that("OLS adjustment agrees with lm and handles degenerate samples", {
  set.seed(12)
  w <- data.frame(Species = paste("Test", 1:40), Order = "Test",
                  x = rnorm(40), size = rnorm(40))
  w$y <- 2 + 0.7 * w$x + 1.6 * w$size + rnorm(40, sd = 0.3)
  f <- app$reg_fit(w, "y", "x", "size", FALSE, "OLS")
  expected <- lm(y ~ x + size, w)
  expect_null(f$err)
  expect_equal(f$coef$Estimate, unname(coef(expected)), tolerance = 1e-10)
  expect_equal(unname(coef(lm(ry ~ rx, f$av))[2]), f$slope, tolerance = 1e-10)
  plain <- app$reg_fit(f$species, "y", "x", character(), FALSE, "OLS")
  expect_equal(plain$n, f$n)
  w$size <- w$x
  expect_match(app$reg_fit(w, "y", "x", "size", FALSE, "OLS")$err, "collinear")
  w$size <- 1
  expect_match(app$reg_fit(w, "y", "x", "size", FALSE, "OLS")$err, "No variation")
  expect_match(app$reg_fit(w[1:3, ], "y", "x", character(), FALSE, "OLS")$err, "Only 3")
})

test_that("sample audit agrees with log and tree exclusions", {
  w <- data.frame(Species = c("A one", "B two", "C three", "D four"), Order = "Test",
                  y = c(1, 2, 3, 4), x = c(2, NA, 0, 5), size = c(3, 4, 5, Inf))
  a <- app$regression_audit(w, c("y", "x", "size"), TRUE, "OLS")
  expect_equal(a$Status, c("Included", "Missing / non-finite measurement", "Non-positive under log10", "Missing / non-finite measurement"))
  expect_equal(a$Missing_variables, c("", "x", "", "size"))
  expect_equal(app$regression_audit(w, c("y", "x", "size"), FALSE, "OLS")$Status[3], "Included")
  a <- app$regression_audit(w, c("y", "x", "size"), TRUE, "Brownian", list(tip.label = "Other_species"))
  expect_equal(a$Status[1], "No matching tree tip")
})

test_that("server selectors, species subsets and model comparison work together", {
  shiny::testServer(app$server, {
    session$setInputs(e_order = "Rodentia", e_genus = "Ctenomys", e_coverage = "any",
                      r_y = "Neocortex_Vol.mm3", r_x = "Brain mass (measured or estimated from volume) (g)",
                      r_control = "body", r_body = "Body_Mass (g)", r_log = TRUE,
                      r_method = "OLS", r_clade = "All", r_cohort = "")
    expect_gte(length(e_selected()), 60L)
    expect_gte(nrow(e_traits()), 28L) # 41 until 24 November 2026, 32 until step 34, 29 until step 35 (see the Ctenomys test)
    session$setInputs(e_species = c("Ctenomys talarum", "Ctenomys australis"), e_coverage = "all")
    expect_equal(length(e_selected()), 2L)
    expect_true(all(e_traits()$Species_with_data == 2L))
    expect_setequal(unique(e_values()$Species), e_selected())
    expect_no_error(output$e_traits)
    expect_no_error(output$e_matrix)
    exported <- read.csv(output$e_coverage_download)
    expect_equal(unique(exported$Selected_species_names), paste(e_selected(), collapse = "; "))
    expect_setequal(unique(read.csv(output$e_download)$Species), e_selected())
    session$setInputs(e_domain = "not a domain")
    expect_equal(nrow(e_traits()), 0L)
    expect_no_error(output$e_traits)
    session$setInputs(e_domain = character(), e_species = "Ctenomys talarum")
    expect_no_error(output$e_traits)
    session$setInputs(e_order = "Primates")
    expect_length(e_selected(), 0L) # stale genus/species cannot leak across orders
    session$setInputs(e_order = "", e_genus = character(), e_species = character())
    expect_length(e_selected(), 0L)
    f <- r_ok()
    expect_true(paste0(input$r_body, "_References") %in% names(r_export()))
    expect_equal(r_export()[names(f$species)], f$species)
    expect_equal(sum(r_audit()$Status == "Included"), f$n)
    expect_equal(r_unadjusted()$n, f$n)
    expect_no_error(output$r_adjustment)
    expect_equal(sum(read.csv(output$r_audit_download)$Status == "Included"), f$n)
    session$setInputs(r_species_filter = c("Ctenomys talarum", "Ctenomys australis"))
    expect_setequal(r_scope(), c("Ctenomys talarum", "Ctenomys australis"))
    expect_match(r_fit()$err, "Only")
    session$setInputs(r_clade = "Primates")
    expect_length(r_scope(), 0L)
    expect_equal(nrow(r_audit()), 0L)
    expect_match(r_fit()$err, "Only 0")
  })
})

test_that("PGLS uses the same eligible species for the unadjusted comparison", {
  skip_if_not(app$have_phylo_pkgs)
  old_tree <- app$tree; old_ready <- app$tree_ready
  on.exit({ app$tree <- old_tree; app$tree_ready <- old_ready }, add = TRUE)
  set.seed(5)
  app$tree <- ape::rtree(18)
  app$tree$tip.label <- paste0("Test_species", 1:18)
  app$tree_ready <- TRUE
  w <- data.frame(Species = gsub("_", " ", app$tree$tip.label), Order = "Test",
                  x = runif(18, 1, 10), size = runif(18, 1, 10))
  w$y <- 1 + 0.5 * w$x + w$size + rnorm(18)
  for (method in c("Brownian", "Pagel")) {
    f <- app$reg_fit(w, "y", "x", "size", FALSE, method)
    expect_null(f$err)
    expect_equal(f$n, 18L)
    simple <- app$reg_fit(f$species, "y", "x", character(), FALSE, method)
    expect_null(simple$err)
    expect_setequal(simple$species$Species, f$species$Species)
  }
})

# Passive curation report: preserve unresolved labels, including malformed
# source labels, so they can be traced to the merge that supplied them.
test_that("the app shows mammals only (owner, 3 December 2026)", {
  expect_true(all(app$species_index$Order %in% app$mammal_orders))
  expect_true(all(app$compiled$Species %in% app$species_index$Species))
  expect_false(any(app$left_out_species$Species %in% app$compiled$Species))
  expect_true(all(c("Homo sapiens", "Mus musculus", "Loxodonta africana") %in% app$compiled$Species))
})
# Since 3 December 2026 the app shows mammals only, so the labels with no order
# are among the species it leaves out (app$left_out_species, with datasets).
lo <- app$left_out_species
unknown <- lo[lo$Order == "Unknown", c("Species", "Genus", "Order", "Order_basis", "Datasets")]
write.csv(unknown, file.path(repo, "_checks/shiny_taxonomy_unresolved.csv"), row.names = FALSE)
