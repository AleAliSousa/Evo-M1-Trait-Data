Karlsen & Pakkenberg 2011 - author-provided neocortical stereology workbooks
DOI: 10.1093/cercor/bhr033

Source
  Full Control and Down syndrome counting workbooks provided by B. Pakkenberg.
  Public redistribution is release-gated on written permission covering the workbook contents.
  Private correspondence is not included in this repository.

Snapshots
  Karlsen_Pakkenberg_2011_authordata(groupmeans)_control_snapshot.xlsx
  Karlsen_Pakkenberg_2011_authordata(groupmeans)_DS_snapshot.xlsx
  Complete macro-free copies of the supplied workbooks. All scientific sheets, formulas/results,
  labels and formatting are retained; VBA, external links, document properties and personal filenames
  were removed. Counts are one hemisphere; A = Control and B = Down syndrome.

Data readable (USE THIS)
  Karlsen_Pakkenberg_2011_authordata(groupmeans).R -> Karlsen_Pakkenberg_2011_authordata(groupmeans).csv
  Reads both Summ sheets, multiplies cell numbers by 2 for bilateral totals, leaves densities/ratios
  unchanged, and writes group means for five neocortical regions (Control n=6; DS n=4).

Source comparison (2026-11-28)
  The owner supplied the two original .xls attachments and the author correspondence in the
  restricted project's `correspondance files` folder. The correspondence identifies A as control,
  B as Down syndrome, and all counting results as one hemisphere; it also notes control recounts
  and lost minor Down-brain corrections. The attachment sheet names and order match each repository
  .xlsx snapshot exactly (22 sheets each). Source and snapshot dimensions, occupied-cell coordinates,
  labels, blanks, and values match on every sheet: 35,483 occupied control cells and 31,668 DS cells.
  Apparent textual differences were only equivalent floating-point representations in the .xls
  and .xlsx formats; there were no substantive cell differences. These are sanitized copies, not
  byte-identical files. `Rscript --vanilla 'Karlsen_Pakkenberg_2011/Karlsen_Pakkenberg_2011_authordata(groupmeans).R'`
  regenerated the 10-row analysis CSV byte for byte. The private correspondence and original
  attachments remain in the restricted folder.

Online database
  __Public/comparative-data/10.1093%2Fcercor%2Fbhr033_authordata(groupmeans).tsv


TO DO (later, owner decision 2026-11-12): authordata builds ONE analysis CSV from TWO snapshots (authordata_control_snapshot.xlsx and authordata_DS_snapshot.xlsx), and neither is named <Item>_snapshot.xlsx. Decide whether this is one item with a combined snapshot or two items (control, DS), then rename/split the snapshots and script per the one-snapshot-per-item rule. Left unchanged on purpose for now.
