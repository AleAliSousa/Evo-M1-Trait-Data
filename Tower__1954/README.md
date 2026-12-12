# Tower__1954

Tower, D. B. (1954). Structural and functional organization of mammalian cerebral cortex: The correlation of neurone density with brain size; cortical neurone density in the fin whale (*Balaenoptera physalus* L.) with a note on the cortical neurone density in the Indian elephant. *Journal of Comparative Neurology*, *101*(1), 19–51. https://doi.org/10.1002/cne.901010103

Primary-data candidate **B05** of `_Evo-M1 primary-data candidates (updated 2026-12-04).xlsx`. The paper PDF (held in the private source repository: `Tower__1954/tower_1954.pdf`, a scanned publisher PDF, 33 pp. = printed pp. 19–51, complete) was verified against the sheet's citation from its title page (Donald B. Tower, Donner Laboratory of Experimental Neurochemistry, Montreal Neurological Institute, McGill University, and the Anatomical Institute, University of Oslo) before building; it is the 1954 paper, and its Figure 1 is exactly what the sheet describes — cortical neurone density against brain size across mammals with new fin-whale and Indian-elephant counts — no mislabel. The sheet's identifier is PMID 13211853; its Link column gives the article's retrospective Wiley DOI, 10.1002/cne.901010103, which the registry row carries (the scan itself prints no DOI).

## Items built

- **Tower__1954_Figure1** — Figure 1 (printed p. 25): neurone density in the cerebral cortex against average total brain weight (log scales), 18 plotted points for 15 taxa. The brain weights are printed in the caption and carried exactly; the densities are digitised from the native 300-dpi bitmap of the figure page (marker centres by connected-component analysis; the overlapping elephant and fin whale crosses separated by a joint template fit; log-axis calibration from the printed ticks). 18 analysis rows (2 primary + 16 secondary).

Tables 1–3 of the paper (cholinesterase activity per neurone and per neurone volume, built on Table 1's densities for human and rat cortex) were **not** built: the candidates sheet's target is Figure 1.

## Provenance in one paragraph

Only two of the 18 points are new: the fin whale (14 sections from two brains, Cst I and C293; average 6800 neurones per cu. mm.) and the Indian elephant (3 sections from the single brain M 140-43; average 6900), counted by Tower for this study by the Tower and Elliott (1952a) counting method — primary, first published here. The other nine crosses re-plot Tower and Elliott (1952a); the five filled circles are Shariff's (1953) agranular-cortex values by his indirect method; the circled point is Sugita's (1918a) rat value as averaged by Tower, and the open circle is von Economo's (1926) human value as calculated by Tower — all flagged secondary per point with the source named on the row, to be counted once at those sources. The brain weights are the caption's, taken from Count (1947) except for the elephant (the specimen's own weight) and the fin whale (Tower's average of nine literature values). The whole figure is built (owner rule, 2026-12-09: no partial tables); the printed regression lines (k = −0.32 and −0.28) are derived statistics, retained in the snapshot's caption record and used as in-reader checks, not built as data.

## Overlap check

The compiled dataset (2026-12-04 build, `compiled_long.csv.gz`) holds **zero** rows sourced to Tower (1954), Tower and Elliott (1952a), Shariff (1953), Sugita (1918a) or von Economo (1926) — checked 2026-12-09 by Source and Items — so none of the 18 densities is already carried under another item, and the two primary counts are new to the dataset in any form. (Tower__1954 is named once in the compiled table's source details, as one of the reports behind a Shoshani et al. 2006 elephant body-mass datapoint; that is a body-mass citation, not these densities.) No registry row or item named Tower__1954 exists yet.

## Status

Built 2026-12-09 (Buddy): constructed snapshot from the native bitmap (frozen; snapshot script reproduces it identically), R reader and replot run on the VM; all in-reader checks pass (caption brain weights reproduced from the marker centres within 2.5%; the four text-stated densities within 0.5%; the printed regression coefficients and the paper's r = −0.994 reproduced from the readings). Registration is pending: the registry row is supplied in `Tower__1954_registry_rows.csv`; the public TSV is withheld by the reader until the item is registered and Item encoded is recalculated. Human visual check of snapshot: **Pending human RA**.
