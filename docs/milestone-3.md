# Milestone 3 — fictional blockout v0.1
Date: 2026-12-10. Authorized fictional prototype, NOT a reconstruction of Usari Mafi.
Pre-change checkpoint: c9d7f9f. Earlier administrative-source research is unfinished and is not used for placement.

## Scale and coordinates
Provisional scale: 2 studs/metre, uniform, chosen for readable avatar-scale lanes and compact traversal. +X east, +Y up, -Z north. No geographic origin, projection, lat/lon or imagery-derived geometry. All generated features: UNVERIFIED.
Separate-home anchor: main cluster's provisional east-edge road junction (200, terrain height, 0); home pivot (600, terrain height, 0). Horizontal straight-line separation 400 studs = 200 metres; winding route is longer. This is not the director's real home position or a measured real distance.

## Layout
Four irregular residential clusters west/east of a winding central road; 22 varied houses. School northwest of center, ponds southwest and northeast, river along south edge, rocky hill northwest. Fields and native-material vegetation surround buildings.
Terrain edits bounded to X[-480,800], Z[-448,448], Y[-32,160]. Existing terrain outside this region retained. Engine Terrain remains Workspace.Terrain; World/Terrain holds fields, footings and metadata.
Existing Characters/Vehicles/InteractiveObjects folders retained at Workspace/UsariLife. World folders: Terrain, Roads, Residential, Facilities, WaterBodies, Vegetation, Landmarks.

## Editing
Provisional register is world/provisional/v0.1.json, separate from world/geography/features.placeholder.json.
House procedural models expose Size, WallColor, RoofColor, Variant attributes and editable pivots. Generator source lives in src/world/HouseGenerator.luau. Native terrain is edit-time only; scripts in scripts/studio are explicit tools, never auto-run at runtime.
No third-party assets, purchased assets, or copyrighted imagery used. No publish.

## Completion and development log
Completed 2026-12-10. Local file saved successfully; final save returned NotNeeded after successful save. Studio left in Edit mode.
- 22 procedural houses in four approximate irregular groups (01–06, 07–12, 13–18, 19–22), plus HOME_SEPARATE_01.
- Each house varies footprint, wall height, rotation, palette and roof/variant. Verandas, shutters, courtyards, walls, open gates, charpai and pots are reusable generated components.
- SCHOOL_01 with veranda, painted facade, sign, flag and playground/goal posts.
- Native terrain POND_01, POND_02, RIVER_01, rocky MOUNTAIN_01; 14 fields, 136 trees, 65 bank bushes and a small footbridge.
- Engine Terrain kept in its required Workspace location. World/Terrain contains field models and house footings as well as terrain metadata.
- Original config modules and existing server/client folder architecture retained. No automatic bootstrap, NPC scripts or per-frame world scripts added.
- Reusable house generator and three house template variants, SchoolTemplate and TreeTemplate stored under ServerStorage/UsariLifeAssets.
- Local procedural source and explicit staged edit scripts committed; no external models or imagery.
- All fictional features are UNVERIFIED. Original geography register is unchanged. These are intentionally NOT the real RES IDs or a verified HOME-001 location.

## Validation
- Verified HOUSE_01 through HOUSE_22 plus HOME_SEPARATE_01 and all required facility/water/hill IDs.
- All 23 procedural houses report empty GenerationError.
- Play started; server and client observed live player character with health 100.
- Final client/server warning/error histories empty; Studio Output empty.
- Pathfinding: central lane Success (64 waypoints), school approach Success (30).
- Initial separate-home path test failed because the destination was beneath the house footprint. Rebuilt approach around the compound to its gate; final full route Success (123 waypoints), first half Success (65), last half Success (62).
- These are navigation/path computation checks, not a claim that every courtyard or building interior has been traversed.
- No unanchored world parts in construction validation. Final World part count 2,970; three additional home entry steps are in the existing InteractiveObjects folder.
- 120 rendered-frame Studio sample: mean 16.614 ms, p95 18.167 ms, approximately 60.19 FPS. Total reported client-process memory about 3,611 MB includes Studio/engine overhead; not attributable solely to the village. Single machine/current camera sample, not a low-end/mobile or multiplayer acceptance benchmark.
- Initial screenshots were blank while Studio was not actively rendering; foregrounded Studio and recaptured. After stopping Play, waited for terrain rendering to settle before accepting screenshots.
- A home-entry script initially referenced InteractiveObjects under World instead of its existing parent UsariLife; corrected and reran. Final runtime logs clean. Studio switched modes during construction; blocked Edit calls made no edits.
- Screenshot write payload exceeded tool size limit; saved the same image bytes in bounded chunks and verified files.
- No purchases, uploads or publishing.

## Review artifacts
- [Whole prototype](screenshots/milestone-3/overview.jpg)
- [Residential area](screenshots/milestone-3/residential.jpg)
- [Separate home and road](screenshots/milestone-3/separate-home.jpg)
- [School, ponds, river and hill](screenshots/milestone-3/facilities-water-hill.jpg)
- [Planned fictional building inputs](../world/provisional/v0.1.json)
- [Actual placed coordinates](../world/provisional/v0.1-placed.json)

## Limits and next review
This is a low-detail visual blockout, not finished art: shell houses, simplified trees, regular planted rows and a simple school volume. River water has native animated waves; no directional current or hydrodynamic simulation. All positions and dimensions are provisional.
Procedural house Size controls wall-shell width/height/depth; courtyards and roof overhangs extend beyond it. Move whole procedural models, not generated children. School is an editable Model; terrain-water marker pivots do not move voxel water. Edit bounded terrain tools for changes to water/hill geometry.
The placed register includes model pivots and model-local bounds. Empty water marker bounds are not the size of the water body. Mountain bounds cover rock-detail parts, not the entire voxel hill. Refer to the terrain script for authored water/hill extents.
Staged scripts are an audit/rebuild recipe, not an idempotent runtime loader. Do not run them blindly over the finished place. To rebuild, restore the checkpoint in a separate copy, install HouseGenerator at its recorded ServerStorage path, then run 01–04 in order. Stage 02 also works without the preliminary HOUSE_01 probe. After stage 04 set the school sign SurfaceGui Face to Back and create the documented prefab clones if rebuilding. Review and checkpoint before terrain changes.
Further visual refinement, route/doorway traversal, target-device profiling, river-current simulation and real geographic correction await director approval.

