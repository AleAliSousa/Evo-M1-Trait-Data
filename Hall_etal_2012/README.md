# Hall_etal_2012

Hall, M. I., Kamilar, J. M., & Kirk, E. C. (2012). Eye shape and the nocturnal bottleneck of mammals. *Proceedings of the Royal Society B*, *279*(1749), 4962–4968. https://doi.org/10.1098/rspb.2012.2258

Primary-data candidate **M01** of `_Evo-M1 primary-data candidates (updated 2026-12-04).xlsx`. The sheet proposed item `Hall_etal_2012_ESMdataset`, Item number "ESM dataset" (the sheet README marks the label provisional for M01 — a supplement label to confirm at build; the supplement's own printed heading is "S1. Raw Data", and "ESM dataset" is retained as the item number). The sheet's next action was "Build ESM dataset: corneal diameter and axial eye length, with activity pattern. Check overlap and method notes before merging", and its data role was listed as **primary**.

Two things the sheet could not know, established before building. (1) The dataset is not in the article PDF: the 266 species' eye data live in the electronic supplementary material, §S1, which the owner supplied on 2026-12-09 (`rspb20122258supp1.pdf`, held in the private source repository: `Hall_etal_2012/rspb20122258supp1.pdf` with the article PDF; the article's identity and DOI were verified from its first page). (2) The data are **not primary**: Methods §2(a) states that all eye measurements were taken from the published literature (Kirk 2006; Ross & Kirk 2007; Heard-Booth & Kirk 2012; Rowe 2000), and §S1 has no per-row source column. The owner's chosen route was followed: the ESM was fetched and its coverage compared against Ross & Kirk 2007 and Veilleux & Kirk 2014 first (`hall2012/esm/COVERAGE_COMPARISON.md`), and the owner then decided (2026-12-09) to build the whole §S1 dataset with the duplicates kept as flagged check values — "keep the duplicate data to use as a check; but then you can flag them out downstream since they are not primary/new" — superseding the comparison's subset-only recommendation.

## Items built

- **Hall_etal_2012_ESMdataset** — ESM §S1 ("Raw Data"): axial diameter, cornea diameter and transverse diameter for all 266 taxa (798 rows), plus activity-pattern rows for the 42 taxa where the code adds information (35 new species; 7 species Hall codes differently from Ross & Kirk 2007). 840 analysis rows, all secondary, every row carrying a merge flag in its provenance (see the item README, "The flagging scheme").

## Provenance in one paragraph

Hall et al. measured nothing: §S1 compiles Kirk (2006), Ross & Kirk (2007), Heard-Booth & Kirk (2012) and Rowe (2000), with no per-row attribution. Value-matching against the built Ross & Kirk 2007 Appendix 1 item (the only source built in this dataset) classes the rows: 228 species' axial/cornea values duplicate Ross & Kirk within rounding (456 check rows, flagged exclude-at-merge); 3 primate species differ (Kirk 2006 recomputations; 6 audit rows); transverse diameter is new for all 266 taxa and all three diameters are new for the 35 taxa Ross & Kirk never covered (371 new rows in all). Names are kept exactly as printed in §S1; the four spelling bridges and two synonym pairs against Ross & Kirk 2007 are recorded in the species key.

## Overlap check

Covered in full in the item README. In brief: Ross & Kirk 2007 Appendix 1 is built and holds the primary copy of the 228 duplicate species (the flags prevent double-counting); Veilleux & Kirk 2014 is independent of Hall (its sources are its own) and differs on 7 shared axial values; Kirk 2006, Heard-Booth & Kirk 2012 and Rowe 2000 are not in the dataset.

## Status

Built 2026-12-09 (Buddy): frozen §S1 snapshot transcribed from the owner-supplied ESM PDF and verified in full against the rendered page images (all six pages; no discrepancy), R reader run on the VM, in-reader table checks pass with no warnings (266 taxa; flag classes 456 / 6 / 371 / 7; 840 rows). Registration is pending: the registry row is supplied in `Hall_etal_2012_registry_rows.csv`; the public TSV is withheld by the reader until the item is registered and Item encoded is recalculated. Human visual check of snapshot: **Pending human RA**. The earlier stop note (`hall2012/M01_BUILD_STOPPED.md`) and the coverage comparison (`hall2012/esm/COVERAGE_COMPARISON.md`) are kept with the build papers; the stop note's "obtain the ESM" decision was taken and is superseded by this build.
