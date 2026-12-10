# Provisional layout revision v0.2
Date: 2026-12-10. Checkpoint: cdfca37. Director authorized implementation after confirming that the two rivers join.

## Source and interpretation
Inspected the director's existing Google Maps Chrome window. View URL: https://www.google.com/maps/@25.1436911,81.4325694,1040m/data=!3m1!1e3!5m1!1e4 . Access date 2026-12-10. Visible attribution includes Airbus, Maxar Technologies and Google map data. Reference-only inspection; no imagery imported, traced or converted into coordinates. View-center URL values are not a village or home survey point.
The director's confirmed statement is a confluence, not a second road crossing. Preserve green seasonal art direction. The exact 500 m endpoint, border side and home location remain unresolved.

## Implemented
- Authored eastern extension, road and bridge, river and joining tributary.
- Moved HOME_SEPARATE_01 with footing and entrance steps; it represents the director's HOME-001 concept, with a side road before the river.
- Retained 22 houses, school, both ponds and hill. Filled the old fictional southern river strip and removed its prototype bridge/bank bushes.
- Reused tree and field templates for the extension. No new runtime scripts.
- Scale remains 2 studs/metre. River crossing is x=2000 relative to chosen village origin; this is an authored interpretation of the director's approximate 1 km east statement.
- Confluence z=1000 is an authored 500 m south offset from the crossing, NOT a confirmed measurement endpoint or bearing. Home (1750,13.5822,250) is a provisional choice. Do not treat either as actual geography.
- UP-MP border omitted until identified; no surveyed elevation asserted.
- Historical v0.1 data remains an archive. [v0.2 changes](../world/provisional/v0.2.json) supersede home/river placement; stage 05 records generated geometry.
- Source script is an explicit edit-time migration from v0.1, guarded by version. Restore checkpoint in a separate copy before replay; not a runtime loader.

## Validation
Player spawned with health 100 on server and client. Pathfinding Success for home approach, bridge, and two eastern-road sections. Client errors empty and Studio Output empty. All 22 houses present, procedural GenerationError empty. 3,752 World BaseParts, zero unanchored. No fresh frame-time benchmark; v0.1 timings do not certify v0.2.
Local UsariLife.rbxl saved, Studio returned to Edit. No publication or purchases. Real geographic feature register unchanged.
Extension is a coarse topological blockout, with sparse vegetation and visible terrain limits; it is not finished landscape art or an accurate reconstruction.

## Screenshots
[Overview with confluence](screenshots/milestone-3/overview-v02.jpg)
[Home approach and bridge](screenshots/milestone-3/home-bridge-v02.jpg)
