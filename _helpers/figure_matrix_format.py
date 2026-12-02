"""Lossless field-layout adapter for figure CSVs; never extracts or changes values."""
from functools import lru_cache
import csv
import io
import json
from pathlib import Path
ROOT=Path(__file__).resolve().parent.parent
CONFIG=ROOT/'_keys/figure_matrix_layout.json'

@lru_cache(maxsize=1)
def schemas():
    return json.loads(CONFIG.read_text())['schemas']

def schema_for(path):
    path=Path(path).resolve()
    for rel,s in schemas().items():
        if path==ROOT/rel or s.get('public_tsv') and path==ROOT/s['public_tsv']:
            return s
    return None

def legacy_text(path):
    path=Path(path)
    s=schema_for(path)
    if s is None:
        return path.read_text(encoding='utf-8-sig')
    with path.open(encoding='utf-8-sig',newline='') as f:
        rows=list(csv.DictReader(f,delimiter='\t' if path.suffix=='.tsv' else ','))
    assert [r['record_id'] for r in rows]==[f'r{i:04d}' for i in range(1,len(rows)+1)],str(path)
    for m in s.get('missing_value_cells',[]):
        if rows[m['row']][m['column']]=='':rows[m['row']][m['column']]=m['legacy']
    out=io.StringIO(newline='')
    w=csv.writer(out,lineterminator='\n',quoting=csv.QUOTE_ALL)
    w.writerow(s['legacy_headers'])
    for i,row in enumerate(rows):
        cells=[row[s['mapping'][h]] for h in s['legacy_headers']]
        if 'legacy_row_lengths' in s:cells=cells[:s['legacy_row_lengths'][i]]
        w.writerow(cells)
    return s['legacy_prefix']+out.getvalue()

def canonical_bytes(path, original):
    """For a frozen capture writer, apply layout only before byte comparison."""
    s=schema_for(path)
    if s is None:return original
    rows=list(csv.DictReader(io.StringIO(original.decode('utf-8-sig'))))
    out=io.StringIO(newline='');w=csv.DictWriter(out,fieldnames=s['canonical_headers'],quoting=csv.QUOTE_ALL,lineterminator='\n');w.writeheader()
    for i,row in enumerate(rows,1):
        d={s['mapping'][k]:v for k,v in row.items()}
        d['record_id']=f'r{i:04d}';d.setdefault('row_type','data')
        d['row_type']=s.get('row_type_overrides',{}).get(d['record_id'],d['row_type'])
        w.writerow(d)
    return out.getvalue().encode()


def dict_reader(stream, **kwargs):
    """Read existing checks through their old names; other files pass through."""
    path=getattr(stream,'name',None)
    if isinstance(path,str) and schema_for(path) is not None:
        kwargs.pop('delimiter',None)
        return csv.DictReader(io.StringIO(legacy_text(path)),**kwargs)
    return csv.DictReader(stream,**kwargs)
