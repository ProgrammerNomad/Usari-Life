# Road visibility fix — v0.3.1
Date: 2026-12-10. Checkpoint 072c56e.

The director's close-up Play screenshot showed terrain grass growing through road parts. Terrain decoration does not stop merely because an anchored slab covers the ground.

- Repainted 27,210 grass voxels under 460 road/courtyard/veranda/plinth footprints and narrow shoulders to Ground. Material-only terrain channel writes preserve elevation and liquid/solid occupancy.
- Grass decoration remains enabled outside these footprints, preserving green fields and landscape.
- Set 391 road segments to contrasting asphalt or dirt finishes; added 92 non-colliding highway centre dashes.
- Lowered 28 overlapping dirt-junction segments just below asphalt to prevent dirt triangles appearing over highway surfaces.
- No geographic placements, house count, river topology or runtime scripts changed. RoadVisibilityRevision attribute is 0.3.1; geography remains UNVERIFIED.
- Source: scripts/studio/07-road-grass-visibility.luau and 08-road-junction-surfaces.luau, explicit edit tools. Stage 07 can refresh grass masks after placement changes; rerun 08 afterward. Historical position registers remain valid; individual dirt-surface Y transforms now differ as recorded by stage 08.

Validation: close-up screen capture inspected; no grass through visible asphalt or courtyard. Play spawned with health 100 and no client errors. Initial navigation checks for village, bridge, home bank and bends passed. Following junction adjustment, school approach, residential lane, main road and home route all returned Success. Studio Output empty. Checks are path computations, not a full physical walk of every lane. Local file saved successfully, Play stopped. No publishing.
Remaining visual limitation: road slabs have raised edges; future shoulder grading can refine the blockout. No target-device performance benchmark performed for these 92 static markings.

[Close-up corrected road](screenshots/milestone-3/roads-clear-v031.jpg)
