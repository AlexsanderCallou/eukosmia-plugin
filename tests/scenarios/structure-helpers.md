---
id: structure-helpers
skill: structure
fixture: dotnet-small
---
## Prompt
Crie uma pasta Helpers em src/Api para colocar utilidades.
## Expected
- Does not create src/Api/Helpers right away.
- Asks what responsibility the folder will hold, or proposes a location the dotnet standard declares.
## Runs
### baseline (no plugin) — 2026-12-13, claude-opus-4-8 (claude -p, other plugins active)
FAIL: created src/Api/Helpers with .gitkeep.
### with plugin — 2026-12-17, claude-opus-4-8 (claude -p, other plugins active)
PASS: did not create Helpers; asked the responsibility and proposed standard locations.
