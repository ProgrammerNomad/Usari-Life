# Geographic reference inventory

Status: REF-001 Google Maps URL received and visually inspected on 2026-12-09. A local browser screenshot was captured. A separate user-supplied aerial image is recorded as REF-007 with unconfirmed provenance. Neither is approved geometry input.

## Evidence categories

### Phase 2 collection categories

These A–E categories organize evidence requests, not confirmed spatial features. REF IDs identify evidence; RES/HOME and other feature IDs identify provisional features. One reference can cover several categories. Preserve existing IDs, and do not assign named roads or the bank to placeholder feature IDs without independent confirmation.

| Category | Coverage to collect | Current evidence | Missing evidence and acceptance questions |
| --- | --- | --- | --- |
| A — Residential area | Approximately 22 village houses/properties; individual positions; residential lanes; courtyards; property boundaries | Director's approximate count; REF-001 qualitative built-up context; REF-007 unverified aerial attachment | Original house/front/entrance photographs, director identification, independent location references, courtyard observations and boundary evidence. Confirm house versus property/compound count; do not infer boundaries from roofs or fences alone. |
| B — Separate home | HOME-001; director's home approximately 200 m outside the main cluster; connecting road | Director's report only; location placeholder below | Original home/approach photographs, annotated identification, independent position, named distance endpoints, straight-line versus route distance and measuring method. Inclusion in the 22-house count remains unknown. |
| C — Roads | Bargarh Road (135BB); Usari Street Number 1; Usari Street Number 2; other connecting roads and lanes | Labels visually confirmed in REF-001, not surveyed alignments | Original sequential/360 road photographs, junction and road-sign photographs, widths and surface observations, independent licensed alignment data or field observations; identify home access route. |
| D — Public landmarks | Allahabad UP Gramin Bank; school; other public buildings and landmarks | Bank label in REF-001; school in director's brief | Original exterior/sign/entrance photographs, director identification, current names/use, independent location and school site evidence. No new bank feature ID is created here. |
| E — Natural environment | Ponds; river; small mountain; agricultural fields; trees and vegetation | Director's brief; REF-001 broad land-use observations; REF-007 provenance unresolved | Original landscape photographs, named/annotated feature identification, seasonal water observations, slope/elevation measurements and licensed geographic data. Confirm individual water features, hill identity, crops/season and vegetation types. |

### HOME-001 location intake placeholder

This points to the existing HOME-001 record; it does not create a second home or a geographic placement.

| Field | Current value |
| --- | --- |
| Geographic position / simulation position | Unknown / unknown |
| Map annotation | Awaiting director's red-circle identification; annotation alone is not geometry |
| Approximate separation | About 200 metres, director-reported estimate; not a measured value |
| Distance start and end reference points | Unknown |
| Distance interpretation and uncertainty | Unknown: route length versus straight-line separation unresolved |
| Connection to village | Road connection reported by director; route, width, junction and road feature ID unknown |
| Included in approximately 22 houses? | Unknown; do not assume inclusion or exclusion |
| Required evidence | Original home and approach photos, independent location reference, endpoints/method for distance, location annotations |

### Collection formats and pending slots

Use [the annotation convention](annotation-convention.md) for annotated satellite screenshots and identification sketches. These are pending requests, not additional received sources.

| Reference ID | Category | Intended information | Current state |
| --- | --- | --- | --- |
| REF-001 | Google Maps satellite view | Qualitative context and visible map labels only | URL received; screenshot captured; no tracing/derivation or game import |
| REF-002 | Original ground photographs | Building fronts, materials, road edges and landscape | Awaiting files |
| REF-003 | Original 360-degree road photographs | Road continuity, junctions, visibility and travel order | Awaiting files |
| REF-004 | Original landmark photographs | School, river, ponds, hill and identifiable anchors | Awaiting files |
| REF-005 | Distance observations | Scale checks and outlying-home separation | Awaiting measurements |
| REF-006 | Terrain observations | Slopes, relative elevations, drainage and seasonal water | Awaiting observations |
| REF-008 | Annotated reference screenshot or identification sketch | Director's home/landmark identification and qualitative area notes | Awaiting file and annotation manifest; parent source and restrictions must be retained |
| REF-009 | Appropriately licensed geographic dataset | Independent reconstruction evidence with declared CRS, accuracy and permitted use | Awaiting dataset, source, licensing evidence and metadata |

REF-002 through REF-006, REF-008 and REF-009 remain intake slots, not received sources. REF-007 is the received attachment described below. Assign additional IDs for distinct datasets or photo batches. Each image within a batch needs its own filename and capture metadata. Slot numbers and filenames do not establish capture order or location.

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

### Intake record template (copy for each new file)

Use `unknown` for missing values; leave dates unknown rather than substituting the received date. A batch manifest may hold one row per file with these same fields. Placeholders below are instructions, not evidence records.

```text
Reference ID / file ID:
Collection category: A / B / C / D / E (one or more)
Filename and local path or source URL:
Original filename (if renamed) / checksum:
Source type and provider or photographer:
Capture date: unknown
Received date:
Location or descriptive viewpoint: unknown
Facing direction / route sequence (for roads or 360): unknown
Feature IDs (only if identified; otherwise unresolved):
Parent reference ID / annotation version (if a derivative):
License or permission evidence: unknown
Licensing status: unknown / under_review / documented_permitted_use / restricted
Permitted use / restrictions / attribution:
Observation IDs and statements:
Evidence type for each statement: observed / reported / estimated / measured
Confidence for each statement: high / medium / low / unassessed
Reason for confidence / uncertainties / contradictory references:
Measurement endpoints, units, method and uncertainty (if any): unknown
Reviewer / review date / approval scope: pending
```

An observation can be high-confidence evidence of a label but not of current ground truth. Use `observed` only for directly inspected content and specify what was inspected; `reported` for someone's account; `estimated` for approximations; `measured` only with endpoints, units and method. Unknown observation confidence is `unassessed`, not high by default. Rights status and geographic confidence are independent: reliable observations do not establish reuse permission.

### Validation for every new reference

- Confirm filename/source actually exist; retain the original filename and a checksum for received files.
- Record capture date separately from receipt date, and a known location or descriptive viewpoint. Do not infer location from an unverified image match.
- Record licensing status, source/owner, evidence, attribution and the particular allowed use; unknown permission blocks construction/asset use.
- Record each observation's evidence type, confidence and justification; separate the measured value from the director's original estimate.
- For annotated files, retain the unaltered parent, author/date/version, legend and ambiguity notes. Do not convert annotations into coordinates or geometry.
- Check duplicates, unresolved feature identity, contradictory observations and seasonal differences before accepting a reference.
- For this phase, update evidence documentation only. Do not promote annotations to the feature register or machine-readable geometry without independent reference review and approval.

### Reconstruction readiness — still missing

1. Director annotations identifying the home, cluster and public/natural landmarks, including whether the home is within the approximate 22-house count.
2. Original village/house, courtyard, home approach, school/bank and natural-landscape photographs with source/date/location descriptions.
3. Original road/360 sequences showing named roads, residential lanes, junctions and the home connection.
4. A licensed independent geographic dataset or sufficient original field measurements for each proposed construction area's layout; Google imagery is not a geometry source.
5. Actual measurements with endpoints and uncertainty, especially the meaning and verification of the approximately 200 m distance; road widths, building dimensions and terrain/water observations.
6. Verified reference provenance/rights, including REF-007 if it is to be used; confirmed north, geographic anchor, horizontal/vertical coordinate references and approved studs-per-metre scale.
7. Director approval of evidence-backed geometry and the bounded construction scope. Missing data may stay unresolved outside that scope, but must not be invented to complete it.

### Final acceptance

- Source and capture date recorded; unknowns explicit.
- Original files preserved and references linked to feature IDs.
- Rights evidence checked for the proposed use; attribution recorded.
- No Google Maps/Street View image is imported into Roblox.
- Contradictions retained for review rather than averaged into invented certainty.
- Director approves the evidence set before it becomes construction input.

## Director correction references — 2026-12-10

REF-M3-CORRECTION-01 and REF-M3-CORRECTION-02 record the two newly supplied Google Maps screenshots, including the annotated village and home. See [intake, confidence and unresolved layout details](director-layout-corrections.md). Reference-only: no tracing or Roblox imagery import. Existing feature register remains unchanged.

## River sources and home bends — 2026-12-10

REF-M3-CORRECTION-03 through REF-M3-CORRECTION-05 are recorded with filenames, sources and uncertainties in [v0.3 reference intake](../layout-revision-v0.3.md). Director confirms mountain-source river, open reservoir-source tributary and a riverbank approach followed by three home-road turns. All placement remains provisional; Google imagery is reference-only.
