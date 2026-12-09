# Measurement and coordinate plan

Status: coordinate proposal only. No reference coordinates, origin or scale have been selected.

## Separate coordinate domains

1. Geographic observations: preserve source CRS, datum, coordinate order and units. For latitude/longitude observations, proposed normalized storage uses explicit longitude_deg and latitude_deg fields in WGS 84 (EPSG:4326); retain original values and transformation provenance. Do not label an unidentified source CRS as WGS 84.
2. Local metric frame: east, north and up in metres relative to an approved geographic anchor. Use a suitable local projected transform or geodetic-to-local conversion; choose the method after locating the area. Never multiply degree differences directly by one global constant.
3. Simulation frame: Roblox X/Y/Z in studs, derived from a versioned transform. Proposed orientation is +X east, +Y up, -Z north. Do not transform source measurements in place.
4. Footprints: polygons for individual buildings with a declared coordinate frame; property boundary polygons are a separate collection.
5. Roads: centerline polylines plus width observations and explicit junction IDs; widths can vary along a segment.
6. Terrain: elevation observations/samples and later surfaces, each with a horizontal frame and vertical datum. Water levels and seasonal bank extents are separate observations.
7. Landmark metadata: names, categories, sources, uncertainty and approvals independent of shape or position.

## Proposed mapping

Let E, N, U be local offsets in metres from the approved anchor, O the simulation origin in studs, and s the approved studs_per_metre:

```text
X = Ox + s * E
Y = Oy + s * U
Z = Oz - s * N
```

Inverse (s must be positive): E=(X-Ox)/s, N=-(Z-Oz)/s, U=(Y-Oy)/s.

One stud is NOT assumed to equal one metre. The data file leaves s and both origins null. Prefer a uniform scale with no vertical exaggeration for the first geographic blockout; this is a proposal requiring approval. Choose scale with an isolated, explicitly non-geographic length/doorway/traversal test in a later authorized step. Record perceived walking time, avatar proportions, usable road widths and target-device constraints before selecting s.

The technical DevelopmentSpawn at (0, 10.5, 0) is not a geographic control point. Existing flat terrain height is not an elevation datum.

## Collection sequence

1. Identify north, map coverage and at least three well-separated, non-collinear visible anchors shared between references and ground observations. Record accuracy; retain additional independent check points where available.
2. Establish cluster definition and property inventory with the director. Identify whether HOME-001 is part of the approximate 22.
3. Measure known spans: road/junction-to-junction lengths, representative road widths and a building dimension. Record endpoints, measuring method, units, date and uncertainty.
4. Clarify the 200 m estimate and record a separate measured distance. Preserve the original report rather than overwriting it.
5. Trace road centerlines from cleared references; verify topology by a ground route sequence. A crossing on a map is not automatically a connected junction.
6. Record property boundaries and building footprints separately. Mark occluded edges as unknown; do not force closed polygons from guessed corners.
7. Gather slopes/elevation differences, water levels, drainage and seasonal notes. Record whether heights are relative, orthometric or ellipsoidal; do not mix vertical datums.
8. Reconcile conflicting sources, retain confidence/uncertainty and submit the annotated register for director approval.

## Measurement record

Use a stable measurement ID, feature IDs, reference IDs, endpoint descriptions/IDs, quantity, value, unit, method, captured date, accuracy/uncertainty, vertical datum if relevant, observer and review state. Keep reported estimates distinct from measured values.

## Acceptance before construction

- Director approves the reference set, feature identities, origin, north orientation, transform version and positive scale.
- Check transformed control points against independent observations; set acceptable residuals based on actual source accuracy, not an invented precision target.
- Confirm footprint topology, road widths/junctions, coordinate order and vertical datum.
- Record the treatment of unresolved geometry and seasonal features.
- Explicitly approve a bounded construction scope; documentation approval alone does not authorize generation.
