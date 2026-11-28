# MorroghBernard_etal_2008_Table8.2

Morrogh-Bernard, H. C., Husson, S. J., Knott, C. D., Wich, S. A., van Schaik, C. P., van Noordwijk, M. A., Lackman-Ancrenaz, I., Marshall, A. J., Kanamori, T., Kuze, N., & bin Sakong, R. (2008). Orangutan activity budgets and diet: A comparison between species, populations and habitats. In S. A. Wich et al. (Eds.), Orangutans: Geographic Variation in Behavioral Ecology and Conservation (pp. 119–134). Oxford University Press. https://doi.org/10.1093/acprof:oso/9780199213276.003.0008

Source: /Users/crossmodal/Library/CloudStorage/OneDrive-AllenInstitute/Species/Evo-M1-Trait-Data/MorroghBernard_etal_2008/Morrogh-Bernard-2009-Orangutan activity budget.pdf. Locus: PDF p.6 / printed p.124. Source table snapshot: `MorroghBernard_etal_2008_Table8.2_snapshot.csv` and `MorroghBernard_etal_2008_Table8.2_snapshot_notes.txt`. Caption/footnotes, original table order, labels and empty cells are retained. Extraction and machine visual check: Codex, 2026-10-21; this is not an owner/RA check. Owner visual check remains pending for transcribed sources. 36 snapshot rows; grain: site × statistic × food category.

Preserve site, year, sex/age, taxonomic labels and study sources. Do not turn active-period length into measured sleep duration.

Table 8.2. Orangutan diet at eight sites (caption says eight; nine are printed). Both an overall figure and the mean are presented. As different studies use different methods for calculating means, we presented ranges in three 
different ways: (1) monthly ranges are the highest and lowest monthly values recorded; (2) trimester ranges are the highest and lowest values for 
3-month periods; (3) Values for low fruit are the mean value of all months classed as low fruit, ditto for high fruit. Monthly ranges were larger than 
trimester ranges in all cases. Three studies have combined flowers with other categories, marked as (inc. fl) in the table.
1 Fox et al. (2004); 2 Wich  et al. (2006a); 3 Galdikas (1988); 4 Rodman, (1988); 5 estimated from Fig. 19 in MacKinnon (1974).


Reader: `MorroghBernard_etal_2008_Table8.2.R`. Numeric fields are derived explicitly; raw source cells remain available. Source_row links the analysis back to the snapshot. Published contextual information, if needed, is kept separately in reference_tables/MorroghBernard_etal_2008_Table8.2_context.csv and joined by Source_row. No taxa are inferred from genus-only examples. Source-specific records must not be pooled as independent observations with reused compilations.

Build uses Item name and Item encoded from the registry. During owner registration use DATASET_REGISTRY=ManyPrimates__2022/ManyPrimates_all_items_build_registry.xlsx. Routine registry insertion remains the owner's step. Public TSV is written only under __Public/comparative-data.

## Layout audit, 2026-11-28

The former snapshot repeated `Site` on every diet statistic row and split
`Site and range` into two columns. The restored seven-column table has each
site as a group row, then its printed Mean and range rows. The R reader fills
site labels and expands food categories for analysis. Run
`Rscript MorroghBernard_etal_2008/MorroghBernard_etal_2008_Table8.2.R`;
the analysis CSV SHA-256 remained `47687c740e899a591235ed7c7fd4f329d29f52402cee9904a6ead77bfd355b0c`.
