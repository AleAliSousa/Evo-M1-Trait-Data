"""Build the frozen site-level snapshots for Baldwin et al. 2017 Figs 6, 7, 11, 12 (hybrid trace).
Inputs: native embedded figure images (fig*_native.png, extracted from src.pdf), det_auto.json (template detections),
manual_edits.csv (hand additions/removals), regs_frozen.json (panel registrations), letters_manual.csv (B/R by eye)."""
import sys, json, csv, os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np
from scipy import ndimage as ndi
from lib import load, detect_open
from config import PANELS
from palette import *
from thresh import fit_anchored, LADDER, LABELLED
from build_sites import build
OUT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))
PAGE = {6: 7, 7: 8, 11: 11, 12: 12}
FRAME = {6: 'PDF p.7 embedded JPEG, native 966x1200 px (~175 ppi)', 7: 'PDF p.8 embedded JPEG, native 1109x1158 px (~175 ppi)',
         11: 'PDF p.11 embedded JPEG, native 963x820 px (~175 ppi)', 12: 'PDF p.12 embedded JPEG, native 963x906 px (~175 ppi)'}
CASE_PUB = {'14-88': '14–88', '14-89': '14–89', '14-39': '14–39', '14-124': '14–124', '14-36': '14–36', '14-93': '14–93'}
BARS = {(6, 'E'): (652, 765, 1137, 1141), (7, 'E'): (968, 1059, 1092, 1096), (11, 'A'): (150, 250, 387, 391),
        (11, 'B'): (596, 692, 386, 390), (12, 'A'): (445, 545, 421, 425), (12, 'B'): (823, 940, 418, 422)}
SCALE_FOR_CASE = {(6, 'C'): (6, 'E'), (7, 'B'): (7, 'E'), (11, 'A'): (11, 'A'), (11, 'B'): (11, 'B'), (12, 'A'): (12, 'A'), (12, 'B'): (12, 'B')}
regs = {k: np.array(v) for k, v in json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'regs_frozen.json'))).items()}
def apply(M, x, y): return float(x * M[0, 0] + y * M[1, 0] + M[2, 0]), float(x * M[0, 1] + y * M[1, 1] + M[2, 1])
def inv(M):
    A = np.eye(3); A[:2, :2] = M[:2].T; A[:2, 2] = M[2]; Ai = np.linalg.inv(A); return np.r_[Ai[:2, :2].T, Ai[:2, 2][None]]

def scale_bar(fig, p):
    xa, xb, ya, yb = BARS[(fig, p)]; a = load(fig); D = 255 - a.max(2)[ya:yb + 1, xa:xb + 1]
    rows = [r for r in range(D.shape[0]) if np.median(D[r, 10:-10]) > 180]
    full = np.median(D[rows][:, 10:-10]); prof = (D[rows] / full).mean(0)
    core = np.nonzero(prof > 0.85)[0]; i0, i1 = core.min(), core.max()
    assert (prof[i0:i1 + 1] > 0.85).all(), 'scale bar interrupted'
    fl = float(np.clip(prof[i0 - 1], 0, 1)); fr = float(np.clip(prof[i1 + 1], 0, 1))
    L = float(i1 - i0 + 1 + fl + fr)
    return dict(length_px=L, px_per_mm=L / 2.0, left_px=float(xa + i0 - 0.5 - fl), right_px=float(xa + i1 + 0.5 + fr), y_px=float(ya + np.mean(rows)), rows=len(rows))

# ---------- colour classification ----------
_cache = {}
def prep(fig, p):
    if (fig, p) not in _cache:
        a = load(fig); x0, y0, x1, y1 = PANELS[fig][p]['bbox']; sub = a[y0:y1, x0:x1]
        m = [ndi.uniform_filter(sub[..., c], 3) for c in range(3)]; m2 = [ndi.uniform_filter(sub[..., c] ** 2, 3) for c in range(3)]
        sd = np.mean([np.sqrt(np.maximum(m2[c] - m[c] ** 2, 0)) for c in range(3)], 0)
        blk = ndi.binary_dilation(sub.max(2) < 75, iterations=1)
        _cache[(fig, p)] = (sub, sd, blk)
    return _cache[(fig, p)]
def region(fig, p, site, allsites, R=13, rmin=3.5, margin=1.5):
    sub, sd, blk = prep(fig, p); x0, y0 = PANELS[fig][p]['bbox'][:2]; sx, sy = site['x'] - x0, site['y'] - y0
    ys, xs = np.mgrid[max(int(sy - R), 0):min(int(sy + R) + 1, sub.shape[0]), max(int(sx - R), 0):min(int(sx + R) + 1, sub.shape[1])]
    r = np.hypot(xs - sx, ys - sy); ok = (r <= R) & (r >= rmin)
    O = np.array([(o['x'] - x0, o['y'] - y0) for o in allsites if o is not site])
    if len(O): ok &= (r + margin <= np.min(np.hypot(xs[..., None] - O[:, 0], ys[..., None] - O[:, 1]), -1))
    return ys[ok], xs[ok], sx, sy
MASTER = {n: np.array(c, float) for n, c, _ in LEGEND_6B}
PAL = [(np.array(c, float), n, False) for n, c, _ in LEGEND_6B] + [(np.array(v, float), cat, tuple(v) in UNCLEAR_VARIANTS) for v, cat, _ in VARIANTS]
PAL_RGB = np.array([p[0] for p in PAL]); PAL_CAT = [p[1] for p in PAL]; PAL_UNC = np.array([p[2] for p in PAL])
def movement_colour(fig, p, site, allsites):
    sub, sd, blk = prep(fig, p); ys, xs, sx, sy = region(fig, p, site, allsites)
    px = sub[ys, xs]; mx = px.max(1); mn = px.min(1); sat = mx - mn
    dpal = np.sqrt(((px[:, None, :] - PAL_RGB[None]) ** 2).sum(-1)).min(1)
    # thin 2-px stripes fail the 3x3 uniformity test; accept them when they sit close to a palette colour.
    # Red-yellow blends sit near Torso/Eye squint, so the fallback never admits those two categories.
    fb = (dpal < 20) & ~np.isin(np.array([PAL_CAT[k] for k in np.sqrt(((px[:, None, :] - PAL_RGB[None]) ** 2).sum(-1)).argmin(1)]), ['Torso', 'Eye squint'])
    valid = (~blk[ys, xs]) & ((sd[ys, xs] < 14) | fb) & (mx >= 80)
    grey = valid & (sat < 25)
    col = valid & (sat >= 25)
    res = dict(n_valid=int(valid.sum()), grey_share=float(grey.sum() / max(valid.sum(), 1)), n_col=int(col.sum()))
    P = px[col]; yk = ys[col]; xk = xs[col]
    if len(P) == 0: res.update(cats={}, order=[], runs=[]); return res
    D = np.sqrt(((P[:, None, :] - PAL_RGB[None]) ** 2).sum(-1)); j = D.argmin(1)
    cat = np.array([PAL_CAT[k] for k in j]); unc = PAL_UNC[j]
    cats = {}
    for c in dict.fromkeys(cat):
        s = cat == c; med = np.median(P[s], 0)
        cats[c] = dict(n=int(s.sum()), share=float(s.mean()), med=med, dist=float(np.linalg.norm(med - MASTER[c])), unc=float(unc[s].mean()))
    rows = {}
    for yy, xx, c in zip(yk, xk, cat):
        if abs(xx - sx) <= 6: rows.setdefault(int(yy), []).append(c)
    seq = [max(set(v), key=v.count) for _, v in sorted(rows.items())]
    runs = []
    for c in seq:
        if runs and runs[-1][0] == c: runs[-1][1] += 1
        else: runs.append([c, 1])
    present = [c for c, v in cats.items() if v['share'] >= 0.08 and v['n'] >= 5]
    order = []
    for c, L in runs:
        if c in present and c not in order: order.append(c)
    for c in sorted(present, key=lambda c: -cats[c]['share']):
        if c not in order: order.append(c)
    res.update(cats=cats, order=order, runs=runs, present=present,
               n_runs=len([1 for i, (c, L) in enumerate(runs) if c in present and (i == 0 or runs[i - 1][0] != c)]),
               trace=[c for c, v in cats.items() if c not in present and v['share'] >= 0.03 and v['n'] >= 3])
    return res
RATIO = {6: RATIO_6, 7: RATIO_7}
def ratio_colour(fig, p, site, allsites):
    sub, sd, blk = prep(fig, p); ys, xs, sx, sy = region(fig, p, site, allsites, rmin=4.0)
    px = sub[ys, xs]; valid = (~blk[ys, xs]) & (sd[ys, xs] < 10) & (px.max(1) >= 60)
    P = px[valid]
    if len(P) < 10: return dict(n=int(len(P)), cls='unclear', flag='too few tile pixels')
    L = {n: np.array(c, float) for n, c, _ in RATIO[fig]}
    allc = {**{k: L[k] for k in RAMP}, 'burgundy': L['no movement with ST-ICMS (burgundy)'], 'white': np.array([255., 255, 255]), 'grey': np.array([231., 231, 231])}
    names = list(allc); C = np.array([allc[k] for k in names])
    jj = np.sqrt(((P[:, None, :] - C[None]) ** 2).sum(-1)).argmin(1)
    maj = np.bincount(jj, minlength=len(names)).argmax()
    med = np.median(P[jj == maj], 0)
    ramp = [L[k] for k in RAMP]
    best = None
    for i in range(len(RAMP) - 1):
        a, b = ramp[i], ramp[i + 1]; t = float(np.clip(np.dot(med - a, b - a) / np.dot(b - a, b - a), 0, 1))
        d = float(np.linalg.norm(med - (a + t * (b - a))))
        if best is None or d < best[0]: best = (d, i, t)
    others = {'no movement with ST-ICMS (burgundy)': L['no movement with ST-ICMS (burgundy)'], 'not measured (white)': np.array([255., 255, 255]), 'grey tile (no movement)': np.array([231., 231, 231])}
    dn = {k: float(np.linalg.norm(med - v)) for k, v in others.items()}
    k_other = min(dn, key=dn.get)
    disc = {**{k: float(np.linalg.norm(med - L[k])) for k in RAMP}, **dn}
    nearest = min(disc, key=disc.get)
    out = dict(n=int(len(P)), med=med, nearest=nearest, nearest_dist=disc[nearest])
    if dn[k_other] < best[0]:
        out.update(cls=k_other, lo='', hi='', t='', ramp_dist=dn[k_other], flag='')
    else:
        d, i, t = best; a, b = RAMP[i], RAMP[i + 1]
        if t <= 0.25: cls, lo, hi, flag = a, a, a, ''
        elif t >= 0.75: cls, lo, hi, flag = b, b, b, ''
        else: cls, lo, hi, flag = f'between {a} and {b}', a, b, 'intermediate colour between two legend classes'
        out.update(cls=cls, lo=lo, hi=hi, t=round(t, 2), ramp_dist=d, flag=flag)
    if out['ramp_dist'] > 35: out['flag'] = (out['flag'] + '; ' if out['flag'] else '') + 'tile colour far from legend ramp'
    return out

# ---------- thresholds ----------
_lad = {}
def ladder(fig):
    if fig not in _lad:
        a = load(fig); L = LADDER[fig]
        _lad[fig] = [dict(rung=i + 1, label=LABELLED.get(i + 1), y=y, **fit_anchored(a, L['x'], y)) for i, y in enumerate(L['ys'])]
    return _lad[fig]
D_TOL = 0.75  # px; diameter reading tolerance (JPEG edge + fit), used to make intervals conservative
def threshold_class(fig, d):
    lad = ladder(fig); D = np.array([l['d'] for l in lad]); rung = int(np.argmin(np.abs(D - d))) + 1
    refs = [(l['label'], l['d']) for l in lad if l['label']]          # large -> small circle = low -> high current
    near = min(refs, key=lambda r: abs(r[1] - d))
    bigger = [u for u, dr in refs if dr >= d + D_TOL]                    # reference circles clearly larger -> lower current
    smaller = [u for u, dr in refs if dr <= d - D_TOL]                   # clearly smaller -> higher current
    lo = max(bigger) if bigger else ''
    hi = min(smaller) if smaller else ''
    return dict(rung=rung, rung_d=float(D[rung - 1]), near=near[0], near_d=near[1], lo=lo, hi=hi)

OVR = {r['panel_site_ref']: r for r in csv.DictReader(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'thr_overrides.csv')))}
def letters():
    L = {}
    for r in csv.DictReader(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'letters_manual.csv'))):
        L.setdefault(r['fig'] + r['panel'], []).append(r)
    return L

def build_all():
    S = build()
    LET = letters()
    out = {}
    for fig in (6, 7, 11, 12):
        rows = []
        # reference frames & scale per case
        cases = {}
        for p, c in PANELS[fig].items(): cases.setdefault(c['ref'], []).append(p)
        for ref, plist in cases.items():
            sb_fig, sb_p = SCALE_FOR_CASE[(fig, ref)]; sb = scale_bar(sb_fig, sb_p)
            ox, oy = PANELS[fig][ref]['bbox'][:2]
            seeds = []  # site keys in ref frame
            panel_sites = {}
            for p in plist:
                c = PANELS[fig][p]; key = f'{fig}{p}'
                if c['kind'] == 'threshold':
                    Mi = inv(regs[key]); mv = f"{fig}{c['ref']}"
                    sl = []
                    for t in S[mv]:
                        if t['kind'] in ('dot', 'tile_only'):
                            x, y = apply(Mi, t['x'], t['y']); sl.append(dict(x=x, y=y, kind='thr', how='auto_registered', src_id=t['id'], src_how=t['how']))
                    for t in S[key]:
                        if t['kind'] == 'x': sl.append(dict(t))
                    sl.sort(key=lambda s: (round(s['y'] / 6), s['x']))
                    for i, s in enumerate(sl): s['id'] = i + 1
                else:
                    sl = [dict(t) for t in S[key] if t['kind'] != 'ghost']
                panel_sites[p] = sl
            # shared keys: seeds from reference panel order
            for p in plist:
                key = f'{fig}{p}'
                for s in panel_sites[p]:
                    s['xr'], s['yr'] = apply(regs[key], s['x'], s['y'])
            for s in panel_sites[ref]: seeds.append(dict(x=s['xr'], y=s['yr']))
            for p in plist:
                if p == ref:
                    for i, s in enumerate(panel_sites[p]): s['key'] = i
                    continue
                cand = sorted(((np.hypot(s['xr'] - k['x'], s['yr'] - k['y']), si, ki) for si, s in enumerate(panel_sites[p]) for ki, k in enumerate(seeds)), key=lambda t: t[0])
                used_s, used_k = set(), set()
                for d, si, ki in cand:
                    if d > 4.5: break
                    if si in used_s or ki in used_k: continue
                    panel_sites[p][si]['key'] = ki; used_s.add(si); used_k.add(ki)
                for si, s in enumerate(panel_sites[p]):
                    if si not in used_s: seeds.append(dict(x=s['xr'], y=s['yr'])); s['key'] = len(seeds) - 1
            case = PANELS[fig][ref]['case']
            for p in plist:
                c = PANELS[fig][p]; key = f'{fig}{p}'; allsites = panel_sites[p]
                for s in allsites:
                    r = dict(figure=f'Figure {fig}', panel=p, panel_role={'movement': 'movement map', 'ratio': 'threshold ratio map', 'threshold': 'threshold map'}[c['kind']],
                             case=CASE_PUB[case], train_ms=c['train'].replace(' ms', ''), panel_site_id=f"{fig}{p}_{s['id']:02d}",
                             site_key=f"{case}_S{s['key'] + 1:02d}", x_px=round(s['x'], 1), y_px=round(s['y'], 1), image_frame=FRAME[fig],
                             x_ref_px=round(s['xr'], 1), y_ref_px=round(s['yr'], 1), reference_panel=ref,
                             x_mm=round((s['xr'] - ox) / sb['px_per_mm'], 3), y_mm=round((s['yr'] - oy) / sb['px_per_mm'], 3),
                             source_page=PAGE[fig])
                    k = s['kind']; note = s.get('note', '')
                    how = s.get('how', 'auto')
                    r.update(marker='', marker_detail='', tile_categories='', n_tile_categories='', striped='', tile_category_shares='', tile_rgb_medians='',
                             legend_distances='', colour_flag='', fig_inset_legend_names='', bilateral_B='', repeated_R='', letter_xy_px='',
                             ratio_class='', ratio_interval_low='', ratio_interval_high='', ratio_ramp_t='', ratio_tile_rgb='', ratio_nearest_legend='', ratio_legend_distance='', ratio_flag='',
                             threshold_marker='', threshold_diameter_px='', threshold_diameter_mm='', threshold_nearest_rung='', threshold_rung_diameter_px='',
                             threshold_nearest_ref_uA='', threshold_interval_low_uA='', threshold_interval_high_uA='', threshold_fit_rays_used='', threshold_fit_centre_shift_px='', threshold_flag='')
                    if c['kind'] == 'threshold':
                        if k == 'x':
                            r.update(marker='no_movement_x')
                        else:
                            a = load(fig); f = fit_anchored(a, s['x'], s['y']); how_override = ''
                            src_note = f"position registered from Fig {fig}{c['ref']} site {s['src_id']:02d}"
                            if f['d'] <= 1.0:
                                x0, y0 = int(s['x']) - 20, int(s['y']) - 20
                                op = [o for o in detect_open(a, (x0, y0, x0 + 41, y0 + 41), thr=0.5) if np.hypot(o['x'] - s['x'], o['y'] - s['y']) <= 4]
                                ov = OVR.get(f"{fig}{c['ref']}_{s['src_id']:02d}")
                                if ov:
                                    r.update(marker=ov['marker'], threshold_marker='open circle (did not measure)'); s['src_how'] = 'auto'; how_override = ov['note']
                                elif op:
                                    r.update(marker='open_circle_did_not_measure', threshold_marker='open circle (did not measure)')
                                else:
                                    r.update(marker='unclear', marker_detail='no threshold circle visible at registered site', threshold_marker='none visible', threshold_flag='unclear: no circle at registered movement site')
                            else:
                                tc = threshold_class(fig, f['d'])
                                s['x'], s['y'] = f['cx'], f['cy']; r['x_px'], r['y_px'] = round(f['cx'], 1), round(f['cy'], 1)
                                flag = ''
                                if f['n_used'] < 30 or f['shift'] > 2.5: flag = 'unclear: circle overlaps a neighbouring circle or line; diameter from partial outline'
                                r.update(marker='threshold_circle', threshold_marker='filled black circle', threshold_diameter_px=round(f['d'], 2),
                                         threshold_diameter_mm=round(f['d'] / sb['px_per_mm'], 3), threshold_nearest_rung=tc['rung'], threshold_rung_diameter_px=round(tc['rung_d'], 2),
                                         threshold_nearest_ref_uA=tc['near'], threshold_interval_low_uA=tc['lo'], threshold_interval_high_uA=tc['hi'],
                                         threshold_fit_rays_used=f['n_used'], threshold_fit_centre_shift_px=round(f['shift'], 2), threshold_flag=flag)
                            how = 'auto_registered'; note = src_note + ('; movement-panel site was ' + s['src_how'] if s['src_how'] != 'auto' else '')
                            if how_override:
                                how = 'manual_adjusted'; note = src_note + '; ' + how_override
                    else:
                        if k == 'dot': r['marker'] = 'movement_dot'
                        elif k == 'x': r['marker'] = 'no_movement_x'
                        elif k == 'x_unclear': r.update(marker='unclear', marker_detail='probable no-movement X hidden under area-border line')
                        elif k == 'tile_only': r.update(marker='unclear', marker_detail='tile without visible white dot (see note)')
                        if c['kind'] == 'movement':
                            mc = movement_colour(fig, p, s, allsites)
                            if k in ('x', 'x_unclear'):
                                r['tile_categories'] = 'none (grey no-movement tile)' if mc['grey_share'] >= 0.5 else ''
                                r['n_tile_categories'] = 0
                                r['striped'] = 'FALSE'
                                if mc['grey_share'] < 0.5: r['colour_flag'] = f"unclear: X site tile is not mainly grey (grey share {mc['grey_share']:.2f})"
                                else: r['colour_flag'] = 'ok'
                            else:
                                order = mc['order']; cats = mc['cats']
                                r['tile_categories'] = ' | '.join(order); r['n_tile_categories'] = len(order)
                                r['tile_category_shares'] = ' | '.join(f"{cats[o]['share']:.2f}" for o in order)
                                r['tile_rgb_medians'] = ' | '.join('{:.0f},{:.0f},{:.0f}'.format(*cats[o]['med']) for o in order)
                                r['legend_distances'] = ' | '.join(f"{cats[o]['dist']:.1f}" for o in order)
                                striped = len(order) > 1 and mc['n_runs'] >= 3
                                r['striped'] = 'TRUE' if striped else 'FALSE'
                                flags = []
                                if not order: flags.append('unclear: no coloured tile pixels')
                                if len(order) > 1 and not striped: flags.append('unclear: two colours without stripe alternation (possible tile boundary)')
                                for o in order:
                                    if cats[o]['unc'] > 0.5: flags.append(f'unclear: {o} assigned from off-legend dark blue-purple (100,44,148); nearest legend colour Vibrissa')
                                if fig == 12 and 'Vibrissa' in order: flags.append('Fig 12 inset legend lists no Vibrissa; purple named from the Fig 6B master legend')
                                if mc['n_col'] < 40 and order: flags.append(f"few tile pixels ({mc['n_col']})")
                                if mc['trace']: flags.append('trace colours ignored: ' + ', '.join(mc['trace']))
                                r['colour_flag'] = '; '.join(flags) if flags else 'ok'
                                if fig == 7:
                                    sw = {'Elbow': 'Wrist', 'Wrist': 'Elbow'}
                                    r['fig_inset_legend_names'] = ' | '.join(sw.get(o, o) for o in order)
                                elif fig == 11:
                                    r['fig_inset_legend_names'] = ' | '.join({'Torso': 'Trunk', 'Vibrissa': 'Vibrissae'}.get(o, o) for o in order)
                        elif c['kind'] == 'ratio':
                            rc = ratio_colour(fig, p, s, allsites)
                            if rc['cls'] == 'unclear':
                                r.update(ratio_class='unclear', ratio_flag=rc['flag'])
                            else:
                                r.update(ratio_class=rc['cls'], ratio_interval_low=rc['lo'], ratio_interval_high=rc['hi'], ratio_ramp_t=rc['t'],
                                         ratio_tile_rgb='{:.0f},{:.0f},{:.0f}'.format(*rc['med']), ratio_nearest_legend=rc['nearest'],
                                         ratio_legend_distance=round(rc['nearest_dist'], 1), ratio_flag=rc['flag'])
                            if k in ('x', 'x_unclear') and rc.get('cls') != 'grey tile (no movement)':
                                r['ratio_flag'] = (r['ratio_flag'] + '; ' if r['ratio_flag'] else '') + 'grey X printed on a non-grey tile (as printed)'
                        # letters
                        for L in LET.get(key, []):
                            lx, ly = float(L['x']), float(L['y'])
                            cand = [(np.hypot(t['x'] - lx, t['y'] - ly), t['id']) for t in allsites if t['kind'] in ('dot', 'tile_only')]
                            if min(cand)[1] == s['id']:
                                r['bilateral_B' if L['letter'] == 'B' else 'repeated_R'] = 'TRUE'
                                r['letter_xy_px'] = (r['letter_xy_px'] + '; ' if r['letter_xy_px'] else '') + f"{L['letter']} at {lx:.0f},{ly:.0f}"
                        if c['kind'] == 'movement' and k in ('dot', 'tile_only'):
                            r['bilateral_B'] = r['bilateral_B'] or 'FALSE'; r['repeated_R'] = r['repeated_R'] or 'FALSE'
                    r['how_found'] = how if how in ('auto', 'manual_added', 'manual_adjusted', 'auto_registered') else how
                    r['note'] = note
                    r['_draw'] = dict(x=s['x'], y=s['y'], kind=k, how=how, d=r.get('threshold_diameter_px') or 0)
                    rows.append(r)
            out.setdefault(fig, {})['scale_' + ref] = sb
        out.setdefault(fig, {})['rows'] = rows
    return out

if __name__ == '__main__':
    res = build_all()
    import pickle; pickle.dump(res, open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'snapshot_build.pkl'), 'wb'))
    for fig, v in res.items():
        print(fig, len(v['rows']), {k: v2 for k, v2 in v.items() if k.startswith('scale')})
