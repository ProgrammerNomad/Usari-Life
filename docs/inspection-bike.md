# Inspection motorcycle
2026-12-10. Pre-change checkpoint 971fd3b preserved the current locally modified place.

Original reusable native-part motorcycle at Workspace/UsariLife/Vehicles/BIKE_INSPECTION_01 near spawn (10,15.67,22), facing east. ServerStorage/UsariLifeAssets/Vehicles contains the factory and template. No marketplace assets or uploads. Other world objects retained.

## Controls
Approach and press E to sit. W accelerates, S brakes then reverses slowly; releasing controls brakes automatically. A/D steer; Space exits. The seated HUD has Fast mode toggle and Reset bike to village button. Cruise 40, fast 64 studs/second (editable model attributes); reverse capped at 10. At provisional 2 studs/metre these correspond to 72/115.2 km/h, intentionally quick for inspection. Use normal mode and release throttle before tight turns.
Reset is occupant-only, rate-limited; below-Y=0 recovery also returns the bike. Parked chassis anchors to prevent drifting. This is a stabilized arcade inspection aid, not a realistic motorcycle simulation.

## Implementation
- Factory creates VehicleSeat, rolling hinge wheels, welded body, plane LinearVelocity and AlignOrientation balance.
- InspectionBikeService validates that input sender is the rider; clamps finite input and speed, times out stale input, and runs a 20 Hz controller only while occupied.
- Existing VehicleSeat input supplies steering/throttle; a client script sends it to the server. No global character/input-system or authority-mode changes.
- Server bootstrap starts service. LocalScript creates seated HUD; each spawn rebinds seated state.
- Native automatic physics ownership remains enabled. Suitable for local inspection; multiplayer exploit resistance and mobile/gamepad controls are not certified.
- Source in src/world/InspectionBikeFactory.luau, src/server/Services/InspectionBikeService.luau, src/server/InspectionBikeBootstrap.server.luau, src/client/InspectionBikeClient.client.luau.
- To reinstall, install these sources at their corresponding Studio locations, create ReplicatedStorage/UsariLife/InspectionBikeInput RemoteEvent and ServerStorage assets Vehicles folder, then run stage 12 once. Factory installation precedes bootstrap use.

## Verification
Play character seated successfully, HUD appeared, health remained 100. Programmatic client input exercised the same server RemoteEvent used by HUD/controller: forward speed 40.00, steering changed direction (look-vector dot 0.772), braking reduced speed to 0.008 studs/sec.
A straight fast test in the crowded village stopped against an obstacle; repeated on the open eastern highway, bike traveled 240.2 studs with measured fast speed 64.00 (peak64.04), upright Y0.999999, and braking to 0.0043 studs/sec.
Reset returned within 0.125 studs of the spawn after settling; an early reading before replication settled was misleading. Jump dismount succeeded; parked chassis anchored. Studio Output empty. Controller script was disabled only in temporary Play instances for isolated injected-input tests; edit-time LocalScript remains enabled.
No end-to-end physical keyboard/button automation or full-village traversal performed; prompt seating, reset and movement APIs exercised directly. No target-device performance benchmark. Local place saved; not published.

[Preview](screenshots/milestone-3/inspection-bike.jpg)
