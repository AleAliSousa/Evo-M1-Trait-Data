# Kavanagh_Kelly_1987_MidlineThresholds

Kavanagh, G. L., & Kelly, J. B. (1987). Contribution of auditory cortex to sound localization by the ferret (Mustela putorius). Journal of Neurophysiology, 57, 1746–1766. [Published article](https://doi.org/10.1152/jn.1987.57.6.1746)

## Source and frozen evidence

Printed p. 1748 (PDF p. 3), Midline test, defines the threshold as the speaker separation extrapolated at 75% correct. Printed p. 1754 (PDF p. 9) gives the two control animals’ initial and repeat estimates, with Fig. 12A’s caption on p. 1755 identifying the single-click task and session order. In the large bilateral-lesion series, the p. 1755 paragraph lists animals 10, 16, 21, 1 and 15; its continuation on p. 1757 prints their preoperative thresholds in that order. The primary auditory cortex lesion series comprises 35, 39 and 43 (p. 1753, PDF p. 8). The Discussion on p. 1762 (PDF p. 17) reports this cohort’s preoperative and postoperative means.

The paper is held as `Kavanagh-1987-Contribution of auditory cortex.pdf` in the restricted source library. Each [frozen record](Kavanagh_Kelly_1987_MidlineThresholds_snapshot.csv) carries its primary location and stable `source_id`. Its `passage_ids` refer to the [keyed source passages](reference_tables/Kavanagh_Kelly_1987_MidlineThresholds_source_passages.csv), which preserve wording, separate locations and the role of each excerpt. Line wraps and printing conventions are normalized for transcription.

## Analysis and scope

Three source records expand to eleven observations, all in degrees. Four rows are paired test/retest thresholds for ferrets 9 and 12. Five rows are individual preoperative thresholds in the large-lesion series. The last two rows are author-reported means, 10.3° before and 20.7° after surgery, for the same three ferrets in the separate primary auditory cohort. `animal_id` is blank for a group mean. `n` counts the animals represented by the row; `cohort_n` and `cohort_members` describe its series. The study used fifteen male ferrets in total (p. 1747). Lateral-field thresholds, performance percentages, other lesion conditions and estimates from plotted coordinates are outside this extract.

The [field definitions](reference_tables/Kavanagh_Kelly_1987_MidlineThresholds_definitions.csv) describe the measurement and its provenance. `source_record` counts data rows in the frozen CSV starting at one, excluding the header. `source_column` identifies the corresponding frozen field. Human source signoff is pending.

## Build

From the repository root run `Rscript Kavanagh_Kelly_1987/Kavanagh_Kelly_1987_MidlineThresholds.R`. The [reader](Kavanagh_Kelly_1987_MidlineThresholds.R) validates the passage links and produces the [local analysis CSV](Kavanagh_Kelly_1987_MidlineThresholds.csv) and [public TSV](../__Public/comparative-data/10.1152%252Fjn.1987.57.6.1746_MidlineThresholds.tsv).
