"""Cross-item check; writes only its comparison CSV, not item data or merges."""
import csv
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"_helpers"))
from figure_matrix_format import dict_reader as figure_dict_reader

folder = Path(__file__).resolve().parent


def read(name):
    with (folder / name).open(newline="") as stream:
        return list(figure_dict_reader(stream))


a = {row["Region_code"]: row for row in read("Kochiyama_etal_2018_Figure3A.csv")}
b = read("Kochiyama_etal_2018_Figure3B.csv")
extended = {row["Region_code"]: row for row in read("Kochiyama_etal_2018_ExtendedDataFigure4.csv")}
legend = {row["Region_code"]: row for row in read("Kochiyama_etal_2018_Figure3legend.csv")}
assert len(a) == len(extended) == len(legend) == 13 and len(b) == 12
out = []
for region in a:
    caption_cv = float(legend[region]["MH_sd_Vol.cc"]) / float(legend[region]["MH_mean_Vol.cc"])
    plotted_cv = float(a[region]["MH_upper_1SD_rel"]) - float(a[region]["MH_rel"])
    out.append({"check": "Figure3A_MH_upper_SD_vs_caption_CV", "region": region,
                "group": "MH", "figure_value": round(plotted_cv, 5),
                "related_item_value": round(caption_cv, 5),
                "difference": round(plotted_cv - caption_cv, 5)})

for region in ("Ce A", "Ce P"):
    totals = {group: sum(float(row["Volume_cc"]) for row in b
                         if row["Region_code"] == region and row["Group_printed"] == group)
              for group in ("NT", "EH", "MH")}
    for group in ("NT", "EH"):
        from_b = totals[group] / totals["MH"]
        from_a = float(a[region][group + "_rel"])
        out.append({"check": "Figure3B_pair_sum_ratio_vs_Figure3A", "region": region,
                    "group": group, "figure_value": round(from_a, 5),
                    "related_item_value": round(from_b, 5),
                    "difference": round(from_a - from_b, 5)})

for region in a:
    for group in ("NT", "EH", "MH"):
        main_mean = float(a[region][group + "_rel"])
        extended_mean = float(extended[region][group + "_rel"])
        main_sd = float(a[region][group + "_upper_1SD_rel"]) - main_mean
        extended_sd = float(extended[region][group + "_upper_1SD_rel"]) - extended_mean
        out.append({"check": "ExtendedFigure4_mean_vs_Figure3A", "region": region,
                    "group": group, "figure_value": round(extended_mean, 5),
                    "related_item_value": round(main_mean, 5),
                    "difference": round(extended_mean - main_mean, 5)})
        out.append({"check": "ExtendedFigure4_SD_vs_Figure3A", "region": region,
                    "group": group, "figure_value": round(extended_sd, 5),
                    "related_item_value": round(main_sd, 5),
                    "difference": round(extended_sd - main_sd, 5)})

assert max(abs(row["difference"]) for row in out if row["check"].startswith("Figure3A")) < .001
assert max(abs(row["difference"]) for row in out if row["check"].startswith("Figure3B")) < .01
assert max(abs(row["difference"]) for row in out if row["check"] == "ExtendedFigure4_mean_vs_Figure3A") <= .021
output = folder / "Kochiyama_etal_2018_internal_check.csv"
with output.open("w", newline="") as stream:
    writer = csv.DictWriter(stream, fieldnames=list(out[0]))
    writer.writeheader()
    writer.writerows(out)
print(f"Wrote {len(out)} cross-item comparisons to {output}")
print("Maximum caption-CV difference:", max(abs(row["difference"]) for row in out[:13]))
print("Maximum Figure 3A/B cerebellar-ratio difference:",
      max(abs(row["difference"]) for row in out
          if row["check"] == "Figure3B_pair_sum_ratio_vs_Figure3A"))
print("Extended Figure 4: 39 mean differences at most",
      max(abs(row["difference"]) for row in out if row["check"] == "ExtendedFigure4_mean_vs_Figure3A"),
      "; larger upper-SD length in",
      sum(row["difference"] > 0 for row in out if row["check"] == "ExtendedFigure4_SD_vs_Figure3A"),
      "of 39 bars")
