# Altenburg_etal_1969_Table2CMRO2

Altenburg, B. M., Michenfelder, J. D., & Theye, R. A. (1969). Acute Tolerance to Thiopental in Canine Cerebral Oxygen Consumption Studies. Anesthesiology, 31, 443–448. https://doi.org/10.1097/00000542-196911000-00016

## Source and frozen evidence

Printed p. 444, PDF p. 2. The original PDF is `source_library/text_snapshot_audit/Altenburg-1969-Acute tolerance to thiopental i.pdf` in the restricted source library. SHA-256 `dc66a07eb56ed1dd8d2a084afad4c0b89fd0af7e299f294b6770b2271e65fc8b`. The item reader uses the [frozen printed grid](Altenburg_etal_1969_Table2CMRO2_snapshot.csv).

The snapshot preserves Table 2’s caption, two header tiers, nine group/time rows and three footnotes. It keeps mean and SE columns for cerebral oxygen consumption (CMRO₂), blood flow, arterial pressure, vascular resistance and sagittal-sinus oxygen tension. The two oxygen-tension cells for the injection group at 1 minute are blank in print. Source symbols † and ‡ stay attached to each value. The five-column [Table 1 design grid](reference_tables/Table1_groups.csv) preserves the three schedules, animal counts, thiopental units, means and SDs on the same source page.

The analysis contains the **nine CMRO₂ group means and their SEs**. The four neighboring measurements are available in the snapshot and fall outside this item’s registered measure. Each group contains five dogs. The times within a group are repeated observations on that group. Time zero in the injection–infusion group follows its earlier injection. The paper describes the venous drainage as coming from anterior, superior and lateral portions of both hemispheres (43% of total brain weight) and reports an epidural temperature of 37.0 ± 0.1 °C on p. 444.

`treatment_group`, `time_min` and `treatment_schedule` identify the observation. `design_snapshot_row` points into the Table 1 grid. `significance_as_published` expands the marks on the CMRO₂ mean only. A dagger denotes a paired comparison with that group’s 0-minute control. A double dagger denotes an unpaired comparison with the infusion group at the equivalent time. Both use P < 0.05. The 120-minute injection–infusion mean of 3.95 has both marks. All nine CMRO₂ mean/SE pairs match the original.

## Build and verify

Run `Rscript --vanilla Altenburg_etal_1969/Altenburg_etal_1969_Table2CMRO2.R` from the repository root. The [reader](Altenburg_etal_1969_Table2CMRO2.R) writes the [analysis CSV](Altenburg_etal_1969_Table2CMRO2.csv) and the [registered public TSV](../__Public/comparative-data/10.1097%252F00000542-196911000-00016_Table2CMRO2.tsv). `source_snapshot_row` is the physical CSV record counted from one, including captions and headings. `source_record` is the ordinal within the measurement and summary rows. `source_column` and `as_printed` locate the source cell and preserve its text. [Measurement definitions](reference_tables/Altenburg_etal_1969_Table2CMRO2_definitions.csv)

Assistant comparison against the source page image, 2 December 2026. Independent human visual signoff is pending.
