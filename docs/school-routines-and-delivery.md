# Village routines and school delivery — 2026-12-11

Checkpoint before work: cccfe6a. Local-only prototype; no publishing or external assets.

## Implemented
- Four standing residents leave their courtyards, visit the gate approach and return to resume chores. Two charpai residents retain resting activities.
- Demo day: morning chores, daytime walk, evening at home; 45 seconds per phase (UsariLife.RoutinePhaseSeconds), 135 seconds per day. Lighting is not accelerated.
- Six school pupils alternate lessons and short playground walks; one teacher receives books.
- School sign depth offset corrected. Playground has a solid earth foundation and a graded dirt apron; screenshot inspected.
- Village pickup table at provisional (4,15,9). Hold E to collect books, follow yellow destination marker, hold E near teacher to deliver.
- Server-owned quest states: NotStarted -> Carrying -> Completed. Delivery awards 25 coins and 20 reputation once per session. Parcel survives character respawn; rewards do not persist across sessions.
- HUD shows phase, mission instructions and rewards.

## Validation
Local Studio Play: all four walkers recorded OutsideTrips=1 and HomeReturns=1 with successful paths. Six pupils completed at least one successful playground cycle, including after final terrain adjustment.
Actual client prompt input tested: teacher before pickup gives guidance without reward; pickup attaches parcel; respawn retains it; delivery awards 25 coins / 20 reputation; second delivery leaves BookDeliveriesCompleted=1.
No game-script errors observed. Existing Assistant plugin version-change warning remains; Studio recommends restart.
Local UsariLife.rbxl saved; final save reported no unsaved changes.

## Limits / next steps
Ambient NPCs use original anchored part figures with sampled procedural gait and pathfinding, not full Humanoid animation rigs. Traversal pauses interaction poses/prompts. NoPath skips a trip; blocked routes stop and retry on a future cycle. Detailed farming/shop destinations, indoor night routines, teacher lesson animation, distance activation, multiplayer and device performance tests remain future work.
School currently uses outdoor lesson/playground positions; no navigable classroom interior is claimed. All geography remains provisional UNVERIFIED.

## Sources
- src/server/VillageDailyRoutines.server.luau
- src/server/SchoolDeliveryMission.server.luau
- src/client/SchoolMission.client.luau
- scripts/studio/15-school-ground-and-cast.luau (one-time setup, not idempotent)
- src/server/Services/ResidentInteractionService.luau (walking/ambient pose coordination)

![School playground and cast](screenshots/milestone-3/school-routines.jpg)
