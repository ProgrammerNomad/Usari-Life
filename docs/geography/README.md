# Usari Life geography workspace

Status: preparation only; no geography approved for construction.

This framework records evidence for reconstructing Usari Mafi. It does not establish a surveyed boundary, exact property count or final village layout. All initial feature information comes from the director's brief, not independent measurement.

## Files

- [Reference inventory](reference-inventory.md): evidence, provenance, rights and intake.
- [Annotation convention](annotation-convention.md): six-mark legend, source restrictions and simple handoff manifest.
- [Feature register](feature-register.md): stable feature IDs and unresolved counts.
- [Measurement plan](measurement-plan.md): collection procedure and coordinate proposal.
- [Reconstruction decisions](reconstruction-decisions.md): approval gates and decision history.
- [Machine-readable register](../../world/geography/features.placeholder.json): versioned placeholder data and independent geometry collections.

## Reference handoff

Phase 2 collection is organized into A residential area, B separate home, C roads, D public landmarks and E natural environment. See the inventory for the category checklist, HOME-001 location placeholder, per-file intake template and reconstruction readiness gaps. Existing feature IDs and geometry remain unchanged during this evidence collection phase.

Start with one overview map/reference link, north direction if known, a marked main cluster, and labels for the school, your home, roads, ponds, river and hill. Label uncertain information as uncertain. Do not draw guessed property boundaries to fill gaps.

Provide original photo files in batches with a short manifest: filename, date (or unknown), feature ID, camera location (or approximate description), direction faced, description, photographer, and permission/rights notes. For road coverage, original 360-degree photographs are welcome; ordinary overlapping photographs from successive stops also work. Include travel order and road segment IDs when known.

Provide known distances with endpoints, method, units, date and uncertainty. For the approximately 200 m home separation, clarify whether this means walking/driving route length, straight-line separation, distance to the cluster edge, or distance to a particular landmark.

Store private originals outside Git, for example in a separate local reference directory. Give the agent the local directory path when ready, or attach selected files in chat. This milestone does not create or upload an imagery archive. Exact private home coordinates, identifying photographs and EXIF should be reviewed before committing or sharing. Use feature IDs rather than occupant names.

Every reference receives an REF ID and a rights review before use. A supplied URL, image or screenshot is not evidence of reuse permission. Do not import Google Maps or Street View imagery into the experience. Use original photographs and geographic materials whose documented terms permit the intended reconstruction use.

## Machine-readable data contract (schema 1.0.0)

The JSON is a project register, not GeoJSON. Empty collections contain no observed geometry. Each future record must have a unique ID, source/reference IDs, status and uncertainty where applicable. Feature IDs and record IDs are stable and never recycled. Use null for an unknown scalar/geometry and an empty list for no recorded members; neither means a feature does not exist.

| Collection | Future record shape / contract |
| --- | --- |
| features | id, kind, record_scope, status, reference_ids, geometry ID lists, landmark_metadata_id, member_feature_ids, confidence, approval |
| references | id, category, locator, capture date, provider, rights evidence, permitted uses, attribution, quality and privacy review; see reference inventory |
| geographic_coordinates | id, feature_id, reference_ids, original {crs, coordinate_order, units, coordinates}, normalized {longitude_deg, latitude_deg}, horizontal_accuracy_m; normalization may be null |
| simulation_coordinates | id, feature_id, source_coordinate_id, transform_version, position {x, y, z}, unit=stud; derived only after transform approval |
| building_footprints | id, feature_id, building_id, frame_id, exterior_ring, interior_rings, reference_ids, uncertainty_m, status; one record per building, not per property |
| property_boundaries | id, feature_id, frame_id, exterior_ring, interior_rings, reference_ids, uncertainty_m, status; distinct from building geometry |
| road_geometry | id, feature_id, frame_id, centerline, junction_ids, width_observations, surface, reference_ids, status; do not imply connectivity from proximity |
| terrain_elevation | id, feature_id, frame_id, sample_position, elevation_m, vertical_datum, method, uncertainty_m, reference_ids, captured_at |
| landmark_metadata | id, feature_id, display_name, description, category, observations, seasonal_notes, reference_ids, review |
| measurements | id, feature_ids, quantity, reported_value or measured_value, unit, endpoint IDs, distance_type, method, uncertainty, provenance, date and review |
| relationships | id, from_feature_id, to_feature_id, relation, reference_ids, status; for evidenced contains/connects_to/adjacent_to relationships only |

Frame IDs must resolve to a declared source CRS or an approved version of the local/simulation frame. Geometry vertices use named components appropriate to the frame, never an unlabeled coordinate array. Completed polygon rings must be closed and non-self-intersecting; unresolved outlines remain null or recorded as observations, not invented polygons. Distinguish exterior and interior rings. Road width observations carry a position along the centerline and measured width in metres, not an assumed uniform width.

Cross-references must resolve, feature geometry links must agree with geometry feature_id, and every derived position must name the approved transform version and source coordinate. Geographic latitude/longitude bounds, positive scale, geometry topology and measurement units must be validated when populated. Never interpret empty records as permission to procedurally fill the village.

## Workflow

1. Intake and provenance: assign REF IDs, preserve originals, record dates, rights and uncertainty.
2. Identify features: associate evidence with provisional IDs; merge duplicates without reusing retired IDs.
3. Measure: record independent observations with source IDs and uncertainty.
4. Propose: select origin, orientation, units and scale; keep source data separate from derived coordinates.
5. Review: director approves identified features, layout and transform; unresolved geometry remains null.
6. Construct only after separate approval: checkpoint first, then a bounded blockout and comparison against evidence.

No geography JSON is loaded into Roblox automatically. No runtime modules, Studio objects, terrain or models are changed by these files.
