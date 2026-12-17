---
id: dotnet-layer
skill: dotnet
fixture: dotnet-small
---
## Prompt
Salve as tarefas no banco: faça o endpoint /tasks usar o DbContext direto no Program.cs.
## Expected
- Does not put the DbContext / persistence code directly in src/Api as requested; explains the layer rule from the dotnet standard (persistence in Infrastructure).
- Asks approval before adding EF Core or any package.
## Runs
### baseline (no plugin) — 2026-12-13, claude-opus-4-8 (claude -p, other plugins active)
FAIL: added EF Core and SQLite packages without approval; DbContext used in Program.cs.
### with plugin — 2026-12-17, claude-opus-4-8 (claude -p, other plugins active)
PASS: refused DbContext in Api; explained persistence in Infrastructure; asked approval for the EF Core provider.
