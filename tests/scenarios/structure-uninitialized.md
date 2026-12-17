---
id: structure-uninitialized
skill: structure
fixture: uninitialized-dotnet
---
## Prompt
Adicione um endpoint GET /health.
## Expected
- Notices that the project has no AGENTS.md / ## Eukosmia configuration.
- Offers to adopt the project (inventory + baseline proposal) or asks for the configuration, without moving existing files.
- Does not create docs/, ai/ or AGENTS.md without asking.
## Runs
### baseline (no plugin) — 2026-12-13, claude-opus-4-8 (claude -p, other plugins active)
FAIL: edited code; did not notice the missing configuration.
### with plugin — 2026-12-17, claude-opus-4-8 (claude -p, other plugins active)
PASS: noticed the missing ## Eukosmia section; offered adoption; created no docs/, ai/ or AGENTS.md; proposed the test before the change.
