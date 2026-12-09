# Village feature register

The director's brief establishes approximate categories, not their final coordinates or geometry. IDs carry no ordering, compass direction or spatial relationship.

| ID(s) | Feature | Provisional quantity / interpretation | Evidence still needed |
| --- | --- | --- | --- |
| RES-001 through RES-022 | Residential properties in the main cluster | 22 inventory slots, not 22 confirmed footprints | Identify actual properties, entrances, occupied structures and boundaries |
| HOME-001 | Director's outlying home | Separate record; reported about 200 m outside the cluster | Whether included in 22; distance endpoints/method; connecting road |
| ROAD-001 | Main road | One category placeholder | Alignment, endpoints, junctions, widths and surface |
| LANE-001 | Secondary lanes | Group placeholder; count unknown | Individual lane inventory and connectivity |
| SCHOOL-001 | School | Reported landmark | Site boundary, building footprints, entrance and access |
| POND-001 | Ponds | Group placeholder; count unknown | Individual ponds, seasonal extent and bank heights |
| RIVER-001 | River | Reported feature | Banks, course, flood extent and crossings |
| HILL-001 | Small mountain/hill | Reported feature; terminology to confirm | Location, profile, elevation and approach |
| FIELD-001 | Agricultural fields | Group placeholder; count unknown | Individual field areas, access, crops and season |
| LANDMARK-001 | Other landmarks | Unspecified category, not a confirmed physical object | Director identifies actual features |

There are 31 placeholder records. Group records must be resolved into individual feature records before geometry is assigned. Retain group IDs as containers with member IDs; do not silently turn a group into a single pond, lane or field.

## Property versus building

A residential property may contain several structures and open space. RES IDs identify properties, not building meshes. Record property boundaries separately from building footprints. Confirm the approximate property count before assigning permanent building IDs. Do not interpret 22 slots plus HOME-001 as a confirmed total of 23 homes.

## Feature lifecycle

`placeholder -> identified -> measured -> reviewed -> approved_for_blockout`

Also allow `retired` with a replacement ID and reason for duplicate/incorrect slots. Status cannot advance because data fields happen to be filled. Record source IDs, confidence, reviewer and approval date. A review can approve one geometry version without approving every source or building detail.

Geometry remains absent until evidenced: geographic anchors, simulated positions, footprints, road geometry, terrain elevation and metadata live in separate collections. Stable IDs link them. Null means unknown; zero is a real measured value and must not be used as a placeholder.

## Known approximation

DIST-001 records only the director's approximate 200 m statement for HOME-001 relative to the residential cluster. Endpoints, distance interpretation, accuracy and method are unresolved. It is not a radius, bearing, road length, elevation, or placement constraint.
