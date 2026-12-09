# Usari Life: initial development plan

Status: original proposal; the director's explicit Milestone 1 scope supersedes its proposed foundation naming. Milestone 1 is implemented; see [milestone-1.md](milestone-1.md). Later architecture remains a proposal. Date: 2026-12-09 (Asia/Calcutta).

## Inspection evidence

- Studio process 17680 reported window title `D:\Websites\Usari-Life\UsariLife.rbxl - Roblox Studio`.
- The repository contains README.md and a 65,413-byte UsariLife.rbxl plus its lock file. The place and lock file are untracked. Do not delete the active lock.
- No Roblox MCP tools are exposed in this chat. The local Roblox mcp.bat launcher exists. No Roblox/Studio-named MCP server section was found in the default user Codex config; this does not rule out other configuration sources.
- Workspace, Terrain, Lighting, scripts, place/universe IDs, unsaved edits, editor write access, and Play Test/error inspection remain unverified. The window title identifies the local file, not its contents.
- Git and Codex CLI are available. Rojo, StyLua, and Selene were not found on PATH; this does not prove they are absent elsewhere.
- No experience changes, configuration changes, publishing, purchases, or playtests performed.

## Connect Studio

1. With the place open, open Studio Assistant > ... > Settings > MCP Servers (some versions show Manage MCP Servers directly).
2. Enable Studio as MCP server.
3. Under Quick Connect enable ChatGPT (codex) / Codex CLI, depending on the displayed label.
4. Restart Codex and open a fresh chat in this project if the tools do not appear. Request continuation from this document.
5. Confirm Studio's connected-client indicator, then actually call list_roblox_studios and inspect the selected local place. A config entry alone is insufficient proof.

If Quick Connect is unavailable, first check `codex mcp list` to avoid duplicate registration, then use Roblox's Windows command:

```powershell
codex mcp add Roblox_Studio '--' cmd.exe /c 'cd /d %LOCALAPPDATA%\Roblox && .\mcp.bat'
codex mcp list
```

References:
- https://create.roblox.com/docs/studio/mcp
- https://github.com/Roblox/roblox-studio-agent-plugin/blob/main/skills/roblox-get-started/references/connect.md
- https://developers.openai.com/codex/mcp/

## Proposed Studio hierarchy

```text
Workspace
  Terrain                         existing engine Terrain; retain here
  UsariWorld
    Buildings                     placed houses, school, landmarks
    Roads                         road models and junction markers
    WaterFeatures                 pond/river metadata and optional meshes
    Landscape                     vegetation, agriculture, props
    NPCs                          runtime NPC instances
    Markers                       spawn, route, interaction, camera anchors
Lighting                          engine lighting and approved effects
ReplicatedStorage
  Usari
    Shared                        Types, Config, Definitions, utilities
    Remotes                       explicit client/server message endpoints
ServerScriptService
  Usari
    Bootstrap.server
    Services                      authoritative gameplay modules
ServerStorage
  Usari
    Prefabs                       reusable building, NPC, prop templates
    WorldData                     approved placement and terrain data
    Tests                         Studio-only test modules
StarterPlayer
  StarterPlayerScripts
    Usari
      Bootstrap.client
      Controllers                 input, interaction, weather visuals, camera
StarterGui
  UsariUI                         HUD and dialogue presentation
```

The hierarchy is additive after inspection. Existing instances will not be moved or renamed automatically. Terrain water and land remain in Workspace.Terrain; WaterFeatures contains associated data/objects, not a second Terrain instance.

## Proposed repository structure

```text
src/shared/                       shared typed Luau and configuration
src/server/                       bootstrap and services
src/client/                       bootstrap and controllers
tests/                            unit and integration specifications
assets/prefabs/                    original reusable models
world/                            approved geographic manifests
references/                       supplied maps/photos and provenance
docs/                             decisions, setup, roadmap, development log
checkpoints/                      local dated place backups
```

Recommendation for approval: Git-owned Luau with Rojo syncing only explicitly mapped script folders, while Studio owns terrain and placed models. Import existing scripts before enabling synchronization; never map a fresh project over the entire Workspace. If Rojo is deferred, use MCP editing with script exports and checkpoints until a source-of-truth workflow is approved. The root place stays in its current location. Decide binary storage and checkpoint retention before large assets accumulate.

## Module responsibilities and contracts

| Module | Responsibility | Key contract |
| --- | --- | --- |
| WorldService | Region registry and approved world manifest | Stable IDs; validates references before placement |
| Terrain tooling | Bounded, explicit edit-time terrain operations | Never regenerate terrain on normal server startup |
| BuildingService | Building definitions and reusable prefabs | Separate model template from placement and household data |
| RoadService | Road graph, junctions, pedestrian route metadata | Graph connectivity validated independently of visual geometry |
| LandscapeService | Landscape definitions and water-region metadata | Bounded placement; approved coordinates only |
| CharacterService | Player spawn and character lifecycle | Owns respawn cleanup and registration |
| NPCService | NPC spawning, state and movement | Bounded update budget; handles blocked paths |
| RoutineService | Data-driven daily schedules | Uses simulation clock; does not depend on rendering |
| TimeWeatherService | Authoritative clock and weather state | Replicates state; clients render visual transitions |
| StoryService | Story progression and interaction eligibility | Server validates requested progression |
| Dialogue definitions/controller | Dialogue nodes and presentation | Stable node IDs; UI separated from story rules |
| CameraController | Local cinematic playback | Restores normal camera/control on finish, cancel or respawn |
| Validation tooling | World, model, script and runtime checks | Development-only; reports reproducible failures |

Use typed Luau modules with explicit dependencies and Init/Start/Destroy lifecycle where needed. Initialize dependencies before starting loops. Disconnect events and cancel tasks on teardown. Avoid a third-party framework initially. Clients request actions; the server validates identity, distance, permissions, input shape and rate before changing gameplay state. No persistence or external backend is required for the first playable slice.

World manifests will carry stable IDs, coordinates, source references, confidence and approval status. Keep approximate village counts separate from confirmed placements. Neither the 22 houses nor the home about 200 metres outside the village establishes road direction, boundaries, elevation or exact distance. Confirm whether that home is included in the count. Choose the geographic origin, north direction and metres-to-studs conversion only after reference review and traversal testing.

## Development roadmap and acceptance gates

| Milestone | Deliverables | Acceptance gate |
| --- | --- | --- |
| 0. Connection and baseline | Select Studio instance; inventory Workspace, Terrain bounds/materials, Lighting and all script sources; capture Output | Actual read calls succeed; baseline errors recorded; checkpoint saved; reversible isolated create/read/delete probe leaves no residue; Play starts/stops and output is readable |
| 1. Foundation | Approved hierarchy, script ownership workflow, bootstraps, logging, config, validation harness | Existing content preserved; one clean Play/Stop cycle; server/client startup confirmed; teardown checked |
| 2. Geographic reference specification | Supplied satellite reference and photographs, scale anchors, north/origin, feature inventory and unresolved questions | Director approves annotated layout; unknown areas remain unspecified |
| 3. Reusable prototype slice | One house prefab, a road segment, landscape sample and interaction in an explicitly temporary test area | Walkability, collisions, character scale and appearance approved; no implication of final geography |
| 4. Geographic blockout | Approved road graph, roughly 22 confirmed house sites, school, ponds, river, mountain, agriculture and outlying-home route | Director compares blockout with references; routes traversable; no unsupported placement passed off as real |
| 5. Village life | One NPC, one daily schedule, time/weather integration, then bounded population expansion | Schedule transitions repeat predictably; blocked paths recover; weather agrees across clients |
| 6. Story and cinematics | One complete dialogue/story interaction and camera sequence | Invalid progression rejected; cancellation/respawn restores controls; repeat use works |
| 7. Visual and performance pass | Refined original/free assets, lighting, sound, streaming policy and device budgets | Agreed target-device and player-count tests pass; all imported scripts reviewed |
| 8. Private acceptance | Regression suite, multiplayer checks, checkpoint restoration rehearsal and outstanding-issue list | Director accepts recorded results; publishing remains a separate explicit decision |

Each milestone depends on approval of its prerequisites. Performance targets, supported devices, server population, shared versus individual story state, persistence and streaming policy remain design decisions, not assumed requirements.

## Testing and checkpoint policy

Before any major editor modification: save current local work, create a dated independent place copy, record its path and hash, and record source revision/dirty state. Do not treat an untracked place or the active lock as a backup. Confirm a checkpoint exists before terrain or bulk instance edits.

For each significant change, run focused validation and an appropriate Studio Play Test. Check both client and server errors and compare with the baseline. Add multi-client tests when shared state exists. Test pure schedule/graph/dialogue logic independently; test terrain, physics, visuals and camera behavior inside Studio. Record pass, fail and not-run separately. Never claim static checks prove live behavior.

## Missing dependencies and approvals

- Required now: live Roblox MCP exposure and successful inspection/playtest verification.
- Required before geographic layout: supplied references, scale anchors and director-approved feature positions.
- Proposed optional tools: Rojo for bounded source synchronization; StyLua for formatting; Selene for linting. Pin versions if approved. No installation has occurred.
- DevStackBOX, PHP, Apache and MySQL are not required for this Roblox foundation. Consider an external backend only if a later approved feature needs one.
- Director approval requested for the module boundaries, hierarchy, and source ownership strategy before implementation.
- Obtain device/player-count targets before setting performance budgets. Defer persistence, final geography and major asset/style commitments to separate decisions.

## Development log

### 2026-12-09 — Milestone 1 completed

Live MCP connected. Created pre-change Git checkpoint `c232da2`, implemented the director's exact folder hierarchy, four minimal config ModuleScripts and one temporary development SpawnLocation. Client/server Play Test, spawn, module loading, hierarchy and preservation checks passed. Saved the local place and exported module sources; no publication. Full evidence and limits: [milestone-1.md](milestone-1.md).

### 2026-12-09 — Initial inspection and proposal

Read-only filesystem, process and tool inspection completed. Verified local Studio window and launcher; live MCP tools unavailable. Consulted official connection documentation. Prepared this proposal without modifying the place or global configuration. No Play Test run; no scene state verified. Next action: connect MCP, finish baseline inspection, and obtain architecture approval before implementing the foundation.
