# Lázaro et al. 2021 — Table 1

“Geographic patterns in seasonal changes of body mass, skull, and brain size of common shrews,” *Ecology and Evolution* 11:2431–2448, DOI 10.1002/ece3.7238. The exact open-access PDF is held in the private source repository: `Lázaro_etal_2021/Lazaro-2021-Geographic patterns in seasonal ch.pdf`. Table 1 spans PDF page 9. The item-specific snapshot script uses the local PDF text layer to freeze 24 printed model-result rows in source order. Run the snapshot script once only; it refuses to overwrite the frozen CSV. The reader retains the source response/predictor labels, F statistic, degrees of freedom, adjusted R², source P string, and printed correlation label plus the SW column. These are regression results about geographic/climate associations, not raw skull or brain measurements. Do not merge as trait observations.

Build command from repository root: `Rscript --vanilla Lázaro_etal_2021/Lázaro_etal_2021_Table1.R`. It reads only its frozen snapshot, writes the analysis CSV and DOI-coded public TSV via `__ReadMeAddON.xlsx`, and preserves source comparison fields. Human visual signoff remains pending. No figure-derived data were extracted.

Layout audit (2026-11-27): Compared the printed Table 1 on PDF p. 9. The
snapshot now keeps the caption, six response section rows, blank response
cells on the 24 model rows, and the printed note. The R reader propagates
each section label into its model rows. The rebuilt analysis CSV is
cell-identical to its pre-layout version; human visual signoff remains
independent.
