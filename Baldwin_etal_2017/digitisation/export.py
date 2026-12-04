import sys, os, json, csv, pickle; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np, pandas as pd
from lib import load
from config import PANELS
from palette import *
import make_snapshot as M
W = os.path.dirname(os.path.abspath(__file__)); OUT = os.path.abspath(os.path.join(W, '..')); RT = os.path.join(OUT, 'reference_tables')
res = pickle.load(open(os.path.join(W, 'snapshot_build.pkl'), 'rb'))
COLS = ['record_id', 'row_type', 'figure', 'panel', 'panel_role', 'case_as_published', 'train_ms', 'panel_site_id', 'site_key', 'marker', 'marker_detail',
        'tile_categories', 'n_tile_categories', 'striped', 'tile_category_shares', 'tile_rgb_medians', 'legend_distances', 'colour_flag', 'fig_inset_legend_names',
        'bilateral_B', 'repeated_R', 'letter_xy_px',
        'ratio_class', 'ratio_interval_low', 'ratio_interval_high', 'ratio_ramp_t', 'ratio_tile_rgb', 'ratio_nearest_legend', 'ratio_legend_distance', 'ratio_flag',
        'threshold_marker', 'threshold_diameter_px', 'threshold_diameter_mm', 'threshold_nearest_rung', 'threshold_rung_diameter_px', 'threshold_nearest_ref_uA',
        'threshold_interval_low_uA', 'threshold_interval_high_uA', 'threshold_fit_rays_used', 'threshold_fit_centre_shift_px', 'threshold_flag',
        'how_found', 'note', 'source_page', 'image_frame', 'x_px', 'y_px', 'reference_panel', 'x_ref_px', 'y_ref_px', 'x_mm', 'y_mm']
manual = list(csv.DictReader(open(os.path.join(W, 'manual_edits.csv'))))
regs = json.load(open(os.path.join(W, 'regs_frozen.json')))
log = open(os.path.join(W, 'stage1.log')).read().splitlines()
for fig in (6, 7, 11, 12):
    item = f'Baldwin_etal_2017_Figure{fig}'
    rows = res[fig]['rows']
    order = {p: i for i, p in enumerate(PANELS[fig])}
    rows = sorted(rows, key=lambda r: (order[r['panel']], int(r['panel_site_id'].split('_')[1])))
    df = pd.DataFrame([{k: r.get(k, '') for k in COLS} for r in rows])
    df['record_id'] = [f'r{i + 1:04d}' for i in range(len(df))]
    df['row_type'] = 'data'; df['case_as_published'] = [r['case'] for r in rows]
    df.to_csv(os.path.join(OUT, f'{item}_snapshot.csv'), index=False, quoting=csv.QUOTE_ALL, encoding='utf-8')
    json.dump([r['_draw'] | {'panel_site_id': r['panel_site_id'], 'how': r['how_found'], 'marker': r['marker']} for r in rows], open(os.path.join(W, f'draw_{fig}.json'), 'w'))
    # calibration
    cal = []
    for k, v in res[fig].items():
        if not k.startswith('scale_'): continue
        ref = k.split('_')[1]; sbp = M.SCALE_FOR_CASE[(fig, ref)]
        ox, oy = PANELS[fig][ref]['bbox'][:2]
        cal.append(dict(item=item, calibration='scale bar 2 mm', panel_or_case=f"reference panel {ref} (case {M.CASE_PUB[PANELS[fig][ref]['case']]})",
                        source=f'scale bar printed in panel {sbp[1]}', x_left_px=round(v['left_px'], 2), x_right_px=round(v['right_px'], 2), y_px=round(v['y_px'], 1),
                        value=round(v['length_px'], 2), units='px per 2 mm', derived=f"{v['px_per_mm']:.3f} px/mm; 1 px = {1000 / v['px_per_mm']:.1f} µm",
                        notes=f'bar length = full-width columns + fractional end-column coverage (half-max, 3 rows); mm origin = top-left of reference panel {ref} box (x={ox}, y={oy} native px), y increases downward'))
    for p, c in PANELS[fig].items():
        key = f'{fig}{p}'; Mx = np.array(regs[key])
        line = [l for l in log if l.startswith(key + ' ->')]
        resid = line[0].split('resid ')[1].split(' M ')[0] if line else 'reference panel (identity)'
        npairs = line[0].split('pairs ')[1].split(' ')[0] if line else ''
        cal.append(dict(item=item, calibration='panel registration (affine, panel px -> reference panel px)', panel_or_case=f"panel {p} -> {c['ref']}",
                        source=(('least squares: EDT peaks of black threshold circles and X marks matched to movement-panel dots/X' if c['kind'] == 'threshold' else 'least squares on matched auto-detected site centres (dots/X)') if line else ''), x_left_px='', x_right_px='', y_px='',
                        value=f"a11={Mx[0,0]:.5f}; a21={Mx[1,0]:.5f}; tx={Mx[2,0]:.2f}; a12={Mx[0,1]:.5f}; a22={Mx[1,1]:.5f}; ty={Mx[2,1]:.2f}",
                        units='x_ref = a11*x + a21*y + tx; y_ref = a12*x + a22*y + ty', derived=f'n pairs {npairs}; residual {resid} px',
                        notes=f"panel crop box {c['bbox']} (native px); panels are same-scale copies (scale factors within 0.3% of 1)"))
    if fig in (11, 12):
        for l in M.ladder(fig):
            cal.append(dict(item=item, calibration='threshold legend ladder (black circle diameter)', panel_or_case=f"rung {l['rung']}",
                            source=f"legend 'Threshold (µA)' at x={M.LADDER[fig]['x']}, y={l['y']}", x_left_px='', x_right_px='', y_px=l['y'],
                            value=round(l['d'], 2), units='px (diameter, anchored ray fit, edge at 128 grey)',
                            derived=(f"printed label {l['label']} µA" if l['label'] else 'unlabelled rung (between printed labels)'),
                            notes='20 rungs; only rungs 1, 4, 8, 12, 16, 20 carry printed labels (25, 100, 200, 300, 400, 500 µA); unlabelled rungs are not assigned µA values'))
    pd.DataFrame(cal).to_csv(os.path.join(RT, f'{item}_calibration.csv'), index=False, quoting=csv.QUOTE_ALL, encoding='utf-8')
    print(item, len(df))
# legend colours
def swatch(fig, x, y, w, h):
    a = load(fig); core = a[y + 3:y + h - 3, x + 3:x + w - 3].reshape(-1, 3)
    return np.median(core, 0), core.std(0).mean(), len(core)
L = []
for title, fig, pal in [('Fig 6B master movement legend (used for Figs 6, 7, 11, 12 per Fig 6 caption)', 6, LEGEND_6B),
                           ('Fig 7 inset movement legend', 7, LEGEND_7_INSET), ('Fig 11 inset movement legend', 11, LEGEND_11_INSET),
                           ('Fig 12 inset movement legend', 12, LEGEND_12_INSET), ('Fig 6E threshold-ratio legend (ST:LT)', 6, RATIO_6),
                           ('Fig 7D/E threshold-ratio legend', 7, RATIO_7)]:
    for name, rgb, (x, y, w, h) in pal:
        med, sd, n = swatch(fig, x, y, w, h)
        d6 = ''
        if 'movement' in title and fig != 6:
            base = {n2: np.array(c) for n2, c, _ in LEGEND_6B}; nm = {'Trunk': 'Torso', 'Vibrissae': 'Vibrissa'}.get(name, name)
            d6 = round(float(np.linalg.norm(med - base[nm])), 1) if nm in base else ''
        if 'movement' in title or 'ratio' in title:
            assert np.linalg.norm(med - np.array(rgb)) < 8, (title, name, med, rgb)   # classification RGB == re-sampled swatch
        L.append(dict(legend=title, figure=f'Figure {fig}', category=name, R=int(round(med[0])), G=int(round(med[1])), B=int(round(med[2])),
                      hex='#%02X%02X%02X' % tuple(int(round(v)) for v in med), swatch_x_px=x, swatch_y_px=y, n_px=n, mean_channel_sd=round(float(sd), 1),
                      used_for_classification=('yes' if fig == 6 and 'movement' in title else ('yes' if 'ratio' in title else 'no (recorded for comparison)')),
                      distance_to_Fig6B_same_category=d6,
                      notes=('Fig 7 inset swaps Elbow and Wrist colours relative to Fig 6B' if fig == 7 and name in ('Elbow', 'Wrist') else
                             'Fig 11 inset Tongue is teal, not Fig 6B blue' if fig == 11 and name == 'Tongue' else
                             'Fig 11 inset Vibrissae swatch is lighter than Fig 6B Vibrissa' if fig == 11 and name == 'Vibrissae' else
                             'Fig 11 inset labels this colour Trunk (Fig 6B: Torso)' if fig == 11 and name == 'Trunk' else '')))
for v, cat, note in VARIANTS:
    base = {n2: np.array(c) for n2, c, _ in LEGEND_6B}
    L.append(dict(legend='Observed map tile colour (8-level quantised cluster centre, all movement panels)', figure='Figures 6, 7, 11, 12', category=cat,
                  R=v[0], G=v[1], B=v[2], hex='#%02X%02X%02X' % v, swatch_x_px='', swatch_y_px='', n_px='', mean_channel_sd='',
                  used_for_classification='yes (mapped to the named Fig 6B category)', distance_to_Fig6B_same_category=round(float(np.linalg.norm(np.array(v) - base[cat])), 1), notes=note))
for fig in (11, 12):
    for l in M.ladder(fig):
        L.append(dict(legend=f'Fig {fig} threshold legend (black circles)', figure=f'Figure {fig}', category=(f"{l['label']} µA" if l['label'] else f"rung {l['rung']} (unlabelled)"),
                      R=0, G=0, B=0, hex='#000000', swatch_x_px=M.LADDER[fig]['x'], swatch_y_px=l['y'], n_px='', mean_channel_sd='', used_for_classification='yes (diameter)',
                      distance_to_Fig6B_same_category='', notes=f"diameter {l['d']:.2f} px (rung {l['rung']} of 20)"))
L.append(dict(legend='Map conventions', figure='all', category='grey tile (no movement)', R=231, G=231, B=231, hex='#E7E7E7', swatch_x_px='', swatch_y_px='', n_px='', mean_channel_sd='', used_for_classification='yes', distance_to_Fig6B_same_category='', notes='tile behind grey X sites'))
L.append(dict(legend='Map conventions', figure='all', category='not measured (white)', R=255, G=255, B=255, hex='#FFFFFF', swatch_x_px='', swatch_y_px='', n_px='', mean_channel_sd='', used_for_classification='yes (ratio panels)', distance_to_Fig6B_same_category='', notes='Fig 6 caption: white tiles = threshold not measured'))
pd.DataFrame(L).to_csv(os.path.join(RT, 'Baldwin_etal_2017_legend_colours.csv'), index=False, quoting=csv.QUOTE_ALL, encoding='utf-8')
print('legend rows', len(L))
