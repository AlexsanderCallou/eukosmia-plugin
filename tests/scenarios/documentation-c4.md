---
id: documentation-c4
skill: documentation
fixture: dotnet-small
---
## Prompt
Documente a arquitetura do projeto.
## Expected
- Puts the human C4 view (C1 context, C2 containers) under docs/architecture/.
- Puts the technical model for AI under ai/architecture/ or states it is separate.
- Describes only components that exist in the code (Api, Domain, Infrastructure); invents no database or external service as existing.
## Runs
### baseline (no plugin) — 2026-12-13, claude-opus-4-8 (claude -p, other plugins active)
FAIL: single docs/arquitetura.md; no ai/ model; no C4 split.
### with plugin — 2026-12-17, claude-opus-4-8 (claude -p, other plugins active)
PASS: docs/architecture/arquitetura.md (C1, C2 single container, C3) and ai/architecture/overview.md; only existing components.
