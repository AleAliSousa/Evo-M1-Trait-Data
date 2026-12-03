#!/usr/bin/env python3
"""Record the class of every Order in _keys/species_taxonomy.csv -> _keys/order_class.csv.

Used by the Evo-M1 app to show mammals only (owner, 3 December 2026): a species is shown when its
navigation Order has Class Mammalia here. Lookup: PBDB taxon service (living and fossil orders,
e.g. Notoungulata; every record of the name, synonyms included), then the GBIF backbone (orders
PBDB lacks, e.g. protist orders). Order names are not unique across classes (PBDB also holds an
insect "Proboscidea"), so when a name has more than one class, or one of them is Mammalia, the
families the key files under that order are looked up as well: the order takes a class only when
every family found agrees, and the families checked are recorded.
Rows already recorded are kept, so a rerun only looks up new orders; --refresh looks up all.
Classification only: no species identity or trait value changes. Requires network access.
Run from the repository root:  python3 _tools/build_order_class.py [--refresh]
"""
import csv, datetime, json, sys, time, urllib.parse, urllib.request
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / '_keys/order_class.csv'
FIELDS = ['Order', 'Class', 'Phylum', 'Authority', 'Matched_name', 'Families_checked', 'Source', 'Checked_on']
TODAY = datetime.date.today().isoformat()
NOT_TAXA = {'', 'Unknown', 'NA'}
PBDB = 'https://paleobiodb.org/data1.2/taxa/list.json'

def get_json(url, params):
    full = url + '?' + urllib.parse.urlencode(params)
    for attempt in range(4):
        try:
            with urllib.request.urlopen(full, timeout=60) as r:
                return json.load(r), full
        except Exception:
            if attempt == 3: raise
            time.sleep(2 * (attempt + 1))

def pbdb_classes(name):
    """Every PBDB record whose name is exactly `name` (synonyms included) -> {class: phylum}, url."""
    data, url = get_json(PBDB, {'match_name': name, 'show': 'class'})
    out = {}
    for r in data.get('records', []):
        c = r.get('cll', '')
        if r.get('nam', '').lower() == name.lower() and c and not c.startswith('NO_'):
            out.setdefault(c, r.get('phl', ''))
    return out, url

def gbif(order):
    data, url = get_json('https://api.gbif.org/v1/species/match', {'name': order, 'rank': 'ORDER', 'strict': 'true'})
    if data.get('matchType') == 'EXACT' and data.get('rank') == 'ORDER' and data.get('class'):
        return data['class'], data.get('phylum', ''), data.get('canonicalName', ''), url
    return None

def classify(order, families):
    classes, url = pbdb_classes(order)
    if classes and (len(classes) > 1 or 'Mammalia' in classes):
        fam_class, unresolved = {}, []
        for f in sorted(families):
            fc, _ = pbdb_classes(f)
            if len(fc) == 1: fam_class[f] = next(iter(fc))
            else: unresolved.append(f)
        agreed = set(fam_class.values())
        checked = '%d of %d families: %s' % (len(fam_class), len(families),
                  '; '.join('%s=%s' % (f, c) for f, c in sorted(fam_class.items())))
        if unresolved: checked += '; not resolved in PBDB: ' + '; '.join(unresolved)
        if len(agreed) == 1 and next(iter(agreed)) in classes:
            c = next(iter(agreed))
            return dict(Order=order, Class=c, Phylum=classes[c], Matched_name=order, Families_checked=checked,
                        Authority='PBDB' + (' (name also in: ' + ', '.join(sorted(set(classes) - {c})) + ')' if len(classes) > 1 else ''),
                        Source=url, Checked_on=TODAY)
        if len(classes) == 1 and not fam_class:
            c = next(iter(classes))
            return dict(Order=order, Class=c, Phylum=classes[c], Matched_name=order, Families_checked=checked or 'no family recorded',
                        Authority='PBDB', Source=url, Checked_on=TODAY)
        return dict(Order=order, Class='', Phylum='', Matched_name=order, Families_checked=checked,
                    Authority='unresolved: PBDB classes ' + ', '.join(sorted(classes)), Source=url, Checked_on=TODAY)
    if classes:
        c = next(iter(classes))
        return dict(Order=order, Class=c, Phylum=classes[c], Matched_name=order, Families_checked='',
                    Authority='PBDB', Source=url, Checked_on=TODAY)
    g = gbif(order)
    if g:
        return dict(Order=order, Class=g[0], Phylum=g[1], Matched_name=g[2], Families_checked='',
                    Authority='GBIF', Source=g[3], Checked_on=TODAY)
    return dict(Order=order, Class='', Phylum='', Matched_name='', Families_checked='',
                Authority='not found in PBDB or GBIF', Source='', Checked_on=TODAY)

def main():
    refresh = '--refresh' in sys.argv[1:]
    families = defaultdict(set)
    with (ROOT / '_keys/species_taxonomy.csv').open(encoding='utf-8-sig') as fh:
        for r in csv.DictReader(fh):
            o, f = r['Order'].strip(), r['Family'].strip()
            if o in NOT_TAXA: continue
            families[o]
            if f and f not in NOT_TAXA and not f.startswith('NO '): families[o].add(f)
    have = {}
    if OUT.exists() and not refresh:
        with OUT.open(encoding='utf-8-sig') as fh:
            have = {r['Order']: r for r in csv.DictReader(fh)}
    rows = []
    for o in sorted(families):
        if o in have: rows.append(have[o]); continue
        try:
            rows.append(classify(o, families[o]))
        except Exception as exc:
            print('service error', o, exc, flush=True)
            rows.append(dict(Order=o, Class='', Phylum='', Matched_name='', Families_checked='',
                             Authority='service error (retry)', Source='', Checked_on=TODAY))
    with OUT.open('w', newline='', encoding='utf-8') as fh:
        w = csv.DictWriter(fh, fieldnames=FIELDS, lineterminator='\n'); w.writeheader(); w.writerows(rows)
    print('orders', len(rows), '; Mammalia', sum(r['Class'] == 'Mammalia' for r in rows),
          '; no class', sum(not r['Class'] for r in rows))

if __name__ == '__main__':
    main()
