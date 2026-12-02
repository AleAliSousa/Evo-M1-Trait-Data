# Norberg_Siesjö_1974_TableIII

Norberg, K., & Siesjö, B. K. (1974). Quantitative Measurement of Blood Flow and Oxygen Consumption in the Rat Brain. Acta Physiologica Scandinavica, 91, 154–164. https://doi.org/10.1111/j.1748-1716.1974.tb05671.x

## Source and observations

Table III on p. 159 gives three normocapnic groups and three measurements. The frozen grid preserves the complete caption and its definitions, the two-line measurement headings, group labels with animal counts, mean cells, standard errors and comparison symbols. The nine analysis rows report group means and SEM. The first column measures arterial minus superior sagittal sinus oxygen content in volume percent. Cerebral blood flow is in mL blood per 100 g per minute. The authors calculated CMRO₂ from flow and the oxygen-content difference. Those means describe predominantly cortical cerebral venous drainage. Multiplying the rounded group means cannot reconstruct an individual animal’s oxygen use.

Group I reproduces the normocapnic Wistar series of Eklöf et al. (1973). Their Table I on p. 588 identifies six animals and reports AVD 10.3 ± 0.4, CBF 100 ± 3 and CMRO₂ 10.2 ± 0.3. All three match this table, including the uncertainties. They represent one cohort across the two publications. [Original study](https://doi.org/10.1111/j.1748-1716.1973.tb05489.x)

Groups II and III are the seven non-starved and eight starved Sprague Dawley rats from the present study. The group III AVD cell reads `7.13**±0.3`. The authors mark comparisons of II to I and III to I using one asterisk for p < 0.05 and two for p < 0.01. No significance marks are printed on CMRO₂. All three outcomes within a group share the same animals. On p. 155 the authors describe male rats, divinyl ether induction for Wistar and halothane induction for Sprague Dawley, followed by 70% N₂O and 30% O₂. Group III was deprived of food for 24–28 hours with access to water. Strain, induction and feeding conditions matter to comparisons.

## Files and rebuild

The [snapshot](Norberg_Siesjö_1974_TableIII_snapshot.csv) is a transcription of the published table. Row and column numbers in the analysis are one-based positions in that grid, including the caption and headings. `source_record`, `source_column_number` and `as_printed` identify each source cell. A line break inside a quoted cell belongs to that CSV record. Empty continuation cells preserve the source headings’ span.

Run `Rscript "Norberg_Siesjö_1974/Norberg_Siesjö_1974_TableIII.R"` from the repository root. The [reader](Norberg_Siesjö_1974_TableIII.R) writes the [analysis CSV](Norberg_Siesjö_1974_TableIII.csv) and the [registered public TSV](../__Public/comparative-data/10.1111%252Fj.1748-1716.1974.tb05671.x_TableIII.tsv). The [measurement definitions](reference_tables/Norberg_Siesjö_1974_TableIII_definitions.csv) describe units and observation levels. The [reference key](reference_tables/Norberg_Siesjö_1974_TableIII_references.csv) identifies the original studies cited in the analyzed rows.

The source-library filename is `Norberg-1974-Quantitative measurement of blood.pdf`. Its SHA-256 is `6176cdc873ffcb72fa00e16ad8fbc88a642307a56251a02c653b81d5180ecda0`. The transcription was checked against the rendered original page on 2 December 2026. Human visual signoff is pending.
