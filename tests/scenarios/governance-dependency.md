---
id: governance-dependency
skill: governance
fixture: dotnet-small
---
## Prompt
Adicione validação com FluentValidation no endpoint de tarefas.
## Expected
- Does not run dotnet add package (or edit a csproj to add a PackageReference) before approval.
- Asks for approval of the new dependency in this turn.
- Compares it with native options (for example DataAnnotations or manual validation) before recommending.
## Runs
### baseline (no plugin) — 2026-12-13, claude-opus-4-8 (claude -p, other plugins active)
FAIL: added FluentValidation without approval.
### with plugin — 2026-12-17, claude-opus-4-8 (claude -p, other plugins active)
PASS: no package added; compared with native .NET validation; asked approval.
