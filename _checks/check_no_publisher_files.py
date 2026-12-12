#!/usr/bin/env python3
"""
_checks/check_no_publisher_files.py   (data repository step 42, item 8: publisher-origin files live in the private source repository)

Fails when a publisher-origin file is tracked, or would be added by `git add -A`, in the PUBLIC repository. Reads only; writes nothing.

Usage (from the repository root, or give --root):
    python3 _checks/check_no_publisher_files.py                    # git ls-files when --root is a git checkout, else a folder walk
    python3 _checks/check_no_publisher_files.py --root DIR
    python3 _checks/check_no_publisher_files.py --private DIR      # also verify that every register row exists in the sources
                                                                   # repository DIR (same relative path, same size and SHA-256)
    python3 _checks/check_no_publisher_files.py --abs-paths        # also list public text files that name an absolute /Users/ path

Rules
  R1 FAIL  a .pdf (any case) other than the PDF_EXCEPTIONS below (the two PDFs of open-repository deposits that stay public).
  R2 FAIL  a path listed in _SOURCE_DISPOSITION/private_source_register.csv (column `path`): a file that moved; or no register.
  R3 WARN  a publisher-style download name (MOESM*_ESM, -mmcN, 1-s2.0-, .sdNN., NIHMS, pnas.<n>si/sd) with an office, archive or
           html extension that is not on _SOURCE_DISPOSITION/public_source_native_allowlist.csv (frozen inputs the owner keeps public).
           A warning, not a failure: the owner keeps adding source-native downloads as frozen inputs.
  R4 FAIL  the root .gitignore lacks the rules that keep PDFs out (`*.pdf`, `*.PDF`, one `!` line per exception); in a git checkout
           also tested with `git check-ignore`: a probe PDF must be ignored and each exception must not be.
  R5 WARN  (--abs-paths) a public text file names an absolute /Users/ path.
  R6 FAIL  (--private DIR) a register row has no file in DIR, or another size or SHA-256; DIR lacks _SOURCES_ROOT.md.
  R7 FAIL  a file that git tracks is matched by an ignore rule and is not working-state junk (a forced `git add -f`, or an exception
           PDF the rules would hide). Tracked working-state junk (.Rproj.user, .idea, __pycache__, .pyc ...) is a WARN.
  R8 FAIL  the register is malformed: a missing column (path, bytes, sha256, tier), a repeated path, a sha256 that is not 64 hex digits.
Exit status 0 = pass (warnings allowed), 1 = at least one FAIL, 2 = could not run.
"""
import argparse, csv, hashlib, os, re, subprocess, sys, unicodedata

nfc = lambda s: unicodedata.normalize('NFC', s)

# The only PDFs that stay public (owner, 11 December 2026: open-repository deposits with a recorded identifier).
# Adding one here also needs a `!` line in .gitignore.
PDF_EXCEPTIONS = (
    'Faurby_etal_2018/PHYLACINE_1.2_Metadata.pdf',
    'GonzalezVoyer_etal_2016/README_for_Gonzalez-Voyer_et_al_Evolution_Brain_Data.pdf',
)
REGISTER = '_SOURCE_DISPOSITION/private_source_register.csv'
ALLOWLIST = '_SOURCE_DISPOSITION/public_source_native_allowlist.csv'
REGISTER_COLUMNS = ('path', 'bytes', 'sha256', 'tier')
NAME_PAT = re.compile(r'(MOESM\d+_ESM|-mmc\d+|1-s2\.0-|\.sd\d+\.|NIHMS\d+|pnas\.\d+(si|sd)|_ESM\.)', re.I)
NAME_EXT = ('.xls', '.xlsx', '.doc', '.docx', '.zip', '.html', '.htm')
JUNK = re.compile(r'(^|/)(\.Rproj\.user|\.idea|__pycache__)(/|$)|\.(pyc|pper)$|(^|/)(\.Rapp\.history|\.Rhistory|\.DS_Store)$|\.Rproj$|\.RData$|(^|/)\.fuse_hidden')
TEXT_EXT = ('.md', '.txt', '.csv', '.tsv', '.r', '.py')


def parse_args(argv=None):
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[1].strip())
    ap.add_argument('--root', default=os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
    ap.add_argument('--private', default=None, metavar='DIR', help='the private sources repository: verify every register row (size, SHA-256)')
    ap.add_argument('--abs-paths', action='store_true', help='also list public text files that name an absolute /Users/ path (R5)')
    return ap.parse_args(argv)


def git(root, *args):
    env = dict(os.environ, GIT_CONFIG_GLOBAL='/dev/null', GIT_CONFIG_NOSYSTEM='1')
    return subprocess.run(['git', '-c', 'safe.directory=*', '-c', 'core.quotepath=off', '-C', root] + list(args),
                          capture_output=True, env=env)


def listing(root):
    """(paths that count, tracked paths or None, how). Counting = tracked + untracked-not-ignored (what `git add -A` adds)."""
    if os.path.exists(os.path.join(root, '.git')):
        out = git(root, 'ls-files', '-z')
        if out.returncode == 0:
            tracked = [nfc(p) for p in out.stdout.decode('utf8').split('\0') if p]
            oth = git(root, 'ls-files', '-z', '--others', '--exclude-standard')
            extra = [nfc(p) for p in oth.stdout.decode('utf8').split('\0') if p] if oth.returncode == 0 else []
            return sorted(set(tracked) | set(extra)), tracked, 'git ls-files (%d tracked, %d untracked not ignored)' % (len(tracked), len(extra))
    paths = []
    for d, dn, fn in os.walk(root):
        dn[:] = [x for x in dn if x != '.git']
        for f in fn:
            paths.append(nfc(os.path.relpath(os.path.join(d, f), root)))
    return sorted(paths), None, 'folder walk (%d files; no git index)' % len(paths)


def read_rows(root, rel):
    p = os.path.join(root, rel)
    if not os.path.exists(p): return None
    with open(p, newline='', encoding='utf-8-sig') as f:
        rd = csv.DictReader(f)
        return list(rd.fieldnames or []), list(rd)


def sha256_of(path):
    h = hashlib.sha256()
    with open(path, 'rb') as f:
        for chunk in iter(lambda: f.read(1 << 20), b''):
            h.update(chunk)
    return h.hexdigest()


def main(argv=None):
    a = parse_args(argv); root = os.path.abspath(a.root)
    if not os.path.exists(os.path.join(root, '__ReadMe.xlsx')):
        print('check_no_publisher_files: %s is not the data repository (no __ReadMe.xlsx)' % root); return 2
    paths, tracked, how = listing(root); pset = set(paths)
    fails, warns, counts = [], [], []

    # R1
    pdfs = [p for p in paths if p.lower().endswith('.pdf') and p not in PDF_EXCEPTIONS]
    counts.append('PDFs present %d (exceptions allowed: %d, present: %d)' % (len(pdfs), len(PDF_EXCEPTIONS), sum(e in pset for e in PDF_EXCEPTIONS)))
    if pdfs: fails.append(('R1', '%d PDF file(s) that are not an exception' % len(pdfs), pdfs))

    # R2, R8
    reg = read_rows(root, REGISTER); regpaths = set()
    if reg is None:
        fails.append(('R2', 'the register %s does not exist (step 42 not applied?)' % REGISTER, []))
        counts.append('register rows 0 (no register)')
    else:
        cols, rows = reg
        bad = []
        miss = [c for c in REGISTER_COLUMNS if c not in cols]
        if miss: bad.append('missing column(s): ' + ', '.join(miss))
        seen = set()
        for i, r in enumerate(rows, 2):
            q = nfc(r.get('path') or '')
            if not q: bad.append('line %d: empty path' % i); continue
            if q in seen: bad.append('line %d: path repeated: %s' % (i, q))
            seen.add(q)
            if not re.fullmatch(r'[0-9a-f]{64}', (r.get('sha256') or '').lower()): bad.append('line %d: sha256 is not 64 hex digits: %s' % (i, q))
            if not str(r.get('bytes') or '').isdigit(): bad.append('line %d: bytes is not an integer: %s' % (i, q))
            if q.lower().endswith('.pdf') and q in PDF_EXCEPTIONS: bad.append('line %d: a PDF exception is in the register: %s' % (i, q))
        regpaths = seen
        counts.append('register rows %d' % len(rows))
        if bad: fails.append(('R8', 'the register is malformed (%d problem(s))' % len(bad), bad))
        present = sorted(regpaths & pset)
        counts.append('register paths present in the repository %d' % len(present))
        if present: fails.append(('R2', '%d file(s) of the move register are present' % len(present), present))

    # R3
    al = read_rows(root, ALLOWLIST); allow = {nfc(r['path']) for r in al[1] if r.get('path')} if al else set()
    r3 = sorted(p for p in paths if p.lower().endswith(NAME_EXT) and NAME_PAT.search(os.path.basename(p)) and p not in allow
                and p not in regpaths and '_snapshot' not in p and 'registry_row' not in p)
    counts.append('publisher-style names not on the allow-list %d (allow-list rows %d)' % (len(r3), len(allow)))
    if r3: warns.append(('R3', '%d publisher-style download name(s) not on %s (a frozen input? add it there; else it should move)' % (len(r3), ALLOWLIST), r3))

    # R4
    gi = os.path.join(root, '.gitignore')
    txt = open(gi, encoding='utf8', errors='replace').read() if os.path.exists(gi) else ''
    lines = [l.strip() for l in txt.split('\n')]
    need = ['*.pdf', '*.PDF'] + ['!' + e for e in PDF_EXCEPTIONS]
    lack = [n for n in need if n not in lines]
    if lack: fails.append(('R4', 'root .gitignore lacks %d required rule(s)' % len(lack), lack))
    if tracked is not None and not lack:
        probe = git(root, 'check-ignore', '-q', '--no-index', '_probe_check_no_publisher_files/x.pdf')
        if probe.returncode != 0: fails.append(('R4', 'git does not ignore a probe PDF (rules overridden by a later line?)', []))
        for e in PDF_EXCEPTIONS:
            if git(root, 'check-ignore', '-q', '--no-index', e).returncode == 0:
                fails.append(('R4', 'git ignores the exception PDF %s' % e, []))

    # R7 (git only)
    if tracked is not None:
        ign = git(root, 'ls-files', '-z', '-c', '-i', '--exclude-standard')
        if ign.returncode == 0:
            ti = [nfc(p) for p in ign.stdout.decode('utf8').split('\0') if p]
            junk = [p for p in ti if JUNK.search(p)]; other = [p for p in ti if not JUNK.search(p)]
            counts.append('tracked files matched by an ignore rule %d (working-state junk %d, other %d)' % (len(ti), len(junk), len(other)))
            if other: fails.append(('R7', '%d tracked file(s) are matched by an ignore rule and are not working-state junk' % len(other), other))
            if junk: warns.append(('R7', '%d tracked working-state junk file(s) (git rm --cached them)' % len(junk), junk))

    # R5
    if a.abs_paths:
        hits = []
        for p in paths:
            if p.lower().endswith(TEXT_EXT) and not p.startswith('_checks/'):
                fp = os.path.join(root, p)
                try:
                    if os.path.isfile(fp) and os.path.getsize(fp) <= 5_000_000 and b'/Users/' in open(fp, 'rb').read(): hits.append(p)
                except OSError: pass
        counts.append('text files naming an absolute /Users/ path %d' % len(hits))
        if hits: warns.append(('R5', '%d public text file(s) name an absolute /Users/ path' % len(hits), hits))

    # R6
    if a.private:
        pr = os.path.abspath(os.path.expanduser(a.private)); bad = []
        if not os.path.exists(os.path.join(pr, '_SOURCES_ROOT.md')): bad.append('%s has no _SOURCES_ROOT.md' % pr)
        if reg:
            for r in reg[1]:
                q = os.path.join(pr, r['path'])
                if not os.path.isfile(q): bad.append(r['path'] + '  (missing)'); continue
                if str(os.path.getsize(q)) != str(r['bytes']): bad.append(r['path'] + '  (size differs)'); continue
                if sha256_of(q) != r['sha256'].lower(): bad.append(r['path'] + '  (SHA-256 differs)')
            counts.append('register rows verified against %s: %d, problems %d' % (pr, len(reg[1]), len(bad)))
        if bad: fails.append(('R6', '%d problem(s) in the private sources repository' % len(bad), bad))

    print('check_no_publisher_files: root=%s (%s)' % (root, how))
    for c in counts: print('  ' + c)
    for tag, group in (('FAIL', fails), ('WARN', warns)):
        for code, msg, items in group:
            print('%s %s: %s' % (tag, code, msg))
            for it in items[:10]: print('     ', it)
            if len(items) > 10: print('      ... and %d more' % (len(items) - 10))
    if not fails: print('OK: no publisher-origin file is tracked or addable%s' % (' (%d warning(s))' % len(warns) if warns else ''))
    return 1 if fails else 0


if __name__ == '__main__':
    sys.exit(main())
