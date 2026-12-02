"""Locate byte-verified end states from before the 2026-12-02 source reviews."""
import csv
import hashlib
from functools import lru_cache
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CAPTURES = ROOT / '____TODO/reference_captures'
MANIFESTS = ('figure_temporal_ring_before', 'koay_overlap_2026-12-02', 'ballesteros_strokes_2026-12-02',
             'heffner_provenance_2026-12-02')


@lru_cache(maxsize=1)
def captures():
    files = {}
    for directory in MANIFESTS:
        with (CAPTURES / directory / 'manifest.csv').open(encoding='utf-8-sig', newline='') as f:
            for row in csv.DictReader(f):
                pair = []
                for field, digest in [('before', 'sha256_before'), ('legacy', 'sha256_legacy')]:
                    if not row[field]:
                        pair.append(None)
                        continue
                    path = ROOT / row[field]
                    assert hashlib.sha256(path.read_bytes()).hexdigest() == row[digest], path
                    pair.append(path)
                if row['path'] in files:
                    # Two simultaneous reviews may have captured the same unchanged context.
                    assert files[row['path']][0].read_bytes() == pair[0].read_bytes(), row['path']
                else:
                    files[row['path']] = pair
    return files


def prior_path(path):
    path = Path(path)
    if path.is_absolute():
        path = path.relative_to(ROOT)
    entry = captures().get(path.as_posix())
    return entry[0] if entry else ROOT / path


def prior_legacy_path(rel):
    entry = captures().get(str(rel))
    return entry[1] if entry else None

def verify_recorded_edits(manifest):
    """Compare every live analytical/snapshot field with the captured row by its stable ID."""
    with manifest.open(encoding='utf-8-sig', newline='') as f:
        reported = list(csv.DictReader(f))
    expected = {(r['path'], r['record_id'], r['field'], r['before'], r['after']) for r in reported}
    assert len(expected) == len(reported), manifest
    edits = set()
    for rel in sorted({r['path'] for r in reported}):
        delimiter = '\t' if rel.endswith('.tsv') else ','
        with prior_path(rel).open(encoding='utf-8-sig', newline='') as a, (ROOT/rel).open(encoding='utf-8-sig', newline='') as b:
            old, new = csv.DictReader(a, delimiter=delimiter), csv.DictReader(b, delimiter=delimiter)
            assert old.fieldnames == new.fieldnames, rel
            for ra, rb in zip(old, new, strict=True):
                assert ra['record_id'] == rb['record_id'], rel
                for field in ra:
                    if ra[field] != rb[field]:
                        edits.add((rel, ra['record_id'], field, ra[field], rb[field]))
    assert edits == expected, (manifest, edits ^ expected)
    return len(expected)
