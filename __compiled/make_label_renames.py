#!/usr/bin/env python3
"""make_label_renames.py -- writes __compiled/label_renames.csv, the register of labels that left the table.

The register is a HAND-KEPT INPUT FILE of the repository (a plain csv in __compiled/, never rewritten by
__compiled/build_compiled.R). This script is the helper that fills it from lists; run it by hand, look at
the diff, commit the csv. _checks/check_label_renames.R tests the csv against the served table.

Columns (one row per old label; an old label appears once):
  old_label     the label as it was served before the step
  new_label     kind rename / folded: the label that serves the same trait now; kind retired_copy: empty
  step          the reorganization step that made the change (33, 34, ...)
  kind          rename        same data, new name (a source tag dropped, a clearer name)
                retired_copy  the label was a copy of data another label serves (primary wins); the label
                              is gone, the report is kept as a relay of the primary where a citation or the
                              same item links it, or as a separately flagged report
                folded        the label's data were pooled into new_label (a pooled label)
  reason        why (owner's decision, audit evidence), one line
  replaced_by   kind retired_copy: the label that serves the trait now, or 'derived: A + B' when the
                trait is computed from other labels; empty for rename / folded
  date          ISO date of the owner's decision

Inputs (every one optional; later sources do not override earlier ones except --overrides):
  --existing  FILE   the register as it is now: its rows of other steps are kept as they are
  --audit     FILE   step34_audit_all.csv (class, tagged, target_label, what_it_would_change, ...):
                     class copy_of_served_label -> retired_copy; class unique_trait + tagged True -> rename
  --renames   FILE   the final rename list (old_label,new_label[,reason]); replaces the audit's renames
  --copies    FILE   the final copies list (old_label,replaced_by[,reason]); replaces the audit's copies
                     (the column names label / target_label are accepted for old_label / new_label, replaced_by)
  --overrides FILE   old_label,replaced_by[,reason] : a copy's target that is not served today is pointed at the
                     label that is served now (the chain goes on in the later step)
  --step N --date YYYY-MM-DD   written on the rows made from --audit / --renames / --copies (default 34, 2026-12-08)
  --no-step33        do not add the six Dunn nucleus rows of step 33
  --out FILE         default: label_renames.csv in the current folder
Rows are sorted by step, kind (rename, retired_copy, folded), old_label (byte order); LF, UTF-8, no BOM.
Standard library only.
"""
import argparse, csv, io, re, sys

COLS = ['old_label', 'new_label', 'step', 'kind', 'reason', 'replaced_by', 'date']
KINDS = ['rename', 'retired_copy', 'folded']

STEP33 = [  # (old, replaced_by) -- step 33, owner 8 December 2026: Dunn et al. 2018 nuclei copy Sherwood et al. 2005 Table 1
    ('Trigeminal_volume_Dunn2018 (mm3)', 'Trigeminal_motor_nucleus_Vol.mm3'),
    ('Facial_volume_Dunn2018 (mm3)', 'Facial_motor_nucleus_Vol.mm3'),
    ('Hypoglossal_volume_Dunn2018 (mm3)', 'Hypoglossal_nucleus_Vol.mm3'),
    ('Trigeminal_left_volume_Dunn2018 (mm3)', 'Trigeminal_motor_nucleus_left_Vol.mm3'),
    ('Facial_left_volume_Dunn2018 (mm3)', 'Facial_motor_nucleus_left_Vol.mm3'),
    ('Hypoglossal_left_volume_Dunn2018 (mm3)', 'Hypoglossal_nucleus_left_Vol.mm3'),
]
STEP33_REASON = ('Dunn et al. 2018 Table S1 copies the left-side values of Sherwood et al. 2005 Table 1 (median ratio 1.000 to 1.007 over '
                 '42 shared species); the primary is served instead (plain label = 2 x the left value, marked doubled by this project)')

def one_line(s, n=None):
    s = re.sub(r'\s+', ' ', '' if s is None else str(s)).strip()
    if n and len(s) > n:
        s = s[:n].rsplit(' ', 1)[0].rstrip(' ,;:') + ' ...'
    return s

def first_sentence(s, n=230):
    s = one_line(s)
    m = re.search(r'(?<=[a-z0-9\)\]\"])[.;] ', s)
    if m and m.start() > 40: s = s[:m.start()]
    return one_line(s, n)

def read_csv(p):
    return list(csv.DictReader(io.open(p, encoding='utf-8-sig', newline='')))

def pick(row, *names):
    for n in names:
        if n in row and row[n] is not None: return row[n].strip()
    return ''

SEG_TAG = re.compile(r'^[^\W\d_]*[A-Z\u00C0-\u00DE][^\W\d_]*(?:19|20)[0-9]{2}[A-Za-z0-9]*$')

def strip_only(old, new):
    """True when new is old with its source-tag segment(s) removed and nothing else changed (unit included)."""
    base = lambda l: re.sub(r'\s*\([^()]*\)\s*$', '', l)
    unit = lambda l: (re.search(r'\(([^()]*)\)\s*$', l) or [None, ''])[1]
    kept = '_'.join(x for x in base(old).split('_') if not SEG_TAG.match(x))
    return kept == base(new) and unit(old) == unit(new)

def audit_rows(path, step, date):
    A = read_csv(path); out = []
    for r in A:
        cls, tagged = r.get('class', ''), r.get('tagged', '').strip().lower() == 'true'
        if cls == 'copy_of_served_label':
            tgt = r['target_label'].strip()
            reason = ('Copy of a label the table serves (audit class copy_of_served_label, %s confidence): %s. A label names the trait, never '
                      'the source; the report stays a relay of the primary where a citation or the same item links it (owner, 8 December 2026)'
                      % (r.get('confidence', '').strip() or 'n/a', first_sentence(r.get('what_it_would_change', ''))))
            out.append(dict(old_label=r['label'], new_label='', step=step, kind='retired_copy', reason=one_line(reason), replaced_by=tgt, date=date))
        elif cls == 'unique_trait' and tagged:
            new = r['target_label'].strip()
            if strip_only(r['label'], new): why = 'source tag dropped from the label'
            else: why = 'source tag dropped; the audit target_label also changes the name or the unit'
            reason = ('%s (owner, 8 December 2026: a label names the trait, never the source); audit (%s confidence): %s'
                      % (why, r.get('confidence', '').strip() or 'n/a', first_sentence(r.get('what_it_would_change', ''), 200)))
            out.append(dict(old_label=r['label'], new_label=new, step=step, kind='rename', reason=one_line(reason), replaced_by='', date=date))
    return out

def list_rows(path, kind, step, date, audit_by_label):
    out = []
    for r in read_csv(path):
        old = pick(r, 'old_label', 'label')
        if not old: sys.exit('make_label_renames: %s: a row without old_label' % path)
        why = pick(r, 'reason')
        a = audit_by_label.get(old)
        if kind == 'rename':
            new = pick(r, 'new_label', 'target_label')
            if not why:
                why = 'source tag dropped from the label (owner, 8 December 2026: a label names the trait, never the source)'
                if a: why += '; audit: ' + first_sentence(a.get('what_it_would_change', ''), 200)
            out.append(dict(old_label=old, new_label=new, step=step, kind='rename', reason=one_line(why), replaced_by='', date=date))
        else:
            tgt = pick(r, 'replaced_by', 'target_label', 'new_label')
            if not why:
                why = 'copy of a label the table serves; the report stays a relay of the primary where a citation or the same item links it (owner, 8 December 2026)'
                if a: why += '; audit: ' + first_sentence(a.get('what_it_would_change', ''), 200)
            out.append(dict(old_label=old, new_label='', step=step, kind='retired_copy', reason=one_line(why), replaced_by=tgt, date=date))
    return out

def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--existing'); ap.add_argument('--audit'); ap.add_argument('--renames'); ap.add_argument('--copies')
    ap.add_argument('--overrides'); ap.add_argument('--step', default='34'); ap.add_argument('--date', default='2026-12-08')
    ap.add_argument('--no-step33', action='store_true'); ap.add_argument('--out', default='label_renames.csv')
    g = ap.parse_args()
    audit_by = {r['label']: r for r in read_csv(g.audit)} if g.audit else {}
    rows = []
    if g.existing:
        rows += [{c: r.get(c, '') for c in COLS} for r in read_csv(g.existing) if r['step'] != g.step]
    if not g.no_step33 and not any(r['step'] == '33' for r in rows):
        rows += [dict(old_label=o, new_label='', step='33', kind='retired_copy', reason=STEP33_REASON, replaced_by=t, date='2026-12-08')
                 for o, t in STEP33]
    new_rows = []
    if g.renames: new_rows += list_rows(g.renames, 'rename', g.step, g.date, audit_by)
    elif g.audit: new_rows += [r for r in audit_rows(g.audit, g.step, g.date) if r['kind'] == 'rename']
    if g.copies: new_rows += list_rows(g.copies, 'retired_copy', g.step, g.date, audit_by)
    elif g.audit: new_rows += [r for r in audit_rows(g.audit, g.step, g.date) if r['kind'] == 'retired_copy']
    if g.overrides:
        ov = {pick(r, 'old_label', 'label'): r for r in read_csv(g.overrides)}; used = set()
        for r in new_rows:
            o = ov.get(r['old_label'])
            if o and r['kind'] == 'retired_copy':
                r['reason'] = one_line(r['reason'] + '; target changed to a label served now: ' + pick(o, 'reason')); r['replaced_by'] = pick(o, 'replaced_by'); used.add(r['old_label'])
        if set(ov) - used: sys.exit('make_label_renames: override for a label that is not a retired copy of this run: %s' % sorted(set(ov) - used))
    rows += [{c: str(r[c]) for c in COLS} for r in new_rows]
    seen = {}
    for r in rows:
        if r['old_label'] in seen: sys.exit('make_label_renames: old label twice: ' + r['old_label'])
        seen[r['old_label']] = r
    bad = [r['old_label'] for r in rows if r['kind'] == 'rename' and (not r['new_label'] or r['new_label'] == r['old_label'])]
    bad += [r['old_label'] for r in rows if r['kind'] == 'retired_copy' and not r['replaced_by']]
    if bad: sys.exit('make_label_renames: rows without a target or with new = old: %s' % bad[:5])
    rows.sort(key=lambda r: (int(r['step']), KINDS.index(r['kind']), r['old_label'].encode('utf-8')))
    buf = io.StringIO(newline='')
    w = csv.DictWriter(buf, fieldnames=COLS, lineterminator='\n'); w.writeheader(); w.writerows(rows)
    io.open(g.out, 'w', encoding='utf-8', newline='').write(buf.getvalue())
    cnt = {}
    for r in rows: cnt[(r['step'], r['kind'])] = cnt.get((r['step'], r['kind']), 0) + 1
    print('make_label_renames: %d rows -> %s (%s)' % (len(rows), g.out, ', '.join('step %s %s %d' % (s, k, n) for (s, k), n in sorted(cnt.items()))))

if __name__ == '__main__':
    main()
