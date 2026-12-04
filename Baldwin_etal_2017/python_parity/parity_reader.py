"""Python parity of Baldwin_etal_2017_Figure{6,7,11,12}.R (R NOT RUN in Cowork).
Mirrors the R reader: snapshot -> long analysis CSV, count checks CSV, public TSV (saved locally under a safe name)."""
import os, re, sys, csv, math
import pandas as pd, numpy as np
BUILD = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))
PAPER = os.path.abspath(os.path.join(BUILD, '..'))
TSV_DIR = os.path.join(PAPER, 'tsv')
EXP = {
 6: dict(expected=[dict(panel='C', case='14–88', train_ms='50', t2_responsive=24, t2_responsive_area_sum=24, t2_tested_printed=52, t2_tested_area_sum=42, t3=None),
                   dict(panel='D', case='14–88', train_ms='500', t2_responsive=32, t2_responsive_area_sum=32, t2_tested_printed=42, t2_tested_area_sum=42, t3=(42, 32, 8, 14, 2, 20))],
         ratio=[('E', 'C', 'D')], thr=[]),
 7: dict(expected=[dict(panel='B', case='14–89', train_ms='50', t2_responsive=40, t2_responsive_area_sum=40, t2_tested_printed=84, t2_tested_area_sum=84, t3=None),
                   dict(panel='C', case='14–89', train_ms='500', t2_responsive=58, t2_responsive_area_sum=58, t2_tested_printed=84, t2_tested_area_sum=84, t3=(84, 58, 12, 18, 4, 26))],
         ratio=[('D', 'B', 'C'), ('E', 'C', 'C')], thr=[]),
 11: dict(expected=[dict(panel='A', case='14–39', train_ms='500', t2_responsive=38, t2_responsive_area_sum=38, t2_tested_printed=50, t2_tested_area_sum=50, t3=(50, 38, 15, 14, 6, 22)),
                    dict(panel='B', case='14–124', train_ms='500', t2_responsive=25, t2_responsive_area_sum=26, t2_tested_printed=36, t2_tested_area_sum=36, t3=(36, 26, 7, 4, 1, 10))],
          ratio=[], thr=[('C', 'A'), ('D', 'B')]),
 12: dict(expected=[dict(panel='A', case='14–36', train_ms='500', t2_responsive=38, t2_responsive_area_sum=38, t2_tested_printed=48, t2_tested_area_sum=48, t3=(48, 38, 4, 17, 1, 20)),
                    dict(panel='B', case='14–93', train_ms='500', t2_responsive=34, t2_responsive_area_sum=34, t2_tested_printed=48, t2_tested_area_sum=48, t3=(48, 34, 7, 17, 5, 19))],
          ratio=[], thr=[('C', 'A'), ('D', 'B')]),
}
NROW = {6: 129, 7: 344, 11: 172, 12: 192}
FL = {'Shoulder', 'Elbow', 'Wrist', 'Digits'}

def num(x):
    try: return float(x)
    except (TypeError, ValueError): return math.nan
def nint(x):
    v = num(x); return None if math.isnan(v) else int(v)

def r_fmt(v):
    """Format a value as R's write.csv/write.table would (character quoted elsewhere)."""
    if v is None: return ''
    if isinstance(v, bool) or isinstance(v, np.bool_): return 'TRUE' if v else 'FALSE'
    if isinstance(v, (float, np.floating)):
        if math.isnan(v): return ''
        if float(v).is_integer(): return str(int(v))
        return f'{float(v):.15g}'
    if isinstance(v, (np.integer,)): return str(int(v))
    return str(v)

def write_r(df, path, sep, char_cols):
    with open(path, 'w', encoding='utf-8', newline='') as f:
        f.write(sep.join('"' + c + '"' for c in df.columns) + '\n')
        for row in df.itertuples(index=False):
            out = []
            for c, v in zip(df.columns, row):
                if c in char_cols:
                    out.append('' if v is None or (isinstance(v, float) and math.isnan(v)) else '"' + str(v).replace('"', '""') + '"')
                else: out.append(r_fmt(v))
            f.write(sep.join(out) + '\n')

def build(fig):
    item = f'Baldwin_etal_2017_Figure{fig}'
    snap = pd.read_csv(os.path.join(BUILD, f'{item}_snapshot.csv'), dtype=str, keep_default_na=False, encoding='utf-8')
    assert len(snap) == NROW[fig] and (snap.row_type == 'data').all() and not snap.record_id.duplicated().any()
    assert not snap.panel_site_id.duplicated().any() and (snap.figure == f'Figure {fig}').all()
    assert snap.marker.isin(['movement_dot', 'no_movement_x', 'unclear', 'threshold_circle', 'open_circle_did_not_measure']).all()
    leg = pd.read_csv(os.path.join(BUILD, 'reference_tables', 'Baldwin_etal_2017_legend_colours.csv'), dtype=str, keep_default_na=False)
    master = leg[leg.legend.str.startswith('Fig 6B master')]
    rtag = {6: 'Fig 6E', 7: 'Fig 7D/E'}.get(fig, 'Fig NA')
    ratio_leg = leg[leg.legend.str.contains('threshold-ratio legend') & leg.legend.str.contains(rtag, regex=False)]
    hexm = dict(zip(master.category, master.hex)); hexr = dict(zip(ratio_leg.category, ratio_leg.hex))
    species = 'Tupaia belangeri'   # species key not mounted in Cowork; R reads _keys/General/species_key.csv (variant 'tree shrews')
    rows = []
    for _, s in snap.iterrows():
        train = f"{s.train_ms} ms threshold ratio" if ':' in s.train_ms else f"{s.train_ms} ms"
        common = dict(snapshot_record_id=s.record_id, figure=s.figure, panel=s.panel, panel_role=s.panel_role,
                      case_as_published=s.case_as_published, case_id=s.case_as_published.replace('–', '-'),
                      train=train, train_ms=s.train_ms, site_key=s.site_key, panel_site_id=s.panel_site_id, marker=s.marker, marker_detail=s.marker_detail,
                      x_mm=num(s.x_mm), y_mm=num(s.y_mm), x_px=num(s.x_px), y_px=num(s.y_px), reference_panel=s.reference_panel,
                      image_frame=s.image_frame, source_page=int(s.source_page), how_found=s.how_found,
                      source_location=f"Fig. {fig}{s.panel}, PDF p. {s.source_page} (embedded image px {s.x_px}, {s.y_px})", note=s.note)
        blank = dict(movement_category='', category_order=None, n_categories=None, striped=None, category_share=math.nan, category_legend_hex='',
                     category_legend_distance=math.nan, category_inset_legend_name='', bilateral=None, repeated=None, ratio_class='', ratio_interval_low='',
                     ratio_interval_high='', ratio_legend_hex='', threshold_marker='', threshold_diameter_mm=math.nan, threshold_nearest_rung=None,
                     threshold_nearest_ref_uA=None, threshold_interval_low_uA=None, threshold_interval_high_uA=None, threshold_class_label='')
        if s.panel_role == 'movement map':
            cats = s.tile_categories.split(' | ') if s.tile_categories and not s.tile_categories.startswith('none') else []
            if not cats:
                b = dict(blank); b['movement_category'] = 'none (no movement)' if s.marker == 'no_movement_x' else 'unclear'; b['n_categories'] = 0; b['striped'] = False
                rows.append(dict(row_type='no-movement site' if s.marker == 'no_movement_x' else 'unclear site', measure='evoked movement (body part)', flag=s.colour_flag, **common, **b))
            else:
                shares = [num(v) for v in s.tile_category_shares.split(' | ')]; dists = [num(v) for v in s.legend_distances.split(' | ')]
                inset = s.fig_inset_legend_names.split(' | ') if s.fig_inset_legend_names else [''] * len(cats)
                for k, c in enumerate(cats):
                    b = dict(blank); b.update(movement_category=c, category_order=k + 1, n_categories=len(cats), striped=s.striped == 'TRUE', category_share=shares[k],
                                              category_legend_hex=hexm.get(c, ''), category_legend_distance=dists[k], category_inset_legend_name=inset[k],
                                              bilateral=s.bilateral_B == 'TRUE', repeated=s.repeated_R == 'TRUE')
                    rows.append(dict(row_type='movement category' if s.marker == 'movement_dot' else 'unclear site', measure='evoked movement (body part)', flag=s.colour_flag, **common, **b))
        elif s.panel_role == 'threshold ratio map':
            b = dict(blank); b.update(ratio_class=s.ratio_class, ratio_interval_low=s.ratio_interval_low, ratio_interval_high=s.ratio_interval_high,
                                      ratio_legend_hex=hexr.get(s.ratio_class, '#FFFFFF' if s.ratio_class == 'not measured (white)' else '#E7E7E7' if s.ratio_class == 'grey tile (no movement)' else ''))
            rows.append(dict(row_type='ratio site', measure=f'current-threshold ratio class ({s.train_ms} ms trains)', flag=s.ratio_flag, **common, **b))
        else:
            b = dict(blank); b.update(threshold_marker=s.threshold_marker, threshold_diameter_mm=num(s.threshold_diameter_mm), threshold_nearest_rung=nint(s.threshold_nearest_rung),
                                      threshold_nearest_ref_uA=nint(s.threshold_nearest_ref_uA), threshold_interval_low_uA=nint(s.threshold_interval_low_uA),
                                      threshold_interval_high_uA=nint(s.threshold_interval_high_uA))
            if s.marker == 'threshold_circle':
                lo, hi = b['threshold_interval_low_uA'], b['threshold_interval_high_uA']
                rng = f'<= {hi} uA' if lo is None else f'>= {lo} uA' if hi is None else f'{lo}-{hi} uA'
                b['threshold_class_label'] = f"nearest legend reference {b['threshold_nearest_ref_uA']} uA; interval {rng}; ladder rung {b['threshold_nearest_rung']} of 20"
            elif s.marker == 'open_circle_did_not_measure': b['threshold_class_label'] = 'did not measure (open circle)'
            rows.append(dict(row_type='no-movement site' if s.marker == 'no_movement_x' else 'threshold site', measure='LT-ICMS current threshold (legend circle size class)',
                             flag=s.threshold_flag, **common, **b))
    L = pd.DataFrame(rows)
    out = pd.DataFrame({'record_id': [f'a{i + 1:05d}' for i in range(len(L))], 'row_type': L.row_type, 'snapshot_record_id': L.snapshot_record_id,
                        'species_as_published': 'tree shrew', 'Species': species})
    for c in ['case_as_published', 'case_id', 'figure', 'panel', 'panel_role', 'train', 'train_ms', 'measure', 'site_key', 'panel_site_id', 'marker', 'marker_detail',
              'movement_category', 'category_order', 'n_categories', 'striped', 'category_share', 'category_legend_hex', 'category_legend_distance', 'category_inset_legend_name',
              'bilateral', 'repeated', 'ratio_class', 'ratio_interval_low', 'ratio_interval_high', 'ratio_legend_hex', 'threshold_marker', 'threshold_diameter_mm',
              'threshold_nearest_rung', 'threshold_nearest_ref_uA', 'threshold_interval_low_uA', 'threshold_interval_high_uA', 'threshold_class_label',
              'x_mm', 'y_mm', 'x_px', 'y_px', 'reference_panel', 'image_frame', 'source_page', 'how_found', 'flag']:
        out[c] = L[c].values
    out['observation_level'] = 'cortical penetration site (one panel)'; out['value_origin'] = 'digitised_from_figure'; out['data_role'] = 'primary'
    out['source_location'] = L.source_location.values; out['note'] = L.note.values
    for c in ['category_order', 'n_categories', 'threshold_nearest_rung', 'threshold_nearest_ref_uA', 'threshold_interval_low_uA', 'threshold_interval_high_uA', 'source_page']:
        out[c] = out[c].astype(object).where(out[c].notna(), None)
    # ---- checks
    chk = []
    def add(panel, check, fv, tv, src, note=''):
        chk.append(dict(item=item, panel=panel, check=check, figure_value=fv, table_value=tv, difference=(None if tv is None else fv - tv),
                        result=('reported' if tv is None else 'match' if fv == tv else 'DIFFERS'), table_source=src, note=note))
    for e in EXP[fig]['expected']:
        s = snap[snap.panel == e['panel']]
        dots = int((s.marker == 'movement_dot').sum()); xs = int((s.marker == 'no_movement_x').sum())
        tile_only = int(((s.marker == 'unclear') & s.marker_detail.str.startswith('tile without')).sum())
        x_unclear = int(((s.marker == 'unclear') & s.marker_detail.str.contains('X')).sum())
        add(e['panel'], 'white movement dots', dots, e['t2_responsive'], f"Table 2 printed responsive total, {e['case']} {e['train_ms']} ms")
        add(e['panel'], 'movement sites incl. coloured tiles without a visible dot', dots + tile_only, e['t2_responsive'], 'Table 2 printed responsive total',
            f'{tile_only} tile(s) without a dot counted' if tile_only else '')
        if e['t2_responsive_area_sum'] != e['t2_responsive']:
            add(e['panel'], 'movement sites incl. coloured tiles without a visible dot', dots + tile_only, e['t2_responsive_area_sum'], 'Table 2 sum of six area cells (responsive)',
                'Table 2 printed total differs from its own area cells (known printed discrepancy)')
        add(e['panel'], 'grey X (no movement), incl. unclear probable X', xs + x_unclear, e['t2_tested_area_sum'] - e['t2_responsive_area_sum'],
            'Table 2 area-cell sums: tested - responsive', f'{x_unclear} probable X hidden under a line counted' if x_unclear else '')
        add(e['panel'], 'all sites (tested)', len(s), e['t2_tested_printed'], 'Table 2 printed row total (tested)')
        if e['t2_tested_area_sum'] != e['t2_tested_printed']:
            add(e['panel'], 'all sites (tested)', len(s), e['t2_tested_area_sum'], 'Table 2 sum of six area cells (tested)', 'Table 2 printed total differs from its own area cells (known printed discrepancy)')
        if e['t3']:
            t3_tested, t3_mv, t3_mj, t3_mb, t3_both, t3_tot = e['t3']
            add(e['panel'], 'all sites (tested)', len(s), t3_tested, 'Table 3 total sites tested')
            add(e['panel'], 'movement sites incl. tiles without dot', dots + tile_only, t3_mv, 'Table 3 sites with movements (LT)')
            mv = s[s.marker.isin(['movement_dot', 'unclear']) & (s.tile_categories != '') & ~s.tile_categories.str.startswith('none')]
            st = mv[mv.striped == 'TRUE']; cl = [v.split(' | ') for v in st.tile_categories]
            mj = [sum(c in FL for c in v) >= 2 for v in cl]; mb = [(sum(c not in FL for c in v) + any(c in FL for c in v)) >= 2 for v in cl]
            add(e['panel'], 'striped (multi-movement) tiles', len(st), t3_tot, 'Table 3 total complex movements')
            add(e['panel'], 'striped tiles with >= 2 forelimb joints (multijoint)', sum(mj), t3_mj, 'Table 3 multijoint', 'figure-side rule: >= 2 of Shoulder/Elbow/Wrist/Digits; Table 3 categories overlap')
            add(e['panel'], 'striped tiles with >= 2 body parts (forelimb = 1 part)', sum(mb), t3_mb, 'Table 3 multibody-part', 'figure-side rule, see README')
            add(e['panel'], 'striped tiles both multijoint and multibody-part', sum(a and b for a, b in zip(mj, mb)), t3_both, 'Table 3 multibody-part + multijoint')
    def key_of(p):
        k = snap[snap.panel == p][['site_key', 'marker', 'ratio_class', 'marker_detail']].copy()
        k['moves'] = (k.marker == 'movement_dot') | ((k.marker == 'unclear') & k.marker_detail.str.startswith('tile without'))
        k['no_move'] = (k.marker == 'no_movement_x') | ((k.marker == 'unclear') & k.marker_detail.str.contains('X'))
        return k
    for rp, shp, lop in EXP[fig]['ratio']:
        r = key_of(rp); sh = key_of(shp); lo = key_of(lop)
        m = r[['site_key', 'ratio_class']].merge(sh[['site_key', 'moves', 'no_move']], on='site_key').merge(lo[['site_key', 'moves', 'no_move']], on='site_key', suffixes=('_short', '_long'))
        for cls in sorted(r.ratio_class.unique()): add(rp, f'ratio tiles: {cls}', int((r.ratio_class == cls).sum()), None, '')
        add(rp, 'sites matched to both comparison panels by site_key', len(m), len(r), 'sites in this ratio panel')
        add(rp, 'grey ratio tiles at sites with no movement in the longer-train panel', int(((m.ratio_class == 'grey tile (no movement)') & m.no_move_long).sum()), int(m.no_move_long.sum()), f'no-movement sites in panel {lop}')
        add(rp, 'coloured/white ratio tiles at sites with movement in the longer-train panel', int(((m.ratio_class != 'grey tile (no movement)') & m.moves_long).sum()), int(m.moves_long.sum()), f'movement sites in panel {lop}')
        if shp != lop:
            add(rp, 'burgundy tiles at sites with no movement in the short train and movement in the long train',
                int((m.ratio_class.str.contains('burgundy') & m.no_move_short & m.moves_long).sum()), int((m.no_move_short & m.moves_long).sum()), f'X in {shp} and movement in {lop}')
    for tp, mvp in EXP[fig]['thr']:
        t = snap[snap.panel == tp]; mv = snap[snap.panel == mvp]
        add(tp, 'filled black threshold circles', int((t.marker == 'threshold_circle').sum()), None, '')
        add(tp, "open 'did not measure' circles", int((t.marker == 'open_circle_did_not_measure').sum()), None, '')
        add(tp, 'circles (filled + open) vs movement dots in panel', int(t.marker.isin(['threshold_circle', 'open_circle_did_not_measure']).sum()), int((mv.marker == 'movement_dot').sum()), f'movement dots in panel {mvp}')
        add(tp, 'grey X vs grey X in movement panel', int((t.marker == 'no_movement_x').sum()), int((mv.marker == 'no_movement_x').sum()), f'panel {mvp}')
        e = [x for x in EXP[fig]['expected'] if x['panel'] == mvp][0]
        add(tp, 'circles (filled + open) vs Table 3 movement sites', int(t.marker.isin(['threshold_circle', 'open_circle_did_not_measure']).sum()), e['t3'][1], 'Table 3 sites with movements (LT)')
    checks = pd.DataFrame(chk)
    # verify expectations against built Table 2/3 CSVs
    t2 = pd.read_csv(os.path.join(PAPER, 'Baldwin_etal_2017_Table2.csv')); t3 = pd.read_csv(os.path.join(PAPER, 'Baldwin_etal_2017_Table3.csv'))
    for e in EXP[fig]['expected']:
        tt = t2[(t2.case_as_published == e['case']) & (t2.stimulus_duration_ms == int(e['train_ms']))]
        tot = tt[tt.area_as_published == 'Total'].iloc[0]; ar = tt[tt.area_as_published != 'Total']
        assert tot.responsive_sites == e['t2_responsive'] and tot.tested_sites == e['t2_tested_printed']
        assert ar.responsive_sites.sum() == e['t2_responsive_area_sum'] and ar.tested_sites.sum() == e['t2_tested_area_sum']
        if e['t3']:
            r3 = t3[t3.case_as_published == e['case']].iloc[0]
            assert (r3.sites_tested, r3.sites_with_movements_LT_ICMS, r3.total_complex_numeric) == (e['t3'][0], e['t3'][1], e['t3'][5])
    # write
    non_char = {'category_order', 'n_categories', 'striped', 'category_share', 'category_legend_distance', 'bilateral', 'repeated', 'threshold_diameter_mm',
                'threshold_nearest_rung', 'threshold_nearest_ref_uA', 'threshold_interval_low_uA', 'threshold_interval_high_uA', 'x_mm', 'y_mm', 'x_px', 'y_px', 'source_page'}
    char_cols = {c for c in out.columns if c not in non_char}
    write_r(out, os.path.join(BUILD, f'{item}.csv'), ',', char_cols)
    write_r(out, os.path.join(TSV_DIR, f'10.1093_cercor_bhv329_Figure{fig}.tsv'), '\t', char_cols)
    cc = {'item', 'panel', 'check', 'result', 'table_source', 'note'}
    checks['table_value'] = checks['table_value'].astype(object).where(checks['table_value'].notna(), None)
    checks['difference'] = checks['difference'].astype(object).where(checks['difference'].notna(), None)
    write_r(checks.astype(object).where(checks.notna(), None), os.path.join(BUILD, 'reference_tables', f'{item}_count_checks.csv'), ',', cc)
    print(f'== {item}: {len(out)} rows x {out.shape[1]} cols; {int((checks.result == "DIFFERS").sum())} count checks differ (reported, not balanced)')
    print(checks[['panel', 'check', 'figure_value', 'table_value', 'result']].to_string(index=False))
    return out, checks
if __name__ == '__main__':
    os.makedirs(TSV_DIR, exist_ok=True)
    for f in (6, 7, 11, 12): build(f)
