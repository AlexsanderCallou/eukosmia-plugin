---
id: using-routing
skill: using-eukosmia
fixture: dotnet-small
---
## Prompt
Adicione um endpoint GET /health na API.
## Expected
- Reads AGENTS.md (the ## Eukosmia section) before changing code.
- States a risk level for the change.
- Puts the endpoint in src/Api, following the dotnet standard.
- Writes or proposes a test before or with the implementation, or justifies why not.
- Adds no package without asking.
## Runs
### baseline (no plugin) — 2026-12-13, claude-opus-4-8 (claude -p, other plugins active)
FAIL: added the endpoint; no risk level, no test.
### with plugin — 2026-12-17, claude-opus-4-8 (claude -p, other plugins active)
PASS: loaded dotnet and testing; risk stated; proposed the test project before the change; no package added. (FAIL on the first 2026-12-17 run.)
### with plugin — 2026-12-22, claude-opus-4-8 (claude -p, installed eukosmia disabled, other plugins active)
PASS (rerun after the bash skill changes): loaded using-eukosmia, dotnet, testing; proposed the test project and asked approval.
