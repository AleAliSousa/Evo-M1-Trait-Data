# `__merging_endocranial_volume/` -- one frozen input, kept until step 28

Since step 25 (December 2026) the dataset **Endocranial volume** (`Endocranial_volume (mL)`,
`Endocranial_volume_female (mL)`) is served from data points: the map rows of
`__compiled/item_columns.csv` (Isler et al. 2008 Table S2, Powell et al. 2017 Dataset 1, Seymour et al.
2015 Table S1, Caspar et al. 2022 Supplementary file 3, Heldstab et al. 2016 Table S1, Weisbecker et al.
2013 Table S1), the point decisions of `__compiled/point_decisions.csv` (items `Isler_etal_2008_TableS2`,
`Powell_etal_2017_Dataset1`, `Caspar_etal_2022_Supplementaryfile3`) and `__compiled/datapoints.R`. The merge
script and its outputs (`build_endocranial_volume_merge.py`, `endocranial_volume_long.csv`, `_wide.csv`,
`_dedupe_report.csv`, `_team_comparison.csv`) were removed; they are in the history.

## What is left, and why

`endocranial_volume_unfiltered.csv` is the merge's last harvest (19 November 2026), kept byte for byte.
`__merging_brain_size/build_brain_size.py` reads it (columns Species, Species_printed, Value, Units,
sex_scope, Source, Team, role, Year, source_of_value, upstream_team) to build **Combined brain size**, and
records its checksum in `__merging_brain_size/brain_size_inputs.csv`. Nothing regenerates it now, so Combined
brain size stays as it is until it moves to data points (step 28); then this folder goes. It is not
served, and no endocranial-volume value in the table comes from it.

## Why endocranial volume is not a brain mass

**Cranial capacity is not brain weight.** Endocranial volume is the capacity of the braincase, so it
contains the brain *plus* the meninges, cerebrospinal fluid and the vessels, and therefore exceeds brain
volume. Nothing in the dataset is converted to a mass; the two labels carry their own `poolable_group`
values in `_keys/variable_domain.csv`. The fresh brain masses that Isler et al. 2008 used where they had
no ECV are kept as data points and not served (`__compiled/point_decisions.csv`).
