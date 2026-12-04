import sys, os, json; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np, pandas as pd
from PIL import Image, ImageDraw, ImageFont
from lib import load
from config import PANELS
W = os.path.dirname(os.path.abspath(__file__)); OUT = os.path.abspath(os.path.join(W, '..'))
COL = {'auto': (0, 190, 255), 'manual_added': (255, 0, 255), 'manual_adjusted': (255, 140, 0), 'auto_registered': (0, 200, 0)}
try: FONT = ImageFont.truetype('/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf', 13); FONTL = ImageFont.truetype('/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf', 18)
except Exception: FONT = FONTL = ImageFont.load_default()
SC = 2
for fig in (6, 7, 11, 12):
    item = f'Baldwin_etal_2017_Figure{fig}'
    s = pd.read_csv(os.path.join(OUT, f'{item}_snapshot.csv'), dtype=str, keep_default_na=False)
    a = load(fig).astype(np.uint8); H, Wd = a.shape[:2]
    xs = [PANELS[fig][p]['bbox'] for p in PANELS[fig]]
    x0 = min(b[0] for b in xs); y0 = min(b[1] for b in xs); x1 = max(b[2] for b in xs); y1 = max(b[3] for b in xs)
    im = Image.fromarray(a[y0:y1, x0:x1]).resize(((x1 - x0) * SC, (y1 - y0) * SC), Image.LANCZOS)
    # fade the source slightly so marks stand out
    im = Image.blend(im, Image.new('RGB', im.size, (255, 255, 255)), 0.25)
    d = ImageDraw.Draw(im)
    for _, r in s.iterrows():
        X = (float(r.x_px) - x0 + 0.5) * SC; Y = (float(r.y_px) - y0 + 0.5) * SC
        c = COL.get(r.how_found, (0, 0, 0)); num = r.panel_site_id.split('_')[1].lstrip('0')
        if r.marker == 'no_movement_x':
            R = 6 * SC; d.rectangle([X - R, Y - R, X + R, Y + R], outline=c, width=3)
        elif r.marker == 'threshold_circle':
            R = float(r.threshold_diameter_px) / 2 * SC + 2; d.ellipse([X - R, Y - R, X + R, Y + R], outline=c, width=3)
        elif r.marker == 'unclear':
            R = 9 * SC; d.ellipse([X - R, Y - R, X + R, Y + R], outline=(255, 0, 0), width=4)
            d.ellipse([X - R + 4, Y - R + 4, X + R - 4, Y + R - 4], outline=c, width=2)
        else:
            R = 6 * SC; d.ellipse([X - R, Y - R, X + R, Y + R], outline=c, width=3)
        tx, ty = X + 7 * SC, Y - 9 * SC
        for ox, oy in ((-1, 0), (1, 0), (0, -1), (0, 1), (-1, -1), (1, 1)): d.text((tx + ox, ty + oy), num, fill=(255, 255, 255), font=FONT)
        d.text((tx, ty), num, fill=(0, 0, 0), font=FONT)
    # key
    key = [('auto (template detection)', COL['auto']), ('manual_added (hand trace)', COL['manual_added']), ('manual_adjusted', COL['manual_adjusted']),
           ('auto_registered (threshold circle at registered movement site)', COL['auto_registered']), ('red outer ring = marker unclear', (255, 0, 0))]
    kh = 30 * (len(key) + 2)
    canvas = Image.new('RGB', (im.size[0], im.size[1] + kh), (255, 255, 255)); canvas.paste(im, (0, 0)); dk = ImageDraw.Draw(canvas)
    dk.text((10, im.size[1] + 6), f'{item}: PDF p.{s.source_page.iloc[0]} embedded JPEG (native px x{SC}). Circle = dot / threshold circle; square = grey X; number = panel_site_id', fill=(0, 0, 0), font=FONT)
    for i, (t, c) in enumerate(key):
        yy = im.size[1] + 36 + 30 * i; dk.rectangle([12, yy, 34, yy + 18], outline=c, width=4); dk.text((44, yy - 2), t, fill=(0, 0, 0), font=FONTL)
    counts = s.groupby(['panel', 'how_found']).size().unstack(fill_value=0)
    dk.text((im.size[0] // 2, im.size[1] + 36), 'sites by panel / how found:', fill=(0, 0, 0), font=FONTL)
    for i, (p, row) in enumerate(counts.iterrows()):
        dk.text((im.size[0] // 2, im.size[1] + 62 + 24 * i), f'{p}: ' + ', '.join(f'{k} {v}' for k, v in row.items() if v), fill=(0, 0, 0), font=FONTL)
    canvas.save(os.path.join(OUT, 'reference_tables', f'{item}_digitisation_check.png'))
    print(item, canvas.size)
