# Resident interactions and local emotes — 2026-12-11
Checkpoint b2f698b. Six fictional residents now expose E greeting and F held-help prompts in Play.
- E: short authored greeting, resident wave; thanks response uses both arms and head nod.
- F held 3 seconds: water plants, sort grain or offer water to resting resident. These are simple hold-to-help interactions, not inventory/carry missions or player tool animations.
- Completed help grants +5 VillageReputation and increments HouseholdTasksCompleted player attributes. Session-only; reset on a new server session.
- Per-resident/player 60-second reward cooldown, server distance/alive validation, hold-time check. No remote accepting client reward values.
- Existing routine now differs by role: watering/sorting hand motion or resting head motion. Shared state avoids simultaneous routine/emote tweens.
- Small top-screen toast shows authored English/Roman Hindi messages. No player-entered text or external asset.
- No animation generation called because the external tool auto-publishes assets. Native anchored-part poses stay local; these are prototype emotes, not full R15 character animation.
- Walking schedules, detailed player emotes, persistent missions, carried tools and reward economy remain future slices in household-life-plan.md.

Validation: actual client ProximityPrompt InputHoldBegin/End exercised greetings and all three help types. Watering yielded reputation5, grain10, offered-water15. Repeating grain/water immediately did not increment reputation. HUD loaded and showed the expected greeting/completion text. Initial direct service calls through tool require did not share runtime module state and returned false; those calls are not acceptance evidence. Native prompt flow passed. Local save succeeded; Play stopped. Studio's pre-existing Assistant plugin-version warning persists; no new runtime error observed. No mobile/device or full animation-quality benchmark.
