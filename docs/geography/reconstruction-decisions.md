# Reconstruction decisions

## Current status

Milestone 2 authorizes documentation and placeholder data only. No construction, imagery import, Roblox modification or publishing is authorized.

| ID | Decision | Status | Rationale / approval needed |
| --- | --- | --- | --- |
| GEO-001 | Separate source coordinates, simulation coordinates, footprints, roads, elevations and metadata | Required by director | Preserve evidence and allow reproducible transforms |
| GEO-002 | 22 residential slots plus separate HOME-001 record | Provisional inventory | Confirm inclusion/exclusion of outlying home and actual count |
| GEO-003 | Source-preserving geographic records; WGS 84 for normalized lat/lon when verified | Proposed | Confirm source CRS and normalization method |
| GEO-004 | Local east/north/up metric frame, +X east/+Y up/-Z north in Roblox | Proposed | Director approves origin and orientation after references |
| GEO-005 | Uniform explicit studs_per_metre; no assumed 1:1 scale | Proposed; value unresolved | Choose after source review and approved scale test |
| GEO-006 | Separate vertical datum; no automatic elevation exaggeration | Proposed | Establish measured relative/absolute height reference |
| GEO-007 | Original photographs and appropriately licensed geographic sources | Required by director | Evidence of permitted use and attribution before use |
| GEO-008 | No Google Maps/Street View imagery imported into the game | Required by director | Applies to textures, decals, meshes with imagery and other in-game imports |
| GEO-009 | Private originals outside Git; commit reviewed metadata only | Working intake convention | Review disclosure before committing precise/private source data |
| GEO-010 | Existing spawn/flat terrain are technical placeholders | Established from Milestone 1 | Do not derive village geography from them |
| GEO-011 | No Roblox data loader or generation in this milestone | Required scope | Machine-readable file is documentation, not executable scene input |
| GEO-012 | Six-mark annotation legend for reference identification only | Required by director, Phase 2 | Circles, outlines and lines never become confirmed geometry automatically; no Google/Street View tracing |
| GEO-013 | A–E evidence categories and per-file intake/observation validation | Required by director, Phase 2 | Separate direct observations, reports, estimates and measurements; retain uncertainty and rights status |

## Approval record format

Record decision ID, proposal/version, supporting references, alternatives, decision, approver, date, impacted feature IDs and superseded decision. Preserve previous decisions; do not silently rewrite source measurements to match a new simulation scale.

## Open questions for the reference handoff

- Is the outlying home included in the approximate 22 properties?
- What are the endpoints and meaning of the approximately 200 m separation?
- Which landmark is suitable for a reproducible geographic anchor?
- Which north indication, source CRS and elevation datum can be verified?
- How many lanes, ponds and agricultural parcels should be modeled?
- Which season should the landscape and water levels represent?
- Which property/interior details should remain private or be simplified?

## Development log

2026-12-09 — Phase 2 collection preparation: organized A–E reference categories, retained the existing HOME-001 as an unresolved location placeholder, reserved REF-008/REF-009 intake slots, and added annotation and per-file validation conventions. Added the missing-evidence checklist and construction approval gate. No source files, coordinates, measurements, house positions or geometry were invented. No Studio operations performed; feature registers remain unchanged.

Phase 2 validation passed: all five categories and six annotation marks present; relative documentation links resolve; both feature registers are unchanged from the prior commit; the Roblox place is byte-for-byte identical to the committed Milestone 1 file. Documentation whitespace checks passed. No Play Test needed for documentation-only changes.

2026-12-09 — First reference intake: registered REF-001 Google Maps URL and a locally captured screenshot, with six qualitative observations and bounded confidence. Recorded the user attachment separately as REF-007 because its provenance and correspondence remain unknown. No geometry derived or traced. Feature-register Markdown, machine-readable feature register and Roblox place remain unchanged; await independent references and director annotations. Screenshots/images remain outside Git and Roblox.

2026-12-09: Prepared five geography documents and a schema-versioned JSON placeholder register. Recorded the director's approximate feature inventory without coordinates or layout. Geographic origin, world origin, scale, boundaries, connections and elevation remain unknown. No Studio tools or object mutations were used for Milestone 2.

Validation passed: JSON parsing, 31 unique feature IDs including 22 residential slots and HOME-001, empty geometry/reference collections, null origins and scale, unapproved placeholder status, and local documentation links. The place file SHA-256 remained `C75F4200B2C41CB850A6CEA703081ED09AC990E93D210D05240A27B46904EE7D` before and after documentation work. No Play Test was needed for this documentation-only change. Commit details are reported in the completion message.
