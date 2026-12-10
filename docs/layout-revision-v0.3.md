# Layout revision v0.3 — river sources and home approach
Date: 2026-12-10. Pre-change checkpoint e4e832e. All geometry UNVERIFIED and editable at 2 studs/metre (+X east, +Y up, -Z north).

## Director corrections implemented
- Main river extends to a new upstream mountain-side source. Existing village hill retained.
- Side tributary connects directly to a large open reservoir/talab. No dam wall or earth barrier across its outlet.
- Home road leaves the highway before the bridge, follows the riverbank, then makes three deliberate turns before reaching the home gate.
- HOME_SEPARATE_01 moved together with its footing and entry steps. All 22 village houses retained.
- Green landscape retained; generated shoreline trees relocated off the reservoir/outlet.
- Exact coordinates, widths, radii, mountain heights and distances are authored prototype choices, not real measurements.
- [Current provisional changes](../world/provisional/v0.3.json) supersede the v0.2 home position and route. Older JSON exports are historical.

## Reference intake
Received 2026-12-10; capture dates unknown. Original files supplied through the conversation under C:/Users/shivs/AppData/Local/Temp/.
- REF-M3-CORRECTION-03: codex-clipboard-fe97e65c-b4db-4963-bd9a-7507e98a1189.png — director annotations on Studio screenshot, identifying mountain direction and reservoir. Confidence high for design intent, geographic accuracy unassessed.
- REF-M3-CORRECTION-04: codex-clipboard-63ff766d-1bfe-4270-8169-c3901cc2137c.png — Google Maps route screenshot; high confidence of visible 600 m / 2 min display, not ground truth or a verified highway-to-home distance. Exact screenshot view URL not supplied; map/imagery rights restricted/unverified for reuse. Reference-only; no image imported or geometry traced.
- REF-M3-CORRECTION-05: codex-clipboard-108dfced-2e4f-4515-bec2-d8717b9b080c.png — director annotation on current Studio screenshot requesting direct reservoir/river contact. High confidence of intended correction.
No new source images copied into Roblox assets. No changes to real geographic feature register.

## Development and verification
Stage 06 migration is guarded for v0.2 and is an edit-time tool, not runtime code. Source inputs/terrain ranges are explicit in the script.
An initial reservoir connection retained solid terrain at the water surface. Replaced terrain in bounded generation chunks with Air before writing the new solid/liquid voxels, removing the earth obstruction. Final screenshot confirms direct contact.
- Outlet: 26 sampled positions, zero non-water voxels in the checked surface band.
- River connectivity: 362 centerline samples covering both branches from the mountain-side source toward the junction; zero non-water failures at sampled water depth. This is sampled continuity, not hydrodynamic simulation.
- Play Test: server/client character health 100; error histories empty.
- Pathfinding: riverbank route, turn 1, turn 2, turn 3 and highway bridge all Success.
- The final outlet solid-removal fix followed the Play Test; edit-time voxel and visual checks passed afterward. No runtime scripts added.
- Studio briefly switched to Play during work; unavailable Edit calls were rejected without changes, then resumed in Edit.
- Local save reports NotNeeded after latest saved state; local place file is changed from checkpoint. Nothing published or purchased.
- No new performance benchmark; this remains a coarse blockout with visible terrain limits.

## Review screenshots
[Home road and three bends](screenshots/milestone-3/home-road-v03.jpg)
[Connected reservoir outlet](screenshots/milestone-3/reservoir-outlet-v03.jpg)
[Overall sources and confluence](screenshots/milestone-3/overview-v03.jpg)
