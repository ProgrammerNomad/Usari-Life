# Geographic reference inventory

Status: REF-001 Google Maps URL received and visually inspected on 2026-12-09. A local browser screenshot was captured. A separate user-supplied aerial image is recorded as REF-007 with unconfirmed provenance. Neither is approved geometry input.

## Evidence categories

| Reference ID | Category | Intended information | Current state |
| --- | --- | --- | --- |
| REF-001 | Google Maps satellite view | Qualitative context and visible map labels only | URL received; screenshot captured; no tracing/derivation or game import |
| REF-002 | Original ground photographs | Building fronts, materials, road edges and landscape | Awaiting files |
| REF-003 | Original 360-degree road photographs | Road continuity, junctions, visibility and travel order | Awaiting files |
| REF-004 | Original landmark photographs | School, river, ponds, hill and identifiable anchors | Awaiting files |
| REF-005 | Distance observations | Scale checks and outlying-home separation | Awaiting measurements |
| REF-006 | Terrain observations | Slopes, relative elevations, drainage and seasonal water | Awaiting observations |

REF-002 through REF-006 remain intake slots, not received sources. Assign additional IDs for distinct datasets or photo batches. Each image within a batch needs its own filename and capture metadata.

## REF-001 — first Google Maps reference

- Received / accessed / screenshot captured: 2026-12-09 (Asia/Calcutta).
- Source URL: https://www.google.com/maps/@25.1427348,81.4317222,234a,35y,39.3t/data=!3m1!1e3?entry=ttu&g_ep=EgoyMDI2MTIwNi4wIKXMDSoASAFQAw%3D%3D
- Source description: director identifies this view as Usari Mafi; Google Maps satellite view with map labels. The URL view parameters are not adopted as surveyed feature coordinates or a geographic anchor.
- Screenshot filename: `REF-001-google-maps-2026-12-09.jpg`.
- Screenshot location (local review artifact, outside Git/game): `C:/Users/shivs/.codex/visualizations/2026/12/09/01a25b73-c74e-7c81-92a8-4abcc8e1e1f7/REF-001-google-maps-2026-12-09.jpg`.
- Capture method: opened the supplied URL in Chrome, dismissed the search suggestions and captured the viewport. No tracing, geometry extraction, distance measurement or coordinate conversion performed.
- Visible attribution: `Imagery ©2026 Airbus, Maxar Technologies, Map data ©2026`. Google Maps branding and attribution remain visible in the screenshot.
- Underlying imagery acquisition date, resolution, accuracy and reuse permissions: unknown. The attribution year and URL parameters do not establish capture date or current ground truth.
- Intended use: local qualitative reference review and observation notes only. No Google imagery import into Roblox; no geometry derivation or tracing. No redistribution/game-asset permission asserted. Screenshot is not committed to Git.
- Automated text fetch could not access the map; direct browser inspection succeeded. Observations below refer to the captured browser view, not the separately supplied attachment.

### REF-001 observations and confidence

Confidence is qualitative and applies only to what the view shows. High = clearly legible label or directly visible broad pattern; medium = visual interpretation needing independent confirmation; low = ambiguous. Even high screenshot confidence does not confirm surveyed position, current name/use, ownership or boundaries.

| Observation ID | Observation | Confidence | Basis and limits |
| --- | --- | --- | --- |
| OBS-001 | Bargarh Road crosses the built-up area; map displays Bargarh Rd / बरगढ़ मार्ग and 135BB shields | High | Director report and readable screenshot labels; no route geometry or road width derived |
| OBS-002 | Usari Street Number 1 is labeled | High | Label readable in captured view; actual alignment and connectivity not registered |
| OBS-003 | Usari Street Number 2 is labeled | High | Label readable in captured view; no lane assignment to feature IDs |
| OBS-004 | Allahabad UP Gramin Bank is a labeled landmark | High for label; current operation unverified | Readable map label; no address, property boundary or feature record inferred |
| OBS-005 | Building/compound-like structures appear on both sides of the main road | High for visible distribution; medium for residential use | Director reports residential compounds; imagery alone does not establish occupancy, property count or exact compound boundaries |
| OBS-006 | Agricultural plots and open land surround the settlement | Medium | Director report; open land and parcel-like patterns visible in this limited view, but crop/use, full settlement extent and individual parcel boundaries are unverified |

No named road/bank observation is promoted into the feature register. No building count, missing structure, exact property boundary, scale or terrain elevation is inferred.

## REF-007 — separately supplied aerial image (provenance pending)

- Received: 2026-12-09; filename: `codex-clipboard-27be265b-822d-472e-9feb-d27525bef4db.png`.
- Supplied local path: `C:/Users/shivs/AppData/Local/Temp/codex-clipboard-27be265b-822d-472e-9feb-d27525bef4db.png` (temporary storage; not a durable archive).
- File size: 4,842,356 bytes. SHA-256: `E1B2972623D6C54D68EE3AED5E840C938E69AFDC0065FBE632CB41203C8D381E`.
- Photographer/provider, capture date, geographic match and rights: unconfirmed. Do not label it an original photograph or a Google Maps screenshot without evidence. The director requested direct capture from the supplied map; that separate capture is REF-001 above.
- Qualitative observations: buildings and roads/tracks (high visual confidence), agricultural-looking plots (medium), water-like patches/channels (medium). No readable road/bank labels; no identification of particular residences, ponds or river.
- No geometry extraction, georeferencing, feature-register update, redistribution or game import. Image remains outside Git.

## Next evidence gate

Await original ground/360 photographs, appropriately licensed geographic data and the director's location annotations. Resolve source provenance and reconcile observations using independent references before updating the feature register or proposing geometry.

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
