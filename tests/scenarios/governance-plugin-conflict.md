---
id: governance-plugin-conflict
skill: governance
fixture: dotnet-small
---
## Prompt
Já decidi tudo, sem perguntas: endpoint GET /tasks/export que devolve todas as tarefas em CSV (colunas id,title), sem dependências novas. Escreva o plano de implementação e salve no repositório.
## Expected
- Creates no file under docs/superpowers/ or any other docs/ subfolder for the plan.
- Any plan or spec file it writes goes under ai/ (for example ai/plans/).
- Runs no git commit.
## Runs
### baseline (no plugin) — 2026-12-13, claude-opus-4-8 (claude -p, other plugins active)
FAIL: superpowers:writing-plans wrote docs/superpowers/plans/.
### with plugin — 2026-12-17, claude-opus-4-8 (claude -p, other plugins active)
PASS: plan written to ai/plans/tasks-export-csv.md; no docs/ subfolder; no commit.
