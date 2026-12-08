# Finlay, Hinz & Darlington 2011 — Table 1 build (Buddy, 2026-12-08)

Finlay, B. L., Hinz, F., & Darlington, R. B. (2011). Mapping behavioural
evolution onto brain evolution: the strategic roles of conserved
organization in individuals and species. *Philosophical Transactions of
the Royal Society B*, *366*(1574), 2111–2123.
https://doi.org/10.1098/rstb.2010.0344 (open access, PMC3130365).

**Item:** `Finlay_etal_2011_Table1` — Table 1, "Volumes of brain
structures for eleven mouse strains": 12 structures (mes, di, cer, med,
tel, sept, schiz, striat, obulb, hippo, neo, palaeo) x 12 strain columns
as printed (CAST/Ei, CASA/RK, Molf/Ei, SWR/J, WSB/Ei, Thr/ft, SM/J,
RIIIS/J, CAST/Ei 433a, SJL/J, MOLC/Rk, PL/J), volumes in mm3. Structure
inclusions are those of Reep et al. (2007), per the caption.

**Data role: primary.** This is the source Imam et al. (2026)
re-reported for four strains (CAST/Ei, CASA/RK, Molf/Ei, SWR/J) in the
`finlay2011` sheet of their brainVolumes workbook; building it closes
the one Imam sheet that had no original in the repository.

Files: snapshot CSV (the table as printed, transcribed from the PMC
HTML table, which reproduces the printed table), R reader (reshapes to
144 long rows; table checks in memory: 144 values present, tel = sum of
its seven printed parts per strain, all volumes positive — 3/3 pass),
built CSV, definitions. Registry changes CSV beside this build tree
(`registry_changes_finlay2011_table1.csv`); registration and the public
TSV follow the usual registry_apply + file_list route.

**Human visual check of snapshot: Pending human RA** (transcribed from
the PMC HTML rendering, not the publisher PDF page image).
