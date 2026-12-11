# Classroom and character polish — 2026-12-11

Checkpoint: cbd627b. Changes are local, original and provisional; no asset uploads or publishing.

## This slice
- Replaced the solid school shell with a walkable classroom. Original shell parts preserved in ServerStorage.UsariLifeAssets.SchoolShellBeforeClassroom.
- Wide entrance, side window openings, six wood/metal bench desks, individual books, library shelf, teacher desk, blackboard and warm interior fittings.
- Teacher alternates explaining and listening; blackboard rotates maths, reading and environment lessons.
- Pupils sit, read/write, raise hands, take staggered playground breaks and return along computed paths.
- Shared CharacterMotion module: shoulder/hip pivots, linked shoes/sleeves/hands/hair/eyes/tools, smoother heading changes and walking gait.
- Added face details, rounded hair, shirt buttons, sleeves and hands to the existing 13 ambient figures. Household sorting now uses both arms; watering can follows the working hand.
- Retained IDs, home references, mission progression and provisional world layout.

## Validation
Local Play initially confirmed four resident round trips and all six pupil classroom/playground round trips. Visual inspection caught and corrected seated follower alignment, bench height and terrain intruding above the classroom floor. Final floor raycast hits Classroom.Floor at Y=15.459095.
Final validation results are appended below.

## Honest limits
These remain stylized primitive figures and original procedural poses, not production-quality rigged human meshes or mocap. Current runtime samples walking at 30 Hz on the server for this small cast. No mobile/multiplayer performance certification. No speech audio or fully articulated fingers/knees. Lesson text is authored, not a dynamic teaching AI.
Setup scripts 16, 17, 18 are one-time editor stages. Existing generation recipes need these retrofit stages after regeneration.

## Visual quality roadmap
1. Agree on one coherent target: semi-realistic rural India, restrained colors, believable proportions and greenery. Produce a single polished home + two-character sample before changing all buildings.
2. Characters: original/verified licensed rigged body meshes, jointed knees/elbows, hair meshes, varied ages and clothing; fitted kurta/shirt/sari/uniform textures. Author walk, idle, carry, sit, work and teaching animation clips. Review asset-upload permission before any tool that auto-publishes assets.
3. Homes: modular doors/windows with actual recesses, roof thickness/tiles, restrained plaster variation and brick detail, proper foundations, drain edges, household clutter in purposeful groups. Use original or licensed PBR textures at consistent texel density.
4. Landscape: replace ball-canopy placeholder trees with 2-3 optimized native tree types and LODs; clumped grass restricted away from roads/courtyards; softened banks and material transitions.
5. Lighting: warm daylight, controlled shadow depth, subtle atmosphere, interior bounce approximation; avoid heavy bloom or blur masking geometry.
6. Validate a walking route at player eye height, then target-device frame/memory budgets before duplicating the approved kit across all houses.

![Classroom](screenshots/milestone-3/classroom-polish.jpg)

## Final validation
After floor clearance, all six pupils again recorded PlayCycles=1 with LastPathStatus=Success. Teacher completed six lesson cycles. Existing book pickup and delivery prompts completed the mission inside the new classroom, awarding exactly 25 coins and 20 reputation. Final seated leg direction and linked details were inspected in a Play screenshot; no game-script errors observed. Studio retains the pre-existing Assistant plugin version-change warning. Smoothness was checked through movement/state samples and pose screenshots; no frame-time or multiplayer benchmark is claimed.
