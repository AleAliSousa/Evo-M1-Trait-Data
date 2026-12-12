# AvelinodeSouza_etal_2024_TEXT

**Citation:** Avelino-de-Souza, K., Mynssen, H., Chaim, K., Parks, A. N., Ikeda, J. M. P., Cunha, H. A., Mota, B., & Patzke, N. (2024). Anatomical and volumetric description of the Guiana dolphin (Sotalia guianensis) brain from an ultra-high-field magnetic resonance imaging. *Brain Structure and Function*, 229, 1889–1911. https://doi.org/10.1007/s00429-024-02789-1

**Species:** *Sotalia guianensis* — the same single adult female specimen as the TABLE1 item.

**Main trait:** brain structure size reported only in the running text — fresh brain mass, telencephalon volume and hemisphere/gray/white-matter splits, average cortical thickness, gyrification index, and the encephalization quotient — plus the specimen's body length and body mass. The GI from this item is the *Sotalia* point in panel a of Fig. 5 of Avelino-de-Souza et al. 2026, for which this paper is reference [44].

## Source

The same journal PDF as the TABLE1 item (held in the private source repository: `AvelinodeSouza_etal_2024/Avelino-de-Souz-2024-Anatomical and volumetric.pdf`). Statements: body length, Materials and methods/Specimen, journal p. 1891; body mass, fresh brain mass and EQ, Results/Whole brain, journal p. 1893; telencephalon volumes, cortical thickness and GI, Results/Telencephalon, journal p. 1895; the brainstem conflict passage, Results/Brainstem, journal p. 1901. Methods for the EQ (Manger 2006 mammalian regression), GI (Zilles et al. 1989) and cortical thickness (Mota & Herculano-Houzel 2015) are on journal pp. 1892–1893.

## Snapshot

Constructed text snapshot (snapshot HOWTO, prose): one record per statement, in source order, with the source wording verbatim and a precise locator. Records T6/T7 also carry the gray/white-matter totals as printed in the text (the same values Table 1 prints) purely as the basis of the reader's side-sum checks — the totals are emitted only by the TABLE1 item. Record T10 freezes the text's brainstem volume (25.01 cm³) **as evidence of its conflict with Table 1** (25.02 cm³); it emits no analysis rows — Table 1 is the item of record for the brainstem. Transcribed by an AI assistant (Buddy) on 2026-12-07 from the PDF text layer, verified against the rendered page images. Human visual check of snapshot: **Pending human RA**.

- `AvelinodeSouza_etal_2024_TEXT_snapshot.R` — snapshot script (writes only the snapshot)
- `AvelinodeSouza_etal_2024_TEXT.R` — item reader (reads the snapshot only)
- `AvelinodeSouza_etal_2024_TEXT_snapshot.csv` — frozen snapshot (10 records)

## Data readable

- `AvelinodeSouza_etal_2024_TEXT.csv` <-- USE THIS (14 rows: body length, body mass, fresh brain mass, EQ, telencephalon volume and fraction, right/left telencephalon hemisphere totals, right/left cerebral white matter, right/left cortical gray matter, average cortical thickness, GI)

## Text checks (§7a)

The reader recomputes, in memory, the relations the text's own statements supply. **Result: 3 pass, 2 mismatch — kept as printed:**

- **Telencephalon fraction (printed 78.40%).** The text's own volumes give 518.40 / 659.052 = **78.66%**. No denominator printed in the paper reproduces 78.40%; the printed value is carried with this note.
- **Gray matter sides:** right 160.13 + left 158.33 = **318.46 cm³** against the printed total of **319.47 cm³** (the total Table 1 also prints). The hemisphere totals, by contrast, are internally consistent (GM total + WM total = 518.40 = the telencephalon volume exactly; right + left hemisphere totals = 518.406 ≈ 518.40), so the slip sits in one of the gray-matter side values or the total — the paper does not say which. All values kept as printed.
- White matter sides reconcile within rounding (106.76 + 92.18 = 198.94 against 198.93).

## Notes on the values

- **Fresh brain mass (716.4 g, meninges included)** is the weighed mass. Table 1's "Mass" row (682.78 g) is a different quantity — the MRI volume converted at 1.036 g/cm³ — and lives in the TABLE1 item with that warning. The paper attributes the difference to the meningeal weight.
- **EQ is the paper's own derivation**, carried as primary with the derivation in the row's note: measured brain mass and measured body mass (45.5 kg), general mammalian regression of Manger (2006). Unlike the sibling 2026 paper, no odontocete-regression EQ is printed here. (Consistency note: 4.69 is reproduced from the fresh mass 716.4 g with the mammalian equation as printed in the 2026 paper's Methods; the volume-derived 682.78 g would give ≈4.47.)
- **GI** is the Zilles contour-ratio gyrification index (pial ÷ exposed surface area) — the canonical GI variable, not the Mota & Herculano-Houzel folding index and not the Heuer absolute GI. Pooling caveat printed by the paper itself: its contours include the subcortical regions/diencephalon, which lowers GI relative to studies that exclude them (Discussion, journal p. 1906).
- The text's brain volume at higher precision (659.052 cm³) stays with the TABLE1 item at table precision (659.05 cm³) and is used here only as the denominator of the telencephalon-fraction check.

## Online database / comparative-data

Staged as a DOI-coded TSV in `__Public/comparative-data/`:

- `10.1007%2Fs00429-024-02789-1_TEXT.tsv` <-- ONLINE COPY (read by the merge pipeline)
- Code registered in `__ReadMe.xlsx` (Item name `AvelinodeSouza_etal_2024_TEXT` → Item encoded `10.1007%2Fs00429-024-02789-1_TEXT`).
