# Barbas 1988 — cortical projection observations

Barbas, H. (1988). Anatomic organization of basoventral and mediodorsal visual recipient prefrontal regions in the rhesus monkey. J Comp Neurol 276:313–342. https://doi.org/10.1002/cne.902760302

Table 2 percentages of all labelled cortical cells after each injection, plus anatomical location and laminar observations in Results. A star means less than 0.1%. Areas combined by the authors remain combined. Study coverage is recorded as Macaca mulatta. Each row retains the reported sample or injection context. [Original source](https://www.bu.edu/neural/Final/Publications/1988/J%20Comp%20Neurol.%201988%20Oct%2015.%20276%283%29313-42.pdf)

## Source and frozen evidence

The [snapshot](Barbas__1988_Connectivity_snapshot.csv) contains 12 located source records. Each record preserves a short source phrase or native label, the source reading, anatomical endpoints, method or sample context, and the location where it can be checked. The location field identifies the evidence available for each claim, including meeting or article abstracts where applicable.

The complete printed Table 2 (p. 319) is preserved in [the source grid](reference_tables/Barbas__1988_Table2_snapshot.csv). The reader also builds [the case percentages](reference_tables/Barbas__1988_Table2_case_percentages.csv). The denominator is all labelled cortical neurons for that injection. A dash records no labelled neurons, an asterisk records less than 0.1%, and the total remains a separate row type. These are regional distributions of cells. A percentage above or below layer IV would need a separate measurement.

## Analysis and scope

Run `Rscript "Barbas__1988/Barbas__1988_Connectivity.R"` from the project root. The [reader](Barbas__1988_Connectivity.R) builds the [analysis CSV](Barbas__1988_Connectivity.csv) and the [registered public TSV](../__Public/comparative-data/10.1002%252Fcne.902760302_Connectivity.tsv). The [field definitions](reference_tables/Barbas__1988_Connectivity_definitions.csv) describe the record identifiers, observation unit and source fields.

This extraction covers the results relevant to [Felleman and Van Essen Table 5](../Felleman_VanEssen_1991/Felleman_VanEssen_1991_Table5.README.md). The [citation audit](../Felleman_VanEssen_1991/reference_tables/Felleman_VanEssen_1991_Table5_citation_audit.csv) records how each use compares with the source, where subdivisions or layers remain unresolved, and whether several mentions use the same observation. Link on `source_item` and `source_record`. Animal totals require a case-level crosswalk wherever reports share material.
