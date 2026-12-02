"""Verify the citation audit against the frozen Table 5, primary exports and once-only index.

Run from any directory. --refresh regenerates derived columns and the count-once index
after editing the curated comparisons, and then performs the same checks.
"""
import argparse
import csv
import re
from collections import Counter, defaultdict
from pathlib import Path

PAPER = Path(__file__).resolve().parent
ITEM = "Felleman_VanEssen_1991_Table5"
REFS = PAPER / "reference_tables"
AUDIT = REFS / (ITEM + "_citation_audit.csv")
INDEX = REFS / (ITEM + "_count_once.csv")
STUDIES = REFS / (ITEM + "_citation_sources.csv")
KEY = REFS / (ITEM + "_reference_key.csv")
DERIVED = ["evidence_group", "uses_of_group", "first_verified_use", "other_mentions",
           "additional_review_weight", "select_primary_record_once", "select_linked_record_once"]
INDEX_FIELDS = ["evidence_group", "source_item", "source_record", "first_verified_use",
                "verified_mentions", "other_linked_mentions", "native_from", "native_to", "native_feature",
                "primary_analysis_rows", "reviewed_pathways", "feature", "reported", "sample", "linked_source_url"]
PAGE_ENDS = [(19, 55), (21, 104), (23, 157), (25, 184)]


def read(path, delimiter=","):
    with path.open(encoding="utf-8-sig", newline="") as file:
        return list(csv.DictReader(file, delimiter=delimiter))


def write(path, fields, rows):
    with path.open("w", encoding="utf-8", newline="") as file:
        writer = csv.DictWriter(file, fields, lineterminator="\n")
        writer.writeheader()
        writer.writerows(rows)


def key_token(code):
    return re.sub(r"[^A-Z0-9]", "", code.upper())


def reported_mentions():
    key = {key_token(r["code_as_printed"]): r for r in read(KEY)}
    with (PAPER / (ITEM + "_snapshot.csv")).open(encoding="utf-8-sig", newline="") as file:
        grid = list(csv.reader(file))[3:]
    analysis = read(PAPER / (ITEM + ".csv"))
    assert len(grid) == len(analysis) == 184
    previous_area = ""
    for i, (row, clean) in enumerate(zip(grid, analysis), 1):
        area = row[0].replace(" (cont'd)", "") or previous_area
        previous_area = area
        target = row[1]
        assert (clean["from_area"], clean["to_area"]) == (area, target)
        assert list(clean.values())[-6:] == row[12:18]
        previous_end = 0
        for page, end in PAGE_ENDS:
            if i <= end:
                break
            previous_end = end
        for j, cell in enumerate(row[12:18]):
            qualifier = ""
            for k, part in enumerate(filter(None, map(str.strip, cell.split(";"))), 1):
                if ":" in part:
                    qualifier, part = map(str.strip, part.split(":", 1))
                feature = ("origin", "termination", "special")[j % 3]
                value = qualifier if feature == "special" else row[(2, 3, 0, 7, 8, 0)[j]]
                code = key_token(part)
                assert code in key or code == "SGR88", code
                yield dict(mention_id=f"T5-{i:03d}-{j + 13}-{k}", table_row=str(i),
                           citation_page=str(page), page_row=str(i - previous_end), column=str(13 + j),
                           from_area=area if j < 3 else target, to_area=target if j < 3 else area,
                           feature=feature, reported=value, printed_citation=part, citation_key=code,
                           reference_as_printed=key[code]["reference_as_printed"] if code in key else "")


def primary_records(rows):
    records = {}
    for item in sorted({r["source_item"] for r in rows if r["source_item"]}):
        folder = PAPER.parent / item.removesuffix("_Connectivity")
        observations = read(folder / (item + ".csv"))
        assert observations and len({r["observation_id"] for r in observations}) == len(observations), item
        records[item] = defaultdict(list)
        for observation in observations:
            records[item][observation["source_record"]].append(observation)
    return records



def study_summary(rows):
    fields = ["citation_key", "code_as_printed", "reference_as_printed", "key_page", "mentions",
              "verified", "partial", "contradicted", "unresolved", "unpublished", "linked_items",
              "source_or_retrieval_urls", "citation_note"]
    codes = [(key_token(r["code_as_printed"]), r) for r in read(KEY)]
    codes.append(("SGR88", dict(code_as_printed="SGR, '88", reference_as_printed="", printed_page="")))
    summary = []
    for code, ref in codes:
        uses = [r for r in rows if r["citation_key"] == code]
        counts = Counter(r["status"] for r in uses)
        note = ""
        if not uses:
            note = "Printed in the reference key. No mention in columns 13–18."
        if code == "SGR88":
            note = "Printed in column 14. SG ’88 is the candidate key entry. Attribution remains open."
        if code == "UGSM83":
            note = "Acknowledged preliminary report. Two laminar observations are owned by Gattass et al. (1997)."
        items = sorted({r["source_item"] for r in uses if r["source_item"]})
        urls = sorted({r["source_url"] for r in uses if r["source_url"]})
        entry = dict(citation_key=code, code_as_printed=ref["code_as_printed"],
                     reference_as_printed=ref["reference_as_printed"], key_page=ref["printed_page"],
                     mentions=str(len(uses)), linked_items="|".join(items), source_or_retrieval_urls="|".join(urls),
                     citation_note=note)
        entry.update({s: str(counts[s]) for s in fields[5:10]})
        summary.append(entry)
    return fields, summary


def verify(refresh):
    rows = read(AUDIT)
    claims = list(reported_mentions())
    assert len(rows) == len(claims) == 460 and len(set(r["mention_id"] for r in rows)) == 460
    evidence = primary_records(rows)
    groups = defaultdict(list)
    for row, expected in zip(rows, claims):
        assert all(row[k] == v for k, v in expected.items()), expected["mention_id"]
        status = row["status"]
        assert status in {"verified", "partial", "contradicted", "unresolved", "unpublished"}, row
        assert row["source_locator"] and row["primary_observation"] and row["sample"], row
        assert row["next_action"] or status == "verified", row
        item, record = row["source_item"], row["source_record"]
        assert bool(item) == bool(record), row
        assert status != "verified" or (record and row["reported"]), row
        assert row["link_relationship"] != "alternative primary study" or status != "verified", row
        if item:
            assert record in evidence[item] and row["linked_source_url"].startswith("https://"), row
            groups[(item, record)].append(row)
        if row["additional_source_record"]:
            companion, record = row["additional_source_record"].split(":", 1)
            assert record in evidence[companion] and row["overlap_note"], row

    index = []
    for row in rows:
        key = (row["source_item"], row["source_record"])
        uses = groups.get(key, [])
        supported = [r for r in uses if r["status"] == "verified"]
        owner = supported[0]["mention_id"] if supported else ""
        select = bool(owner and owner == row["mention_id"])
        derived = dict(evidence_group=":".join(key) if uses else "", uses_of_group=str(len(uses)) if uses else "",
                       first_verified_use=owner,
                       other_mentions="|".join(r["mention_id"] for r in uses if r is not row),
                       additional_review_weight="0", select_primary_record_once="1" if select else "0",
                       select_linked_record_once="1" if uses and uses[0] is row else "0")
        if refresh:
            row.update(derived)
        else:
            assert all(row[k] == v for k, v in derived.items()), row["mention_id"]
        if select:
            entry = {k: row[k] for k in INDEX_FIELDS if k in row}
            entry.update(verified_mentions="|".join(r["mention_id"] for r in supported),
                         other_linked_mentions="|".join(r["mention_id"] for r in uses if r["status"] != "verified"))
            native = evidence[key[0]][key[1]]
            for field, primary_field, case_field in [("native_from", "from_as_reported", "source_from"),
                                                      ("native_to", "to_as_reported", "source_to"),
                                                      ("native_feature", "measure", "feature")]:
                entry[field] = " | ".join(dict.fromkeys(r.get(primary_field) or r[case_field] for r in native))
            entry["primary_analysis_rows"] = str(len(native))
            entry["reviewed_pathways"] = " | ".join(dict.fromkeys(r["from_area"] + " → " + r["to_area"]
                                                                  for r in supported))
            index.append(entry)
    study_fields, summary = study_summary(rows)
    if refresh:
        write(STUDIES, study_fields, summary)
        write(AUDIT, list(rows[0]), rows)
        write(INDEX, INDEX_FIELDS, index)
    assert read(STUDIES) == summary
    assert read(INDEX) == index
    print("Mention statuses:", dict(Counter(r["status"] for r in rows)))
    print(f"{len(rows)} mentions; {len(groups)} linked primary record groups; {len(index)} verified groups.")
    print(f"{sum(len(v) > 1 for v in groups.values())} groups are referenced more than once. "
          f"{len(evidence)} primary items linked.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--refresh", action="store_true")
    verify(parser.parse_args().refresh)
