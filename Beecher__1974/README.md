# Beecher 1974

**Beecher, M. D. (1974). Hearing in the owl monkey (*Aotus trivirgatus*): I. Auditory sensitivity. *Journal of Comparative and Physiological Psychology*, 86(5), 898–901. https://doi.org/10.1037/h0036416**

Candidate L05 (conditional). The PDF is the article itself, verified from the title page (4 pages = printed pp. 898–901, complete). The paper has one figure with primary data (Fig. 1), one comparison figure (Fig. 2) and one summary table (Table 1).

## Items

| Item | Rows | Data |
|------|------|------|
| `Beecher__1974_audiogram` | 28 | Absolute pure-tone thresholds (dB SPL) by frequency for the two owl-monkey subjects, digitised from Fig. 1 (printed p. 899). All primary. |
| `Beecher__1974_Table1` | 24 | Table 1 (printed p. 900) whole: audiogram summary characteristics for 8 species/group rows. Owl-monkey row = derived statistic (this study's own summary); the other 7 rows are secondary with per-row citations. |

## Sheet condition — met

L05 is conditional: "Obtain the owl-monkey article only if the original pure-tone threshold curve is needed. Template if a full curve is needed: Heffner_Masterton_1980 (L01)"; "Check before building: Same compilation-dependency rule as L01". The owner's Dec 9, 2026 instruction to run the build-then-register cycle for the remaining in-hand candidates treats the condition as met (Kojima L06 precedent). The compilation check was run: the compiled dataset holds no Beecher item and only one second-hand *Aotus* hearing value (Koay et al. 1998 Fig. 6's 60 dB high-frequency limit, 50.5 kHz), which does not match this paper's own curve or Table 1 — flagged in both item READMEs, not resolved here.

## Two items, one paper

Following the West 1990 precedent (two items from one paper), the figure and the table are separate items: the audiogram is the primary curve the sheet asked for; Table 1 is a whole-table build under the no-partial-tables rule, with its owl-monkey row flagged as a derived statistic of Fig. 1 (Latimer amendment precedent) so the summary cannot double-count the curve, and its other rows flagged secondary to their cited sources.

## Not built

- Fig. 2 — average audibility functions for the owl monkey (a derived average of Fig. 1) and the squirrel monkey (the companion paper's data, Beecher in press). Digitised only as a cross-check for the audiogram item (agreement within 2.2 dB; the 0.5 kHz gap is a drafting difference between the printed figures).

## Files

- `Beecher-1974-Hearing in the owl monkey (Aotus.pdf` — article PDF (APA scan, 4 pp.)
- `Beecher__1974_audiogram.*` — audiogram item files (reader, README, built CSV, frozen snapshot, replot)
- `Beecher__1974_Table1.*` — Table 1 item files (reader, README, built CSV, frozen snapshot)
- `Beecher__1974_registry_rows.csv` — registry rows for both items
- `reference_tables/` — definitions, species keys, axis calibration, digitisation-check image
- `internal_checks/` — audiogram internal-check script and results
