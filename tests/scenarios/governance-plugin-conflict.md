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
