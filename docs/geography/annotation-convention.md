# Reference annotation convention

Status: Phase 2 collection support only. No annotation is confirmed geographic data or permission to construct.

## Legend

| Mark | Meaning | Suggested text label |
| --- | --- | --- |
| Red circle | Director's separate home | HOME-001 — identification pending |
| Blue circle | Public landmark | School / bank / other, with an observation ID |
| Yellow outline | Residential area | Approximate residential area — not a property boundary |
| Green outline | Agricultural land | Agricultural area — extent unconfirmed |
| Blue line | Water feature | Water feature — identity/extent unconfirmed |
| White line | Road or pathway | Road/path — connection unconfirmed |

Always include a text label, annotation ID and shape; color alone is insufficient. Blue circles and blue lines have different meanings. Use a dark halo behind white lines for visibility. Uncertain identifications receive a `?` label and explanation, without a fabricated confidence value.

## Source restrictions

- An annotated satellite screenshot is a qualitative identification aid. Record its source REF ID, original filename, annotation author, date and version; retain attribution and the unaltered original.
- For Google Maps or Street View, do not follow/trace roof edges, roads, watercourses, fields or property boundaries; do not extract distances, footprints, centerlines or terrain geometry.
- On such screenshots, use circles or labeled callouts to point out a place, and a rough enclosing mark only to communicate an approximate area. For a road or water feature, a short schematic leader line identifies the feature; it must not trace its course. If that distinction is unclear, use a text callout instead.
- Even with an appropriately licensed source, this phase only records annotations. Any future geometry work requires evidence review and director approval.
- No copyrighted reference imagery is imported into Roblox. An annotation does not remove source restrictions or establish a license.

## Simple handoff

1. Keep the original file unchanged and make a separate annotation copy.
2. Include the six-mark legend and a statement: `REFERENCE ONLY — NOT SURVEYED OR CONSTRUCTION GEOMETRY`.
3. Label known features; write `unknown` or `?` where identification is uncertain. Do not fill missing houses or guessed boundary segments.
4. Supply the annotation manifest below. A circle identifies a candidate object, not its precise position, ownership, footprint or property boundary.
5. Send the original and annotated copy, or their local paths. Keep private originals and screenshots outside Git; only reviewed documentation is committed in this phase.

Suggested derivative naming: `<parent-reference-id>-annotated-v01.<original-extension>`; this is a convention, not a claim that such a file has been supplied. Preserve the actual original filename in metadata. Do not label an annotation date as an imagery capture date.

## Annotation manifest

| Field | What to provide |
| --- | --- |
| File | Actual filename, parent REF ID and original filename |
| Authorship | Annotator, annotation date and version |
| Source | Provider/photographer, capture date if known, licensing status and attribution |
| Annotation ID | Local sequential labels such as ANN-001; unique within the annotation file |
| Mark and label | Color, shape, text label; proposed existing feature ID or unresolved |
| Basis | Observed / reported / estimated / measured; for measurements give independent method/source |
| Confidence | High / medium / low / unassessed, with a reason and uncertainties |
| Review | Pending / reviewed, reviewer/date, unresolved questions |

The annotations remain evidence records, not feature coordinates. Use independent original photographs, licensed geographic data and field observations to corroborate them before updating the feature register. No annotation should assume whether HOME-001 is included in the approximate 22-house count.
