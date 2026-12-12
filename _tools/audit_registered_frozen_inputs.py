#!/usr/bin/env python3
"""Locate the frozen evidence for registered analysis files without writing or rebuilding them."""

import argparse
import csv
import hashlib
import io
import sys
import zipfile
from collections import Counter
from functools import lru_cache
from pathlib import Path
from unicodedata import normalize

import openpyxl


ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / '_helpers'))
from sources_root import evom1_register, evom1_sources  # noqa: E402

# Step 42: publisher-origin files are held in the private source repository. A file that is not in the public
# tree is looked up in the sources root (EVOM1_SOURCES; its content is then checked as before) and, when the root
# is not mounted, in the public register _SOURCE_DISPOSITION/private_source_register.csv (presence only: the item
# is then counted as 'held in the private source repository', not as an error).
SOURCES = evom1_sources(quiet=True)
PRIVATE = {r['path'] for r in evom1_register(ROOT)}


class PrivateHeld(Exception):
    """The file is listed in the register of the private source repository, which is not mounted."""


def private_key(folder, relative):
    return normalize('NFC', f'{folder.name}/{Path(relative).as_posix()}')


def held_somewhere(folder, relative):
    key = private_key(folder, relative)
    return (locate(folder, relative) is not None or key in PRIVATE
            or (SOURCES is not None and (SOURCES / key).is_file()))


def private_view(folder, relative):
    """The file in the sources root (a Path), None if neither the root nor the register knows it; PrivateHeld if only
    the register lists it."""
    key = private_key(folder, relative)
    if SOURCES is not None and (SOURCES / key).is_file():
        return SOURCES / key
    if key in PRIVATE:
        raise PrivateHeld(key)
    return None


PREFIX = {p + '__' + y: p + '_etal_' + y for p, y in
          [('Sønderby', '2021'), ('Sun', '2020'), ('Walton', '2022')]}
EXTENSIONS = {'.csv', '.tsv', '.xls', '.xlsx', '.xlsm', '.txt', '.doc', '.docx',
              '.ods', '.rda', '.rds', '.sav', '.json', '.zip'}
TREE_ONLY = {'Isler_etal_2008_Tree.nex': 'Isler_etal_2008_Tree.nex',
             'Upham_etal_2019_Completed100': 'Completed100_topoCons_NDexp/output.nex'}

# These are the named inputs in the item readers, including native files whose
# item-named snapshot copies are historical. This map takes precedence over a loose copy.
NATIVE = {
    'Boddy_etal_2012_brainbodydatabasev2.txt': 'brain_body_database_v2.txt',
    'deCastro__2025_SciDataPub': 'FieldMR_SciDataPub.xls',
    'deMagalhães_etal_2024_anagedata.txt': 'anage_data.txt',
    'deSousa_etal_2022_acuityblind.csv': 'acuityblind.csv',
    'Haarlem_etal_2026_CFFdataset': 'Haarlem_et_al_cff_dataset_21_10_2025.csv',
    'Heuer_etal_2019_S1': 'S1_QCtable_mmc1.tsv',
    'Jorstad_etal_2023_TableS1': 'Table_S1_subclass_info.csv',
    'Shultz_Dunbar_2010_TableS1': 'Supplementary_Information_PS.doc',
    'Smaers_etal_2018_Figure2-data1': 'elife-35696-fig2-data1-v2.docx',
    'Upham_etal_2019_DNAonlyMCC': 'MamPhy_fullPosterior_BDvr_DNAonly_4098sp_topoFree_NDexp_MCC_v2_target.tre',
    'Burger_etal_2019_SupplementaryDataSD1': 'gyz043_suppl_Supplement_Data.csv',
    'GonzalezVoyer_etal_2016_BrainData': 'Gonzalez-Voyer_et_al_Evolution_Brain_Data.csv',
    'Coto_etal_2026_Fig7': 'pnas.2605431123.sd01.xlsx',
}
CAPTURES = {
    'Iwaniuk_etal_1999_References': '{item}.txt',
    'MangoldWirz__1966_TableI': '{item}_source.tsv',
    'MangoldWirz__1966_TableII': '{item}_source.tsv',
    'Wirz__1950_TableI': '{item}_source.tsv',
    'Mota_etal_2019_SupplementaryTableS1': '{item}.xlsx',
    'Young_etal_2013_a_ResultsTextSurface': '{item}_pdf_transcription.csv',
}
SHARED = {
    'Armstrong__1979_Tables1-9': [f'Armstrong__1979_Tables1-9_Table{i}_snapshot.csv' for i in range(1, 10)],
    'Ebinger__1974_Tables3-4': [f'Ebinger__1974_Table{i}_snapshot.csv' for i in (3, 4)],
    'HrvojMihic_etal_2026_SD': [f'HrvojMihic_etal_2026_SD{i}_snapshot.xlsx' for i in (1, 2)],
    'Karlsen_Pakkenberg_2011_authordata(groupmeans)': [
        f'Karlsen_Pakkenberg_2011_authordata(groupmeans)_{g}_snapshot.xlsx' for g in ('control', 'DS')],
    'Schleifenbaum__1973_Tables1-2': [f'Schleifenbaum__1973_Table{i}_snapshot.csv' for i in (1, 2)],
    'Stephan_etal_1970_Tables1-6': [f'Stephan_etal_1970_Tables{i}_snapshot.csv' for i in ('1-3', '4-6')],
    'Terborgh__1983_Chapter7Tables': [f'Terborgh__1983_Table7.{i}_snapshot.csv' for i in range(1, 6)],
    'HerculanoHouzel_etal_2013_Figure2TopLeft': [
        'HerculanoHouzel_etal_2013_Table1-a_snapshot.xlsx', 'reference_tables/Figure2TopLeft_area_key.csv'],
    'HerculanoHouzel_etal_2013_Table1-b': ['HerculanoHouzel_etal_2013_Table1-a_snapshot.xlsx'],
    **{'Jorstad_etal_2023_TableS5' + assay: ['Table_S5_MERFISH_snRNA_prop_EI.xlsx']
       for assay in ('MERFISH', 'snRNAEI', 'snRNAprop')},
    **{item: [item + '_snapshot.csv', item + suffix] for item, suffix in [
        ('Catania_Remple_2002_Table1', '_text_snapshot.csv'),
        ('Seelke_etal_2016_Table2', '_sample_sizes_snapshot.csv')]},
}


@lru_cache(None)
def names(folder):
    """Use on-disk spelling, preserving case and allowing macOS Unicode decomposition."""
    return {normalize('NFC', f.name): f for f in folder.iterdir()}


def locate(folder, relative):
    path = Path(relative)
    if path.is_absolute() or '..' in path.parts:
        raise ValueError(f'expected a path inside the paper folder: {relative}')
    for component in path.parts:
        if not folder.is_dir():
            return None
        match = names(folder).get(normalize('NFC', component))
        if match is None:
            return None
        folder = match
    return folder


def required(folder, relative):
    path = locate(folder, relative)
    if path is None:
        path = private_view(folder, relative)    # step 42; PrivateHeld when only the register lists it
    if path is None or not path.is_file() or not path.stat().st_size:
        raise ValueError(f'missing or empty {folder.name}/{relative}')
    return path


@lru_cache(None)
def records(path):
    with path.open(encoding='utf-8-sig', newline='') as stream:
        return list(csv.DictReader(stream))


def require_sheet(path_or_stream, sheet):
    book = openpyxl.load_workbook(path_or_stream, read_only=True)
    try:
        if sheet not in book.sheetnames:
            raise ValueError(f'missing source worksheet {sheet!r}')
    finally:
        book.close()


def source_files(folder, item, declared, analysis_csv):
    """Check the actual input for the documented exceptions; return the discovery route."""
    paper = normalize('NFC', folder.name)
    stem = item + '_snapshot'
    # These two legacy source stems differ from the registry in letter case.
    stem = {'Barger_etal_2007_TABLE1': 'Barger_etal_2007_Table1_snapshot',
            'Dell_etal_2016_Table4': 'Dell_etal_2016_TABLE4_snapshot'}.get(item, stem)
    candidates = [f for name, f in names(folder).items()
                  if Path(name).stem == stem and f.suffix.lower() in EXTENSIONS and f.is_file()]
    named = None
    if declared:
        named = locate(folder, declared)
    if named and not named.is_file():
        named = None
    if declared and not named and not candidates:     # step 42: a declared input held in the private source repository
        named = private_view(folder, declared)
    discovery = 'conventional' if candidates else 'registry-declared' if named else None
    paths = []
    if item in CAPTURES:
        paths = [CAPTURES[item].format(item=item)]
        fallback = 'named capture'
    elif item in NATIVE:
        paths = [NATIVE[item]]
        fallback = 'native'
    elif item in SHARED:
        paths = SHARED[item]
        fallback = 'shared or multipart'
        if paper == 'HerculanoHouzel_etal_2013':
            require_sheet(required(folder, paths[0]), 'Table1')
        if paper == 'Jorstad_etal_2023':
            assay = item.removeprefix(paper + '_TableS5')
            sheet = {'MERFISH': 'MERFISH', 'snRNAEI': 'snRNA_EI', 'snRNAprop': 'snRNA_prop'}[assay]
            require_sheet(required(folder, paths[0]), sheet)
    elif paper == 'Sønderby_etal_2021':
        archive = 'reference_tables/publisher_workbook_original.zip'
        manifest = records(required(folder, 'reference_tables/download_provenance.csv'))
        record, = [r for r in manifest if r['snapshot'] == item.replace('Sønderby_', 'Sonderby_') + '_snapshot.xlsx']
        member = record['source_url'].rsplit('/', 1)[-1]
        if held_somewhere(folder, archive):
            with zipfile.ZipFile(required(folder, archive)) as source:
                workbook = source.read(member)
            paths = [archive]
        else:
            paths = [item + '_snapshot.xlsx']
            workbook = required(folder, paths[0]).read_bytes()
        if hashlib.sha256(workbook).hexdigest() != record['sha256']:
            raise ValueError(f'publisher workbook differs from the download manifest: {member}')
        number = item.removeprefix(paper + '_SupplementaryTable')
        require_sheet(io.BytesIO(workbook), {'5': 'Table 5', '6': 'Table 6', '7': 'Table S7', '8': 'Table S8'}[number])
        fallback = 'native'
    elif item == 'Olkowicz_etal_2016_DatasetS1':
        archive = 'pnas.1517131113.sd01.source.zip'
        with zipfile.ZipFile(required(folder, archive)) as source:
            require_sheet(io.BytesIO(source.read('pnas.1517131113.sd01.xlsx')), 'List1')
        paths, fallback = [archive], 'native'
    elif paper == 'Dickscheid_etal_2021':
        datasets = records(required(folder, 'reference_tables/Dickscheid_etal_2021_datasets.csv'))
        dataset, = [r for r in datasets if r['item_name'] == item]
        files = records(required(folder, 'ebrains_downloads/download_manifest.csv'))
        patches = [r for r in files if r['area_dir'] == dataset['area_dir']
                   and r['file'] in ('info.txt', 'layerinfo.txt', 'segments.txt')]
        counts = Counter(r['file'] for r in patches)
        expected = int(dataset['n_patches'])
        if any(counts[name] != expected for name in ('info.txt', 'layerinfo.txt', 'segments.txt')):
            raise ValueError('incomplete patch manifest')
        paths = [r['local_path'] for r in patches]
        fallback = 'shared or multipart'
    elif item == 'Hansen_etal_2022_PET-parcellated-scale033':
        base = 'github_hansen_receptors/'
        manifest = records(required(folder, base + 'download_manifest.csv'))
        tracers = [r['repo_path'] for r in manifest if r['repo_path'].startswith('data/PET_parcellated/scale033/')
                   and r['repo_path'].endswith('.csv')]
        if len(set(tracers)) != 41:
            raise ValueError('expected the 41 published tracer vectors in the manifest')
        paths = [base + s for s in tracers + ['data/lausanne/region_info_scale033.xlsx']]
        fallback = 'shared or multipart'
    elif paper == 'Hayssen_etal_1993':
        section = item.removeprefix(paper + '_')
        slices = records(required(folder, paper + '_pdf_slices.csv'))
        entry, = [r for r in slices if r['section'] == section]
        paths = ['pdf_by_order/' + entry['file']]
        if section == 'LiteratureCited':
            paths.append('reference_tables/' + paper + '_references.csv')
        else:
            # Mirror the published reader's family assignment by printed TOC page.
            contents = records(required(folder, paper + '_contents.csv'))
            orders = sorted((int(r['printed_page']), r['name']) for r in contents if r['level'] == 'Order')
            fixes = {'Omithorhynchidae': 'Ornithorhynchidae', 'Qctodontidae': 'Octodontidae'}
            for row in contents:
                if row['level'] == 'Family':
                    order = max(pair for pair in orders if pair[0] <= int(row['printed_page']))[1]
                    if ('Macroscelidea' if order == 'Macroscelidae' else order) == section:
                        family = fixes.get(row['name'], row['name'])
                        paths.append(f'reference_tables/{paper}_accounts_{family}.csv')
            if len(paths) == 1:
                raise ValueError(f'no family transcriptions identified for {section}')
        fallback = 'shared or multipart'
    else:
        if len(candidates) > 1:
            if paper == 'BarbeitoAndrés_etal_2019':
                candidates = [p for p in candidates if p.suffix == '.csv']
            if len(candidates) != 1:
                raise ValueError(f'ambiguous frozen inputs: {candidates}')
        if candidates:
            paths = [candidates[0].name]
        elif named:
            paths = [declared]
        else:
            raise ValueError('no conventional, registry-declared or documented input')
        fallback = discovery
    for source in paths:
        if required(folder, source).samefile(analysis_csv):
            raise ValueError('analysis CSV is listed as its own frozen input')
    return discovery or fallback


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--check-exports', action='store_true', help='also compare analysis CSV and public TSV cells')
    args = parser.parse_args()
    if args.check_exports:
        sys.dont_write_bytecode = True
        from analysis_export_parity import compare_exports
    book = openpyxl.load_workbook(ROOT / '__ReadMe.xlsx', read_only=True, data_only=True)
    rows = book['Sheet1'].values
    header = next(rows)
    fields = [header.index(name) for name in (
        'Publication name', 'Item name', 'Item encoded', 'Snapshot filename (only if not <Item name>_snapshot)')]
    counts, parity = Counter(), Counter()
    item_rows, encoded_rows = {}, {}
    errors = aliases = tabular = excluded = 0
    held_items = []
    for number, row in enumerate(rows, 2):
        publication, item, encoded, declared = [row[i] for i in fields]
        if not any((publication, item, encoded)):
            continue
        try:
            for label, value in [('publication name', publication), ('item name', item), ('encoded key', encoded)]:
                if not isinstance(value, str) or not value.strip():
                    raise ValueError(f'blank or invalid {label}')
            for label, value, seen in [('item name', item, item_rows), ('encoded key', encoded, encoded_rows)]:
                key = normalize('NFC', value)
                if key in seen:
                    raise ValueError(f'duplicate {label} {value} (also Sheet1 {seen[key]})')
                seen[key] = number
            # The registry explicitly holds this upstream AHBA source without a trait item.
            if item == 'Hawrylycz__2012_' and not locate(ROOT / '__Public' / 'comparative-data', encoded + '.tsv'):
                excluded += 1
                continue
            folder = locate(ROOT, PREFIX.get(publication, publication))
            if folder is None or not folder.is_dir():
                raise ValueError(f'missing paper folder {publication}')
            if item in TREE_ONLY:
                required(folder, TREE_ONLY[item])
                excluded += 1
                continue
            tabular += 1
            if publication in PREFIX:
                item = item.replace(publication + '_', PREFIX[publication] + '_', 1)
                aliases += 1
            item = normalize('NFC', item)
            csv_name = 'Barger_etal_2007_Table1.csv' if item == 'Barger_etal_2007_TABLE1' else item + '.csv'
            local_csv = required(folder, csv_name)
            public_tsv = required(ROOT / '__Public' / 'comparative-data', encoded + '.tsv')
            if args.check_exports:
                status, detail = compare_exports(item, local_csv, public_tsv)
                parity[status] += 1
                if status == 'mismatch':
                    print(f'Sheet1 {number}, {item}: CSV/TSV mismatch: {detail}', file=sys.stderr)
                    errors += 1
            counts[source_files(folder, item, declared, local_csv)] += 1
        except PrivateHeld as held:
            counts['held in the private source repository (register only)'] += 1
            held_items.append(f'Sheet1 {number}, {item}: {held}')
        except (ValueError, OSError, KeyError, zipfile.BadZipFile) as error:
            errors += 1
            print(f'Sheet1 {number}, {item}: {error}', file=sys.stderr)
    book.close()
    print(f'{tabular} registered tabular rows; {aliases} local prefix aliases; {excluded} source-only or tree rows.')
    print('Frozen inputs:', ', '.join(f'{k}={v}' for k, v in sorted(counts.items())))
    if args.check_exports:
        statuses = ['literal', 'missing token', 'numeric display', 'writer quoting', 'mismatch']
        print('Export pairs:', ', '.join(f'{s}={parity[s]}' for s in statuses))
    if held_items:
        print(f'{len(held_items)} items checked by the register only: their frozen input is held in the private source '
              f'repository, which is not mounted (set EVOM1_SOURCES to check its content).')
    print(f'{errors} errors. File availability is separate from human scientific signoff.')
    return int(bool(errors))


if __name__ == '__main__':
    sys.exit(main())
