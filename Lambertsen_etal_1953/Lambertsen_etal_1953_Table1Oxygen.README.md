# Lambertsen_etal_1953_Table1Oxygen

Lambertsen, C. J., Kough, R. H., Cooper, D. Y., Emmel, G. L., Loeschcke, H. H., & Schmidt, C. F. (1953). Oxygen Toxicity. Effects in Man of Oxygen Inhalation at 1 and 3.5 Atmospheres Upon Blood Gas Transport, Cerebral Circulation and Cerebral Metabolism. Journal of Applied Physiology, 5, 471–486. https://doi.org/10.1152/jappl.1953.5.9.471

## Source and observations

Table 1 on p. 476 reports average values from three distinct groups of healthy men. The snapshot preserves all 27 measurement rows, five sections, the stacked column headings, printed dashes and both significance footnotes. A caret before a symbol denotes a superscript (comparison with the variability of group I). An underscore denotes a subscript (1-atm versus 3.5-atm oxygen effects). A cell may contain both, for example `26.0^*_*`. The two air headings in group I are printed identically.

The analysis selects the cerebral oxygen-consumption row. In each group, the two measurements came from the same men. Group I breathed air twice, an hour apart (n = 8). Group II breathed air and then oxygen at atmospheric pressure (n = 8). Group III breathed air and then oxygen at 3.5 atmospheres (n = 7). The second minus first differences are printed alongside the means. The reader preserves the signed source cells and checks all three differences at the precision of the table. The authors give no uncertainty or significance symbols for this row. Each difference and both period means share one `study_group`.

On pp. 473–474 the authors describe the three separate series, the fasting and supine conditions and the adapted nitrous-oxide method using femoral arterial and internal jugular bulb blood. The table’s cc per 100 g per minute are expressed as mL O₂ per 100 g per minute. Individual blood-gas rows have different sample sizes. Sokoloff’s 1959 review repeats the cerebral **blood-flow** means from groups II and III. They belong to these same men and describe a different measurement. [Sokoloff item](../Sokoloff__1959/Sokoloff__1959_Table1CBF.README.md)

## Files and rebuild

The [snapshot](Lambertsen_etal_1953_Table1Oxygen_snapshot.csv) is a transcription of the published table. Row and column numbers in the analysis are one-based positions in that grid, including the caption and headings. `source_record`, `source_column_number` and `as_printed` identify each source cell. A line break inside a quoted cell belongs to that CSV record. Empty continuation cells preserve the source headings’ span.

Run `Rscript "Lambertsen_etal_1953/Lambertsen_etal_1953_Table1Oxygen.R"` from the repository root. The [reader](Lambertsen_etal_1953_Table1Oxygen.R) writes the [analysis CSV](Lambertsen_etal_1953_Table1Oxygen.csv) and the [registered public TSV](../__Public/comparative-data/10.1152%252Fjappl.1953.5.9.471_Table1Oxygen.tsv). The [measurement definitions](reference_tables/Lambertsen_etal_1953_Table1Oxygen_definitions.csv) describe units and observation levels.

The source-library filename is `Lambertsen-1953-Oxygen toxicity; effects in ma.pdf`. Its SHA-256 is `f7e510704e5547d8bc1f3eb04243d43be05df4b7ce1e5dc168a5fef6a670bebf`. The transcription was checked against the rendered original page on 2 December 2026. Human visual signoff is pending.
