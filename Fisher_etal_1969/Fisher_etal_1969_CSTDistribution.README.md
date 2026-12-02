# Fisher_etal_1969_CSTDistribution

Fisher, A. M., Harting, J. K., Martin, G. F., & Stuber, M. I. (1969). The origin, course and termination of corticospinal fibers in the armadillo (Dasypus novemcinctus mexicanus). Journal of the Neurological Sciences, 8, 347–361. [Published article](https://doi.org/10.1016/0022-510x(69)90117-8)

## Source and frozen evidence

Printed p. 358 (PDF p. 12), first Discussion paragraph, supplies five observations about corticospinal origins, furthest observed extent, predominant distributions from rostral and caudal cortex, and absence of detected degeneration in lamina IX. The Methods on pp. 347–348 (PDF pp. 1–2) identify nine selected operations and histological tracing of degenerating fibers. Of the nine animals, three had rostral lesions, four had caudal lesions, and the other two had different removals.

The paper is held as `Fisher-1969-The origin, course and termination.pdf` in the restricted source library. Each [frozen record](Fisher_etal_1969_CSTDistribution_snapshot.csv) carries its primary location and stable `source_id`. Its `passage_ids` refer to the [keyed source passages](reference_tables/Fisher_etal_1969_CSTDistribution_source_passages.csv), which preserve wording, separate locations and the role of each excerpt. Line wraps and printing conventions are normalized for transcription.

## Analysis and scope

Each `state` is a qualitative summary of the authors’ findings for *Dasypus novemcinctus mexicanus*. T6 is the most caudal spinal segment traced. The reports of predominant projections leave room for other terminations. The lamina IX statement describes non-detection following the cortical removals. `selected_series_n` and `lesion_group_n` describe study design. The number of animals in which each specific finding was established is unspecified. No fiber count, quantitative termination depth, or measurement from the histological figures is included. Dom et al. (1971) discusses differing anatomical interpretations.

The [field definitions](reference_tables/Fisher_etal_1969_CSTDistribution_definitions.csv) describe the measurement and its provenance. `source_record` counts data rows in the frozen CSV starting at one, excluding the header. `source_column` identifies the corresponding frozen field. Human source signoff is pending.

## Build

From the repository root run `Rscript Fisher_etal_1969/Fisher_etal_1969_CSTDistribution.R`. The [reader](Fisher_etal_1969_CSTDistribution.R) validates the passage links and produces the [local analysis CSV](Fisher_etal_1969_CSTDistribution.csv) and [public TSV](../__Public/comparative-data/10.1016%252F0022-510x%2869%2990117-8_CSTDistribution.tsv).
