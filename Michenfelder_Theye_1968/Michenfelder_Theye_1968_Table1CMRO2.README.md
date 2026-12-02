# Michenfelder_Theye_1968_Table1CMRO2

Michenfelder, J. D., & Theye, R. A. (1968). Hypothermia: effect on canine brain and whole-body metabolism. Anesthesiology, 29, 1107–1112. https://doi.org/10.1097/00000542-196811000-00005

## Source and frozen evidence

Printed p. 1108, PDF p. 2. The original PDF is `source_library/text_snapshot_audit/Michenfelder-1968-Hypothermia_ effect on canin.pdf` in the restricted source library. SHA-256 `80fb0181fafb7c964be7c7b6f0a0e80971cbbc4d07d720a7f50f35e81d8f8829`. The item reader uses the [frozen printed grid](Michenfelder_Theye_1968_Table1CMRO2_snapshot.csv).

The snapshot preserves Table 1’s two column groups, Whole Body and Brain, including their distinct oxygen-rate units, both Q₁₀ columns, 10 numbered dogs, three summary rows and the Q₁₀ significance footnote. The printed dots in the whole-body columns for dogs 9 and 10 are retained. The Results on p. 1108 describe those whole-body determinations as technically unsatisfactory; the two dogs do have cerebral measurements.

The analysis contains **10 individual brain CMRO₂ estimates corrected to 37 °C and three published summaries**. Dog identity is in `dog_id`. `observation_level` distinguishes individual dogs from the cohort summary, and `n` counts dogs. The summary rows explicitly give the mean (4.48), SD (0.50) and SE (0.16) in mL O₂/100 g/min. On the SD and SE rows the dispersion is in `value`, with its type in `statistic`. All three summaries reproduce from the ten dog estimates at their printed precision.

The Methods on p. 1108 specify within-dog semilogarithmic extrapolation. The authors describe their venous-flow measurements as primarily representative of the cerebral cortex on p. 1110. The whole-body and Q₁₀ columns remain available in the snapshot and fall outside this item’s measurement scope. Table 3 on p. 1110 gives the same cohort’s **observed** normothermic mean of 4.56 (SE 0.19). The registered item uses the Table 1 temperature-corrected estimates. The observed and corrected values describe the same cohort.

## Build and verify

Run `Rscript --vanilla Michenfelder_Theye_1968/Michenfelder_Theye_1968_Table1CMRO2.R` from the repository root. The [reader](Michenfelder_Theye_1968_Table1CMRO2.R) writes the [analysis CSV](Michenfelder_Theye_1968_Table1CMRO2.csv) and the [registered public TSV](../__Public/comparative-data/10.1097%252F00000542-196811000-00005_Table1CMRO2.tsv). `source_snapshot_row` is the physical CSV record counted from one, including captions and headings. `source_record` is the ordinal within the measurement and summary rows. `source_column` and `as_printed` locate the source cell and preserve its text. [Measurement definitions](reference_tables/Michenfelder_Theye_1968_Table1CMRO2_definitions.csv)

Assistant comparison against the source page image, 2 December 2026. Independent human visual signoff is pending.
