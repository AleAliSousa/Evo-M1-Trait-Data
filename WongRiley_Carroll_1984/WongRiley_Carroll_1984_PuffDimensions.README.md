# WongRiley_Carroll_1984_PuffDimensions

Wong-Riley, M., & Carroll, E. W. (1984). Effect of impulse blockage on cytochrome oxidase activity in monkey visual system. Nature, 307, 262–264. [Published article](https://doi.org/10.1038/307262a0)

## Source and frozen evidence

Printed p. 263 (PDF p. 2), left-column paragraph on normal striate cortex, reports one approximate dimension pair for cytochrome-oxidase-rich puffs. The Fig. 3a caption on the same page places the sections tangentially in laminae II–III. The Methods on p. 262 (PDF p. 1) identify one *Macaca mulatta* and one *M. fascicularis* control.

The paper is held as `Wong-Riley-1984-Effect of impulse blockage on.pdf` in the restricted source library. Each [frozen record](WongRiley_Carroll_1984_PuffDimensions_snapshot.csv) carries its primary location and stable `source_id`. Its `passage_ids` refer to the [keyed source passages](reference_tables/WongRiley_Carroll_1984_PuffDimensions_source_passages.csv), which preserve wording, separate locations and the role of each excerpt. Line wraps and printing conventions are normalized for transcription.

## Analysis and scope

The analysis expands a single source record to two components in printed order, 262 and 377 µm. Both rows share the same `source_id`. The paper gives neither anatomical axis names nor a puff-level denominator or separate values by species. `Species = Macaca sp.` keeps the report at its original taxonomic resolution. No pool or mean over the two control animals is specified. Puff spacing, treated tissue, and the micrographs’ geometry are outside the extract.

The [field definitions](reference_tables/WongRiley_Carroll_1984_PuffDimensions_definitions.csv) describe the measurement and its provenance. `source_record` counts data rows in the frozen CSV starting at one, excluding the header. `source_column` identifies the corresponding frozen field. Human source signoff is pending.

## Build

From the repository root run `Rscript WongRiley_Carroll_1984/WongRiley_Carroll_1984_PuffDimensions.R`. The [reader](WongRiley_Carroll_1984_PuffDimensions.R) validates the passage links and produces the [local analysis CSV](WongRiley_Carroll_1984_PuffDimensions.csv) and [public TSV](../__Public/comparative-data/10.1038%252F307262a0_PuffDimensions.tsv).
