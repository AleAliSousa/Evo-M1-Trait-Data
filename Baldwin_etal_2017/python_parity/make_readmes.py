import json, os, pandas as pd, collections
B = '/mnt/workspace/working/bald/build'
LEG = json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'legend_texts.json')))
CIT = "Baldwin, M. K. L., Cooke, D. F., & Krubitzer, L. (2017). Intracortical microstimulation maps of motor, somatosensory, and posterior parietal cortex in tree shrews (*Tupaia belangeri*) reveal complex movement representations. *Cerebral Cortex*, 27(2), 1439–1456. DOI: [10.1093/cercor/bhv329](https://doi.org/10.1093/cercor/bhv329)."
TITLE = {6: LEG['6'].split('. (')[0] + '.', 7: LEG['7'].split('. (')[0] + '.', 11: LEG['11'].split(' Other')[0], 12: LEG['12'].split(' Other')[0]}
me = pd.read_csv(os.path.join(B, 'digitisation', 'manual_edits.csv'), dtype=str, keep_default_na=False)
lt = pd.read_csv(os.path.join(B, 'digitisation', 'letters_manual.csv'), dtype=str, keep_default_na=False)
INFO = {
 6: dict(page=7, panels='C (50-ms ST movement map), D (500-ms LT movement map), E (50:500 threshold-ratio map); case 14–88',
         what="Fig. 6C–E, PDF p. 7: one snapshot row per penetration site per panel (43 sites × 3 panels = 129 rows). Panels A (whole hemisphere) and B (legend/body drawing) carry no site data; B's colour legend is the master legend for Figs 6, 7, 11 and 12 and is recorded in `reference_tables/Baldwin_etal_2017_legend_colours.csv`.",
         scale="2-mm bar printed in panel E only; panels C, D and E are same-scale copies (registration scale factors within 0.05% of 1), so the bar calibrates all three."),
 7: dict(page=8, panels='B (50-ms ST movement map), C (500-ms LT movement map), D (50:500 threshold-ratio map), E (500:800 threshold-ratio map); case 14–89',
         what="Fig. 7B–E, PDF p. 8: one snapshot row per penetration site per panel (86 sites × 4 panels = 344 rows). Panel A (flattened hemisphere) carries no site data. The figure has its own inset movement legend (left) and ratio legend; both are sampled in the legend-colour table.",
         scale="2-mm bar printed in panel E only; panels B–E are same-scale copies (registration scale factors within 0.1% of 1)."),
 11: dict(page=11, panels='A (case 14–39, LT movement map), B (case 14–124, LT movement map), C (14–39 threshold map), D (14–124 threshold map)',
         what="Fig. 11A–D, PDF p. 11: one snapshot row per site per panel (50 + 36 sites, each in a movement and a threshold panel = 172 rows).",
         scale="2-mm bars printed in panels A and B (one per case); C and D are registered to A and B (scale factors within 0.3% of 1)."),
 12: dict(page=12, panels='A (case 14–36, LT movement map), B (case 14–93, LT movement map), C (14–36 threshold map), D (14–93 threshold map)',
         what="Fig. 12A–D, PDF p. 12: one snapshot row per site per panel (48 + 48 sites, each in a movement and a threshold panel = 192 rows).",
         scale="2-mm bars printed in panels A and B (one per case; their pixel lengths differ, 94.6 vs 107.6 px, so each case uses its own bar); C and D are registered to A and B."),
}
LIM = {
 6: ["**Site total 43 vs 42 tested.** All three panels show the same 43 site positions; Table 2/3 give 42 tested (Table 2 prints 52 for 50 ms, a known printed discrepancy). 6C shows 24 dots (= Table 2) and 6D 31 dots plus one Digits-coloured tile with no dot (6D_42, site 14-88_S42) = 32 (= Tables 2 and 3). The extra site is therefore an X: 19 Xs in C and 11 in D, one more than the tables imply. Not balanced.",
     "**6D_42**: Digits tile printed without a white dot; the same site is an X in 6C and burgundy (no ST movement) in 6E, which is consistent with an LT-only movement site. Recorded as marker `unclear` and counted as a movement site only in the 'incl. tiles without dot' check.",
     "**6E white tiles** (6E_06, _14, _20, _27; 'not measured'): the white dot cannot be seen on a white tile; positions are the registered 6D sites (`manual_added`, marker `unclear`). 6E_42 (burgundy) also has no visible dot.",
     "**Caption 'one site shown in green (LT > ST)'**: no 6E tile matches the 0.5 swatch exactly; the only greenish tile is 6E_28 (RGB 191,214,48), recorded as 'between 0.5 and 1'. It is probably the caption's green site.",
     "**Off-legend dark blue-purple (100,44,148)** appears in striped tiles (6C_27, 6C_33, 6D_26, 6D_33, 6D_35, 6D_36) next to the legend Vibrissa purple. It is mapped to Vibrissa (nearest legend colour, distance ~48) and flagged `unclear`; it may be a separate, unlisted category or a JPEG rendering of thin purple stripes."],
 7: ["**Site total 86 vs 84 tested** (Tables 2 and 3) in all four panels. Dots match exactly (7B 40 = Table 2 ST; 7C 58 = Tables 2 and 3). The two extra sites are Xs: 7B/7C have 45/27 clear Xs plus one probable X hidden under a border line (7B_80/7C_80, site 14-89_S80, marker `unclear`). Without that probable X the total is 85. Not balanced.",
     "**Fig. 7 inset legend swaps the Elbow and Wrist colours** relative to the Fig. 6B master legend (inset: Elbow = medium green, Wrist = light green). Categories use the master legend, as the Fig. 6 caption states; the inset names are kept in `category_inset_legend_name`. A human must decide which legend applies to Fig. 7.",
     "**7D vs 7B internal inconsistency**: five sites that are grey Xs in 7B (no ST movement) carry numeric ratio colours in 7D instead of burgundy (sites S07, S24, S30, S35, S67; 7D_07, _24, _30, _35, _67). The count check reports 13 burgundy of 18 expected. Values are kept as printed.",
     "**X on a white tile**: site S34 is a grey X in 7B/7C but sits on a white ('not measured') tile in 7D/7E. Recorded as printed.",
     "**Intermediate ratio colours**: 10 tiles in 7D and 13 in 7E lie between two legend swatches (mostly 0.5–1 yellow-greens in 7E). They are recorded as 'between a and b' with `ratio_ramp_t`; no ratio is interpolated.",
     "White 'not measured' tiles in 7D/7E hide the white dot; those sites are placed from the registered 7C position (marker `unclear`)."],
 11: ["**14–124 responsive count**: 11B shows 26 dots; Table 2 prints 25 for the row total but its six area cells sum to 26, and Table 3 gives 26. The figure agrees with the area cells and Table 3.",
      "**Table 3 multibody-part (14–39)**: 13 striped tiles meet the figure-side multibody rule vs 14 in Table 3 (all other complexity counts match). The rule (≥ 2 body parts, the forelimb joints counting as one part) is a reading of the table's categories, not the authors' definition.",
      "**Fig. 11 inset legend** uses 'Trunk' (red-orange), a teal Tongue (9,114,125) and a lighter 'Vibrissae' (127,81,161). Tiles were named from the Fig. 6B master legend; inset names are kept in `category_inset_legend_name`. Dark blue-purple tiles (11A_33, _36, _38, _40, _43) are mapped to Vibrissa and flagged `unclear` (see Fig. 6 item).",
      "**Threshold circles**: diameters come from an anchored 72-ray fit at the registered movement site, with the same method on the 20-circle legend. Only six legend circles carry printed values (25, 100, 200, 300, 400, 500 µA), so each site gets the nearest labelled reference and a conservative interval. **No exact µA value is assigned.** Six circles overlap a neighbour or a line (11C_05, _15, _35, _36, _42; 11D_34) and are flagged `unclear`.",
      "11C_40 (site 14-39_S41) is an open 'did not measure' circle crossed by two border lines; the automatic ring test failed, so it was set by eye (`manual_adjusted`)."],
 12: ["**Table 3 complexity (14–93)**: 20 striped tiles in 12B vs 19 'total complex movements' in Table 3 (multibody-part 18 vs 17; multijoint and both match). The extra tile is not identified; all 20 show clear stripe alternation.",
      "**Fig. 12 inset legend has no Vibrissa entry**, but 12B shows purple stripes (12B_19, _34, _37). They are named Vibrissa from the Fig. 6B master legend and flagged.",
      "**12A_37** (dot next to an X-shaped tile edge) was missed by the detector and added by hand; its threshold counterpart is an open 'did not measure' circle (12C_37). Two grey Xs immediately beside dots (12A at 268,236 and 264.5,285.5) were added by hand in 12A and 12C.",
      "**Threshold circles**: see Fig. 11 item; Fig. 12 has its own larger legend ladder (25 µA = 31.1 px vs 28.1 px in Fig. 11), and each figure is classified against its own legend. Intervals only, never exact µA."],
}
def md_table(df):
    cols = list(df.columns)
    lines = ['| ' + ' | '.join(cols) + ' |', '|' + '---|' * len(cols)]
    for _, r in df.iterrows(): lines.append('| ' + ' | '.join('' if pd.isna(v) else str(v) for v in r) + ' |')
    return '\n'.join(lines)
for f in (6, 7, 11, 12):
    item = f'Baldwin_etal_2017_Figure{f}'; I = INFO[f]
    s = pd.read_csv(os.path.join(B, f'{item}_snapshot.csv'), dtype=str, keep_default_na=False)
    a = pd.read_csv(os.path.join(B, f'{item}.csv'), dtype=str, keep_default_na=False)
    ck = pd.read_csv(os.path.join(B, 'reference_tables', f'{item}_count_checks.csv'), dtype=str, keep_default_na=False)
    cal = pd.read_csv(os.path.join(B, 'reference_tables', f'{item}_calibration.csv'), dtype=str, keep_default_na=False)
    m = me[me.fig == str(f)]; L = lt[lt.fig == str(f)]
    per = []
    for p, g in s.groupby('panel', sort=False):
        c = collections.Counter(g.marker); h = collections.Counter(g.how_found)
        per.append(dict(panel=p, role=g.panel_role.iloc[0], case=g.case_as_published.iloc[0], train_ms=g.train_ms.iloc[0], sites=len(g),
                        white_dots=c.get('movement_dot', 0), grey_X=c.get('no_movement_x', 0), threshold_circles=c.get('threshold_circle', 0),
                        open_circles=c.get('open_circle_did_not_measure', 0), unclear=c.get('unclear', 0),
                        striped=int((g.striped == 'TRUE').sum()) if g.panel_role.iloc[0] == 'movement map' else '',
                        B=int((g.bilateral_B == 'TRUE').sum()) if g.panel_role.iloc[0] == 'movement map' else '',
                        R=int((g.repeated_R == 'TRUE').sum()) if g.panel_role.iloc[0] == 'movement map' else '',
                        auto=h.get('auto', 0) + h.get('auto_registered', 0), manual_added=h.get('manual_added', 0), manual_adjusted=h.get('manual_adjusted', 0)))
    per = pd.DataFrame(per)
    ckt = ck[ck.result != 'reported'][['panel', 'check', 'figure_value', 'table_value', 'difference', 'result', 'table_source']].copy()
    ckt['result'] = ckt.result.map(lambda r: '**DIFFERS**' if r == 'DIFFERS' else r)
    rep = ck[ck.result == 'reported'][['panel', 'check', 'figure_value']]
    sb = cal[cal.calibration == 'scale bar 2 mm']
    n_add = int((m.action == 'add').sum()); n_rem = int((m.action == 'remove').sum()); n_adj = int((s.how_found == 'manual_adjusted').sum())
    ratio_txt = ''
    if f in (6, 7):
        ratio_txt = '\n\nRatio-class tallies (no table equivalent; reported only):\n\n' + md_table(rep.rename(columns={'figure_value': 'n'}))
    if f in (11, 12):
        ratio_txt = '\n\nThreshold-panel tallies:\n\n' + md_table(rep.rename(columns={'figure_value': 'n'}))
        t = s[s.marker == 'threshold_circle']
        iv = t.groupby(['threshold_interval_low_uA', 'threshold_interval_high_uA']).size().reset_index(name='n_circles')
        iv['interval (µA)'] = iv.apply(lambda r: (f"≤ {r.threshold_interval_high_uA}" if not r.threshold_interval_low_uA else f"≥ {r.threshold_interval_low_uA}" if not r.threshold_interval_high_uA else f"{r.threshold_interval_low_uA}–{r.threshold_interval_high_uA}"), axis=1)
        ratio_txt += '\n\nThreshold intervals assigned (filled circles, both cases):\n\n' + md_table(iv[['interval (µA)', 'n_circles']])
    files = [
        (f'`{item}_snapshot.csv`', f'Frozen digitisation: {len(s)} rows (site × panel), {s.shape[1]} columns; coordinates, marker, tile colours (stripe order), B/R, ratio/threshold class, how found, note'),
        (f'`{item}.R`', f'Reader: snapshot → `{item}.csv` (long: one row per site × panel × movement category; {len(a)} rows × {a.shape[1]} cols) + public TSV `10.1093%2Fcercor%2Fbhv329_Figure{f}.tsv` + `reference_tables/{item}_count_checks.csv`; prints the Table 2/3 count checks'),
        (f'`{item}.csv`', 'Analysis CSV (Python parity output)'),
        (f'`../tsv/10.1093_cercor_bhv329_Figure{f}.tsv`', 'Public TSV, saved locally under a safe name (no `%2F`); publish as `__Public/comparative-data/10.1093%2Fcercor%2Fbhv329_Figure' + str(f) + '.tsv`'),
        (f'`{item}_replot.R` / `_replot.png`', 'Visual check: every panel redrawn in mm from the analysis CSV (pie glyph = striped tile, X = no movement, black discs at digitised diameter)'),
        (f'`reference_tables/{item}_calibration.csv`', 'Scale-bar calibration (px per 2 mm), panel registrations (affine, residuals)' + (', threshold legend ladder diameters' if f in (11, 12) else '')),
        (f'`reference_tables/{item}_definitions.csv`', 'Column definitions (analysis CSV, snapshot-only columns, count checks)'),
        (f'`reference_tables/{item}_digitisation_check.png`', 'Source panels with every site outlined and numbered (panel_site_id), colour-coded by how found, for human sign-off'),
        (f'`reference_tables/{item}_count_checks.csv`', 'Figure counts vs Table 2/3 (written by the reader)'),
        ('`reference_tables/Baldwin_etal_2017_legend_colours.csv`', 'Legend swatch RGB per category, ratio class and threshold rung (all four figures), plus observed tile-colour variants and their mapping'),
        ('`digitisation/`', 'Python digitisation pipeline that produced the snapshot (embedded-image extraction, template detection, registration, `manual_edits.csv`, `letters_manual.csv`, `thr_overrides.csv`)'),
        ('`python_parity/`', 'Python parity of the R reader and replot (`parity_reader.py`, `parity_replot.py`) used because R is not installed'),
    ]
    md = f"""# {item}

{CIT}

**Item full original title:** {TITLE[f]}

**Full legend (PDF text layer, p. {I['page']}):** {LEG[str(f)]}

## What this item is
{I['what']} Panels: {I['panels']}. Each site is a white dot (movement evoked), a grey X (no movement), or — in threshold maps — a black circle whose size codes the current threshold (larger = lower). Built 2026-12-03 for primary-data candidate I01 (site-level ICMS maps; the paper publishes no site-level numeric file). The case-level counts are already held as `Baldwin_etal_2017_Table2` and `_Table3`; this item does **not** turn Table 4 area means into site thresholds.

## Files
| File | Role |
|---|---|
""" + '\n'.join(f'| {a_} | {b_} |' for a_, b_ in files) + f"""

## Method
- **Source form: raster.** PDF p. {I['page']} holds the whole figure as one embedded JPEG (DCTDecode, ~175 ppi); pdfplumber finds no vector curves, so no exact shapes or colours can be read from the PDF. The image was extracted at native resolution with pypdfium2 (`digitisation/extract_native.py`, pixel-identical on re-extraction). All `x_px`/`y_px` are native embedded-image pixels (origin top-left, y down); the 300-ppi page renders are upsampled and were not used for measurement.
- **Site detection (hybrid trace).** White dots and grey Xs were found by normalised template matching with contrast tests. Panels of the same case are pure translations of one another (affine registration on matched sites; residuals in the calibration table), so every mark found in one panel but missing in another was inspected at 8–16× zoom. Additional searches covered white fragments beside lines, grey arm tips under lines, coloured tiles nearest to an X, and unexplained black blobs in threshold maps. **{n_add} sites were added by hand{' and 1 false detection removed' if n_rem else ''}** (letters' counters, dots or Xs touching or hidden by area-border lines and labels, dots on striped tiles, sites on white tiles); each has `how_found = manual_added` and a reason in `note`.{' ' + str(n_adj) + ' site was set by eye (`manual_adjusted`).' if n_adj else ''} Edits are listed in `digitisation/manual_edits.csv`.
- **Shared site key.** Each site position, mapped into the case's reference panel, receives `site_key` (case_Snn); panels of one case match one-to-one within 4.5 px, so 50- vs 500-ms responses, ratio classes and threshold circles can be joined per site.
- **Tile colours.** Pixels within 13 px of the site, nearer to it than to any other site (a Voronoi-like tile), excluding black lines and the white dot, were assigned to the nearest colour among the Fig. 6B legend swatches and explicitly mapped tile-colour variants (`legend_colours.csv`). Categories with ≥ 8% of the pixels are recorded, in stripe order (first appearance top to bottom through the site); `striped` = the vertical profile alternates between categories. Median RGB and its distance to the legend swatch are kept per category; off-legend colours are flagged `unclear` instead of being guessed.
- **B and R letters** were identified by eye at zoom (`digitisation/letters_manual.csv`, {len(L)} letters in this figure) and assigned to the nearest movement site (all assignments unambiguous: nearest site ≤ 22 px away, second-nearest at least 2× further).""" + ("""
- **Ratio classes.** The tile's majority-colour median was projected onto the legend ramp (0.5 → 6.0). Within a quarter-step of a swatch it takes that class; otherwise it is recorded as 'between a and b' with the ramp position. Burgundy, white ('not measured') and grey (no movement) are matched directly.""" if f in (6, 7) else '') + ("""
- **Threshold circles.** At each registered movement site, the circle diameter was measured by an anchored 72-ray fit (radius + centre offset, robust to overlapping neighbours) with the edge at grey level 128. The same method measured all 20 circles of the figure's own legend ladder (`calibration.csv`). Each site gets the nearest labelled reference (25, 100, 200, 300, 400, 500 µA) and an interval bounded by reference circles that are clearly (> 0.75 px) larger or smaller. Open circles ('did not measure') were detected with a ring template.""" if f in (11, 12) else '') + f"""
- **mm coordinates.** {I['scale']} Bars: """ + '; '.join(f"{r.panel_or_case}: {r.value} px = 2 mm ({r.derived})" for r in sb.itertuples()) + f""". Origin = top-left of the reference panel crop box.

## Sites per panel
{md_table(per)}

## Count reconciliation against Tables 2 and 3
The reader prints these checks and writes them to `reference_tables/{item}_count_checks.csv`. Figure values are kept as seen; differences are reported, **never balanced**.

{md_table(ckt)}{ratio_txt}

## Limitations
""" + '\n'.join('- ' + x for x in LIM[f]) + f"""
- JPEG compression (~175 ppi) blurs 2-px stripes and shifts colours (e.g. tile yellow sits ~35 RGB units from the Shoulder swatch, tile orange ~44 from Eye squint). Category shares and distances are evidence, not measurements.
- Stripe order is the drawing order in the tile, not an order of movements. Tile boundaries are not redrawn; area borders, labels and the medial-wall shading are not extracted.
- Positions are penetration-site marks on a flattened-cortex drawing; mm are map distances at the printed scale.

## Status
- **R NOT RUN (Python parity).** `{item}.csv`, the TSV, the count checks and `{item}_replot.png` were written by `python_parity/parity_reader.py` and `python_parity/parity_replot.py`, which mirror `{item}.R` and `{item}_replot.R` (Cowork has no R). Run `Rscript --vanilla Baldwin_etal_2017/{item}.R` and `Rscript --vanilla Baldwin_etal_2017/{item}_replot.R` in the repository, then `_tools/file_list.R`.
- The reader needs `__ReadMe.xlsx` (or `__ReadMeAddON.xlsx`) to list `{item}` with Item encoded `10.1093%2Fcercor%2Fbhv329_Figure{f}`; it refuses to write a TSV otherwise. Species comes from `_keys/General/species_key.csv` (variant 'tree shrews'), as in the Table 2 reader.
- The replot was inspected against the source panels (positions, colours, stripes, B/R, ratio and circle sizes agree).
- **Human visual check of snapshot: pending.** Compare `reference_tables/{item}_digitisation_check.png` with PDF p. {I['page']}; start with the `unclear` rows and the manual additions.
"""
    open(os.path.join(B, f'{item}.README.md'), 'w', encoding='utf-8').write(md)
    print(item, len(md))
