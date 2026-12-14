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
