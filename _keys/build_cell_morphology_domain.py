#!/usr/bin/env python3
"""build_cell_morphology_domain.py -- classify the cell-morphology variables.

WHY THIS IS GENERATED AND NOT TYPED OUT

The dataset "Cell type, size & morphology" has 270 labels, one per region x layer x cell
type x measure x method. Everything below is DERIVED from the vocabulary that defines them:

    domain / measure_class   <- kept as curated in variable_domain.csv (trait taxonomy v1,
                                19 November 2026: "brain cells & molecules" /
                                "cellular_morphology"); a new label gets those two values.
                                `applies_to` must still be one CLASS_OF knows.
    Structure                <- cell_morphology_labels.csv `region`
    Measure, Unit            <- `measure`, `unit`
    poolable_family          <- `measure`            (the quantity)
    poolable_group           <- `measure` + `method_class`  (the quantity AS MEASURED)
    definition               <- cell_morphology_definitions.csv `definition`, via glossary

Nothing here invents a meaning. An `applies_to` value that is not in CLASS_OF stops
the build rather than being bucketed into a default, for the same reason
build_sensory_method_basis.py refuses an unrecorded basis: a silent default is how a
wrong classification gets shipped.

INPUTS (since step 23, 3 December 2026; before that __merging_cell_morphology/)
  _keys/vocabulary/cell_morphology/cell_morphology_labels.csv   one row per served label
  _keys/vocabulary/cell_morphology/cell_morphology_definitions.csv  the 27 measures
  _keys/vocabulary/cell_morphology/region_crosswalk.csv          region names
  __compiled/item_columns.csv   the map; its labels for the dataset must be exactly the
                                labels of cell_morphology_labels.csv (else the build stops)

POOLABLE GROUP / FAMILY. The app warns when two axes are candidate estimates of the SAME
quantity obtained by DIFFERENT methods. Here that is real for four measures -- soma_area
(Golgi tracing vs stereology), soma_volume (Nissl perikaryal volumetry vs stereology),
spine_count (Lucifer Yellow injection vs Golgi) and ven_pct (optical fractionator vs Nissl
counts). Two regions measured the same way do not warn; the same region measured two
ways does.

OUTPUTS (updated in place: this builder's rows are the ones whose source is its vocabulary;
they keep their place in the file, new labels are appended, labels no longer served are
removed, and every other row is left alone; each file is written to a temporary name and
then moved into place, so a failure cannot truncate it)
  _keys/variable_domain.csv   270 rows, dataset = "cell morphology"
  _keys/glossary.csv          27 measure terms and the canonical region names

Run:  python3 _keys/build_cell_morphology_domain.py
Then: Rscript _keys/build_variable_definitions.R && Rscript __ShinyApp/build_data.R
"""
import csv
import io
import os
import re
import sys
from collections import Counter

HERE = os.path.dirname(os.path.abspath(__file__))
BASE = os.path.dirname(HERE)
VOCAB_REL = "_keys/vocabulary/cell_morphology"
VOCAB = os.path.join(BASE, *VOCAB_REL.split("/"))
LABELS = os.path.join(VOCAB, "cell_morphology_labels.csv")
DEFS = os.path.join(VOCAB, "cell_morphology_definitions.csv")
XWALK = os.path.join(VOCAB, "region_crosswalk.csv")
MAP = os.path.join(BASE, "__compiled", "item_columns.csv")
DOMAIN = os.path.join(HERE, "variable_domain.csv")
GLOSSARY = os.path.join(HERE, "glossary.csv")

DATASET = "cell morphology"                       # variable_domain.csv `dataset`
TABLE_DATASET = "Cell type, size & morphology"    # the dataset in the table and the map
DOMAIN_NAME = "cellular morphology"               # glossary.csv `applies_to`
# trait taxonomy v1 (19 November 2026) for a label this builder adds; rows already in
# variable_domain.csv keep their own domain and measure_class
NEW_DOMAIN, NEW_MEASURE_CLASS = "brain cells & molecules", "cellular_morphology"
KEEP_CURATED = ("domain", "measure_class")
STRUCTURE_SOURCE = VOCAB_REL + "/region_crosswalk.csv"
GLOSSARY_SOURCE = VOCAB_REL + "/cell_morphology_definitions.csv"
# where these rows pointed before step 23; rows with these sources are this builder's too
OLD_STRUCTURE_SOURCE = "__merging_cell_morphology/region_crosswalk.csv"
OLD_GLOSSARY_SOURCE = "__merging_cell_morphology/cell_morphology_definitions.csv"

# `applies_to` (the vocabulary's own grouping of its measures) -> measure_class.
# interlaminar_astrocytes and neuron_number already exist in variable_domain.csv and are
# reused rather than duplicated under a new name.
CLASS_OF = {
    "neuron soma": "soma_morphometry",
    "dendritic arbor": "dendritic_arbor",
    "basal dendritic arbor": "dendritic_arbor",
    "dendritic spines": "dendritic_spines",
    "VEN": "von_economo_neurons",
    "fork cell": "von_economo_neurons",
    "all neurons": "neuron_number",
    "interlaminar astrocyte": "interlaminar_astrocytes",
}

# method_class -> how that method obtained the number, for the tooltip's basis line.
# Taken from the `method` strings the merge records, condensed to one clause each.
METHOD_NOTE = {
    "golgi": "Golgi somatodendritic tracing",
    "LYinj": "intracellular Lucifer Yellow injection in tangential slices (Elston protocol)",
    "stereology": "unbiased stereology (nucleator/rotator probe)",
    "nissl_perikaryal": "Nissl perikaryal volumetry",
    "nissl_count": "Nissl counts in layer V",
    "fractionator": "optical fractionator, Nissl",
    "GFAP": "GFAP immunohistochemistry with Neurolucida 3-D reconstruction",
    "HRP": "retrograde HRP labelling from a spinal hemisection",
}


def read(path, **kw):
    with open(path, encoding="utf-8-sig", newline="") as fh:
        return list(csv.DictReader(fh, **kw))


def read_records(path):
    """The file's records with their raw text, so rows this builder does not own are written
    back byte for byte: (bom, header columns, line ending, [(raw, row dict), ...])."""
    with open(path, "rb") as fh:
        data = fh.read().decode("utf-8")
    bom = data.startswith("\ufeff")
    if bom:
        data = data[1:]
    eol = "\r\n" if "\r\n" in data.split("\n", 1)[0] + "\n" else "\n"
    lines = data.splitlines(keepends=True)
    recs, buf = [], ""
    for ln in lines:
        buf += ln
        if buf.count('"') % 2 == 0:
            recs.append(buf); buf = ""
    if buf:
        recs.append(buf)
    cols = next(csv.reader([recs[0]]))
    out = []
    for raw in recs[1:]:
        vals = next(csv.reader([raw]))
        if len(vals) > len(cols):
            raise SystemExit(f"{os.path.basename(path)} has a row with more fields than its header "
                             f"({vals[0]!r}); fix it first")
        out.append((raw, dict(zip(cols, vals + [""] * (len(cols) - len(vals))))))
    return bom, cols, eol, recs[0], out


def fmt(cols, row, eol):
    s = io.StringIO()
    csv.writer(s, lineterminator=eol).writerow([row.get(c, "") for c in cols])
    return s.getvalue()


def write_records(path, bom, header_raw, parts):
    tmp = path + ".tmp"
    with open(tmp, "w", encoding="utf-8", newline="") as fh:
        fh.write(("\ufeff" if bom else "") + header_raw + "".join(parts))
    os.replace(tmp, path)


def update_in_place(path, mine, new_rows, keyf):
    """Rows for which mine(row) is true are replaced, in place, by new_rows (matched on keyf);
    those without a new row are dropped; new rows not yet present are appended. Every other
    row is written back exactly as it was read. Returns the number of rows left alone."""
    bom, cols, eol, header_raw, recs = read_records(path)
    missing = [c for c in new_rows[0] if c not in cols and not c.startswith("_")]
    if missing:
        raise SystemExit(f"{os.path.basename(path)} has no column(s) {missing}")
    by_key = {keyf(r): r for r in new_rows}
    parts, done, kept = [], set(), 0
    for raw, r in recs:
        if mine(r):
            k = keyf(r)
            if k in by_key and k not in done:
                new = fmt(cols, by_key[k], eol)
                parts.append(raw if raw.rstrip("\r\n") == new.rstrip("\r\n") else new)
                done.add(k)
            continue
        if not raw.endswith(("\n", "\r")):
            raw += eol
        parts.append(raw); kept += 1
    parts.extend(fmt(cols, r, eol) for r in new_rows if keyf(r) not in done)
    write_records(path, bom, header_raw, parts)
    return kept, {raw_r[1].get("label", ""): raw_r[1] for raw_r in recs if mine(raw_r[1])}


def main():
    defs = {d["measure"]: d for d in read(DEFS)}
    labels = read(LABELS)

    unknown = sorted({d["applies_to"] for d in defs.values()} - set(CLASS_OF))
    if unknown:
        raise SystemExit(
            f"cell_morphology_definitions.csv has applies_to values with no measure_class "
            f"on record: {unknown}. Add them to CLASS_OF -- do not let them fall through.")

    mapped = {r["label"] for r in read(MAP) if r["dataset"] == TABLE_DATASET}
    listed = {r["label"] for r in labels}
    if mapped != listed:
        raise SystemExit(
            "__compiled/item_columns.csv and cell_morphology_labels.csv disagree on the labels of "
            f"{TABLE_DATASET!r}: only in the map {sorted(mapped - listed)[:5]}, only in the label "
            f"table {sorted(listed - mapped)[:5]}. Add or remove the label-table row.")

    out = []
    for r in labels:
        meas = r["measure"]
        d = defs.get(meas)
        if d is None:
            raise SystemExit(f"measure {meas!r} has no row in cell_morphology_definitions.csv")
        CLASS_OF[d["applies_to"]]   # checked above; the class itself is curated (see the docstring)
        mc = r["method_class"]
        if mc not in METHOD_NOTE:
            raise SystemExit(f"method_class {mc!r} has no description on record; add it to "
                             f"METHOD_NOTE rather than shipping a variable with no basis")
        bits = [d["definition"]]
        if r["cell_type"]:
            bits.append(f"Cell type: {r['cell_type'].replace('_', ' ')}.")
        if r["layer"]:
            bits.append(f"Layer {r['layer']}.")
        bits.append(f"Measured by {METHOD_NOTE[mc]}.")
        out.append({
            "label": r["label"],
            "dataset": DATASET,
            "domain": NEW_DOMAIN,
            "measure_class": NEW_MEASURE_CLASS,
            "Structure": r["region"],
            "canonical_structure": r["region"],
            "Measure": meas,
            "Unit": r["unit"],
            "structure_qualifier": r["layer"],
            "structure_source": STRUCTURE_SOURCE,
            "is_measurement": "TRUE",
            "note": " ".join(b for b in bits if b),
            # the quantity as measured / the quantity itself
            "poolable_group": f"{meas}__{mc}",
            "poolable_family": meas,
        })
    out.sort(key=lambda x: x["label"])

    # ---- variable_domain.csv: this builder's rows, in place --------------------------------
    mine = lambda r: r.get("dataset") == DATASET and r.get("structure_source") in (STRUCTURE_SOURCE, OLD_STRUCTURE_SOURCE)
    cur = {r["label"]: r for r in read(DOMAIN) if mine(r)}
    for r in out:
        if r["label"] in cur:
            for c in KEEP_CURATED:
                r[c] = cur[r["label"]][c]
    kept, _ = update_in_place(DOMAIN, mine, out, lambda r: r["label"])

    # ---- glossary.csv: the 27 measure terms and the region names, in place -------------------
    # The definitions builder resolves a label by looking for glossary terms inside it
    # (pass 3b), which is how a label like "ACC_fork_cell_fork_pct [nissl_count]" gets a
    # definition without matching any per-paper Code. Region names, for the structure half of
    # the composed definition: ONLY the crosswalk's canonical rows (region_printed == region),
    # and only where the note is a name rather than a provenance jotting.
    xw = read(XWALK)
    region_name = {}
    for r in xw:
        if r["region_printed"].strip() != r["region"].strip():
            continue
        note = (r.get("note") or "").strip()
        if not note or re.search(r"\b(19|20)\d{2}\b|printed label|Table", note):
            continue
        region_name[r["region"].strip()] = note

    gnew = []
    for meas, d in sorted(defs.items()):
        gnew.append({
            "term": meas,
            "expansion": d["definition"],
            "definition": d["definition"] + (f" Applies to: {d['applies_to']}."
                                             if d.get("applies_to") else ""),
            "kind": "measure code",
            "applies_to": DOMAIN_NAME,
            "common": "FALSE",
            "source": GLOSSARY_SOURCE,
            "note": d.get("note", ""),
        })
    for reg, name in sorted(region_name.items()):
        gnew.append({
            "term": reg, "expansion": name,
            "definition": f"{name} ({reg} in this repo's region vocabulary).",
            "kind": "structure", "applies_to": DOMAIN_NAME, "common": "FALSE",
            "source": GLOSSARY_SOURCE,
            "note": f"canonical region name from {STRUCTURE_SOURCE}"})
    gmine = lambda g: g.get("source") in (GLOSSARY_SOURCE, OLD_GLOSSARY_SOURCE)
    update_in_place(GLOSSARY, gmine, gnew, lambda g: (g.get("kind") or "") + "\r" + (g.get("term") or ""))

    print(f"{len(out)} cell-morphology variables classified "
          f"({kept} other variable_domain rows untouched)", file=sys.stderr)
    for k, n in sorted(Counter(CLASS_OF[defs[r["Measure"]]["applies_to"]] for r in out).items()):
        print(f"  {k:26s} {n}", file=sys.stderr)
    split = {f: sorted({r['poolable_group'].split('__')[1] for r in out
                        if r['poolable_family'] == f})
             for f in {r["poolable_family"] for r in out}}
    multi = {f: m for f, m in split.items() if len(m) > 1}
    print(f"  quantities measured by more than one method (these warn when crossed): "
          f"{len(multi)}", file=sys.stderr)
    for f, m in sorted(multi.items()):
        print(f"    {f:26s} {m}", file=sys.stderr)
    print(f"  {len(gnew)} glossary terms written ({len(defs)} measures, "
          f"{len(region_name)} region names)", file=sys.stderr)


if __name__ == "__main__":
    main()
