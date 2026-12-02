"""Read current Sheet1 identities, check figure scope, and detect writes during an audit."""
import csv
import hashlib
import re
import subprocess
import sys
from collections import Counter
from io import BytesIO
from pathlib import Path
from unicodedata import normalize

from openpyxl import load_workbook

ROOT = Path(__file__).resolve().parents[1]
TODO = ROOT / '____TODO'
sys.path.insert(0, str(ROOT / '_tools'))
from analysis_export_parity import compare_exports

FORMAT = 'Source format (table, figure, text; legibility notes)'
HISTORICAL_ROWS = TODO / 'reference_captures/figure_registry_before_intake/figure_registrations.csv'
UNREGISTERED = {
    'Kochiyama_etal_2018_Figure3': 'historical panel composite; the A and B panels have separate registrations',
    'Kowiański_etal_1999_Figure7_morphotypes': 'snapshot-only morphotype comparison from Figure 7 and Discussion',
    'Kuzawa_etal_2014_FigureS1bc': 'independent related-source comparison for the 1987 cohort',
}
# These registrations mention figures in the source format. Their observations
# have independent textual/table locators and have already been classified.
CONTEXT = {
    'Hevner_WongRiley_1990_OrdinalLaminar': 'one row per printed qualitative laminar CO statement',
    'Hevner_WongRiley_1992_OrdinalLaminar': 'one row per printed qualitative laminar CO statement',
    'Hevner_etal_1995_OrdinalLaminar': 'one row per printed qualitative laminar CO statement',
    'WongRiley_etal_1993_OrdinalLaminar': 'one row per printed qualitative laminar CO statement',
    'Kennedy_etal_1978_Table': 'figure labels interleaved',
    'Kennedy_etal_1978_Text': 'figure labels interleaved',
    'Schmidt_etal_1984_Text': 'Fig. 2 not digitised',
    'WongRiley_etal_1993_Text': 'no figure is digitisable',
}
FIGURE_NAME = re.compile(r'fig(?:ure)?[s.]*[\s_-]*\d', re.I)
FIGURE_SOURCE = re.compile(r'\bfig(?:ure)?s?\b|\bplots?\b|\bgraphs?\b|digiti[sz]', re.I)


def clean(value):
    return normalize('NFC', str(value)) if value is not None else ''


def read_csv(path):
    with path.open(encoding='utf-8-sig', newline='') as f:
        return list(csv.DictReader(f))


def historical_workbook_bytes(name):
    """Read the workbook at the dated pre-intake revision for the original hash checks."""
    assert name in {'__ReadMe.xlsx', '__ReadMeAddON.xlsx'}, name
    revision = '433871a7cf6fad6a75315ebc7d952068afbfc841'
    return subprocess.check_output(['git', 'show', revision + ':' + name], cwd=ROOT)


class FigureRegistry:
    def __init__(self):
        path = ROOT / '__ReadMe.xlsx'
        data = path.read_bytes()
        addon = ROOT / '__ReadMeAddON.xlsx'
        self.initial = {path: hashlib.sha256(data).digest(), addon: hashlib.sha256(addon.read_bytes()).digest()}
        workbook = load_workbook(BytesIO(data), read_only=True, data_only=True)
        self.rows = {}
        encoded_items = {}
        try:
            values = iter(workbook['Sheet1'].values)
            headers = next(values)
            assert len(set(headers)) == len(headers), 'duplicate Sheet1 header'
            assert {'Publication name', 'Item name', 'Item encoded', FORMAT} <= set(headers), 'missing Sheet1 fields'
            for cells in values:
                row = {h: clean(v) for h, v in zip(headers, cells)}
                item, encoded = row['Item name'], row['Item encoded']
                if not any((item, encoded, row['Publication name'])):
                    continue
                assert item and encoded and row['Publication name'], ('incomplete registry identity', item)
                assert item not in self.rows, ('duplicate item', item)
                assert encoded not in encoded_items, ('duplicate public key', encoded, item)
                self.rows[item] = row
                encoded_items[encoded] = item
        finally:
            workbook.close()

    def check_unchanged(self):
        for path, before in self.initial.items():
            assert hashlib.sha256(path.read_bytes()).digest() == before, ('workbook changed during figure audit', path)

    def check_figure_scope(self, index, config, ledger):
        items = set(index['items'])
        registered = items & self.rows.keys()
        assert items - registered == set(UNREGISTERED), ('unregistered figure metadata', sorted(items - registered))
        ledger_items = {r['item'] for r in ledger}
        assert ledger_items <= items, ('ledger items missing from metadata', ledger_items - items)
        candidates = {item for item, row in self.rows.items()
                      if FIGURE_NAME.search(item) or FIGURE_SOURCE.search(row[FORMAT])}
        unreviewed = candidates - items - CONTEXT.keys()
        assert not unreviewed, ('registry figure candidates require source review', sorted(unreviewed))
        for item in candidates & CONTEXT.keys():
            folder = ROOT / self.rows[item]['Publication name']
            assert CONTEXT[item] in self.rows[item][FORMAT], ('review changed source description', item)
            assert (folder / (item + '_snapshot.csv')).is_file() and (folder / (item + '.README.md')).is_file(), item
        earlier = read_csv(HISTORICAL_ROWS)
        for expected in earlier:
            item = expected['Item name']
            assert item in registered, ('previously reviewed figure registration missing', item)
            for field, old in expected.items():
                assert self.rows[item][field] == clean(old), ('figure registration field changed since source review', item, field)
        parity = Counter()
        for item in sorted(registered):
            row = self.rows[item]
            metadata = index['items'][item]
            for key, field in [('registry_source_format', FORMAT), ('source_citation', 'Citation (APA 7th-Annotated)'),
                               ('source_identifier', 'DOI (or Alt)')]:
                assert metadata[key] == row[field], ('figure index differs from live registry', item, field)
            published = ROOT / '__Public/comparative-data' / (row['Item encoded'] + '.tsv')
            local = ROOT / row['Publication name'] / (item + '.csv')
            assert local.is_file() and published.is_file(), ('figure registration does not resolve to both exports', item)
            outcome, detail = compare_exports(item, local, published)
            assert outcome != 'mismatch', (item, detail)
            parity[outcome] += 1
        for rel, schema in config['schemas'].items():
            if schema['kind'] != 'analysis':
                continue
            item = schema['item']
            assert item in registered, ('unregistered analytical matrix', item)
            row = self.rows[item]
            assert rel == row['Publication name'] + '/' + item + '.csv', item
            assert schema['public_tsv'] == '__Public/comparative-data/' + row['Item encoded'] + '.tsv', item
        return dict(named_Sheet1_items=len(self.rows), figure_ledger_items=len(ledger_items),
                    registered_figure_ledger_items=len(ledger_items & registered), figure_metadata_items=len(items),
                    registered_figure_metadata_items=len(registered), registered_export_comparisons=dict(parity),
                    historical_figure_registrations_compared_by_field=len(earlier),
                    reviewed_context_mentions={k: CONTEXT[k] for k in sorted(candidates & CONTEXT.keys())},
                    unregistered_supporting_items=UNREGISTERED)
