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
