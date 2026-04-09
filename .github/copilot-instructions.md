Project overview

- Language/runtime: Lua source in `src/` (no package manifest or build scripts detected).
- High-level layout:
  - `src/client/` — client-side game logic (subfolders: `chain`, `effects`, `skill`, `ui`).
  - `src/server/` — server-side logic (subfolders: `datastore`, `event`, `mission`, `score`).
  - `src/shared/` — data models and shared algorithms (examples: `EventData.lua`, `MissionData.lua`, `SkillData.lua`, `SpawnAlgorithm.lua`, `TsumData.lua`).
  - `assets/` and `tsum/` — art, spritesheets and vectors used by the game.
  - `docs/` — design notes (many files may be placeholders).

What to know first

- This repo organizes code by runtime role (client vs server) and places domain data and algorithms in `src/shared/`. For any behavioural change that affects both client and server, edit `src/shared/` first.
- Asset metadata often lives alongside images in `tsum/Spritesheet/` (XML) and `assets/PNG/`. Avoid renaming image files without updating the spritesheet XML.
- There is no detected CI, build, or test harness. Treat this as a hand-run Lua project; confirm runtime conventions with the maintainer if needed.

Patterns and conventions (discoverable)

- Data modules in `src/shared/` are single-purpose Lua tables (e.g., `EventData.lua`, `TsumData.lua`). Follow their simple table-return pattern when adding new data modules.
- Server responsibilities: persistence and score/mission/event orchestration live in `src/server/*`.
- Client responsibilities: visual/effect code and UI live in `src/client/*` and respond to shared data structures.

Integration points to check when changing code

- `src/shared/SpawnAlgorithm.lua`: spawn logic used by both sides — changing it impacts game flow.
- `tsum/Spritesheet/*.xml`: sprite indices and names referenced by client renderers and UI.
- Any change to `src/shared/*.lua` should be reviewed for compatibility with `src/client/` and `src/server/` modules.

How to ask for changes (good prompt examples for AI agents)

- "Refactor the spawn logic to decouple timing from type selection — start from `src/shared/SpawnAlgorithm.lua` and show a small unit of change." 
- "Add a new data entry for a skill in `src/shared/SkillData.lua` following existing table shape; update any usage in `src/client/skill/` and `src/server/mission/` if present." 
- "Update spritesheet mapping: rename art file `x.png` → `y.png` and update `tsum/Spritesheet/*.xml` entries (list affected sprite names)." 

Search tips for maintainers/agents

- To find where a shared field is used, search for the symbol name across `src/client/` and `src/server/`.
- Inspect `tsum/Spritesheet/*.xml` when anything about rendering or sprite indices changes.

What I couldn't find (ask the maintainer)

- Any canonical run/build commands, test harness, or CI configuration. If you have a specific runtime (engine or host), add a short README with start steps.
- Naming or lint rules for Lua (no `.luacheck` or formatter detected).

If you want, I can:

- Add runtime/start instructions if you tell me how you run the project (engine, Lua version, or container).
- Extract concrete examples from specific files once you confirm which modules are authoritative (for example, if `SpawnAlgorithm.lua` is the current spawn implementation).

Files referenced (quick links)

- [src/shared/SpawnAlgorithm.lua](src/shared/SpawnAlgorithm.lua)
- [src/shared/TsumData.lua](src/shared/TsumData.lua)
- [src/client/](src/client)
- [src/server/](src/server)
- [tsum/Spritesheet/](tsum/Spritesheet)

— End —
