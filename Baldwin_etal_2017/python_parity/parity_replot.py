"""Python parity of Baldwin_etal_2017_Figure{6,7,11,12}_replot.R (R NOT RUN). Reads only <Item>.csv + legend colour table."""
import os, math
import pandas as pd, numpy as np
import matplotlib; matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.patches import Wedge, Circle
BUILD = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))
LAYOUT = {6: (('C', 'D', 'E'), 1, 3, 16, 6), 7: (('B', 'C', 'D', 'E'), 2, 2, 12.7, 11.3), 11: (('A', 'B', 'C', 'D'), 2, 2, 12.7, 11.3), 12: (('A', 'B', 'C', 'D'), 2, 2, 12.7, 12)}
NROW = {6: 164, 7: 381, 11: 218, 12: 248}
leg = pd.read_csv(os.path.join(BUILD, 'reference_tables', 'Baldwin_etal_2017_legend_colours.csv'), dtype=str, keep_default_na=False)
def pie(ax, x, y, cols, r):
    if len(cols) == 1: ax.add_patch(Circle((x, y), r, fc=cols[0], ec='black', lw=0.6)); return
    n = len(cols)
    for k, c in enumerate(cols):
        a0 = 90 + 360 * k / n; ax.add_patch(Wedge((x, y), r, a0, a0 + 360 / n, fc=c, ec='none'))
    ax.add_patch(Circle((x, y), r, fc='none', ec='black', lw=0.6))
for fig, (panels, nr, nc, W, H) in LAYOUT.items():
    item = f'Baldwin_etal_2017_Figure{fig}'
    d = pd.read_csv(os.path.join(BUILD, f'{item}.csv'), keep_default_na=False, na_values=[''],
                    dtype={'ratio_class': str, 'ratio_interval_low': str, 'ratio_interval_high': str})
    assert len(d) == NROW[fig]
    rl = leg[leg.legend.str.contains('threshold-ratio legend') & leg.legend.str.contains({6: 'Fig 6E', 7: 'Fig 7D/E'}.get(fig, 'Fig NA'), regex=False)]
    hx = lambda c: dict(zip(rl.category, rl.hex)).get(c, '#FFFFFF' if c == 'not measured (white)' else '#E7E7E7' if c == 'grey tile (no movement)' else '#000000')
    xr = (d.x_mm.min() - 0.3, d.x_mm.max() + 0.3); yr = (d.y_mm.min() - 0.3, d.y_mm.max() + 0.3)
    f, axs = plt.subplots(nr, nc, figsize=(W, H), dpi=150); axs = np.atleast_1d(axs).ravel()
    for ax, p in zip(axs, panels):
        s = d[d.panel == p]; sites = s.drop_duplicates('panel_site_id'); role = sites.panel_role.iloc[0]
        ax.set_xlim(*xr); ax.set_ylim(yr[1], yr[0]); ax.set_aspect('equal')
        ax.set_xlabel('x (mm, from panel origin)'); ax.set_ylabel('y (mm, down)')
        ax.set_title(f"Fig. {fig}{p} -- {sites.case_as_published.iloc[0]}, {sites.train.iloc[0]} ({role})", fontsize=9)
        for _, st in sites.iterrows():
            x, y = st.x_mm, st.y_mm
            if st.marker == 'no_movement_x': ax.plot(x, y, marker='x', color='#737373', ms=5, mew=1.5); continue
            if role == 'movement map':
                c = s[s.panel_site_id == st.panel_site_id].sort_values('category_order')
                cols = [v for v in c.category_legend_hex if isinstance(v, str) and v]
                if not cols: ax.plot(x, y, marker='x', color='#737373', ms=5); continue
                pie(ax, x, y, cols, 0.13)
                if st.marker == 'unclear': ax.add_patch(Circle((x, y), 0.19, fc='none', ec='red', lw=1.2))
                lab = ('B' if st.bilateral is True or st.bilateral == 'TRUE' else '') + ('R' if st.repeated is True or st.repeated == 'TRUE' else '')
                if lab: ax.text(x + 0.17, y + 0.12, lab, fontsize=6, fontweight='bold', ha='center', va='center')
            elif role == 'threshold ratio map':
                cl = st.ratio_class
                cols = [hx(st.ratio_interval_low), hx(st.ratio_interval_high)] if str(cl).startswith('between') else [hx(cl)]
                pie(ax, x, y, cols, 0.13)
                if st.marker == 'unclear': ax.add_patch(Circle((x, y), 0.19, fc='none', ec='red', lw=1.2))
            else:
                if st.marker == 'threshold_circle': ax.add_patch(Circle((x, y), st.threshold_diameter_mm / 2, fc='black', ec='black'))
                elif st.marker == 'open_circle_did_not_measure': ax.add_patch(Circle((x, y), 0.09, fc='none', ec='black', lw=1.5))
                else: ax.text(x, y, '?', color='red')
        ax.plot([xr[0] + 0.2, xr[0] + 2.2], [yr[1] - 0.25] * 2, color='black', lw=3); ax.text(xr[0] + 1.2, yr[1] - 0.45, '2 mm', fontsize=7, ha='center')
    for ax in axs[len(panels):]: ax.axis('off')
    f.tight_layout(); f.savefig(os.path.join(BUILD, f'{item}_replot.png')); plt.close(f)
    print('wrote', item + '_replot.png')
