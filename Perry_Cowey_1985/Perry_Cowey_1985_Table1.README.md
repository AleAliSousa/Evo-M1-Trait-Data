# Perry_Cowey_1985_Table1

Perry, V. H., & Cowey, A. (1985). The ganglion cell and cone distributions in the monkey's retina: Implications for central magnification factors. Vision Research, 25, 1795–1810. https://doi.org/10.1016/0042-6989(85)90004-5

## Source and frozen evidence

Printed p. 1801, PDF p. 6. The original PDF is `source_library/text_snapshot_audit/Perry-1985-The ganglion cell and cone distribu.pdf` in the restricted source library. SHA-256 `d017772a67b05350b0424fc31eaf0934b6d392d6d68e4cdd20723119e859799f`. The item reader uses the [frozen printed grid](Perry_Cowey_1985_Table1_snapshot.csv).

Each of the 10 retinal entries gives tissue shrinkage and peak foveal cone density corrected for shrinkage. The counting area is a 90 × 90 µm square centred on the region of highest density. The printed species headings span blocks. The snapshot keeps those headings on separate lines, the retina identifiers in the species column, the unheaded space used for the mean label, and the spacing estimates together in their printed cell.

The analysis contains **29 rows**. There are 10 density and 10 shrinkage measurements from individual retinal entries, three printed species mean densities and six species-level spacing estimates. For spacing, the unbracketed value assumes square packing and the parenthesized value assumes hexagonal packing. The two values are alternative geometries for the same mean density. The column `retina_as_printed` retains the row label, including both occurrences of `Mf AR`. They have different shrinkage and count values; their separate source rows identify them. The source does not explain the repeated identifier.

For a retinal measurement, `n` is one retinal entry. For a mean or spacing estimate, `n` is the number of retinal entries in that species block (2, 4 and 4 respectively). Several retinas can come from the same animal. The source gives no sampling error for these densities or separations. Recomputing the means from the retinal rows gives 140,450, 100,400 and 191,425 cones/mm², each within 50 of its printed mean. All three species blocks and all numerical cells are included.

## Build and verify

Run `Rscript --vanilla Perry_Cowey_1985/Perry_Cowey_1985_Table1.R` from the repository root. The [reader](Perry_Cowey_1985_Table1.R) writes the [analysis CSV](Perry_Cowey_1985_Table1.csv) and the [registered public TSV](../__Public/comparative-data/10.1016%252F0042-6989%2885%2990004-5_Table1.tsv). `source_snapshot_row` is the physical CSV record counted from one, including captions and headings. `source_record` is the ordinal within the measurement and summary rows. `source_column` and `as_printed` locate the source cell and preserve its text. [Measurement definitions](reference_tables/Perry_Cowey_1985_Table1_definitions.csv)

Assistant comparison against the source page image, 2 December 2026. Independent human visual signoff is pending.
