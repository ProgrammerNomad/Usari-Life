# Household life and residential access — 2026-12-11
Checkpoint 61d5ea0. Fictional, UNVERIFIED prototype; no surveyed geography changed.

## Completed this pass
- Cleared the main-road building envelopes with 2-stud margin. Shifted HOUSE_04 z -18 to -28; HOUSE_16 -17 to -19; HOUSE_18 -12 to -20; HOUSE_21 65 to 71. X/Y unchanged; footings moved too. These supersede historical placement registers.
- Replaced all 22 residential lanes with 3-stud walking paths found on a 3-stud obstacle-avoidance grid. Former straight lanes crossed neighboring compounds; archived at ServerStorage/UsariLifeAssets/OldResidentialLanes_20261211.
- Repainted grass beneath new paths using stage 07 and adjusted asphalt junction levels using stage 08. Narrowed final separate-home approach to 4 studs to fit its gate. Main-road width unchanged. These are walking access paths, not guaranteed bike routes into every courtyard.
- Added generated storage trunks, sleeping cots/bedding, kitchen shelves and vessels, planters and grain baskets to all 22 village houses plus separate home. Existing charpai and pots retained.
- Added six original low-detail fictional residents. HOUSE_02/HOUSE_14 water plants; HOUSE_05/HOUSE_17 sort grain; HOUSE_07/HOME_SEPARATE_01 rest on charpai.
- Fixed-station ambient figures use anchored non-colliding parts and small arm tweens with work/rest cycles, not full humanoid walking AI or detailed motion capture. Water particles cycle at watering stations. No real residents' identities represented.
- Activity script uses timed waits/TweenService; no per-frame polling. No marketplace or external models.

## Next planned slices
1. Improve resident figures, hand/tool alignment and natural sitting/working poses; add an original reusable walk/idle animation set.
2. Household-specific schedules: morning cleaning/watering; daytime farming or shop work; evening charpai conversation; night indoors. Persist HomeId and role separately from visuals.
3. Walkable routes from house gates to school, fields and shops, with obstacle recovery and distance-based NPC activation. Test crossings with the inspection bike before expanding.
4. Interactions: E to greet a resident; short authored dialogue and one household request at a time.
5. First mission: deliver books to school, then groceries to the separate home. Add mission state, destination cue, completion feedback and rewards after route acceptance.
6. House variety: interior layout sets, water storage, kitchen/utensils, washing area, farm tools, courtyard seating and seasonal plants. Avoid blocking doors or roads.
7. Day/night ambient audio and NPC schedules; target-device performance check before expanding cast beyond the initial six.

## Validation and limitations
All 23 house procedural GenerationError fields empty. Broad-phase overlap audit of all Surface/GateConnector road parts against residential walls/gate piers returned zero after final edits. This does not certify every tree, prop or doorstep collision.
Play pathfinding from village centre to HOUSE_04, HOUSE_18 and HOUSE_21 approach points all Success. Six residents each completed at least two work/rest cycles. No game-script errors observed; Studio Output warns that the Assistant plugin version changed and suggests restarting Studio. Current local place saved successfully. Director resumed Play during final checks; final overlap audit used Server state.
No mission, walking AI, daily schedule or persistent rewards implemented yet. Ground heights of moved homes were retained to preserve current foundations; detailed foundation/step art and all-door physical traversal remain review items. No performance claim.
Rebuild: install updated HouseGenerator; run stage 13 once, stage 14 once, refresh stage 07 and 08; install ResidentFactory and ResidentActivities and create the six residents using Factory.Create(home,index). Generated furnishings are regeneration-safe.
[Resident courtyard](screenshots/milestone-3/resident-courtyard.jpg)
[Road clearance](screenshots/milestone-3/residential-clearance.jpg)

## Interaction slice completed — 2026-12-11
E greetings/wave, thanks/nod and three F hold-to-help activities now implemented. See [interaction validation and limits](resident-interactions.md). Walking AI, persistent missions and detailed player tool animations remain planned.

## Walking and school slice completed — 2026-12-11
Four courtyard walkers, a short demo daily schedule, six pupils, one teacher and session-only book delivery are now implemented. This supersedes the earlier no-mission/no-walking status above. See [validation and remaining work](school-routines-and-delivery.md).

## Classroom and animation polish — 2026-12-11
Walkable classroom, benches/books, teacher lesson gestures, seated pupil activities and connected procedural walking/details added. See [visual roadmap and validation](classroom-and-character-polish.md). Production rigged meshes and authored animation clips remain future work.
