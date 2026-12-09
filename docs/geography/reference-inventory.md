# Geographic reference inventory

Status: no geographic source files or URLs have been supplied yet.

## Evidence categories

| Reference ID | Category | Intended information | Current state |
| --- | --- | --- | --- |
| REF-001 | Satellite/aerial overview | Cluster extent, roads, fields, water and landmarks | Awaiting source and rights notes |
| REF-002 | Original ground photographs | Building fronts, materials, road edges and landscape | Awaiting files |
| REF-003 | Original 360-degree road photographs | Road continuity, junctions, visibility and travel order | Awaiting files |
| REF-004 | Original landmark photographs | School, river, ponds, hill and identifiable anchors | Awaiting files |
| REF-005 | Distance observations | Scale checks and outlying-home separation | Awaiting measurements |
| REF-006 | Terrain observations | Slopes, relative elevations, drainage and seasonal water | Awaiting observations |

These are intake slots, not six received sources. Assign additional IDs for distinct datasets or photo batches. Each image within a batch needs its own filename and capture metadata.

## Required reference record

| Field | Record |
| --- | --- |
| Identity | Stable reference ID, title, category, version |
| Locator | Original URL or private local relative path; checksum when a file is received |
| Provenance | Provider/photographer, capture date, received date, original versus derivative |
| Geographic context | Feature IDs, coverage, camera location if known, facing direction and accuracy |
| Source geometry | CRS/datum, coordinate order, units, resolution, elevation datum if applicable |
| Rights | Rights holder, license name/version/URL or permission evidence, reviewed date |
| Intended use | Reconstruction reference, tracing/derivation, redistribution, in-game texture, or other |
| Review | Permitted uses and restrictions verified from evidence; status unknown/reviewed/rejected |
| Attribution | Required wording and where it must appear; retain upstream attribution |
| Quality | Accuracy/uncertainty, occlusion, distortion, season and conflicting evidence |
| Privacy | People, plates, interiors, private property or precise home details; sharing approval |
| Relationships | Source/derived-from reference IDs and transformations applied |

Keep use permissions separate: viewing, tracing, redistribution and use as a game texture are distinct review questions. Unknown rights means blocked for downstream asset use, not assumed permission. Do not treat satellite photography and road panoramas as interchangeable datasets.

## Photograph / 360 manifest

Suggested columns:

`reference_id, filename, feature_ids, captured_at, photographer, camera_location_description, latitude_deg, longitude_deg, horizontal_accuracy_m, facing_degrees_true_north, panorama_type, route_sequence, description, rights_evidence, sharing_approval`

Leave unknown values blank in the manifest; import them as JSON null. Do not infer GPS from filenames. For 360 images record whether the original is equirectangular, its heading alignment if known, and stitching artifacts. Preserve original files; any crop, blur or downsample is a separately tracked derivative.

## Source acceptance checklist

- Source and capture date recorded; unknowns explicit.
- Original files preserved and references linked to feature IDs.
- Rights evidence checked for the proposed use; attribution recorded.
- No Google Maps/Street View image is imported into Roblox.
- Contradictions retained for review rather than averaged into invented certainty.
- Director approves the evidence set before it becomes construction input.
